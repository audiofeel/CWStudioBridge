
[Setup]
AppName=CWSBridge-DatePicker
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
  CWSDatePicker: ICWSDatePicker;
  CWSTitle: ICWSTextBlock;
  CWSSelectedCaption: ICWSTextBlock;
  CWSSelectedValue: ICWSTextBlock;
  CWSHelp: ICWSTextBlock;
  CWSClearButton: ICWSButton;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure UpdateSelectedDate;
begin
  if CWSDatePicker.GetHasDate then
    CWSSelectedValue.SetText(CWSDatePicker.GetDateText)
  else
    CWSSelectedValue.SetText('No date selected');
end;

procedure DatePickerChanged;
begin
  UpdateSelectedDate;
end;

procedure ClearDateClick;
begin
  CWSDatePicker.ClearDate;
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(640, 390);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_ACRYLIC);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSTitle := InitCWSTextBlock;
  CWSTitle.CreateTextBlock(CWSForm.Handle);
  CWSTitle.SetPosition(40, 30);
  CWSTitle.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSTitle.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSTitle.SetText('DatePicker');

  CWSDatePicker := InitCWSDatePicker;
  CWSDatePicker.CreateDatePicker(CWSForm.Handle);
  CWSDatePicker.SetAutoSize(False);
  CWSDatePicker.SetBounds(40, 105, 296, 64);
  CWSDatePicker.SetHeader('DatePicker');
  CWSDatePicker.SetPlaceholderText('Choose a date');
  CWSDatePicker.SetMinYear(1900);
  CWSDatePicker.SetMaxYear(2100);
  CWSDatePicker.SetMonthFormat(CWS_DATEPICKER_MONTH_FULL);

  CWSSelectedCaption := InitCWSTextBlock;
  CWSSelectedCaption.CreateTextBlock(CWSForm.Handle);
  CWSSelectedCaption.SetPosition(40, 205);
  CWSSelectedCaption.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSSelectedCaption.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSSelectedCaption.SetText('Selected date');

  CWSSelectedValue := InitCWSTextBlock;
  CWSSelectedValue.CreateTextBlock(CWSForm.Handle);
  CWSSelectedValue.SetBounds(40, 230, 400, 40);
  CWSSelectedValue.SetStyle(CWS_TEXTBLOCK_STYLE_BODY_LARGE);
  CWSSelectedValue.SetTextWrapping(CWS_TEXTBLOCK_WRAP);

  CWSClearButton := InitCWSButton;
  CWSClearButton.CreateButton(CWSForm.Handle);
  CWSClearButton.SetBounds(40, 295, 130, 36);
  CWSClearButton.SetText('Clear date');

  CWSHelp := InitCWSTextBlock;
  CWSHelp.CreateTextBlock(CWSForm.Handle);
  CWSHelp.SetBounds(200, 286, 390, 58);
  CWSHelp.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSHelp.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CWSHelp.SetText('Click the field to open the date flyout. The column order follows Windows regional settings. Select a value in each column and accept with the check mark.');

  CWSDatePicker.SetOnDateChanged( CreateCallback(@DatePickerChanged));
  CWSClearButton.SetOnClick(CreateCallback(@ClearDateClick));

  UpdateSelectedDate;
  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
