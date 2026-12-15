# Builds the pinned MasterHub engine and creates a Windows x64 installer.
# Run from the repository root on Windows with .NET 10 and Inno Setup 6 installed.
$ErrorActionPreference = "Stop"
$solution = "engine/MasterHub.slnx"
if (-not (Test-Path $solution)) {
  throw "Hardware engine submodule is missing. Run: git submodule update --init --recursive"
}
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

$iscc = "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe"
if (-not (Test-Path $iscc)) { throw "Install Inno Setup 6 before building the installer." }
$version = "0.1.4"
$source = (Resolve-Path publish).Path
$iss = "engine/installer/MasterHub.iss"
$issText = Get-Content $iss -Raw
$issText = $issText.Replace('Filename: "{app}\MasterHub.Avalonia.exe"; Description: "Start MasterHub"; Flags: nowait postinstall skipifsilent', '; Launch deferred until after profile setup.')
Set-Content -Path $iss -Value $issText -NoNewline -Encoding utf8
& $iscc "/DAppVersion=$version" "/DSourceDir=$source" $iss
if ($LASTEXITCODE -ne 0) { throw "Installer build failed." }
Compress-Archive -Path publish/MasterHub.Avalonia.exe,publish/masterhub-cli.exe -DestinationPath MasterHub-Windows-x64-Portable.zip -CompressionLevel Optimal -Force
Write-Host "Installer: engine/installer-out/MasterHub-Setup-$version.exe"
Write-Host "Portable: MasterHub-Windows-x64-Portable.zip"
