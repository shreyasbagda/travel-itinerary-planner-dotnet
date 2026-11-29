# ============================================================
#  Travel Planner - Setup Checker
#  Tells you exactly why the .mdf file is missing.
#  Run it by double-clicking CheckSetup.bat
# ============================================================

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$projDir   = Split-Path -Parent $scriptDir
$appData   = Join-Path $projDir "App_Data"
$mdfPath   = Join-Path $appData "TravelPlannerDB.mdf"

function Line { Write-Host ("-" * 62) -ForegroundColor DarkGray }

Write-Host ""
Write-Host "==============================================================" -ForegroundColor Cyan
Write-Host "  TRAVEL PLANNER - SETUP CHECK" -ForegroundColor Cyan
Write-Host "==============================================================" -ForegroundColor Cyan
Write-Host ""

# ---------- CHECK 1 : which copy of the project is this ----------
Write-Host "CHECK 1 - Which folder am I running from?" -ForegroundColor Yellow
Write-Host "  Project folder : $projDir"
Write-Host "  App_Data should be at:"
Write-Host "  $appData"
Line

# ---------- CHECK 2 : does the .mdf already exist ----------
Write-Host "CHECK 2 - Does the database file exist?" -ForegroundColor Yellow
if (Test-Path $mdfPath) {
    $size = [math]::Round((Get-Item $mdfPath).Length / 1MB, 2)
    Write-Host "  FOUND IT." -ForegroundColor Green
    Write-Host "  $mdfPath  ($size MB)" -ForegroundColor Green
    Write-Host ""
    Write-Host "  The file exists on disk. If you cannot see it in Visual" -ForegroundColor Green
    Write-Host "  Studio, that is only because it is hidden in the project:" -ForegroundColor Green
    Write-Host "    1. In Solution Explorer click 'Show All Files'" -ForegroundColor Green
    Write-Host "       (small icon with dotted lines at the top of the panel)" -ForegroundColor Green
    Write-Host "    2. Open the App_Data folder" -ForegroundColor Green
    Write-Host "    3. Right-click TravelPlannerDB.mdf -> Include In Project" -ForegroundColor Green
    Write-Host ""
    Line
}
else {
    Write-Host "  NOT FOUND in this copy of the project." -ForegroundColor Red
    if (Test-Path $appData) {
        $items = Get-ChildItem $appData | Select-Object -ExpandProperty Name
        if ($items) { Write-Host "  App_Data currently contains: $($items -join ', ')" }
        else        { Write-Host "  App_Data exists but is empty." }
    }
    else {
        Write-Host "  The App_Data folder does not exist yet either." -ForegroundColor Red
    }
    Line
}

# ---------- CHECK 3 : is LocalDB installed ----------
Write-Host "CHECK 3 - Is SQL Server LocalDB installed?" -ForegroundColor Yellow
$hasTool = $null -ne (Get-Command sqllocaldb -ErrorAction SilentlyContinue)
if ($hasTool) {
    Write-Host "  sqllocaldb command found." -ForegroundColor Green
    Write-Host "  Instances on this computer:"
    & sqllocaldb info | ForEach-Object { if ($_.Trim()) { Write-Host "    - $_" } }
}
else {
    Write-Host "  sqllocaldb command NOT found." -ForegroundColor Red
}
Line

# ---------- CHECK 4 : can we actually connect ----------
Write-Host "CHECK 4 - Can I connect to LocalDB?" -ForegroundColor Yellow
$canConnect = $false
try {
    $c = New-Object System.Data.SqlClient.SqlConnection `
         "Data Source=(LocalDB)\MSSQLLocalDB;Initial Catalog=master;Integrated Security=True;Connect Timeout=25"
    $c.Open()
    $canConnect = $true
    Write-Host "  Connected successfully." -ForegroundColor Green

    $cmd = $c.CreateCommand()
    $cmd.CommandText = "SELECT name FROM sys.databases WHERE name NOT IN ('master','tempdb','model','msdb')"
    $r = $cmd.ExecuteReader()
    $dbs = @()
    while ($r.Read()) { $dbs += $r.GetString(0) }
    $r.Close(); $c.Close()

    Write-Host ""
    if ($dbs.Count -gt 0) {
        Write-Host "  Databases currently attached:"
        foreach ($d in $dbs) { Write-Host "    - $d" }
    } else {
        Write-Host "  No user databases are attached yet."
    }
}
catch {
    Write-Host "  COULD NOT CONNECT." -ForegroundColor Red
    Write-Host "  $($_.Exception.Message)" -ForegroundColor DarkGray
}
Line

# ---------- VERDICT ----------
Write-Host ""
Write-Host "==============================================================" -ForegroundColor Cyan
Write-Host "  WHAT TO DO NEXT" -ForegroundColor Cyan
Write-Host "==============================================================" -ForegroundColor Cyan
Write-Host ""

if (Test-Path $mdfPath) {
    Write-Host "  Your database already exists. Nothing to create." -ForegroundColor Green
    Write-Host "  Just use 'Show All Files' in Solution Explorer to see it" -ForegroundColor Green
    Write-Host "  (steps printed in CHECK 2 above)." -ForegroundColor Green
}
elseif (-not $canConnect) {
    Write-Host "  SQL Server LocalDB is NOT working on this computer, so no" -ForegroundColor Red
    Write-Host "  .mdf file can be created yet. This is also the reason the" -ForegroundColor Red
    Write-Host "  'Service-based Database' template was missing in Visual Studio." -ForegroundColor Red
    Write-Host ""
    Write-Host "  INSTALL IT LIKE THIS:" -ForegroundColor Yellow
    Write-Host "    1. Close Visual Studio"
    Write-Host "    2. Press the Windows key, type: Visual Studio Installer"
    Write-Host "    3. Open it and click Modify"
    Write-Host "    4. Go to the 'Individual components' tab at the top"
    Write-Host "    5. In the search box type: LocalDB"
    Write-Host "    6. Tick 'SQL Server Express 2019 LocalDB'"
    Write-Host "    7. Click Modify (bottom right) and wait for it to finish"
    Write-Host "    8. Then double-click CreateDatabase.bat in this folder"
    Write-Host ""
}
else {
    Write-Host "  LocalDB is working, but the database has not been built yet." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  Double-click CreateDatabase.bat in this same folder." -ForegroundColor Yellow
    Write-Host "  It will create the .mdf and all 7 tables." -ForegroundColor Yellow
    Write-Host ""
}

Write-Host "==============================================================" -ForegroundColor Cyan
Write-Host ""
