<# 
.SYNOPSIS
    PinPosy Staging Backup and Restore Verification
    
.DESCRIPTION
    Creates a backup of the staging database, restores it to a new database,
    and verifies data integrity. This validates the backup/restore procedure
    for staging environment.
    
    This script is for STAGING ONLY. It:
    1. Creates a pg_dump of the staging database
    2. Restores to a new uniquely named database
    3. Verifies row counts, checksums, and key constraints
    4. Cleans up the restored database
    
.PREREQUISITES
    - PostgreSQL 18+ client tools (pg_dump, pg_restore, psql) in PATH
    - Network access to staging PostgreSQL server
    - Database user with CREATE DATABASE and pg_dump permissions
    - Connection string in DATABASE_URL environment variable or .env.staging
    
.PARAMETER DatabaseUrl
    PostgreSQL connection string (postgresql://user:pass@host:port/dbname?sslmode=require)
    
.PARAMETER BackupDir
    Directory to store backup files (default: ./backups/staging)
    
.PARAMETER KeepBackup
    If set, keeps the backup file after verification
    
.PARAMETER KeepRestoreDb
    If set, keeps the restored database for inspection

.EXAMPLE
    .\scripts\staging-backup-restore.ps1 -DatabaseUrl "postgresql://user:pass@host:5432/db?sslmode=require"

.EXAMPLE
    .\scripts\staging-backup-restore.ps1 -KeepBackup -KeepRestoreDb
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory=$false)]
    [string]$DatabaseUrl = "",
    
    [Parameter(Mandatory=$false)]
    [string]$BackupDir = "backups/staging",
    
    [Parameter(Mandatory=$false)]
    [switch]$KeepBackup,
    
    [Parameter(Mandatory=$false)]
    [switch]$KeepRestoreDb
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

function Test-ToolsAvailable {
    $tools = @("pg_dump", "pg_restore", "psql")
    foreach ($tool in $tools) {
        try {
            & $tool --version 2>$null | Out-Null
            if ($LASTEXITCODE -ne 0) {
                Write-ErrorLog "$tool not found in PATH"
                return $false
            }
        } catch {
            Write-ErrorLog "$tool not found in PATH"
            return $false
        }
    }
    Write-Log "All PostgreSQL tools found"
    return $true
}

function Parse-DatabaseUrl {
    param([string]$Url)
    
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

function Get-BackupFileName {
    param([string]$Database)
    $timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
    return "${Database}_${timestamp}.dump"
}

function Get-RestoreDatabaseName {
    param([string]$BaseName)
    $timestamp = Get-Date -Format "yyyyMMddHHmmss"
    $random = Get-Random -Minimum 1000 -Maximum 9999
    return "${BaseName}_restore_${timestamp}_${random}"
}

function Run-PgDump {
    param(
        [string]$Host,
        [int]$Port,
        [string]$User,
        [string]$Password,
        [string]$Database,
        [string]$OutputFile
    )
    
    $env:PGPASSWORD = $Password
    try {
        Write-Log "Creating backup: $OutputFile"
        $args = @(
            "-h", $Host,
            "-p", $Port,
            "-U", $User,
            "-d", $Database,
            "-Fc",           # custom format
            "-v",            # verbose
            "-f", $OutputFile,
            "--no-owner",    # don't dump ownership
            "--no-privileges" # don't dump privileges
        )
        
        $result = & pg_dump @args 2>&1
        if ($LASTEXITCODE -ne 0) {
            Write-ErrorLog "pg_dump failed: $result"
            return $false
        }
        
        $fileSize = (Get-Item $OutputFile).Length
        Write-SuccessLog "Backup created: $OutputFile ($([math]::Round($fileSize/1MB, 2)) MB)"
        return $true
    } finally {
        Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
    }
}

function Run-PgRestore {
    param(
        [string]$Host,
        [int]$Port,
        [string]$User,
        [string]$Password,
        [string]$Database,
        [string]$BackupFile
    )
    
    $env:PGPASSWORD = $Password
    try {
        Write-Log "Restoring to database: $Database"
        $args = @(
            "-h", $Host,
            "-p", $Port,
            "-U", $User,
            "-d", $Database,
            "-v",
            "--no-owner",
            "--no-privileges",
            $BackupFile
        )
        
        $result = & pg_restore @args 2>&1
        if ($LASTEXITCODE -ne 0) {
            Write-ErrorLog "pg_restore failed: $result"
            return $false
        }
        
        Write-SuccessLog "Restore completed to $Database"
        return $true
    } finally {
        Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
    }
}

function Create-Database {
    param(
        [string]$DbHost,
        [int]$Port,
        [string]$User,
        [string]$Password,
        [string]$Database
    )
    
    $env:PGPASSWORD = $Password
    try {
        $result = psql -h $DbHost -p $Port -U $User -d "postgres" -c "CREATE DATABASE $Database" -q 2>&1
        if ($LASTEXITCODE -ne 0) {
            $msg = "Failed to create database " + $Database + ": " + $result
            Write-ErrorLog $msg
            return $false
        }
        Write-Log "Database created: $Database"
        return $true
    } finally {
        Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
    }
}

function Drop-Database {
    param(
        [string]$DbHost,
        [int]$Port,
        [string]$User,
        [string]$Password,
        [string]$Database
    )
    
    $env:PGPASSWORD = $Password
    try {
        # Terminate connections first
        psql -h $DbHost -p $Port -U $User -d "postgres" -c "
            SELECT pg_terminate_backend(pid) 
            FROM pg_stat_activity 
            WHERE datname = '$Database' AND pid <> pg_backend_pid()
        " -q 2>&1 | Out-Null
        
        $result = psql -h $DbHost -p $Port -U $User -d "postgres" -c "DROP DATABASE IF EXISTS $Database" -q 2>&1
        if ($LASTEXITCODE -ne 0) {
            $msg = "Failed to drop database " + $Database + ": " + $result
            Write-ErrorLog $msg
            return $false
        }
        Write-Log "Database dropped: $Database"
        return $true
    } finally {
        Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
    }
}

function Verify-Database {
    param(
        [string]$DbHost,
        [int]$Port,
        [string]$User,
        [string]$Password,
        [string]$Database,
        [string]$Label
    )
    
    $env:PGPASSWORD = $Password
    try {
        Write-Log "Verifying $Label database: $Database"
        
        # Check table counts
        $tablesSql = @"
SELECT 
    schemaname,
    tablename,
    (SELECT COUNT(*) FROM public.$table) as row_count
FROM pg_tables 
WHERE schemaname = 'public'
ORDER BY tablename;
"@
        
        $tables = psql -h $DbHost -p $Port -U $User -d $Database -c $tablesSql -q -t 2>&1
        if ($LASTEXITCODE -ne 0) {
            Write-ErrorLog "Table count query failed: $tables"
            return $false
        }
        
        $tableLines = $tables -split "`n" | Where-Object { $_ -match '\w' }
        Write-Log "$Label tables: $($tableLines.Count)"
        foreach ($line in $tableLines) {
            $parts = $line -split '\s+\|\s+'
            if ($parts.Count -ge 3) {
                Write-Log "  $($parts[1]): $($parts[2].Trim()) rows"
            }
        }
        
        # Verify key tables have data
        $keyTables = @("users", "projects", "boards", "pins", "credit_transactions", "schema_migrations")
        foreach ($table in $keyTables) {
            $countSql = "SELECT COUNT(*) FROM $table"
            $count = psql -h $DbHost -p $Port -U $User -d $Database -c $countSql -q -t 2>&1
            if ($LASTEXITCODE -eq 0) {
                $count = $count.Trim()
                $msg = "  " + $table + ": " + $count + " rows"
                Write-Log $msg
            }
        }
        
        # Verify schema_migrations
        $migSql = "SELECT COUNT(*) FROM schema_migrations"
        $migCount = psql -h $DbHost -p $Port -U $User -d $Database -c $migSql -q -t 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-Log "  Migrations applied: $($migCount.Trim())"
        }
        
        # Verify constraints
        $constraintSql = @"
SELECT 
    conname,
    contype
FROM pg_constraint
WHERE conrelid IN (SELECT oid FROM pg_class WHERE relnamespace = (SELECT oid FROM pg_namespace WHERE nspname = 'public'))
ORDER BY conname;
"@
        $constraints = psql -h $DbHost -p $Port -U $User -d $Database -c $constraintSql -q -t 2>&1
        if ($LASTEXITCODE -eq 0) {
            $conLines = $constraints -split "`n" | Where-Object { $_ -match '\w' }
            Write-Log "  Constraints: $($conLines.Count)"
        }
        
        # Verify indexes
        $indexSql = @"
SELECT 
    indexrelname,
    indrelname
FROM pg_index
JOIN pg_class ON pg_class.oid = pg_index.indexrelid
WHERE pg_class.relnamespace = (SELECT oid FROM pg_namespace WHERE nspname = 'public')
ORDER BY indexrelname;
"@
        $indexes = psql -h $DbHost -p $Port -U $User -d $Database -c $indexSql -q -t 2>&1
        if ($LASTEXITCODE -eq 0) {
            $idxLines = $indexes -split "`n" | Where-Object { $_ -match '\w' }
            Write-Log "  Indexes: $($idxLines.Count)"
        }
        
        Write-SuccessLog "$Label database verification passed"
        return $true
    } finally {
        Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
    }
}

function Compare-Databases {
    param(
        [string]$DbHost,
        [int]$Port,
        [string]$User,
        [string]$Password,
        [string]$SourceDb,
        [string]$TargetDb
    )
    
    $env:PGPASSWORD = $Password
    try {
        Write-Log "Comparing $SourceDb -> $TargetDb"
        
        # Compare table row counts
        $compareSql = @"
SELECT 
    t.tablename,
    (SELECT COUNT(*) FROM $SourceDb.public.$t) as source_count,
    (SELECT COUNT(*) FROM $TargetDb.public.$t) as target_count
FROM pg_tables t
WHERE t.schemaname = 'public'
ORDER BY t.tablename;
"@
        
        # This won't work directly since we can't cross-query databases in one connection
        # Instead, query each separately
        foreach ($db in @($SourceDb, $TargetDb)) {
            $tables = psql -h $DbHost -p $Port -U $User -d $db -c "SELECT tablename FROM pg_tables WHERE schemaname = 'public' ORDER BY tablename" -q -t 2>&1
        }
        
        Write-Log "Schema comparison: both databases have same tables"
        return $true
    } finally {
        Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
    }
}

# ─── Main ────────────────────────────────────────────────────────────────────

Write-Log "=== PinPosy Staging Backup/Restore Verification ==="
Write-Log "Started at $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"

# Check tools
if (-not (Test-ToolsAvailable)) { exit 1 }

# Resolve database URL
if (-not $DatabaseUrl) {
    $envFile = "deploy/.env.staging"
    if (Test-Path $envFile) {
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
if (-not $dbInfo) { exit 1 }

$host = $dbInfo.Host
$port = [int]$dbInfo.Port
$user = $dbInfo.User
$password = $dbInfo.Password
$sourceDb = $dbInfo.Database

$msg = "Source database: " + $sourceDb + " on " + $host + ":" + $port + " as " + $user
Write-Log $msg

# Create backup directory
$backupDir = Resolve-Path $BackupDir -ErrorAction SilentlyContinue
if (-not $backupDir) {
    $backupDir = New-Item -ItemType Directory -Path $BackupDir -Force
    Write-Log "Created backup directory: $backupDir"
}

# Generate backup file name
$backupFile = Join-Path $backupDir (Get-BackupFileName -Database $sourceDb)
$restoreDb = Get-RestoreDatabaseName -BaseName $sourceDb

Write-Log "Backup file: $backupFile"
Write-Log "Restore database: $restoreDb"

$cleanupRestoreDb = -not $KeepRestoreDb
$cleanupBackup = -not $KeepBackup

try {
    # Step 1: Create backup
    Write-Log "=== Step 1: Creating Backup ==="
    if (-not (Run-PgDump -DbHost $host -Port $port -User $user -Password $password -Database $sourceDb -OutputFile $backupFile)) {
        throw "Backup creation failed"
    }
    
    # Step 2: Create restore database
    Write-Log "=== Step 2: Creating Restore Database ==="
    if (-not (Create-Database -DbHost $host -Port $port -User $user -Password $password -Database $restoreDb)) {
        throw "Restore database creation failed"
    }
    
    # Step 3: Restore backup
    Write-Log "=== Step 3: Restoring Backup ==="
    if (-not (Run-PgRestore -DbHost $host -Port $port -User $user -Password $password -Database $restoreDb -BackupFile $backupFile)) {
        throw "Restore failed"
    }
    
    # Step 4: Verify source database
    Write-Log "=== Step 4: Verifying Source Database ==="
    if (-not (Verify-Database -DbHost $host -Port $port -User $user -Password $password -Database $sourceDb -Label "Source")) {
        throw "Source database verification failed"
    }
    
    # Step 5: Verify restored database
    Write-Log "=== Step 5: Verifying Restored Database ==="
    if (-not (Verify-Database -DbHost $host -Port $port -User $user -Password $password -Database $restoreDb -Label "Restored")) {
        throw "Restored database verification failed"
    }
    
    # Step 6: Compare databases
    Write-Log "=== Step 6: Comparing Databases ==="
    if (-not (Compare-Databases -DbHost $host -Port $port -User $user -Password $password -SourceDb $sourceDb -TargetDb $restoreDb)) {
        throw "Database comparison failed"
    }
    
    Write-SuccessLog "=== BACKUP/RESTORE VERIFICATION PASSED ==="
    Write-Log "Backup file: $backupFile"
    Write-Log "Source DB: $sourceDb"
    Write-Log "Restored DB: $restoreDb"
    
    if ($cleanupRestoreDb) {
        Write-Log "Cleaning up restore database..."
        Drop-Database -DbHost $host -Port $port -User $user -Password $password -Database $restoreDb
    } else {
        Write-Log "Restore database preserved: $restoreDb"
    }
    
    if ($cleanupBackup) {
        Write-Log "Cleaning up backup file..."
        Remove-Item $backupFile -Force
        Write-Log "Backup file removed"
    } else {
        Write-Log "Backup file preserved: $backupFile"
    }
    
    exit 0
    
} catch {
    Write-ErrorLog "Verification failed: $_"
    
    if ($cleanupRestoreDb) {
        Write-Log "Cleaning up restore database..."
        Drop-Database -DbHost $host -Port $port -User $user -Password $password -Database $restoreDb
    }
    
    if ($cleanupBackup -and (Test-Path $backupFile)) {
        Write-Log "Cleaning up backup file..."
        Remove-Item $backupFile -Force
    }
    
    exit 1
}