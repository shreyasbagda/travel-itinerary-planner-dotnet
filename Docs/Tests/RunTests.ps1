$ErrorActionPreference = 'Stop'
$siteDirectory = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..\TravelPlanner'))
$compiler = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
$testExe = Join-Path $PSScriptRoot 'ItineraryTests.exe'
& $compiler /nologo "/out:$testExe" /r:System.Web.dll (Join-Path $PSScriptRoot 'ItineraryTests.cs') (Join-Path $siteDirectory 'Code\Itinerary.cs') (Join-Path $siteDirectory 'Code\Models.cs') (Join-Path $siteDirectory 'Code\Helper.cs')
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
& $testExe
exit $LASTEXITCODE
