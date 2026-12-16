$ErrorActionPreference = "Stop"
$installer = Join-Path $PSScriptRoot "engine/installer/MasterHub.iss"
if (-not (Test-Path $installer)) { throw "Pinned engine installer script not found: $installer" }

$content = Get-Content $installer -Raw
$codeMarker = "(?ms)^\[Code\]\s*.*\z"
if ($content -notmatch $codeMarker) { throw "Could not locate the installer [Code] section." }

$cleanInstallCode = @'
[Code]
function IsExistingMasterControlInstall(): Boolean;
var
  UninstallKey: String;
begin
  UninstallKey := 'Software\Microsoft\Windows\CurrentVersion\Uninstall\{6F0B1B7B-5E0C-4C57-9B52-7A4D3E2C9A11}_is1';
  Result := RegKeyExists(HKCU, UninstallKey) or RegKeyExists(HKLM, UninstallKey);
end;

procedure CurStepChanged(CurStep: TSetupStep);
var
  ExistingDataDir, BackupDir: String;
begin
  if (CurStep = ssInstall) and not HasCleanDataBaseline() then
  begin
    ExistingDataDir := ExpandConstant('{userappdata}\\MasterHub');
    if DirExists(ExistingDataDir) then
    begin
      BackupDir := ExpandConstant('{userappdata}\\MasterHub-backup-before-clean-install-' +
        GetDateTimeString('yyyymmdd-hhnnss', '-', '-'));
      if not RenameFile(ExistingDataDir, BackupDir) then
        RaiseException('Could not move the previous MasterHub data folder out of the way: ' + ExistingDataDir);
    end;
    if not RegWriteStringValue(HKCU, 'Software\\Master Control', 'DataBaselineVersion', '{#AppVersion}') then
      RaiseException('Could not record the clean data baseline; setup cannot safely continue.');
  end;
end;
'@

$content = [regex]::Replace($content, $codeMarker, $cleanInstallCode)
if ($content -notmatch "backup-before-clean-install" -or $content -match "BackupOneProfile" -or $content -notmatch "HasCleanDataBaseline") {
    throw "Installer clean-install patch did not apply correctly."
}
[IO.File]::WriteAllText($installer, $content, [Text.UTF8Encoding]::new($false))
Write-Host "First install archives legacy data once; later updates preserve settings and profiles."
