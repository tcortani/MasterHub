# Builds the pinned MasterControl engine and creates a Windows x64 installer.
# Run from the repository root on Windows with .NET 10 and Inno Setup 6 installed.
$ErrorActionPreference = "Stop"
$solution = "engine/MasterHub.slnx"
if (-not (Test-Path $solution)) {
  throw "Hardware engine submodule is missing. Run: git submodule update --init --recursive"
}
git -C engine fetch origin cde7e330a98b0ba899bed1d9a6b31c187654a8ba
git -C engine checkout --detach cde7e330a98b0ba899bed1d9a6b31c187654a8ba
dotnet build $solution --nologo -c Release
if ($LASTEXITCODE -ne 0) { throw "Build failed." }

$common = @("-c","Release","-r","win-x64","--self-contained","-p:PublishSingleFile=true","-p:IncludeNativeLibrariesForSelfExtract=true","-p:EnableCompressionInSingleFile=true","-p:DebugType=none","-p:DebugSymbols=false","-p:SatelliteResourceLanguages=en")
dotnet publish engine/src/MasterHub.Avalonia/MasterHub.Avalonia.csproj @common -o publish
if ($LASTEXITCODE -ne 0) { throw "Desktop publish failed." }
dotnet publish engine/src/MasterHub.Cli/MasterHub.Cli.csproj @common -o publish
if ($LASTEXITCODE -ne 0) { throw "CLI publish failed." }

$required = @("MasterHub.Avalonia.exe","masterhub-cli.exe")
foreach ($name in $required) {
  if (-not (Test-Path "publish/$name")) { throw "Missing publish output: $name" }
}
Get-ChildItem publish -Recurse | Where-Object { -not $_.PSIsContainer -and $_.Name -notin $required } | Remove-Item -Force
Get-ChildItem publish -Directory | Remove-Item -Recurse -Force
New-Item -ItemType Directory -Path publish/profiles -Force | Out-Null
Copy-Item Profiles/star-citizen-cockpit.json,Profiles/personal-controls.json -Destination publish/profiles

$iscc = "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe"
if (-not (Test-Path $iscc)) { throw "Install Inno Setup 6 before building the installer." }
$version = "0.1.4"
$source = (Resolve-Path publish).Path
$iss = "engine/installer/MasterHub.iss"
& $iscc "/DAppVersion=$version" "/DSourceDir=$source" $iss
if ($LASTEXITCODE -ne 0) { throw "Installer build failed." }
Compress-Archive -Path publish/MasterHub.Avalonia.exe,publish/masterhub-cli.exe -DestinationPath MasterControl-Windows-x64-Portable.zip -CompressionLevel Optimal -Force
Write-Host "Installer: engine/installer-out/MasterControl-Setup-$version.exe"
Write-Host "Portable: MasterControl-Windows-x64-Portable.zip"
