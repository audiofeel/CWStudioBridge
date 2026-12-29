
[Setup]
AppName=CWSBridge-SettingsExpander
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
  CWSSettingsExpander: ICWSSettingsExpander;
  CWSWifiRow: TFmxObject;
  CWSMeteredRow: TFmxObject;
  CWSProxyRow: TFmxObject;
  CWSToggleWifi: ICWSToggleSwitch;
  CWSToggleMetered: ICWSToggleSwitch;
  CWSButtonProxy: ICWSButton;
  CWSHeader: ICWSTextBlock;
  CWSStatus: ICWSTextBlock;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure WifiChanged;
begin
  if CWSToggleWifi.GetIsOn then
    CWSStatus.SetText('Wi-Fi is enabled.')
  else
    CWSStatus.SetText('Wi-Fi is disabled.');
end;

procedure MeteredChanged;
begin
  if CWSToggleMetered.GetIsOn then
    CWSStatus.SetText('Metered connection is enabled.')
  else
    CWSStatus.SetText('Metered connection is disabled.');
end;

procedure ProxyClick;
begin
  CWSStatus.SetText('Proxy settings action clicked.');
end;

procedure SettingsExpandedChanged;
begin
  if CWSSettingsExpander.GetIsExpanded then
    CWSStatus.SetText('Additional network settings are visible.')
  else
    CWSStatus.SetText('Additional network settings are hidden.');
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(760, 500);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_SYSTEM);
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
  CWSHeader.SetText('Settings expander');

  CWSSettingsExpander := InitCWSSettingsExpander;
  CWSSettingsExpander.CreateSettingsExpander(CWSForm.Handle);
  CWSSettingsExpander.SetBounds(42, 100, 676, 70);
  CWSSettingsExpander.SetHeader('Network & internet');
  CWSSettingsExpander.SetDescription('Manage wireless, data usage and proxy settings.');
  CWSSettingsExpander.SetIconGlyph(#$E774);
  CWSSettingsExpander.SetAnimations(True);
  CWSSettingsExpander.SetOnExpandedChanged(CreateCallback(@SettingsExpandedChanged));

  CWSWifiRow := CWSSettingsExpander.AddItem('Wi-Fi', 'Connect to available wireless networks.');
  CWSToggleWifi := InitCWSToggleSwitch;
  CWSToggleWifi.CreateToggleSwitch(CWSWifiRow);
  CWSToggleWifi.SetBounds(0, 0, 148, 32);
  CWSToggleWifi.SetText('Wi-Fi');
  CWSToggleWifi.SetIsOn(True);
  CWSToggleWifi.SetOnChange(CreateCallback(@WifiChanged));

  CWSMeteredRow := CWSSettingsExpander.AddItem('Metered connection', 'Reduce background data usage.');
  CWSToggleMetered := InitCWSToggleSwitch;
  CWSToggleMetered.CreateToggleSwitch(CWSMeteredRow);
  CWSToggleMetered.SetBounds(0, 0, 148, 32);
  CWSToggleMetered.SetText('Limit data');
  CWSToggleMetered.SetIsOn(False);
  CWSToggleMetered.SetOnChange(CreateCallback(@MeteredChanged));

  CWSProxyRow := CWSSettingsExpander.AddItem('Proxy', 'Configure a proxy server for this device.');
  CWSButtonProxy := InitCWSButton;
  CWSButtonProxy.CreateButton(CWSProxyRow);
  CWSButtonProxy.SetBounds(0, 0, 112, 32);
  CWSButtonProxy.SetText('Edit');
  CWSButtonProxy.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSButtonProxy.SetOnClick(CreateCallback(@ProxyClick));

  CWSStatus := InitCWSTextBlock;
  CWSStatus.CreateTextBlock(CWSForm.Handle);
  CWSStatus.SetBounds(42, 390, 676, 28);
  CWSStatus.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSStatus.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSStatus.SetText('Click the expander header to view the settings rows.');

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
