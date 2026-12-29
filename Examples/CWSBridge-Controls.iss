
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
  CWSCheckBox: ICWSCheckBox;
  CWSTriStateCheckBox: ICWSCheckBox;
  CWSRadioTypical: ICWSRadioButton;
  CWSRadioMinimal: ICWSRadioButton;
  CWSRadioCustom: ICWSRadioButton;
  CWSRadioButtons: ICWSRadioButtons;
  CWSToggleSwitch: ICWSToggleSwitch;
  CWSSlider: ICWSSlider;
  CWSTrendAccent: ICWSTrendLabel;
  CWSTrendNeutral: ICWSTrendLabel;
  CWSTrendSuccess: ICWSTrendLabel;
  CWSTrendCritical: ICWSTrendLabel;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure CheckBoxChange;
begin
  case CWSCheckBox.GetState of
    CWS_CHECK_STATE_CHECKED:
      CWSCheckBox.SetText('Create desktop shortcut: checked');
  else
    CWSCheckBox.SetText('Create desktop shortcut: unchecked');
  end;
end;

procedure TriStateCheckBoxChange;
begin
  case CWSTriStateCheckBox.GetState of
    CWS_CHECK_STATE_UNCHECKED:
      CWSTriStateCheckBox.SetText('Three-state option: unchecked');
    CWS_CHECK_STATE_CHECKED:
      CWSTriStateCheckBox.SetText('Three-state option: checked');
    CWS_CHECK_STATE_GRAYED:
      CWSTriStateCheckBox.SetText('Three-state option: indeterminate');
  end;
end;

procedure RadioButtonChanged;
begin
  if CWSRadioTypical.GetChecked then
    CWSRadioTypical.SetText('Typical installation (selected)')
  else
    CWSRadioTypical.SetText('Typical installation');

  if CWSRadioMinimal.GetChecked then
    CWSRadioMinimal.SetText('Minimal installation (selected)')
  else
    CWSRadioMinimal.SetText('Minimal installation');

  if CWSRadioCustom.GetChecked then
    CWSRadioCustom.SetText('Custom installation (selected)')
  else
    CWSRadioCustom.SetText('Custom installation');
end;

procedure RadioButtonsChanged;
begin
  case CWSRadioButtons.GetItemIndex of
    0: CWSRadioButtons.SetHeader('Color scheme: Light');
    1: CWSRadioButtons.SetHeader('Color scheme: Dark');
    2: CWSRadioButtons.SetHeader('Color scheme: System');
  else
    CWSRadioButtons.SetHeader('Color scheme');
  end;
end;

procedure ToggleSwitchChanged;
begin
  if CWSToggleSwitch.GetIsOn then
    CWSToggleSwitch.SetText('Automatic updates: enabled')
  else
    CWSToggleSwitch.SetText('Automatic updates: disabled');
end;

procedure SliderChanged;
begin
  CWSSlider.SetHeader('Volume: ' + FloatToStr(CWSSlider.GetValue));
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(580, 780);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA_ALT);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSCheckBox := InitCWSCheckBox;
  CWSCheckBox.CreateCheckBox(CWSForm.Handle);
  CWSCheckBox.SetAutoSize(False);
  CWSCheckBox.SetBounds(95, 125, 390, 32);
  CWSCheckBox.SetText('Create desktop shortcut: unchecked');
  CWSCheckBox.SetState(CWS_CHECK_STATE_UNCHECKED);
  CWSCheckBox.SetOnChange(CreateCallback(@CheckBoxChange));

  CWSTriStateCheckBox := InitCWSCheckBox;
  CWSTriStateCheckBox.CreateCheckBox(CWSForm.Handle);
  CWSTriStateCheckBox.SetAutoSize(False);
  CWSTriStateCheckBox.SetBounds(95, 190, 390, 32);
  CWSTriStateCheckBox.SetText('Three-state option: unchecked');
  CWSTriStateCheckBox.SetAllowGrayed(True);
  CWSTriStateCheckBox.SetState(CWS_CHECK_STATE_UNCHECKED);
  CWSTriStateCheckBox.SetOnChange(CreateCallback(@TriStateCheckBoxChange));

  { Radio buttons: one selection within the shared group. }
  CWSRadioTypical := InitCWSRadioButton;
  CWSRadioTypical.CreateRadioButton(CWSForm.Handle);
  CWSRadioTypical.SetAutoSize(False);
  CWSRadioTypical.SetBounds(95, 270, 390, 32);
  CWSRadioTypical.SetText('Typical installation');
  CWSRadioTypical.SetGroupName('InstallType');

  CWSRadioMinimal := InitCWSRadioButton;
  CWSRadioMinimal.CreateRadioButton(CWSForm.Handle);
  CWSRadioMinimal.SetAutoSize(False);
  CWSRadioMinimal.SetBounds(95, 310, 390, 32);
  CWSRadioMinimal.SetText('Minimal installation');
  CWSRadioMinimal.SetGroupName('InstallType');

  CWSRadioCustom := InitCWSRadioButton;
  CWSRadioCustom.CreateRadioButton(CWSForm.Handle);
  CWSRadioCustom.SetAutoSize(False);
  CWSRadioCustom.SetBounds(95, 350, 390, 32);
  CWSRadioCustom.SetText('Custom installation');
  CWSRadioCustom.SetGroupName('InstallType');

  CWSRadioTypical.SetChecked(True);
  CWSRadioTypical.SetOnChange(CreateCallback(@RadioButtonChanged));
  CWSRadioMinimal.SetOnChange(CreateCallback(@RadioButtonChanged));
  CWSRadioCustom.SetOnChange(CreateCallback(@RadioButtonChanged));

  CWSRadioButtons := InitCWSRadioButtons;
  CWSRadioButtons.CreateRadioButtons(CWSForm.Handle);
  CWSRadioButtons.SetAutoSize(True);
  CWSRadioButtons.SetPosition(95, 415);
  CWSRadioButtons.SetHeader('Color scheme');
  CWSRadioButtons.AddItem('Light');
  CWSRadioButtons.AddItem('Dark');
  CWSRadioButtons.AddItem('System');
  CWSRadioButtons.SetMaxColumns(2);
  CWSRadioButtons.SetItemIndex(0);
  CWSRadioButtons.SetOnChange(CreateCallback(@RadioButtonsChanged));

  CWSToggleSwitch := InitCWSToggleSwitch;
  CWSToggleSwitch.CreateToggleSwitch(CWSForm.Handle);
  CWSToggleSwitch.SetAutoSize(True);
  CWSToggleSwitch.SetPosition(95, 525);
  CWSToggleSwitch.SetText('Automatic updates: disabled');
  CWSToggleSwitch.SetOnText('Enabled');
  CWSToggleSwitch.SetOffText('Disabled');
  CWSToggleSwitch.SetIsOn(False);
  CWSToggleSwitch.SetOnChange(CreateCallback(@ToggleSwitchChanged));

  CWSSlider := InitCWSSlider;
  CWSSlider.CreateSlider(CWSForm.Handle);
  CWSSlider.SetAutoSize(True);
  CWSSlider.SetMinimum(0);
  CWSSlider.SetMaximum(100);
  CWSSlider.SetStepFrequency(5);
  CWSSlider.SetSmallChange(5);
  CWSSlider.SetLargeChange(10);
  CWSSlider.SetValue(40);
  CWSSlider.SetHeader('Volume: 40');
  CWSSlider.SetBounds(95, 610, 390, 55);
  CWSSlider.SetOnChange(CreateCallback(@SliderChanged));

  CWSTrendAccent := InitCWSTrendLabel;
  CWSTrendAccent.CreateTrendLabel(CWSForm.Handle);
  CWSTrendAccent.SetPosition(95, 700);
  CWSTrendAccent.SetText('Accent');
  CWSTrendAccent.SetSeverity(CWS_TREND_SEVERITY_ACCENT);
  CWSTrendAccent.SetCapsule(True);

  CWSTrendNeutral := InitCWSTrendLabel;
  CWSTrendNeutral.CreateTrendLabel(CWSForm.Handle);
  CWSTrendNeutral.SetPosition(190, 700);
  CWSTrendNeutral.SetText('Neutral');
  CWSTrendNeutral.SetSeverity(CWS_TREND_SEVERITY_NEUTRAL);
  CWSTrendNeutral.SetCapsule(True);

  CWSTrendSuccess := InitCWSTrendLabel;
  CWSTrendSuccess.CreateTrendLabel(CWSForm.Handle);
  CWSTrendSuccess.SetPosition(285, 700);
  CWSTrendSuccess.SetText('Success');
  CWSTrendSuccess.SetSeverity(CWS_TREND_SEVERITY_SUCCESS);
  CWSTrendSuccess.SetCapsule(True);

  CWSTrendCritical := InitCWSTrendLabel;
  CWSTrendCritical.CreateTrendLabel(CWSForm.Handle);
  CWSTrendCritical.SetPosition(380, 700);
  CWSTrendCritical.SetText('Critical');
  CWSTrendCritical.SetSeverity(CWS_TREND_SEVERITY_CRITICAL);
  CWSTrendCritical.SetCapsule(True);

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
