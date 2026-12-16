$ErrorActionPreference = "Stop"
$installer = Join-Path $PSScriptRoot "engine/installer/MasterHub.iss"
if (-not (Test-Path $installer)) { throw "Pinned engine installer script not found: $installer" }

$content = Get-Content $installer -Raw
$codeMarker = "(?ms)^\[Code\]\s*.*\z"
if ($content -notmatch $codeMarker) { throw "Could not locate the installer [Code] section." }

$cleanInstallCode = @'
[Code]
procedure CurStepChanged(CurStep: TSetupStep);
var
  ExistingDataDir, BackupDir: String;
begin
  if CurStep = ssInstall then
  begin
    ExistingDataDir := ExpandConstant('{userappdata}\MasterHub');
    if DirExists(ExistingDataDir) then
    begin
      BackupDir := ExpandConstant('{userappdata}\MasterHub-backup-before-clean-install-' +
        GetDateTimeString('yyyymmdd-hhnnss', '-', '-'));
      if not RenameFile(ExistingDataDir, BackupDir) then
        RaiseException('Could not move the previous MasterHub data folder out of the way: ' + ExistingDataDir);
    end;
  end;
end;
'@

$content = [regex]::Replace($content, $codeMarker, $cleanInstallCode)
if ($content -notmatch "backup-before-clean-install" -or $content -match "BackupOneProfile") {
    throw "Installer clean-install patch did not apply correctly."
}
[IO.File]::WriteAllText($installer, $content, [Text.UTF8Encoding]::new($false))
Write-Host "Installer configured for a clean MasterHub data start; previous data is archived, not imported."
