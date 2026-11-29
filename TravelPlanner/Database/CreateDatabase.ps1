# Safe setup: creates a new database when absent, otherwise upgrades this copy.
# It never drops a database or deletes existing user data.
$ErrorActionPreference = 'Stop'
$projectDir = Split-Path -Parent $PSScriptRoot
$appDataPath = Join-Path $projectDir 'App_Data'
New-Item -ItemType Directory -Path $appDataPath -Force | Out-Null
$databasePath = [IO.Path]::GetFullPath((Join-Path $appDataPath 'TravelPlannerDB.mdf'))
$logPath = Join-Path $appDataPath 'TravelPlannerDB_log.ldf'
$serverName = '(LocalDB)\MSSQLLocalDB'
Add-Type -AssemblyName System.Data
function Invoke-Batches($connection, $filePath) {
    $sql = Get-Content -LiteralPath $filePath -Raw
    foreach ($batch in [regex]::Split($sql, '(?im)^\s*GO\s*$')) {
        if ($batch.Trim()) {
            $command = $connection.CreateCommand()
            $command.CommandText = $batch
            $command.CommandTimeout = 60
            try { $command.ExecuteNonQuery() | Out-Null } finally { $command.Dispose() }
        }
    }
}
try {
    if (-not (Test-Path -LiteralPath $databasePath)) {
        # A path-based name prevents collisions with other project copies.
        $hash = [Security.Cryptography.SHA256]::Create()
        $suffix = ([BitConverter]::ToString($hash.ComputeHash([Text.Encoding]::UTF8.GetBytes($databasePath)))).Replace('-', '').Substring(0,12)
        $hash.Dispose()
        $databaseName = 'TravelPlanner_' + $suffix
        $masterConnection = New-Object System.Data.SqlClient.SqlConnection("Data Source=$serverName;Initial Catalog=master;Integrated Security=True")
        $masterConnection.Open()
        try {
            $command = $masterConnection.CreateCommand()
            $safeMdf = $databasePath.Replace("'", "''")
            $safeLdf = $logPath.Replace("'", "''")
            $command.CommandText = "CREATE DATABASE [$databaseName] ON PRIMARY (NAME=N'TravelPlannerData', FILENAME=N'$safeMdf') LOG ON (NAME=N'TravelPlannerLog', FILENAME=N'$safeLdf')"
            $command.ExecuteNonQuery() | Out-Null
        } finally { $masterConnection.Dispose() }
    }
    $builder = New-Object System.Data.SqlClient.SqlConnectionStringBuilder
    $builder['Data Source'] = $serverName
    $builder['AttachDbFilename'] = $databasePath
    $builder['Integrated Security'] = $true
    $connection = New-Object System.Data.SqlClient.SqlConnection($builder.ConnectionString)
    $connection.Open()
    try {
        $check = $connection.CreateCommand()
        $check.CommandText = "SELECT COUNT(*) FROM sys.tables WHERE name='Users'"
        if ([int]$check.ExecuteScalar() -eq 0) {
            Invoke-Batches $connection (Join-Path $PSScriptRoot 'TravelPlannerDB-Tables.sql')
        }
        Invoke-Batches $connection (Join-Path $PSScriptRoot 'Upgrade-Itinerary.sql')
        Write-Host 'Database ready. Existing accounts and trips were preserved.' -ForegroundColor Green
        Write-Host $databasePath
    } finally { $connection.Dispose() }
} catch {
    Write-Error ('Setup failed: ' + $_.Exception.Message)
    exit 1
}

