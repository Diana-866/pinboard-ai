<#
.SYNOPSIS
    Safely applies the PinPosy staging schema to the Supabase PostgreSQL database.
.DESCRIPTION
    Uses MIGRATION_DATABASE_URL, which must target the same "postgres" database
    used by PostgREST, GoTrue and Supabase Storage. It never creates or drops a
    database. Runtime backend containers must not receive DATABASE_URL.
.PARAMETER DatabaseUrl
    Compatibility parameter for an explicit migration connection string.
    If omitted, MIGRATION_DATABASE_URL is read from deploy/.env.staging.
.PARAMETER MigrationsPath
    Path to db/migrations relative to the repository root.
.PARAMETER BaselineFile
    Baseline SQL path relative to the repository root.
.PARAMETER DryRun
    Validates and lists migration files only. Does not require psql or connect.
#>
[CmdletBinding()]
param(
    [string]$DatabaseUrl = "",
    [string]$MigrationsPath = "db/migrations",
    [string]$BaselineFile = "db/migrations/001_baseline.sql",
    [switch]$KeepDatabase,
    [switch]$DryRun
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $PSScriptRoot

function Write-Log {
    param([string]$Message, [string]$Level = "INFO")
    Write-Host "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] [$Level] $Message"
}
function Stop-WithError {
    param([string]$Message)
    Write-Log $Message "ERROR"
    exit 1
}
function Resolve-RepoPath {
    param([string]$Path)
    if ([System.IO.Path]::IsPathRooted($Path)) { return $Path }
    return Join-Path $repoRoot $Path
}
function Read-MigrationDatabaseUrl {
    param([string]$ExplicitUrl)
    if ($ExplicitUrl) { return $ExplicitUrl }
    $envFile = Join-Path $repoRoot "deploy/.env.staging"
    if (-not (Test-Path -LiteralPath $envFile)) { return "" }
    $line = Get-Content -LiteralPath $envFile | Where-Object { $_ -match '^\s*MIGRATION_DATABASE_URL\s*=' } | Select-Object -First 1
    if (-not $line) { return "" }
    $value = ($line -replace '^\s*MIGRATION_DATABASE_URL\s*=\s*', '').Trim()
    if ($value.Length -ge 2 -and $value.StartsWith('"') -and $value.EndsWith('"')) {
        $value = $value.Substring(1, $value.Length - 2)
    } elseif ($value.Length -ge 2 -and $value.StartsWith("'") -and $value.EndsWith("'")) {
        $value = $value.Substring(1, $value.Length - 2)
    }
    return $value
}
function Parse-PostgresUrl {
    param([string]$Url)
    if ($Url -notmatch '^postgres(?:ql)?://([^:/?#]+):([^@]*)@([^:/?#]+):(\d+)/([^?/#]+)') {
        Stop-WithError "Invalid MIGRATION_DATABASE_URL. Expected postgresql://user:password@host:port/database."
    }
    return @{
        User = [uri]::UnescapeDataString($matches[1])
        Password = [uri]::UnescapeDataString($matches[2])
        Host = $matches[3]
        Port = [int]$matches[4]
        Database = $matches[5]
    }
}
function Invoke-PsqlFile {
    param([string]$FilePath, [string]$Database, [string]$HostName, [int]$Port, [string]$UserName)
    $output = & psql -X -1 -v ON_ERROR_STOP=1 -h $HostName -p $Port -U $UserName -d $Database -f $FilePath 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-Log ($output | Out-String) "ERROR"
        throw "psql failed while applying $([System.IO.Path]::GetFileName($FilePath))."
    }
}

Write-Log "=== PinPosy staging migration preflight ==="
$baselinePath = Resolve-RepoPath $BaselineFile
$migrationsDir = Resolve-RepoPath $MigrationsPath
if (-not (Test-Path -LiteralPath $baselinePath -PathType Leaf)) { Stop-WithError "Baseline file not found: $baselinePath" }
if (-not (Test-Path -LiteralPath $migrationsDir -PathType Container)) { Stop-WithError "Migrations directory not found: $migrationsDir" }

$migrations = @(Get-ChildItem -LiteralPath $migrationsDir -Filter "*.sql" -File |
    ForEach-Object {
        if ($_.Name -match '^(\d{3})_') {
            $number = [int]$matches[1]
            if ($number -ge 10 -and $number -le 169) {
                [pscustomobject]@{ Number = $number; File = $_ }
            }
        }
    } | Sort-Object Number)

if ($migrations.Count -eq 0) { Stop-WithError "No active migrations (010-169) were found." }
$duplicates = @($migrations | Group-Object Number | Where-Object Count -gt 1)
if ($duplicates.Count -gt 0) { Stop-WithError "Duplicate migration numbers found: $(($duplicates.Name) -join ', ')" }

Write-Log "Baseline: $baselinePath"
Write-Log "Active migrations: $($migrations.Count) (010-169)"
if ($DryRun) {
    Write-Log "DRY RUN: no psql invocation, database connection, database creation or SQL execution will occur."
    Write-Log "001: $([System.IO.Path]::GetFileName($baselinePath))"
    foreach ($migration in $migrations) {
        Write-Log "$($migration.Number.ToString('000')): $($migration.File.Name)"
    }
    Write-Log "Dry run completed."
    exit 0
}

if (-not (Get-Command psql -ErrorAction SilentlyContinue)) {
    Stop-WithError "psql was not found in PATH. Install PostgreSQL client tools."
}
$resolvedUrl = Read-MigrationDatabaseUrl $DatabaseUrl
if (-not $resolvedUrl) { Stop-WithError "MIGRATION_DATABASE_URL is missing. Set it in deploy/.env.staging." }
$db = Parse-PostgresUrl $resolvedUrl
if ($db.Database -ne "postgres") {
    Stop-WithError "MIGRATION_DATABASE_URL must target database 'postgres' so migrations and Supabase services share one database. No database was changed."
}

$env:PGPASSWORD = $db.Password
try {
    $probe = & psql -X -v ON_ERROR_STOP=1 -h $db.Host -p $db.Port -U $db.User -d $db.Database -Atqc "SELECT current_database(), current_user" 2>&1
    if ($LASTEXITCODE -ne 0) { throw "Cannot connect to migration database: $($probe | Out-String)" }
    if (($probe | Out-String) -notmatch '^postgres\|') { throw "Connected to an unexpected database or role." }

    & psql -X -v ON_ERROR_STOP=1 -h $db.Host -p $db.Port -U $db.User -d $db.Database -q -c "CREATE TABLE IF NOT EXISTS public.schema_migrations (version VARCHAR(10) PRIMARY KEY, applied_at TIMESTAMPTZ NOT NULL DEFAULT NOW())" 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "Could not ensure schema_migrations table." }

    $appliedOutput = & psql -X -v ON_ERROR_STOP=1 -h $db.Host -p $db.Port -U $db.User -d $db.Database -Atqc "SELECT version FROM public.schema_migrations" 2>&1
    if ($LASTEXITCODE -ne 0) { throw "Could not read schema_migrations." }
    $applied = @{}
    foreach ($version in $appliedOutput) { if ($version) { $applied[[string]$version.Trim()] = $true } }

    if (-not $applied.ContainsKey("001")) {
        Write-Log "Applying baseline 001..."
        Invoke-PsqlFile -FilePath $baselinePath -Database $db.Database -HostName $db.Host -Port $db.Port -UserName $db.User
        & psql -X -v ON_ERROR_STOP=1 -h $db.Host -p $db.Port -U $db.User -d $db.Database -q -c "INSERT INTO public.schema_migrations(version) VALUES ('001') ON CONFLICT (version) DO NOTHING" 2>&1 | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "Could not record baseline 001." }
    } else {
        Write-Log "Baseline 001 already recorded; skipping."
    }

    $appliedCount = 0
    foreach ($migration in $migrations) {
        $version = $migration.Number.ToString("000")
        if ($applied.ContainsKey($version)) {
            Write-Log "$version already applied; skipping."
            continue
        }
        Write-Log "Applying $version ($($migration.File.Name))..."
        Invoke-PsqlFile -FilePath $migration.File.FullName -Database $db.Database -HostName $db.Host -Port $db.Port -UserName $db.User
        & psql -X -v ON_ERROR_STOP=1 -h $db.Host -p $db.Port -U $db.User -d $db.Database -q -c "INSERT INTO public.schema_migrations(version) VALUES ('$version') ON CONFLICT (version) DO NOTHING" 2>&1 | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "Could not record migration $version." }
        $appliedCount++
    }

    $tableCount = & psql -X -v ON_ERROR_STOP=1 -h $db.Host -p $db.Port -U $db.User -d $db.Database -Atqc "SELECT count(*) FROM pg_tables WHERE schemaname='public'" 2>&1
    if ($LASTEXITCODE -ne 0) { throw "Schema verification query failed." }
    Write-Log "Database: postgres; public tables: $tableCount; newly applied migrations: $appliedCount"
    Write-Log "=== Staging migrations completed successfully ===" "SUCCESS"
} catch {
    Write-Log $_.Exception.Message "ERROR"
    exit 1
} finally {
    Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
}
