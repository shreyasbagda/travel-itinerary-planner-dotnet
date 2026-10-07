# ============================================================
#  Travel Planner - Database Setup
#  Creates App_Data\TravelPlannerDB.mdf and builds all 7 tables.
#  Run it by double-clicking CreateDatabase.bat
# ============================================================

$ErrorActionPreference = "Stop"

trap {
    Write-Host ""
    Write-Host "SOMETHING WENT WRONG:" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    Write-Host ""
    Write-Host "Run CheckSetup.bat in this folder to find out why." -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Press Enter to close"
    exit 1
}

$scriptDir  = Split-Path -Parent $MyInvocation.MyCommand.Path
$appData    = Join-Path (Split-Path -Parent $scriptDir) "App_Data"
$mdfPath    = Join-Path $appData "TravelPlannerDB.mdf"
$ldfPath    = Join-Path $appData "TravelPlannerDB_log.ldf"
$tablesFile = Join-Path $scriptDir "TravelPlannerDB-Tables.sql"
$instance   = "(LocalDB)\MSSQLLocalDB"
$dbName     = "TravelPlannerDB"

Write-Host ""
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host "  Travel Planner - Database Setup" -ForegroundColor Cyan
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host ""

# ---------- 1. Make sure the App_Data folder exists ----------
if (-not (Test-Path $appData)) {
    New-Item -ItemType Directory -Path $appData | Out-Null
    Write-Host "Created the App_Data folder." -ForegroundColor Green
}

if (-not (Test-Path $tablesFile)) {
    Write-Host "ERROR: Could not find TravelPlannerDB-Tables.sql next to this script." -ForegroundColor Red
    exit 1
}

# ---------- 2. Start LocalDB ----------
Write-Host "Starting SQL Server LocalDB..."
try {
    & sqllocaldb start MSSQLLocalDB 2>&1 | Out-Null
} catch {
    # Not fatal - connecting below will start it anyway
}

function Invoke-Sql {
    param([string]$ConnectionString, [string]$Sql)

    $connection = New-Object System.Data.SqlClient.SqlConnection $ConnectionString
    $connection.Open()
    try {
        $command = $connection.CreateCommand()
        $command.CommandTimeout = 60
        $command.CommandText = $Sql
        $command.ExecuteNonQuery() | Out-Null
    }
    finally {
        $connection.Close()
    }
}

$masterConn = "Data Source=$instance;Initial Catalog=master;Integrated Security=True"

# ---------- 3. Check that LocalDB is really there ----------
try {
    Invoke-Sql -ConnectionString $masterConn -Sql "SELECT 1"
    Write-Host "Connected to LocalDB." -ForegroundColor Green
}
catch {
    Write-Host ""
    Write-Host "ERROR: Could not connect to SQL Server LocalDB." -ForegroundColor Red
    Write-Host ""
    Write-Host "This means LocalDB is not installed on this computer." -ForegroundColor Yellow
    Write-Host "To install it:" -ForegroundColor Yellow
    Write-Host "  1. Open 'Visual Studio Installer'"
    Write-Host "  2. Click Modify"
    Write-Host "  3. Go to the 'Individual components' tab"
    Write-Host "  4. Search for: LocalDB"
    Write-Host "  5. Tick 'SQL Server Express 2019 LocalDB' and click Modify"
    Write-Host ""
    exit 1
}

# ---------- 4. Remove any old copy of the database ----------
Write-Host "Removing any older copy of $dbName..."
$dropSql = @"
IF DB_ID('$dbName') IS NOT NULL
BEGIN
    ALTER DATABASE [$dbName] SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE [$dbName];
END
"@
Invoke-Sql -ConnectionString $masterConn -Sql $dropSql

Remove-Item $mdfPath -Force -ErrorAction SilentlyContinue
Remove-Item $ldfPath -Force -ErrorAction SilentlyContinue

# ---------- 5. Create the .mdf inside App_Data ----------
Write-Host "Creating the database file in App_Data..."
$createSql = @"
CREATE DATABASE [$dbName]
ON PRIMARY
(
    NAME = N'$dbName',
    FILENAME = N'$mdfPath'
)
LOG ON
(
    NAME = N'${dbName}_log',
    FILENAME = N'$ldfPath'
)
"@
Invoke-Sql -ConnectionString $masterConn -Sql $createSql
Write-Host "Created TravelPlannerDB.mdf" -ForegroundColor Green

# ---------- 6. Run the tables script ----------
Write-Host "Creating the 7 tables and inserting the sample data..."
$dbConn = "Data Source=$instance;Initial Catalog=$dbName;Integrated Security=True"

$sqlText = Get-Content $tablesFile -Raw
$batches = [System.Text.RegularExpressions.Regex]::Split(
    $sqlText, "(?im)^\s*GO\s*$")

foreach ($batch in $batches) {
    if ($batch.Trim().Length -gt 0) {
        Invoke-Sql -ConnectionString $dbConn -Sql $batch
    }
}

# ---------- 7. Show what was created ----------
$connection = New-Object System.Data.SqlClient.SqlConnection $dbConn
$connection.Open()
$command = $connection.CreateCommand()
$command.CommandText = "SELECT name FROM sys.tables ORDER BY name"
$reader = $command.ExecuteReader()
$tables = @()
while ($reader.Read()) { $tables += $reader.GetString(0) }
$reader.Close()
$connection.Close()

Write-Host ""
Write-Host "==============================================" -ForegroundColor Green
Write-Host "  DONE - Database created successfully" -ForegroundColor Green
Write-Host "==============================================" -ForegroundColor Green
Write-Host ""
Write-Host "File     : $mdfPath"
Write-Host "Tables   : $($tables.Count)"
foreach ($t in $tables) { Write-Host "           - $t" }
Write-Host ""
Write-Host "Next step in Visual Studio:" -ForegroundColor Cyan
Write-Host "  Solution Explorer -> click 'Show All Files' -> right-click"
Write-Host "  App_Data\TravelPlannerDB.mdf -> Include In Project"
Write-Host ""
