
[Setup]
AppName=CWSBridge-Buttons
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
  CWSButtonStandard: ICWSButton;
  CWSButtonAccent: ICWSButton;
  CWSButtonSubtle: ICWSButton;
  CWSToggleButton: ICWSToggleButton;
  CWSRepeatButton: ICWSRepeatButton;
  RepeatCount: Integer;
  CWSHyperlinkButton: ICWSHyperlinkButton;
  CWSDropDownButton: ICWSDropDownButton;
  CWSSplitButton: ICWSSplitButton;
  CWSToggleSplitButton: ICWSToggleSplitButton;
  CWSRailHome: ICWSRailButton;
  CWSRailLibrary: ICWSRailButton;
  CWSRailSettings: ICWSRailButton;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure StandardButtonClick;
begin
  MsgBox('Standard button clicked.', mbInformation, MB_OK);
end;

procedure AccentButtonClick;
begin
  MsgBox('Accent button clicked.', mbInformation, MB_OK);
end;

procedure SubtleButtonClick;
begin
  MsgBox('Subtle button clicked.', mbInformation, MB_OK);
end;

procedure ToggleButtonClick;
begin
  if CWSToggleButton.GetChecked then
    CWSToggleButton.SetText('Toggle: ON')
  else
    CWSToggleButton.SetText('Toggle: OFF');
end;

procedure RepeatButtonClick;
begin
  RepeatCount := RepeatCount + 1;
  CWSRepeatButton.SetText('Repeats: ' + IntToStr(RepeatCount));
end;

procedure HyperlinkButtonClick;
begin
  MsgBox('Opening the CWStudioBridge repository.', mbInformation, MB_OK);
end;

procedure DropDownRefreshClick;
begin
  MsgBox('Refresh selected.', mbInformation, MB_OK);
end;

procedure DropDownOptionsClick;
begin
  MsgBox('Options selected.', mbInformation, MB_OK);
end;

procedure DropDownAboutClick;
begin
  MsgBox('CWStudioBridge button demo.', mbInformation, MB_OK);
end;

procedure SplitButtonClick;
begin
  MsgBox('Primary action executed.', mbInformation, MB_OK);
end;

procedure SplitMenuOpenClick;
begin
  MsgBox('Open selected.', mbInformation, MB_OK);
end;

procedure SplitMenuSaveClick;
begin
  MsgBox('Save selected.', mbInformation, MB_OK);
end;

procedure SplitMenuAboutClick;
begin
  MsgBox('CWStudioBridge split button demo.', mbInformation, MB_OK);
end;

procedure ToggleSplitPrimaryClick;
begin
  if CWSToggleSplitButton.GetChecked then
    CWSToggleSplitButton.SetText('Toggle split: ON')
  else
    CWSToggleSplitButton.SetText('Toggle split: OFF');
end;

procedure ToggleSplitMenuOffClick;
begin
  CWSToggleSplitButton.SetChecked(False);
  CWSToggleSplitButton.SetText('Toggle split: OFF');
end;

procedure ToggleSplitMenuAboutClick;
begin
  MsgBox('CWStudioBridge toggle split button demo.', mbInformation, MB_OK);
end;

procedure RailHomeClick;
begin
  if CWSRailHome.GetSelected then
    MsgBox('Home selected.', mbInformation, MB_OK);
end;

procedure RailLibraryClick;
begin
  if CWSRailLibrary.GetSelected then
    MsgBox('Library selected.', mbInformation, MB_OK);
end;

procedure RailSettingsClick;
begin
  if CWSRailSettings.GetSelected then
    MsgBox('Settings selected.', mbInformation, MB_OK);
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(640, 760);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  { Button styles }
  CWSButtonStandard := InitCWSButton;
  CWSButtonStandard.CreateButton(CWSForm.Handle);
  CWSButtonStandard.SetText('Standard');
  CWSButtonStandard.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSButtonStandard.SetAutoSize(False);
  CWSButtonStandard.SetBounds(45, 165, 170, 40);
  CWSButtonStandard.SetOnClick(CreateCallback(@StandardButtonClick));

  CWSButtonAccent := InitCWSButton;
  CWSButtonAccent.CreateButton(CWSForm.Handle);
  CWSButtonAccent.SetText('Accent');
  CWSButtonAccent.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSButtonAccent.SetAutoSize(False);
  CWSButtonAccent.SetBounds(235, 165, 170, 40);
  CWSButtonAccent.SetDefault(True);
  CWSButtonAccent.SetOnClick(CreateCallback(@AccentButtonClick));

  CWSButtonSubtle := InitCWSButton;
  CWSButtonSubtle.CreateButton(CWSForm.Handle);
  CWSButtonSubtle.SetText('Subtle');
  CWSButtonSubtle.SetButtonStyle(CWS_BUTTON_STYLE_SUBTLE);
  CWSButtonSubtle.SetAutoSize(False);
  CWSButtonSubtle.SetBounds(425, 165, 170, 40);
  CWSButtonSubtle.SetOnClick(CreateCallback(@SubtleButtonClick));

  { Toggle button }
  CWSToggleButton := InitCWSToggleButton;
  CWSToggleButton.CreateToggleButton(CWSForm.Handle);
  CWSToggleButton.SetText('Toggle: OFF');
  CWSToggleButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSToggleButton.SetAutoSize(False);
  CWSToggleButton.SetBounds(235, 275, 170, 40);
  CWSToggleButton.SetChecked(False);
  CWSToggleButton.SetOnClick(CreateCallback(@ToggleButtonClick));

  { Repeat button: keep the mouse button pressed to increase the counter. }
  CWSRepeatButton := InitCWSRepeatButton;
  CWSRepeatButton.CreateRepeatButton(CWSForm.Handle);
  CWSRepeatButton.SetText('Hold to repeat: 0');
  CWSRepeatButton.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSRepeatButton.SetAutoSize(False);
  CWSRepeatButton.SetBounds(235, 365, 170, 40);
  CWSRepeatButton.SetDelay(600);
  CWSRepeatButton.SetInterval(180);
  CWSRepeatButton.SetOnClick(CreateCallback(@RepeatButtonClick));

  { Hyperlink button }
  CWSHyperlinkButton := InitCWSHyperlinkButton;
  CWSHyperlinkButton.CreateHyperlinkButton(CWSForm.Handle);
  CWSHyperlinkButton.SetText('CWStudioBridge on GitHub');
  CWSHyperlinkButton.SetAutoSize(False);
  CWSHyperlinkButton.SetBounds(205, 685, 230, 36);
  CWSHyperlinkButton.SetNavigateUri('https://github.com/audiofeel/CWStudioBridge');
  CWSHyperlinkButton.SetOnClick(CreateCallback(@HyperlinkButtonClick));

  { Drop-down button }
  CWSDropDownButton := InitCWSDropDownButton;
  CWSDropDownButton.CreateDropDownButton(CWSForm.Handle);
  CWSDropDownButton.SetText('More actions');
  CWSDropDownButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSDropDownButton.SetAutoSize(False);
  CWSDropDownButton.SetBounds(235, 455, 170, 40);
  CWSDropDownButton.AddMenuItem('Refresh', CreateCallback(@DropDownRefreshClick));
  CWSDropDownButton.AddMenuItem('Options', CreateCallback(@DropDownOptionsClick));
  CWSDropDownButton.AddMenuSeparator;
  CWSDropDownButton.AddMenuItem('About', CreateCallback(@DropDownAboutClick));

  { Split button: primary action and a separate menu. }
  CWSSplitButton := InitCWSSplitButton;
  CWSSplitButton.CreateSplitButton(CWSForm.Handle);
  CWSSplitButton.SetText('Choose action');
  CWSSplitButton.SetAutoSize(False);
  CWSSplitButton.SetBounds(235, 535, 170, 40);
  CWSSplitButton.SetOnClick(CreateCallback(@SplitButtonClick));
  CWSSplitButton.AddMenuItem('Open', CreateCallback(@SplitMenuOpenClick));
  CWSSplitButton.AddMenuItem('Save', CreateCallback(@SplitMenuSaveClick));
  CWSSplitButton.AddMenuSeparator;
  CWSSplitButton.AddMenuItem('About', CreateCallback(@SplitMenuAboutClick));

  { Toggle split button: the primary part changes Checked; the menu has separate actions. }
  CWSToggleSplitButton := InitCWSToggleSplitButton;
  CWSToggleSplitButton.CreateToggleSplitButton(CWSForm.Handle);
  CWSToggleSplitButton.SetText('Toggle split: OFF');
  CWSToggleSplitButton.SetAutoSize(False);
  CWSToggleSplitButton.SetBounds(235, 615, 170, 40);
  CWSToggleSplitButton.SetChecked(False);
  CWSToggleSplitButton.SetOnClick(CreateCallback(@ToggleSplitPrimaryClick));
  CWSToggleSplitButton.AddMenuItem('Turn OFF', CreateCallback(@ToggleSplitMenuOffClick));
  CWSToggleSplitButton.AddMenuSeparator;
  CWSToggleSplitButton.AddMenuItem('About', CreateCallback(@ToggleSplitMenuAboutClick));

  { Navigation rail: the shared group behaves like a radio-button group. }
  CWSRailHome := InitCWSRailButton;
  CWSRailHome.CreateRailButton(CWSForm.Handle);
  CWSRailHome.SetBounds(45, 455, 72, 62);
  CWSRailHome.SetButtonSize(CWS_RAIL_BUTTON_SIZE_STANDARD);
  CWSRailHome.SetText('Home');
  CWSRailHome.SetIconGlyph(#$E80F);
  CWSRailHome.SetIconFontFamily('Segoe MDL2 Assets');
  CWSRailHome.SetGroupName('MainNavigation');
  CWSRailHome.SetOnClick(CreateCallback(@RailHomeClick));

  CWSRailLibrary := InitCWSRailButton;
  CWSRailLibrary.CreateRailButton(CWSForm.Handle);
  CWSRailLibrary.SetBounds(45, 517, 72, 62);
  CWSRailLibrary.SetButtonSize(CWS_RAIL_BUTTON_SIZE_STANDARD);
  CWSRailLibrary.SetText('Library');
  CWSRailLibrary.SetIconGlyph(#$E8F1);
  CWSRailLibrary.SetIconFontFamily('Segoe MDL2 Assets');
  CWSRailLibrary.SetGroupName('MainNavigation');
  CWSRailLibrary.SetShowBadge(True);
  CWSRailLibrary.SetOnClick(CreateCallback(@RailLibraryClick));

  CWSRailSettings := InitCWSRailButton;
  CWSRailSettings.CreateRailButton(CWSForm.Handle);
  CWSRailSettings.SetBounds(45, 579, 72, 62);
  CWSRailSettings.SetButtonSize(CWS_RAIL_BUTTON_SIZE_STANDARD);
  CWSRailSettings.SetText('Settings');
  CWSRailSettings.SetIconGlyph(#$E713);
  CWSRailSettings.SetIconFontFamily('Segoe MDL2 Assets');
  CWSRailSettings.SetGroupName('MainNavigation');
  CWSRailSettings.SetOnClick(CreateCallback(@RailSettingsClick));

  CWSRailHome.SetSelected(True);

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
