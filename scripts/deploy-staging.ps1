<# 
.SYNOPSIS
    PinPosy Staging Deployment Script
    
.DESCRIPTION
    Deploys PinPosy to staging environment using docker-compose.
    Handles building images, database migrations, and service startup.
    
    This script is for STAGING ONLY. It assumes:
    - Staging server with Docker and Docker Compose
    - Staging migrations are applied by the isolated migration service
    - deploy/.env.staging configured with all secrets
    
.PREREQUISITES
    - Docker and Docker Compose v2+
    - Network access to staging PostgreSQL
    - deploy/.env.staging with all required variables
    - Domain DNS pointing to staging server (for Caddy HTTPS)

.PARAMETER ComposeFile
    Docker compose file (default: deploy/docker-compose.staging.yml)

.PARAMETER EnvFile
    Environment file (default: deploy/.env.staging)

.PARAMETER BuildOnly
    Only build images, don't deploy

.PARAMETER MigrateOnly
    Only run database migrations

.PARAMETER NoCache
    Build without Docker cache

.PARAMETER PullBaseImages
    Pull latest base images before building

.EXAMPLE
    .\scripts\deploy-staging.ps1

.EXAMPLE
    .\scripts\deploy-staging.ps1 -BuildOnly

.EXAMPLE
    .\scripts\deploy-staging.ps1 -MigrateOnly
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory=$false)]
    [string]$ComposeFile = "deploy/docker-compose.staging.yml",
    
    [Parameter(Mandatory=$false)]
    [string]$EnvFile = "deploy/.env.staging",
    
    [Parameter(Mandatory=$false)]
    [switch]$BuildOnly,
    
    [Parameter(Mandatory=$false)]
    [switch]$MigrateOnly,
    
    [Parameter(Mandatory=$false)]
    [switch]$NoCache,
    
    [Parameter(Mandatory=$false)]
    [switch]$PullBaseImages,

    [switch]$ConfirmExistingPostgres17Volume
)

# ─── Safety Preflight ────────────────────────────────────────────────────────
Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Write-Log {
    param([string]$Message, [string]$Level = "INFO")
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Write-Host "[$timestamp] [$Level] $Message"
}

function Write-ErrorLog {
    param([string]$Message)
    Write-Log $Message "ERROR"
}

function Write-SuccessLog {
    param([string]$Message)
    Write-Log $Message "SUCCESS"
}

function Test-DockerAvailable {
    try {
        $result = docker version --format '{{.Server.Version}}' 2>$null
        if ($LASTEXITCODE -eq 0) {
            Write-Log "Docker found: $result"
            return $true
        }
    } catch {
        Write-ErrorLog "Docker not found or not running"
        return $false
    }
    return $false
}

function Test-ComposeAvailable {
    try {
        $result = docker compose version 2>$null
        if ($LASTEXITCODE -eq 0) {
            $versionMatch = [regex]::Match([string]$result, 'v?(\d+)\.(\d+)\.(\d+)')
            if (-not $versionMatch.Success) {
                Write-ErrorLog "Could not parse Docker Compose version: $result"
                return $false
            }
            $major = [int]$versionMatch.Groups[1].Value
            $minor = [int]$versionMatch.Groups[2].Value
            if ($major -lt 2 -or ($major -eq 2 -and $minor -lt 20)) {
                Write-ErrorLog "Docker Compose v2.20+ is required for the staging Compose include wrapper."
                return $false
            }
            Write-Log "Docker Compose found: $result"
            return $true
        }
    } catch {
        Write-ErrorLog "Docker Compose v2 not found"
        return $false
    }
    return $false
}

function Validate-EnvFile {
    param([string]$Path)
    
    if (-not (Test-Path $Path)) {
        Write-ErrorLog "Environment file not found: $Path"
        Write-Log "Copy $Path.example to $Path and fill in all values"
        return $false
    }
    
    $content = (Get-Content $Path -Raw).TrimStart([char]0xFEFF)
    $requiredVars = @(
        "CADDY_DOMAIN",
        "CADDY_EMAIL",
        "API_EXTERNAL_URL",
        "FRONTEND_URL",
        "GOTRUE_SITE_URL",
        "POSTGRES_PASSWORD",
        "MIGRATION_DATABASE_URL",
        "JWT_SECRET",
        "ANON_KEY",
        "SERVICE_ROLE_KEY",
        "SUPABASE_URL",
        "SUPABASE_PUBLIC_URL",
        "SUPABASE_ANON_KEY",
        "SUPABASE_SERVICE_ROLE_KEY",
        "GPTUNNEL_API_KEY",
        "PRODAMUS_SHOP_ID",
        "PRODAMUS_SECRET",
        "PRODAMUS_SECRET_WEBHOOK",
        "PINTEREST_CLIENT_ID",
        "PINTEREST_CLIENT_SECRET",
        "PINTEREST_REDIRECT_URI",
        "PINTEREST_TOKEN_ENCRYPTION_KEY",
        "PINTEREST_ENV",
        "PRODAMUS_DEMO",
        "MAIL_SMTP_ALLOW_INSECURE",
        "PINPOSY_BACKEND_URL",
        "PINPOSY_SCHEDULER_SECRET",
        "MAIL_SMTP_HOST",
        "MAIL_SMTP_USER",
        "MAIL_SMTP_PASS",
        "GOTRUE_SMTP_ADMIN_EMAIL",
        "GOTRUE_SMTP_SENDER_NAME"
    )
    
    $envValues = @{}
    foreach ($line in ($content -split "\r?\n")) {
        if ($line -match '^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*?)\s*$') {
            $name = $Matches[1]
            $value = $Matches[2].Trim()
            if ($value.Length -ge 2 -and (($value.StartsWith('"') -and $value.EndsWith('"')) -or ($value.StartsWith("'") -and $value.EndsWith("'")))) {
                $value = $value.Substring(1, $value.Length - 2)
            }
            $envValues[$name] = $value
        }
    }

    $missing = @()
    foreach ($var in $requiredVars) {
        if (-not $envValues.ContainsKey($var) -or
            [string]::IsNullOrWhiteSpace([string]$envValues[$var]) -or
            [string]$envValues[$var] -match '<[^>]+>|CHANGE_ME|REPLACE_ME|PLACEHOLDER') {
            $missing += $var
        }
    }

    if ($missing.Count -gt 0) {
        Write-ErrorLog ("Missing, empty or placeholder values in " + $Path + ":")
        $missing | ForEach-Object { Write-ErrorLog ("  " + $_) }
        return $false
    }

    $fixedChecks = @(
        @{ Name = "NODE_ENV"; Pattern = '^staging$'; Message = "NODE_ENV must be staging." },
        @{ Name = "PINTEREST_ENV"; Pattern = '^sandbox$'; Message = "PINTEREST_ENV must be sandbox." },
        @{ Name = "PRODAMUS_DEMO"; Pattern = '^(1|true)$'; Message = "PRODAMUS_DEMO must be enabled in staging." },
        @{ Name = "MAIL_SMTP_HOST"; Pattern = '^mailpit$'; Message = "MAIL_SMTP_HOST must point to the staging Mailpit sink." },
        @{ Name = "MAIL_SMTP_PORT"; Pattern = '^1025$'; Message = "MAIL_SMTP_PORT must be 1025 for staging Mailpit." },
        @{ Name = "MAIL_SMTP_ALLOW_INSECURE"; Pattern = '^true$'; Message = "MAIL_SMTP_ALLOW_INSECURE must be true only for the staging Mailpit sink." },
        @{ Name = "SUPABASE_URL"; Pattern = '^http://kong:8000$'; Message = "SUPABASE_URL must use the internal staging Kong service." }
    )
    foreach ($check in $fixedChecks) {
        if ([string]$envValues[$check.Name] -notmatch $check.Pattern) {
            Write-ErrorLog $check.Message
            return $false
        }
    }

    $caddyDomain = [string]$envValues["CADDY_DOMAIN"]
    if ($caddyDomain -notmatch '^staging\.[A-Za-z0-9.-]+$') {
        Write-ErrorLog "CADDY_DOMAIN must be a dedicated staging subdomain, never the production apex."
        return $false
    }
    $publicOrigin = "https://$caddyDomain"
    foreach ($name in @("API_EXTERNAL_URL", "FRONTEND_URL", "GOTRUE_SITE_URL", "SUPABASE_PUBLIC_URL", "PINPOSY_BACKEND_URL")) {
        if ([string]$envValues[$name] -ne $publicOrigin) {
            Write-ErrorLog "$name must equal the dedicated staging origin configured in CADDY_DOMAIN."
            return $false
        }
    }
    $redirectUri = [string]$envValues["PINTEREST_REDIRECT_URI"]
    if (-not $redirectUri.StartsWith("$publicOrigin/")) {
        Write-ErrorLog "PINTEREST_REDIRECT_URI must point to the dedicated staging origin."
        return $false
    }

    Write-SuccessLog "Environment file validation passed"
    return $true
}

function Test-ExistingPostgresVolume {
    param([switch]$ConfirmExistingPostgres17Volume)

    $volumeName = "pinposy-staging_db_data"
    $null = & docker volume inspect $volumeName 2>$null
    if ($LASTEXITCODE -eq 0 -and -not $ConfirmExistingPostgres17Volume) {
        Write-ErrorLog "Existing PostgreSQL volume '$volumeName' detected. The staging image is PostgreSQL 17; do not reuse a PostgreSQL 15 volume."
        Write-Log "Inspect it with: docker run --rm -v $($volumeName):/data:ro alpine:3.21 cat /data/PG_VERSION"
        Write-Log "Back up and migrate existing data separately, or rerun only after confirming the volume is PostgreSQL 17 with -ConfirmExistingPostgres17Volume."
        return $false
    }
    if ($LASTEXITCODE -eq 0) {
        Write-Warning "Existing PostgreSQL volume explicitly accepted; verify PG_VERSION=17 and a recent off-site backup before proceeding."
    }
    return $true
}

function Build-Images {
    param([string]$ComposeFile, [string]$EnvFile, [bool]$NoCache, [bool]$PullBaseImages)
    
    Write-Log "Building Docker images..."
    
    $args = @("compose", "-f", $ComposeFile, "--env-file", $EnvFile, "build")
    if ($NoCache) { $args += "--no-cache" }
    if ($PullBaseImages) { $args += "--pull" }
    
    $result = & docker @args 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Build failed: $result"
        return $false
    }
    
    Write-SuccessLog "Application images built successfully"

    $migrationBuild = & docker compose -f $ComposeFile --env-file $EnvFile --profile tools build migration 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Migration image build failed: $migrationBuild"
        return $false
    }

    Write-SuccessLog "Migration image built successfully"
    return $true
}

function Run-Migrations {
    param([string]$ComposeFile, [string]$EnvFile)

    Write-Log "Running isolated staging migration job..."

    $result = & docker compose -f $ComposeFile --env-file $EnvFile --profile tools run --rm migration 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Migrations failed: $result"
        return $false
    }

    Write-SuccessLog "Staging migrations completed successfully"
    return $true
}

function Deploy-Services {
    param([string]$ComposeFile, [string]$EnvFile)
    
    Write-Log "Starting staging services..."
    
    $result = docker compose -f $ComposeFile --env-file $EnvFile up -d 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Deploy failed: $result"
        return $false
    }
    
    Write-SuccessLog "Services started"
    return $true
}

function Wait-Healthy {
    param([string]$ComposeFile, [string]$EnvFile, [int]$TimeoutSeconds = 300)
    
    Write-Log "Waiting for services to become healthy (timeout: ${TimeoutSeconds}s)..."
    
    $startTime = Get-Date
    $services = @("backend", "supabase-ready", "worker-publish", "worker-account-deletion", "web")
    $runningOnly = @("worker-publish", "worker-account-deletion")

    do {
        $allHealthy = $true
        foreach ($service in $services) {
            $result = docker compose -f $ComposeFile --env-file $EnvFile ps --format json $service 2>$null
            if ($LASTEXITCODE -eq 0 -and $result) {
                $status = $result | ConvertFrom-Json
                if ($service -in $runningOnly) {
                    $state = if ($status.State) { $status.State } else { "unknown" }
                    if ($state -ne "running") {
                        $allHealthy = $false
                        Write-Log ("  " + $service + ": state=" + $state)
                    }
                } else {
                    $health = if ($status.Health) { $status.Health } else { "unknown" }
                    if ($health -ne "healthy") {
                        $allHealthy = $false
                        Write-Log ("  " + $service + ": health=" + $health)
                    }
                }
            } else {
                $allHealthy = $false
                Write-Log ("  " + $service + ": not running")
            }
        }
        
        if ($allHealthy) {
            Write-SuccessLog "All services healthy!"
            return $true
        }
        
        $elapsed = (Get-Date) - $startTime
        if ($elapsed.TotalSeconds -gt $TimeoutSeconds) {
            Write-ErrorLog "Timeout waiting for healthy services"
            return $false
        }
        
        Start-Sleep -Seconds 5
    } while ($true)
}

function Show-Status {
    param([string]$ComposeFile, [string]$EnvFile)
    
    Write-Log "=== Service Status ==="
    docker compose -f $ComposeFile --env-file $EnvFile ps --format "table {{.Name}}\t{{.Status}}\t{{.Ports}}"
    
    Write-Log ""
    Write-Log "=== Logs (last 50 lines) ==="
    docker compose -f $ComposeFile --env-file $EnvFile logs --tail=50
}

# ─── Main ────────────────────────────────────────────────────────────────────

Write-Log "=== PinPosy Staging Deployment ==="
Write-Log "Started at $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"

# Preflight checks
if (-not (Test-DockerAvailable)) { exit 1 }
if (-not (Test-ComposeAvailable)) { exit 1 }
if (-not (Validate-EnvFile -Path $EnvFile)) { exit 1 }
if (-not (Test-ExistingPostgresVolume -ConfirmExistingPostgres17Volume:$ConfirmExistingPostgres17Volume)) { exit 1 }

# Resolve paths
$composeFile = Resolve-Path $ComposeFile
$envFile = Resolve-Path $EnvFile

Write-Log "Compose file: $composeFile"
Write-Log "Env file: $envFile"

# Build images
if (-not (Build-Images -ComposeFile $composeFile -EnvFile $envFile -NoCache $NoCache -PullBaseImages $PullBaseImages)) {
    exit 1
}

if ($BuildOnly) {
    Write-SuccessLog "Build completed (BuildOnly mode)"
    exit 0
}

# Run migrations
if (-not (Run-Migrations -ComposeFile $composeFile -EnvFile $envFile)) {
    exit 1
}

if ($MigrateOnly) {
    Write-SuccessLog "Migrations completed (MigrateOnly mode)"
    exit 0
}

# Deploy services
if (-not (Deploy-Services -ComposeFile $composeFile -EnvFile $envFile)) {
    exit 1
}

# Wait for healthy
if (-not (Wait-Healthy -ComposeFile $composeFile -EnvFile $envFile)) {
    Write-Log "Services may still be starting. Check logs with:"
    Write-Log "  docker compose -f $composeFile --env-file $envFile logs -f"
    exit 1
}

# Show status
Show-Status -ComposeFile $composeFile -EnvFile $envFile

Write-SuccessLog "=== Staging Deployment COMPLETED ==="
$domain = (Get-Content $envFile -Raw | Select-String 'CADDY_DOMAIN="([^"]+)"' | ForEach-Object { $_.Matches.Groups[1].Value })
Write-Log ("Staging URL: https://" + $domain)
Write-Log ("API Health: https://" + $domain + "/health"); Message = "PINTEREST_ENV must be sandbox." },
        @{ Pattern = '(?m)^PRODAMUS_DEMO\s*=\s*"?1"?\s*
    return $true
}

function Test-ExistingPostgresVolume {
    param([switch]$ConfirmExistingPostgres17Volume)

    $volumeName = "pinposy-staging_db_data"
    $null = & docker volume inspect $volumeName 2>$null
    if ($LASTEXITCODE -eq 0 -and -not $ConfirmExistingPostgres17Volume) {
        Write-ErrorLog "Existing PostgreSQL volume '$volumeName' detected. The staging image is PostgreSQL 17; do not reuse a PostgreSQL 15 volume."
        Write-Log "Inspect it with: docker run --rm -v $($volumeName):/data:ro alpine:3.21 cat /data/PG_VERSION"
        Write-Log "Back up and migrate existing data separately, or rerun only after confirming the volume is PostgreSQL 17 with -ConfirmExistingPostgres17Volume."
        return $false
    }
    if ($LASTEXITCODE -eq 0) {
        Write-Warning "Existing PostgreSQL volume explicitly accepted; verify PG_VERSION=17 and a recent off-site backup before proceeding."
    }
    return $true
}

function Build-Images {
    param([string]$ComposeFile, [string]$EnvFile, [bool]$NoCache, [bool]$PullBaseImages)
    
    Write-Log "Building Docker images..."
    
    $args = @("compose", "-f", $ComposeFile, "--env-file", $EnvFile, "build")
    if ($NoCache) { $args += "--no-cache" }
    if ($PullBaseImages) { $args += "--pull" }
    
    $result = & docker @args 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Build failed: $result"
        return $false
    }
    
    Write-SuccessLog "Application images built successfully"

    $migrationBuild = & docker compose -f $ComposeFile --env-file $EnvFile --profile tools build migration 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Migration image build failed: $migrationBuild"
        return $false
    }

    Write-SuccessLog "Migration image built successfully"
    return $true
}

function Run-Migrations {
    param([string]$ComposeFile, [string]$EnvFile)

    Write-Log "Running isolated staging migration job..."

    $result = & docker compose -f $ComposeFile --env-file $EnvFile --profile tools run --rm migration 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Migrations failed: $result"
        return $false
    }

    Write-SuccessLog "Staging migrations completed successfully"
    return $true
}

function Deploy-Services {
    param([string]$ComposeFile, [string]$EnvFile)
    
    Write-Log "Starting staging services..."
    
    $result = docker compose -f $ComposeFile --env-file $EnvFile up -d 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Deploy failed: $result"
        return $false
    }
    
    Write-SuccessLog "Services started"
    return $true
}

function Wait-Healthy {
    param([string]$ComposeFile, [string]$EnvFile, [int]$TimeoutSeconds = 300)
    
    Write-Log "Waiting for services to become healthy (timeout: ${TimeoutSeconds}s)..."
    
    $startTime = Get-Date
    $services = @("backend", "supabase-ready", "worker-publish", "worker-account-deletion", "schedule-cron", "web")
    $runningOnly = @("worker-publish", "worker-account-deletion", "schedule-cron")

    do {
        $allHealthy = $true
        foreach ($service in $services) {
            $result = docker compose -f $ComposeFile --env-file $EnvFile ps --format json $service 2>$null
            if ($LASTEXITCODE -eq 0 -and $result) {
                $status = $result | ConvertFrom-Json
                if ($service -in $runningOnly) {
                    $state = if ($status.State) { $status.State } else { "unknown" }
                    if ($state -ne "running") {
                        $allHealthy = $false
                        Write-Log ("  " + $service + ": state=" + $state)
                    }
                } else {
                    $health = if ($status.Health) { $status.Health } else { "unknown" }
                    if ($health -ne "healthy") {
                        $allHealthy = $false
                        Write-Log ("  " + $service + ": health=" + $health)
                    }
                }
            } else {
                $allHealthy = $false
                Write-Log ("  " + $service + ": not running")
            }
        }
        
        if ($allHealthy) {
            Write-SuccessLog "All services healthy!"
            return $true
        }
        
        $elapsed = (Get-Date) - $startTime
        if ($elapsed.TotalSeconds -gt $TimeoutSeconds) {
            Write-ErrorLog "Timeout waiting for healthy services"
            return $false
        }
        
        Start-Sleep -Seconds 5
    } while ($true)
}

function Show-Status {
    param([string]$ComposeFile, [string]$EnvFile)
    
    Write-Log "=== Service Status ==="
    docker compose -f $ComposeFile --env-file $EnvFile ps --format "table {{.Name}}\t{{.Status}}\t{{.Ports}}"
    
    Write-Log ""
    Write-Log "=== Logs (last 50 lines) ==="
    docker compose -f $ComposeFile --env-file $EnvFile logs --tail=50
}

# ─── Main ────────────────────────────────────────────────────────────────────

Write-Log "=== PinPosy Staging Deployment ==="
Write-Log "Started at $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"

# Preflight checks
if (-not (Test-DockerAvailable)) { exit 1 }
if (-not (Test-ComposeAvailable)) { exit 1 }
if (-not (Validate-EnvFile -Path $EnvFile)) { exit 1 }
if (-not (Test-ExistingPostgresVolume -ConfirmExistingPostgres17Volume:$ConfirmExistingPostgres17Volume)) { exit 1 }

# Resolve paths
$composeFile = Resolve-Path $ComposeFile
$envFile = Resolve-Path $EnvFile

Write-Log "Compose file: $composeFile"
Write-Log "Env file: $envFile"

# Build images
if (-not (Build-Images -ComposeFile $composeFile -EnvFile $envFile -NoCache $NoCache -PullBaseImages $PullBaseImages)) {
    exit 1
}

if ($BuildOnly) {
    Write-SuccessLog "Build completed (BuildOnly mode)"
    exit 0
}

# Run migrations
if (-not (Run-Migrations -ComposeFile $composeFile -EnvFile $envFile)) {
    exit 1
}

if ($MigrateOnly) {
    Write-SuccessLog "Migrations completed (MigrateOnly mode)"
    exit 0
}

# Deploy services
if (-not (Deploy-Services -ComposeFile $composeFile -EnvFile $envFile)) {
    exit 1
}

# Wait for healthy
if (-not (Wait-Healthy -ComposeFile $composeFile -EnvFile $envFile)) {
    Write-Log "Services may still be starting. Check logs with:"
    Write-Log "  docker compose -f $composeFile --env-file $envFile logs -f"
    exit 1
}

# Show status
Show-Status -ComposeFile $composeFile -EnvFile $envFile

Write-SuccessLog "=== Staging Deployment COMPLETED ==="
$domain = (Get-Content $envFile -Raw | Select-String 'CADDY_DOMAIN="([^"]+)"' | ForEach-Object { $_.Matches.Groups[1].Value })
Write-Log ("Staging URL: https://" + $domain)
Write-Log ("API Health: https://" + $domain + "/health"); Message = "PRODAMUS_DEMO must be 1; real payments are forbidden in staging." },
        @{ Pattern = '(?m)^MAIL_SMTP_HOST\s*=\s*"?mailpit"?\s*
    return $true
}

function Test-ExistingPostgresVolume {
    param([switch]$ConfirmExistingPostgres17Volume)

    $volumeName = "pinposy-staging_db_data"
    $null = & docker volume inspect $volumeName 2>$null
    if ($LASTEXITCODE -eq 0 -and -not $ConfirmExistingPostgres17Volume) {
        Write-ErrorLog "Existing PostgreSQL volume '$volumeName' detected. The staging image is PostgreSQL 17; do not reuse a PostgreSQL 15 volume."
        Write-Log "Inspect it with: docker run --rm -v $($volumeName):/data:ro alpine:3.21 cat /data/PG_VERSION"
        Write-Log "Back up and migrate existing data separately, or rerun only after confirming the volume is PostgreSQL 17 with -ConfirmExistingPostgres17Volume."
        return $false
    }
    if ($LASTEXITCODE -eq 0) {
        Write-Warning "Existing PostgreSQL volume explicitly accepted; verify PG_VERSION=17 and a recent off-site backup before proceeding."
    }
    return $true
}

function Build-Images {
    param([string]$ComposeFile, [string]$EnvFile, [bool]$NoCache, [bool]$PullBaseImages)
    
    Write-Log "Building Docker images..."
    
    $args = @("compose", "-f", $ComposeFile, "--env-file", $EnvFile, "build")
    if ($NoCache) { $args += "--no-cache" }
    if ($PullBaseImages) { $args += "--pull" }
    
    $result = & docker @args 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Build failed: $result"
        return $false
    }
    
    Write-SuccessLog "Application images built successfully"

    $migrationBuild = & docker compose -f $ComposeFile --env-file $EnvFile --profile tools build migration 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Migration image build failed: $migrationBuild"
        return $false
    }

    Write-SuccessLog "Migration image built successfully"
    return $true
}

function Run-Migrations {
    param([string]$ComposeFile, [string]$EnvFile)

    Write-Log "Running isolated staging migration job..."

    $result = & docker compose -f $ComposeFile --env-file $EnvFile --profile tools run --rm migration 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Migrations failed: $result"
        return $false
    }

    Write-SuccessLog "Staging migrations completed successfully"
    return $true
}

function Deploy-Services {
    param([string]$ComposeFile, [string]$EnvFile)
    
    Write-Log "Starting staging services..."
    
    $result = docker compose -f $ComposeFile --env-file $EnvFile up -d 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Deploy failed: $result"
        return $false
    }
    
    Write-SuccessLog "Services started"
    return $true
}

function Wait-Healthy {
    param([string]$ComposeFile, [string]$EnvFile, [int]$TimeoutSeconds = 300)
    
    Write-Log "Waiting for services to become healthy (timeout: ${TimeoutSeconds}s)..."
    
    $startTime = Get-Date
    $services = @("backend", "supabase-ready", "worker-publish", "worker-account-deletion", "schedule-cron", "web")
    $runningOnly = @("worker-publish", "worker-account-deletion", "schedule-cron")

    do {
        $allHealthy = $true
        foreach ($service in $services) {
            $result = docker compose -f $ComposeFile --env-file $EnvFile ps --format json $service 2>$null
            if ($LASTEXITCODE -eq 0 -and $result) {
                $status = $result | ConvertFrom-Json
                if ($service -in $runningOnly) {
                    $state = if ($status.State) { $status.State } else { "unknown" }
                    if ($state -ne "running") {
                        $allHealthy = $false
                        Write-Log ("  " + $service + ": state=" + $state)
                    }
                } else {
                    $health = if ($status.Health) { $status.Health } else { "unknown" }
                    if ($health -ne "healthy") {
                        $allHealthy = $false
                        Write-Log ("  " + $service + ": health=" + $health)
                    }
                }
            } else {
                $allHealthy = $false
                Write-Log ("  " + $service + ": not running")
            }
        }
        
        if ($allHealthy) {
            Write-SuccessLog "All services healthy!"
            return $true
        }
        
        $elapsed = (Get-Date) - $startTime
        if ($elapsed.TotalSeconds -gt $TimeoutSeconds) {
            Write-ErrorLog "Timeout waiting for healthy services"
            return $false
        }
        
        Start-Sleep -Seconds 5
    } while ($true)
}

function Show-Status {
    param([string]$ComposeFile, [string]$EnvFile)
    
    Write-Log "=== Service Status ==="
    docker compose -f $ComposeFile --env-file $EnvFile ps --format "table {{.Name}}\t{{.Status}}\t{{.Ports}}"
    
    Write-Log ""
    Write-Log "=== Logs (last 50 lines) ==="
    docker compose -f $ComposeFile --env-file $EnvFile logs --tail=50
}

# ─── Main ────────────────────────────────────────────────────────────────────

Write-Log "=== PinPosy Staging Deployment ==="
Write-Log "Started at $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"

# Preflight checks
if (-not (Test-DockerAvailable)) { exit 1 }
if (-not (Test-ComposeAvailable)) { exit 1 }
if (-not (Validate-EnvFile -Path $EnvFile)) { exit 1 }
if (-not (Test-ExistingPostgresVolume -ConfirmExistingPostgres17Volume:$ConfirmExistingPostgres17Volume)) { exit 1 }

# Resolve paths
$composeFile = Resolve-Path $ComposeFile
$envFile = Resolve-Path $EnvFile

Write-Log "Compose file: $composeFile"
Write-Log "Env file: $envFile"

# Build images
if (-not (Build-Images -ComposeFile $composeFile -EnvFile $envFile -NoCache $NoCache -PullBaseImages $PullBaseImages)) {
    exit 1
}

if ($BuildOnly) {
    Write-SuccessLog "Build completed (BuildOnly mode)"
    exit 0
}

# Run migrations
if (-not (Run-Migrations -ComposeFile $composeFile -EnvFile $envFile)) {
    exit 1
}

if ($MigrateOnly) {
    Write-SuccessLog "Migrations completed (MigrateOnly mode)"
    exit 0
}

# Deploy services
if (-not (Deploy-Services -ComposeFile $composeFile -EnvFile $envFile)) {
    exit 1
}

# Wait for healthy
if (-not (Wait-Healthy -ComposeFile $composeFile -EnvFile $envFile)) {
    Write-Log "Services may still be starting. Check logs with:"
    Write-Log "  docker compose -f $composeFile --env-file $envFile logs -f"
    exit 1
}

# Show status
Show-Status -ComposeFile $composeFile -EnvFile $envFile

Write-SuccessLog "=== Staging Deployment COMPLETED ==="
$domain = (Get-Content $envFile -Raw | Select-String 'CADDY_DOMAIN="([^"]+)"' | ForEach-Object { $_.Matches.Groups[1].Value })
Write-Log ("Staging URL: https://" + $domain)
Write-Log ("API Health: https://" + $domain + "/health"); Message = "MAIL_SMTP_HOST must point to the staging Mailpit sink." },
        @{ Pattern = '(?m)^MAIL_SMTP_PORT\s*=\s*"?1025"?\s*
    return $true
}

function Test-ExistingPostgresVolume {
    param([switch]$ConfirmExistingPostgres17Volume)

    $volumeName = "pinposy-staging_db_data"
    $null = & docker volume inspect $volumeName 2>$null
    if ($LASTEXITCODE -eq 0 -and -not $ConfirmExistingPostgres17Volume) {
        Write-ErrorLog "Existing PostgreSQL volume '$volumeName' detected. The staging image is PostgreSQL 17; do not reuse a PostgreSQL 15 volume."
        Write-Log "Inspect it with: docker run --rm -v $($volumeName):/data:ro alpine:3.21 cat /data/PG_VERSION"
        Write-Log "Back up and migrate existing data separately, or rerun only after confirming the volume is PostgreSQL 17 with -ConfirmExistingPostgres17Volume."
        return $false
    }
    if ($LASTEXITCODE -eq 0) {
        Write-Warning "Existing PostgreSQL volume explicitly accepted; verify PG_VERSION=17 and a recent off-site backup before proceeding."
    }
    return $true
}

function Build-Images {
    param([string]$ComposeFile, [string]$EnvFile, [bool]$NoCache, [bool]$PullBaseImages)
    
    Write-Log "Building Docker images..."
    
    $args = @("compose", "-f", $ComposeFile, "--env-file", $EnvFile, "build")
    if ($NoCache) { $args += "--no-cache" }
    if ($PullBaseImages) { $args += "--pull" }
    
    $result = & docker @args 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Build failed: $result"
        return $false
    }
    
    Write-SuccessLog "Application images built successfully"

    $migrationBuild = & docker compose -f $ComposeFile --env-file $EnvFile --profile tools build migration 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Migration image build failed: $migrationBuild"
        return $false
    }

    Write-SuccessLog "Migration image built successfully"
    return $true
}

function Run-Migrations {
    param([string]$ComposeFile, [string]$EnvFile)

    Write-Log "Running isolated staging migration job..."

    $result = & docker compose -f $ComposeFile --env-file $EnvFile --profile tools run --rm migration 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Migrations failed: $result"
        return $false
    }

    Write-SuccessLog "Staging migrations completed successfully"
    return $true
}

function Deploy-Services {
    param([string]$ComposeFile, [string]$EnvFile)
    
    Write-Log "Starting staging services..."
    
    $result = docker compose -f $ComposeFile --env-file $EnvFile up -d 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Deploy failed: $result"
        return $false
    }
    
    Write-SuccessLog "Services started"
    return $true
}

function Wait-Healthy {
    param([string]$ComposeFile, [string]$EnvFile, [int]$TimeoutSeconds = 300)
    
    Write-Log "Waiting for services to become healthy (timeout: ${TimeoutSeconds}s)..."
    
    $startTime = Get-Date
    $services = @("backend", "supabase-ready", "worker-publish", "worker-account-deletion", "schedule-cron", "web")
    $runningOnly = @("worker-publish", "worker-account-deletion", "schedule-cron")

    do {
        $allHealthy = $true
        foreach ($service in $services) {
            $result = docker compose -f $ComposeFile --env-file $EnvFile ps --format json $service 2>$null
            if ($LASTEXITCODE -eq 0 -and $result) {
                $status = $result | ConvertFrom-Json
                if ($service -in $runningOnly) {
                    $state = if ($status.State) { $status.State } else { "unknown" }
                    if ($state -ne "running") {
                        $allHealthy = $false
                        Write-Log ("  " + $service + ": state=" + $state)
                    }
                } else {
                    $health = if ($status.Health) { $status.Health } else { "unknown" }
                    if ($health -ne "healthy") {
                        $allHealthy = $false
                        Write-Log ("  " + $service + ": health=" + $health)
                    }
                }
            } else {
                $allHealthy = $false
                Write-Log ("  " + $service + ": not running")
            }
        }
        
        if ($allHealthy) {
            Write-SuccessLog "All services healthy!"
            return $true
        }
        
        $elapsed = (Get-Date) - $startTime
        if ($elapsed.TotalSeconds -gt $TimeoutSeconds) {
            Write-ErrorLog "Timeout waiting for healthy services"
            return $false
        }
        
        Start-Sleep -Seconds 5
    } while ($true)
}

function Show-Status {
    param([string]$ComposeFile, [string]$EnvFile)
    
    Write-Log "=== Service Status ==="
    docker compose -f $ComposeFile --env-file $EnvFile ps --format "table {{.Name}}\t{{.Status}}\t{{.Ports}}"
    
    Write-Log ""
    Write-Log "=== Logs (last 50 lines) ==="
    docker compose -f $ComposeFile --env-file $EnvFile logs --tail=50
}

# ─── Main ────────────────────────────────────────────────────────────────────

Write-Log "=== PinPosy Staging Deployment ==="
Write-Log "Started at $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"

# Preflight checks
if (-not (Test-DockerAvailable)) { exit 1 }
if (-not (Test-ComposeAvailable)) { exit 1 }
if (-not (Validate-EnvFile -Path $EnvFile)) { exit 1 }
if (-not (Test-ExistingPostgresVolume -ConfirmExistingPostgres17Volume:$ConfirmExistingPostgres17Volume)) { exit 1 }

# Resolve paths
$composeFile = Resolve-Path $ComposeFile
$envFile = Resolve-Path $EnvFile

Write-Log "Compose file: $composeFile"
Write-Log "Env file: $envFile"

# Build images
if (-not (Build-Images -ComposeFile $composeFile -EnvFile $envFile -NoCache $NoCache -PullBaseImages $PullBaseImages)) {
    exit 1
}

if ($BuildOnly) {
    Write-SuccessLog "Build completed (BuildOnly mode)"
    exit 0
}

# Run migrations
if (-not (Run-Migrations -ComposeFile $composeFile -EnvFile $envFile)) {
    exit 1
}

if ($MigrateOnly) {
    Write-SuccessLog "Migrations completed (MigrateOnly mode)"
    exit 0
}

# Deploy services
if (-not (Deploy-Services -ComposeFile $composeFile -EnvFile $envFile)) {
    exit 1
}

# Wait for healthy
if (-not (Wait-Healthy -ComposeFile $composeFile -EnvFile $envFile)) {
    Write-Log "Services may still be starting. Check logs with:"
    Write-Log "  docker compose -f $composeFile --env-file $envFile logs -f"
    exit 1
}

# Show status
Show-Status -ComposeFile $composeFile -EnvFile $envFile

Write-SuccessLog "=== Staging Deployment COMPLETED ==="
$domain = (Get-Content $envFile -Raw | Select-String 'CADDY_DOMAIN="([^"]+)"' | ForEach-Object { $_.Matches.Groups[1].Value })
Write-Log ("Staging URL: https://" + $domain)
Write-Log ("API Health: https://" + $domain + "/health"); Message = "MAIL_SMTP_PORT must be 1025 for staging Mailpit." },
        @{ Pattern = '(?m)^MAIL_SMTP_ALLOW_INSECURE\s*=\s*"?true"?\s*
    return $true
}

function Test-ExistingPostgresVolume {
    param([switch]$ConfirmExistingPostgres17Volume)

    $volumeName = "pinposy-staging_db_data"
    $null = & docker volume inspect $volumeName 2>$null
    if ($LASTEXITCODE -eq 0 -and -not $ConfirmExistingPostgres17Volume) {
        Write-ErrorLog "Existing PostgreSQL volume '$volumeName' detected. The staging image is PostgreSQL 17; do not reuse a PostgreSQL 15 volume."
        Write-Log "Inspect it with: docker run --rm -v $($volumeName):/data:ro alpine:3.21 cat /data/PG_VERSION"
        Write-Log "Back up and migrate existing data separately, or rerun only after confirming the volume is PostgreSQL 17 with -ConfirmExistingPostgres17Volume."
        return $false
    }
    if ($LASTEXITCODE -eq 0) {
        Write-Warning "Existing PostgreSQL volume explicitly accepted; verify PG_VERSION=17 and a recent off-site backup before proceeding."
    }
    return $true
}

function Build-Images {
    param([string]$ComposeFile, [string]$EnvFile, [bool]$NoCache, [bool]$PullBaseImages)
    
    Write-Log "Building Docker images..."
    
    $args = @("compose", "-f", $ComposeFile, "--env-file", $EnvFile, "build")
    if ($NoCache) { $args += "--no-cache" }
    if ($PullBaseImages) { $args += "--pull" }
    
    $result = & docker @args 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Build failed: $result"
        return $false
    }
    
    Write-SuccessLog "Application images built successfully"

    $migrationBuild = & docker compose -f $ComposeFile --env-file $EnvFile --profile tools build migration 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Migration image build failed: $migrationBuild"
        return $false
    }

    Write-SuccessLog "Migration image built successfully"
    return $true
}

function Run-Migrations {
    param([string]$ComposeFile, [string]$EnvFile)

    Write-Log "Running isolated staging migration job..."

    $result = & docker compose -f $ComposeFile --env-file $EnvFile --profile tools run --rm migration 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Migrations failed: $result"
        return $false
    }

    Write-SuccessLog "Staging migrations completed successfully"
    return $true
}

function Deploy-Services {
    param([string]$ComposeFile, [string]$EnvFile)
    
    Write-Log "Starting staging services..."
    
    $result = docker compose -f $ComposeFile --env-file $EnvFile up -d 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Deploy failed: $result"
        return $false
    }
    
    Write-SuccessLog "Services started"
    return $true
}

function Wait-Healthy {
    param([string]$ComposeFile, [string]$EnvFile, [int]$TimeoutSeconds = 300)
    
    Write-Log "Waiting for services to become healthy (timeout: ${TimeoutSeconds}s)..."
    
    $startTime = Get-Date
    $services = @("backend", "supabase-ready", "worker-publish", "worker-account-deletion", "schedule-cron", "web")
    $runningOnly = @("worker-publish", "worker-account-deletion", "schedule-cron")

    do {
        $allHealthy = $true
        foreach ($service in $services) {
            $result = docker compose -f $ComposeFile --env-file $EnvFile ps --format json $service 2>$null
            if ($LASTEXITCODE -eq 0 -and $result) {
                $status = $result | ConvertFrom-Json
                if ($service -in $runningOnly) {
                    $state = if ($status.State) { $status.State } else { "unknown" }
                    if ($state -ne "running") {
                        $allHealthy = $false
                        Write-Log ("  " + $service + ": state=" + $state)
                    }
                } else {
                    $health = if ($status.Health) { $status.Health } else { "unknown" }
                    if ($health -ne "healthy") {
                        $allHealthy = $false
                        Write-Log ("  " + $service + ": health=" + $health)
                    }
                }
            } else {
                $allHealthy = $false
                Write-Log ("  " + $service + ": not running")
            }
        }
        
        if ($allHealthy) {
            Write-SuccessLog "All services healthy!"
            return $true
        }
        
        $elapsed = (Get-Date) - $startTime
        if ($elapsed.TotalSeconds -gt $TimeoutSeconds) {
            Write-ErrorLog "Timeout waiting for healthy services"
            return $false
        }
        
        Start-Sleep -Seconds 5
    } while ($true)
}

function Show-Status {
    param([string]$ComposeFile, [string]$EnvFile)
    
    Write-Log "=== Service Status ==="
    docker compose -f $ComposeFile --env-file $EnvFile ps --format "table {{.Name}}\t{{.Status}}\t{{.Ports}}"
    
    Write-Log ""
    Write-Log "=== Logs (last 50 lines) ==="
    docker compose -f $ComposeFile --env-file $EnvFile logs --tail=50
}

# ─── Main ────────────────────────────────────────────────────────────────────

Write-Log "=== PinPosy Staging Deployment ==="
Write-Log "Started at $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"

# Preflight checks
if (-not (Test-DockerAvailable)) { exit 1 }
if (-not (Test-ComposeAvailable)) { exit 1 }
if (-not (Validate-EnvFile -Path $EnvFile)) { exit 1 }
if (-not (Test-ExistingPostgresVolume -ConfirmExistingPostgres17Volume:$ConfirmExistingPostgres17Volume)) { exit 1 }

# Resolve paths
$composeFile = Resolve-Path $ComposeFile
$envFile = Resolve-Path $EnvFile

Write-Log "Compose file: $composeFile"
Write-Log "Env file: $envFile"

# Build images
if (-not (Build-Images -ComposeFile $composeFile -EnvFile $envFile -NoCache $NoCache -PullBaseImages $PullBaseImages)) {
    exit 1
}

if ($BuildOnly) {
    Write-SuccessLog "Build completed (BuildOnly mode)"
    exit 0
}

# Run migrations
if (-not (Run-Migrations -ComposeFile $composeFile -EnvFile $envFile)) {
    exit 1
}

if ($MigrateOnly) {
    Write-SuccessLog "Migrations completed (MigrateOnly mode)"
    exit 0
}

# Deploy services
if (-not (Deploy-Services -ComposeFile $composeFile -EnvFile $envFile)) {
    exit 1
}

# Wait for healthy
if (-not (Wait-Healthy -ComposeFile $composeFile -EnvFile $envFile)) {
    Write-Log "Services may still be starting. Check logs with:"
    Write-Log "  docker compose -f $composeFile --env-file $envFile logs -f"
    exit 1
}

# Show status
Show-Status -ComposeFile $composeFile -EnvFile $envFile

Write-SuccessLog "=== Staging Deployment COMPLETED ==="
$domain = (Get-Content $envFile -Raw | Select-String 'CADDY_DOMAIN="([^"]+)"' | ForEach-Object { $_.Matches.Groups[1].Value })
Write-Log ("Staging URL: https://" + $domain)
Write-Log ("API Health: https://" + $domain + "/health"); Message = "MAIL_SMTP_ALLOW_INSECURE must be true only for the staging Mailpit sink." }
    )
    foreach ($check in $safetyChecks) {
        if ($content -notmatch $check.Pattern) {
            Write-ErrorLog $check.Message
            return $false
        }
    }

    Write-SuccessLog "Environment file validation passed"
    return $true
}

function Test-ExistingPostgresVolume {
    param([switch]$ConfirmExistingPostgres17Volume)

    $volumeName = "pinposy-staging_db_data"
    $null = & docker volume inspect $volumeName 2>$null
    if ($LASTEXITCODE -eq 0 -and -not $ConfirmExistingPostgres17Volume) {
        Write-ErrorLog "Existing PostgreSQL volume '$volumeName' detected. The staging image is PostgreSQL 17; do not reuse a PostgreSQL 15 volume."
        Write-Log "Inspect it with: docker run --rm -v $($volumeName):/data:ro alpine:3.21 cat /data/PG_VERSION"
        Write-Log "Back up and migrate existing data separately, or rerun only after confirming the volume is PostgreSQL 17 with -ConfirmExistingPostgres17Volume."
        return $false
    }
    if ($LASTEXITCODE -eq 0) {
        Write-Warning "Existing PostgreSQL volume explicitly accepted; verify PG_VERSION=17 and a recent off-site backup before proceeding."
    }
    return $true
}

function Build-Images {
    param([string]$ComposeFile, [string]$EnvFile, [bool]$NoCache, [bool]$PullBaseImages)
    
    Write-Log "Building Docker images..."
    
    $args = @("compose", "-f", $ComposeFile, "--env-file", $EnvFile, "build")
    if ($NoCache) { $args += "--no-cache" }
    if ($PullBaseImages) { $args += "--pull" }
    
    $result = & docker @args 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Build failed: $result"
        return $false
    }
    
    Write-SuccessLog "Application images built successfully"

    $migrationBuild = & docker compose -f $ComposeFile --env-file $EnvFile --profile tools build migration 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Migration image build failed: $migrationBuild"
        return $false
    }

    Write-SuccessLog "Migration image built successfully"
    return $true
}

function Run-Migrations {
    param([string]$ComposeFile, [string]$EnvFile)

    Write-Log "Running isolated staging migration job..."

    $result = & docker compose -f $ComposeFile --env-file $EnvFile --profile tools run --rm migration 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Migrations failed: $result"
        return $false
    }

    Write-SuccessLog "Staging migrations completed successfully"
    return $true
}

function Deploy-Services {
    param([string]$ComposeFile, [string]$EnvFile)
    
    Write-Log "Starting staging services..."
    
    $result = docker compose -f $ComposeFile --env-file $EnvFile up -d 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Deploy failed: $result"
        return $false
    }
    
    Write-SuccessLog "Services started"
    return $true
}

function Wait-Healthy {
    param([string]$ComposeFile, [string]$EnvFile, [int]$TimeoutSeconds = 300)
    
    Write-Log "Waiting for services to become healthy (timeout: ${TimeoutSeconds}s)..."
    
    $startTime = Get-Date
    $services = @("backend", "supabase-ready", "worker-publish", "worker-account-deletion", "schedule-cron", "web")
    $runningOnly = @("worker-publish", "worker-account-deletion", "schedule-cron")

    do {
        $allHealthy = $true
        foreach ($service in $services) {
            $result = docker compose -f $ComposeFile --env-file $EnvFile ps --format json $service 2>$null
            if ($LASTEXITCODE -eq 0 -and $result) {
                $status = $result | ConvertFrom-Json
                if ($service -in $runningOnly) {
                    $state = if ($status.State) { $status.State } else { "unknown" }
                    if ($state -ne "running") {
                        $allHealthy = $false
                        Write-Log ("  " + $service + ": state=" + $state)
                    }
                } else {
                    $health = if ($status.Health) { $status.Health } else { "unknown" }
                    if ($health -ne "healthy") {
                        $allHealthy = $false
                        Write-Log ("  " + $service + ": health=" + $health)
                    }
                }
            } else {
                $allHealthy = $false
                Write-Log ("  " + $service + ": not running")
            }
        }
        
        if ($allHealthy) {
            Write-SuccessLog "All services healthy!"
            return $true
        }
        
        $elapsed = (Get-Date) - $startTime
        if ($elapsed.TotalSeconds -gt $TimeoutSeconds) {
            Write-ErrorLog "Timeout waiting for healthy services"
            return $false
        }
        
        Start-Sleep -Seconds 5
    } while ($true)
}

function Show-Status {
    param([string]$ComposeFile, [string]$EnvFile)
    
    Write-Log "=== Service Status ==="
    docker compose -f $ComposeFile --env-file $EnvFile ps --format "table {{.Name}}\t{{.Status}}\t{{.Ports}}"
    
    Write-Log ""
    Write-Log "=== Logs (last 50 lines) ==="
    docker compose -f $ComposeFile --env-file $EnvFile logs --tail=50
}

# ─── Main ────────────────────────────────────────────────────────────────────

Write-Log "=== PinPosy Staging Deployment ==="
Write-Log "Started at $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"

# Preflight checks
if (-not (Test-DockerAvailable)) { exit 1 }
if (-not (Test-ComposeAvailable)) { exit 1 }
if (-not (Validate-EnvFile -Path $EnvFile)) { exit 1 }
if (-not (Test-ExistingPostgresVolume -ConfirmExistingPostgres17Volume:$ConfirmExistingPostgres17Volume)) { exit 1 }

# Resolve paths
$composeFile = Resolve-Path $ComposeFile
$envFile = Resolve-Path $EnvFile

Write-Log "Compose file: $composeFile"
Write-Log "Env file: $envFile"

# Build images
if (-not (Build-Images -ComposeFile $composeFile -EnvFile $envFile -NoCache $NoCache -PullBaseImages $PullBaseImages)) {
    exit 1
}

if ($BuildOnly) {
    Write-SuccessLog "Build completed (BuildOnly mode)"
    exit 0
}

# Run migrations
if (-not (Run-Migrations -ComposeFile $composeFile -EnvFile $envFile)) {
    exit 1
}

if ($MigrateOnly) {
    Write-SuccessLog "Migrations completed (MigrateOnly mode)"
    exit 0
}

# Deploy services
if (-not (Deploy-Services -ComposeFile $composeFile -EnvFile $envFile)) {
    exit 1
}

# Wait for healthy
if (-not (Wait-Healthy -ComposeFile $composeFile -EnvFile $envFile)) {
    Write-Log "Services may still be starting. Check logs with:"
    Write-Log "  docker compose -f $composeFile --env-file $envFile logs -f"
    exit 1
}

# Show status
Show-Status -ComposeFile $composeFile -EnvFile $envFile

Write-SuccessLog "=== Staging Deployment COMPLETED ==="
$domain = (Get-Content $envFile -Raw | Select-String 'CADDY_DOMAIN="([^"]+)"' | ForEach-Object { $_.Matches.Groups[1].Value })
Write-Log ("Staging URL: https://" + $domain)
Write-Log ("API Health: https://" + $domain + "/health")