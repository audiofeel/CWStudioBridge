
[Setup]
AppName=CWSBridge-SettingsCard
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
  CWSCardNotifications: ICWSSettingsCard;
  CWSCardDefaults: ICWSSettingsCard;
  CWSCardAdvanced: ICWSSettingsCard;
  CWSToggleNotifications: ICWSToggleSwitch;
  CWSButtonChooseApps: ICWSButton;
  CWSHeader: ICWSTextBlock;
  CWSStatus: ICWSTextBlock;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure NotificationsChanged;
begin
  if CWSToggleNotifications.GetIsOn then
    CWSStatus.SetText('Notifications are enabled.')
  else
    CWSStatus.SetText('Notifications are disabled.');
end;

procedure ChooseAppsClick;
begin
  CWSStatus.SetText('Choose apps button clicked.');
end;

procedure AdvancedCardClick;
begin
  CWSStatus.SetText('Advanced settings card clicked.');
end;

procedure InitializeWizard;
var
  CardY: Integer;
begin
  EmptyWizardForm(760, 500);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSHeader := InitCWSTextBlock;
  CWSHeader.CreateTextBlock(CWSForm.Handle);
  CWSHeader.SetBounds(42, 38, 676, 36);
  CWSHeader.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSHeader.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHeader.SetText('Settings cards');

  CardY := 100;

  CWSCardNotifications := InitCWSSettingsCard;
  CWSCardNotifications.CreateSettingsCard(CWSForm.Handle);
  CWSCardNotifications.SetBounds(42, CardY, 676, 68);
  CWSCardNotifications.SetHeader('App notifications');
  CWSCardNotifications.SetDescription('Allow this app to show notification banners.');
  CWSCardNotifications.SetIconGlyph(#$E713);
  CWSCardNotifications.SetAutoSize(True);

  CWSToggleNotifications := InitCWSToggleSwitch;
  CWSToggleNotifications.CreateToggleSwitch(CWSCardNotifications.GetHandle);
  CWSToggleNotifications.SetBounds(0, 0, 148, 32);
  CWSToggleNotifications.SetText('Show banners');
  CWSToggleNotifications.SetIsOn(True);
  CWSToggleNotifications.SetOnChange(CreateCallback(@NotificationsChanged));

  CardY := CardY + Round(CWSCardNotifications.GetDesiredHeight) + 8;

  CWSCardDefaults := InitCWSSettingsCard;
  CWSCardDefaults.CreateSettingsCard(CWSForm.Handle);
  CWSCardDefaults.SetBounds(42, CardY, 676, 68);
  CWSCardDefaults.SetHeader('Default applications');
  CWSCardDefaults.SetDescription('Choose which applications open supported file types.');
  CWSCardDefaults.SetIconGlyph(#$E8D7);
  CWSCardDefaults.SetAutoSize(True);

  CWSButtonChooseApps := InitCWSButton;
  CWSButtonChooseApps.CreateButton(CWSCardDefaults.GetHandle);
  CWSButtonChooseApps.SetBounds(0, 0, 132, 32);
  CWSButtonChooseApps.SetText('Choose apps');
  CWSButtonChooseApps.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSButtonChooseApps.SetOnClick(CreateCallback(@ChooseAppsClick));

  CardY := CardY + Round(CWSCardDefaults.GetDesiredHeight) + 8;

  CWSCardAdvanced := InitCWSSettingsCard;
  CWSCardAdvanced.CreateSettingsCard(CWSForm.Handle);
  CWSCardAdvanced.SetBounds(42, CardY, 676, 68);
  CWSCardAdvanced.SetHeader('Advanced settings');
  CWSCardAdvanced.SetDescription('Open additional configuration for this application.');
  CWSCardAdvanced.SetIconGlyph(#$E713);
  CWSCardAdvanced.SetIsClickEnabled(True);
  CWSCardAdvanced.SetActionIconVisible(True);
  CWSCardAdvanced.SetAutoSize(True);
  CWSCardAdvanced.SetOnClick(CreateCallback(@AdvancedCardClick));

  CardY := CardY + Round(CWSCardAdvanced.GetDesiredHeight) + 18;

  CWSStatus := InitCWSTextBlock;
  CWSStatus.CreateTextBlock(CWSForm.Handle);
  CWSStatus.SetBounds(42, CardY, 676, 30);
  CWSStatus.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSStatus.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSStatus.SetText('Change the toggle or activate a card action.');

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
