
#define MyAppName         "DOOM: The Dark Ages"
#define MyAppVersion      "0.1.0"
#define MyAppPublisher    "CWStudioBridge | audiofeel"

#define NeedSpace         "43620"
#define Compo1Size        "12698"
#define Compo2Size        "1229"
#define Compo3Size        "819"
#define NeedSpaceBytes (Int(NeedSpace) * 1024 * 1024)
#define MyAppSafeName StringChange(MyAppName, ":", "")
#define DiskPassword      "test123"

#define Data1
#define Data1Path         "data1.bin"

#define Data2
#define Data2Path         "data2.bin"

#define Data3
#define Data3Path         "data3.bin"

#define Data4
#define Data4Path         "data4.bin"

#define Compo1
#define Compo1Path        "Compo1.bin"

#define Compo2
#define Compo2Path        "Compo2.bin"

#define Compo3
#define Compo3Path        "Compo3.bin"

#define Icon1Name         "DOOM - The Dark Ages"
#define Icon1Exe          "idTechLauncher.exe"
#define Icon1Path         "{app}"
#define Icon1Key          "-Steam"

[Setup]
AppId={#MyAppSafeName}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\{#MyAppSafeName}
DirExistsWarning=False
DisableProgramGroupPage=True
DisableReadyPage=True
; TEMP DISABLED FOR DIAGNOSTICS: Inno Setup disk-space validation.
; ExtraDiskSpaceRequired={#NeedSpaceBytes}
OutputBaseFilename={#MyAppSafeName}
SetupArchitecture=x64
SetupIconFile=Files\setup.ico
UninstallDisplayIcon={uninstallexe}
UninstallDisplayName={#MyAppName}
UninstallFilesDir={app}\Uninstall
UsePreviousAppDir=False
WizardStyle=modern dark

[Icons]
Name: "{autodesktop}\{#Icon1Name}"; Filename: "{#Icon1Path}\{#Icon1Exe}"; Parameters: {#Icon1Key}; WorkingDir: "{#Icon1Path}"
; TEMP DISABLED: Check: ShouldCreateDesktopIcon
Name: "{autoprograms}\{#Icon1Name}"; Filename: "{#Icon1Path}\{#Icon1Exe}"; Parameters: {#Icon1Key}; WorkingDir: "{#Icon1Path}"
; TEMP DISABLED: Check: ShouldCreateStartMenuIcon
Name: "{group}\{cm:UninstallProgram,{#MyAppSafeName}}"; Filename: "{uninstallexe}"
; TEMP DISABLED: Check: ShouldCreateStartMenuIcon

[Files]
Source: "Files\LibraryHero-Light.jpg"; Flags: dontcopy
Source: "Files\LibraryHero-Dark.jpg"; Flags: dontcopy
Source: "Modules\CWStudioBridge.dll"; Flags: dontcopy
Source: "Modules\FAExtract.dll"; Flags: dontcopy
Source: "Unpack\unarc.dll"; Flags: dontcopy
Source: "Files\setup.ico"; Flags: dontcopy

[Code]
#include "Modules\CWStudioBridgeHandle.iss"
#include "Modules\FAExtractHandle.iss"

function FAGetTickCount64: Int64;
  external 'GetTickCount64@kernel32.dll stdcall';

function SetTimer(hWnd: HWND; nIDEvent: UINT_PTR; uElapse: UINT; lpTimerFunc: NativeInt): UINT_PTR;
  external 'SetTimer@user32.dll stdcall';
function KillTimer(hWnd: HWND; uIDEvent: UINT_PTR): BOOL;
  external 'KillTimer@user32.dll stdcall';

var
  CWSNavigationTimer: UINT_PTR;
  CWSNavigationTargetIndex: Integer;
  CWSForm: ICWSForm;
  CWSExitDialog: ICWSContentDialog;
  CWSCancelDialog: ICWSContentDialog;
  CWSExitDialogActive: Boolean;
  CWSTitleBar: ICWSTitleBar;
  CWSNavigation: ICWSNavigationView;
  CWSFrame: ICWSFrame;
  CWSPageScrollBox: ICWSScrollBox;
  CWSPageColumn: ICWSPanel;
  CWSThemeButtonIndex: Integer;
  CWSAppearanceThemeTitle: ICWSTextBlock;
  CWSAppearanceThemeDescription: ICWSTextBlock;
  CWSAppearanceBackdropTitle: ICWSTextBlock;
  CWSAppearanceBackdropDescription: ICWSTextBlock;
  CWSAppearanceCornersTitle: ICWSTextBlock;
  CWSAppearanceCornersDescription: ICWSTextBlock;
  CWSAppearanceBorderModeTitle: ICWSTextBlock;
  CWSAppearanceBorderModeDescription: ICWSTextBlock;
  CWSAppearanceBorderColorTitle: ICWSTextBlock;
  CWSAppearanceBorderColorDescription: ICWSTextBlock;
  CWSAppearanceAccentTitle: ICWSTextBlock;
  CWSAppearanceAccentDescription: ICWSTextBlock;
  CWSAppearanceThemePanel: ICWSPanel;
  CWSAppearanceThemeCombo: ICWSComboBox;
  CWSAppearanceBackdropPanel: ICWSPanel;
  CWSAppearanceBackdropCombo: ICWSComboBox;
  CWSAppearanceCornersPanel: ICWSPanel;
  CWSAppearanceCornersCombo: ICWSComboBox;
  CWSAppearanceBorderModePanel: ICWSPanel;
  CWSAppearanceBorderModeCombo: ICWSComboBox;
  CWSAppearanceBorderColorPanel: ICWSPanel;
  CWSAppearanceBorderColorPicker: ICWSColorPicker;
  CWSAppearanceBorderColorValue: ICWSTextBlock;
  CWSAppearanceAccentPanel: ICWSPanel;
  CWSAppearanceAccentPicker: ICWSColorPicker;
  CWSAppearanceAccentValue: ICWSTextBlock;

  CWSPageTitle: ICWSTextBlock;
  CWSPageSubtitle: ICWSTextBlock;

  { Game page }
  CWSHeroHost: ICWSPanel;
  CWSHeroImage: ICWSHeroImage;
  CWSHeroOverlay: ICWSAcrylicPanel;
  CWSHeroPlaceholder: ICWSTextBlock;
  CWSHeroBadge: ICWSTextBlock;
  CWSHeroTitle: ICWSTextBlock;
  CWSHeroSubtitle: ICWSTextBlock;
  CWSHeroInstall: ICWSButton;
  CWSGameEditionPanel: ICWSPanel;
  CWSGameEditionTitle: ICWSTextBlock;
  CWSGameEditionValue: ICWSTextBlock;
  CWSGameSizePanel: ICWSPanel;
  CWSGameSizeTitle: ICWSTextBlock;
  CWSGameSizeValue: ICWSTextBlock;
  CWSGameContentPanel: ICWSPanel;
  CWSGameContentTitle: ICWSTextBlock;
  CWSGameContentValue: ICWSTextBlock;
  CWSAboutPanel: ICWSPanel;
  CWSAboutTitle: ICWSTextBlock;
  CWSAboutText: ICWSTextBlock;
  CWSRequirementsPanel: ICWSPanel;
  CWSRequirementsTitle: ICWSTextBlock;
  CWSRequirementsText: ICWSTextBlock;

  { Content page }
  CWSFolderPanel: ICWSPanel;
  CWSFolderLabel: ICWSTextBlock;
  CWSFolderTextBox: ICWSTextBox;
  CWSBrowseButton: ICWSButton;
  CWSComponentsHeading: ICWSTextBlock;

  CWSCorePanel: ICWSPanel;
  CWSCoreCheckBox: ICWSCheckBox;
  CWSCoreDescription: ICWSTextBlock;
  CWSCoreSize: ICWSTextBlock;

  CWSTexturesPanel: ICWSPanel;
  CWSTexturesCheckBox: ICWSCheckBox;
  CWSTexturesDescription: ICWSTextBlock;
  CWSTexturesSize: ICWSTextBlock;

  CWSVoicePanel: ICWSPanel;
  CWSVoiceCheckBox: ICWSCheckBox;
  CWSVoiceDescription: ICWSTextBlock;
  CWSVoiceSize: ICWSTextBlock;

  CWSBonusPanel: ICWSPanel;
  CWSBonusCheckBox: ICWSCheckBox;
  CWSBonusDescription: ICWSTextBlock;
  CWSBonusSize: ICWSTextBlock;

  CWSSelectionPanel: ICWSPanel;
  CWSSelectionTitle: ICWSTextBlock;
  CWSSelectionTotal: ICWSTextBlock;
  CWSSelectionCount: ICWSTextBlock;
  CWSSelectionFreeSpace: ICWSTextBlock;
  CWSShortcutsHeading: ICWSTextBlock;
  CWSDesktopCheckBox: ICWSCheckBox;
  CWSStartMenuCheckBox: ICWSCheckBox;
  CWSOptionsStatus: ICWSTextBlock;
  CWSOptionsBack: ICWSButton;
  CWSOptionsInstall: ICWSButton;

  { Installation page }
  CWSInstallStatusPanel: ICWSPanel;
  CWSInstallStatusTitle: ICWSTextBlock;
  CWSInstallStatusText: ICWSTextBlock;
  CWSProgressPanel: ICWSPanel;
  CWSOverallLabel: ICWSTextBlock;
  CWSOverallValue: ICWSTextBlock;
  CWSOverallBar: ICWSProgressBar;
  CWSArchiveLabel: ICWSTextBlock;
  CWSArchiveValue: ICWSTextBlock;
  CWSArchiveBar: ICWSProgressBar;
  CWSCurrentArchive: ICWSTextBlock;
  CWSCurrentFile: ICWSTextBlock;
  CWSSpeedPanel: ICWSPanel;
  CWSSpeedLabel: ICWSTextBlock;
  CWSSpeedValue: ICWSTextBlock;
  CWSElapsedPanel: ICWSPanel;
  CWSElapsedLabel: ICWSTextBlock;
  CWSElapsedValue: ICWSTextBlock;
  CWSRemainingPanel: ICWSPanel;
  CWSRemainingLabel: ICWSTextBlock;
  CWSRemainingValue: ICWSTextBlock;
  CWSFilesPanel: ICWSPanel;
  CWSFilesLabel: ICWSTextBlock;
  CWSFilesValue: ICWSTextBlock;
  CWSInstallNote: ICWSTextBlock;
  CWSInstallStart: ICWSButton;
  CWSInstallBack: ICWSButton;
  CWSPauseButton: ICWSButton;
  CWSCancelButton: ICWSButton;

  Extractor: FFAExtract;
  EngineInitError: String;
  ExtractRunning: Boolean;
  CancelRequested: Boolean;
  ExtractionError: Boolean;
  ExtractionCancelled: Boolean;
  ExtractionSucceeded: Boolean;
  CleanupSucceeded: Boolean;
  ExtractionStarted: Boolean;
  ExtractionResult: Integer;
  ExtractionExceptionMessage: String;
  ExtractionStartTick: Int64;
  CurrentWizardPageID: Integer;

  InstallTargetDir: String;
  InstallTextures: Boolean;
  InstallVoice: Boolean;
  InstallBonus: Boolean;
  InstallDesktopShortcut: Boolean;
  InstallStartMenuShortcut: Boolean;
  OptionsCaptured: Boolean;

#include "Modules\FAExtract.Manifest.iss"

function FormatFixed2(Value: Extended): String;
var
  Scaled: Int64;
  Fraction: Int64;
begin
  if Value < 0 then
    Value := 0;

  Scaled := Round(Value * 100);
  Fraction := Scaled mod 100;
  Result := IntToStr(Scaled div 100) + '.';

  if Fraction < 10 then
    Result := Result + '0';

  Result := Result + IntToStr(Fraction);
end;

function FormatSizeMB(Bytes: Int64): String;
begin
  Result := FormatFixed2(Bytes / 1048576.0) + ' MB';
end;

function FormatSizeGB(Megabytes: Int64): String;
begin
  Result := FormatFixed2(Megabytes / 1024.0) + ' GB';
end;

function GetSelectedSizeMB: Int64;
begin
  Result := StrToInt('{#NeedSpace}');

  { TEMP DISABLED: component checkbox filters for the diagnostic run.
  if InstallTextures then
    Result := Result + StrToInt('{#Compo1Size}');

  if InstallVoice then
    Result := Result + StrToInt('{#Compo2Size}');

  if InstallBonus then
    Result := Result + StrToInt('{#Compo3Size}');
  }

  Result := Result + StrToInt('{#Compo1Size}');
  Result := Result + StrToInt('{#Compo2Size}');
  Result := Result + StrToInt('{#Compo3Size}');
end;

function UpdateUninstallDisplaySize: Boolean;
var
  UninstallKey: String;
  SelectedSizeMB: Int64;
begin
  SelectedSizeMB := GetSelectedSizeMB;

  UninstallKey := 'Software\Microsoft\Windows\CurrentVersion\Uninstall\' + Copy('{#SetupSetting("AppId")}', 2, 255) + '_is1';

  Result := RegWriteDWordValue(HKEY_AUTO, UninstallKey, 'EstimatedSize', Cardinal(SelectedSizeMB * 1024));
end;

function FormatDuration(Seconds: Int64): String;
var
  Hours: Int64;
  Minutes: Int64;
  Remaining: Int64;
begin
  if Seconds < 0 then
    Result := '--'
  else
  begin
    Hours := Seconds div 3600;
    Minutes := (Seconds mod 3600) div 60;
    Remaining := Seconds mod 60;
    Result := IntToStr(Hours) + ':';

    if Minutes < 10 then
      Result := Result + '0';

    Result := Result + IntToStr(Minutes) + ':';

    if Remaining < 10 then 
      Result := Result + '0';

    Result := Result + IntToStr(Remaining);
  end;
end;

function FormatPercent(Value: Extended): String;
var
  P: Integer;
begin
  if Value < 0 then
    Value := 0;

  if Value > 100 then
    Value := 100;

  P := Round(Value * 10);
  Result := IntToStr(P div 10) + '.' + IntToStr(P mod 10) + '%';
end;

function PercentToPosition(Value: Extended): Integer;
begin
  if Value < 0 then
    Value := 0;

  if Value > 100 then
    Value := 100;

  Result := Round(Value * 10);
end;

{ TEMP DISABLED: these functions were used by the [Icons] Check directives.
function ShouldCreateDesktopIcon: Boolean;
begin
  Result := ExtractionSucceeded and InstallDesktopShortcut;
end;

function ShouldCreateStartMenuIcon: Boolean;
begin
  Result := ExtractionSucceeded and InstallStartMenuShortcut;
end;
}

function QueueArchive(const AFileName: String; var AError: String): Boolean;
var
  ArchivePath: String;
  Code: Integer;
begin
  Result := False;
  ArchivePath := AddBackslash(ExpandConstant('{src}')) + AFileName;

  { TEMP DISABLED: checking whether the archive exists beside Setup.exe.
  if not FileExists(ArchivePath) then
  begin
    AError := 'Archive not found: ' + AFileName + #13#10 + 'Place the archive next to Setup.exe.' + #13#10 + ArchivePath;
    Exit;
  end;
  }

  Code := Extractor.AddArchive(ArchivePath, '{#DiskPassword}');

  { TEMP DISABLED: checking the FAExtract AddArchive return code.
  if Code <> FAEXTRACT_OK then
  begin
    AError := 'Could not add archive to the extraction queue: ' + AFileName + #13#10 + 'Code: ' + IntToStr(Code) + #13#10 + Extractor.GetErrorMessage;
    Exit;
  end;
  }

  Result := True;
end;

function PrepareToInstall(var NeedsRestart: Boolean): String;
var
  Code: Integer;
  FreeBytes: Int64;
  TotalBytes: Int64;
  RequiredBytes: Int64;
  DriveRoot: String;
begin
  Result := '';
  { TEMP DISABLED: FAExtract initialization-error validation.
  if EngineInitError <> '' then
  begin
    Result := EngineInitError;
    Exit;
  end;
  }
  if Extractor = nil then
  begin
    Result := 'FAExtract engine is not initialized.';
    Exit;
  end;

  { TEMP DISABLED: manual free-space and required-space validation.
  DriveRoot := ExtractFileDrive(InstallTargetDir);
  if (DriveRoot = '') or not GetSpaceOnDisk64(AddBackslash(DriveRoot), FreeBytes, TotalBytes) then
  begin
    Result := 'Could not determine the available disk space.';
    Exit;
  end;

  RequiredBytes := GetSelectedSizeMB * 1048576;
  if FreeBytes < RequiredBytes then
  begin
    Result := 'Not enough free disk space. Required: ' + FormatSizeGB(GetSelectedSizeMB) + ', available: ' + FormatFixed2(FreeBytes / 1073741824.0) + ' GB.';
    Exit;
  end;
  }

  Code := Extractor.ClearArchives;
  { TEMP DISABLED: checking the FAExtract ClearArchives return code.
  if Code <> FAEXTRACT_OK then
  begin
    Result := 'Could not clear the archive queue. Code: ' + IntToStr(Code);
    Exit;
  end;
  }

#ifdef Data1
  { TEMP DISABLED: aborting the install on the QueueArchive result.
  if not QueueArchive('{#Data1Path}', Result) then Exit;
  }
  QueueArchive('{#Data1Path}', Result);
#endif
#ifdef Data2
  { TEMP DISABLED: aborting the install on the QueueArchive result.
  if not QueueArchive('{#Data2Path}', Result) then Exit;
  }
  QueueArchive('{#Data2Path}', Result);
#endif
#ifdef Data3
  { TEMP DISABLED: aborting the install on the QueueArchive result.
  if not QueueArchive('{#Data3Path}', Result) then Exit;
  }
  QueueArchive('{#Data3Path}', Result);
#endif
#ifdef Data4
  { TEMP DISABLED: aborting the install on the QueueArchive result.
  if not QueueArchive('{#Data4Path}', Result) then Exit;
  }
  QueueArchive('{#Data4Path}', Result);
#endif
#ifdef Compo1
  { TEMP DISABLED: InstallTextures checkbox filter and QueueArchive result check.
  if InstallTextures then
    if not QueueArchive('{#Compo1Path}', Result) then Exit;
  }
  QueueArchive('{#Compo1Path}', Result);
#endif
#ifdef Compo2
  { TEMP DISABLED: InstallVoice checkbox filter and QueueArchive result check.
  if InstallVoice then
    if not QueueArchive('{#Compo2Path}', Result) then Exit;
  }
  QueueArchive('{#Compo2Path}', Result);
#endif
#ifdef Compo3
  { TEMP DISABLED: InstallBonus checkbox filter and QueueArchive result check.
  if InstallBonus then
    if not QueueArchive('{#Compo3Path}', Result) then Exit;
  }
  QueueArchive('{#Compo3Path}', Result);
#endif

  { TEMP DISABLED: checking the total number of queued archives.
  if Extractor.GetArchiveCount = 0 then
    Result := 'The archive queue is empty.';
  }
end;

procedure UpdateExtractionButtons;
var
  State: Integer;
begin
  if Extractor = nil then
  begin
    if CWSPauseButton <> nil then
      CWSPauseButton.SetEnabled(False);

    if CWSCancelButton <> nil then
      CWSCancelButton.SetEnabled(False);
    Exit;
  end;

  State := Extractor.GetState;
  if CWSPauseButton <> nil then
  begin
    CWSPauseButton.SetEnabled(ExtractRunning and not CancelRequested and (State in [FAEXTRACT_STATE_EXTRACTING, FAEXTRACT_STATE_PAUSED]));

    if State = FAEXTRACT_STATE_PAUSED then
      CWSPauseButton.SetText('Resume')
    else
      CWSPauseButton.SetText('Pause');
  end;

  if CWSCancelButton <> nil then
    CWSCancelButton.SetEnabled(ExtractRunning and not CancelRequested and (State in [FAEXTRACT_STATE_PREPARING, FAEXTRACT_STATE_EXTRACTING, FAEXTRACT_STATE_PAUSED]));
end;

procedure ProgressCallback;
var
  P: TFAExtractProgress;
  Info: TFAExtractArchiveInfo;
  InfoCode: Integer;
  ArchiveName: String;
  FileName: String;
  ElapsedSeconds: Int64;
begin
  if (Extractor = nil) or (CWSOverallBar = nil) then 
    Exit;

  if Extractor.GetProgress(P) <> FAEXTRACT_OK then 
    Exit;


  ArchiveName := Extractor.GetCurrentArchive;
  FileName := Extractor.GetCurrentFile;

  if P.State = FAEXTRACT_STATE_PAUSED then
    CWSInstallStatusTitle.SetText('Extraction paused')
  else
    case P.Stage of
      FAEXTRACT_STAGE_PREPARING:
        CWSInstallStatusTitle.SetText('Analyzing archives...');
      FAEXTRACT_STAGE_EXTRACTING:
        CWSInstallStatusTitle.SetText('Extracting game files...');
      FAEXTRACT_STAGE_FINISHED:
        CWSInstallStatusTitle.SetText('Extraction completed');
    else
      CWSInstallStatusTitle.SetText('Preparing extraction...');
    end;

  if ArchiveName = '' then
    CWSCurrentArchive.SetText('Archive: --')
  else
    CWSCurrentArchive.SetText('Archive ' + IntToStr(P.ArchiveIndex) + ' of ' + IntToStr(P.ArchiveCount) + ': ' + ExtractFileName(ArchiveName));

  if Length(FileName) > 110 then
    FileName := '...' + Copy(FileName, Length(FileName) - 106, 107);

  if FileName = '' then
    CWSCurrentFile.SetText('Current file: --')
  else
    CWSCurrentFile.SetText('Current file: ' + FileName);

  CWSOverallBar.SetValue(P.OverallPercent);
  CWSOverallValue.SetText(FormatPercent(P.OverallPercent));
  CWSArchiveBar.SetValue(P.ArchivePercent);
  CWSArchiveValue.SetText(FormatPercent(P.ArchivePercent));

  ElapsedSeconds := (FAGetTickCount64 - ExtractionStartTick) div 1000;
  CWSElapsedValue.SetText(FormatDuration(ElapsedSeconds));
  CWSRemainingValue.SetText(FormatDuration(P.RemainingSeconds));

  if P.Stage = FAEXTRACT_STAGE_PREPARING then
    CWSSpeedValue.SetText('--')
  else
    CWSSpeedValue.SetText(FormatFixed2(P.CurrentSpeedBytesPerSec / 1048576.0) + ' MB/s');

  CWSFilesValue.SetText(IntToStr(P.ProcessedFiles) + ' / ' + IntToStr(P.TotalFiles));

  InfoCode := FAEXTRACT_ERR_INVALID_STATE;

  if P.ArchiveIndex > 0 then
    InfoCode := Extractor.GetArchiveInfo(P.ArchiveIndex - 1, Info);

  if InfoCode = FAEXTRACT_OK then
    CWSInstallNote.SetText('Uncompressed: ' + FormatSizeMB(Info.OriginalSize) + '    Compressed: ' + FormatSizeMB(Info.CompressedSize))
  else
    CWSInstallNote.SetText('Archive analysis is in progress...');

  UpdateExtractionButtons;
end;

procedure PauseButtonClick;
var
  State: Integer;
begin
  if (Extractor = nil) or not ExtractRunning or CancelRequested then
    Exit;

  State := Extractor.GetState;

  if State = FAEXTRACT_STATE_EXTRACTING then
    Extractor.Pause
  else if State = FAEXTRACT_STATE_PAUSED then
    Extractor.Resume;

  UpdateExtractionButtons;
end;

procedure RequestExtractionCancel;
var
  State: Integer;
  DialogResult: Integer;
  WasPaused: Boolean;
begin
  if (Extractor = nil) or not ExtractRunning or CancelRequested then
    Exit;

  State := Extractor.GetState;

  if not (State in [FAEXTRACT_STATE_PREPARING, FAEXTRACT_STATE_EXTRACTING, FAEXTRACT_STATE_PAUSED]) then
    Exit;

  WasPaused := State = FAEXTRACT_STATE_PAUSED;

  if State = FAEXTRACT_STATE_EXTRACTING then
  begin
    Extractor.Pause;
    if Extractor.GetState <> FAEXTRACT_STATE_PAUSED then Exit;
  end;

  try
    if CWSCancelDialog = nil then
      RaiseException('CWStudio cancellation dialog is not initialized.');

    DialogResult := CWSCancelDialog.ShowModal(CWSForm.Handle);

    if DialogResult = CWS_DIALOG_RESULT_PRIMARY then
    begin
      CancelRequested := True;
      Extractor.Cancel;
      CWSInstallStatusTitle.SetText('Cancelling extraction...');
      CWSInstallStatusText.SetText('Please wait while completed files are cleaned up.');
    end
    else if not WasPaused and (State = FAEXTRACT_STATE_EXTRACTING) then
      Extractor.Resume;
  except
    Log('CWStudio cancellation dialog failed: ' + GetExceptionMessage);
    if not WasPaused and (State = FAEXTRACT_STATE_EXTRACTING) then
      Extractor.Resume;
  end;

  UpdateExtractionButtons;
end;

procedure FinishSetupClick;
begin
  WizardForm.NextButton.OnClick(nil);
end;

procedure StartInstallationClick;
begin
  { TEMP DISABLED: FAExtract initialization-error validation.
  if EngineInitError <> '' then
  begin
    MsgBox(EngineInitError, mbError, MB_OK);
    Exit;
  end;
  }
  if Extractor = nil then
  begin
    MsgBox('FAExtract engine is not initialized.', mbError, MB_OK);
    Exit;
  end;
  { TEMP DISABLED: custom target-folder validation.
  if InstallTargetDir = '' then
  begin
    MsgBox('Select an installation folder first.', mbError, MB_OK);
    Exit;
  end;
  if not PathIsRooted(InstallTargetDir) then
  begin
    MsgBox('The installation path must be absolute.', mbError, MB_OK);
    Exit;
  end;
  }

  ExtractionStarted := False;
  CWSInstallStart.SetEnabled(False);
  CWSInstallBack.SetEnabled(False);
  CWSInstallStatusTitle.SetText('Preparing installation...');
  CWSInstallStatusText.SetText('Preparing the configured archive queue.');

  if CurrentWizardPageID <> wpSelectDir then
    WizardForm.NextButton.OnClick(nil);

  if CurrentWizardPageID <> wpSelectDir then
  begin
    CWSInstallStart.SetEnabled(True);
    CWSInstallBack.SetEnabled(True);
    CWSInstallStatusTitle.SetText('Unable to open the installation settings.');
    CWSInstallStatusText.SetText('Return to the content page and try again.');
    Exit;
  end;

  WizardForm.DirEdit.Text := InstallTargetDir;
  WizardForm.NextButton.OnClick(nil);

  if not ExtractionStarted then
  begin
    CWSInstallStart.SetEnabled(True);
    CWSInstallBack.SetEnabled(True);
    CWSInstallStatusTitle.SetText('Ready to install');
    CWSInstallStatusText.SetText('Check the archive files and try again.');
  end;
end;

procedure SetExtractionFinishedUI;
begin
  if CWSInstallStatusTitle = nil then Exit;

  CWSPauseButton.SetEnabled(False);
  CWSCancelButton.SetEnabled(False);
  CWSInstallBack.SetEnabled(False);

  if ExtractionSucceeded then
  begin
    CWSInstallStatusTitle.SetText('Installation complete');
    CWSInstallStatusText.SetText('The selected game content was extracted successfully.');
    CWSOverallBar.SetValue(100);
    CWSOverallValue.SetText('100%');
    CWSArchiveBar.SetValue(100);
    CWSArchiveValue.SetText('100%');
    CWSInstallNote.SetText('All selected archives were processed.');
  end
  else if ExtractionCancelled then
  begin
    CWSInstallStatusTitle.SetText('Installation cancelled');
    if CleanupSucceeded then
      CWSInstallStatusText.SetText('Completed files were removed. Other files were left untouched.')
    else
      CWSInstallStatusText.SetText('Automatic cleanup failed. Check the installation folder.');
    CWSInstallNote.SetText('The installation was cancelled by the user.');
  end
  else
  begin
    CWSInstallStatusTitle.SetText('Extraction failed');
    if CleanupSucceeded then
      CWSInstallStatusText.SetText('Completed files were removed. Other files were left untouched.')
    else
      CWSInstallStatusText.SetText('Automatic cleanup failed. Check the installation folder.');
    if ExtractionExceptionMessage <> '' then
      CWSInstallNote.SetText(ExtractionExceptionMessage)
    else if Extractor <> nil then
      CWSInstallNote.SetText(Extractor.GetErrorMessage);
  end;

  CWSInstallStart.SetText('Finish');
  CWSInstallStart.SetOnClick(CreateCallback(@FinishSetupClick));
  CWSInstallStart.SetEnabled(True);
end;

procedure CurStepChanged(CurStep: TSetupStep);
var
  UninstallResult: Integer;
begin
  if CurStep = ssInstall then
  begin
    ExtractionStarted := True;
    ExtractionResult := FAEXTRACT_RESULT_FAILED;
    ExtractionError := True;
    ExtractionCancelled := False;
    ExtractionSucceeded := False;
    CleanupSucceeded := False;
    ExtractionExceptionMessage := '';
    CancelRequested := False;
    ExtractRunning := True;
    ExtractionStartTick := FAGetTickCount64;
    UpdateExtractionButtons;
    try
      try
        ExtractionResult := Extractor.ExtractAll(ExpandConstant('{app}'), @ProgressCallback);
      except
        ExtractionExceptionMessage := GetExceptionMessage;
        ExtractionResult := FAEXTRACT_RESULT_FAILED;
      end;
    finally
      ExtractRunning := False;
      UpdateExtractionButtons;
    end;

    ExtractionSucceeded := ExtractionResult = FAEXTRACT_RESULT_SUCCESS;
    ExtractionCancelled := ExtractionResult = FAEXTRACT_RESULT_CANCELLED;
    ExtractionError := not ExtractionSucceeded;

    if not FAExtractManifestSave(Extractor, ExpandConstant('{app}')) then
    begin
      CWSInstallNote.SetText('Could not save the uninstall manifest. Cleanup may be incomplete.');
      FAExtractManifestUninstallCompleted(Extractor, ExpandConstant('{app}'));
      if ExtractionSucceeded then
      begin
        ExtractionSucceeded := False;
        ExtractionError := True;
        ExtractionExceptionMessage := 'Could not save the uninstall manifest.';
      end;
    end;

    if ExtractionSucceeded then
    begin
      CWSInstallStatusTitle.SetText('Extraction completed');
      CWSInstallStatusText.SetText('Finalizing the installation...');
      CWSInstallNote.SetText('The uninstall manifest was saved.');
    end
    else if ExtractionCancelled then
    begin
      CWSInstallStatusTitle.SetText('Extraction cancelled');
      CWSInstallStatusText.SetText('Removing files completed before cancellation...');
    end
    else
    begin
      CWSInstallStatusTitle.SetText('Extraction failed');
      if ExtractionExceptionMessage <> '' then
        CWSInstallStatusText.SetText(ExtractionExceptionMessage)
      else
        CWSInstallStatusText.SetText(Extractor.GetErrorMessage);
    end;
  end
  else if (CurStep = ssPostInstall) and ExtractionError then
  begin
    if Exec(ExpandConstant('{uninstallexe}'), '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART', '', SW_HIDE, ewWaitUntilTerminated, UninstallResult) then
      CleanupSucceeded := UninstallResult = 0
    else
      CleanupSucceeded := False;
  end
  else if (CurStep = ssPostInstall) and ExtractionSucceeded then
  begin
    if not UpdateUninstallDisplaySize then
      Log('Could not update the uninstall EstimatedSize registry value.');
  end;
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  if CurUninstallStep = usUninstall then
    FAExtractManifestUninstall(ExpandConstant('{app}'));
end;

procedure CurPageChanged(CurPageID: Integer);
begin
  CurrentWizardPageID := CurPageID;
  if CurPageID = wpFinished then
    SetExtractionFinishedUI;
end;

function InitializeSetup: Boolean;
begin
  Result := True;

  try
    ExtractTemporaryFile('LibraryHero-Light.jpg');
    ExtractTemporaryFile('LibraryHero-Dark.jpg');
  except
    { TEMP DISABLED: aborting setup when optional hero images cannot be extracted.
    MsgBox('Unable to extract hero images.', mbError, MB_OK);
    Result := False;
    }
    Log('Optional hero images could not be extracted: ' + GetExceptionMessage);
  end;
end;

function CurrentPageContent: TFmxObject;
begin
  if CWSPageColumn <> nil then
    Result := CWSPageColumn.GetHandle
  else
    Result := 0;
end;

procedure CreatePageContainer;
var
  PageHandle: TFmxObject;
begin
  PageHandle := CWSFrame.GetCurrentPageContent;

  if PageHandle = 0 then
    Exit;

  CWSPageScrollBox := InitCWSScrollBox;
  CWSPageScrollBox.CreateScrollBox(PageHandle);
  CWSPageScrollBox.SetAlign(CWS_ALIGN_CLIENT);
  CWSPageScrollBox.SetScrollDirections(CWS_SCROLL_DIRECTIONS_VERTICAL);
  CWSPageScrollBox.SetShowScrollBars(True);
  CWSPageScrollBox.SetSmoothScrolling(True);
  CWSPageScrollBox.SetContentMaxWidth(843);
  CWSPageScrollBox.SetContentAlignment(CWS_SCROLL_CONTENT_CENTER);

  CWSPageColumn := InitCWSPanel;
  CWSPageColumn.CreatePanel(CWSPageScrollBox.GetHandle);
  CWSPageColumn.SetBounds(0, 0, 843, 700);
  CWSPageColumn.SetAlign(CWS_ALIGN_TOP);
  CWSPageColumn.SetSurface(CWS_PANEL_SURFACE_NONE);
end;

procedure CreatePageText(var AText: ICWSTextBlock; AParent: TFmxObject; AX, AY, AWidth, AHeight: Integer; const AValue: String;
  AStyle, AForeground, AWrapping: Integer);
begin
  AText := InitCWSTextBlock;
  AText.CreateTextBlock(AParent);
  AText.SetBounds(AX, AY, AWidth, AHeight);
  AText.SetStyle(AStyle);
  AText.SetForeground(AForeground);
  AText.SetTextWrapping(AWrapping);
  AText.SetText(AValue);
end;

procedure CreatePageButton(var AButton: ICWSButton; AParent: TFmxObject; AX, AY, AWidth, AHeight: Integer; const ACaption: String;
  AStyle: Integer; ACallback: NativeInt);
begin
  AButton := InitCWSButton;
  AButton.CreateButton(AParent);
  AButton.SetAutoSize(False);
  AButton.SetBounds(AX, AY, AWidth, AHeight);
  AButton.SetText(ACaption);
  AButton.SetButtonStyle(AStyle);
  AButton.SetOnClick(ACallback);
end;

procedure CreatePagePanel(var APanel: ICWSPanel; AParent: TFmxObject; AX, AY, AWidth, AHeight: Integer; ASurface: Integer;
  AFillColor, ABorderColor: Cardinal; ARadius: Single);
begin
  APanel := InitCWSPanel;
  APanel.CreatePanel(AParent);
  APanel.SetBounds(AX, AY, AWidth, AHeight);
  APanel.SetSurface(ASurface);

  if AFillColor <> 0 then
    APanel.SetFillColor(AFillColor);

  APanel.SetBorderColor(ABorderColor);
  APanel.SetBorderThickness(1);
  APanel.SetCornerRadius(ARadius);
  APanel.SetShadow(CWS_PANEL_SHADOW_NONE);
end;

procedure CreatePageProgressBar(var ABar: ICWSProgressBar; AParent: TFmxObject; AX, AY, AWidth: Integer);
begin
  ABar := InitCWSProgressBar;
  ABar.CreateProgressBar(AParent);
  ABar.SetBounds(AX, AY, AWidth, 10);
  ABar.SetMinimum(0);
  ABar.SetMaximum(100);
  ABar.SetValue(0);
  ABar.SetAnimations(False);
end;

procedure CreateMetricCard(var APanel: ICWSPanel; var ATitle, AValue: ICWSTextBlock; AParent: TFmxObject; AX, AY, AWidth: Integer; const ACaption, AText: String);
begin
  CreatePagePanel(APanel, AParent, AX, AY, AWidth, 86, CWS_PANEL_SURFACE_CARD, 0, $33000000, 12);

  CreatePageText(ATitle, APanel.GetHandle, 16, 12, AWidth - 32, 22, ACaption, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(AValue, APanel.GetHandle, 16, 38, AWidth - 32, 32, AText, CWS_TEXTBLOCK_STYLE_TITLE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);

  AValue.SetFontSize(18);
end;

procedure CreateComponentCard(var APanel: ICWSPanel; var ACheckBox: ICWSCheckBox; var ADescription, ASize: ICWSTextBlock; AParent: TFmxObject; AY: Integer; const ACaption, ADetail, ASizeText: String; AChecked, ARequired: Boolean);
var
  State: Integer;
begin
  CreatePagePanel(APanel, AParent, 24, AY, 525, 70, CWS_PANEL_SURFACE_CARD, 0, $33000000, 12);

  ACheckBox := InitCWSCheckBox;
  ACheckBox.CreateCheckBox(APanel.GetHandle);
  ACheckBox.SetAutoSize(False);
  ACheckBox.SetBounds(16, 8, 390, 30);
  ACheckBox.SetText(ACaption);

  State := CWS_CHECK_STATE_UNCHECKED;

  if AChecked then
    State := CWS_CHECK_STATE_CHECKED;

  ACheckBox.SetState(State);
  ACheckBox.SetEnabled(not ARequired);

  CreatePageText(ADescription, APanel.GetHandle, 42, 38, 360, 22, ADetail, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(ASize, APanel.GetHandle, 417, 14, 92, 24, ASizeText, CWS_TEXTBLOCK_STYLE_BODY_STRONG, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);

  ASize.SetTextAlignment(CWS_TEXTBLOCK_ALIGN_TRAILING);
end;

procedure CreateOptionCheckBox(var ACheckBox: ICWSCheckBox; AParent: TFmxObject; AY: Integer; const AText: String; AChecked: Boolean);
var
  State: Integer;
begin
  ACheckBox := InitCWSCheckBox;
  ACheckBox.CreateCheckBox(AParent);
  ACheckBox.SetAutoSize(False);
  ACheckBox.SetBounds(18, AY, 264, 30);
  ACheckBox.SetText(AText);

  State := CWS_CHECK_STATE_UNCHECKED;

  if AChecked then
    State := CWS_CHECK_STATE_CHECKED;

  ACheckBox.SetState(State);
end;

procedure CreatePageHeading(const ATitle, ASubtitle: String);
begin
  CreatePageText(CWSPageTitle, CurrentPageContent, 24, 18, 843, 34, ATitle, CWS_TEXTBLOCK_STYLE_TITLE_LARGE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);

  CWSPageTitle.SetFontSize(24);

  CreatePageText(CWSPageSubtitle, CurrentPageContent, 26, 54, 843, 36, ASubtitle, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_WRAP);
end;

procedure ReleasePageControls;
begin
  CWSAppearanceAccentDescription := nil;
  CWSAppearanceAccentTitle := nil;
  CWSAppearanceBorderColorDescription := nil;
  CWSAppearanceBorderColorTitle := nil;
  CWSAppearanceBorderModeDescription := nil;
  CWSAppearanceBorderModeTitle := nil;
  CWSAppearanceCornersDescription := nil;
  CWSAppearanceCornersTitle := nil;
  CWSAppearanceBackdropDescription := nil;
  CWSAppearanceBackdropTitle := nil;
  CWSAppearanceThemeDescription := nil;
  CWSAppearanceThemeTitle := nil;
  CWSAppearanceAccentValue := nil;
  CWSAppearanceAccentPicker := nil;
  CWSAppearanceAccentPanel := nil;
  CWSAppearanceBorderColorValue := nil;
  CWSAppearanceBorderColorPicker := nil;
  CWSAppearanceBorderColorPanel := nil;
  CWSAppearanceBorderModeCombo := nil;
  CWSAppearanceBorderModePanel := nil;
  CWSAppearanceCornersCombo := nil;
  CWSAppearanceCornersPanel := nil;
  CWSAppearanceBackdropCombo := nil;
  CWSAppearanceBackdropPanel := nil;
  CWSAppearanceThemeCombo := nil;
  CWSAppearanceThemePanel := nil;

  CWSInstallStart := nil;
  CWSInstallBack := nil;
  CWSCancelButton := nil;
  CWSPauseButton := nil;
  CWSInstallNote := nil;
  CWSFilesValue := nil;
  CWSFilesLabel := nil;
  CWSFilesPanel := nil;
  CWSRemainingValue := nil;
  CWSRemainingLabel := nil;
  CWSRemainingPanel := nil;
  CWSElapsedValue := nil;
  CWSElapsedLabel := nil;
  CWSElapsedPanel := nil;
  CWSSpeedValue := nil;
  CWSSpeedLabel := nil;
  CWSSpeedPanel := nil;
  CWSCurrentFile := nil;
  CWSCurrentArchive := nil;
  CWSArchiveBar := nil;
  CWSArchiveValue := nil;
  CWSArchiveLabel := nil;
  CWSOverallBar := nil;
  CWSOverallValue := nil;
  CWSOverallLabel := nil;
  CWSProgressPanel := nil;
  CWSInstallStatusText := nil;
  CWSInstallStatusTitle := nil;
  CWSInstallStatusPanel := nil;

  CWSOptionsInstall := nil;
  CWSOptionsBack := nil;
  CWSOptionsStatus := nil;
  CWSStartMenuCheckBox := nil;
  CWSDesktopCheckBox := nil;
  CWSShortcutsHeading := nil;
  CWSSelectionFreeSpace := nil;
  CWSSelectionCount := nil;
  CWSSelectionTotal := nil;
  CWSSelectionTitle := nil;
  CWSSelectionPanel := nil;
  CWSBonusSize := nil;
  CWSBonusDescription := nil;
  CWSBonusCheckBox := nil;
  CWSBonusPanel := nil;
  CWSVoiceSize := nil;
  CWSVoiceDescription := nil;
  CWSVoiceCheckBox := nil;
  CWSVoicePanel := nil;
  CWSTexturesSize := nil;
  CWSTexturesDescription := nil;
  CWSTexturesCheckBox := nil;
  CWSTexturesPanel := nil;
  CWSCoreSize := nil;
  CWSCoreDescription := nil;
  CWSCoreCheckBox := nil;
  CWSCorePanel := nil;
  CWSComponentsHeading := nil;
  CWSBrowseButton := nil;
  CWSFolderTextBox := nil;
  CWSFolderLabel := nil;
  CWSFolderPanel := nil;

  CWSRequirementsText := nil;
  CWSRequirementsTitle := nil;
  CWSRequirementsPanel := nil;
  CWSAboutText := nil;
  CWSAboutTitle := nil;
  CWSAboutPanel := nil;
  CWSGameContentValue := nil;
  CWSGameContentTitle := nil;
  CWSGameContentPanel := nil;
  CWSGameSizeValue := nil;
  CWSGameSizeTitle := nil;
  CWSGameSizePanel := nil;
  CWSGameEditionValue := nil;
  CWSGameEditionTitle := nil;
  CWSGameEditionPanel := nil;
  CWSHeroInstall := nil;
  CWSHeroSubtitle := nil;
  CWSHeroTitle := nil;
  CWSHeroBadge := nil;
  CWSHeroPlaceholder := nil;
  CWSHeroOverlay := nil;
  CWSHeroImage := nil;
  CWSHeroHost := nil;

  CWSPageSubtitle := nil;
  CWSPageTitle := nil;

  { The page containers are released after all their child controls. }
  CWSPageColumn := nil;
  CWSPageScrollBox := nil;
end;

procedure NavigationTimerProc(hWnd: HWND; uMsg: UINT; idEvent: UINT_PTR; dwTime: DWORD);
begin
  if CWSNavigationTimer <> 0 then
  begin
    KillTimer(0, CWSNavigationTimer);
    CWSNavigationTimer := 0;
  end;

  if CWSNavigation <> nil then
    CWSNavigation.SetSelectedIndex(CWSNavigationTargetIndex);
end;

procedure QueueNavigation(AIndex: Integer);
begin
  CWSNavigationTargetIndex := AIndex;

  if CWSNavigationTimer <> 0 then
    KillTimer(0, CWSNavigationTimer);

  CWSNavigationTimer := SetTimer(0, 0, 1, CreateCallback(@NavigationTimerProc));

  if CWSNavigationTimer = 0 then
    RaiseException('Unable to schedule page navigation.');
end;

procedure ToggleThemeClick;
var
  ThemeValue: Integer;
begin
  if CWSForm.IsDarkTheme then
    ThemeValue := CWS_THEME_LIGHT
  else
    ThemeValue := CWS_THEME_DARK;

  CWSForm.SetTheme(ThemeValue);

  if CWSAppearanceThemeCombo <> nil then
    CWSAppearanceThemeCombo.SetItemIndex(ThemeValue);

  if CWSHeroOverlay <> nil then
    CWSHeroOverlay.InvalidateBackdrop;
end;

procedure AppearanceThemeChanged;
var
  ThemeValue: Integer;
begin
  if CWSAppearanceThemeCombo = nil then
    Exit;

  ThemeValue := CWSAppearanceThemeCombo.GetItemIndex;
  if (ThemeValue < CWS_THEME_SYSTEM) or (ThemeValue > CWS_THEME_DARK) then
    Exit;

  CWSForm.SetTheme(ThemeValue);

  if CWSHeroOverlay <> nil then
    CWSHeroOverlay.InvalidateBackdrop;
end;

procedure AppearanceBackdropChanged;
var
  BackdropValue: Integer;
begin
  if CWSAppearanceBackdropCombo = nil then
    Exit;

  BackdropValue := CWSAppearanceBackdropCombo.GetItemIndex;
  if (BackdropValue < CWS_BACKDROP_NONE) or (BackdropValue > CWS_BACKDROP_ACRYLIC) then
    Exit;

  CWSForm.SetBackdrop(BackdropValue);

  if CWSHeroOverlay <> nil then
    CWSHeroOverlay.InvalidateBackdrop;
end;

procedure AppearanceCornersChanged;
var
  CornersValue: Integer;
begin
  if CWSAppearanceCornersCombo = nil then
    Exit;

  CornersValue := CWSAppearanceCornersCombo.GetItemIndex;
  if (CornersValue < CWS_CORNERS_DEFAULT) or (CornersValue > CWS_CORNERS_ROUND_SMALL) then
    Exit;

  CWSForm.SetCorners(CornersValue);
end;

procedure AppearanceBorderModeChanged;
var
  BorderMode: Integer;
begin
  if CWSAppearanceBorderModeCombo = nil then
    Exit;

  BorderMode := CWSAppearanceBorderModeCombo.GetItemIndex;
  if (BorderMode < CWS_BORDER_SYSTEM) or (BorderMode > CWS_BORDER_CUSTOM) then
    Exit;

  if BorderMode = CWS_BORDER_CUSTOM then
    CWSForm.SetBorderColor(CWSAppearanceBorderColorPicker.GetColor)
  else
    CWSForm.SetBorderKind(BorderMode);
end;

procedure AppearanceBorderColorChanged;
begin
  if CWSAppearanceBorderColorPicker = nil then
    Exit;

  CWSForm.SetBorderColor(CWSAppearanceBorderColorPicker.GetColor);
  CWSAppearanceBorderColorValue.SetText(CWSAppearanceBorderColorPicker.GetColorHex);

  if CWSAppearanceBorderModeCombo <> nil then
    CWSAppearanceBorderModeCombo.SetItemIndex(CWS_BORDER_CUSTOM);
end;

procedure AppearanceAccentColorChanged;
begin
  if CWSAppearanceAccentPicker = nil then
    Exit;

  CWSForm.SetAccentColor(CWSAppearanceAccentPicker.GetColor);
  CWSAppearanceAccentValue.SetText(CWSAppearanceAccentPicker.GetColorHex);
end;

procedure UpdateFreeSpaceDisplay;
begin
  if CWSSelectionFreeSpace = nil then Exit;

  if CWSFolderTextBox <> nil then
    InstallTargetDir := Trim(CWSFolderTextBox.GetText);

  { TEMP DISABLED: GetSpaceOnDisk64 and the available-space display.
  var FreeBytes: Int64;
  var TotalBytes: Int64;
  var DriveRoot: String;
  DriveRoot := ExtractFileDrive(InstallTargetDir);

  if DriveRoot = '' then
    CWSSelectionFreeSpace.SetText('Select an installation drive')
  else if GetSpaceOnDisk64(AddBackslash(DriveRoot), FreeBytes, TotalBytes) then
    CWSSelectionFreeSpace.SetText(FormatFixed2(FreeBytes / 1073741824.0) + ' GB free on ' + DriveRoot)
  else
    CWSSelectionFreeSpace.SetText('Could not read free space on ' + DriveRoot);
  }

  CWSSelectionFreeSpace.SetText('Free-space check disabled');
end;

procedure FolderTextChanged;
begin
  if CWSFolderTextBox <> nil then
    InstallTargetDir := Trim(CWSFolderTextBox.GetText);
  UpdateFreeSpaceDisplay;
end;

procedure BrowseFolderClick;
var
  SelectedFolder: String;
begin
  if InstallTargetDir <> '' then
    SelectedFolder := ExtractFileDir(InstallTargetDir)
  else
    SelectedFolder := ExpandConstant('{autopf}');

  if BrowseForFolder('Select installation folder', SelectedFolder, True) then
  begin
    InstallTargetDir := AddBackslash(SelectedFolder) + '{#MyAppSafeName}';
    CWSFolderTextBox.SetText(InstallTargetDir);
    UpdateFreeSpaceDisplay;
  end;
end;

procedure ContinueToOptionsClick;
begin
  QueueNavigation(1);
end;

procedure OptionsBackClick;
begin
  QueueNavigation(0);
end;

procedure InstallClick;
begin
  if CWSFolderTextBox <> nil then
    InstallTargetDir := Trim(CWSFolderTextBox.GetText);

  InstallTextures := CWSTexturesCheckBox.GetState = CWS_CHECK_STATE_CHECKED;
  InstallVoice := CWSVoiceCheckBox.GetState = CWS_CHECK_STATE_CHECKED;
  InstallBonus := CWSBonusCheckBox.GetState = CWS_CHECK_STATE_CHECKED;

  OptionsCaptured := True;
  QueueNavigation(2);
end;

procedure InstallationBackClick;
begin
  QueueNavigation(1);
end;

procedure UpdateOptionsSummary;
var
  TotalSizeMB: Int64;
  ComponentCount: Integer;
begin
  TotalSizeMB := StrToInt('{#NeedSpace}');
  ComponentCount := 4;

  { TEMP DISABLED: deriving installation size/count from checkbox states.
  if (CWSTexturesCheckBox <> nil) and (CWSTexturesCheckBox.GetState = CWS_CHECK_STATE_CHECKED) then
  begin
    TotalSizeMB := TotalSizeMB + StrToInt('{#Compo1Size}');
    ComponentCount := ComponentCount + 1;
  end;

  if (CWSVoiceCheckBox <> nil) and (CWSVoiceCheckBox.GetState = CWS_CHECK_STATE_CHECKED) then
  begin
    TotalSizeMB := TotalSizeMB + StrToInt('{#Compo2Size}');
    ComponentCount := ComponentCount + 1;
  end;

  if (CWSBonusCheckBox <> nil) and (CWSBonusCheckBox.GetState = CWS_CHECK_STATE_CHECKED) then
  begin
    TotalSizeMB := TotalSizeMB + StrToInt('{#Compo3Size}');
    ComponentCount := ComponentCount + 1;
  end;
  }

  TotalSizeMB := TotalSizeMB + StrToInt('{#Compo1Size}');
  TotalSizeMB := TotalSizeMB + StrToInt('{#Compo2Size}');
  TotalSizeMB := TotalSizeMB + StrToInt('{#Compo3Size}');

  if CWSSelectionTotal <> nil then
    CWSSelectionTotal.SetText(FormatSizeGB(TotalSizeMB));

  if CWSSelectionCount <> nil then
    CWSSelectionCount.SetText(IntToStr(ComponentCount) + ' components selected');

  UpdateFreeSpaceDisplay;
end;

procedure OptionsChanged;
begin
  if CWSTexturesCheckBox <> nil then
    InstallTextures := CWSTexturesCheckBox.GetState = CWS_CHECK_STATE_CHECKED;

  if CWSVoiceCheckBox <> nil then
    InstallVoice := CWSVoiceCheckBox.GetState = CWS_CHECK_STATE_CHECKED;

  if CWSBonusCheckBox <> nil then
    InstallBonus := CWSBonusCheckBox.GetState = CWS_CHECK_STATE_CHECKED;

  if CWSDesktopCheckBox <> nil then
    InstallDesktopShortcut := CWSDesktopCheckBox.GetState = CWS_CHECK_STATE_CHECKED;

  if CWSStartMenuCheckBox <> nil then
    InstallStartMenuShortcut := CWSStartMenuCheckBox.GetState = CWS_CHECK_STATE_CHECKED;

  OptionsCaptured := True;
  UpdateOptionsSummary;
end;

procedure BuildGamePage;
var
  Parent: TFmxObject;
  HeroLoaded: Boolean;
begin
  Parent := CurrentPageContent;

  CreatePageHeading('Game overview', 'Your next adventure starts here. Review the edition and included content.');

  CreatePagePanel(CWSHeroHost, Parent, 24, 100, 843, 282, CWS_PANEL_SURFACE_NONE, $FF192B3D, $553C536B, 16);
  CWSHeroHost.SetClipChildren(True);

  CWSHeroImage := InitCWSHeroImage;
  CWSHeroImage.CreateHeroImage(CWSHeroHost.GetHandle);
  CWSHeroImage.SetBounds(0, 0, 843, 282);
  CWSHeroImage.SetFadeHeight(64);
  CWSHeroImage.SetCropAnchor(0.7);

  HeroLoaded := False;

  try
    CWSHeroImage.LoadThemeFiles(
      ExpandConstant('{tmp}\LibraryHero-Light.jpg'),
      ExpandConstant('{tmp}\LibraryHero-Dark.jpg'));
    HeroLoaded := True;
  except
    CWSHeroImage.SetVisible(False);
  end;

  if not HeroLoaded then
  begin
    CreatePageText(CWSHeroPlaceholder, CWSHeroHost.GetHandle, 24, 18, 795, 30, 'DOOM hero image could not be loaded.', CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);
  end;

  CWSHeroOverlay := InitCWSAcrylicPanel;
  CWSHeroOverlay.CreateAcrylicPanel(CWSHeroHost.GetHandle);
  CWSHeroOverlay.SetBounds(18, 170, 807, 96);
  if HeroLoaded then
    CWSHeroOverlay.SetBackdropSource(CWSHeroImage.GetHandle)
  else
    CWSHeroOverlay.SetBackdropSource(CWSHeroHost.GetHandle);
  CWSHeroOverlay.SetBlurRadius(16);
  CWSHeroOverlay.SetFillColor($66101820);
  CWSHeroOverlay.SetBorderColor($66FFFFFF);
  CWSHeroOverlay.SetBorderThickness(1);
  CWSHeroOverlay.SetCornerRadius(14);
  CWSHeroOverlay.SetShadow(CWS_PANEL_SHADOW_NONE);
  CWSHeroOverlay.SetClipChildren(True);

  CreatePageText(CWSHeroBadge, CWSHeroOverlay.GetHandle, 20, 10, 520, 20, 'PC GAME  |  SINGLE PLAYER', CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_ACCENT_PRIMARY, CWS_TEXTBLOCK_NOWRAP);
  CWSHeroBadge.SetTextColor($FFB8D9FF);

  CreatePageText(CWSHeroTitle, CWSHeroOverlay.GetHandle, 20, 30, 540, 34, '{#MyAppName}', CWS_TEXTBLOCK_STYLE_TITLE_LARGE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);
  CWSHeroTitle.SetTextColor($FFFFFFFF);
  CWSHeroTitle.SetFontSize(24);

  CreatePageText(CWSHeroSubtitle, CWSHeroOverlay.GetHandle, 22, 65, 540, 24, 'Become the Slayer in a medieval war against Hell.', CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);
  CWSHeroSubtitle.SetTextColor($FFE0E7EF);

  CreatePageButton(CWSHeroInstall, CWSHeroOverlay.GetHandle, 639, 28, 148, 42, 'Install', CWS_BUTTON_STYLE_ACCENT, CreateCallback(@ContinueToOptionsClick));

  CreateMetricCard(CWSGameEditionPanel, CWSGameEditionTitle, CWSGameEditionValue, Parent, 24, 400, 269, 'EDITION', 'Standard Edition');
  CreateMetricCard(CWSGameSizePanel, CWSGameSizeTitle, CWSGameSizeValue, Parent, 311, 400, 269, 'BASE INSTALL SIZE', FormatSizeGB(StrToInt('{#NeedSpace}')));
  CreateMetricCard(CWSGameContentPanel, CWSGameContentTitle, CWSGameContentValue, Parent, 598, 400, 269, 'AVAILABLE CONTENT', '4 components');

  CreatePagePanel(CWSAboutPanel, Parent, 24, 508, 525, 132, CWS_PANEL_SURFACE_CARD, 0, $33000000, 12);

  CreatePageText(CWSAboutTitle, CWSAboutPanel.GetHandle, 18, 14, 489, 26, 'ABOUT THIS GAME', CWS_TEXTBLOCK_STYLE_BODY_STRONG, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSAboutText, CWSAboutPanel.GetHandle, 18, 46, 489, 72, 'A prequel to DOOM (2016) and DOOM Eternal, telling the cinematic origin of the DOOM Slayer during a brutal medieval war against Hell.', CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_WRAP);

  CreatePagePanel(CWSRequirementsPanel, Parent, 567, 508, 300, 132, CWS_PANEL_SURFACE_CARD, 0, $33000000, 12);

  CreatePageText(CWSRequirementsTitle, CWSRequirementsPanel.GetHandle, 18, 14, 264, 26, 'INSTALLATION', CWS_TEXTBLOCK_STYLE_BODY_STRONG, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSRequirementsText, CWSRequirementsPanel.GetHandle, 18, 46, 264, 72, 'Windows 10 / 11 - 64-bit' + #13#10 + '16 GB RAM - NVMe SSD - 100 GB free', CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_WRAP);
end;

procedure BuildContentPage;
var
  Parent: TFmxObject;
  FolderValue: String;
  TexturesChecked: Boolean;
  VoiceChecked: Boolean;
  BonusChecked: Boolean;
  DesktopChecked: Boolean;
  StartMenuChecked: Boolean;
begin
  Parent := CurrentPageContent;
  FolderValue := InstallTargetDir;

  if FolderValue = '' then
    FolderValue := ExpandConstant('{autopf}\{#MyAppSafeName}');

  InstallTargetDir := FolderValue;
  TexturesChecked := True;
  VoiceChecked := True;
  BonusChecked := False;

  if OptionsCaptured then
  begin
    TexturesChecked := InstallTextures;
    VoiceChecked := InstallVoice;
    BonusChecked := InstallBonus;
  end;

  DesktopChecked := InstallDesktopShortcut;
  StartMenuChecked := InstallStartMenuShortcut;
  CreatePageHeading('Choose your content', 'Select the game components you want to install. Required files are included automatically.');

  CreatePagePanel(CWSFolderPanel, Parent, 24, 100, 843, 94, CWS_PANEL_SURFACE_CARD, 0, $33000000, 12);

  CreatePageText(CWSFolderLabel, CWSFolderPanel.GetHandle, 18, 10, 807, 22, 'INSTALL LOCATION', CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);

  CWSFolderTextBox := InitCWSTextBox;
  CWSFolderTextBox.CreateTextBox(CWSFolderPanel.GetHandle);
  CWSFolderTextBox.SetAutoSize(False);
  CWSFolderTextBox.SetBounds(18, 40, 630, 36);
  CWSFolderTextBox.SetText(FolderValue);
  CWSFolderTextBox.SetPlaceholderText('Choose installation folder');
  CWSFolderTextBox.SetShowClearButton(True);
  CWSFolderTextBox.SetOnChangeTracking(CreateCallback(@FolderTextChanged));

  CreatePageButton(CWSBrowseButton, CWSFolderPanel.GetHandle, 666, 40, 159, 36, 'Browse...', CWS_BUTTON_STYLE_STANDARD, CreateCallback(@BrowseFolderClick));

  CreatePageText(CWSComponentsHeading, Parent, 26, 214, 525, 26, 'GAME COMPONENTS', CWS_TEXTBLOCK_STYLE_BODY_STRONG, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);

  CreateComponentCard(CWSCorePanel, CWSCoreCheckBox, CWSCoreDescription, CWSCoreSize, Parent, 248, 'Core game files', 'Required game data and base resources.', FormatSizeGB(StrToInt('{#NeedSpace}')), True, True);
  CreateComponentCard(CWSTexturesPanel, CWSTexturesCheckBox, CWSTexturesDescription, CWSTexturesSize, Parent, 326, 'High-resolution textures', 'Additional high-resolution game resources.', FormatSizeGB(StrToInt('{#Compo1Size}')), TexturesChecked, False);
  CreateComponentCard(CWSVoicePanel, CWSVoiceCheckBox, CWSVoiceDescription, CWSVoiceSize, Parent, 404, 'English voice pack', 'English dialogue, interface and subtitle resources.', FormatSizeGB(StrToInt('{#Compo2Size}')), VoiceChecked, False);
  CreateComponentCard(CWSBonusPanel, CWSBonusCheckBox, CWSBonusDescription, CWSBonusSize, Parent, 482, 'Bonus soundtrack', 'Digital artbook, soundtrack and premium extras.', FormatSizeGB(StrToInt('{#Compo3Size}')), BonusChecked, False);

  CreatePagePanel(CWSSelectionPanel, Parent, 567, 248, 300, 304, CWS_PANEL_SURFACE_CARD, 0, $33000000, 12);

  CreatePageText(CWSSelectionTitle, CWSSelectionPanel.GetHandle, 18, 16, 264, 22, 'INSTALL SUMMARY', CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSSelectionTotal, CWSSelectionPanel.GetHandle, 18, 46, 264, 46, FormatSizeGB(StrToInt('{#NeedSpace}')), CWS_TEXTBLOCK_STYLE_TITLE_LARGE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);

  CWSSelectionTotal.SetFontSize(24);

  CreatePageText(CWSSelectionCount, CWSSelectionPanel.GetHandle, 18, 94, 264, 24, '1 component selected', CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSSelectionFreeSpace, CWSSelectionPanel.GetHandle, 18, 128, 264, 24, 'Checking available space...', CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSShortcutsHeading, CWSSelectionPanel.GetHandle, 18, 174, 264, 22, 'SHORTCUTS', CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);

  CreateOptionCheckBox(CWSDesktopCheckBox, CWSSelectionPanel.GetHandle, 204, 'Desktop shortcut', DesktopChecked);
  CreateOptionCheckBox(CWSStartMenuCheckBox, CWSSelectionPanel.GetHandle, 238, 'Start Menu shortcut', StartMenuChecked);

  CWSOptionsStatus := InitCWSTextBlock;
  CWSOptionsStatus.CreateTextBlock(Parent);
  CWSOptionsStatus.SetBounds(24, 574, 843, 24);
  CWSOptionsStatus.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSOptionsStatus.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  CWSOptionsStatus.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSOptionsStatus.SetText('Diagnostic mode: all configured components and shortcuts are included regardless of checkbox selection.');

  CreatePageButton(CWSOptionsBack, Parent, 579, 626, 128, 40, 'Back', CWS_BUTTON_STYLE_STANDARD, CreateCallback(@OptionsBackClick));
  CreatePageButton(CWSOptionsInstall, Parent, 719, 626, 148, 40, 'Continue', CWS_BUTTON_STYLE_ACCENT, CreateCallback(@InstallClick));

  CWSTexturesCheckBox.SetOnChange(CreateCallback(@OptionsChanged));
  CWSVoiceCheckBox.SetOnChange(CreateCallback(@OptionsChanged));
  CWSBonusCheckBox.SetOnChange(CreateCallback(@OptionsChanged));
  CWSDesktopCheckBox.SetOnChange(CreateCallback(@OptionsChanged));
  CWSStartMenuCheckBox.SetOnChange(CreateCallback(@OptionsChanged));
  UpdateOptionsSummary;
end;

procedure BuildInstallPage;
var
  Parent: TFmxObject;
begin
  Parent := CurrentPageContent;

  CreatePageHeading('Install your game', 'Review the extraction progress and file activity.');

  CreatePagePanel(CWSInstallStatusPanel, Parent, 24, 102, 843, 70, CWS_PANEL_SURFACE_CARD, 0, $33000000, 12);

  CreatePageText(CWSInstallStatusTitle, CWSInstallStatusPanel.GetHandle, 18, 10, 807, 26, 'Ready to install', CWS_TEXTBLOCK_STYLE_SUBTITLE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSInstallStatusText, CWSInstallStatusPanel.GetHandle, 18, 40, 807, 22, 'Destination: ' + InstallTargetDir, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);

  CreatePagePanel(CWSProgressPanel, Parent, 24, 190, 843, 218, CWS_PANEL_SURFACE_CARD, 0, $33000000, 12);

  CreatePageText(CWSOverallLabel, CWSProgressPanel.GetHandle, 20, 18, 695, 26, 'Overall progress', CWS_TEXTBLOCK_STYLE_BODY_STRONG, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSOverallValue, CWSProgressPanel.GetHandle, 739, 18, 84, 26, '0%', CWS_TEXTBLOCK_STYLE_BODY_STRONG, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);

  CWSOverallValue.SetTextAlignment(CWS_TEXTBLOCK_ALIGN_TRAILING);

  CreatePageProgressBar(CWSOverallBar, CWSProgressPanel.GetHandle, 20, 50, 803);

  CreatePageText(CWSArchiveLabel, CWSProgressPanel.GetHandle, 20, 82, 695, 26, 'Current archive', CWS_TEXTBLOCK_STYLE_BODY_STRONG, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSArchiveValue, CWSProgressPanel.GetHandle, 739, 82, 84, 26, '0%', CWS_TEXTBLOCK_STYLE_BODY_STRONG, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);

  CWSArchiveValue.SetTextAlignment(CWS_TEXTBLOCK_ALIGN_TRAILING);

  CreatePageProgressBar(CWSArchiveBar, CWSProgressPanel.GetHandle, 20, 114, 803);

  CreatePageText(CWSCurrentArchive, CWSProgressPanel.GetHandle, 20, 146, 803, 22, 'Archive: waiting for extraction to start', CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSCurrentFile, CWSProgressPanel.GetHandle, 20, 172, 803, 28, 'Current file: --', CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);

  CreateMetricCard(CWSSpeedPanel, CWSSpeedLabel, CWSSpeedValue, Parent, 24, 426, 198, 'EXTRACTION SPEED', '--');
  CreateMetricCard(CWSElapsedPanel, CWSElapsedLabel, CWSElapsedValue, Parent, 239, 426, 198, 'ELAPSED TIME', '--');
  CreateMetricCard(CWSRemainingPanel, CWSRemainingLabel, CWSRemainingValue, Parent, 454, 426, 198, 'TIME REMAINING', '--');
  CreateMetricCard(CWSFilesPanel, CWSFilesLabel, CWSFilesValue, Parent, 669, 426, 198, 'PROCESSED FILES', '0 / 128,450');

  CreatePageText(CWSInstallNote, Parent, 24, 540, 843, 42, 'Archives will be read from the Setup source folder. The selected components determine the extraction queue.', CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_WRAP);

  CreatePageButton(CWSInstallStart, Parent, 24, 626, 160, 40, 'Install', CWS_BUTTON_STYLE_ACCENT, CreateCallback(@StartInstallationClick));
  CreatePageButton(CWSInstallBack, Parent, 204, 626, 128, 40, 'Back to content', CWS_BUTTON_STYLE_STANDARD, CreateCallback(@InstallationBackClick));
  CreatePageButton(CWSPauseButton, Parent, 567, 626, 128, 40, 'Pause', CWS_BUTTON_STYLE_SUBTLE, CreateCallback(@PauseButtonClick));

  CWSPauseButton.SetEnabled(False);

  CreatePageButton(CWSCancelButton, Parent, 707, 626, 160, 40, 'Cancel installation', CWS_BUTTON_STYLE_STANDARD, CreateCallback(@RequestExtractionCancel));

  CWSCancelButton.SetEnabled(False);
end;

procedure CreateAppearanceColorPicker(var APicker: ICWSColorPicker; AParent: TFmxObject;
  AX, AY: Integer; AColor: Cardinal; ACallback: NativeInt);
begin
  APicker := InitCWSColorPicker;
  APicker.CreateColorPicker(AParent);
  APicker.SetColorChannelTextInputVisible(False);
  APicker.SetHexInputVisible(False);
  APicker.SetAlphaTextInputVisible(False);
  APicker.SetColorPreviewVisible(False);
  APicker.SetMoreButtonVisible(False);
  APicker.SetColorSliderVisible(True);
  APicker.SetAlphaEnabled(False);
  APicker.SetAlphaSliderVisible(False);
  APicker.SetColorSpectrumShape(CWS_COLOR_SPECTRUM_RING);
  APicker.SetColor(AColor);
  APicker.SetBounds(AX, AY, 256, 304);
  APicker.SetAutoSize(False);
  APicker.SetOnColorChanged(ACallback);
end;

procedure BuildAppearancePage;
var
  Parent: TFmxObject;
  BorderColor: Cardinal;
begin
  Parent := CurrentPageContent;
  CreatePageHeading('Appearance', 'Personalize the window theme, materials, corners and colors.');

  { Theme }
  CreatePagePanel(CWSAppearanceThemePanel, Parent, 24, 104, 407, 92, CWS_PANEL_SURFACE_CARD, 0, $33000000, 14);
  CreatePageText(CWSAppearanceThemeTitle, CWSAppearanceThemePanel.GetHandle, 18, 10, 371, 22,
    'App theme', CWS_TEXTBLOCK_STYLE_BODY_STRONG, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSAppearanceThemeDescription, CWSAppearanceThemePanel.GetHandle, 18, 33, 371, 20,
    'Follow Windows or choose a theme.', CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);

  CWSAppearanceThemeCombo := InitCWSComboBox;
  CWSAppearanceThemeCombo.CreateComboBox(CWSAppearanceThemePanel.GetHandle);
  CWSAppearanceThemeCombo.SetBounds(18, 59, 371, 32);
  CWSAppearanceThemeCombo.AddItem('System');
  CWSAppearanceThemeCombo.AddItem('Light');
  CWSAppearanceThemeCombo.AddItem('Dark');
  CWSAppearanceThemeCombo.SetItemIndex(CWSForm.GetTheme);
  CWSAppearanceThemeCombo.SetOnChange(CreateCallback(@AppearanceThemeChanged));

  { Window backdrop }
  CreatePagePanel(CWSAppearanceBackdropPanel, Parent, 447, 104, 420, 92, CWS_PANEL_SURFACE_CARD, 0, $33000000, 14);
  CreatePageText(CWSAppearanceBackdropTitle, CWSAppearanceBackdropPanel.GetHandle, 18, 10, 384, 22,
    'Window background', CWS_TEXTBLOCK_STYLE_BODY_STRONG, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSAppearanceBackdropDescription, CWSAppearanceBackdropPanel.GetHandle, 18, 33, 384, 20,
    'Choose the window material.', CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);

  CWSAppearanceBackdropCombo := InitCWSComboBox;
  CWSAppearanceBackdropCombo.CreateComboBox(CWSAppearanceBackdropPanel.GetHandle);
  CWSAppearanceBackdropCombo.SetBounds(18, 59, 384, 32);
  CWSAppearanceBackdropCombo.AddItem('None');
  CWSAppearanceBackdropCombo.AddItem('Mica');
  CWSAppearanceBackdropCombo.AddItem('Mica Alt');
  CWSAppearanceBackdropCombo.AddItem('Acrylic');
  CWSAppearanceBackdropCombo.SetItemIndex(CWSForm.GetBackdrop);
  CWSAppearanceBackdropCombo.SetOnChange(CreateCallback(@AppearanceBackdropChanged));

  { Window corners }
  CreatePagePanel(CWSAppearanceCornersPanel, Parent, 24, 202, 407, 92, CWS_PANEL_SURFACE_CARD, 0, $33000000, 14);
  CreatePageText(CWSAppearanceCornersTitle, CWSAppearanceCornersPanel.GetHandle, 18, 10, 371, 22,
    'Window corners', CWS_TEXTBLOCK_STYLE_BODY_STRONG, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSAppearanceCornersDescription, CWSAppearanceCornersPanel.GetHandle, 18, 33, 371, 20,
    'Select the corner style.', CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);

  CWSAppearanceCornersCombo := InitCWSComboBox;
  CWSAppearanceCornersCombo.CreateComboBox(CWSAppearanceCornersPanel.GetHandle);
  CWSAppearanceCornersCombo.SetBounds(18, 59, 371, 32);
  CWSAppearanceCornersCombo.AddItem('Default');
  CWSAppearanceCornersCombo.AddItem('Square');
  CWSAppearanceCornersCombo.AddItem('Round');
  CWSAppearanceCornersCombo.AddItem('Small round');
  CWSAppearanceCornersCombo.SetItemIndex(CWSForm.GetCorners);
  CWSAppearanceCornersCombo.SetOnChange(CreateCallback(@AppearanceCornersChanged));

  { Window border }
  CreatePagePanel(CWSAppearanceBorderModePanel, Parent, 447, 202, 420, 92, CWS_PANEL_SURFACE_CARD, 0, $33000000, 14);
  CreatePageText(CWSAppearanceBorderModeTitle, CWSAppearanceBorderModePanel.GetHandle, 18, 10, 384, 22,
    'Window border', CWS_TEXTBLOCK_STYLE_BODY_STRONG, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSAppearanceBorderModeDescription, CWSAppearanceBorderModePanel.GetHandle, 18, 33, 384, 20,
    'System, hidden or custom color.', CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);

  CWSAppearanceBorderModeCombo := InitCWSComboBox;
  CWSAppearanceBorderModeCombo.CreateComboBox(CWSAppearanceBorderModePanel.GetHandle);
  CWSAppearanceBorderModeCombo.SetBounds(18, 59, 384, 32);
  CWSAppearanceBorderModeCombo.AddItem('System');
  CWSAppearanceBorderModeCombo.AddItem('None');
  CWSAppearanceBorderModeCombo.AddItem('Custom color');
  CWSAppearanceBorderModeCombo.SetItemIndex(CWSForm.GetBorderKind);
  CWSAppearanceBorderModeCombo.SetOnChange(CreateCallback(@AppearanceBorderModeChanged));

  { Border color picker }
  CreatePagePanel(CWSAppearanceBorderColorPanel, Parent, 24, 302, 407, 394, CWS_PANEL_SURFACE_CARD, 0, $33000000, 14);
  CreatePageText(CWSAppearanceBorderColorTitle, CWSAppearanceBorderColorPanel.GetHandle, 18, 10, 371, 22,
    'Border color', CWS_TEXTBLOCK_STYLE_BODY_STRONG, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSAppearanceBorderColorDescription, CWSAppearanceBorderColorPanel.GetHandle, 18, 33, 371, 20,
    'Picking a color enables the custom border.', CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);

  BorderColor := $FF0078D4;
  if CWSForm.GetBorderKind = CWS_BORDER_CUSTOM then
    BorderColor := CWSForm.GetBorderColor;

  CreateAppearanceColorPicker(CWSAppearanceBorderColorPicker, CWSAppearanceBorderColorPanel.GetHandle,
    75, 56, BorderColor, CreateCallback(@AppearanceBorderColorChanged));

  CWSAppearanceBorderColorValue := InitCWSTextBlock;
  CWSAppearanceBorderColorValue.CreateTextBlock(CWSAppearanceBorderColorPanel.GetHandle);
  CWSAppearanceBorderColorValue.SetBounds(18, 366, 371, 18);
  CWSAppearanceBorderColorValue.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSAppearanceBorderColorValue.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  CWSAppearanceBorderColorValue.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSAppearanceBorderColorValue.SetText(CWSAppearanceBorderColorPicker.GetColorHex);

  { Accent color picker }
  CreatePagePanel(CWSAppearanceAccentPanel, Parent, 447, 302, 420, 394, CWS_PANEL_SURFACE_CARD, 0, $33000000, 14);
  CreatePageText(CWSAppearanceAccentTitle, CWSAppearanceAccentPanel.GetHandle, 18, 10, 384, 22,
    'Accent color', CWS_TEXTBLOCK_STYLE_BODY_STRONG, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSAppearanceAccentDescription, CWSAppearanceAccentPanel.GetHandle, 18, 33, 384, 20,
    'Choose a custom accent for controls.', CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_NOWRAP);

  CreateAppearanceColorPicker(CWSAppearanceAccentPicker, CWSAppearanceAccentPanel.GetHandle,
    82, 56, $FF0078D4, CreateCallback(@AppearanceAccentColorChanged));

  CWSAppearanceAccentValue := InitCWSTextBlock;
  CWSAppearanceAccentValue.CreateTextBlock(CWSAppearanceAccentPanel.GetHandle);
  CWSAppearanceAccentValue.SetBounds(18, 366, 384, 18);
  CWSAppearanceAccentValue.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSAppearanceAccentValue.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  CWSAppearanceAccentValue.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSAppearanceAccentValue.SetText(CWSAppearanceAccentPicker.GetColorHex);
end;

procedure PageNavigated;
var
  PageKey: String;
begin
  ReleasePageControls;

  if CWSFrame.GetCurrentPageContent = 0 then
    Exit;

  PageKey := CWSFrame.GetCurrentPageKey;
  CreatePageContainer;

  if PageKey = 'overview' then
    BuildGamePage
  else if PageKey = 'options' then
    BuildContentPage
  else if PageKey = 'installation' then
    BuildInstallPage
  else if PageKey = 'appearance' then
    BuildAppearancePage;
end;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
var
  DialogResult: Integer;
begin
  if ExtractRunning then
  begin
    Cancel := False;
    Confirm := False;
    RequestExtractionCancel;
    Exit;
  end;

  Cancel := True;
  Confirm := True;

  if (CWSExitDialog = nil) or (CWSForm = nil) then
    Exit;

  if CWSExitDialogActive then
  begin
    Cancel := False;
    Confirm := False;
    Exit;
  end;

  CWSExitDialogActive := True;
  try
    DialogResult := CWSExitDialog.ShowModal(CWSForm.Handle);
    Confirm := False;
    Cancel := DialogResult = CWS_DIALOG_RESULT_PRIMARY;
  except
    Log('CWStudio exit dialog failed. Using the Inno Setup confirmation.');
  finally
    CWSExitDialogActive := False;
  end;
end;

procedure InitializeWizard;
begin
  InstallDesktopShortcut := True;
  InstallStartMenuShortcut := True;
  EmptyWizardForm(996, 760);
  CurrentWizardPageID := wpWelcome;
  try
    ExtractTemporaryFile('unarc.dll');
    Extractor := InitFAExtract;
    if Extractor = nil then
      EngineInitError := 'Could not initialize FAExtract.';

    { TEMP DISABLED: checking the FAExtract failed state.
    if Extractor.GetState = FAEXTRACT_STATE_FAILED then
      EngineInitError := Extractor.GetErrorMessage;
    }
  except
    EngineInitError := GetExceptionMessage;
  end;

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_SYSTEM);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSExitDialog := InitCWSContentDialog;
  CWSExitDialog.SetTitle('Exit Setup?');
  CWSExitDialog.SetContent('Are you sure you want to close {#MyAppName} installer?');
  CWSExitDialog.SetPrimaryButtonText('Exit Setup');
  CWSExitDialog.SetCloseButtonText('Continue Setup');
  CWSExitDialog.SetDefaultButton(CWS_DIALOG_BUTTON_CLOSE);
  CWSExitDialog.SetAnimations(True);

  CWSCancelDialog := InitCWSContentDialog;
  CWSCancelDialog.SetTitle('Cancel extraction?');
  CWSCancelDialog.SetContent('The extraction will stop and completed files will be removed.');
  CWSCancelDialog.SetPrimaryButtonText('Cancel extraction');
  CWSCancelDialog.SetSecondaryButtonText('Continue extraction');
  CWSCancelDialog.SetDefaultButton(CWS_DIALOG_BUTTON_SECONDARY);
  CWSCancelDialog.SetAnimations(True);

  CWSTitleBar := InitCWSTitleBar(CWSForm.Handle);
  CWSTitleBar.SetTitle('{#MyAppName}  |  GAME INSTALLER');
  CWSTitleBar.SetShowTitle(True);
  CWSTitleBar.SetTitleAlignment(CWS_TITLEBAR_ALIGN_LEFT);
  CWSTitleBar.SetHeightMode(CWS_TITLEBAR_HEIGHT_STANDARD);
  CWSTitleBar.SetShowMinimizeButton(True);
  CWSTitleBar.SetShowMaximizeButton(False);
  CWSTitleBar.SetShowCloseButton(True);

  CWSThemeButtonIndex := CWSTitleBar.AddButton(#$E793, 'Toggle light / dark theme', 'Segoe MDL2 Assets',
    42, CWS_TITLEBAR_BUTTON_RIGHT, CreateCallback(@ToggleThemeClick));
  CWSTitleBar.SetButtonFontSize(CWSThemeButtonIndex, 16);

  CWSNavigation := InitCWSNavigationView;
  CWSNavigation.CreateNavigationView(CWSForm.Handle);
  CWSNavigation.SetBounds(16, 48, 964, 696);
  CWSNavigation.SetPaneDisplayMode(CWS_NAV_PANE_LEFT);
  CWSNavigation.SetPaneStyle(CWS_NAV_PANE_STYLE_STORE);
  CWSNavigation.SetPaneTitle('GAME LIBRARY');
  CWSNavigation.SetHeader('');
  CWSNavigation.SetSearchPlaceholder('');
  CWSNavigation.SetShowSearchBox(False);
  CWSNavigation.SetShowSettings(False);
  CWSNavigation.SetShowBackButton(False);
  CWSNavigation.SetShowPaneToggleButton(True);
  CWSNavigation.SetShowContentBackground(True);
  CWSNavigation.SetShowFooterSeparator(True);
  CWSNavigation.SetAlwaysShowHeader(False);
  CWSNavigation.SetAnimations(True);

  CWSNavigation.AddMenuItem('Game', #$E7FC, 'overview');
  CWSNavigation.AddMenuItem('Content', #$E8B7, 'options');
  CWSNavigation.AddMenuItem('Install', #$E896, 'installation');
  CWSNavigation.AddFooterItem('Settings', #$E713, 'appearance');

  CWSFrame := InitCWSFrame;
  CWSFrame.CreateFrame(CWSNavigation.GetHandle);
  CWSFrame.SetTransition(CWS_FRAME_TRANSITION_ENTRANCE);
  CWSFrame.SetAnimations(True);
  CWSFrame.SetOnNavigated(CreateCallback(@PageNavigated));

  CWSNavigation.SetSelectedIndex(0);
  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  if Extractor <> nil then
  begin
    Extractor.Shutdown;
    Extractor := nil;
  end;

  if CWSNavigationTimer <> 0 then
  begin
    KillTimer(0, CWSNavigationTimer);
    CWSNavigationTimer := 0;
  end;

  ReleasePageControls;

  if CWSFrame <> nil then
  begin
    CWSFrame.SetOnNavigated(0);
    CWSFrame.DestroyFrame;
    CWSFrame := nil;
  end;

  if CWSNavigation <> nil then
  begin
    CWSNavigation.DestroyNavigationView;
    CWSNavigation := nil;
  end;

  CWSCancelDialog := nil;
  CWSExitDialog := nil;
  CWSTitleBar := nil;
  CWSForm := nil;
  CWStudioBridgeShutDown;
end;
