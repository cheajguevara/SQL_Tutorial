<#
.SYNOPSIS
    Helper script to run SQL files or an interactive sqlcmd session against (localdb)\MSSQLLocalDB.
.EXAMPLE
    .\run_sql.ps1 .\01_create_database.sql
.EXAMPLE
    .\run_sql.ps1 -Query "SELECT DB_NAME() AS CurrentDB"
.EXAMPLE
    .\run_sql.ps1
#>
param(
    [Parameter(Position = 0)]
    [string]$File,

    [string]$Query
)

$ErrorActionPreference = "Stop"

# Refresh PATH if sqlcmd was recently installed in another window
if (-not (Get-Command sqlcmd -ErrorAction SilentlyContinue)) {
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" +
                [System.Environment]::GetEnvironmentVariable("Path", "User")
}

if (-not (Get-Command sqlcmd -ErrorAction SilentlyContinue)) {
    Write-Error "sqlcmd not found. Install it with: winget install --id Microsoft.Sqlcmd -e"
    exit 1
}

# Ensure LocalDB is running
sqllocaldb start MSSQLLocalDB | Out-Null

# Read the active named pipe for MSSQLLocalDB
$info = sqllocaldb info MSSQLLocalDB
$pipeLine = $info | Where-Object { $_ -match "Instance pipe name:" }
$pipe = ($pipeLine -split "Instance pipe name:\s*", 2)[1].Trim()

if (-not $pipe) {
    Write-Error "Could not determine LocalDB instance pipe name. Run 'sqllocaldb info MSSQLLocalDB' to check."
    exit 1
}

if ($File) {
    if (-not (Test-Path $File)) {
        Write-Error "SQL file not found: $File"
        exit 1
    }
    sqlcmd -S $pipe -i $File
}
elseif ($Query) {
    sqlcmd -S $pipe -Q $Query
}
else {
    Write-Host "Connected to MSSQLLocalDB ($pipe). Type SQL commands followed by GO, or EXIT to quit." -ForegroundColor Cyan
    sqlcmd -S $pipe
}
