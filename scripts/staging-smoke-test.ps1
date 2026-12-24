<#
.SYNOPSIS
  Staging-only end-to-end smoke test. Uses Mailpit and synthetic data; never calls AI,
  creates a real payment, connects a real Pinterest account, or publishes a pin.
#>
[CmdletBinding()]
param(
    [string]$BaseUrl = "https://staging.pinposy.com",
    [string]$MailpitUrl = "http://127.0.0.1:8025",
    [string]$ComposeFile = (Join-Path $PSScriptRoot "..\deploy\docker-compose.staging.yml"),
    [string]$EnvFile = (Join-Path $PSScriptRoot "..\deploy\.env.staging"),
    [int]$TimeoutSeconds = 120,
    [switch]$SkipCleanup
)

$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Add-Type -AssemblyName System.Net.Http
$BaseUrl = $BaseUrl.TrimEnd("/")
$MailpitUrl = $MailpitUrl.TrimEnd("/")
$ComposeFile = (Resolve-Path $ComposeFile).Path
$EnvFile = (Resolve-Path $EnvFile).Path

function Write-Step([string]$Message) {
    Write-Host ""
    Write-Host "[STAGING] $Message" -ForegroundColor Cyan
}

function Read-EnvFileValue([string]$Name) {
    $pattern = "^\s*" + [regex]::Escape($Name) + "\s*=\s*(.*?)\s*$"
    $match = Select-String -Path $EnvFile -Pattern $pattern | Select-Object -First 1
    if (-not $match) { return $null }
    $value = $match.Matches[0].Groups[1].Value.Trim()
    if ($value.Length -ge 2 -and (($value.StartsWith('"') -and $value.EndsWith('"')) -or ($value.StartsWith("'") -and $value.EndsWith("'")))) {
        $value = $value.Substring(1, $value.Length - 2)
    }
    return $value
}

function Invoke-HttpRequest {
    param(
        [Parameter(Mandatory = $true)][string]$Uri,
        [string]$Method = "GET",
        [hashtable]$Headers = @{},
        [object]$Body = $null,
        [string]$ContentType = "application/json",
        [int[]]$ExpectedStatus = @(200),
        [string]$OutFile = $null
    )
    $request = [System.Net.HttpWebRequest]::Create($Uri)
    $request.Method = $Method
    $request.Accept = "application/json"
    $request.Timeout = 30000
    $request.ReadWriteTimeout = 30000
    foreach ($key in $Headers.Keys) { $request.Headers[$key] = [string]$Headers[$key] }

    if ($null -ne $Body) {
        if ($Body -is [string]) { $payload = [Text.Encoding]::UTF8.GetBytes($Body) }
        elseif ($Body -is [byte[]]) { $payload = $Body }
        else { $payload = [Text.Encoding]::UTF8.GetBytes(($Body | ConvertTo-Json -Depth 20 -Compress)) }
        $request.ContentType = $ContentType
        $request.ContentLength = $payload.Length
        $requestStream = $request.GetRequestStream()
        try { $requestStream.Write($payload, 0, $payload.Length) }
        finally { $requestStream.Dispose() }
    }

    $response = $null
    try { $response = [System.Net.HttpWebResponse]$request.GetResponse() }
    catch [System.Net.WebException] {
        if ($_.Exception.Response -is [System.Net.HttpWebResponse]) { $response = [System.Net.HttpWebResponse]$_.Exception.Response }
        else { throw "HTTP transport failed for $Method $Uri : $($_.Exception.Message)" }
    }

    try {
        $status = [int]$response.StatusCode
        $responseHeaders = @{}
        foreach ($headerName in $response.Headers.AllKeys) { $responseHeaders[$headerName] = $response.Headers[$headerName] }
        $raw = ""
        $stream = $response.GetResponseStream()
        if ($OutFile) {
            $file = [System.IO.File]::Open($OutFile, [System.IO.FileMode]::Create, [System.IO.FileAccess]::Write)
            try { $stream.CopyTo($file) } finally { $file.Dispose() }
        }
        elseif ($stream) {
            $reader = [System.IO.StreamReader]::new($stream, [Text.Encoding]::UTF8)
            try { $raw = $reader.ReadToEnd() } finally { $reader.Dispose() }
        }
        if ($ExpectedStatus -notcontains $status) {
            throw "Unexpected HTTP status $status for $Method $Uri; expected $($ExpectedStatus -join ', ')."
        }
        $parsed = $raw
        if ($response.ContentType -match "application/json" -and $raw) {
            try { $parsed = $raw | ConvertFrom-Json } catch { $parsed = $raw }
        }
        return [pscustomobject]@{ StatusCode = $status; Body = $parsed; Raw = $raw; Headers = $responseHeaders }
    }
    finally { $response.Close() }
}

function Invoke-ApiRequest {
    param(
        [string]$Path,
        [string]$Method = "GET",
        [object]$Body = $null,
        [string]$Token = $null,
        [int[]]$ExpectedStatus = @(200),
        [hashtable]$ExtraHeaders = @{}
    )
    $headers = @{}
    if ($Token) { $headers["Authorization"] = "Bearer $Token" }
    foreach ($key in $ExtraHeaders.Keys) { $headers[$key] = $ExtraHeaders[$key] }
    $response = Invoke-HttpRequest -Uri "$BaseUrl$Path" -Method $Method -Headers $headers -Body $Body -ExpectedStatus $ExpectedStatus
    Write-Host ("  {0} {1} -> HTTP {2}" -f $Method, $Path, $response.StatusCode)
    return $response
}

function Invoke-StagingSql {
    param([Parameter(Mandatory = $true)][string]$Sql)
    $arguments = @("compose", "-f", $ComposeFile, "--env-file", $EnvFile, "exec", "-T", "db", "psql", "-X", "-A", "-t", "-q", "-U", "supabase_admin", "-d", "postgres", "-v", "ON_ERROR_STOP=1", "-c", $Sql)
    $output = & docker @arguments 2>&1
    if ($LASTEXITCODE -ne 0) { throw "Staging database fixture command failed (exit $LASTEXITCODE)." }
    return (($output | Out-String).Trim())
}

function Invoke-StagingSqlScalar([string]$Sql) {
    $output = Invoke-StagingSql -Sql $Sql
    $lines = @($output -split "\r?\n" | Where-Object { $_.Trim() -ne "" })
    if ($lines.Count -eq 0) { return "" }
    return $lines[$lines.Count - 1].Trim()
}

function Get-MailpitVerificationToken([string]$Email) {
    $deadline = (Get-Date).AddSeconds($TimeoutSeconds)
    while ((Get-Date) -lt $deadline) {
        try {
            $summary = Invoke-RestMethod -Uri "$MailpitUrl/api/v1/messages?limit=100" -Method Get -TimeoutSec 10
            foreach ($message in @($summary.messages)) {
                $recipients = @($message.To | ForEach-Object { if ($_.Address) { [string]$_.Address } else { [string]$_ } })
                if ($recipients -contains $Email) {
                    $detail = Invoke-RestMethod -Uri "$MailpitUrl/api/v1/message/$($message.ID)" -Method Get -TimeoutSec 10
                    $content = [string]$detail.Text + [Environment]::NewLine + [string]$detail.HTML
                    $tokenMatch = [regex]::Match($content, '#token=([A-Za-z0-9._~-]+)')
                    if ($tokenMatch.Success) { return $tokenMatch.Groups[1].Value }
                }
            }
        }
        catch { Write-Verbose "Mailpit is not ready yet." }
        Start-Sleep -Seconds 2
    }
    throw "Verification email for $Email was not captured by Mailpit within $TimeoutSeconds seconds."
}

function Upload-SmokeImage([string]$PinId, [string]$Token, [string]$FilePath) {
    $client = [System.Net.Http.HttpClient]::new()
    $client.Timeout = [TimeSpan]::FromSeconds(30)
    $client.DefaultRequestHeaders.Authorization = [System.Net.Http.Headers.AuthenticationHeaderValue]::new("Bearer", $Token)
    $multipart = [System.Net.Http.MultipartFormDataContent]::new()
    $bytes = [System.IO.File]::ReadAllBytes($FilePath)
    $fileContent = [System.Net.Http.ByteArrayContent]::new($bytes)
    $fileContent.Headers.ContentType = [System.Net.Http.Headers.MediaTypeHeaderValue]::new("image/png")
    $multipart.Add($fileContent, "image", "staging-smoke.png")
    try {
        $response = $client.PostAsync("$BaseUrl/api/pins/$PinId/image", $multipart).GetAwaiter().GetResult()
        $status = [int]$response.StatusCode
        $raw = $response.Content.ReadAsStringAsync().GetAwaiter().GetResult()
        if ($status -ne 200) { throw "Image upload returned HTTP $status." }
        $body = $raw | ConvertFrom-Json
        if (-not $body.image_url) { throw "Image upload response did not contain image_url." }
        Write-Host "  POST /api/pins/$PinId/image -> HTTP $status"
        return [string]$body.image_url
    }
    finally { $multipart.Dispose(); $client.Dispose() }
}

$createdUserId = $null
$createdProjectId = $null
$createdBoardId = $null
$createdPinId = $null
$createdScheduleId = $null
$objectPath = $null
$serviceRoleKey = $null
$testImagePath = Join-Path $env:TEMP ("pinposy-staging-smoke-" + [Guid]::NewGuid().ToString("N") + ".png")

try {
    Write-Step "Checking staging-only safety configuration."
    if ($BaseUrl -notmatch "^https://|^http://(localhost|127\.0\.0\.1)") { throw "BaseUrl must use HTTPS (HTTP is allowed only for localhost tests)." }
    if ((Read-EnvFileValue "PINTEREST_ENV") -ne "sandbox") { throw "PINTEREST_ENV must be sandbox. Real Pinterest mode is forbidden in this smoke test." }
    if ((Read-EnvFileValue "PRODAMUS_DEMO") -notin @("1", "true", "TRUE")) { throw "PRODAMUS_DEMO must be enabled. This test never creates a payment." }
    if ((Read-EnvFileValue "MAIL_SMTP_HOST") -ne "mailpit") { throw "Staging SMTP must point to the local Mailpit service." }
    if ((Read-EnvFileValue "MAIL_SMTP_ALLOW_INSECURE") -ne "true") { throw "MAIL_SMTP_ALLOW_INSECURE must be true only for the staging Mailpit sink." }
    $publicStorageOrigin = Read-EnvFileValue "SUPABASE_PUBLIC_URL"
    if (-not $publicStorageOrigin -or ([Uri]$publicStorageOrigin).Host -ne ([Uri]$BaseUrl).Host) { throw "SUPABASE_PUBLIC_URL must use the same public host as BaseUrl." }
    $serviceRoleKey = Read-EnvFileValue "SERVICE_ROLE_KEY"
    if (-not $serviceRoleKey -or $serviceRoleKey -match "[<>]") { throw "A real staging SERVICE_ROLE_KEY is required for Storage cleanup." }
    if (-not (Get-Command docker -ErrorAction SilentlyContinue)) { throw "Docker CLI is required; configure its context to the staging VPS if running remotely." }

    $health = Invoke-HttpRequest -Uri "$BaseUrl/health" -ExpectedStatus @(200)
    Write-Host "  GET /health -> HTTP $($health.StatusCode)"
    $security = Invoke-HttpRequest -Uri "$BaseUrl/" -ExpectedStatus @(200)
    foreach ($header in @("Strict-Transport-Security", "X-Content-Type-Options", "X-Frame-Options", "Referrer-Policy")) {
        if (-not $security.Headers.ContainsKey($header)) { throw "Missing security header: $header" }
    }
    Write-Host "  Security headers present."

    $cors = Invoke-HttpRequest -Uri "$BaseUrl/api/register" -Method "OPTIONS" -Headers @{ Origin = $BaseUrl; "Access-Control-Request-Method" = "POST" } -ExpectedStatus @(200, 204)
    Write-Host "  CORS preflight -> HTTP $($cors.StatusCode)"
    $unauthorized = Invoke-ApiRequest -Path "/api/projects" -ExpectedStatus @(401)
    if ($unauthorized.StatusCode -ne 401) { throw "Unauthenticated project access was not rejected." }

    Write-Step "Checking read-only billing endpoints; no payment is created."
    $plans = Invoke-ApiRequest -Path "/api/billing/plans"
    $packs = Invoke-ApiRequest -Path "/api/billing/credit-packs"
    if (-not $plans.Body -or -not $packs.Body) { throw "Billing plans or credit packs endpoint returned an empty response." }
    Write-Host "  Billing catalog is readable; no Prodamus payment request was sent."

    Write-Step "Registering a unique test user and verifying the email."
    $suffix = [Guid]::NewGuid().ToString("N")
    $testEmail = "pinposy-smoke-$suffix@example.com"
    $testPassword = "StagingSmoke!" + $suffix
    $registration = Invoke-ApiRequest -Path "/api/register" -Method "POST" -Body @{ email = $testEmail; password = $testPassword; name = "PinPosy Staging Smoke"; surname = "Test"; preferred_language = "ru"; terms_accepted = $true }
    if (-not $registration.Body) { throw "Registration response was empty." }
    $createdUserId = [string]$registration.Body.user.id
    if (-not $registration.Body.verificationEmailSent) { throw "Registration did not send the verification email to Mailpit." }

    $unverifiedLogin = Invoke-ApiRequest -Path "/api/login" -Method "POST" -Body @{ email = $testEmail; password = $testPassword } -ExpectedStatus @(403)
    if ($unverifiedLogin.StatusCode -ne 403) { throw "Unverified account was not blocked from login." }
    $verificationToken = Get-MailpitVerificationToken -Email $testEmail
    $verification = Invoke-ApiRequest -Path "/api/verify-email" -Method "POST" -Body @{ token = $verificationToken }
    if (-not $verification.Body) { throw "Email verification returned an empty response." }

    $login = Invoke-ApiRequest -Path "/api/login" -Method "POST" -Body @{ email = $testEmail; password = $testPassword }
    $accessToken = [string]$login.Body.token
    $createdUserId = [string]$login.Body.user.id
    if (-not $accessToken -or -not $createdUserId) { throw "Login response did not contain token and user id." }
    Invoke-ApiRequest -Path "/api/credits" -Token $accessToken | Out-Null

    Write-Step "Creating project and board using the authenticated API."
    $project = Invoke-ApiRequest -Path "/api/projects" -Method "POST" -Token $accessToken -ExpectedStatus @(201) -Body @{
        website_url = $null; niche = "Staging smoke test"; tone = "neutral"
        goal = "Validate authenticated project persistence without AI calls"; language = "ru"
    }
    $createdProjectId = [string]$project.Body.id
    if (-not $createdProjectId) { throw "Project creation returned no id." }

    $board = Invoke-ApiRequest -Path "/api/boards" -Method "POST" -Token $accessToken -ExpectedStatus @(201) -Body @{
        project_id = $createdProjectId; title = "Staging smoke board"
        description = "Synthetic board created by staging smoke test"; category = "education"
    }
    $createdBoardId = [string]$board.Body.id
    if (-not $createdBoardId) { throw "Board creation returned no id." }

    Write-Step "Creating a synthetic pin fixture (zero AI spend), uploading, downloading and deleting its image."
    $pinSql = "INSERT INTO public.pins (board_id, title, description, status, model_used, credits_cost, aspect_ratio) VALUES ('$createdBoardId', 'Staging smoke pin', 'Synthetic fixture; no AI generation', 'pending', 'staging-smoke-test', 0, '9:16') RETURNING id;"
    $createdPinId = Invoke-StagingSqlScalar -Sql $pinSql
    if ($createdPinId -notmatch "^[0-9a-fA-F-]{36}$") { throw "Could not create the synthetic pin fixture." }

    $pngBase64 = "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+a5m8AAAAASUVORK5CYII="
    [System.IO.File]::WriteAllBytes($testImagePath, [Convert]::FromBase64String($pngBase64))
    $imageUrl = Upload-SmokeImage -PinId $createdPinId -Token $accessToken -FilePath $testImagePath
    $imageUri = [Uri]$imageUrl
    $pathMatch = [regex]::Match($imageUri.AbsolutePath, '^/storage/v1/object/public/pin-images/(.+)$')
    if (-not $pathMatch.Success) { throw "Storage public URL does not use the expected public route." }
    $objectPath = [Uri]::UnescapeDataString($pathMatch.Groups[1].Value)

    $imageDownloadPath = Join-Path $env:TEMP ("pinposy-smoke-download-" + [Guid]::NewGuid().ToString("N") + ".png")
    try {
        Invoke-HttpRequest -Uri $imageUrl -OutFile $imageDownloadPath -ExpectedStatus @(200) | Out-Null
        if ((Get-Item $imageDownloadPath).Length -le 0) { throw "Downloaded Storage image is empty." }
    }
    finally { if (Test-Path $imageDownloadPath) { Remove-Item $imageDownloadPath -Force } }

    $pinUpdate = Invoke-ApiRequest -Path "/api/pins/$createdPinId" -Method "PATCH" -Token $accessToken -Body @{ title = "Staging smoke pin edited"; description = "Authenticated edit regression check" }
    if ($pinUpdate.Body.title -ne "Staging smoke pin edited") { throw "Pin edit did not persist." }
    $approved = Invoke-ApiRequest -Path "/api/pins/$createdPinId/status" -Method "POST" -Token $accessToken -Body @{ status = "approved" }
    if ($approved.Body.status -ne "approved") { throw "Pin approval did not persist." }

    $storageHeaders = @{ apikey = $serviceRoleKey; Authorization = "Bearer $serviceRoleKey" }
    Invoke-HttpRequest -Uri "$BaseUrl/storage/v1/object/pin-images" -Method "DELETE" -Headers $storageHeaders -Body @{ prefixes = @($objectPath) } -ExpectedStatus @(200) | Out-Null
    Invoke-HttpRequest -Uri $imageUrl -ExpectedStatus @(400, 404) | Out-Null
    Write-Host "  Storage upload/download/delete passed."

    Write-Step "Verifying scheduler fail-closed behavior without a Pinterest account or publication."
    $existingDueSchedules = [int](Invoke-StagingSqlScalar -Sql "SELECT count(*) FROM public.pin_schedules WHERE status = 'scheduled' AND scheduled_at <= now();")
    if ($existingDueSchedules -ne 0) { throw "Scheduler smoke test requires an empty due-schedule queue so it cannot process another staging user's schedule." }
    $scheduleSql = "INSERT INTO public.pin_schedules (user_id, pin_id, scheduled_at, timezone, pinterest_board_id, status) VALUES ('$createdUserId', '$createdPinId', now() - interval '1 minute', 'UTC', NULL, 'scheduled') RETURNING id;"
    $createdScheduleId = Invoke-StagingSqlScalar -Sql $scheduleSql
    if ($createdScheduleId -notmatch "^[0-9a-fA-F-]{36}$") { throw "Could not create the scheduler test fixture." }

    $schedulerDeadline = (Get-Date).AddSeconds($TimeoutSeconds)
    $scheduleState = "scheduled"
    while ((Get-Date) -lt $schedulerDeadline) {
        $scheduleState = Invoke-StagingSqlScalar -Sql "SELECT status FROM public.pin_schedules WHERE id = '$createdScheduleId';"
        if ($scheduleState -eq "failed") { break }
        Start-Sleep -Seconds 3
    }
    if ($scheduleState -ne "failed") { throw "Scheduler worker did not fail the missing-board fixture within $TimeoutSeconds seconds." }
    $lastError = Invoke-StagingSqlScalar -Sql "SELECT last_error FROM public.pin_schedules WHERE id = '$createdScheduleId';"
    if ($lastError -notmatch "Pinterest board is missing") { throw "Scheduler did not record the expected missing-board reason." }
    $attempts = Invoke-StagingSqlScalar -Sql "SELECT count(*) FROM public.pinterest_publish_attempts WHERE pin_id = '$createdPinId';"
    $publications = Invoke-StagingSqlScalar -Sql "SELECT count(*) FROM public.pinterest_publications WHERE pin_id = '$createdPinId';"
    if ([int]$attempts -ne 0 -or [int]$publications -ne 0) { throw "Scheduler smoke test unexpectedly created a Pinterest publication attempt." }
    Write-Host "  Scheduler failed closed; no Pinterest API call or publication occurred."

    Write-Step "All staging smoke scenarios passed."
    Write-Host "  Test user: $testEmail"
    Write-Host "  No AI generation, Prodamus payment, Pinterest OAuth, or Pinterest publication was performed."
}
finally {
    if (-not $SkipCleanup) {
        try {
            if ($objectPath -and $serviceRoleKey) {
                Invoke-HttpRequest -Uri "$BaseUrl/storage/v1/object/pin-images" -Method "DELETE" -Headers @{ apikey = $serviceRoleKey; Authorization = "Bearer $serviceRoleKey" } -Body @{ prefixes = @($objectPath) } -ExpectedStatus @(200, 400, 404) | Out-Null
            }
        }
        catch { Write-Warning "Storage cleanup needs manual verification." }

        try {
            $statements = @()
            if ($createdScheduleId) { $statements += "DELETE FROM public.pin_schedules WHERE id = '$createdScheduleId';" }
            if ($createdPinId) {
                $statements += "DELETE FROM public.pinterest_publish_attempts WHERE pin_id = '$createdPinId';"
                $statements += "DELETE FROM public.pinterest_publications WHERE pin_id = '$createdPinId';"
                $statements += "DELETE FROM public.pins WHERE id = '$createdPinId';"
            }
            if ($createdBoardId) { $statements += "DELETE FROM public.boards WHERE id = '$createdBoardId';" }
            if ($createdProjectId) { $statements += "DELETE FROM public.projects WHERE id = '$createdProjectId';" }
            if ($createdUserId) {
                $statements += "DELETE FROM public.auth_tokens WHERE user_id = '$createdUserId';"
                $statements += "DELETE FROM public.credit_transactions WHERE user_id = '$createdUserId';"
                $statements += "DELETE FROM public.users WHERE id = '$createdUserId';"
            }
            if ($statements.Count -gt 0) { Invoke-StagingSql -Sql ($statements -join [Environment]::NewLine) | Out-Null }
        }
        catch { Write-Warning "Database fixture cleanup needs manual verification." }
    }
    if (Test-Path $testImagePath) { Remove-Item $testImagePath -Force }
}
