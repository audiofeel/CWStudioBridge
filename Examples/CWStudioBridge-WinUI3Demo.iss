
[Setup]
AppName=CWStudioBridge Gallery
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
Source: "Files\HomeHeroLight.jpg"; Flags: dontcopy
Source: "Files\HomeHeroDark.jpg"; Flags: dontcopy

[Code]
#include "Modules\CWStudioBridgeHandle.iss"

var
  CWSForm: ICWSForm;
  CWSTitleBar: ICWSTitleBar;
  CWSNavigation: ICWSNavigationView;
  CWSFrame: ICWSFrame;
  CWSPageScrollBox: ICWSScrollBox;
  CWSPageColumn: ICWSPanel;

  CWSWindowLightButton: ICWSButton;
  CWSWindowDarkButton: ICWSButton;
  CWSWindowSystemButton: ICWSButton;
  CWSWindowMicaButton: ICWSButton;
  CWSSampleScrollBox: ICWSScrollBox;
  CWSSampleScrollContent: ICWSPanel;
  CWSSampleScrollTitle: ICWSTextBlock;
  CWSSampleScrollText: ICWSTextBlock;

  CWSPageTitle: ICWSTextBlock;
  CWSPageSubtitle: ICWSTextBlock;
  CWSPageStatus: ICWSTextBlock;

  CWSHomeHost: ICWSPanel;
  CWSHomeHero: ICWSHeroImage;
  CWSHomeAcrylic: ICWSAcrylicPanel;
  CWSHomeHeroTitle: ICWSTextBlock;
  CWSHomeHeroText: ICWSTextBlock;
  CWSHomeCard1: ICWSSettingsCard;
  CWSHomeCard2: ICWSSettingsCard;
  CWSHomeCard3: ICWSSettingsCard;

  CWSButtonStandard: ICWSButton;
  CWSButtonAccent: ICWSButton;
  CWSButtonSubtle: ICWSButton;
  CWSToggleButton: ICWSToggleButton;
  CWSDropDownButton: ICWSDropDownButton;
  CWSSplitButton: ICWSSplitButton;

  CWSTextBox: ICWSTextBox;
  CWSPasswordBox: ICWSPasswordBox;
  CWSNumberBox: ICWSNumberBox;
  CWSComboBox: ICWSComboBox;
  CWSMemo: ICWSMemo;
  CWSAutoSuggestBox: ICWSAutoSuggestBox;

  CWSCheckBox: ICWSCheckBox;
  CWSRadioButtons: ICWSRadioButtons;
  CWSToggleSwitch: ICWSToggleSwitch;
  CWSSlider: ICWSSlider;
  CWSRatingControl: ICWSRatingControl;
  CWSPersonPicture: ICWSPersonPicture;
  CWSTrendAccent: ICWSTrendLabel;
  CWSTrendSuccess: ICWSTrendLabel;
  CWSTrendWarning: ICWSTrendLabel;

  CWSTableView: ICWSTableView;
  CWSListView: ICWSListView;

  CWSProgressBar: ICWSProgressBar;
  CWSProgressRing: ICWSProgressRing;
  CWSProgressGauge: ICWSProgressGauge;
  CWSSectionProgress: ICWSSectionProgress;

  CWSSettingsExpander: ICWSSettingsExpander;
  CWSWifiRow: TFmxObject;
  CWSUpdatesRow: TFmxObject;
  CWSToggleWifi: ICWSToggleSwitch;
  CWSToggleUpdates: ICWSToggleSwitch;
  CWSSettingsButton: ICWSButton;
  CWSAccentBlueButton: ICWSButton;
  CWSAccentPurpleButton: ICWSButton;
  CWSAccentResetButton: ICWSButton;
  CWSInfoBar: ICWSInfoBar;
  CWSInfoBadge: ICWSInfoBadge;

  CWSDialogButton: ICWSButton;
  CWSPopupButton: ICWSButton;
  CWSCommandBar: ICWSCommandBar;
  CWSPopupMenu: ICWSPopupMenu;
  CWSMenuBar: ICWSMenuBar;
  CWSContentDialog: ICWSContentDialog;
  CWSContentStack: ICWSStackPanel;
  CWSContentInfo: ICWSTextBlock;
  CWSContentNameBox: ICWSTextBox;
  CWSContentPasswordBox: ICWSPasswordBox;
  CWSContentCheck: ICWSCheckBox;

  CWSSectionIndex: Integer;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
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
  CWSPageScrollBox.SetContentMaxWidth(790);
  CWSPageScrollBox.SetContentAlignment(CWS_SCROLL_CONTENT_CENTER);

  CWSPageColumn := InitCWSPanel;
  CWSPageColumn.CreatePanel(CWSPageScrollBox.GetHandle);
  CWSPageColumn.SetBounds(0, 0, 790, 700);
  CWSPageColumn.SetAlign(CWS_ALIGN_TOP);
  CWSPageColumn.SetSurface(CWS_PANEL_SURFACE_NONE);
end;

procedure CreatePageText(var AText: ICWSTextBlock; AParent: TFmxObject; AX, AY, AWidth, AHeight: Integer; const AValue: String; AStyle, AForeground, AWrapping: Integer);
begin
  AText := InitCWSTextBlock;
  AText.CreateTextBlock(AParent);
  AText.SetBounds(AX, AY, AWidth, AHeight);
  AText.SetStyle(AStyle);
  AText.SetForeground(AForeground);
  AText.SetTextWrapping(AWrapping);
  AText.SetText(AValue);
end;

procedure CreatePageHeading(const ATitle, ASubtitle: String);
begin
  CreatePageText(CWSPageTitle, CurrentPageContent, 30, 22, 730, 42, ATitle, CWS_TEXTBLOCK_STYLE_TITLE_LARGE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSPageSubtitle, CurrentPageContent, 32, 68, 730, 42, ASubtitle, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_WRAP);
end;

procedure CreatePageStatus(const AText: String);
begin
  CreatePageText(CWSPageStatus, CurrentPageContent, 32, 666, 730, 34, AText, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_WRAP);
end;

procedure SetPageStatus(const AText: String);
begin
  if CWSPageStatus <> nil then
    CWSPageStatus.SetText(AText);
end;

procedure ToggleThemeClick;
begin
  if CWSForm.IsDarkTheme then
    CWSForm.SetTheme(CWS_THEME_LIGHT)
  else
    CWSForm.SetTheme(CWS_THEME_DARK);

  if CWSHomeAcrylic <> nil then
    CWSHomeAcrylic.InvalidateBackdrop;
end;

procedure SetAccentBlueClick;
begin
  CWSForm.SetAccentColor($FF0078D4);
  SetPageStatus('Accent color: Blue.');
end;

procedure SetAccentPurpleClick;
begin
  CWSForm.SetAccentColor($FF8764B8);
  SetPageStatus('Accent color: Purple.');
end;

procedure ResetAccentClick;
begin
  CWSForm.ResetAccentColor;
  SetPageStatus('Accent color restored to the system default.');
end;

procedure SystemThemeClick;
begin
  CWSForm.SetTheme(CWS_THEME_SYSTEM);
  if CWSHomeAcrylic <> nil then
    CWSHomeAcrylic.InvalidateBackdrop;
  SetPageStatus('Theme: System.');
end;

procedure ReleasePageControls;
begin
  { Menus and dialog page controls }
  if CWSCommandBar <> nil then begin CWSCommandBar.DestroyCommandBar; CWSCommandBar := nil; end;
  if CWSMenuBar <> nil then begin CWSMenuBar.DestroyMenuBar; CWSMenuBar := nil; end;
  if CWSPopupMenu <> nil then begin CWSPopupMenu.DestroyPopupMenu; CWSPopupMenu := nil; end;
  if CWSDialogButton <> nil then begin CWSDialogButton.DestroyButton; CWSDialogButton := nil; end;
  if CWSPopupButton <> nil then begin CWSPopupButton.DestroyButton; CWSPopupButton := nil; end;

  { Settings and feedback }
  if CWSInfoBadge <> nil then begin CWSInfoBadge.DestroyInfoBadge; CWSInfoBadge := nil; end;
  if CWSInfoBar <> nil then begin CWSInfoBar.DestroyInfoBar; CWSInfoBar := nil; end;
  if CWSSettingsButton <> nil then begin CWSSettingsButton.DestroyButton; CWSSettingsButton := nil; end;
  if CWSAccentResetButton <> nil then begin CWSAccentResetButton.DestroyButton; CWSAccentResetButton := nil; end;
  if CWSAccentPurpleButton <> nil then begin CWSAccentPurpleButton.DestroyButton; CWSAccentPurpleButton := nil; end;
  if CWSAccentBlueButton <> nil then begin CWSAccentBlueButton.DestroyButton; CWSAccentBlueButton := nil; end;
  if CWSToggleUpdates <> nil then begin CWSToggleUpdates.DestroyToggleSwitch; CWSToggleUpdates := nil; end;
  if CWSToggleWifi <> nil then begin CWSToggleWifi.DestroyToggleSwitch; CWSToggleWifi := nil; end;
  if CWSSettingsExpander <> nil then begin CWSSettingsExpander.DestroySettingsExpander; CWSSettingsExpander := nil; end;

  { Progress }
  if CWSSectionProgress <> nil then begin CWSSectionProgress.DestroySectionProgress; CWSSectionProgress := nil; end;
  if CWSProgressGauge <> nil then begin CWSProgressGauge.DestroyProgressGauge; CWSProgressGauge := nil; end;
  if CWSProgressRing <> nil then begin CWSProgressRing.DestroyProgressRing; CWSProgressRing := nil; end;
  if CWSProgressBar <> nil then begin CWSProgressBar.DestroyProgressBar; CWSProgressBar := nil; end;

  { Collections }
  if CWSListView <> nil then begin CWSListView.DestroyListView; CWSListView := nil; end;
  if CWSTableView <> nil then begin CWSTableView.DestroyTableView; CWSTableView := nil; end;

  { Controls }
  if CWSTrendWarning <> nil then begin CWSTrendWarning.DestroyTrendLabel; CWSTrendWarning := nil; end;
  if CWSTrendSuccess <> nil then begin CWSTrendSuccess.DestroyTrendLabel; CWSTrendSuccess := nil; end;
  if CWSTrendAccent <> nil then begin CWSTrendAccent.DestroyTrendLabel; CWSTrendAccent := nil; end;
  if CWSPersonPicture <> nil then begin CWSPersonPicture.DestroyPersonPicture; CWSPersonPicture := nil; end;
  if CWSRatingControl <> nil then begin CWSRatingControl.DestroyRatingControl; CWSRatingControl := nil; end;
  if CWSSlider <> nil then begin CWSSlider.DestroySlider; CWSSlider := nil; end;
  if CWSToggleSwitch <> nil then begin CWSToggleSwitch.DestroyToggleSwitch; CWSToggleSwitch := nil; end;
  if CWSRadioButtons <> nil then begin CWSRadioButtons.DestroyRadioButtons; CWSRadioButtons := nil; end;
  if CWSCheckBox <> nil then begin CWSCheckBox.DestroyCheckBox; CWSCheckBox := nil; end;

  { Input }
  if CWSAutoSuggestBox <> nil then begin CWSAutoSuggestBox.DestroyAutoSuggestBox; CWSAutoSuggestBox := nil; end;
  if CWSMemo <> nil then begin CWSMemo.DestroyMemo; CWSMemo := nil; end;
  if CWSComboBox <> nil then begin CWSComboBox.DestroyComboBox; CWSComboBox := nil; end;
  if CWSNumberBox <> nil then begin CWSNumberBox.DestroyNumberBox; CWSNumberBox := nil; end;
  if CWSPasswordBox <> nil then begin CWSPasswordBox.DestroyPasswordBox; CWSPasswordBox := nil; end;
  if CWSTextBox <> nil then begin CWSTextBox.DestroyTextBox; CWSTextBox := nil; end;

  { Buttons }
  if CWSSplitButton <> nil then begin CWSSplitButton.DestroySplitButton; CWSSplitButton := nil; end;
  if CWSDropDownButton <> nil then begin CWSDropDownButton.DestroyDropDownButton; CWSDropDownButton := nil; end;
  if CWSToggleButton <> nil then begin CWSToggleButton.DestroyToggleButton; CWSToggleButton := nil; end;
  if CWSButtonSubtle <> nil then begin CWSButtonSubtle.DestroyButton; CWSButtonSubtle := nil; end;
  if CWSButtonAccent <> nil then begin CWSButtonAccent.DestroyButton; CWSButtonAccent := nil; end;
  if CWSButtonStandard <> nil then begin CWSButtonStandard.DestroyButton; CWSButtonStandard := nil; end;

  { Home page }
  if CWSHomeCard3 <> nil then begin CWSHomeCard3.DestroySettingsCard; CWSHomeCard3 := nil; end;
  if CWSHomeCard2 <> nil then begin CWSHomeCard2.DestroySettingsCard; CWSHomeCard2 := nil; end;
  if CWSHomeCard1 <> nil then begin CWSHomeCard1.DestroySettingsCard; CWSHomeCard1 := nil; end;
  if CWSHomeHeroText <> nil then begin CWSHomeHeroText.DestroyTextBlock; CWSHomeHeroText := nil; end;
  if CWSHomeHeroTitle <> nil then begin CWSHomeHeroTitle.DestroyTextBlock; CWSHomeHeroTitle := nil; end;
  if CWSHomeAcrylic <> nil then begin CWSHomeAcrylic.DestroyAcrylicPanel; CWSHomeAcrylic := nil; end;
  if CWSHomeHero <> nil then begin CWSHomeHero.DestroyHeroImage; CWSHomeHero := nil; end;
  if CWSHomeHost <> nil then begin CWSHomeHost.DestroyPanel; CWSHomeHost := nil; end;

  { Window & title bar }
  if CWSWindowMicaButton <> nil then begin CWSWindowMicaButton.DestroyButton; CWSWindowMicaButton := nil; end;
  if CWSWindowSystemButton <> nil then begin CWSWindowSystemButton.DestroyButton; CWSWindowSystemButton := nil; end;
  if CWSWindowDarkButton <> nil then begin CWSWindowDarkButton.DestroyButton; CWSWindowDarkButton := nil; end;
  if CWSWindowLightButton <> nil then begin CWSWindowLightButton.DestroyButton; CWSWindowLightButton := nil; end;

  { ScrollBox }
  if CWSSampleScrollText <> nil then begin CWSSampleScrollText.DestroyTextBlock; CWSSampleScrollText := nil; end;
  if CWSSampleScrollTitle <> nil then begin CWSSampleScrollTitle.DestroyTextBlock; CWSSampleScrollTitle := nil; end;
  if CWSSampleScrollContent <> nil then begin CWSSampleScrollContent.DestroyPanel; CWSSampleScrollContent := nil; end;
  if CWSSampleScrollBox <> nil then begin CWSSampleScrollBox.DestroyScrollBox; CWSSampleScrollBox := nil; end;

  if CWSPageStatus <> nil then begin CWSPageStatus.DestroyTextBlock; CWSPageStatus := nil; end;
  if CWSPageSubtitle <> nil then begin CWSPageSubtitle.DestroyTextBlock; CWSPageSubtitle := nil; end;
  if CWSPageTitle <> nil then begin CWSPageTitle.DestroyTextBlock; CWSPageTitle := nil; end;

  if CWSPageColumn <> nil then begin CWSPageColumn.DestroyPanel; CWSPageColumn := nil; end;
  if CWSPageScrollBox <> nil then begin CWSPageScrollBox.DestroyScrollBox; CWSPageScrollBox := nil; end;
end;

procedure BuildHomePage;
var
  Parent: TFmxObject;
begin
  Parent := CurrentPageContent;
  CreatePageHeading('CWStudio FMX Gallery', 'A WinUI-style component gallery built with FireMonkey controls hosted by Inno Setup through CWStudioBridge.');

  CWSHomeHost := InitCWSPanel;
  CWSHomeHost.CreatePanel(Parent);
  CWSHomeHost.SetBounds(30, 128, 730, 270);
  CWSHomeHost.SetSurface(CWS_PANEL_SURFACE_NONE);
  CWSHomeHost.SetFillColor($FF263B51);
  CWSHomeHost.SetBorderColor($66526B83);
  CWSHomeHost.SetCornerRadius(14);
  CWSHomeHost.SetClipChildren(True);

  CWSHomeHero := InitCWSHeroImage;
  CWSHomeHero.CreateHeroImage(CWSHomeHost.GetHandle);
  CWSHomeHero.SetBounds(0, 0, 730, 270);
  CWSHomeHero.LoadThemeFiles(ExpandConstant('{tmp}\HomeHeroLight.jpg'), ExpandConstant('{tmp}\HomeHeroDark.jpg'));
  CWSHomeHero.SetOpacity(1.0);

  CWSHomeAcrylic := InitCWSAcrylicPanel;
  CWSHomeAcrylic.CreateAcrylicPanel(CWSHomeHost.GetHandle);
  CWSHomeAcrylic.SetBounds(24, 164, 682, 82);
  CWSHomeAcrylic.SetBackdropSource(CWSHomeHero.GetHandle);
  CWSHomeAcrylic.SetBlurRadius(24);
  CWSHomeAcrylic.SetCornerRadius(12);
  CWSHomeAcrylic.SetBorderColor($66FFFFFF);
  CWSHomeAcrylic.SetBorderThickness(1);
  CWSHomeAcrylic.SetShadow(CWS_PANEL_SHADOW_FLYOUT);
  CWSHomeAcrylic.SetClipChildren(True);

  CreatePageText(CWSHomeHeroTitle, CWSHomeAcrylic.GetHandle, 20, 12, 640, 30, 'CWStudio FMX Components', CWS_TEXTBLOCK_STYLE_TITLE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSHomeHeroText, CWSHomeAcrylic.GetHandle, 20, 46, 640, 26, 'WinUI-inspired controls for Delphi FireMonkey and Inno Setup.', CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);

  CWSHomeCard1 := InitCWSSettingsCard;
  CWSHomeCard1.CreateSettingsCard(Parent);
  CWSHomeCard1.SetBounds(30, 422, 230, 112);
  CWSHomeCard1.SetHeader('Component gallery');
  CWSHomeCard1.SetDescription('Buttons, input controls, collections and progress indicators.');
  CWSHomeCard1.SetIconGlyph(#$E71D);
  CWSHomeCard1.SetAutoSize(True);

  CWSHomeCard2 := InitCWSSettingsCard;
  CWSHomeCard2.CreateSettingsCard(Parent);
  CWSHomeCard2.SetBounds(280, 422, 230, 112);
  CWSHomeCard2.SetHeader('Navigation');
  CWSHomeCard2.SetDescription('NavigationView and Frame provide page-based navigation.');
  CWSHomeCard2.SetIconGlyph(#$E8A7);
  CWSHomeCard2.SetAutoSize(True);

  CWSHomeCard3 := InitCWSSettingsCard;
  CWSHomeCard3.CreateSettingsCard(Parent);
  CWSHomeCard3.SetBounds(530, 422, 230, 112);
  CWSHomeCard3.SetHeader('Appearance');
  CWSHomeCard3.SetDescription('Switch between light and dark themes; try the accent color examples.');
  CWSHomeCard3.SetIconGlyph(#$E790);
  CWSHomeCard3.SetAutoSize(True);

  CreatePageStatus('Uses CWStudio components by Czesław Włudarczyk. Select a section in the navigation pane to explore the controls.');
end;

procedure ButtonStandardClick;
begin
  SetPageStatus('Standard button clicked.');
end;

procedure ButtonAccentClick;
begin
  SetPageStatus('Accent button clicked.');
end;

procedure ButtonSubtleClick;
begin
  SetPageStatus('Subtle button clicked.');
end;

procedure ToggleButtonClick;
begin
  if CWSToggleButton.GetChecked then
    CWSToggleButton.SetText('Toggle button: ON')
  else
    CWSToggleButton.SetText('Toggle button: OFF');
end;

procedure DropDownRefreshClick;
begin
  SetPageStatus('Refresh command selected from the drop-down button.');
end;

procedure DropDownSettingsClick;
begin
  SetPageStatus('Settings command selected from the drop-down button.');
end;

procedure SplitButtonClick;
begin
  SetPageStatus('Split button primary action executed.');
end;

procedure SplitButtonOpenClick;
begin
  SetPageStatus('Open command selected from the split button.');
end;

procedure SplitButtonSaveClick;
begin
  SetPageStatus('Save command selected from the split button.');
end;

procedure WindowLightClick;
begin
  CWSForm.SetTheme(CWS_THEME_LIGHT);
  SetPageStatus('Theme: Light.');
end;

procedure WindowDarkClick;
begin
  CWSForm.SetTheme(CWS_THEME_DARK);
  SetPageStatus('Theme: Dark.');
end;

procedure WindowSystemClick;
begin
  CWSForm.SetTheme(CWS_THEME_SYSTEM);
  SetPageStatus('Theme: System.');
end;

procedure WindowMicaClick;
begin
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  SetPageStatus('Backdrop: Mica.');
end;

procedure BuildWindowPage;
var
  Parent: TFmxObject;
begin
  Parent := CurrentPageContent;
  CreatePageHeading('Window & title bar',
    'Window appearance, theme and backdrop.');

  CWSWindowLightButton := InitCWSButton;
  CWSWindowLightButton.CreateButton(Parent);
  CWSWindowLightButton.SetBounds(32, 150, 150, 38);
  CWSWindowLightButton.SetText('Light theme');
  CWSWindowLightButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSWindowLightButton.SetOnClick(CreateCallback(@WindowLightClick));

  CWSWindowDarkButton := InitCWSButton;
  CWSWindowDarkButton.CreateButton(Parent);
  CWSWindowDarkButton.SetBounds(200, 150, 150, 38);
  CWSWindowDarkButton.SetText('Dark theme');
  CWSWindowDarkButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSWindowDarkButton.SetOnClick(CreateCallback(@WindowDarkClick));

  CWSWindowSystemButton := InitCWSButton;
  CWSWindowSystemButton.CreateButton(Parent);
  CWSWindowSystemButton.SetBounds(368, 150, 150, 38);
  CWSWindowSystemButton.SetText('System theme');
  CWSWindowSystemButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSWindowSystemButton.SetOnClick(CreateCallback(@WindowSystemClick));

  CWSWindowMicaButton := InitCWSButton;
  CWSWindowMicaButton.CreateButton(Parent);
  CWSWindowMicaButton.SetBounds(32, 210, 150, 38);
  CWSWindowMicaButton.SetText('Mica backdrop');
  CWSWindowMicaButton.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSWindowMicaButton.SetOnClick(CreateCallback(@WindowMicaClick));

  CreatePageStatus(
    'Theme and Mica backdrop are exposed by ICWSForm. Additional native window properties from the original demo are not exposed by the current wrapper.');
end;

procedure BuildScrollBoxPage;
var
  Parent: TFmxObject;
begin
  Parent := CurrentPageContent;
  CreatePageHeading('ScrollBox',
    'Scrollable content with horizontal and vertical scrolling.');

  CWSSampleScrollBox := InitCWSScrollBox;
  CWSSampleScrollBox.CreateScrollBox(Parent);
  CWSSampleScrollBox.SetBounds(32, 132, 700, 440);
  CWSSampleScrollBox.SetScrollDirections(CWS_SCROLL_DIRECTIONS_BOTH);
  CWSSampleScrollBox.SetShowScrollBars(True);
  CWSSampleScrollBox.SetSmoothScrolling(True);
  CWSSampleScrollBox.SetContentMaxWidth(900);
  CWSSampleScrollBox.SetContentAlignment(CWS_SCROLL_CONTENT_LEFT);

  CWSSampleScrollContent := InitCWSPanel;
  CWSSampleScrollContent.CreatePanel(CWSSampleScrollBox.GetHandle);
  CWSSampleScrollContent.SetBounds(0, 0, 900, 700);
  CWSSampleScrollContent.SetSurface(CWS_PANEL_SURFACE_NONE);

  CreatePageText(CWSSampleScrollTitle, CWSSampleScrollContent.GetHandle, 24, 20, 820, 42, 'ScrollBox content',
    CWS_TEXTBLOCK_STYLE_TITLE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY,
    CWS_TEXTBLOCK_NOWRAP);

  CreatePageText(CWSSampleScrollText, CWSSampleScrollContent.GetHandle, 24, 78, 820, 110,
    'This content is larger than the visible area. Scroll horizontally and vertically to explore it. ' +
    'The wrapper exposes scroll direction, scrollbar visibility, smooth scrolling, ' +
    'scroll position and scroll range.',
    CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY,
    CWS_TEXTBLOCK_WRAP);

  CreatePageStatus('The original page includes additional FMX controls and layout settings that are not exposed by the current wrapper.');
end;

procedure BuildButtonsPage;
var
  Parent: TFmxObject;
begin
  Parent := CurrentPageContent;
  CreatePageHeading('Buttons', 'Button styles, toggle state, drop-down commands and split actions.');

  CWSButtonStandard := InitCWSButton;
  CWSButtonStandard.CreateButton(Parent);
  CWSButtonStandard.SetBounds(32, 142, 190, 40);
  CWSButtonStandard.SetText('Standard');
  CWSButtonStandard.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSButtonStandard.SetOnClick(CreateCallback(@ButtonStandardClick));

  CWSButtonAccent := InitCWSButton;
  CWSButtonAccent.CreateButton(Parent);
  CWSButtonAccent.SetBounds(270, 142, 190, 40);
  CWSButtonAccent.SetText('Accent');
  CWSButtonAccent.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSButtonAccent.SetOnClick(CreateCallback(@ButtonAccentClick));

  CWSButtonSubtle := InitCWSButton;
  CWSButtonSubtle.CreateButton(Parent);
  CWSButtonSubtle.SetBounds(508, 142, 190, 40);
  CWSButtonSubtle.SetText('Subtle');
  CWSButtonSubtle.SetButtonStyle(CWS_BUTTON_STYLE_SUBTLE);
  CWSButtonSubtle.SetOnClick(CreateCallback(@ButtonSubtleClick));

  CWSToggleButton := InitCWSToggleButton;
  CWSToggleButton.CreateToggleButton(Parent);
  CWSToggleButton.SetBounds(32, 222, 190, 40);
  CWSToggleButton.SetText('Toggle button: OFF');
  CWSToggleButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSToggleButton.SetChecked(False);
  CWSToggleButton.SetOnClick(CreateCallback(@ToggleButtonClick));

  CWSDropDownButton := InitCWSDropDownButton;
  CWSDropDownButton.CreateDropDownButton(Parent);
  CWSDropDownButton.SetBounds(270, 222, 190, 40);
  CWSDropDownButton.SetText('More actions');
  CWSDropDownButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSDropDownButton.AddMenuItem('Refresh', CreateCallback(@DropDownRefreshClick));
  CWSDropDownButton.AddMenuSeparator;
  CWSDropDownButton.AddMenuItem('Settings', CreateCallback(@DropDownSettingsClick));

  CWSSplitButton := InitCWSSplitButton;
  CWSSplitButton.CreateSplitButton(Parent);
  CWSSplitButton.SetBounds(508, 222, 190, 40);
  CWSSplitButton.SetText('Choose action');
  CWSSplitButton.SetOnClick(CreateCallback(@SplitButtonClick));
  CWSSplitButton.AddMenuItem('Open', CreateCallback(@SplitButtonOpenClick));
  CWSSplitButton.AddMenuItem('Save', CreateCallback(@SplitButtonSaveClick));

  CreatePageStatus('Each control is created in the current Frame page. Its callback is handled by Pascal Script.');
end;

procedure TextBoxChanged;
begin
  SetPageStatus('TextBox characters: ' + IntToStr(Length(CWSTextBox.GetText)));
end;

procedure ComboBoxChanged;
begin
  if CWSComboBox.GetItemIndex >= 0 then
    SetPageStatus('Selected installation profile: ' + CWSComboBox.GetText)
  else
    SetPageStatus('No installation profile selected.');
end;

procedure NumberBoxChanged;
begin
  if CWSNumberBox.GetHasValue then
    SetPageStatus('NumberBox value: ' + FloatToStr(CWSNumberBox.GetValue))
  else
    SetPageStatus('NumberBox is empty.');
end;

procedure AutoSuggestChanged;
begin
  SetPageStatus('AutoSuggestBox suggestions: ' + IntToStr(CWSAutoSuggestBox.GetSuggestionCount));
end;

procedure BuildInputPage;
var
  Parent: TFmxObject;
begin
  Parent := CurrentPageContent;
  CreatePageHeading('Input controls', 'Text entry, password input, numeric values, selection lists, memo and suggestions.');

  CWSTextBox := InitCWSTextBox;
  CWSTextBox.CreateTextBox(Parent);
  CWSTextBox.SetAutoSize(False);
  CWSTextBox.SetBounds(32, 138, 330, 32);
  CWSTextBox.SetHeader('Display name');
  CWSTextBox.SetPlaceholderText('Enter your name');
  CWSTextBox.SetMaxLength(50);
  CWSTextBox.SetShowClearButton(True);
  CWSTextBox.SetOnChangeTracking(CreateCallback(@TextBoxChanged));

  CWSPasswordBox := InitCWSPasswordBox;
  CWSPasswordBox.CreatePasswordBox(Parent);
  CWSPasswordBox.SetAutoSize(False);
  CWSPasswordBox.SetBounds(400, 138, 330, 32);
  CWSPasswordBox.SetHeader('Password');
  CWSPasswordBox.SetPlaceholderText('Enter a password');
  CWSPasswordBox.SetMaxLength(64);
  CWSPasswordBox.SetRevealMode(CWS_PASSWORD_REVEAL_PEEK);
  CWSPasswordBox.SetPassword('CWS-demo-2026');

  CWSNumberBox := InitCWSNumberBox;
  CWSNumberBox.CreateNumberBox(Parent);
  CWSNumberBox.SetAutoSize(False);
  CWSNumberBox.SetBounds(32, 250, 330, 32);
  CWSNumberBox.SetHeader('Quantity');
  CWSNumberBox.SetPlaceholderText('Enter a number');
  CWSNumberBox.SetMinimum(0);
  CWSNumberBox.SetMaximum(100);
  CWSNumberBox.SetSmallChange(1);
  CWSNumberBox.SetLargeChange(10);
  CWSNumberBox.SetFractionDigits(0);
  CWSNumberBox.SetValue(12);
  CWSNumberBox.SetOnValueChanged(CreateCallback(@NumberBoxChanged));

  CWSComboBox := InitCWSComboBox;
  CWSComboBox.CreateComboBox(Parent);
  CWSComboBox.SetAutoSize(False);
  CWSComboBox.SetBounds(400, 250, 330, 32);
  CWSComboBox.SetHeader('Installation profile');
  CWSComboBox.SetPlaceholderText('Choose a profile');
  CWSComboBox.AddItem('Typical');
  CWSComboBox.AddItem('Minimal');
  CWSComboBox.AddItem('Custom');
  CWSComboBox.SetItemIndex(0);
  CWSComboBox.SetOnChange(CreateCallback(@ComboBoxChanged));

  CWSMemo := InitCWSMemo;
  CWSMemo.CreateMemo(Parent);
  CWSMemo.SetBounds(32, 360, 330, 145);
  CWSMemo.SetHeader('Notes');
  CWSMemo.SetPlaceholderText('Enter notes');
  CWSMemo.SetWordWrap(True);
  CWSMemo.SetSmoothScrolling(True);
  CWSMemo.SetText('The Memo control supports multiple lines.' + #13#10 + 'Text can be edited and scrolled.');

  CWSAutoSuggestBox := InitCWSAutoSuggestBox;
  CWSAutoSuggestBox.CreateAutoSuggestBox(Parent);
  CWSAutoSuggestBox.SetAutoSize(False);
  CWSAutoSuggestBox.SetBounds(400, 360, 330, 32);
  CWSAutoSuggestBox.SetHeader('Search');
  CWSAutoSuggestBox.SetPlaceholderText('Type Delphi or Windows');
  CWSAutoSuggestBox.SetMaxSuggestionCount(5);
  CWSAutoSuggestBox.SetAutoFilter(True);
  CWSAutoSuggestBox.AddItem('Delphi');
  CWSAutoSuggestBox.AddItem('Delphi FMX');
  CWSAutoSuggestBox.AddItem('Inno Setup');
  CWSAutoSuggestBox.AddItem('FireMonkey');
  CWSAutoSuggestBox.AddItem('Windows API');
  CWSAutoSuggestBox.SetOnTextChanged(CreateCallback(@AutoSuggestChanged));

  CreatePageStatus('The values are local demo data. No Windows settings are changed.');
end;

procedure CheckBoxChanged;
begin
  if CWSCheckBox.GetState = CWS_CHECK_STATE_CHECKED then
    SetPageStatus('CheckBox is checked.')
  else
    SetPageStatus('CheckBox is unchecked.');
end;

procedure ToggleSwitchChanged;
begin
  if CWSToggleSwitch.GetIsOn then
    SetPageStatus('ToggleSwitch is ON.')
  else
    SetPageStatus('ToggleSwitch is OFF.');
end;

procedure RadioButtonsChanged;
begin
  SetPageStatus('Selected installation profile index: ' + IntToStr(CWSRadioButtons.GetItemIndex));
end;

procedure SliderChanged;
begin
  SetPageStatus('Slider value: ' + FloatToStr(CWSSlider.GetValue));
end;

procedure RatingChanged;
begin
  if CWSRatingControl.GetValue < 0 then
    SetPageStatus('Rating cleared.')
  else
    SetPageStatus('Rating: ' + FloatToStr(CWSRatingControl.GetValue) + ' / 5');
end;

procedure BuildControlsPage;
var
  Parent: TFmxObject;
begin
  Parent := CurrentPageContent;
  CreatePageHeading('Controls and display', 'CheckBox, radio selection, ToggleSwitch, Slider, RatingControl, PersonPicture and TrendLabel.');

  CWSCheckBox := InitCWSCheckBox;
  CWSCheckBox.CreateCheckBox(Parent);
  CWSCheckBox.SetAutoSize(False);
  CWSCheckBox.SetBounds(32, 140, 320, 32);
  CWSCheckBox.SetText('Create a desktop shortcut');
  CWSCheckBox.SetState(CWS_CHECK_STATE_CHECKED);
  CWSCheckBox.SetOnChange(CreateCallback(@CheckBoxChanged));

  CWSRadioButtons := InitCWSRadioButtons;
  CWSRadioButtons.CreateRadioButtons(Parent);
  CWSRadioButtons.SetBounds(32, 205, 320, 100);
  CWSRadioButtons.SetHeader('Installation type');
  CWSRadioButtons.AddItem('Typical');
  CWSRadioButtons.AddItem('Minimal');
  CWSRadioButtons.AddItem('Custom');
  CWSRadioButtons.SetMaxColumns(1);
  CWSRadioButtons.SetItemIndex(0);
  CWSRadioButtons.SetOnChange(CreateCallback(@RadioButtonsChanged));

  CWSToggleSwitch := InitCWSToggleSwitch;
  CWSToggleSwitch.CreateToggleSwitch(Parent);
  CWSToggleSwitch.SetAutoSize(False);
  CWSToggleSwitch.SetBounds(400, 140, 320, 34);
  CWSToggleSwitch.SetText('Automatic updates');
  CWSToggleSwitch.SetOnText('Enabled');
  CWSToggleSwitch.SetOffText('Disabled');
  CWSToggleSwitch.SetIsOn(True);
  CWSToggleSwitch.SetOnChange(CreateCallback(@ToggleSwitchChanged));

  CWSSlider := InitCWSSlider;
  CWSSlider.CreateSlider(Parent);
  CWSSlider.SetBounds(400, 220, 320, 56);
  CWSSlider.SetHeader('Volume');
  CWSSlider.SetMinimum(0);
  CWSSlider.SetMaximum(100);
  CWSSlider.SetStepFrequency(5);
  CWSSlider.SetSmallChange(5);
  CWSSlider.SetLargeChange(10);
  CWSSlider.SetValue(40);
  CWSSlider.SetOnChange(CreateCallback(@SliderChanged));

  CWSRatingControl := InitCWSRatingControl;
  CWSRatingControl.CreateRatingControl(Parent);
  CWSRatingControl.SetBounds(32, 365, 320, 42);
  CWSRatingControl.SetMaxRating(5);
  CWSRatingControl.SetHalfRating(True);
  CWSRatingControl.SetIsClearEnabled(True);
  CWSRatingControl.SetValue(3.5);
  CWSRatingControl.SetCaption('Component rating: 3.5 / 5');
  CWSRatingControl.SetOnValueChanged(CreateCallback(@RatingChanged));

  CWSPersonPicture := InitCWSPersonPicture;
  CWSPersonPicture.CreatePersonPicture(Parent);
  CWSPersonPicture.SetBounds(400, 350, 72, 72);
  CWSPersonPicture.SetInitials('CW');
  CWSPersonPicture.SetBadgeNumber(3);

  CWSTrendAccent := InitCWSTrendLabel;
  CWSTrendAccent.CreateTrendLabel(Parent);
  CWSTrendAccent.SetPosition(500, 365);
  CWSTrendAccent.SetText('Accent');
  CWSTrendAccent.SetSeverity(CWS_TREND_SEVERITY_ACCENT);
  CWSTrendAccent.SetCapsule(True);

  CWSTrendSuccess := InitCWSTrendLabel;
  CWSTrendSuccess.CreateTrendLabel(Parent);
  CWSTrendSuccess.SetPosition(500, 410);
  CWSTrendSuccess.SetText('Success');
  CWSTrendSuccess.SetSeverity(CWS_TREND_SEVERITY_SUCCESS);
  CWSTrendSuccess.SetCapsule(True);

  CWSTrendWarning := InitCWSTrendLabel;
  CWSTrendWarning.CreateTrendLabel(Parent);
  CWSTrendWarning.SetPosition(600, 410);
  CWSTrendWarning.SetText('Warning');
  CWSTrendWarning.SetSeverity(CWS_TREND_SEVERITY_CAUTION);
  CWSTrendWarning.SetCapsule(True);

  CreatePageStatus('These controls expose their state through the wrapper interfaces.');
end;

procedure TableSelectionChanged;
begin
  SetPageStatus('Selected rows: ' + IntToStr(CWSTableView.GetSelectedCount) + '    Current row: ' + IntToStr(CWSTableView.GetCurrentIndex + 1));
end;

procedure TableSorted;
begin
  if CWSTableView.GetSortColumn < 0 then
    SetPageStatus('Table order restored.')
  else if CWSTableView.GetSortDirection = CWS_TABLE_SORT_ASCENDING then
    SetPageStatus('Sorted ascending by ' + CWSTableView.GetColumnHeader(CWSTableView.GetSortColumn) + '.')
  else
    SetPageStatus('Sorted descending by ' + CWSTableView.GetColumnHeader(CWSTableView.GetSortColumn) + '.');
end;

procedure ListItemClick;
begin
  SetPageStatus('List item selected: ' + CWSListView.GetItemText(CWSListView.GetCurrentIndex));
end;

procedure BuildCollectionsPage;
var
  Parent: TFmxObject;
begin
  Parent := CurrentPageContent;
  CreatePageHeading('Collections', 'TableView with sortable columns and ListView with selectable items.');

  CWSTableView := InitCWSTableView;
  CWSTableView.CreateTableView(Parent);
  CWSTableView.SetBounds(30, 132, 730, 300);
  CWSTableView.SetDensity(CWS_TABLE_DENSITY_STANDARD);
  CWSTableView.SetGridLines(CWS_TABLE_GRIDLINES_HORIZONTAL);
  CWSTableView.SetSelectionMode(CWS_TABLE_SELECTION_EXTENDED);
  CWSTableView.SetSelectionUnit(CWS_TABLE_SELECTION_ROW);
  CWSTableView.SetShowHeader(True);
  CWSTableView.SetCanUserSortColumns(True);
  CWSTableView.SetCanUserResizeColumns(True);
  CWSTableView.SetAlternatingRows(True);
  CWSTableView.SetAutoFitColumns(True);
  CWSTableView.SetReadOnly(False);
  CWSTableView.SetEmptyText('No records');
  CWSTableView.SetOnSelectionChanged(CreateCallback(@TableSelectionChanged));
  CWSTableView.SetOnSorted(CreateCallback(@TableSorted));
  CWSTableView.AddColumn('ID', 70);
  CWSTableView.AddColumn('Component', 190);
  CWSTableView.AddColumn('Category', 160);
  CWSTableView.AddColumn('Status', 130);
  CWSTableView.AddColumn('Version', 100);
  CWSTableView.AddRow('001;Button;Buttons;Ready;1.0');
  CWSTableView.AddRow('002;TextBox;Input;Ready;1.0');
  CWSTableView.AddRow('003;NavigationView;Navigation;Ready;1.0');
  CWSTableView.AddRow('004;TableView;Data;Ready;1.0');
  CWSTableView.AddRow('005;ProgressRing;Progress;Ready;1.0');
  CWSTableView.AddRow('006;SettingsCard;Containers;Ready;1.0');
  CWSTableView.AddRow('007;ContentDialog;Dialogs;Ready;1.0');

  CWSListView := InitCWSListView;
  CWSListView.CreateListView(Parent);
  CWSListView.SetBounds(30, 452, 730, 160);
  CWSListView.SetItemPreset(CWS_LIST_PRESET_TEXT_DETAIL);
  CWSListView.SetSelectionMode(CWS_LIST_SELECTION_SINGLE);
  CWSListView.SetEmptyText('No items');
  CWSListView.SetSmoothScrolling(True);
  CWSListView.SetOnItemClick(CreateCallback(@ListItemClick));
  CWSListView.AddItem('Buttons', 'Button, ToggleButton, DropDownButton and SplitButton');
  CWSListView.AddItem('Input', 'TextBox, PasswordBox, ComboBox and NumberBox');
  CWSListView.AddItem('Progress', 'ProgressBar, ProgressRing, ProgressGauge and SectionProgress');
  CWSListView.AddItem('Appearance', 'Light, dark and system theme support');

  CreatePageStatus('Click a table header to sort. Select rows or items to trigger callbacks.');
end;

procedure BuildProgressPage;
var
  Parent: TFmxObject;
begin
  Parent := CurrentPageContent;
  CreatePageHeading('Progress indicators', 'Determinate and indeterminate progress, gauges and segmented progress.');

  CWSProgressBar := InitCWSProgressBar;
  CWSProgressBar.CreateProgressBar(Parent);
  CWSProgressBar.SetBounds(60, 150, 660, 18);
  CWSProgressBar.SetMinimum(0);
  CWSProgressBar.SetMaximum(100);
  CWSProgressBar.SetValue(68);

  CWSProgressRing := InitCWSProgressRing;
  CWSProgressRing.CreateProgressRing(Parent);
  CWSProgressRing.SetBounds(150, 225, 76, 76);
  CWSProgressRing.SetIsIndeterminate(False);
  CWSProgressRing.SetMinimum(0);
  CWSProgressRing.SetMaximum(100);
  CWSProgressRing.SetValue(68);

  CWSProgressGauge := InitCWSProgressGauge;
  CWSProgressGauge.CreateProgressGauge(Parent);
  CWSProgressGauge.SetBounds(335, 210, 110, 110);
  CWSProgressGauge.SetShape(CWS_GAUGE_SHAPE_RING);
  CWSProgressGauge.SetSegments(12);
  CWSProgressGauge.SetMinimum(0);
  CWSProgressGauge.SetMaximum(100);
  CWSProgressGauge.SetValue(68);

  CWSSectionProgress := InitCWSSectionProgress;
  CWSSectionProgress.CreateSectionProgress(Parent);
  CWSSectionProgress.SetBounds(60, 380, 660, 130);
  CWSSectionProgress.SetShape(CWS_SECTION_SHAPE_BAR);
  CWSSectionProgress.SetMaximum(100);
  CWSSectionIndex := CWSSectionProgress.AddSection('Completed', 52);
  CWSSectionProgress.SetSectionColor(CWSSectionIndex, $FF4DD5C4);
  CWSSectionIndex := CWSSectionProgress.AddSection('In progress', 28);
  CWSSectionProgress.SetSectionColor(CWSSectionIndex, $FFB4A0FF);
  CWSSectionIndex := CWSSectionProgress.AddSection('Pending', 20);
  CWSSectionProgress.SetSectionColor(CWSSectionIndex, $FFFF9F5A);
  CWSSectionProgress.SetLegendPosition(CWS_SECTION_LEGEND_BOTTOM);

  CreatePageStatus('Values are static examples. SectionProgress displays the distribution between named sections.');
end;

procedure WifiChanged;
begin
  if CWSToggleWifi.GetIsOn then
    SetPageStatus('Wi-Fi option enabled in this local demo.')
  else
    SetPageStatus('Wi-Fi option disabled in this local demo.');
end;

procedure UpdatesChanged;
begin
  if CWSToggleUpdates.GetIsOn then
    SetPageStatus('Automatic updates enabled in this local demo.')
  else
    SetPageStatus('Automatic updates disabled in this local demo.');
end;

procedure BuildSettingsPage;
var
  Parent: TFmxObject;
begin
  Parent := CurrentPageContent;
  CreatePageHeading('Settings and feedback', 'SettingsExpander, InfoBar and InfoBadge controls. Theme and accent are applied to the host form.');

  CWSSettingsExpander := InitCWSSettingsExpander;
  CWSSettingsExpander.CreateSettingsExpander(Parent);
  CWSSettingsExpander.SetBounds(30, 132, 730, 72);
  CWSSettingsExpander.SetHeader('Application preferences');
  CWSSettingsExpander.SetDescription('Expand this section to change the sample options.');
  CWSSettingsExpander.SetIconGlyph(#$E713);
  CWSSettingsExpander.SetAnimations(True);

  CWSWifiRow := CWSSettingsExpander.AddItem('Wireless connection', 'A sample toggle state; no network adapter is changed.');
  CWSToggleWifi := InitCWSToggleSwitch;
  CWSToggleWifi.CreateToggleSwitch(CWSWifiRow);
  CWSToggleWifi.SetBounds(0, 0, 170, 32);
  CWSToggleWifi.SetText('Wi-Fi');
  CWSToggleWifi.SetIsOn(True);
  CWSToggleWifi.SetOnChange(CreateCallback(@WifiChanged));

  CWSUpdatesRow := CWSSettingsExpander.AddItem('Automatic updates', 'A sample preference stored only in this demo session.');
  CWSToggleUpdates := InitCWSToggleSwitch;
  CWSToggleUpdates.CreateToggleSwitch(CWSUpdatesRow);
  CWSToggleUpdates.SetBounds(0, 0, 190, 32);
  CWSToggleUpdates.SetText('Automatic updates');
  CWSToggleUpdates.SetIsOn(False);
  CWSToggleUpdates.SetOnChange(CreateCallback(@UpdatesChanged));

  CWSAccentBlueButton := InitCWSButton;
  CWSAccentBlueButton.CreateButton(Parent);
  CWSAccentBlueButton.SetBounds(30, 360, 165, 36);
  CWSAccentBlueButton.SetText('Blue accent');
  CWSAccentBlueButton.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSAccentBlueButton.SetOnClick(CreateCallback(@SetAccentBlueClick));

  CWSAccentPurpleButton := InitCWSButton;
  CWSAccentPurpleButton.CreateButton(Parent);
  CWSAccentPurpleButton.SetBounds(210, 360, 165, 36);
  CWSAccentPurpleButton.SetText('Purple accent');
  CWSAccentPurpleButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSAccentPurpleButton.SetOnClick(CreateCallback(@SetAccentPurpleClick));

  CWSAccentResetButton := InitCWSButton;
  CWSAccentResetButton.CreateButton(Parent);
  CWSAccentResetButton.SetBounds(390, 360, 165, 36);
  CWSAccentResetButton.SetText('Reset accent');
  CWSAccentResetButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSAccentResetButton.SetOnClick(CreateCallback(@ResetAccentClick));

  CWSSettingsButton := InitCWSButton;
  CWSSettingsButton.CreateButton(Parent);
  CWSSettingsButton.SetBounds(570, 360, 190, 36);
  CWSSettingsButton.SetText('System theme');
  CWSSettingsButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSSettingsButton.SetOnClick(CreateCallback(@SystemThemeClick));

  CWSInfoBar := InitCWSInfoBar;
  CWSInfoBar.CreateInfoBar(Parent);
  CWSInfoBar.SetBounds(30, 420, 730, 62);
  CWSInfoBar.SetTitle('Demo information');
  CWSInfoBar.SetMessage('This page demonstrates settings and feedback controls.');
  CWSInfoBar.SetSeverity(CWS_INFOBAR_SEVERITY_INFORMATIONAL);

  CWSInfoBadge := InitCWSInfoBadge;
  CWSInfoBadge.CreateInfoBadge(Parent);
  CWSInfoBadge.SetPosition(36, 520);
  CWSInfoBadge.SetValue(3);

  CreatePageStatus('Use the title-bar theme button to switch between light and dark appearance.');
end;

procedure OpenContentDialogClick;
var
  DialogResult: Integer;
begin
  DialogResult := CWSContentDialog.ShowModal(CWSForm.Handle);
  if DialogResult = CWS_DIALOG_RESULT_PRIMARY then
  begin
    if CWSContentCheck.GetState = CWS_CHECK_STATE_CHECKED then
      SetPageStatus('Sign-in dialog accepted for ' + CWSContentNameBox.GetText + '. Remember option enabled.')
    else
      SetPageStatus('Sign-in dialog accepted for ' + CWSContentNameBox.GetText + '.');
  end
  else
    SetPageStatus('ContentDialog dismissed.');
end;

procedure PopupNewClick;
begin
  SetPageStatus('New command selected.');
end;

procedure PopupOpenClick;
begin
  SetPageStatus('Open command selected.');
end;

procedure PopupAboutClick;
begin
  SetPageStatus('CWStudioBridge Gallery.');
end;

procedure ShowPopupMenuClick;
begin
  CWSPopupMenu.PopupAt(46, 230);
end;

procedure CommandNewClick;
begin
  SetPageStatus('CommandBar: New selected.');
end;

procedure CommandSaveClick;
begin
  SetPageStatus('CommandBar: Save selected.');
end;

procedure CommandHelpClick;
begin
  SetPageStatus('CommandBar: Help selected.');
end;

procedure BuildDialogsPage;
var
  Parent: TFmxObject;
begin
  Parent := CurrentPageContent;
  CreatePageHeading('Menus and dialogs', 'PopupMenu, MenuBar, CommandBar and modal ContentDialog.');

  CWSPopupMenu := InitCWSPopupMenu;
  CWSPopupMenu.CreatePopupMenu(Parent);
  CWSPopupMenu.SetMenuMode(CWS_POPUPMENU_MODE_LIST);
  CWSPopupMenu.SetAcrylicEnabled(True);
  CWSPopupMenu.SetShadowEnabled(True);
  CWSPopupMenu.AddMenuItem('New', CreateCallback(@PopupNewClick));
  CWSPopupMenu.AddMenuItem('Open', CreateCallback(@PopupOpenClick));
  CWSPopupMenu.AddMenuSeparator;
  CWSPopupMenu.AddMenuItem('About', CreateCallback(@PopupAboutClick));

  CWSMenuBar := InitCWSMenuBar;
  CWSMenuBar.CreateMenuBar(Parent);
  CWSMenuBar.SetBounds(30, 135, 730, 40);
  CWSMenuBar.SetMenu(CWSPopupMenu);

  CWSPopupButton := InitCWSButton;
  CWSPopupButton.CreateButton(Parent);
  CWSPopupButton.SetBounds(30, 215, 190, 38);
  CWSPopupButton.SetText('Open popup menu');
  CWSPopupButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSPopupButton.SetOnClick(CreateCallback(@ShowPopupMenuClick));

  CWSCommandBar := InitCWSCommandBar;
  CWSCommandBar.CreateCommandBar(Parent);
  CWSCommandBar.SetAutoSize(False);
  CWSCommandBar.SetBounds(30, 300, 520, 48);
  CWSCommandBar.SetLabelPosition(CWS_COMMAND_LABEL_RIGHT);
  CWSCommandBar.SetCommandAlignment(CWS_COMMAND_ALIGNMENT_LEFT);
  CWSCommandBar.SetDynamicOverflowEnabled(True);
  CWSCommandBar.SetOverflowButtonVisibility(CWS_OVERFLOW_AUTO);
  CWSCommandBar.AddPrimaryCommand(CWS_COMMAND_BUTTON, 'New', #$E710, '', CreateCallback(@CommandNewClick));
  CWSCommandBar.AddPrimaryCommand(CWS_COMMAND_BUTTON, 'Save', #$E74E, '', CreateCallback(@CommandSaveClick));
  CWSCommandBar.AddPrimaryCommand(CWS_COMMAND_SEPARATOR, '', '', '', 0);
  CWSCommandBar.AddSecondaryCommand(CWS_COMMAND_BUTTON, 'Help', #$E897, '', CreateCallback(@CommandHelpClick));

  CWSDialogButton := InitCWSButton;
  CWSDialogButton.CreateButton(Parent);
  CWSDialogButton.SetBounds(30, 405, 220, 40);
  CWSDialogButton.SetText('Open ContentDialog');
  CWSDialogButton.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSDialogButton.SetOnClick(CreateCallback(@OpenContentDialogClick));

  CreatePageStatus('The dialog is modal. The menu and command bar callbacks are handled by Pascal Script.');
end;

procedure BuildAboutPage;
begin
  CreatePageHeading('About CWStudioBridge', 'A Win64 DLL bridge that exposes CWStudio FMX components to Inno Setup through Pascal Script.');

  CreatePageText(CWSPageStatus, CurrentPageContent, 32, 148, 720, 74, 'The bridge keeps the original CWStudio controls and their WinUI-inspired appearance, while exposing a limited practical interface to the installer script.', CWS_TEXTBLOCK_STYLE_BODY_LARGE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_WRAP);
  CreatePageText(CWSHomeHeroText, CurrentPageContent, 32, 250, 720, 72, 'This demo is a gallery-style adaptation for the DLL environment. It uses NavigationView and Frame for page navigation and creates controls at runtime from Inno Setup.', CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_WRAP);
  CreatePageText(CWSHomeHeroTitle, CurrentPageContent, 32, 345, 720, 32, 'Uses CWStudio components by Czesław Włudarczyk.', CWS_TEXTBLOCK_STYLE_TITLE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);
  CreatePageText(CWSPageSubtitle, CurrentPageContent, 32, 402, 720, 46, 'Project: https://github.com/audiofeel/CWStudioBridge', CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_WRAP);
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

  if PageKey = 'home' then
    BuildHomePage
  else if PageKey = 'window' then
    BuildWindowPage
  else if PageKey = 'scrollbox' then
    BuildScrollBoxPage
  else if PageKey = 'buttons' then
    BuildButtonsPage
  else if PageKey = 'input' then
    BuildInputPage
  else if PageKey = 'controls' then
    BuildControlsPage
  else if PageKey = 'collections' then
    BuildCollectionsPage
  else if PageKey = 'progress' then
    BuildProgressPage
  else if PageKey = 'settings' then
    BuildSettingsPage
  else if PageKey = 'dialogs' then
    BuildDialogsPage
  else if PageKey = 'about' then
    BuildAboutPage;

end;

function InitializeSetup: Boolean;
begin
  Result := True;

  try
    ExtractTemporaryFile('HomeHeroLight.jpg');
    ExtractTemporaryFile('HomeHeroDark.jpg');
  except
    MsgBox('Unable to extract the HomeHero images. Check the Files folder.', mbError, MB_OK);
    Result := False;
  end;
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(1080, 760);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_SYSTEM);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSTitleBar := InitCWSTitleBar(CWSForm.Handle);
  CWSTitleBar.SetTitle('CWStudio WinUI 3 Demo');
  CWSTitleBar.SetShowTitle(True);
  CWSTitleBar.SetShowIcon(True);
  CWSTitleBar.SetTitleAlignment(CWS_TITLEBAR_ALIGN_LEFT);
  CWSTitleBar.SetHeightMode(CWS_TITLEBAR_HEIGHT_TALL);
  CWSTitleBar.SetShowMinimizeButton(True);
  CWSTitleBar.SetShowCloseButton(True);
  CWSTitleBar.AddButton(#$E706, 'Switch theme', '', 46, CWS_TITLEBAR_BUTTON_RIGHT, CreateCallback(@ToggleThemeClick));
  CWSTitleBar.SetButtonFontSize(0, 16);

  CWSNavigation := InitCWSNavigationView;
  CWSNavigation.CreateNavigationView(CWSForm.Handle);
  CWSNavigation.SetAlign(CWS_ALIGN_CLIENT);
  CWSNavigation.SetPaneDisplayMode(CWS_NAV_PANE_LEFT);
  CWSNavigation.SetPaneStyle(CWS_NAV_PANE_STYLE_WINUI);
  CWSNavigation.SetPaneTitle('CWStudio');
  CWSNavigation.SetHeader('');
  CWSNavigation.SetSearchPlaceholder('Search components');
  CWSNavigation.SetShowSearchBox(True);
  CWSNavigation.SetShowSettings(False);
  CWSNavigation.SetShowBackButton(True);
  CWSNavigation.SetShowPaneToggleButton(True);
  CWSNavigation.SetShowContentBackground(True);
  CWSNavigation.SetShowFooterSeparator(True);
  CWSNavigation.SetAlwaysShowHeader(False);
  CWSNavigation.SetAnimations(True);

  CWSNavigation.AddMenuItem('Home', #$E80F, 'home');
  CWSNavigation.AddMenuItem('Window & title bar', #$E7F4, 'window');
  CWSNavigation.AddMenuItem('ScrollBox', #$E8A7, 'scrollbox');
  CWSNavigation.AddMenuSeparator;
  CWSNavigation.AddMenuHeader('Component samples');
  CWSNavigation.AddMenuItem('Buttons', #$E8FB, 'buttons');
  CWSNavigation.AddMenuItem('Input', #$E8D4, 'input');
  CWSNavigation.AddMenuItem('Controls & display', #$E7F4, 'controls');
  CWSNavigation.AddMenuItem('Collections', #$E8A5, 'collections');
  CWSNavigation.AddMenuItem('Progress', #$E9D9, 'progress');
  CWSNavigation.AddMenuItem('Settings & feedback', #$E713, 'settings');
  CWSNavigation.AddMenuItem('Menus & dialogs', #$E712, 'dialogs');
  CWSNavigation.AddFooterItem('About', #$E946, 'about');

  CWSFrame := InitCWSFrame;
  CWSFrame.CreateFrame(CWSNavigation.GetHandle);
  CWSFrame.SetTransition(CWS_FRAME_TRANSITION_ENTRANCE);
  CWSFrame.SetAnimations(True);
  CWSFrame.SetOnNavigated(CreateCallback(@PageNavigated));

  { The hidden content host remains alive while the user changes pages. }
  CWSContentStack := InitCWSStackPanel;
  CWSContentStack.CreateStackPanel(CWSForm.Handle);
  CWSContentStack.SetBounds(0, 0, 450, 170);
  CWSContentStack.SetOrientation(CWS_STACKPANEL_VERTICAL);
  CWSContentStack.SetSpacing(10);
  CWSContentStack.SetVisible(False);

  CWSContentInfo := InitCWSTextBlock;
  CWSContentInfo.CreateTextBlock(CWSContentStack.GetHandle);
  CWSContentInfo.SetBounds(0, 0, 450, 28);
  CWSContentInfo.SetText('Enter a profile name and password to test the modal form.');

  CWSContentNameBox := InitCWSTextBox;
  CWSContentNameBox.CreateTextBox(CWSContentStack.GetHandle);
  CWSContentNameBox.SetBounds(0, 0, 450, 32);
  CWSContentNameBox.SetHeader('Profile name');
  CWSContentNameBox.SetPlaceholderText('Enter your name');

  CWSContentPasswordBox := InitCWSPasswordBox;
  CWSContentPasswordBox.CreatePasswordBox(CWSContentStack.GetHandle);
  CWSContentPasswordBox.SetBounds(0, 0, 450, 32);
  CWSContentPasswordBox.SetHeader('Password');
  CWSContentPasswordBox.SetPlaceholderText('Enter your password');
  CWSContentPasswordBox.SetRevealMode(CWS_PASSWORD_REVEAL_PEEK);

  CWSContentCheck := InitCWSCheckBox;
  CWSContentCheck.CreateCheckBox(CWSContentStack.GetHandle);
  CWSContentCheck.SetBounds(0, 0, 450, 32);
  CWSContentCheck.SetText('Remember this profile');
  CWSContentCheck.SetState(CWS_CHECK_STATE_UNCHECKED);

  CWSContentDialog := InitCWSContentDialog;
  CWSContentDialog.SetTitle('Review the option');
  CWSContentDialog.SetContent('Sign in to continue. This is a local UI demonstration; the password is not sent or validated.');
  CWSContentDialog.SetPrimaryButtonText('Accept');
  CWSContentDialog.SetCloseButtonText('Cancel');
  CWSContentDialog.SetDefaultButton(CWS_DIALOG_BUTTON_PRIMARY);
  CWSContentDialog.SetContentControl(CWSContentStack.GetHandle);
  CWSContentDialog.SetAnimations(True);

  CWSNavigation.SetSelectedIndex(0);
  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  ReleasePageControls;
  CWStudioBridgeShutDown;
end;
