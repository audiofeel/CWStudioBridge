
[Setup]
AppName=CWSBridge-Icon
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
Source: "Files\verified-folder.svg"; Flags: dontcopy

[Code]
#include "Modules\CWStudioBridgeHandle.iss"

var
  CWSForm: ICWSForm;
  CWSHeader: ICWSTextBlock;
  CWSDescription: ICWSTextBlock;
  CWSStatus: ICWSTextBlock;
  CWSDeleteButton: ICWSButton;
  CWSDeleteCopyButton: ICWSButton;
  CWSPathButton: ICWSButton;
  CWSSvgButton: ICWSButton;
  CWSDeleteIcon: ICWSIcon;
  CWSPathIcon: ICWSIcon;
  CWSSvgIcon: ICWSIcon;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure SetStatus(const AText: String);
begin
  if CWSStatus <> nil then
    CWSStatus.SetText(AText);
end;

procedure DeleteButtonClick;
begin
  SetStatus('The Delete glyph button was clicked.');
end;

procedure PathButtonClick;
begin
  SetStatus('The vector-path button was clicked.');
end;

procedure SvgButtonClick;
begin
  SetStatus('The SVG icon button was clicked.');
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(760, 430);

  ExtractTemporaryFile('verified-folder.svg');

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_SYSTEM);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSHeader := InitCWSTextBlock;
  CWSHeader.CreateTextBlock(CWSForm.Handle);
  CWSHeader.SetBounds(34, 28, 690, 42);
  CWSHeader.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSHeader.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHeader.SetText('Vector and font icons');

  CWSDescription := InitCWSTextBlock;
  CWSDescription.CreateTextBlock(CWSForm.Handle);
  CWSDescription.SetBounds(36, 82, 688, 76);
  CWSDescription.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSDescription.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  CWSDescription.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CWSDescription.SetText('TCWSFMXIcon stores a font glyph or vector path. Configure it once and copy it to buttons. SVG import can keep monochrome and accent-colored shapes as separate layers.');

  CWSStatus := InitCWSTextBlock;
  CWSStatus.CreateTextBlock(CWSForm.Handle);
  CWSStatus.SetBounds(36, 290, 688, 48);
  CWSStatus.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSStatus.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CWSStatus.SetText('Choose a button to test its icon.');

  CWSDeleteButton := InitCWSButton;
  CWSDeleteButton.CreateButton(CWSForm.Handle);
  CWSDeleteButton.SetAutoSize(False);
  CWSDeleteButton.SetBounds(34, 190, 160, 46);
  CWSDeleteButton.SetText('Delete');
  CWSDeleteButton.SetOnClick(CreateCallback(@DeleteButtonClick));

  CWSDeleteCopyButton := InitCWSButton;
  CWSDeleteCopyButton.CreateButton(CWSForm.Handle);
  CWSDeleteCopyButton.SetAutoSize(False);
  CWSDeleteCopyButton.SetBounds(211, 190, 160, 46);
  CWSDeleteCopyButton.SetText('Delete copy');
  CWSDeleteCopyButton.SetOnClick(CreateCallback(@DeleteButtonClick));

  CWSPathButton := InitCWSButton;
  CWSPathButton.CreateButton(CWSForm.Handle);
  CWSPathButton.SetAutoSize(False);
  CWSPathButton.SetBounds(388, 190, 160, 46);
  CWSPathButton.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSPathButton.SetText('Vector path');
  CWSPathButton.SetOnClick(CreateCallback(@PathButtonClick));

  CWSSvgButton := InitCWSButton;
  CWSSvgButton.CreateButton(CWSForm.Handle);
  CWSSvgButton.SetAutoSize(False);
  CWSSvgButton.SetBounds(565, 190, 160, 46);
  CWSSvgButton.SetText('SVG import');
  CWSSvgButton.SetOnClick(CreateCallback(@SvgButtonClick));

  CWSDeleteIcon := InitCWSIcon;
  CWSDeleteIcon.SetGlyph(#$E74D);
  CWSDeleteIcon.ApplyToButton(CWSDeleteButton);
  CWSDeleteIcon.ApplyToButton(CWSDeleteCopyButton);

  CWSPathIcon := InitCWSIcon;
  if CWSPathIcon.SetPathData('M2 5 H9 L11 8 H22 V20 H2 Z', '0 0 24 24') then
  begin
    CWSPathIcon.SetAccentPathData('M13 14 L15 16 L19 12 L21 14 L15 20 L11 16 Z');
    CWSPathIcon.ApplyToButton(CWSPathButton);
  end;

  CWSSvgIcon := InitCWSIcon;
  if CWSSvgIcon.LoadFromSvgFile(ExpandConstant('{tmp}\verified-folder.svg'), True) then
    CWSSvgIcon.ApplyToButton(CWSSvgButton)
  else
    SetStatus('The SVG file could not be imported.');

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
