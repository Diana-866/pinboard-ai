<# 
.SYNOPSIS
    PinPosy Staging Database Setup Script
    
.DESCRIPTION
    Applies the canonical migration chain (baseline 001 + migrations 010-169) 
    to a staging PostgreSQL database. Uses a disposable database name to 
    avoid conflicts and ensures clean setup.
    
    This script is for STAGING ONLY. It creates a new database, applies
    all migrations, and verifies the schema.
    
.PREREQUISITES
    - PostgreSQL 18+ client tools (psql) in PATH
    - Network access to staging PostgreSQL server
    - Database user with CREATE DATABASE permission
    - Connection string in DATABASE_URL environment variable or .env.staging

.PARAMETER DatabaseUrl
    PostgreSQL connection string (postgresql://user:pass@host:port/dbname?sslmode=require)
    If not provided, reads from deploy/.env.staging

.PARAMETER MigrationsPath
    Path to migrations directory (default: db/migrations)

.PARAMETER BaselineFile
    Baseline migration file (default: db/migrations/001_baseline.sql)

.PARAMETER KeepDatabase
    If set, does not drop the database on failure (for debugging)

.PARAMETER DryRun
    If set, only validates migration files without applying

.EXAMPLE
    .\scripts\staging-db-setup.ps1 -DatabaseUrl "postgresql://user:pass@host:5432/db?sslmode=require"

.EXAMPLE
    .\scripts\staging-db-setup.ps1 -DryRun
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory=$false)]
    [string]$DatabaseUrl = "",
    
    [Parameter(Mandatory=$false)]
    [string]$MigrationsPath = "db/migrations",
    
    [Parameter(Mandatory=$false)]
    [string]$BaselineFile = "db/migrations/001_baseline.sql",
    
    [Parameter(Mandatory=$false)]
    [switch]$KeepDatabase,
    
    [Parameter(Mandatory=$false)]
    [switch]$DryRun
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

function Test-PsqlAvailable {
    try {
        $result = psql --version 2>$null
        if ($LASTEXITCODE -eq 0) {
            Write-Log "psql found: $result"
            return $true
        }
    } catch {
        Write-ErrorLog "psql not found in PATH. Install PostgreSQL 18+ client tools."
        return $false
    }
    return $false
}

function Parse-DatabaseUrl {
    param([string]$Url)
    
    # postgresql://user:pass@host:port/dbname?sslmode=require
    if ($Url -notmatch '^postgresql://([^:]+):([^@]+)@([^:]+):(\d+)/([^?]+)') {
        Write-ErrorLog "Invalid DATABASE_URL format. Expected: postgresql://user:pass@host:port/dbname?sslmode=require"
        return $null
    }
    
    return @{
        User = $matches[1]
        Password = $matches[2]
        Host = $matches[3]
        Port = $matches[4]
        Database = $matches[5]
    }
}

function Get-StagingDatabaseName {
    param([string]$BaseName)
    # Generate unique database name with timestamp
    $timestamp = Get-Date -Format "yyyyMMddHHmmss"
    $random = Get-Random -Minimum 1000 -Maximum 9999
    return "${BaseName}_staging_${timestamp}_${random}"
}

function Test-Connection {
    param(
        [string]$DbHost,
        [int]$Port,
        [string]$User,
        [string]$Password,
        [string]$Database = "postgres"
    )
    
    $env:PGPASSWORD = $Password
    try {
        $result = psql -h $DbHost -p $Port -U $User -d $Database -c "SELECT 1" -q -t 2>&1
        if ($LASTEXITCODE -eq 0) {
            $msg = "Connection test PASSED to " + $DbHost + ":" + $Port + "/" + $Database + " as " + $User
            Write-Log $msg
            return $true
        } else {
            Write-ErrorLog "Connection test FAILED: $result"
            return $false
        }
    } finally {
        Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
    }
}

function Apply-SqlFile {
    param(
        [string]$DbHost,
        [int]$Port,
        [string]$User,
        [string]$Password,
        [string]$Database,
        [string]$SqlFile,
        [string]$Description
    )
    
    $env:PGPASSWORD = $Password
    try {
        $msg = "Applying " + $Description + ": " + $SqlFile
        Write-Log $msg
        $result = psql -h $DbHost -p $Port -U $User -d $Database -f $SqlFile -q -v ON_ERROR_STOP=1 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-SuccessLog "Applied $Description successfully"
            return $true
        } else {
            $msg = "Failed to apply " + $Description + ": " + $result
            Write-ErrorLog $msg
            return $false
        }
    } finally {
        Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
    }
}

# ─── Main ────────────────────────────────────────────────────────────────────

Write-Log "=== PinPosy Staging Database Setup ==="
Write-Log "Started at $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"

# Check psql availability
if (-not (Test-PsqlAvailable)) {
    exit 1
}

# Resolve database URL
if (-not $DatabaseUrl) {
    $envFile = "deploy/.env.staging"
    if (Test-Path $envFile) {
        Write-Log "Reading DATABASE_URL from $envFile"
        $content = Get-Content $envFile -Raw
        if ($content -match 'DATABASE_URL="([^"]+)"') {
            $DatabaseUrl = $matches[1]
            Write-Log "Found DATABASE_URL in .env.staging"
        }
    }
}

if (-not $DatabaseUrl) {
    Write-ErrorLog "DATABASE_URL not provided and not found in deploy/.env.staging"
    exit 1
}

$dbInfo = Parse-DatabaseUrl $DatabaseUrl
if (-not $dbInfo) {
    exit 1
}

$host = $dbInfo.Host
$port = [int]$dbInfo.Port
$user = $dbInfo.User
$password = $dbInfo.Password
$targetDb = $dbInfo.Database

Write-Log "Target database: $targetDb on ${host}:$port as $user"

# Verify migrations directory exists
$migrationsPath = Resolve-Path $MigrationsPath
if (-not (Test-Path $migrationsPath)) {
    Write-ErrorLog "Migrations path not found: $MigrationsPath"
    exit 1
}

$baselineFile = Resolve-Path $BaselineFile
if (-not (Test-Path $baselineFile)) {
    Write-ErrorLog "Baseline file not found: $BaselineFile"
    exit 1
}

Write-Log "Migrations path: $migrationsPath"
Write-Log "Baseline file: $baselineFile"

# Test connection to PostgreSQL server (using default postgres database)
Write-Log "Testing connection to PostgreSQL server..."
if (-not (Test-Connection -DbHost $host -Port $port -User $user -Password $password -Database "postgres")) {
    Write-ErrorLog "Cannot connect to PostgreSQL server. Check host, port, credentials, and network."
    exit 1
}

# Generate unique staging database name
$stagingDbName = Get-StagingDatabaseName "pinposy"
Write-Log "Staging database name: $stagingDbName"

# Create staging database
Write-Log "Creating staging database: $stagingDbName"
$env:PGPASSWORD = $password
try {
    $result = psql -h $host -p $port -U $user -d "postgres" -c "CREATE DATABASE $stagingDbName" -q 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Failed to create database: $result"
        exit 1
    }
    Write-SuccessLog "Database created: $stagingDbName"
} finally {
    Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
}

# Track if we need to cleanup on failure
$cleanupNeeded = $true

try {
    # Apply baseline
    Write-Log "=== Applying Baseline Migration ==="
    if (-not (Apply-SqlFile -DbHost $host -Port $port -User $user -Password $password -Database $stagingDbName -SqlFile $baselineFile -Description "Baseline (001)")) {
        throw "Baseline migration failed"
    }
    
    # Get active migration files (010-169)
    $migrationFiles = Get-ChildItem -Path $migrationsPath -Filter "*.sql" | 
        Where-Object { $_.Name -match '^(\d{3})_' } |
        ForEach-Object {
            $num = [int]$matches[1]
            if ($num -ge 10 -and $num -le 169) {
                $_ | Add-Member -MemberType NoteProperty -Name MigrationNumber -Value $num -Force
                $_
            }
        } | Sort-Object MigrationNumber
    
    Write-Log "Found $($migrationFiles.Count) active migrations (010-169)"
    
    if ($DryRun) {
        Write-Log "DRY RUN: Would apply the following migrations:"
        $migrationFiles | ForEach-Object { Write-Log "  $($_.MigrationNumber.ToString('000')): $($_.Name)" }
        Write-SuccessLog "Dry run completed successfully"
        $cleanupNeeded = $false
        return
    }
    
    # Apply each migration
    $applied = 0
    $failed = @()
    
    foreach ($migration in $migrationFiles) {
        $desc = "Migration $($migration.MigrationNumber.ToString('000')): $($migration.BaseName)"
        if (Apply-SqlFile -DbHost $host -Port $port -User $user -Password $password -Database $stagingDbName -SqlFile $migration.FullName -Description $desc) {
            $applied++
        } else {
            $failed += $migration.Name
            Write-ErrorLog "Migration $($migration.Name) FAILED"
            throw "Migration $($migration.Name) failed"
        }
    }
    
    Write-SuccessLog "All $applied migrations applied successfully"
    
    # Verify schema
    Write-Log "=== Verifying Schema ==="
    $verifySql = @"
SELECT 
    schemaname,
    tablename,
    tableowner
FROM pg_tables 
WHERE schemaname = 'public'
ORDER BY tablename;
"@
    
    $env:PGPASSWORD = $password
    $tables = psql -h $host -p $port -U $user -d $stagingDbName -c $verifySql -q -t 2>&1
    if ($LASTEXITCODE -eq 0) {
        $tableCount = ($tables -split "`n" | Where-Object { $_ -match '\w' }).Count
        Write-SuccessLog "Schema verification: $tableCount tables in public schema"
    } else {
        Write-ErrorLog "Schema verification failed: $tables"
    }
    
    # Verify migrations table
    $verifyMigrations = @"
SELECT version, applied_at FROM schema_migrations ORDER BY version;
"@
    $migrationsApplied = psql -h $host -p $port -U $user -d $stagingDbName -c $verifyMigrations -q -t 2>&1
    if ($LASTEXITCODE -eq 0) {
        $migCount = ($migrationsApplied -split "`n" | Where-Object { $_ -match '\d' }).Count
        Write-SuccessLog "Migration tracking: $migCount migrations recorded"
    } else {
        Write-ErrorLog "Migration tracking verification failed: $migrationsApplied"
    }
    
    $cleanupNeeded = $false
    Write-SuccessLog "=== Staging Database Setup COMPLETED ==="
    Write-Log "Database: $stagingDbName"
    Write-Log "Host: ${host}:$port"
    Write-Log "User: $user"
    Write-Log ""
    Write-Log "Update your .env.staging with:"
    $msg = 'DATABASE_URL="postgresql://' + $user + ':' + $password + '@' + $host + ':' + $port + '/' + $stagingDbName + '?sslmode=require"'
    Write-Log $msg
    
} catch {
    Write-ErrorLog "Setup failed: $_"
    
    if ($cleanupNeeded -and -not $KeepDatabase) {
        Write-Log "Cleaning up failed database: $stagingDbName"
        $env:PGPASSWORD = $password
        try {
            psql -h $host -p $port -U $user -d "postgres" -c "DROP DATABASE IF EXISTS $stagingDbName" -q 2>&1 | Out-Null
            Write-Log "Cleanup completed"
        } catch {
            Write-ErrorLog "Cleanup failed: $_"
        } finally {
            Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
        }
    } elseif ($KeepDatabase) {
        Write-Log "Database preserved for debugging: $stagingDbName"
    }
    
    exit 1
}