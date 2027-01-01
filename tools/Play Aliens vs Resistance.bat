@echo off
title Aliens vs Resistance
set "SELF=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$t=[IO.File]::ReadAllText($env:SELF); $i=$t.LastIndexOf('#'+'START'); & ([ScriptBlock]::Create($t.Substring($i)))"
if errorlevel 1 pause
exit /b
#START
# Lies in "Rusted Warfare\mods\units". Gets the newest DEV build and the newest release of the mod from GitHub, if they are
# not here yet, and starts the game. Without internet the game starts with the files that are here.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
$units = Split-Path -Parent $env:SELF
$api   = 'https://api.github.com/repos/Baha808/aliens-vs-resistance/releases/'
$bad   = 0

if (Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.ProcessName -like 'Rusted Warfare*' }) {
  Write-Host 'Rusted Warfare is still open. Close it and start this again. Nothing was changed.' -ForegroundColor Yellow
  exit 1
}
foreach ($b in @(@('DEV build', 'tags/dev', 'Aliens.vs.Resistance.DEV.rwmod'), @('Release', 'latest', 'Aliens.vs.Resistance.rwmod'))) {
  $to = Join-Path $units $b[2]
  $tmp = Join-Path ([IO.Path]::GetTempPath()) ($b[2] + '.part')
  try {
    $r = Invoke-RestMethod -UseBasicParsing -Uri ($api + $b[1])
    $a = $r.assets | Where-Object { $_.name -eq $b[2] } | Select-Object -First 1
    if (-not $a) { throw 'GitHub is just making a new one. Try again in a minute.' }
    $want = $a.digest -replace '^sha256:', ''
    if ((Test-Path -LiteralPath $to) -and ((Get-FileHash -LiteralPath $to -Algorithm SHA256).Hash -eq $want)) {
      Write-Host ($b[0] + ': you have the newest one.') -ForegroundColor Green
      continue
    }
    Write-Host ('{0}: downloading {1:N0} MB...' -f $b[0], ($a.size / 1MB))
    Invoke-WebRequest -UseBasicParsing -Uri $a.browser_download_url -OutFile $tmp
    if ((Get-FileHash -LiteralPath $tmp -Algorithm SHA256).Hash -ne $want) { throw 'The download is damaged.' }
    Move-Item -LiteralPath $tmp -Destination $to -Force
    Write-Host ($b[0] + ': updated.') -ForegroundColor Green
  } catch {
    $bad++
    Write-Host ($b[0] + ' was not updated: ' + $_.Exception.Message) -ForegroundColor Red
    if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Force }
  }
}
Start-Process 'steam://rungameid/647960'
if ($bad -gt 0) { exit 1 }
