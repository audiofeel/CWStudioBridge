[Setup]
AppName=CWSBridge-ColorPicker-Compare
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
  CWSLeftPanel: ICWSPanel;
  CWSRightPanel: ICWSPanel;
  CWSLeftTitle: ICWSTextBlock;
  CWSRightTitle: ICWSTextBlock;
  CWSLeftPicker: ICWSColorPicker;
  CWSRightPicker: ICWSColorPicker;
  CWSLeftValue: ICWSTextBlock;
  CWSRightValue: ICWSTextBlock;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure LeftColorChanged;
begin
  CWSLeftValue.SetText('Selected color: ' + CWSLeftPicker.GetColorHex);
end;

procedure RightColorChanged;
begin
  CWSRightValue.SetText('Selected color: ' + CWSRightPicker.GetColorHex);
end;

procedure CreateCompareSide(var APanel: ICWSPanel; var ATitle: ICWSTextBlock;
  var APicker: ICWSColorPicker; var AValue: ICWSTextBlock; AParent: TFmxObject;
  AX: Integer; const ACaption: String; AColor: Cardinal; ACallback: NativeInt);
begin
  APanel := InitCWSPanel;
  APanel.CreatePanel(AParent);
  APanel.SetBounds(AX, 110, 407, 394);
  APanel.SetSurface(CWS_PANEL_SURFACE_CARD);
  APanel.SetBorderColor($33000000);
  APanel.SetBorderThickness(1);
  APanel.SetCornerRadius(14);
  APanel.SetShadow(CWS_PANEL_SHADOW_NONE);
  APanel.SetClipChildren(True);

  ATitle := InitCWSTextBlock;
  ATitle.CreateTextBlock(APanel.GetHandle);
  ATitle.SetBounds(18, 10, 371, 22);
  ATitle.SetStyle(CWS_TEXTBLOCK_STYLE_BODY_STRONG);
  ATitle.SetForeground(CWS_TEXTBLOCK_FOREGROUND_PRIMARY);
  ATitle.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  ATitle.SetText(ACaption);

  APicker := InitCWSColorPicker;
  APicker.CreateColorPicker(APanel.GetHandle);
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
  APicker.SetBounds(75, 52, 256, 304);
  APicker.SetAutoSize(False);
  APicker.SetOnColorChanged(ACallback);

  AValue := InitCWSTextBlock;
  AValue.CreateTextBlock(APanel.GetHandle);
  AValue.SetBounds(18, 366, 371, 18);
  AValue.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  AValue.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  AValue.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  AValue.SetText('Selected color: ' + APicker.GetColorHex);
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(900, 540);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_SYSTEM);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CreateCompareSide(CWSLeftPanel, CWSLeftTitle, CWSLeftPicker, CWSLeftValue,
    CWSForm.Handle, 24, 'Left picker — $FF800100', $FF800100, CreateCallback(@LeftColorChanged));

  CreateCompareSide(CWSRightPanel, CWSRightTitle, CWSRightPicker, CWSRightValue,
    CWSForm.Handle, 447, 'Right picker — $FFD40200', $FFD40200, CreateCallback(@RightColorChanged));

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
