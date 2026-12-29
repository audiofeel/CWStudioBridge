
[Setup]
AppName=CWSBridge-Forms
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
  CWSTitleBar: ICWSTitleBar;
  CWSHeader: ICWSTextBlock;
  CWSStatus: ICWSTextBlock;
  CWSColorInfo: ICWSTextBlock;
  CWSInfoButtonIndex: Integer;

  CWSThemeOptions: ICWSRadioButtons;
  CWSBackdropOptions: ICWSRadioButtons;
  CWSXYFocusOptions: ICWSRadioButtons;
  CWSColorTargetOptions: ICWSRadioButtons;
  CWSBorderKindOptions: ICWSRadioButtons;
  CWSCornersOptions: ICWSRadioButtons;
  CWSTitleAlignmentOptions: ICWSRadioButtons;
  CWSTitleHeightOptions: ICWSRadioButtons;

  CWSStayOnTopSwitch: ICWSToggleSwitch;
  CWSResizableSwitch: ICWSToggleSwitch;
  CWSThemeBackgroundSwitch: ICWSToggleSwitch;
  CWSMinimizeSwitch: ICWSToggleSwitch;
  CWSMaximizeSwitch: ICWSToggleSwitch;
  CWSTitleVisibleSwitch: ICWSToggleSwitch;
  CWSIconVisibleSwitch: ICWSToggleSwitch;
  CWSCloseButtonSwitch: ICWSToggleSwitch;

  CWSColorPicker: ICWSColorPicker;
  CWSResetColorButton: ICWSButton;
  CWSAccentColor: Cardinal;
  CWSAccentDefault: Boolean;
  CWSBorderColor: Cardinal;
  CWSUpdatingColorPicker: Boolean;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

function YesNo(AValue: Boolean): String;
begin
  if AValue then
    Result := 'Yes'
  else
    Result := 'No';
end;

function ThemeName(ATheme: Integer): String;
begin
  case ATheme of
    CWS_THEME_SYSTEM: Result := 'System';
    CWS_THEME_LIGHT: Result := 'Light';
    CWS_THEME_DARK: Result := 'Dark';
  else
    Result := 'Unknown';
  end;
end;

procedure UpdateFormStatus;
begin
  CWSStatus.SetText(
    'Theme: ' + ThemeName(CWSForm.GetTheme) +
    '  |  Dark: ' + YesNo(CWSForm.IsDarkTheme) +
    '  |  Custom title bar: ' + YesNo(CWSForm.IsCustomChromeActive) +
    '  |  Backdrop active: ' + YesNo(CWSForm.IsBackdropActive));
end;

procedure FormThemeChanged;
begin
  UpdateFormStatus;
end;

procedure FormDeviceRestored;
begin
  CWSStatus.SetText('Graphics device restored.');
end;

procedure TitleBarInfoClick;
begin
  UpdateFormStatus;
end;

procedure ThemeSelectionChanged;
begin
  CWSForm.SetTheme(CWSThemeOptions.GetItemIndex);
  UpdateFormStatus;
end;

procedure BackdropSelectionChanged;
begin
  CWSForm.SetBackdrop(CWSBackdropOptions.GetItemIndex);
  UpdateFormStatus;
end;

procedure XYFocusSelectionChanged;
begin
  CWSForm.SetXYFocusKeyboardNavigation(CWSXYFocusOptions.GetItemIndex);
end;

procedure StayOnTopChanged;
begin
  CWSForm.SetStayOnTop(CWSStayOnTopSwitch.GetIsOn);
end;

procedure ResizableChanged;
begin
  CWSForm.SetResizable(CWSResizableSwitch.GetIsOn);
end;

procedure ThemeBackgroundChanged;
begin
  CWSForm.SetUseThemeBackground(CWSThemeBackgroundSwitch.GetIsOn);
  UpdateFormStatus;
end;

procedure UpdateWindowButtons;
var
  Mask: Integer;
begin
  Mask := 0;

  if CWSMinimizeSwitch.GetIsOn then
  begin
    Mask := Mask or CWS_BORDERICON_MINIMIZE;
    CWSTitleBar.SetShowMinimizeButton(True);
  end
  else
    CWSTitleBar.SetShowMinimizeButton(False);

  if CWSMaximizeSwitch.GetIsOn then
  begin
    Mask := Mask or CWS_BORDERICON_MAXIMIZE;
    CWSTitleBar.SetShowMaximizeButton(True);
  end
  else
    CWSTitleBar.SetShowMaximizeButton(False);

  CWSForm.SetBorderIcons(Mask);
end;

procedure MinimizeButtonChanged;
begin
  UpdateWindowButtons;
end;

procedure MaximizeButtonChanged;
begin
  UpdateWindowButtons;
end;

procedure TitleVisibleChanged;
begin
  CWSTitleBar.SetShowTitle(CWSTitleVisibleSwitch.GetIsOn);
end;

procedure IconVisibleChanged;
begin
  CWSTitleBar.SetShowIcon(CWSIconVisibleSwitch.GetIsOn);
end;

procedure CloseButtonChanged;
begin
  CWSTitleBar.SetShowCloseButton(CWSCloseButtonSwitch.GetIsOn);
end;

procedure BorderKindChanged;
begin
  if CWSBorderKindOptions.GetItemIndex = CWS_BORDER_CUSTOM then
    CWSForm.SetBorderColor(CWSBorderColor)
  else
    CWSForm.SetBorderKind(CWSBorderKindOptions.GetItemIndex);
end;

procedure CornersChanged;
begin
  CWSForm.SetCorners(CWSCornersOptions.GetItemIndex);
end;

procedure TitleAlignmentChanged;
begin
  CWSTitleBar.SetTitleAlignment(CWSTitleAlignmentOptions.GetItemIndex);
end;

procedure TitleHeightChanged;
begin
  case CWSTitleHeightOptions.GetItemIndex of
    CWS_TITLEBAR_HEIGHT_STANDARD:
      CWSTitleBar.SetHeightMode(CWS_TITLEBAR_HEIGHT_STANDARD);
    CWS_TITLEBAR_HEIGHT_TALL:
      CWSTitleBar.SetHeightMode(CWS_TITLEBAR_HEIGHT_TALL);
    CWS_TITLEBAR_HEIGHT_CUSTOM:
      begin
        CWSTitleBar.SetHeight(52);
        CWSTitleBar.SetHeightMode(CWS_TITLEBAR_HEIGHT_CUSTOM);
      end;
  end;
end;

procedure ColorTargetChanged;
begin
  CWSUpdatingColorPicker := True;
  try
    if CWSColorTargetOptions.GetItemIndex = 0 then
    begin
      CWSColorPicker.SetColor(CWSAccentColor);
      if CWSAccentDefault then
        CWSColorInfo.SetText('System accent (edit to override)')
      else
        CWSColorInfo.SetText('Accent color: ' + CWSColorPicker.GetColorHex);
      CWSResetColorButton.SetText('Reset accent');
    end
    else
    begin
      CWSColorPicker.SetColor(CWSBorderColor);
      CWSColorInfo.SetText('Window border color');
      CWSResetColorButton.SetText('Reset border');
    end;
  finally
    CWSUpdatingColorPicker := False;
  end;
end;

procedure ColorPickerChanged;
begin
  if CWSUpdatingColorPicker then
    Exit;

  if CWSColorTargetOptions.GetItemIndex = 0 then
  begin
    CWSAccentColor := CWSColorPicker.GetColor;
    CWSAccentDefault := False;
    CWSForm.SetAccentColor(CWSAccentColor);
  end
  else
  begin
    CWSBorderColor := CWSColorPicker.GetColor;
    CWSForm.SetBorderColor(CWSBorderColor);
    CWSBorderKindOptions.SetItemIndex(CWS_BORDER_CUSTOM);
  end;

  CWSColorInfo.SetText('Selected color: ' + CWSColorPicker.GetColorHex);
  UpdateFormStatus;
end;

procedure ResetColorClick;
begin
  if CWSColorTargetOptions.GetItemIndex = 0 then
  begin
    CWSForm.ResetAccentColor;
    CWSAccentColor := $FF0078D4;
    CWSAccentDefault := True;
  end
  else
  begin
    CWSForm.SetBorderKind(CWS_BORDER_SYSTEM);
    CWSBorderKindOptions.SetItemIndex(CWS_BORDER_SYSTEM);
    CWSBorderColor := $FF0078D4;
  end;

  ColorTargetChanged;
  UpdateFormStatus;
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(1040, 900);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_SYSTEM);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetAccentColor($FF0078D4);
  CWSForm.SetBorderKind(CWS_BORDER_SYSTEM);
  CWSForm.SetCorners(CWS_CORNERS_DEFAULT);
  CWSForm.SetResizable(True);
  CWSForm.SetStayOnTop(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE or CWS_BORDERICON_MAXIMIZE);
  CWSForm.SetXYFocusKeyboardNavigation(CWS_XY_FOCUS_AUTO);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSTitleBar := InitCWSTitleBar(CWSForm.Handle);
  CWSTitleBar.SetTitle('CWStudioBridge - Forms');
  CWSTitleBar.SetShowTitle(True);
  CWSTitleBar.SetShowIcon(True);
  CWSTitleBar.SetTitleAlignment(CWS_TITLEBAR_ALIGN_LEFT);
  CWSTitleBar.SetHeightMode(CWS_TITLEBAR_HEIGHT_TALL);
  CWSTitleBar.SetShowMinimizeButton(True);
  CWSTitleBar.SetShowMaximizeButton(True);
  CWSTitleBar.SetShowCloseButton(True);
  CWSInfoButtonIndex := CWSTitleBar.AddButton(#$E897, 'Show window status', '', 42, CWS_TITLEBAR_BUTTON_RIGHT, CreateCallback(@TitleBarInfoClick));
  CWSTitleBar.SetButtonFontSize(CWSInfoButtonIndex, 16);

  CWSHeader := InitCWSTextBlock;
  CWSHeader.CreateTextBlock(CWSForm.Handle);
  CWSHeader.SetPosition(36, 58);
  CWSHeader.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE_LARGE);
  CWSHeader.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHeader.SetText('Window appearance and behavior');

  CWSStatus := InitCWSTextBlock;
  CWSStatus.CreateTextBlock(CWSForm.Handle);
  CWSStatus.SetBounds(36, 110, 968, 28);
  CWSStatus.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSStatus.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);

  { Theme and window material }
  CWSThemeOptions := InitCWSRadioButtons;
  CWSThemeOptions.CreateRadioButtons(CWSForm.Handle);
  CWSThemeOptions.SetAutoSize(True);
  CWSThemeOptions.SetPosition(36, 145);
  CWSThemeOptions.SetHeader('Theme');
  CWSThemeOptions.AddItem('System');
  CWSThemeOptions.AddItem('Light');
  CWSThemeOptions.AddItem('Dark');
  CWSThemeOptions.SetMaxColumns(3);
  CWSThemeOptions.SetItemIndex(CWS_THEME_SYSTEM);

  CWSBackdropOptions := InitCWSRadioButtons;
  CWSBackdropOptions.CreateRadioButtons(CWSForm.Handle);
  CWSBackdropOptions.SetAutoSize(True);
  CWSBackdropOptions.SetPosition(36, 245);
  CWSBackdropOptions.SetHeader('Backdrop');
  CWSBackdropOptions.AddItem('None');
  CWSBackdropOptions.AddItem('Mica');
  CWSBackdropOptions.AddItem('Mica Alt');
  CWSBackdropOptions.AddItem('Acrylic');
  CWSBackdropOptions.SetMaxColumns(2);
  CWSBackdropOptions.SetItemIndex(CWS_BACKDROP_MICA);

  CWSXYFocusOptions := InitCWSRadioButtons;
  CWSXYFocusOptions.CreateRadioButtons(CWSForm.Handle);
  CWSXYFocusOptions.SetAutoSize(True);
  CWSXYFocusOptions.SetPosition(36, 365);
  CWSXYFocusOptions.SetHeader('XY focus keyboard navigation');
  CWSXYFocusOptions.AddItem('Auto');
  CWSXYFocusOptions.AddItem('Enabled');
  CWSXYFocusOptions.AddItem('Disabled');
  CWSXYFocusOptions.SetMaxColumns(3);
  CWSXYFocusOptions.SetItemIndex(CWS_XY_FOCUS_AUTO);

  { Color picker can edit either the form accent or the custom border color. }
  CWSColorTargetOptions := InitCWSRadioButtons;
  CWSColorTargetOptions.CreateRadioButtons(CWSForm.Handle);
  CWSColorTargetOptions.SetAutoSize(True);
  CWSColorTargetOptions.SetPosition(36, 465);
  CWSColorTargetOptions.SetHeader('Edit color');
  CWSColorTargetOptions.AddItem('Accent');
  CWSColorTargetOptions.AddItem('Border');
  CWSColorTargetOptions.SetMaxColumns(2);
  CWSColorTargetOptions.SetItemIndex(0);

  CWSColorPicker := InitCWSColorPicker;
  CWSColorPicker.CreateColorPicker(CWSForm.Handle);
  CWSColorPicker.SetAutoSize(False);
  CWSColorPicker.SetBounds(36, 530, 360, 340);
  CWSColorPicker.SetColorSpectrumShape(CWS_COLOR_SPECTRUM_BOX);
  CWSColorPicker.SetColorChannelTextInputVisible(False);
  CWSColorPicker.SetHexInputVisible(True);
  CWSColorPicker.SetAlphaEnabled(False);
  CWSColorPicker.SetAlphaSliderVisible(False);
  CWSColorPicker.SetAlphaTextInputVisible(False);
  CWSColorPicker.SetColorSliderVisible(True);
  CWSColorPicker.SetColorPreviewVisible(True);
  CWSColorPicker.SetMoreButtonVisible(False);
  CWSAccentColor := $FF0078D4;
  CWSBorderColor := $FF0078D4;
  CWSColorPicker.SetColor(CWSAccentColor);

  CWSColorInfo := InitCWSTextBlock;
  CWSColorInfo.CreateTextBlock(CWSForm.Handle);
  CWSColorInfo.SetBounds(410, 540, 130, 48);
  CWSColorInfo.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSColorInfo.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CWSColorInfo.SetText('Accent color');

  CWSResetColorButton := InitCWSButton;
  CWSResetColorButton.CreateButton(CWSForm.Handle);
  CWSResetColorButton.SetText('Reset accent');
  CWSResetColorButton.SetButtonStyle(CWS_BUTTON_STYLE_SUBTLE);
  CWSResetColorButton.SetAutoSize(False);
  CWSResetColorButton.SetBounds(410, 595, 130, 38);
  CWSResetColorButton.SetOnClick(CreateCallback(@ResetColorClick));

  { Window behavior and title-bar controls }
  CWSStayOnTopSwitch := InitCWSToggleSwitch;
  CWSStayOnTopSwitch.CreateToggleSwitch(CWSForm.Handle);
  CWSStayOnTopSwitch.SetAutoSize(True);
  CWSStayOnTopSwitch.SetPosition(560, 145);
  CWSStayOnTopSwitch.SetText('Stay on top');
  CWSStayOnTopSwitch.SetOnText('On');
  CWSStayOnTopSwitch.SetOffText('Off');
  CWSStayOnTopSwitch.SetIsOn(False);

  CWSResizableSwitch := InitCWSToggleSwitch;
  CWSResizableSwitch.CreateToggleSwitch(CWSForm.Handle);
  CWSResizableSwitch.SetAutoSize(True);
  CWSResizableSwitch.SetPosition(790, 145);
  CWSResizableSwitch.SetText('Resizable');
  CWSResizableSwitch.SetOnText('On');
  CWSResizableSwitch.SetOffText('Off');
  CWSResizableSwitch.SetIsOn(True);

  CWSThemeBackgroundSwitch := InitCWSToggleSwitch;
  CWSThemeBackgroundSwitch.CreateToggleSwitch(CWSForm.Handle);
  CWSThemeBackgroundSwitch.SetAutoSize(True);
  CWSThemeBackgroundSwitch.SetPosition(560, 215);
  CWSThemeBackgroundSwitch.SetText('Theme background');
  CWSThemeBackgroundSwitch.SetOnText('On');
  CWSThemeBackgroundSwitch.SetOffText('Off');
  CWSThemeBackgroundSwitch.SetIsOn(True);

  CWSMinimizeSwitch := InitCWSToggleSwitch;
  CWSMinimizeSwitch.CreateToggleSwitch(CWSForm.Handle);
  CWSMinimizeSwitch.SetAutoSize(True);
  CWSMinimizeSwitch.SetPosition(790, 215);
  CWSMinimizeSwitch.SetText('Minimize button');
  CWSMinimizeSwitch.SetOnText('On');
  CWSMinimizeSwitch.SetOffText('Off');
  CWSMinimizeSwitch.SetIsOn(True);

  CWSMaximizeSwitch := InitCWSToggleSwitch;
  CWSMaximizeSwitch.CreateToggleSwitch(CWSForm.Handle);
  CWSMaximizeSwitch.SetAutoSize(True);
  CWSMaximizeSwitch.SetPosition(560, 285);
  CWSMaximizeSwitch.SetText('Maximize button');
  CWSMaximizeSwitch.SetOnText('On');
  CWSMaximizeSwitch.SetOffText('Off');
  CWSMaximizeSwitch.SetIsOn(True);

  CWSTitleVisibleSwitch := InitCWSToggleSwitch;
  CWSTitleVisibleSwitch.CreateToggleSwitch(CWSForm.Handle);
  CWSTitleVisibleSwitch.SetAutoSize(True);
  CWSTitleVisibleSwitch.SetPosition(790, 285);
  CWSTitleVisibleSwitch.SetText('Show title');
  CWSTitleVisibleSwitch.SetOnText('On');
  CWSTitleVisibleSwitch.SetOffText('Off');
  CWSTitleVisibleSwitch.SetIsOn(True);

  CWSIconVisibleSwitch := InitCWSToggleSwitch;
  CWSIconVisibleSwitch.CreateToggleSwitch(CWSForm.Handle);
  CWSIconVisibleSwitch.SetAutoSize(True);
  CWSIconVisibleSwitch.SetPosition(560, 355);
  CWSIconVisibleSwitch.SetText('Show icon');
  CWSIconVisibleSwitch.SetOnText('On');
  CWSIconVisibleSwitch.SetOffText('Off');
  CWSIconVisibleSwitch.SetIsOn(True);

  CWSCloseButtonSwitch := InitCWSToggleSwitch;
  CWSCloseButtonSwitch.CreateToggleSwitch(CWSForm.Handle);
  CWSCloseButtonSwitch.SetAutoSize(True);
  CWSCloseButtonSwitch.SetPosition(790, 355);
  CWSCloseButtonSwitch.SetText('Close button');
  CWSCloseButtonSwitch.SetOnText('On');
  CWSCloseButtonSwitch.SetOffText('Off');
  CWSCloseButtonSwitch.SetIsOn(True);

  CWSBorderKindOptions := InitCWSRadioButtons;
  CWSBorderKindOptions.CreateRadioButtons(CWSForm.Handle);
  CWSBorderKindOptions.SetAutoSize(True);
  CWSBorderKindOptions.SetPosition(560, 440);
  CWSBorderKindOptions.SetHeader('Window border');
  CWSBorderKindOptions.AddItem('System');
  CWSBorderKindOptions.AddItem('None');
  CWSBorderKindOptions.AddItem('Custom');
  CWSBorderKindOptions.SetMaxColumns(3);
  CWSBorderKindOptions.SetItemIndex(CWS_BORDER_SYSTEM);

  CWSCornersOptions := InitCWSRadioButtons;
  CWSCornersOptions.CreateRadioButtons(CWSForm.Handle);
  CWSCornersOptions.SetAutoSize(True);
  CWSCornersOptions.SetPosition(560, 525);
  CWSCornersOptions.SetHeader('Window corners');
  CWSCornersOptions.AddItem('Default');
  CWSCornersOptions.AddItem('Square');
  CWSCornersOptions.AddItem('Round');
  CWSCornersOptions.AddItem('Round small');
  CWSCornersOptions.SetMaxColumns(2);
  CWSCornersOptions.SetItemIndex(CWS_CORNERS_DEFAULT);

  CWSTitleAlignmentOptions := InitCWSRadioButtons;
  CWSTitleAlignmentOptions.CreateRadioButtons(CWSForm.Handle);
  CWSTitleAlignmentOptions.SetAutoSize(True);
  CWSTitleAlignmentOptions.SetPosition(560, 655);
  CWSTitleAlignmentOptions.SetHeader('Title alignment');
  CWSTitleAlignmentOptions.AddItem('Left');
  CWSTitleAlignmentOptions.AddItem('Center');
  CWSTitleAlignmentOptions.SetMaxColumns(2);
  CWSTitleAlignmentOptions.SetItemIndex(CWS_TITLEBAR_ALIGN_LEFT);

  CWSTitleHeightOptions := InitCWSRadioButtons;
  CWSTitleHeightOptions.CreateRadioButtons(CWSForm.Handle);
  CWSTitleHeightOptions.SetAutoSize(True);
  CWSTitleHeightOptions.SetPosition(790, 655);
  CWSTitleHeightOptions.SetHeader('Title bar height');
  CWSTitleHeightOptions.AddItem('Standard');
  CWSTitleHeightOptions.AddItem('Tall');
  CWSTitleHeightOptions.AddItem('Custom');
  CWSTitleHeightOptions.SetMaxColumns(2);
  CWSTitleHeightOptions.SetItemIndex(CWS_TITLEBAR_HEIGHT_TALL);

  { Event handlers are attached after initial values to avoid initialization callbacks. }
  CWSThemeOptions.SetOnChange(CreateCallback(@ThemeSelectionChanged));
  CWSBackdropOptions.SetOnChange(CreateCallback(@BackdropSelectionChanged));
  CWSXYFocusOptions.SetOnChange(CreateCallback(@XYFocusSelectionChanged));
  CWSColorTargetOptions.SetOnChange(CreateCallback(@ColorTargetChanged));
  CWSColorPicker.SetOnColorChanged(CreateCallback(@ColorPickerChanged));
  CWSBorderKindOptions.SetOnChange(CreateCallback(@BorderKindChanged));
  CWSCornersOptions.SetOnChange(CreateCallback(@CornersChanged));
  CWSTitleAlignmentOptions.SetOnChange(CreateCallback(@TitleAlignmentChanged));
  CWSTitleHeightOptions.SetOnChange(CreateCallback(@TitleHeightChanged));

  CWSStayOnTopSwitch.SetOnChange(CreateCallback(@StayOnTopChanged));
  CWSResizableSwitch.SetOnChange(CreateCallback(@ResizableChanged));
  CWSThemeBackgroundSwitch.SetOnChange(CreateCallback(@ThemeBackgroundChanged));
  CWSMinimizeSwitch.SetOnChange(CreateCallback(@MinimizeButtonChanged));
  CWSMaximizeSwitch.SetOnChange(CreateCallback(@MaximizeButtonChanged));
  CWSTitleVisibleSwitch.SetOnChange(CreateCallback(@TitleVisibleChanged));
  CWSIconVisibleSwitch.SetOnChange(CreateCallback(@IconVisibleChanged));
  CWSCloseButtonSwitch.SetOnChange(CreateCallback(@CloseButtonChanged));

  CWSForm.SetOnThemeChanged(CreateCallback(@FormThemeChanged));
  CWSForm.SetOnDeviceRestored(CreateCallback(@FormDeviceRestored));

  ColorTargetChanged;
  UpdateFormStatus;
  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
