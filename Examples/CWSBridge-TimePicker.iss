
[Setup]
AppName=CWSBridge-TimePicker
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
  CWSTitle: ICWSTextBlock;
  CWS12HourPicker: ICWSTimePicker;
  CWS24HourPicker: ICWSTimePicker;
  CWS12HourValue: ICWSTextBlock;
  CWS24HourValue: ICWSTextBlock;
  CWSHelp: ICWSTextBlock;
  CWSClear12Button: ICWSButton;
  CWSClear24Button: ICWSButton;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure Update12HourValue;
begin
  if CWS12HourPicker.GetHasTime then
    CWS12HourValue.SetText(CWS12HourPicker.GetTimeText)
  else
    CWS12HourValue.SetText('No time selected');
end;

procedure Update24HourValue;
begin
  if CWS24HourPicker.GetHasTime then
    CWS24HourValue.SetText(CWS24HourPicker.GetTimeText)
  else
    CWS24HourValue.SetText('No time selected');
end;

procedure Time12HourChanged;
begin
  Update12HourValue;
end;

procedure Time24HourChanged;
begin
  Update24HourValue;
end;

procedure Clear12HourClick;
begin
  CWS12HourPicker.ClearTime;
end;

procedure Clear24HourClick;
begin
  CWS24HourPicker.ClearTime;
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(650, 420);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_SYSTEM);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA_ALT);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSTitle := InitCWSTextBlock;
  CWSTitle.CreateTextBlock(CWSForm.Handle);
  CWSTitle.SetPosition(40, 30);
  CWSTitle.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSTitle.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSTitle.SetText('TimePicker');

  CWS12HourPicker := InitCWSTimePicker;
  CWS12HourPicker.CreateTimePicker(CWSForm.Handle);
  CWS12HourPicker.SetAutoSize(False);
  CWS12HourPicker.SetBounds(40, 105, 242, 64);
  CWS12HourPicker.SetHeader('12-hour clock');
  CWS12HourPicker.SetClockIdentifier(CWS_TIMEPICKER_CLOCK_12_HOUR);
  CWS12HourPicker.SetMinuteIncrement(1);

  CWS24HourPicker := InitCWSTimePicker;
  CWS24HourPicker.CreateTimePicker(CWSForm.Handle);
  CWS24HourPicker.SetAutoSize(False);
  CWS24HourPicker.SetBounds(350, 105, 242, 64);
  CWS24HourPicker.SetHeader('24-hour clock');
  CWS24HourPicker.SetClockIdentifier(CWS_TIMEPICKER_CLOCK_24_HOUR);
  CWS24HourPicker.SetMinuteIncrement(5);

  CWS12HourValue := InitCWSTextBlock;
  CWS12HourValue.CreateTextBlock(CWSForm.Handle);
  CWS12HourValue.SetBounds(40, 205, 242, 38);
  CWS12HourValue.SetStyle(CWS_TEXTBLOCK_STYLE_BODY_LARGE);
  CWS12HourValue.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);

  CWS24HourValue := InitCWSTextBlock;
  CWS24HourValue.CreateTextBlock(CWSForm.Handle);
  CWS24HourValue.SetBounds(350, 205, 242, 38);
  CWS24HourValue.SetStyle(CWS_TEXTBLOCK_STYLE_BODY_LARGE);
  CWS24HourValue.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);

  CWSClear12Button := InitCWSButton;
  CWSClear12Button.CreateButton(CWSForm.Handle);
  CWSClear12Button.SetBounds(40, 255, 120, 36);
  CWSClear12Button.SetText('Clear time');

  CWSClear24Button := InitCWSButton;
  CWSClear24Button.CreateButton(CWSForm.Handle);
  CWSClear24Button.SetBounds(350, 255, 120, 36);
  CWSClear24Button.SetText('Clear time');

  CWSHelp := InitCWSTextBlock;
  CWSHelp.CreateTextBlock(CWSForm.Handle);
  CWSHelp.SetBounds(40, 325, 550, 55);
  CWSHelp.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSHelp.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CWSHelp.SetText('The 12-hour picker shows AM/PM. The 24-hour picker uses a 5-minute step. Choose the hour and minute, then accept with the check mark.');

  CWS12HourPicker.SetOnTimeChanged(CreateCallback(@Time12HourChanged));
  CWS24HourPicker.SetOnTimeChanged(CreateCallback(@Time24HourChanged));
  CWSClear12Button.SetOnClick(CreateCallback(@Clear12HourClick));
  CWSClear24Button.SetOnClick(CreateCallback(@Clear24HourClick));

  Update12HourValue;
  Update24HourValue;
  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
