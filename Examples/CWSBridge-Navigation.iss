
[Setup]AppName=CWSBridge-NavigationAppVersion=1.0CreateAppDir=noSetupIconFile=Files\setup.icoSetupArchitecture=x64Compression=zip
[Files]#if SetupSetting("SetupArchitecture") == "x64"
Source: "Modules\CWStudioBridge_x64.dll"; DestName: "CWStudioBridge.dll"; Flags: dontcopy
#else
Source: "Modules\CWStudioBridge_x86.dll"; DestName: "CWStudioBridge.dll"; Flags: dontcopy
#endif
Source: "Files\setup.ico"; Flags: dontcopy
[Code]#include "Modules\CWStudioBridgeHandle.iss"
var  CWSForm: ICWSForm;  CWSNavigation: ICWSNavigationView;  CWSFrame: ICWSFrame;  CWSPageTitle: ICWSTextBlock;  CWSPageSubtitle: ICWSTextBlock;  CWSPageStatus: ICWSTextBlock;  CWSPageCard1: ICWSSettingsCard;  CWSPageCard2: ICWSSettingsCard;  CWSPageCard3: ICWSSettingsCard;  CWSPageCard4: ICWSSettingsCard;  CWSPageButton1: ICWSButton;  CWSPageButton2: ICWSButton;  CWSPageToggle1: ICWSToggleSwitch;  CWSPageToggle2: ICWSToggleSwitch;  CWSPageCombo: ICWSComboBox;
procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure SetDemoStatus(const AText: String);begin  if CWSPageStatus <> nil then    CWSPageStatus.SetText(AText);end;
procedure CreatePageText(var AText: ICWSTextBlock; AParent: TFmxObject; AX, AY, AWidth, AHeight: Integer; const AValue: String; AStyle, AForeground, AWrapping: Integer);begin  AText := InitCWSTextBlock;  AText.CreateTextBlock(AParent);  AText.SetBounds(AX, AY, AWidth, AHeight);  AText.SetStyle(AStyle);  AText.SetForeground(AForeground);  AText.SetTextWrapping(AWrapping);  AText.SetText(AValue);end;
procedure CreatePageHeading(const ATitle, ASubtitle: String);begin  CreatePageText(CWSPageTitle, CWSFrame.GetCurrentPageContent, 30, 24, 700, 46, ATitle, CWS_TEXTBLOCK_STYLE_TITLE_LARGE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, CWS_TEXTBLOCK_NOWRAP);  CreatePageText(CWSPageSubtitle, CWSFrame.GetCurrentPageContent, 32, 73, 700, 34, ASubtitle, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_WRAP);end;
procedure CreatePageStatus(const AText: String);begin  CreatePageText(CWSPageStatus, CWSFrame.GetCurrentPageContent, 32, 636, 700, 34, AText, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, CWS_TEXTBLOCK_WRAP);end;
function AddPageCard(var ACard: ICWSSettingsCard; AParent: TFmxObject; AY, AWidth: Integer; const AHeader, ADescription, AGlyph: String): Integer;begin  ACard := InitCWSSettingsCard;  ACard.CreateSettingsCard(AParent);  ACard.SetBounds(30, AY, AWidth, 72);  ACard.SetHeader(AHeader);  ACard.SetDescription(ADescription);
  if AGlyph <> '' then  begin    ACard.SetIconGlyph(AGlyph);    ACard.SetIconFontFamily('Segoe MDL2 Assets');  end;
  ACard.SetAutoSize(True);  Result := Round(ACard.GetDesiredHeight);
  if Result < 72 then    Result := 72;end;
procedure CreateCardButton(var AButton: ICWSButton; AParent: TFmxObject; const ACaption: String; ACallback: NativeInt; AWidth: Integer);begin  AButton := InitCWSButton;  AButton.CreateButton(AParent);  AButton.SetText(ACaption);  AButton.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);  AButton.SetAutoSize(False);  AButton.SetBounds(0, 0, AWidth, 34);  AButton.SetOnClick(ACallback);end;
procedure CreateCardToggle(var AToggle: ICWSToggleSwitch; AParent: TFmxObject; const ACaption: String; AInitiallyOn: Boolean; ACallback: NativeInt);begin  AToggle := InitCWSToggleSwitch;  AToggle.CreateToggleSwitch(AParent);  AToggle.SetAutoSize(False);  AToggle.SetBounds(0, 0, 170, 34);  AToggle.SetText(ACaption);  AToggle.SetOnText('On');  AToggle.SetOffText('Off');  AToggle.SetIsOn(AInitiallyOn);  AToggle.SetOnChange(ACallback);end;
procedure CreateCardComboBox(var ACombo: ICWSComboBox; AParent: TFmxObject);begin  ACombo := InitCWSComboBox;  ACombo.CreateComboBox(AParent);  ACombo.SetAutoSize(False);  ACombo.SetBounds(0, 0, 190, 34);  ACombo.SetPlaceholderText('Choose an accent color');  ACombo.AddItem('Blue');  ACombo.AddItem('Purple');  ACombo.AddItem('Green');  ACombo.AddItem('Orange');  ACombo.SetItemIndex(0);end;
procedure ReleasePageControls;begin  if CWSPageCombo <> nil then  begin    CWSPageCombo.DestroyComboBox;    CWSPageCombo := nil;  end;
  if CWSPageToggle2 <> nil then  begin    CWSPageToggle2.DestroyToggleSwitch;    CWSPageToggle2 := nil;  end;
  if CWSPageToggle1 <> nil then  begin    CWSPageToggle1.DestroyToggleSwitch;    CWSPageToggle1 := nil;  end;
  if CWSPageButton2 <> nil then  begin    CWSPageButton2.DestroyButton;    CWSPageButton2 := nil;  end;
  if CWSPageButton1 <> nil then  begin    CWSPageButton1.DestroyButton;    CWSPageButton1 := nil;  end;
  if CWSPageCard4 <> nil then  begin    CWSPageCard4.DestroySettingsCard;    CWSPageCard4 := nil;  end;
  if CWSPageCard3 <> nil then  begin    CWSPageCard3.DestroySettingsCard;    CWSPageCard3 := nil;  end;
  if CWSPageCard2 <> nil then  begin    CWSPageCard2.DestroySettingsCard;    CWSPageCard2 := nil;  end;
  if CWSPageCard1 <> nil then  begin    CWSPageCard1.DestroySettingsCard;    CWSPageCard1 := nil;  end;
  if CWSPageStatus <> nil then  begin    CWSPageStatus.DestroyTextBlock;    CWSPageStatus := nil;  end;  if CWSPageSubtitle <> nil then  begin    CWSPageSubtitle.DestroyTextBlock;    CWSPageSubtitle := nil;  end;  if CWSPageTitle <> nil then  begin    CWSPageTitle.DestroyTextBlock;    CWSPageTitle := nil;  end;end;
procedure SystemDisplayClick;begin  SetDemoStatus('Display settings action selected. This is a simulated action; Windows settings were not changed.');end;
procedure WiFiChanged;begin  if CWSPageToggle1.GetIsOn then    SetDemoStatus('Wi-Fi is shown as On. This is sample state only.')  else    SetDemoStatus('Wi-Fi is shown as Off. This is sample state only.');end;
procedure AirplaneModeChanged;begin  if CWSPageToggle2.GetIsOn then    SetDemoStatus('Airplane mode is shown as On. This is sample state only.')  else    SetDemoStatus('Airplane mode is shown as Off. This is sample state only.');end;
procedure NetworkDiagnosticsClick;begin  SetDemoStatus('Network troubleshooter completed. No issues found (simulated result).');end;
procedure BatterySaverChanged;begin  if CWSPageToggle1.GetIsOn then    SetDemoStatus('Battery saver is shown as On. This is sample state only.')  else    SetDemoStatus('Battery saver is shown as Off. This is sample state only.');end;
procedure DarkModeChanged;begin  if CWSPageToggle1.GetIsOn then    SetDemoStatus('Dark mode preview selected. The host application theme is unchanged.')  else    SetDemoStatus('Light mode preview selected. The host application theme is unchanged.');end;
procedure AccentColorChanged;begin  if CWSPageCombo <> nil then    SetDemoStatus('Accent color preview: ' + CWSPageCombo.GetText + '. No Windows personalization setting was changed.');end;
procedure BrowseBackgroundClick;begin  SetDemoStatus('Browse photos action selected. No file dialog was opened.');end;
procedure CheckUpdatesClick;begin  SetDemoStatus('Check completed. Your device is up to date (simulated result).');end;
procedure AutomaticUpdatesChanged;begin  if CWSPageToggle1.GetIsOn then    SetDemoStatus('Early updates are enabled in this demo profile.')  else    SetDemoStatus('Early updates are disabled in this demo profile.');end;
procedure ShowNavigationStateClick;var  CanGoBackText: String;begin  if CWSFrame.GetCanGoBack then    CanGoBackText := 'Yes'  else    CanGoBackText := 'No';
  SetDemoStatus('Page: ' + CWSFrame.GetCurrentPageKey + '    Back stack depth: ' + IntToStr(CWSFrame.GetBackStackDepth) + '    Can go back: ' + CanGoBackText);end;procedure BuildHomePage;var  Y, H: Integer;  Parent: TFmxObject;begin  Parent := CWSFrame.GetCurrentPageContent;  CreatePageHeading('Home', 'A quick overview of your device settings and common options.');
  Y := 128;  H := AddPageCard(CWSPageCard1, Parent, Y, 690, 'Device overview', 'Sample Windows desktop  |  All device details in this demo are illustrative.',  #$E7F4);
  Y := Y + H + 10;  H := AddPageCard(CWSPageCard2, Parent, Y, 690, 'Recommended settings', 'Review display, network, and personalization options from the navigation menu.', #$E713);
  Y := Y + H + 10;  H := AddPageCard(CWSPageCard3, Parent, Y, 690, 'Navigation', 'Each section opens a fresh page container. Use the Back button to return to a previous page.', #$E72B);
  CreatePageStatus('Demonstration only. Buttons and switches show sample actions and do not modify Windows.');end;
procedure BuildSystemPage;var  Y, H: Integer;  Parent: TFmxObject;begin  Parent := CWSFrame.GetCurrentPageContent;  CreatePageHeading('System', 'Display, sound, notifications, power, and device information.');
  Y := 128;  H := AddPageCard(CWSPageCard1, Parent, Y, 690, 'Device specifications', 'Sample device  |  16 GB memory  |  1 TB storage  |  Values are not read from this PC.',  #$E7F4);
  Y := Y + H + 10;  H := AddPageCard(CWSPageCard2, Parent, Y, 690, 'Display', '1920 x 1080  |  100% scale  |  60 Hz (sample values)', #$E7F4);
  CreateCardButton(CWSPageButton1, CWSPageCard2.GetHandle, 'Display settings', CreateCallback(@SystemDisplayClick), 142);
  H := Round(CWSPageCard2.GetDesiredHeight);  Y := Y + H + 10;  H := AddPageCard(CWSPageCard3, Parent, Y, 690,  'Power & battery', 'Control the battery saver state in this local demonstration.', #$E83F);
  CreateCardToggle(CWSPageToggle1, CWSPageCard3.GetHandle, 'Battery saver', False, CreateCallback(@BatterySaverChanged));  CreatePageStatus('System actions are simulated. No hardware, power, or display configuration is changed.');end;
procedure BuildNetworkPage;var  Y, H: Integer;  Parent: TFmxObject;begin  Parent := CWSFrame.GetCurrentPageContent;  CreatePageHeading('Network & internet', 'Manage connectivity options and run a sample network check.');
  Y := 128;  H := AddPageCard(CWSPageCard1, Parent, Y, 690, 'Wi-Fi', 'Wireless network connectivity (sample state).', #$E701);
  CreateCardToggle(CWSPageToggle1, CWSPageCard1.GetHandle, 'Wi-Fi', True, CreateCallback(@WiFiChanged));
  H := Round(CWSPageCard1.GetDesiredHeight);  Y := Y + H + 10;  H := AddPageCard(CWSPageCard2, Parent, Y, 690, 'Airplane mode', 'Turn wireless communication on or off in this demonstration.', #$E709);
  CreateCardToggle(CWSPageToggle2, CWSPageCard2.GetHandle, 'Airplane mode', False, CreateCallback(@AirplaneModeChanged));
  H := Round(CWSPageCard2.GetDesiredHeight);  Y := Y + H + 10;  H := AddPageCard(CWSPageCard3, Parent, Y, 690, 'Network troubleshooter', 'Run a simulated diagnostic check and display its result.', #$E90F);
  CreateCardButton(CWSPageButton1, CWSPageCard3.GetHandle, 'Run troubleshooter', CreateCallback(@NetworkDiagnosticsClick), 154);  CreatePageStatus('The Wi-Fi and airplane mode switches change demo state only. They do not control network adapters.');end;
procedure BuildPersonalizationPage;var  Y, H: Integer;  Parent: TFmxObject;begin  Parent := CWSFrame.GetCurrentPageContent;  CreatePageHeading('Personalization', 'Choose how Windows looks in this interactive preview.');
  Y := 128;  H := AddPageCard(CWSPageCard1, Parent, Y, 690, 'Choose your mode', 'Preview a light or dark appearance preference.', #$E790);
  CreateCardToggle(CWSPageToggle1, CWSPageCard1.GetHandle, 'Dark mode', False, CreateCallback(@DarkModeChanged));
  H := Round(CWSPageCard1.GetDesiredHeight);  Y := Y + H + 10;  H := AddPageCard(CWSPageCard2, Parent, Y, 690, 'Accent color', 'Select a sample accent color for the preview.', #$E7B3);
  CreateCardComboBox(CWSPageCombo, CWSPageCard2.GetHandle);  CWSPageCombo.SetOnChange(CreateCallback(@AccentColorChanged));
  H := Round(CWSPageCard2.GetDesiredHeight);  Y := Y + H + 10;  H := AddPageCard(CWSPageCard3, Parent, Y, 690, 'Background', 'Choose a photo for your desktop background (demo action).', #$E91B);
  CreateCardButton(CWSPageButton1, CWSPageCard3.GetHandle, 'Browse photos', CreateCallback(@BrowseBackgroundClick), 132);  CreatePageStatus('Personalization controls are previews only. No Windows theme, color, or wallpaper settings are modified.');end;
procedure BuildUpdatesPage;var  Y, H: Integer;  Parent: TFmxObject;begin  Parent := CWSFrame.GetCurrentPageContent;  CreatePageHeading('Windows Update', 'Keep your device secure and up to date.');
  Y := 128;  H := AddPageCard(CWSPageCard1, Parent, Y, 690, 'You''re up to date', 'Last checked: just now  |  This is a sample status, not a real update check.', #$E895);  Y := Y + H + 10;  H := AddPageCard(CWSPageCard2, Parent, Y, 690, 'Check for updates', 'Manually start a simulated update check.', #$E72C);
  CreateCardButton(CWSPageButton1, CWSPageCard2.GetHandle, 'Check for updates', CreateCallback(@CheckUpdatesClick), 150);
  H := Round(CWSPageCard2.GetDesiredHeight);  Y := Y + H + 10;  H := AddPageCard(CWSPageCard3, Parent, Y, 690, 'Get the latest updates', 'Receive new features as soon as they are available (sample preference).', #$E777);
  CreateCardToggle(CWSPageToggle1, CWSPageCard3.GetHandle, 'Get updates early', True, CreateCallback(@AutomaticUpdatesChanged));
  H := Round(CWSPageCard3.GetDesiredHeight);
  CreatePageStatus('This page does not contact Windows Update or install anything. All displayed results are simulated.');end;
procedure BuildAboutPage;var  Y, H: Integer;  Parent: TFmxObject;begin  Parent := CWSFrame.GetCurrentPageContent;  CreatePageHeading('About', 'Information about this navigation demonstration.');
  Y := 128;  H := AddPageCard(CWSPageCard1, Parent, Y, 690, 'CWStudioBridge Navigation', 'NavigationView and Frame create independent blank pages at runtime. Page content is added by the Inno Setup script.', #$E946);  Y := Y + H + 10;  H := AddPageCard(CWSPageCard2, Parent, Y, 690, 'Navigation state',  'Inspect the active page key and current back-stack depth.', #$E72B);
  CreateCardButton(CWSPageButton1, CWSPageCard2.GetHandle, 'Show navigation state', CreateCallback(@ShowNavigationStateClick), 174);
  H := Round(CWSPageCard2.GetDesiredHeight);
  CreatePageStatus('This demo uses real CWStudioBridge controls. Only the settings actions and sample values are simulated.');end;
procedure PageNavigated;var  PageKey: String;begin  ReleasePageControls;
  if CWSFrame.GetCurrentPageContent = 0 then    Exit;
  PageKey := CWSFrame.GetCurrentPageKey;
  if PageKey = 'home' then    BuildHomePage  else if PageKey = 'system' then    BuildSystemPage  else if PageKey = 'network' then    BuildNetworkPage  else if PageKey = 'personalization' then    BuildPersonalizationPage  else if PageKey = 'updates' then    BuildUpdatesPage  else if PageKey = 'about' then    BuildAboutPage  else  begin    CreatePageHeading('Settings', 'Select a category from the navigation pane.');    CreatePageStatus('No page content is registered for this key.');  end;end;
procedure InitializeWizard;begin  EmptyWizardForm(1080, 760);
  CWSForm := InitCWSFormHandle;  CWSForm.SetTheme(CWS_THEME_SYSTEM);  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);  CWSForm.SetUseThemeBackground(True);  CWSForm.SetResizable(True);  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);  CWSForm.CreateForm(WizardForm.Handle);
  CWSNavigation := InitCWSNavigationView;  CWSNavigation.CreateNavigationView(CWSForm.Handle);  CWSNavigation.SetBounds(16, 32, 1048, 728);  CWSNavigation.SetPaneDisplayMode(CWS_NAV_PANE_LEFT);  CWSNavigation.SetPaneStyle(CWS_NAV_PANE_STYLE_WINUI);//  CWSNavigation.SetPaneStyle(CWS_NAV_PANE_STYLE_STORE);
  CWSNavigation.SetPaneTitle('Settings');  CWSNavigation.SetHeader('');  CWSNavigation.SetSearchPlaceholder('Find a setting');  CWSNavigation.SetShowSearchBox(True);  CWSNavigation.SetShowSettings(False);  CWSNavigation.SetShowBackButton(True);  CWSNavigation.SetShowPaneToggleButton(True);  CWSNavigation.SetShowContentBackground(True);  CWSNavigation.SetShowFooterSeparator(True);  CWSNavigation.SetAlwaysShowHeader(False);  CWSNavigation.SetAnimations(True);  CWSNavigation.AddMenuItem('Home', #$E80F, 'home');  CWSNavigation.AddMenuSeparator;  CWSNavigation.AddMenuHeader('Settings');  CWSNavigation.AddMenuItem('System', #$E770, 'system');  CWSNavigation.AddMenuItem('Network & internet', #$E701, 'network');  CWSNavigation.AddMenuItem('Personalization', #$E790, 'personalization');  CWSNavigation.AddMenuItem('Windows Update', #$E895, 'updates');  CWSNavigation.AddFooterItem('About', #$E946, 'about');
  CWSFrame := InitCWSFrame;  CWSFrame.CreateFrame(CWSNavigation.GetHandle);  CWSFrame.SetTransition(CWS_FRAME_TRANSITION_ENTRANCE);  CWSFrame.SetAnimations(True);  CWSFrame.SetOnNavigated(CreateCallback(@PageNavigated));
  CWSNavigation.SetSelectedIndex(0);
  CWSForm.Show;end;
procedure DeinitializeSetup;begin  ReleasePageControls;
  CWStudioBridgeShutDown;end;