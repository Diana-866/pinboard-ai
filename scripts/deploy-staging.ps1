<# 
.SYNOPSIS
    PinPosy Staging Deployment Script
    
.DESCRIPTION
    Deploys PinPosy to staging environment using docker-compose.
    Handles building images, database migrations, and service startup.
    
    This script is for STAGING ONLY. It assumes:
    - Staging server with Docker and Docker Compose
    - Staging database already set up (run staging-db-setup.ps1 first)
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
    [switch]$PullBaseImages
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
            Write-Log "Docker Compose found"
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
    
    $content = Get-Content $Path -Raw
    $requiredVars = @(
        "CADDY_DOMAIN",
        "CADDY_EMAIL", 
        "MIGRATION_DATABASE_URL",
        "JWT_SECRET",
        "GPTUNNEL_API_KEY",
        "PRODAMUS_SHOP_ID",
        "PRODAMUS_SECRET",
        "PINTEREST_CLIENT_ID",
        "PINTEREST_CLIENT_SECRET",
        "PINTEREST_TOKEN_ENCRYPTION_KEY",
        "PINPOSY_SCHEDULER_SECRET",
        "MAIL_SMTP_HOST",
        "MAIL_SMTP_USER",
        "MAIL_SMTP_PASS"
    )
    
    $missing = @()
    foreach ($var in $requiredVars) {
        if ($content -notmatch "^$var\s*=\s*[^<\s]+") {
            $missing += $var
        }
    }
    
    if ($missing.Count -gt 0) {
        $msg = "Missing or placeholder values in " + $Path + ":"
        Write-ErrorLog $msg
        $missing | ForEach-Object { Write-ErrorLog "  " + $_ }
        return $false
    }
    
    Write-SuccessLog "Environment file validation passed"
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
    
    Write-SuccessLog "Images built successfully"
    return $true
}

function Run-Migrations {
    param([string]$ComposeFile, [string]$EnvFile)
    
    Write-Log "Running database migrations..."
    
    # Run migrations using backend container
    $result = docker compose -f $ComposeFile --env-file $EnvFile run --rm backend node -e "
        const { Pool } = require('pg');
        const fs = require('fs');
        const path = require('path');
        
        const databaseUrl = process.env.MIGRATION_DATABASE_URL;
        if (!databaseUrl) {
            console.error('MIGRATION_DATABASE_URL not set');
            process.exit(1);
        }
        
        const pool = new Pool({ connectionString: databaseUrl, max: 1 });
        
        async function runMigrations() {
            const client = await pool.connect();
            try {
                // Ensure schema_migrations table exists
                await client.query(\`
                    CREATE TABLE IF NOT EXISTS schema_migrations (
                        version VARCHAR(10) PRIMARY KEY,
                        applied_at TIMESTAMPTZ DEFAULT NOW()
                    )
                \`);
                
                // Apply the canonical baseline to the same database used by Supabase APIs.
                const baselinePath = path.join(__dirname, '..', 'db', 'migrations', '001_baseline.sql');
                const baselineVersion = '001';
                const baselineApplied = await client.query(
                    'SELECT 1 FROM schema_migrations WHERE version = $1',
                    [baselineVersion]
                );
                if (baselineApplied.rowCount === 0) {
                    const baselineSql = fs.readFileSync(baselinePath, 'utf8');
                    await client.query('BEGIN');
                    try {
                        await client.query(baselineSql);
                        await client.query('INSERT INTO schema_migrations (version) VALUES ($1)', [baselineVersion]);
                        await client.query('COMMIT');
                        console.log('  001 baseline - OK');
                    } catch (err) {
                        await client.query('ROLLBACK');
                        throw err;
                    }
                } else {
                    console.log('  001 baseline - already applied');
                }

                // Get applied migrations
                const applied = await client.query('SELECT version FROM schema_migrations');
                const appliedSet = new Set(applied.rows.map(r => r.version));
                
                // Find migration files
                const migrationsDir = path.join(__dirname, '..', 'db', 'migrations');
                const files = fs.readdirSync(migrationsDir)
                    .filter(f => f.endsWith('.sql') && /^(\\d{3})_/.test(f))
                    .map(f => ({ num: parseInt(f.match(/^(\\d{3})_/)[1]), file: f }))
                    .filter(m => m.num >= 10 && m.num <= 169)
                    .sort((a, b) => a.num - b.num);
                
                console.log(\`Found \${files.length} migrations to check\`);
                
                for (const { num, file } of files) {
                    const version = num.toString().padStart(3, '0');
                    if (appliedSet.has(version)) {
                        console.log(\`  \${version} \${file} - already applied\`);
                        continue;
                    }
                    
                    console.log(\`  Applying \${version} \${file}...\`);
                    const sql = fs.readFileSync(path.join(migrationsDir, file), 'utf8');
                    await client.query('BEGIN');
                    try {
                        await client.query(sql);
                        await client.query('INSERT INTO schema_migrations (version) VALUES ($1)', [version]);
                        await client.query('COMMIT');
                        console.log(\`  \${version} \${file} - OK\`);
                    } catch (err) {
                        await client.query('ROLLBACK');
                        throw err;
                    }
                }
                
                console.log('All migrations applied successfully');
            } finally {
                client.release();
                await pool.end();
            }
        }
        
        runMigrations().catch(err => {
            console.error('Migration failed:', err.message);
            process.exit(1);
        });
    " 2>&1
    
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorLog "Migrations failed: $result"
        return $false
    }
    
    Write-SuccessLog "Migrations completed successfully"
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
    param([string]$ComposeFile, [string]$EnvFile, [int]$TimeoutSeconds = 120)
    
    Write-Log "Waiting for services to become healthy (timeout: ${TimeoutSeconds}s)..."
    
    $startTime = Get-Date
    $services = @("backend", "worker-publish", "worker-account-deletion", "schedule-cron", "web")
    
    do {
        $allHealthy = $true
        foreach ($service in $services) {
            $result = docker compose -f $ComposeFile --env-file $EnvFile ps --format json $service 2>$null
            if ($LASTEXITCODE -eq 0 -and $result) {
                $status = $result | ConvertFrom-Json
                $health = if ($status.Health) { $status.Health } else { "unknown" }
                if ($health -ne "healthy") {
                    $allHealthy = $false
                    Write-Log ("  " + $service + ": " + $health)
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