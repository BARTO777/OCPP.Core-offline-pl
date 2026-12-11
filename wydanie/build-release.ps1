<#
.SYNOPSIS
  Buduje paczke wydania OCPP.Core offline-pl (Server + Management + baza SQLite) jako plik ZIP.

.DESCRIPTION
  Skrypt uzywany przez GitHub Actions (.github/workflows/release-offline-pl.yml),
  mozna go tez uruchomic recznie na Windows (PowerShell, .NET 10 SDK):

    cd C:\src\OCPP.Core-offline-pl
    .\wydanie\build-release.ps1 -Version V1.9.0-PL.1

  Wynik: katalog artifacts\ z plikiem ZIP i suma kontrolna SHA256.
  Programy sa publikowane jako "self-contained" (z wbudowanym .NET) - na komputerze
  docelowym nie trzeba instalowac .NET ani Hosting Bundle.
#>
param(
    [string]$Version = "dev",
    [string]$Runtime = "win-x64",
    [string]$OutDir = "artifacts"
)

$ErrorActionPreference = "Stop"
$repo = Split-Path $PSScriptRoot -Parent
if (-not [System.IO.Path]::IsPathRooted($OutDir)) { $OutDir = Join-Path $repo $OutDir }

# Nazwa w stylu wydan autora (OCPP.Core.V1.9.0.Portable.Framework.Dependent.zip)
$name  = "OCPP.Core.$Version.Offline.$Runtime.SelfContained"
$stage = Join-Path $OutDir $name
$zip   = Join-Path $OutDir "$name.zip"

if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }
if (Test-Path $zip)   { Remove-Item $zip -Force }
New-Item -ItemType Directory -Path $stage -Force | Out-Null

# MSBuild traktuje zmienne srodowiskowe jak wlasciwosci projektu: zmienna VERSION
# (np. "v1.9.0-pl.1") nadpisalaby wersje projektow i przerwala restore (blad NU1201/MSB4181).
Remove-Item Env:VERSION -ErrorAction SilentlyContinue

# Uruchamia polecenie dotnet; przy bledzie (np. chwilowy problem z siecia) ponawia do 3 razy.
function Invoke-Dotnet([string]$Title, [string[]]$Arguments) {
    for ($try = 1; $try -le 3; $try++) {
        Write-Host "=== $Title (proba $try) ==="
        & dotnet @Arguments
        if ($LASTEXITCODE -eq 0) { return }
        Write-Warning "$Title zakonczone bledem ($LASTEXITCODE)"
        Start-Sleep -Seconds 5
    }
    throw "$Title zakonczone bledem po 3 probach"
}

Write-Host "=== dotnet SDK: $(dotnet --version) ==="

# Najpierw pobranie pakietow dla bibliotek, po kolei (nie rownolegle)
foreach ($lib in "OCPP.Core.Server.Extensions", "OCPP.Core.Database") {
    $csproj = Join-Path (Join-Path $repo $lib) "$lib.csproj"
    Invoke-Dotnet "dotnet restore $lib" @("restore", $csproj)
}

foreach ($project in "OCPP.Core.Server", "OCPP.Core.Management") {
    $csproj = Join-Path (Join-Path $repo $project) "$project.csproj"
    $target = Join-Path $stage $project
    Invoke-Dotnet "dotnet publish $project ($Runtime, self-contained)" @("publish", $csproj, "-c", "Release", "-r", $Runtime, "--self-contained", "true", "-o", $target)

    # Wlaczenie bazy SQLite w appsettings.json (sciezka wzgledna .\..\SQLite\OCPP.Core.sqlite)
    $settings = Join-Path $target "appsettings.json"
    $text = [System.IO.File]::ReadAllText($settings)
    $pattern = '//"SQLite":'
    $count = ([regex]::Matches($text, [regex]::Escape($pattern))).Count
    if ($count -ne 1) { throw "appsettings.json ($project): oczekiwano 1 wpisu $pattern, znaleziono $count" }
    $text = $text.Replace($pattern, '"SQLite":')
    [System.IO.File]::WriteAllText($settings, $text, (New-Object System.Text.UTF8Encoding($false)))

    # Plik konfiguracji deweloperskiej nie jest potrzebny w wydaniu
    $dev = Join-Path $target "appsettings.Development.json"
    if (Test-Path $dev) { Remove-Item $dev -Force }
}

Write-Host "=== Pliki dodatkowe ==="
$sqlite = Join-Path $stage "SQLite"
New-Item -ItemType Directory -Path $sqlite -Force | Out-Null
Copy-Item (Join-Path $repo "SQLite/OCPP.Core.sqlite") $sqlite
Copy-Item (Join-Path $repo "Simulators") (Join-Path $stage "Simulators") -Recurse
Copy-Item (Join-Path $repo "LICENSE") $stage
Copy-Item (Join-Path $repo "README-offline-pl.md") $stage
# Instrukcje PL i EN: koncowki linii Windows (CRLF) i UTF-8 z BOM - dla Notatnika
foreach ($txt in "CZYTAJ-MNIE.txt", "README-FIRST.txt") {
    $readme = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot $txt))
    $readme = [regex]::Replace($readme.TrimStart([char]0xFEFF), "\r?\n", "`r`n")
    [System.IO.File]::WriteAllText((Join-Path $stage $txt), $readme, (New-Object System.Text.UTF8Encoding($true)))
}

Write-Host "=== ZIP ==="
Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory($stage, $zip, [System.IO.Compression.CompressionLevel]::Optimal, $false)

$hash = (Get-FileHash $zip -Algorithm SHA256).Hash.ToLowerInvariant()
"$hash  $name.zip" | Out-File -FilePath "$zip.sha256" -Encoding ascii -NoNewline

Write-Host "Gotowe: $zip"
Write-Host "SHA256: $hash"
