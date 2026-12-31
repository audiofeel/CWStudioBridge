
[Setup]
AppName=CWSBridge-Controls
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

  { CheckBox }
  CWSCheckShortcut: ICWSCheckBox;
  CWSCheckLanguage: ICWSCheckBox;
  CWSCheckHardware: ICWSCheckBox;

  { RadioButton group }
  CWSRadioTypical: ICWSRadioButton;
  CWSRadioMinimal: ICWSRadioButton;
  CWSRadioCustom: ICWSRadioButton;

  { RadioButtons collection }
  CWSRadioPreset: ICWSRadioButtons;

  { ToggleSwitch }
  CWSToggleUpdates: ICWSToggleSwitch;
  CWSToggleMetered: ICWSToggleSwitch;

  { Slider }
  CWSSliderBandwidth: ICWSSlider;
  CWSSliderCompression: ICWSSlider;

  { TrendLabel section headings and live status }
  CWSHeadingOptions: ICWSTrendLabel;
  CWSHeadingPreset: ICWSTrendLabel;
  CWSHeadingInstallType: ICWSTrendLabel;
  CWSHeadingTuning: ICWSTrendLabel;
  CWSStatusShortcut: ICWSTrendLabel;
  CWSStatusLanguage: ICWSTrendLabel;
  CWSStatusProfile: ICWSTrendLabel;
  CWSStatusPreset: ICWSTrendLabel;
  CWSStatusUpdates: ICWSTrendLabel;
  CWSStatusMetered: ICWSTrendLabel;
  CWSStatusBandwidth: ICWSTrendLabel;
  CWSStatusCompression: ICWSTrendLabel;

  { TrendLabel severity samples }
  CWSTrendAccent: ICWSTrendLabel;
  CWSTrendNeutral: ICWSTrendLabel;
  CWSTrendInformational: ICWSTrendLabel;
  CWSTrendSuccess: ICWSTrendLabel;
  CWSTrendCaution: ICWSTrendLabel;
  CWSTrendCritical: ICWSTrendLabel;

  { Icons applied through ICWSIcon }
  CWSIconSuccess: ICWSIcon;
  CWSIconCaution: ICWSIcon;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure CheckShortcutChanged;
begin
  if CWSCheckShortcut.GetChecked then
  begin
    CWSStatusShortcut.SetText('Desktop shortcut: enabled');
    CWSStatusShortcut.SetSeverity(CWS_TREND_SEVERITY_SUCCESS);
  end
  else
  begin
    CWSStatusShortcut.SetText('Desktop shortcut: disabled');
    CWSStatusShortcut.SetSeverity(CWS_TREND_SEVERITY_NEUTRAL);
  end;
end;

procedure CheckLanguageChanged;
begin
  case CWSCheckLanguage.GetState of
    CWS_CHECK_STATE_UNCHECKED:
      begin
        CWSStatusLanguage.SetText('Language pack: excluded');
        CWSStatusLanguage.SetSeverity(CWS_TREND_SEVERITY_NEUTRAL);
      end;
    CWS_CHECK_STATE_CHECKED:
      begin
        CWSStatusLanguage.SetText('Language pack: installed');
        CWSStatusLanguage.SetSeverity(CWS_TREND_SEVERITY_SUCCESS);
      end;
    CWS_CHECK_STATE_GRAYED:
      begin
        CWSStatusLanguage.SetText('Language pack: inherited');
        CWSStatusLanguage.SetSeverity(CWS_TREND_SEVERITY_INFORMATIONAL);
      end;
  end;
end;

procedure RadioButtonChanged;
begin
  if CWSRadioTypical.GetChecked then
    CWSStatusProfile.SetText('Install profile: Typical')
  else if CWSRadioMinimal.GetChecked then
    CWSStatusProfile.SetText('Install profile: Minimal')
  else if CWSRadioCustom.GetChecked then
    CWSStatusProfile.SetText('Install profile: Custom');
end;

procedure RadioPresetChanged;
begin
  case CWSRadioPreset.GetItemIndex of
    0:
      begin
        CWSRadioPreset.SetHeader('Component preset: Full');
        CWSStatusPreset.SetText('Preset: Full');
      end;
    1:
      begin
        CWSRadioPreset.SetHeader('Component preset: Standard');
        CWSStatusPreset.SetText('Preset: Standard');
      end;
    2:
      begin
        CWSRadioPreset.SetHeader('Component preset: Minimal');
        CWSStatusPreset.SetText('Preset: Minimal');
      end;
  else
    begin
      CWSRadioPreset.SetHeader('Component preset');
      CWSStatusPreset.SetText('Preset: not selected');
    end;
  end;
end;

procedure ToggleUpdatesChanged;
begin
  if CWSToggleUpdates.GetIsOn then
  begin
    CWSStatusUpdates.SetText('Automatic updates: on');
    CWSStatusUpdates.SetSeverity(CWS_TREND_SEVERITY_SUCCESS);
  end
  else
  begin
    CWSStatusUpdates.SetText('Automatic updates: off');
    CWSStatusUpdates.SetSeverity(CWS_TREND_SEVERITY_NEUTRAL);
  end;
end;

procedure ToggleMeteredChanged;
begin
  if CWSToggleMetered.GetIsOn then
  begin
    CWSStatusMetered.SetText('Metered network: allowed');
    CWSStatusMetered.SetSeverity(CWS_TREND_SEVERITY_CAUTION);
  end
  else
  begin
    CWSStatusMetered.SetText('Metered network: blocked');
    CWSStatusMetered.SetSeverity(CWS_TREND_SEVERITY_SUCCESS);
  end;
end;

procedure BandwidthChanged;
var
  ValueText: String;
begin
  ValueText := FloatToStr(CWSSliderBandwidth.GetValue);
  CWSSliderBandwidth.SetHeader('Download bandwidth limit: ' + ValueText + ' %');
  CWSStatusBandwidth.SetText('Bandwidth: ' + ValueText + ' %');
end;

procedure CompressionChanged;
var
  ValueText: String;
begin
  ValueText := FloatToStr(CWSSliderCompression.GetValue);
  CWSSliderCompression.SetHeader('Compression level: ' + ValueText);
  CWSStatusCompression.SetText('Compression: ' + ValueText);
end;

procedure CreateTrendLabel(var ALabel: ICWSTrendLabel; const AText: String; ASeverity: Integer; X, Y: Single; ACapsule: Boolean);
begin
  ALabel := InitCWSTrendLabel;
  ALabel.CreateTrendLabel(CWSForm.Handle);
  ALabel.SetText(AText);
  ALabel.SetSeverity(ASeverity);
  ALabel.SetCapsule(ACapsule);
  ALabel.SetAutoSize(True);
  ALabel.SetPaddingHorz(10);
  ALabel.SetPaddingVert(4);
  ALabel.SetFontSize(12);
  ALabel.SetPosition(X, Y);
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(1080, 790);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  { TrendLabel headings }
  CreateTrendLabel(CWSHeadingOptions, 'INSTALL OPTIONS', CWS_TREND_SEVERITY_NEUTRAL, 42, 48, False);
  CreateTrendLabel(CWSHeadingPreset, 'PRESET AND PREFERENCES', CWS_TREND_SEVERITY_NEUTRAL, 400, 48, False);
  CreateTrendLabel(CWSHeadingInstallType, 'INSTALL TYPE', CWS_TREND_SEVERITY_NEUTRAL, 42, 245, False);
  CreateTrendLabel(CWSHeadingTuning, 'TUNING', CWS_TREND_SEVERITY_NEUTRAL, 800, 48, False);

  { Live status labels }
  CreateTrendLabel(CWSStatusShortcut, 'Desktop shortcut: enabled', CWS_TREND_SEVERITY_SUCCESS, 42, 555, True);
  CreateTrendLabel(CWSStatusLanguage, 'Language pack: inherited', CWS_TREND_SEVERITY_INFORMATIONAL, 42, 592, True);
  CreateTrendLabel(CWSStatusProfile, 'Install profile: Typical', CWS_TREND_SEVERITY_ACCENT, 42, 629, True);

  CreateTrendLabel(CWSStatusPreset, 'Preset: Full', CWS_TREND_SEVERITY_ACCENT, 400, 555, True);
  CreateTrendLabel(CWSStatusUpdates, 'Automatic updates: on', CWS_TREND_SEVERITY_SUCCESS, 400, 592, True);
  CreateTrendLabel(CWSStatusMetered, 'Metered network: blocked', CWS_TREND_SEVERITY_SUCCESS, 400, 629, True);

  CreateTrendLabel(CWSStatusBandwidth, 'Bandwidth: 65 %', CWS_TREND_SEVERITY_INFORMATIONAL, 800, 555, True);
  CreateTrendLabel(CWSStatusCompression, 'Compression: 6', CWS_TREND_SEVERITY_INFORMATIONAL, 800, 592, True);

  { CheckBox: normal Boolean state, three-state mode and disabled appearance. }
  CWSCheckShortcut := InitCWSCheckBox;
  CWSCheckShortcut.CreateCheckBox(CWSForm.Handle);
  CWSCheckShortcut.SetAutoSize(False);
  CWSCheckShortcut.SetBounds(48, 100, 310, 34);
  CWSCheckShortcut.SetText('Create desktop shortcut');
  CWSCheckShortcut.SetChecked(True);
  CWSCheckShortcut.SetAccentColor($FF00B7C3);
  CWSCheckShortcut.SetTextColor($FFF2F2F2);
  CWSCheckShortcut.SetAnimations(True);
  CWSCheckShortcut.SetOnChange(CreateCallback(@CheckShortcutChanged));

  CWSCheckLanguage := InitCWSCheckBox;
  CWSCheckLanguage.CreateCheckBox(CWSForm.Handle);
  CWSCheckLanguage.SetAutoSize(False);
  CWSCheckLanguage.SetBounds(48, 145, 310, 34);
  CWSCheckLanguage.SetText('Install optional language pack');
  CWSCheckLanguage.SetAllowGrayed(True);
  CWSCheckLanguage.SetState(CWS_CHECK_STATE_GRAYED);
  CWSCheckLanguage.SetAccentColor($FF00B7C3);
  CWSCheckLanguage.SetTextColor($FFF2F2F2);
  CWSCheckLanguage.SetAnimations(True);
  CWSCheckLanguage.SetOnChange(CreateCallback(@CheckLanguageChanged));

  CWSCheckHardware := InitCWSCheckBox;
  CWSCheckHardware.CreateCheckBox(CWSForm.Handle);
  CWSCheckHardware.SetAutoSize(False);
  CWSCheckHardware.SetPosition(48, 190);
  CWSCheckHardware.SetSize(310, 34);
  CWSCheckHardware.SetText('Hardware acceleration (unavailable)');
  CWSCheckHardware.SetChecked(False);
  CWSCheckHardware.SetTextColor($FF929292);
  CWSCheckHardware.SetEnabled(False);

  { RadioButton: three individual controls sharing one named group. }
  CWSRadioTypical := InitCWSRadioButton;
  CWSRadioTypical.CreateRadioButton(CWSForm.Handle);
  CWSRadioTypical.SetAutoSize(False);
  CWSRadioTypical.SetBounds(48, 285, 310, 32);
  CWSRadioTypical.SetText('Typical installation');
  CWSRadioTypical.SetGroupName('ControlsDemoInstallProfile');
  CWSRadioTypical.SetAccentColor($FF00B7C3);
  CWSRadioTypical.SetTextColor($FFF2F2F2);
  CWSRadioTypical.SetAnimations(True);

  CWSRadioMinimal := InitCWSRadioButton;
  CWSRadioMinimal.CreateRadioButton(CWSForm.Handle);
  CWSRadioMinimal.SetAutoSize(False);
  CWSRadioMinimal.SetBounds(48, 326, 310, 32);
  CWSRadioMinimal.SetText('Minimal installation');
  CWSRadioMinimal.SetGroupName('ControlsDemoInstallProfile');
  CWSRadioMinimal.SetAccentColor($FF00B7C3);
  CWSRadioMinimal.SetTextColor($FFF2F2F2);
  CWSRadioMinimal.SetAnimations(True);

  CWSRadioCustom := InitCWSRadioButton;
  CWSRadioCustom.CreateRadioButton(CWSForm.Handle);
  CWSRadioCustom.SetAutoSize(False);
  CWSRadioCustom.SetBounds(48, 367, 310, 32);
  CWSRadioCustom.SetText('Custom installation');
  CWSRadioCustom.SetGroupName('ControlsDemoInstallProfile');
  CWSRadioCustom.SetAccentColor($FF00B7C3);
  CWSRadioCustom.SetTextColor($FFF2F2F2);
  CWSRadioCustom.SetAnimations(True);

  CWSRadioTypical.SetChecked(True);
  CWSRadioTypical.SetOnChange(CreateCallback(@RadioButtonChanged));
  CWSRadioMinimal.SetOnChange(CreateCallback(@RadioButtonChanged));
  CWSRadioCustom.SetOnChange(CreateCallback(@RadioButtonChanged));

  { RadioButtons: collection-style group with a header and multiple columns. }
  CWSRadioPreset := InitCWSRadioButtons;
  CWSRadioPreset.CreateRadioButtons(CWSForm.Handle);
  CWSRadioPreset.SetAutoSize(False);
  CWSRadioPreset.SetPosition(400, 92);
  CWSRadioPreset.SetSize(330, 132);
  CWSRadioPreset.SetHeader('Component preset: Full');
  CWSRadioPreset.AddItem('Full');
  CWSRadioPreset.AddItem('Standard');
  CWSRadioPreset.AddItem('Minimal');
  CWSRadioPreset.SetMaxColumns(2);
  CWSRadioPreset.SetItemIndex(0);
  CWSRadioPreset.SetTextColor($FFF2F2F2);
  CWSRadioPreset.SetAccentColor($FF00B7C3);
  CWSRadioPreset.SetAnimations(True);
  CWSRadioPreset.SetOnChange(CreateCallback(@RadioPresetChanged));

  { ToggleSwitch: standard and compact right-aligned styles. }
  CWSToggleUpdates := InitCWSToggleSwitch;
  CWSToggleUpdates.CreateToggleSwitch(CWSForm.Handle);
  CWSToggleUpdates.SetAutoSize(False);
  CWSToggleUpdates.SetBounds(400, 260, 330, 55);
  CWSToggleUpdates.SetText('Automatic updates');
  CWSToggleUpdates.SetOnText('Enabled');
  CWSToggleUpdates.SetOffText('Disabled');
  CWSToggleUpdates.SetAccentColor($FF00B7C3);
  CWSToggleUpdates.SetTextColor($FFF2F2F2);
  CWSToggleUpdates.SetAnimations(True);
  CWSToggleUpdates.SetIsOn(True);
  CWSToggleUpdates.SetOnChange(CreateCallback(@ToggleUpdatesChanged));

  CWSToggleMetered := InitCWSToggleSwitch;
  CWSToggleMetered.CreateToggleSwitch(CWSForm.Handle);
  CWSToggleMetered.SetAutoSize(False);
  CWSToggleMetered.SetRightAlignedCompact(True);
  CWSToggleMetered.SetBounds(400, 335, 330, 36);
  CWSToggleMetered.SetText('Metered network');
  CWSToggleMetered.SetOnText('Allow');
  CWSToggleMetered.SetOffText('Block');
  CWSToggleMetered.SetAccentColor($FF00B7C3);
  CWSToggleMetered.SetTextColor($FFF2F2F2);
  CWSToggleMetered.SetAnimations(True);
  CWSToggleMetered.SetIsOn(False);
  CWSToggleMetered.SetOnChange(CreateCallback(@ToggleMeteredChanged));

  { Slider: horizontal bandwidth control with step snapping and tick marks. }
  CWSSliderBandwidth := InitCWSSlider;
  CWSSliderBandwidth.CreateSlider(CWSForm.Handle);
  CWSSliderBandwidth.SetAutoSize(False);
  CWSSliderBandwidth.SetOrientation(CWS_SLIDER_ORIENTATION_HORIZONTAL);
  CWSSliderBandwidth.SetMinimum(0);
  CWSSliderBandwidth.SetMaximum(100);
  CWSSliderBandwidth.SetStepFrequency(5);
  CWSSliderBandwidth.SetSmallChange(5);
  CWSSliderBandwidth.SetLargeChange(20);
  CWSSliderBandwidth.SetTickFrequency(10);
  CWSSliderBandwidth.SetTickPlacement(CWS_SLIDER_TICK_BOTTOM_RIGHT);
  CWSSliderBandwidth.SetSnapsTo(CWS_SLIDER_SNAPS_STEP_VALUES);
  CWSSliderBandwidth.SetAccentColor($FF00B7C3);
  CWSSliderBandwidth.SetTextColor($FFF2F2F2);
  CWSSliderBandwidth.SetAnimations(True);
  CWSSliderBandwidth.SetValue(65);
  CWSSliderBandwidth.SetHeader('Download bandwidth limit: 65 %');
  CWSSliderBandwidth.SetBounds(400, 425, 330, 100);
  CWSSliderBandwidth.SetOnChange(CreateCallback(@BandwidthChanged));

  { Slider: vertical orientation, larger keyboard increment, tick snapping. }
  CWSSliderCompression := InitCWSSlider;
  CWSSliderCompression.CreateSlider(CWSForm.Handle);
  CWSSliderCompression.SetAutoSize(False);
  CWSSliderCompression.SetOrientation(CWS_SLIDER_ORIENTATION_VERTICAL);
  CWSSliderCompression.SetMinimum(0);
  CWSSliderCompression.SetMaximum(10);
  CWSSliderCompression.SetStepFrequency(1);
  CWSSliderCompression.SetSmallChange(1);
  CWSSliderCompression.SetLargeChange(2);
  CWSSliderCompression.SetTickFrequency(2);
  CWSSliderCompression.SetTickPlacement(CWS_SLIDER_TICK_OUTSIDE);
  CWSSliderCompression.SetSnapsTo(CWS_SLIDER_SNAPS_TICKS);
  CWSSliderCompression.SetIsDirectionReversed(True);
  CWSSliderCompression.SetAccentColor($FF00B7C3);
  CWSSliderCompression.SetTextColor($FFF2F2F2);
  CWSSliderCompression.SetAnimations(True);
  CWSSliderCompression.SetValue(6);
  CWSSliderCompression.SetHeader('Compression level: 6');
  CWSSliderCompression.SetPosition(825, 125);
  CWSSliderCompression.SetSize(150, 380);
  CWSSliderCompression.SetOnChange(CreateCallback(@CompressionChanged));

  { TrendLabel: all six severity palettes and customizable appearance. }
  CreateTrendLabel(CWSTrendAccent, 'Accent', CWS_TREND_SEVERITY_ACCENT, 42, 675, True);
  CWSTrendAccent.SetFillColor($FF176B73);
  CWSTrendAccent.SetTextColor($FFFFFFFF);

  CreateTrendLabel(CWSTrendNeutral, 'Neutral', CWS_TREND_SEVERITY_NEUTRAL, 400, 675, False);
  CWSTrendNeutral.SetAutoSize(False);
  CWSTrendNeutral.SetSize(115, 28);
  CWSTrendNeutral.SetBorderColor($FF617985);
  CWSTrendNeutral.SetBorderWidth(1.5);

  CreateTrendLabel(CWSTrendInformational, 'Informational', CWS_TREND_SEVERITY_INFORMATIONAL, 760, 675, True);

  CreateTrendLabel(CWSTrendSuccess, 'Success', CWS_TREND_SEVERITY_SUCCESS, 42, 720, True);
  CWSTrendSuccess.SetLeftIconColor($FF107C10);
  CWSIconSuccess := InitCWSIcon;
  CWSIconSuccess.SetGlyph(#$E73E);
  CWSIconSuccess.ApplyToTrendLabelLeftIcon(CWSTrendSuccess);

  CreateTrendLabel(CWSTrendCaution, 'Caution', CWS_TREND_SEVERITY_CAUTION, 400, 720, True);
  CWSTrendCaution.SetRightIconColor($FFD98200);
  CWSIconCaution := InitCWSIcon;
  CWSIconCaution.SetGlyph(#$E7BA);
  CWSIconCaution.ApplyToTrendLabelRightIcon(CWSTrendCaution);

  CreateTrendLabel(CWSTrendCritical, 'Critical', CWS_TREND_SEVERITY_CRITICAL, 760, 720, True);

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
