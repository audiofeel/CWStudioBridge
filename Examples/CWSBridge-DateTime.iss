
[Setup]
AppName=CWSBridge-DateTime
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
  CWSCalendarView: ICWSCalendarView;
  CWSCalendarDatePicker: ICWSCalendarDatePicker;
  CWSTitle: ICWSTextBlock;
  CWSSelectedCaption: ICWSTextBlock;
  CWSSelectedValue: ICWSTextBlock;
  CWSDisplayCaption: ICWSTextBlock;
  CWSDisplayValue: ICWSTextBlock;
  CWSHelp: ICWSTextBlock;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure UpdateSelectedDate;
var
  S: String;
begin
  S := CWSCalendarView.GetSelectedDateText;
  if S = '' then
    CWSSelectedValue.SetText('No date selected')
  else
    CWSSelectedValue.SetText(S);
end;

procedure UpdateDisplayDate;
begin
  CWSDisplayValue.SetText(CWSCalendarView.GetDisplayDateText);
end;

procedure CalendarSelectedDateChanged;
var
  D: Extended;
begin
  UpdateSelectedDate;
  D := CWSCalendarView.GetSelectedDate;
  if CWSCalendarDatePicker.GetDate <> D then
    CWSCalendarDatePicker.SetDate(D);
end;

procedure CalendarDatePickerChanged;
var
  D: Extended;
begin
  D := CWSCalendarDatePicker.GetDate;
  CWSCalendarView.SetSelectedDate(D);
  UpdateSelectedDate;
end;

procedure CalendarDisplayDateChanged;
begin
  UpdateDisplayDate;
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(740, 500);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSTitle := InitCWSTextBlock;
  CWSTitle.CreateTextBlock(CWSForm.Handle);
  CWSTitle.SetPosition(40, 30);
  CWSTitle.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSTitle.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSTitle.SetText('CalendarView');

  CWSCalendarView := InitCWSCalendarView;
  CWSCalendarView.CreateCalendarView(CWSForm.Handle);
  CWSCalendarView.SetPosition(40, 90);
  CWSCalendarView.SetSelectionMode(CWS_CALENDAR_SELECTION_SINGLE);
  CWSCalendarView.SetFirstDayOfWeek(CWS_CALENDAR_FIRST_DAY_SYSTEM);
  CWSCalendarView.SetAnimate(True);

  CWSCalendarDatePicker := InitCWSCalendarDatePicker;
  CWSCalendarDatePicker.CreateCalendarDatePicker(CWSForm.Handle);
  CWSCalendarDatePicker.SetHeader('CalendarDatePicker');
  CWSCalendarDatePicker.SetPlaceholderText('Choose a date');
  CWSCalendarDatePicker.SetDateFormat('dddd, dd mmmm yyyy');
  CWSCalendarDatePicker.SetFirstDayOfWeek(CWS_CALENDAR_FIRST_DAY_SYSTEM);
  CWSCalendarDatePicker.SetBounds(390, 90, 300, 60);

  CWSSelectedCaption := InitCWSTextBlock;
  CWSSelectedCaption.CreateTextBlock(CWSForm.Handle);
  CWSSelectedCaption.SetPosition(390, 185);
  CWSSelectedCaption.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSSelectedCaption.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSSelectedCaption.SetText('Selected date');

  CWSSelectedValue := InitCWSTextBlock;
  CWSSelectedValue.CreateTextBlock(CWSForm.Handle);
  CWSSelectedValue.SetBounds(390, 210, 300, 44);
  CWSSelectedValue.SetStyle(CWS_TEXTBLOCK_STYLE_BODY_LARGE);
  CWSSelectedValue.SetTextWrapping(CWS_TEXTBLOCK_WRAP);

  CWSDisplayCaption := InitCWSTextBlock;
  CWSDisplayCaption.CreateTextBlock(CWSForm.Handle);
  CWSDisplayCaption.SetPosition(390, 285);
  CWSDisplayCaption.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSDisplayCaption.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSDisplayCaption.SetText('Visible period');

  CWSDisplayValue := InitCWSTextBlock;
  CWSDisplayValue.CreateTextBlock(CWSForm.Handle);
  CWSDisplayValue.SetBounds(390, 310, 300, 40);
  CWSDisplayValue.SetStyle(CWS_TEXTBLOCK_STYLE_BODY_LARGE);
  CWSDisplayValue.SetTextWrapping(CWS_TEXTBLOCK_WRAP);

  CWSHelp := InitCWSTextBlock;
  CWSHelp.CreateTextBlock(CWSForm.Handle);
  CWSHelp.SetBounds(390, 370, 300, 80);
  CWSHelp.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSHelp.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CWSHelp.SetText('Choose a date in the picker or select a day in CalendarView. Both controls stay synchronized. Use the calendar header to switch between month, year and decade views.');

  CWSCalendarView.SetOnSelectedDateChanged(CreateCallback(@CalendarSelectedDateChanged));
  CWSCalendarView.SetOnDisplayDateChanged(CreateCallback(@CalendarDisplayDateChanged));
  CWSCalendarDatePicker.SetOnDateChanged(CreateCallback(@CalendarDatePickerChanged));

  UpdateSelectedDate;
  UpdateDisplayDate;

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
