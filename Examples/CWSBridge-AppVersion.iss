
[Setup]
AppName=CWSBridge-AppVersion
AppVersion=1.0
CreateAppDir=no
SetupIconFile=Files\setup.ico
SetupArchitecture=x64
Compression=zip

[Files]
#if SetupSetting("SetupArchitecture") == "x64"
Source: "Modules\CWStudioBridge_x64.dll"; DestName: "CWStudioBridge.dll"; Flags: dontcopy
#else
Source: "Modules\CWStudioBridge_x86.dll"; DestName: "CWStudioBridge.dll"; Flags: dontcopy
#endif

Source: "Files\setup.ico"; Flags: dontcopy

[Code]
#include "Modules\CWStudioBridgeHandle.iss"

var
  CWSForm: ICWSForm;
  CWSVersion: ICWSAppVersion;
  CWSHeader: ICWSTextBlock;
  CWSFileLabel: ICWSTextBlock;
  CWSVersionLabel: ICWSTextBlock;
  CWSMetadata: ICWSTextBlock;
  CWSCompareLabel: ICWSTextBlock;
  CWSCompareBox: ICWSTextBox;
  CWSCompareButton: ICWSButton;
  CWSRefreshButton: ICWSButton;
  CWSCompareResult: ICWSTextBlock;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure UpdateVersionDetails;
var
  Details: String;
begin
  if not CWSVersion.IsAvailable then
  begin
    CWSVersionLabel.SetText('Version information is not available.');
    CWSMetadata.SetText('The selected file does not contain a readable version resource.');
    Exit;
  end;

  CWSVersionLabel.SetText('Version ' + CWSVersion.GetVersion + '    File: ' + CWSVersion.GetFileVersion);

  Details := 'Product name: ' + CWSVersion.GetProductName + #13#10 + 'Product version: ' + CWSVersion.GetProductVersion + #13#10 +
    'Company: ' + CWSVersion.GetCompanyName + #13#10 + 'Description: ' + CWSVersion.GetFileDescription;

  CWSMetadata.SetText(Details);
end;

procedure RefreshVersionClick;
begin
  CWSVersion.Refresh;
  UpdateVersionDetails;
  CWSCompareResult.SetText('Version information refreshed.');
end;

procedure CompareVersionClick;
var
  CompareResult: Integer;
  TargetVersion: String;
begin
  TargetVersion := Trim(CWSCompareBox.GetText);
  if TargetVersion = '' then
  begin
    CWSCompareResult.SetText('Enter a version to compare, for example 10.0.0.0.');
    Exit;
  end;

  if not CWSVersion.IsAvailable then
  begin
    CWSCompareResult.SetText('The selected file has no version information.');
    Exit;
  end;

  CompareResult := CWSVersion.CompareTo(TargetVersion);
  if CompareResult < 0 then
    CWSCompareResult.SetText(CWSVersion.GetFileVersion + ' is older than ' + TargetVersion + '.')
  else if CompareResult > 0 then
    CWSCompareResult.SetText(CWSVersion.GetFileVersion + ' is newer than ' + TargetVersion + '.')
  else
    CWSCompareResult.SetText(CWSVersion.GetFileVersion + ' is equal to ' + TargetVersion + '.');
end;

procedure InitializeWizard;
var
  FileName: String;
begin
  EmptyWizardForm(820, 650);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_SYSTEM);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSVersion := InitCWSAppVersion;
  CWSVersion.SetFileName(ExpandConstant('{sys}\kernel32.dll'));

  CWSHeader := InitCWSTextBlock;
  CWSHeader.CreateTextBlock(CWSForm.Handle);
  CWSHeader.SetBounds(36, 28, 748, 42);
  CWSHeader.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSHeader.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHeader.SetText('Application version information');

  FileName := CWSVersion.GetFileName;
  CWSFileLabel := InitCWSTextBlock;
  CWSFileLabel.CreateTextBlock(CWSForm.Handle);
  CWSFileLabel.SetBounds(38, 84, 744, 42);
  CWSFileLabel.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSFileLabel.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  CWSFileLabel.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CWSFileLabel.SetText('Reading version information from: ' + FileName);

  CWSVersionLabel := InitCWSTextBlock;
  CWSVersionLabel.CreateTextBlock(CWSForm.Handle);
  CWSVersionLabel.SetBounds(38, 138, 744, 38);
  CWSVersionLabel.SetStyle(CWS_TEXTBLOCK_STYLE_SUBTITLE);
  CWSVersionLabel.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);

  CWSMetadata := InitCWSTextBlock;
  CWSMetadata.CreateTextBlock(CWSForm.Handle);
  CWSMetadata.SetBounds(38, 190, 744, 250);
  CWSMetadata.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSMetadata.SetTextWrapping(CWS_TEXTBLOCK_WRAP);

  CWSCompareLabel := InitCWSTextBlock;
  CWSCompareLabel.CreateTextBlock(CWSForm.Handle);
  CWSCompareLabel.SetBounds(38, 462, 744, 28);
  CWSCompareLabel.SetStyle(CWS_TEXTBLOCK_STYLE_BODY_STRONG);
  CWSCompareLabel.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSCompareLabel.SetText('Compare file version');

  CWSCompareBox := InitCWSTextBox;
  CWSCompareBox.CreateTextBox(CWSForm.Handle);
  CWSCompareBox.SetAutoSize(False);
  CWSCompareBox.SetBounds(38, 496, 250, 36);
  CWSCompareBox.SetHeader('');
  CWSCompareBox.SetPlaceholderText('1.2.3.4');
  CWSCompareBox.SetText('10.0.0.0');

  CWSCompareButton := InitCWSButton;
  CWSCompareButton.CreateButton(CWSForm.Handle);
  CWSCompareButton.SetAutoSize(False);
  CWSCompareButton.SetBounds(304, 496, 132, 36);
  CWSCompareButton.SetText('Compare');
  CWSCompareButton.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSCompareButton.SetOnClick(CreateCallback(@CompareVersionClick));

  CWSCompareResult := InitCWSTextBlock;
  CWSCompareResult.CreateTextBlock(CWSForm.Handle);
  CWSCompareResult.SetBounds(38, 548, 570, 32);
  CWSCompareResult.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSCompareResult.SetTextWrapping(CWS_TEXTBLOCK_WRAP);

  CWSCompareButton.SetDefault(True);

  CWSRefreshButton := InitCWSButton;
  CWSRefreshButton.CreateButton(CWSForm.Handle);
  CWSRefreshButton.SetAutoSize(False);
  CWSRefreshButton.SetBounds(450, 496, 120, 36);
  CWSRefreshButton.SetText('Refresh');
  CWSRefreshButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSRefreshButton.SetOnClick(CreateCallback(@RefreshVersionClick));

  UpdateVersionDetails;
  CWSCompareResult.SetText('Enter a version and select Compare.');

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
