<#
.SYNOPSIS
  Windows/PowerShell wrapper for the canonical Linux off-site backup scripts.
.DESCRIPTION
  The backup format includes PostgreSQL, Supabase Storage files, checksums and an
  encrypted remote Restic repository. This wrapper intentionally does not use a
  direct DATABASE_URL or perform database-only backups.
#>
[CmdletBinding()]
param(
    [ValidateSet("Backup", "Restore", "List", "Check")]
    [string]$Action = "Backup",
    [string]$Snapshot = "latest",
    [switch]$KeepRestore
)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $PSScriptRoot
$wsl = Get-Command wsl.exe -ErrorAction SilentlyContinue
if (-not $wsl) {
    throw "WSL is required for this Windows wrapper. On the Linux staging VPS run deploy/backup.sh or deploy/restore-staging.sh directly."
}

$linuxRoot = (& wsl.exe wslpath -a $repoRoot).Trim()
if ($LASTEXITCODE -ne 0 -or -not $linuxRoot) {
    throw "Could not resolve the repository path inside WSL."
}

switch ($Action) {
    "Backup" {
        $scriptPath = "$linuxRoot/deploy/backup.sh"
        $arguments = @($scriptPath)
    }
    "List" {
        $scriptPath = "$linuxRoot/deploy/backup.sh"
        $arguments = @($scriptPath, "--list")
    }
    "Check" {
        $scriptPath = "$linuxRoot/deploy/backup.sh"
        $arguments = @($scriptPath, "--check")
    }
    "Restore" {
        $scriptPath = "$linuxRoot/deploy/restore-staging.sh"
        $arguments = @($scriptPath, "--snapshot", $Snapshot)
        if ($KeepRestore) { $arguments += "--keep" }
    }
}

& wsl.exe bash @arguments
if ($LASTEXITCODE -ne 0) {
    throw "Off-site backup/restore command failed with exit code $LASTEXITCODE."
}
