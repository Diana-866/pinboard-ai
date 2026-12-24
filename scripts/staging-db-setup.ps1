<#
.SYNOPSIS
    Safe staging migration preflight and wrapper around the canonical checksum runner.
.DESCRIPTION
    Reads MIGRATION_DATABASE_URL, requires the shared Supabase database "postgres",
    and delegates real migrations to deploy/apply-migrations.cjs. Never creates or
    drops a database. -DryRun only lists local files and never invokes psql or Node.
.PARAMETER DatabaseUrl
    Compatibility parameter. Supply the value of MIGRATION_DATABASE_URL.
.PARAMETER MigrationsPath
    Migration directory relative to the repository root.
.PARAMETER DryRun
    Validate and list migration files only; no database connection or SQL.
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
        return $value.Substring(1, $value.Length - 2)
    }
    if ($value.Length -ge 2 -and $value.StartsWith("'") -and $value.EndsWith("'")) {
        return $value.Substring(1, $value.Length - 2)
    }
    return $value
}

Write-Log "=== PinPosy staging migration preflight ==="
$migrationsDir = Resolve-RepoPath $MigrationsPath
$baselinePath = Resolve-RepoPath $BaselineFile
if (-not (Test-Path -LiteralPath $migrationsDir -PathType Container)) { Stop-WithError "Migrations directory not found." }
if (-not (Test-Path -LiteralPath $baselinePath -PathType Leaf)) { Stop-WithError "Canonical baseline 001 is missing." }

$migrations = @(Get-ChildItem -LiteralPath $migrationsDir -Filter "*.sql" -File |
    ForEach-Object {
        if ($_.Name -match '^(\d{3})_') {
            $number = [int]$matches[1]
            if ($number -eq 1 -or ($number -ge 10 -and $number -le 169)) {
                [pscustomobject]@{ Number = $number; File = $_ }
            }
        }
    } | Sort-Object Number)

if ($migrations.Count -eq 0) { Stop-WithError "No canonical baseline or active migrations were found." }
$duplicates = @($migrations | Group-Object Number | Where-Object Count -gt 1)
if ($duplicates.Count -gt 0) { Stop-WithError "Duplicate migration numbers found: $(($duplicates.Name) -join ', ')" }

if ($DryRun) {
    Write-Log "DRY RUN: local file validation only; no psql, Node, connection or SQL execution."
    foreach ($migration in $migrations) {
        Write-Log "$($migration.Number.ToString('000')): $($migration.File.Name)"
    }
    Write-Log "Dry run completed."
    exit 0
}

$resolvedUrl = Read-MigrationDatabaseUrl $DatabaseUrl
if (-not $resolvedUrl) { Stop-WithError "MIGRATION_DATABASE_URL is missing. Set it in deploy/.env.staging." }
try {
    $uri = [System.Uri]::new($resolvedUrl)
    $targetDatabase = $uri.AbsolutePath.TrimStart('/')
} catch {
    Stop-WithError "MIGRATION_DATABASE_URL is not a valid PostgreSQL URL."
}
if ($targetDatabase -ne "postgres") {
    Stop-WithError "MIGRATION_DATABASE_URL must target the shared Supabase database 'postgres'. No database was changed."
}

if (-not (Get-Command node -ErrorAction SilentlyContinue)) { Stop-WithError "Node.js was not found in PATH." }
if (-not (Get-Command psql -ErrorAction SilentlyContinue)) { Stop-WithError "psql was not found in PATH." }
$psqlVersion = & psql --version
$psqlVersionMatch = [regex]::Match([string]$psqlVersion, 'PostgreSQL\)\s+(\d+)')
if (-not $psqlVersionMatch.Success -or [int]$psqlVersionMatch.Groups[1].Value -lt 17) {
    Stop-WithError "PostgreSQL client 17 or newer is required for the Supabase Postgres 17 staging database."
}

$runnerPath = Join-Path $repoRoot "deploy/apply-migrations.cjs"
if (-not (Test-Path -LiteralPath $runnerPath -PathType Leaf)) { Stop-WithError "Canonical migration runner is missing." }

$previousMigrationUrl = $env:MIGRATION_DATABASE_URL
$env:MIGRATION_DATABASE_URL = $resolvedUrl
try {
    Write-Log "Applying migrations to the shared Supabase database 'postgres' using the checksum-protected runner."
    & node $runnerPath
    if ($LASTEXITCODE -ne 0) {
        Stop-WithError "Canonical migration runner failed with exit code $LASTEXITCODE."
    }
    Write-Log "Staging migrations completed successfully." "SUCCESS"
} finally {
    if ($null -eq $previousMigrationUrl) {
        Remove-Item Env:MIGRATION_DATABASE_URL -ErrorAction SilentlyContinue
    } else {
        $env:MIGRATION_DATABASE_URL = $previousMigrationUrl
    }
}
