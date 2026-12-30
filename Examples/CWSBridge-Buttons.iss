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

  { Basic button styles }
  CWSButtonStandard: ICWSButton;
  CWSButtonAccent: ICWSButton;
  CWSButtonSubtle: ICWSButton;
  CWSButtonIcon: ICWSIcon;

  { Specialized buttons }
  CWSToggleButton: ICWSToggleButton;
  CWSRepeatButton: ICWSRepeatButton;
  CWSDropDownButton: ICWSDropDownButton;
  CWSSplitButton: ICWSSplitButton;
  CWSToggleSplitButton: ICWSToggleSplitButton;
  CWSHyperlinkButton: ICWSHyperlinkButton;

  { Navigation rail }
  CWSRailHome: ICWSRailButton;
  CWSRailLibrary: ICWSRailButton;
  CWSRailSettings: ICWSRailButton;

  RepeatCount: Integer;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

{ Basic Button }

procedure StandardButtonClick;
begin
  Log('Standard button clicked.');
end;

procedure AccentButtonClick;
begin
  Log('Accent button clicked (default action).');
end;

procedure SubtleButtonClick;
begin
  Log('Subtle button clicked.');
end;

{ ToggleButton }

procedure ToggleButtonChanged(AState: Integer);
var
  StateText: String;
begin
  case AState of
    CWS_TOGGLE_STATE_UNCHECKED:
      StateText := 'OFF';
    CWS_TOGGLE_STATE_CHECKED:
      StateText := 'ON';
    CWS_TOGGLE_STATE_GRAYED:
      StateText := 'MIXED';
  else
    StateText := 'UNKNOWN';
  end;

  CWSToggleButton.SetText('Toggle: ' + StateText);
  Log('ToggleButton state: ' + StateText);
end;

procedure ToggleButtonClick;
begin
  Log('ToggleButton clicked.');
end;

{ RepeatButton }

procedure RepeatButtonClick;
begin
  RepeatCount := RepeatCount + 1;
  CWSRepeatButton.SetText('Hold to repeat: ' + IntToStr(RepeatCount));
end;

{ DropDownButton }

procedure DropDownButtonClick;
begin
  Log('DropDownButton primary action clicked.');
end;

procedure DropDownRefreshClick;
begin
  Log('DropDown menu: Refresh');
end;

procedure DropDownPreferencesClick;
begin
  Log('DropDown menu: Preferences');
end;

procedure DropDownAboutClick;
begin
  Log('DropDown menu: About');
end;

{ SplitButton }

procedure SplitButtonClick;
begin
  Log('SplitButton primary action executed.');
end;

procedure SplitMenuOpenClick;
begin
  Log('SplitButton menu: Open');
end;

procedure SplitMenuSaveClick;
begin
  Log('SplitButton menu: Save');
end;

procedure SplitMenuExportClick;
begin
  Log('SplitButton menu: Export');
end;

{ ToggleSplitButton }

procedure ToggleSplitChanged(AChecked: Boolean);
begin
  if AChecked then
    CWSToggleSplitButton.SetText('Color mode: ON')
  else
    CWSToggleSplitButton.SetText('Color mode: OFF');

  Log('ToggleSplitButton checked: ' + IntToStr(Ord(AChecked)));
end;

procedure ToggleSplitPrimaryClick;
begin
  Log('ToggleSplitButton primary action clicked.');
end;

procedure ToggleSplitGridItemClick(AIndex: Integer);
var
  OptionText: String;
  ItemTag: NativeInt;
begin
  case AIndex of
    0: OptionText := 'Blue';
    1: OptionText := 'Violet';
    2: OptionText := 'Green';
  else
    OptionText := 'Unknown';
  end;

  ItemTag := CWSToggleSplitButton.GetGridItemTag(AIndex);

  if CWSToggleSplitButton.GetChecked then
    CWSToggleSplitButton.SetText('ON: ' + OptionText)
  else
    CWSToggleSplitButton.SetText('OFF: ' + OptionText);

  Log('ToggleSplitButton selected: ' + OptionText +
    ', tag=' + IntToStr(ItemTag));
end;

{ HyperlinkButton }

procedure HyperlinkButtonClick;
begin
  Log('Opening the CWStudioBridge repository.');
end;

{ Navigation rail }

procedure RailSelectionChanged;
begin
  if CWSRailHome.GetSelected then
    Log('Navigation selected: Home');

  if CWSRailLibrary.GetSelected then
    Log('Navigation selected: Library');

  if CWSRailSettings.GetSelected then
    Log('Navigation selected: Settings');
end;

procedure InitializeWizard;
var
  GridIndex: Integer;
begin
  { Wider layout: three rows of buttons and a navigation rail on the right. }
  EmptyWizardForm(1000, 520);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  { --------------------------------------------------------------------------
    Standard / Accent / Subtle
    -------------------------------------------------------------------------- }

  CWSButtonStandard := InitCWSButton;
  CWSButtonStandard.CreateButton(CWSForm.Handle);
  CWSButtonStandard.SetText('Standard + Icon');
  CWSButtonStandard.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSButtonStandard.SetAutoSize(False);
  CWSButtonStandard.SetBounds(35, 110, 175, 40);

  { Demonstrate custom fill, hover, pressed, border and text colors. }
  CWSButtonStandard.SetAccentColor($FF00B7C3);
  CWSButtonStandard.SetFillColor($FF24434D);
  CWSButtonStandard.SetHoverFillColor($FF2D5663);
  CWSButtonStandard.SetPressedFillColor($FF1B343D);
  CWSButtonStandard.SetBorderColor($FF477986);
  CWSButtonStandard.SetTextColor($FFFFFFFF);
  CWSButtonStandard.SetOpaqueFill(True);
  CWSButtonStandard.SetOpaqueFillColor($FF192B32);
  CWSButtonStandard.SetOnClick(CreateCallback(@StandardButtonClick));

  { The base Button icon integration uses ICWSIcon. }
  CWSButtonIcon := InitCWSIcon;
  CWSButtonIcon.SetGlyph('&#xE713;');
  CWSButtonIcon.ApplyToButton(CWSButtonStandard);

  CWSButtonStandard.SetIconSize(18);
  CWSButtonStandard.SetIconPosition(CWS_BUTTON_ICON_POSITION_LEFT);
  CWSButtonStandard.SetIconSpacing(8);

  CWSButtonAccent := InitCWSButton;
  CWSButtonAccent.CreateButton(CWSForm.Handle);
  CWSButtonAccent.SetText('Accent / Enter');
  CWSButtonAccent.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSButtonAccent.SetAutoSize(False);
  CWSButtonAccent.SetBounds(230, 110, 175, 40);
  CWSButtonAccent.SetDefault(True);
  CWSButtonAccent.SetOnClick(CreateCallback(@AccentButtonClick));

  CWSButtonSubtle := InitCWSButton;
  CWSButtonSubtle.CreateButton(CWSForm.Handle);
  CWSButtonSubtle.SetText('Subtle / Esc');
  CWSButtonSubtle.SetButtonStyle(CWS_BUTTON_STYLE_SUBTLE);
  CWSButtonSubtle.SetAutoSize(False);
  CWSButtonSubtle.SetBounds(425, 110, 175, 40);
  CWSButtonSubtle.SetCancel(True);
  CWSButtonSubtle.SetOnClick(CreateCallback(@SubtleButtonClick));

  { --------------------------------------------------------------------------
    ToggleButton: three states and separate OnChange / OnClick events.
    -------------------------------------------------------------------------- }

  CWSToggleButton := InitCWSToggleButton;
  CWSToggleButton.CreateToggleButton(CWSForm.Handle);
  CWSToggleButton.SetText('Toggle: OFF');
  CWSToggleButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSToggleButton.SetAutoSize(False);
  CWSToggleButton.SetBounds(35, 215, 230, 40);
  CWSToggleButton.SetAllowGrayed(True);
  CWSToggleButton.SetState(CWS_TOGGLE_STATE_UNCHECKED);
  CWSToggleButton.SetOnChange(CreateCallback(@ToggleButtonChanged));
  CWSToggleButton.SetOnClick(CreateCallback(@ToggleButtonClick));

  { --------------------------------------------------------------------------
    RepeatButton: hold the mouse button to repeat the action.
    -------------------------------------------------------------------------- }

  CWSRepeatButton := InitCWSRepeatButton;
  CWSRepeatButton.CreateRepeatButton(CWSForm.Handle);
  CWSRepeatButton.SetText('Hold to repeat: 0');
  CWSRepeatButton.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSRepeatButton.SetAutoSize(False);
  CWSRepeatButton.SetBounds(285, 215, 230, 40);
  CWSRepeatButton.SetDelay(550);
  CWSRepeatButton.SetInterval(140);
  CWSRepeatButton.SetOnClick(CreateCallback(@RepeatButtonClick));

  { --------------------------------------------------------------------------
    DropDownButton: a button with its own menu and menu item callbacks.
    -------------------------------------------------------------------------- }

  CWSDropDownButton := InitCWSDropDownButton;
  CWSDropDownButton.CreateDropDownButton(CWSForm.Handle);
  CWSDropDownButton.SetText('More actions');
  CWSDropDownButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSDropDownButton.SetAutoSize(False);
  CWSDropDownButton.SetBounds(535, 215, 230, 40);
  CWSDropDownButton.SetOnClick(CreateCallback(@DropDownButtonClick));
  CWSDropDownButton.AddMenuItem('Refresh', CreateCallback(@DropDownRefreshClick));
  CWSDropDownButton.AddMenuItem('Preferences', CreateCallback(@DropDownPreferencesClick));
  CWSDropDownButton.AddMenuSeparator;
  CWSDropDownButton.AddMenuItem('About', CreateCallback(@DropDownAboutClick));

  { --------------------------------------------------------------------------
    SplitButton: primary action on the left, menu on the arrow side.
    -------------------------------------------------------------------------- }

  CWSSplitButton := InitCWSSplitButton;
  CWSSplitButton.CreateSplitButton(CWSForm.Handle);
  CWSSplitButton.SetText('Run / choose action');
  CWSSplitButton.SetAutoSize(False);
  CWSSplitButton.SetBounds(35, 320, 230, 40);
  CWSSplitButton.SetOnClick(CreateCallback(@SplitButtonClick));
  CWSSplitButton.AddMenuItem('Open', CreateCallback(@SplitMenuOpenClick));
  CWSSplitButton.AddMenuItem('Save', CreateCallback(@SplitMenuSaveClick));
  CWSSplitButton.AddMenuSeparator;
  CWSSplitButton.AddMenuItem('Export', CreateCallback(@SplitMenuExportClick));

  { --------------------------------------------------------------------------
    ToggleSplitButton: Checked state + GridFlyout selection.
    Selecting a grid item also checks the button while CheckOnGridSelect=True.
    -------------------------------------------------------------------------- }

  CWSToggleSplitButton := InitCWSToggleSplitButton;
  CWSToggleSplitButton.CreateToggleSplitButton(CWSForm.Handle);
  CWSToggleSplitButton.SetText('Color mode: OFF');
  CWSToggleSplitButton.SetAutoSize(False);
  CWSToggleSplitButton.SetBounds(285, 320, 250, 40);
  CWSToggleSplitButton.SetChecked(False);
  CWSToggleSplitButton.SetCheckOnGridSelect(True);
  CWSToggleSplitButton.SetShowSelectedItem(True);
  CWSToggleSplitButton.SetGridColumns(3);
  CWSToggleSplitButton.SetGridItemSize(36);
  CWSToggleSplitButton.SetGridIconSize(18);

  GridIndex := CWSToggleSplitButton.AddGridItem('Blue');
  CWSToggleSplitButton.SetGridItemColor(GridIndex, $FF0078D4);
  CWSToggleSplitButton.SetGridItemTag(GridIndex, 101);

  GridIndex := CWSToggleSplitButton.AddGridItem('Violet');
  CWSToggleSplitButton.SetGridItemColor(GridIndex, $FF8764B8);
  CWSToggleSplitButton.SetGridItemTag(GridIndex, 102);

  GridIndex := CWSToggleSplitButton.AddGridItem('Green');
  CWSToggleSplitButton.SetGridItemColor(GridIndex, $FF107C10);
  CWSToggleSplitButton.SetGridItemTag(GridIndex, 103);

  CWSToggleSplitButton.SetOnClick(CreateCallback(@ToggleSplitPrimaryClick));
  CWSToggleSplitButton.SetOnChange(CreateCallback(@ToggleSplitChanged));
  CWSToggleSplitButton.SetOnGridItemClick(CreateCallback(@ToggleSplitGridItemClick));

  { --------------------------------------------------------------------------
    HyperlinkButton: follows a URI instead of behaving as a normal button.
    -------------------------------------------------------------------------- }

  CWSHyperlinkButton := InitCWSHyperlinkButton;
  CWSHyperlinkButton.CreateHyperlinkButton(CWSForm.Handle);
  CWSHyperlinkButton.SetText('CWStudioBridge on GitHub');
  CWSHyperlinkButton.SetAutoSize(False);
  CWSHyperlinkButton.SetBounds(535, 320, 230, 40);
  CWSHyperlinkButton.SetNavigateUri('https://github.com/audiofeel/CWStudioBridge');
  CWSHyperlinkButton.SetOnClick(CreateCallback(@HyperlinkButtonClick));

  { --------------------------------------------------------------------------
    Navigation rail: exclusive selection, icons, badge and selection events.
    -------------------------------------------------------------------------- }

  CWSRailHome := InitCWSRailButton;
  CWSRailHome.CreateRailButton(CWSForm.Handle);
  CWSRailHome.SetBounds(845, 125, 100, 62);
  CWSRailHome.SetButtonSize(CWS_RAIL_BUTTON_SIZE_STANDARD);
  CWSRailHome.SetPillPosition(CWS_RAIL_BUTTON_PILL_POSITION_LEFT);
  CWSRailHome.SetText('Home');
  CWSRailHome.SetIconGlyph(#$E80F);
  CWSRailHome.SetIconFontFamily('Segoe MDL2 Assets');
  CWSRailHome.SetGroupName('ButtonsDemoNavigation');
  CWSRailHome.SetOnSelectedChanged(CreateCallback(@RailSelectionChanged));

  CWSRailLibrary := InitCWSRailButton;
  CWSRailLibrary.CreateRailButton(CWSForm.Handle);
  CWSRailLibrary.SetBounds(845, 195, 100, 62);
  CWSRailLibrary.SetButtonSize(CWS_RAIL_BUTTON_SIZE_STANDARD);
  CWSRailLibrary.SetPillPosition(CWS_RAIL_BUTTON_PILL_POSITION_LEFT);
  CWSRailLibrary.SetText('Library');
  CWSRailLibrary.SetIconGlyph(#$E8F1);
  CWSRailLibrary.SetIconFontFamily('Segoe MDL2 Assets');
  CWSRailLibrary.SetGroupName('ButtonsDemoNavigation');
  CWSRailLibrary.SetShowBadge(True);
  CWSRailLibrary.SetOnSelectedChanged(CreateCallback(@RailSelectionChanged));

  CWSRailSettings := InitCWSRailButton;
  CWSRailSettings.CreateRailButton(CWSForm.Handle);
  CWSRailSettings.SetBounds(845, 265, 100, 62);
  CWSRailSettings.SetButtonSize(CWS_RAIL_BUTTON_SIZE_STANDARD);
  CWSRailSettings.SetPillPosition(CWS_RAIL_BUTTON_PILL_POSITION_LEFT);
  CWSRailSettings.SetText('Settings');
  CWSRailSettings.SetIconGlyph(#$E713);
  CWSRailSettings.SetIconFontFamily('Segoe MDL2 Assets');
  CWSRailSettings.SetGroupName('ButtonsDemoNavigation');
  CWSRailSettings.SetOnSelectedChanged(CreateCallback(@RailSelectionChanged));

  CWSRailHome.SetSelected(True);

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
