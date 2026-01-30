$Public  = Join-Path $PSScriptRoot 'Public'
$Private = Join-Path $PSScriptRoot 'Private'

Get-ChildItem $Private -Filter *.ps1 | ForEach-Object { . $_.FullName }
Get-ChildItem $Public  -Filter *.ps1 | ForEach-Object { . $_.FullName }