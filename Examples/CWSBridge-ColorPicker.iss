
[Setup]
AppName=CWSBridge-ColorPicker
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
  CWSColorPicker: ICWSColorPicker;
  CWSColorTitle: ICWSTextBlock;
  CWSColorInfo: ICWSTextBlock;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure ColorPickerChanged;
begin
  CWSColorInfo.SetText('Selected color: ' + CWSColorPicker.GetColorHex);
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(480, 530);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_ACRYLIC);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSColorTitle := InitCWSTextBlock;
  CWSColorTitle.CreateTextBlock(CWSForm.Handle);
  CWSColorTitle.SetPosition(84, 45);
  CWSColorTitle.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSColorTitle.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSColorTitle.SetText('Color picker');

  CWSColorPicker := InitCWSColorPicker;
  CWSColorPicker.CreateColorPicker(CWSForm.Handle);
  CWSColorPicker.SetColorChannelTextInputVisible(False);
  CWSColorPicker.SetHexInputVisible(True);
  CWSColorPicker.SetAlphaTextInputVisible(False);
  CWSColorPicker.SetColorPreviewVisible(True);
  CWSColorPicker.SetMoreButtonVisible(True);
  CWSColorPicker.SetColorSliderVisible(True);
  CWSColorPicker.SetAlphaEnabled(True);
  CWSColorPicker.SetAlphaSliderVisible(True);
  CWSColorPicker.SetColorSpectrumShape(CWS_COLOR_SPECTRUM_RING);
  CWSColorPicker.SetPreviousColor($FFDAA520);
  CWSColorPicker.SetColor($FF3A86C8);
  CWSColorPicker.SetBounds(84, 90, 312, 380);
  CWSColorPicker.SetAutoSize(True);
  CWSColorPicker.SetOnColorChanged(CreateCallback(@ColorPickerChanged));

  CWSColorInfo := InitCWSTextBlock;
  CWSColorInfo.CreateTextBlock(CWSForm.Handle);
  CWSColorInfo.SetPosition(84, 520);
  CWSColorInfo.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSColorInfo.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSColorInfo.SetText('Selected color: ' + CWSColorPicker.GetColorHex);

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
