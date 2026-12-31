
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
  CWSPageHeading: ICWSTextBlock;
  CWSPageDescription: ICWSTextBlock;

  { CalendarDatePicker }
  CWSCalendarDateHeading: ICWSTextBlock;
  CWSCalendarDateDescription: ICWSTextBlock;
  CWSCalendarDatePicker: ICWSCalendarDatePicker;
  CWSCalendarDateStatus: ICWSTextBlock;
  CWSCalendarDateOptions: ICWSTextBlock;
  CWSCalendarDateTodayButton: ICWSButton;
  CWSCalendarDateClearButton: ICWSButton;
  CWSCalendarDateOpenButton: ICWSButton;
  CWSCalendarDateMondayButton: ICWSButton;
  CWSCalendarDateSundayButton: ICWSButton;
  CWSCalendarDateSystemButton: ICWSButton;

  { CalendarView }
  CWSCalendarViewHeading: ICWSTextBlock;
  CWSCalendarViewDescription: ICWSTextBlock;
  CWSCalendarViewModeHeading: ICWSTextBlock;
  CWSCalendarViewFirstDayHeading: ICWSTextBlock;
  CWSCalendarView: ICWSCalendarView;
  CWSCalendarViewSelectedStatus: ICWSTextBlock;
  CWSCalendarViewDisplayStatus: ICWSTextBlock;
  CWSCalendarViewModeStatus: ICWSTextBlock;
  CWSCalendarViewTodayButton: ICWSButton;
  CWSCalendarViewClearButton: ICWSButton;
  CWSCalendarViewMonthButton: ICWSButton;
  CWSCalendarViewYearButton: ICWSButton;
  CWSCalendarViewDecadeButton: ICWSButton;
  CWSCalendarViewMondayButton: ICWSButton;
  CWSCalendarViewSundayButton: ICWSButton;
  CWSCalendarViewSystemButton: ICWSButton;

  { DatePicker }
  CWSDatePickerHeading: ICWSTextBlock;
  CWSDatePickerDescription: ICWSTextBlock;
  CWSDatePickerMonthFormatHeading: ICWSTextBlock;
  CWSDatePicker: ICWSDatePicker;
  CWSDatePickerStatus: ICWSTextBlock;
  CWSDatePickerRangeStatus: ICWSTextBlock;
  CWSDatePickerShowDay: ICWSCheckBox;
  CWSDatePickerShowYear: ICWSCheckBox;
  CWSDatePickerTodayButton: ICWSButton;
  CWSDatePickerClearButton: ICWSButton;
  CWSDatePickerOpenButton: ICWSButton;
  CWSDatePickerMonthFullButton: ICWSButton;
  CWSDatePickerMonthShortButton: ICWSButton;
  CWSDatePickerMonthNumberButton: ICWSButton;

  { TimePicker }
  CWSTimePickerHeading: ICWSTextBlock;
  CWSTimePickerDescription: ICWSTextBlock;
  CWSTimePickerClockHeading: ICWSTextBlock;
  CWSTimePickerStepHeading: ICWSTextBlock;
  CWSTimePicker: ICWSTimePicker;
  CWSTimePickerStatus: ICWSTextBlock;
  CWSTimePickerFormatStatus: ICWSTextBlock;
  CWSTimePickerNowButton: ICWSButton;
  CWSTimePickerClearButton: ICWSButton;
  CWSTimePickerOpenButton: ICWSButton;
  CWSTimePickerAutoButton: ICWSButton;
  CWSTimePicker12HourButton: ICWSButton;
  CWSTimePicker24HourButton: ICWSButton;
  CWSTimePickerStep1Button: ICWSButton;
  CWSTimePickerStep5Button: ICWSButton;
  CWSTimePickerStep15Button: ICWSButton;

  CWSCurrentYear: Integer;
  CWSCurrentMonth: Integer;
  CWSCurrentDay: Integer;
  CWSCurrentHour: Integer;
  CWSCurrentMinute: Integer;
  CWSCurrentSecond: Integer;
  CWSCurrentDate: Double;
  CWSCurrentTime: Double;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

function CWSIsLeapYear(AYear: Integer): Boolean;
begin
  Result := ((AYear mod 4) = 0) and
    (((AYear mod 100) <> 0) or ((AYear mod 400) = 0));
end;

function CWSDaysInMonth(AYear, AMonth: Integer): Integer;
begin
  case AMonth of
    1, 3, 5, 7, 8, 10, 12: Result := 31;
    4, 6, 9, 11: Result := 30;
    2:
      if CWSIsLeapYear(AYear) then
        Result := 29
      else
        Result := 28;
  else
    Result := 30;
  end;
end;

function CWSEncodeDate(AYear, AMonth, ADay: Integer): Double;
var
  Y, I, Days: Integer;
begin
  { TDateTime counts days from 1899-12-30. }
  Y := AYear - 1;
  Days := 365 * Y + (Y div 4) - (Y div 100) + (Y div 400);
  for I := 1 to AMonth - 1 do
    Days := Days + CWSDaysInMonth(AYear, I);
  Days := Days + ADay - 1;
  Result := Days - 693593;
end;

procedure RefreshCurrentDateTime;
var
  S: String;
begin
  { GetDateTimeString is an Inno Setup Pascal Script support function. }
  S := GetDateTimeString('yyyy/mm/dd hh:nn:ss', '/', ':');
  CWSCurrentYear := StrToInt(Copy(S, 1, 4));
  CWSCurrentMonth := StrToInt(Copy(S, 6, 2));
  CWSCurrentDay := StrToInt(Copy(S, 9, 2));
  CWSCurrentHour := StrToInt(Copy(S, 12, 2));
  CWSCurrentMinute := StrToInt(Copy(S, 15, 2));
  CWSCurrentSecond := StrToInt(Copy(S, 18, 2));
  CWSCurrentDate := CWSEncodeDate(CWSCurrentYear, CWSCurrentMonth, CWSCurrentDay);
  CWSCurrentTime := (CWSCurrentHour * 3600 + CWSCurrentMinute * 60 +
    CWSCurrentSecond) / 86400;
end;

procedure AddTextBlock(var AText: ICWSTextBlock; const AValue: String; X, Y, AWidth, AHeight: Integer; AStyle, AForeground: Integer; AWrap: Boolean);
begin
  AText := InitCWSTextBlock;
  AText.CreateTextBlock(CWSForm.Handle);
  AText.SetBounds(X, Y, AWidth, AHeight);
  AText.SetStyle(AStyle);
  AText.SetForeground(AForeground);
  if AWrap then
    AText.SetTextWrapping(CWS_TEXTBLOCK_WRAP)
  else
    AText.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  AText.SetText(AValue);
end;

procedure AddButton(var AButton: ICWSButton; const AText: String; X, Y, AWidth, AHeight: Integer; ACallback: NativeInt);
begin
  AButton := InitCWSButton;
  AButton.CreateButton(CWSForm.Handle);
  AButton.SetAutoSize(False);
  AButton.SetBounds(X, Y, AWidth, AHeight);
  AButton.SetText(AText);
  AButton.SetButtonStyle(CWS_BUTTON_STYLE_SUBTLE);
  AButton.SetOnClick(ACallback);
end;

{ CalendarDatePicker }
procedure UpdateCalendarDateStatus;
begin
  if CWSCalendarDatePicker.GetDate = CWS_CALENDAR_DATE_NONE then
    CWSCalendarDateStatus.SetText('Selected date: none')
  else
    CWSCalendarDateStatus.SetText('Selected date: ' + CWSCalendarDatePicker.GetDateText);
end;

procedure CalendarDateChanged;
begin
  UpdateCalendarDateStatus;
end;

procedure CalendarDateTodayClick;
begin
  RefreshCurrentDateTime;
  CWSCalendarDatePicker.SetDate(CWSCurrentDate);
  UpdateCalendarDateStatus;
end;

procedure CalendarDateClearClick;
begin
  CWSCalendarDatePicker.ClearDate;
  UpdateCalendarDateStatus;
end;

procedure CalendarDateOpenClick;
begin
  CWSCalendarDatePicker.DropDown;
end;

procedure CalendarDateFirstMondayClick;
begin
  CWSCalendarDatePicker.SetFirstDayOfWeek(CWS_CALENDAR_FIRST_DAY_MONDAY);
  CWSCalendarDateOptions.SetText('First day of week: Monday  |  Locale: system  |  Format: ddd, dd mmm yyyy');
end;

procedure CalendarDateFirstSundayClick;
begin
  CWSCalendarDatePicker.SetFirstDayOfWeek(CWS_CALENDAR_FIRST_DAY_SUNDAY);
  CWSCalendarDateOptions.SetText('First day of week: Sunday  |  Locale: system  |  Format: ddd, dd mmm yyyy');
end;

procedure CalendarDateFirstSystemClick;
begin
  CWSCalendarDatePicker.SetFirstDayOfWeek(CWS_CALENDAR_FIRST_DAY_SYSTEM);
  CWSCalendarDateOptions.SetText('First day of week: Windows system  |  Locale: system  |  Format: ddd, dd mmm yyyy');
end;

{ CalendarView }
procedure UpdateCalendarViewStatus;
var
  SelectedText: String;
  ModeText: String;
begin
  if CWSCalendarView.GetSelectedDate = CWS_CALENDAR_DATE_NONE then
    SelectedText := 'Selected date: none'
  else
    SelectedText := 'Selected: ' + CWSCalendarView.GetSelectedDateText;

  case CWSCalendarView.GetDisplayMode of
    CWS_CALENDAR_DISPLAY_MONTH: ModeText := 'Month view';
    CWS_CALENDAR_DISPLAY_YEAR: ModeText := 'Year view';
    CWS_CALENDAR_DISPLAY_DECADE: ModeText := 'Decade view';
  else
    ModeText := 'Unknown view';
  end;

  CWSCalendarViewSelectedStatus.SetText(SelectedText);
  CWSCalendarViewDisplayStatus.SetText('Displaying: ' + CWSCalendarView.GetDisplayDateText);
  CWSCalendarViewModeStatus.SetText(ModeText);
end;

procedure CalendarViewSelectedChanged;
begin
  UpdateCalendarViewStatus;
end;

procedure CalendarViewDisplayChanged;
begin
  UpdateCalendarViewStatus;
end;

procedure CalendarViewTodayClick;
begin
  RefreshCurrentDateTime;
  CWSCalendarView.SetSelectedDate(CWSCurrentDate);
  CWSCalendarView.SetDisplayDate(CWSCurrentDate);
  UpdateCalendarViewStatus;
end;

procedure CalendarViewClearClick;
begin
  CWSCalendarView.ClearSelection;
  UpdateCalendarViewStatus;
end;

procedure CalendarViewMonthClick;
begin
  CWSCalendarView.SetDisplayMode(CWS_CALENDAR_DISPLAY_MONTH);
  UpdateCalendarViewStatus;
end;

procedure CalendarViewYearClick;
begin
  CWSCalendarView.SetDisplayMode(CWS_CALENDAR_DISPLAY_YEAR);
  UpdateCalendarViewStatus;
end;

procedure CalendarViewDecadeClick;
begin
  CWSCalendarView.SetDisplayMode(CWS_CALENDAR_DISPLAY_DECADE);
  UpdateCalendarViewStatus;
end;

procedure CalendarViewFirstMondayClick;
begin
  CWSCalendarView.SetFirstDayOfWeek(CWS_CALENDAR_FIRST_DAY_MONDAY);
end;

procedure CalendarViewFirstSundayClick;
begin
  CWSCalendarView.SetFirstDayOfWeek(CWS_CALENDAR_FIRST_DAY_SUNDAY);
end;

procedure CalendarViewFirstSystemClick;
begin
  CWSCalendarView.SetFirstDayOfWeek(CWS_CALENDAR_FIRST_DAY_SYSTEM);
end;

{ DatePicker }
procedure UpdateDatePickerStatus;
begin
  if CWSDatePicker.GetHasDate then
    CWSDatePickerStatus.SetText('Selected date: ' + CWSDatePicker.GetDateText)
  else
    CWSDatePickerStatus.SetText('Selected date: none');
end;

procedure DatePickerChanged;
begin
  UpdateDatePickerStatus;
end;

procedure DatePickerTodayClick;
begin
  RefreshCurrentDateTime;
  CWSDatePicker.SetDate(CWSCurrentDate);
  UpdateDatePickerStatus;
end;

procedure DatePickerClearClick;
begin
  CWSDatePicker.ClearDate;
  UpdateDatePickerStatus;
end;

procedure DatePickerOpenClick;
begin
  CWSDatePicker.DropDown(False);
end;

procedure DatePickerColumnsChanged;
begin
  { Keep the month column visible so the picker always has at least one column. }
  CWSDatePicker.SetDayVisible(CWSDatePickerShowDay.GetChecked);
  CWSDatePicker.SetMonthVisible(True);
  CWSDatePicker.SetYearVisible(CWSDatePickerShowYear.GetChecked);
end;

procedure DatePickerMonthFullClick;
begin
  CWSDatePicker.SetMonthFormat(CWS_DATEPICKER_MONTH_FULL);
end;

procedure DatePickerMonthShortClick;
begin
  CWSDatePicker.SetMonthFormat(CWS_DATEPICKER_MONTH_ABBREVIATED);
end;

procedure DatePickerMonthNumberClick;
begin
  CWSDatePicker.SetMonthFormat(CWS_DATEPICKER_MONTH_NUMBER);
end;

{ TimePicker }
procedure UpdateTimePickerStatus;
var
  ClockText: String;
begin
  if CWSTimePicker.GetHasTime then
    CWSTimePickerStatus.SetText('Selected time: ' + CWSTimePicker.GetTimeText)
  else
    CWSTimePickerStatus.SetText('Selected time: none');

  if CWSTimePicker.GetIs24Hour then
    ClockText := '24-hour clock'
  else
    ClockText := '12-hour clock';

  CWSTimePickerFormatStatus.SetText(ClockText + '  |  Minute step: ' + IntToStr(CWSTimePicker.GetMinuteIncrement));
end;

procedure TimePickerChanged;
begin
  UpdateTimePickerStatus;
end;

procedure TimePickerNowClick;
begin
  RefreshCurrentDateTime;
  CWSTimePicker.SetTime(CWSCurrentTime);
  UpdateTimePickerStatus;
end;

procedure TimePickerClearClick;
begin
  CWSTimePicker.ClearTime;
  UpdateTimePickerStatus;
end;

procedure TimePickerOpenClick;
begin
  CWSTimePicker.DropDown(False);
end;

procedure TimePickerAutoClick;
begin
  CWSTimePicker.SetClockIdentifier(CWS_TIMEPICKER_CLOCK_AUTO);
  UpdateTimePickerStatus;
end;

procedure TimePicker12HourClick;
begin
  CWSTimePicker.SetClockIdentifier(CWS_TIMEPICKER_CLOCK_12_HOUR);
  UpdateTimePickerStatus;
end;

procedure TimePicker24HourClick;
begin
  CWSTimePicker.SetClockIdentifier(CWS_TIMEPICKER_CLOCK_24_HOUR);
  UpdateTimePickerStatus;
end;

procedure TimePickerStep1Click;
begin
  CWSTimePicker.SetMinuteIncrement(1);
  UpdateTimePickerStatus;
end;

procedure TimePickerStep5Click;
begin
  CWSTimePicker.SetMinuteIncrement(5);
  UpdateTimePickerStatus;
end;

procedure TimePickerStep15Click;
begin
  CWSTimePicker.SetMinuteIncrement(15);
  UpdateTimePickerStatus;
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(1180, 920);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_SYSTEM);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  { Page heading }
  AddTextBlock(CWSPageHeading, 'Date and time controls', 40, 30, 1090, 44, CWS_TEXTBLOCK_STYLE_TITLE_LARGE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, False);
  AddTextBlock(CWSPageDescription, 'Interactive examples of the four DateTime controls and their main configuration options.', 40, 82, 1090, 28, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);

  { Read the current local date/time and convert it to Delphi TDateTime values. }
  RefreshCurrentDateTime;

  { CalendarDatePicker - compact date field with a calendar flyout. }
  AddTextBlock(CWSCalendarDateHeading, 'CalendarDatePicker', 40, 132, 500, 32, CWS_TEXTBLOCK_STYLE_TITLE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, False);
  AddTextBlock(CWSCalendarDateDescription, 'A single date field with a popup calendar, date limits, locale and first-day settings.', 40, 170, 510, 34, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, True);

  CWSCalendarDatePicker := InitCWSCalendarDatePicker;
  CWSCalendarDatePicker.CreateCalendarDatePicker(CWSForm.Handle);
  CWSCalendarDatePicker.SetAutoSize(False);
  CWSCalendarDatePicker.SetBounds(40, 220, 330, 58);
  CWSCalendarDatePicker.SetHeader('Installation date');
  CWSCalendarDatePicker.SetPlaceholderText('Choose an installation date');
  CWSCalendarDatePicker.SetDateFormat('ddd, dd mmm yyyy');
  CWSCalendarDatePicker.SetLocale('');
  CWSCalendarDatePicker.SetFirstDayOfWeek(CWS_CALENDAR_FIRST_DAY_MONDAY);
  CWSCalendarDatePicker.SetMinDate(CWSCurrentDate - 30);
  CWSCalendarDatePicker.SetMaxDate(CWSCurrentDate + 365);
  CWSCalendarDatePicker.SetDate(CWSCurrentDate);

  AddButton(CWSCalendarDateOpenButton, 'Open calendar', 40, 300, 112, 36, CreateCallback(@CalendarDateOpenClick));
  AddButton(CWSCalendarDateTodayButton, 'Today', 160, 300, 92, 36, CreateCallback(@CalendarDateTodayClick));
  AddButton(CWSCalendarDateClearButton, 'Clear', 260, 300, 92, 36, CreateCallback(@CalendarDateClearClick));

  AddTextBlock(CWSCalendarDateStatus, '', 40, 350, 510, 28, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, False);
  AddTextBlock(CWSCalendarDateOptions, 'First day of week: Monday  |  Locale: system  |  Format: ddd, dd mmm yyyy',
    40, 390, 510, 28, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);

  AddButton(CWSCalendarDateMondayButton, 'Monday', 40, 425, 100, 34, CreateCallback(@CalendarDateFirstMondayClick));
  AddButton(CWSCalendarDateSundayButton, 'Sunday', 150, 425, 100, 34, CreateCallback(@CalendarDateFirstSundayClick));
  AddButton(CWSCalendarDateSystemButton, 'System', 260, 425, 100, 34, CreateCallback(@CalendarDateFirstSystemClick));

  { CalendarView - always-visible month grid with zoom and navigation. }
  AddTextBlock(CWSCalendarViewHeading, 'CalendarView', 600, 132, 540, 32, CWS_TEXTBLOCK_STYLE_TITLE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, False);
  AddTextBlock(CWSCalendarViewDescription, 'An interactive calendar grid. Select a day or zoom between month, year and decade views.', 600, 170, 540, 34, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, True);

  CWSCalendarView := InitCWSCalendarView;
  CWSCalendarView.CreateCalendarView(CWSForm.Handle);
  CWSCalendarView.SetBounds(600, 215, 300, 352);
  CWSCalendarView.SetSelectionMode(CWS_CALENDAR_SELECTION_SINGLE);
  CWSCalendarView.SetDisplayMode(CWS_CALENDAR_DISPLAY_MONTH);
  CWSCalendarView.SetFirstDayOfWeek(CWS_CALENDAR_FIRST_DAY_SYSTEM);
  CWSCalendarView.SetMinDate(CWSCurrentDate - 30);
  CWSCalendarView.SetMaxDate(CWSCurrentDate + 365);
  CWSCalendarView.SetLocale('');
  CWSCalendarView.SetAnimate(True);
  CWSCalendarView.SetSelectedDate(CWSCurrentDate);
  CWSCalendarView.SetDisplayDate(CWSCurrentDate);

  AddTextBlock(CWSCalendarViewSelectedStatus, '', 920, 225, 220, 46, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, True);
  AddTextBlock(CWSCalendarViewDisplayStatus, '', 920, 275, 220, 44, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, True);
  AddTextBlock(CWSCalendarViewModeStatus, '', 920, 320, 220, 28, CWS_TEXTBLOCK_STYLE_BODY_STRONG, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, False);

  AddButton(CWSCalendarViewTodayButton, 'Today', 920, 355, 96, 34, CreateCallback(@CalendarViewTodayClick));
  AddButton(CWSCalendarViewClearButton, 'Clear', 1024, 355, 96, 34, CreateCallback(@CalendarViewClearClick));

  AddTextBlock(CWSCalendarViewModeHeading, 'Display mode', 920, 400, 220, 24, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);
  AddButton(CWSCalendarViewMonthButton, 'Month', 920, 430, 64, 34, CreateCallback(@CalendarViewMonthClick));
  AddButton(CWSCalendarViewYearButton, 'Year', 990, 430, 60, 34, CreateCallback(@CalendarViewYearClick));
  AddButton(CWSCalendarViewDecadeButton, 'Decade', 1056, 430, 72, 34, CreateCallback(@CalendarViewDecadeClick));

  AddTextBlock(CWSCalendarViewFirstDayHeading, 'Week starts', 920, 480, 220, 24, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);
  AddButton(CWSCalendarViewMondayButton, 'Mon', 920, 510, 62, 34, CreateCallback(@CalendarViewFirstMondayClick));
  AddButton(CWSCalendarViewSundayButton, 'Sun', 988, 510, 62, 34, CreateCallback(@CalendarViewFirstSundayClick));
  AddButton(CWSCalendarViewSystemButton, 'System', 1056, 510, 72, 34, CreateCallback(@CalendarViewFirstSystemClick));

  { DatePicker - separate day/month/year columns. }
  AddTextBlock(CWSDatePickerHeading, 'DatePicker', 40, 535, 500, 32, CWS_TEXTBLOCK_STYLE_TITLE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, False);
  AddTextBlock(CWSDatePickerDescription, 'A column-based date selector. Change month presentation and show or hide individual columns.', 40, 573, 510, 34, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, True);

  CWSDatePicker := InitCWSDatePicker;
  CWSDatePicker.CreateDatePicker(CWSForm.Handle);
  CWSDatePicker.SetAutoSize(False);
  CWSDatePicker.SetBounds(40, 620, 310, 62);
  CWSDatePicker.SetHeader('Release date');
  CWSDatePicker.SetMinYear(CWSCurrentYear - 5);
  CWSDatePicker.SetMaxYear(CWSCurrentYear + 5);
  CWSDatePicker.SetDayVisible(True);
  CWSDatePicker.SetMonthVisible(True);
  CWSDatePicker.SetYearVisible(True);
  CWSDatePicker.SetMonthFormat(CWS_DATEPICKER_MONTH_ABBREVIATED);
  CWSDatePicker.SetDate(CWSCurrentDate);

  AddButton(CWSDatePickerOpenButton, 'Open picker', 40, 700, 98, 36, CreateCallback(@DatePickerOpenClick));
  AddButton(CWSDatePickerTodayButton, 'Today', 146, 700, 92, 36, CreateCallback(@DatePickerTodayClick));
  AddButton(CWSDatePickerClearButton, 'Clear', 246, 700, 92, 36, CreateCallback(@DatePickerClearClick));

  AddTextBlock(CWSDatePickerStatus, '', 40, 750, 510, 28, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, False);
  AddTextBlock(CWSDatePickerRangeStatus, 'Year range: ' + IntToStr(CWSCurrentYear - 5) + ' - ' + IntToStr(CWSCurrentYear + 5), 40, 785, 310, 26, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);

  CWSDatePickerShowDay := InitCWSCheckBox;
  CWSDatePickerShowDay.CreateCheckBox(CWSForm.Handle);
  CWSDatePickerShowDay.SetBounds(380, 625, 150, 32);
  CWSDatePickerShowDay.SetText('Show day column');
  CWSDatePickerShowDay.SetChecked(True);

  CWSDatePickerShowYear := InitCWSCheckBox;
  CWSDatePickerShowYear.CreateCheckBox(CWSForm.Handle);
  CWSDatePickerShowYear.SetBounds(380, 665, 150, 32);
  CWSDatePickerShowYear.SetText('Show year column');
  CWSDatePickerShowYear.SetChecked(True);

  AddTextBlock(CWSDatePickerMonthFormatHeading, 'Month format', 380, 710, 170, 24, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);
  AddButton(CWSDatePickerMonthFullButton, 'Full', 380, 740, 66, 34, CreateCallback(@DatePickerMonthFullClick));
  AddButton(CWSDatePickerMonthShortButton, 'Short', 452, 740, 66, 34, CreateCallback(@DatePickerMonthShortClick));
  AddButton(CWSDatePickerMonthNumberButton, 'Number', 524, 740, 76, 34, CreateCallback(@DatePickerMonthNumberClick));

  { TimePicker - time value, clock convention and minute increment. }
  AddTextBlock(CWSTimePickerHeading, 'TimePicker', 600, 595, 540, 32, CWS_TEXTBLOCK_STYLE_TITLE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, False);
  AddTextBlock(CWSTimePickerDescription, 'Choose a time with a 12-hour or 24-hour clock and a configurable minute step.', 600, 633, 540, 34, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, True);

  CWSTimePicker := InitCWSTimePicker;
  CWSTimePicker.CreateTimePicker(CWSForm.Handle);
  CWSTimePicker.SetAutoSize(False);
  CWSTimePicker.SetBounds(600, 680, 250, 62);
  CWSTimePicker.SetHeader('Scheduled time');
  CWSTimePicker.SetClockIdentifier(CWS_TIMEPICKER_CLOCK_AUTO);
  CWSTimePicker.SetMinuteIncrement(5);
  CWSTimePicker.SetTime(CWSCurrentTime);

  AddButton(CWSTimePickerOpenButton, 'Open clock', 600, 760, 96, 36, CreateCallback(@TimePickerOpenClick));
  AddButton(CWSTimePickerNowButton, 'Now', 704, 760, 72, 36, CreateCallback(@TimePickerNowClick));
  AddButton(CWSTimePickerClearButton, 'Clear', 784, 760, 76, 36, CreateCallback(@TimePickerClearClick));

  AddTextBlock(CWSTimePickerStatus, '', 600, 810, 260, 28, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, False);
  AddTextBlock(CWSTimePickerFormatStatus, '', 600, 842, 280, 28, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);

  AddTextBlock(CWSTimePickerClockHeading, 'Clock format', 890, 680, 240, 24, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);
  AddButton(CWSTimePickerAutoButton, 'Auto', 890, 710, 72, 34, CreateCallback(@TimePickerAutoClick));
  AddButton(CWSTimePicker12HourButton, '12-hour', 968, 710, 78, 34, CreateCallback(@TimePicker12HourClick));
  AddButton(CWSTimePicker24HourButton, '24-hour', 1052, 710, 78, 34, CreateCallback(@TimePicker24HourClick));

  AddTextBlock(CWSTimePickerStepHeading, 'Minute increment', 890, 760, 240, 24, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);
  AddButton(CWSTimePickerStep1Button, '1 min', 890, 790, 72, 34, CreateCallback(@TimePickerStep1Click));
  AddButton(CWSTimePickerStep5Button, '5 min', 968, 790, 78, 34, CreateCallback(@TimePickerStep5Click));
  AddButton(CWSTimePickerStep15Button, '15 min', 1052, 790, 78, 34, CreateCallback(@TimePickerStep15Click));

  { Attach events after initial values have been assigned. }
  CWSCalendarDatePicker.SetOnDateChanged(CreateCallback(@CalendarDateChanged));
  CWSCalendarView.SetOnSelectedDateChanged(CreateCallback(@CalendarViewSelectedChanged));
  CWSCalendarView.SetOnDisplayDateChanged(CreateCallback(@CalendarViewDisplayChanged));
  CWSDatePicker.SetOnDateChanged(CreateCallback(@DatePickerChanged));
  CWSDatePickerShowDay.SetOnChange(CreateCallback(@DatePickerColumnsChanged));
  CWSDatePickerShowYear.SetOnChange(CreateCallback(@DatePickerColumnsChanged));
  CWSTimePicker.SetOnTimeChanged(CreateCallback(@TimePickerChanged));

  UpdateCalendarDateStatus;
  UpdateCalendarViewStatus;
  UpdateDatePickerStatus;
  UpdateTimePickerStatus;

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
