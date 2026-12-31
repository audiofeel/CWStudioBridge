unit CWSBridge.CalendarDatePicker;

interface

uses
  System.Classes,
  CWSFMX.WinUI.CalendarDatePicker, CWSFMX.WinUI.CalendarCore;

type
  ICWSCalendarDatePicker = interface(IUnknown)
    ['{8B3D6F21-4A75-4C90-AE16-2F9D7B5C8043}']
    procedure CreateCalendarDatePicker(AParent: NativeInt); stdcall;
    procedure DestroyCalendarDatePicker; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetDate(AValue: Double); stdcall;
    function GetDate: Double; stdcall;
    procedure ClearDate; stdcall;
    function GetDateText: WideString; stdcall;
    procedure SetDateFormat(const AValue: WideString); stdcall;
    procedure SetMinDate(AValue: Double); stdcall;
    procedure SetMaxDate(AValue: Double); stdcall;
    procedure SetFirstDayOfWeek(AValue: Integer); stdcall;
    function GetFirstDayOfWeek: Integer; stdcall;
    procedure SetLocale(const AValue: WideString); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetPlaceholderText(const AValue: WideString); stdcall;
    procedure DropDown; stdcall;
    procedure CloseUp; stdcall;
    function IsDroppedDown: Boolean; stdcall;
    procedure SetCanFocus(AValue: Boolean); stdcall;
    procedure SetTabStop(AValue: Boolean); stdcall;
    procedure SetFocus; stdcall;
    procedure SetOnDateChanged(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSCalendarDatePicker = class;

  TCWSCalendarDatePickerOwner = class(TComponent)
  private
    FWrapper: TCWSCalendarDatePicker;
  public
    destructor Destroy; override;
  end;

  TCWSCalendarDatePickerChangeCallback = procedure; stdcall;

  TCWSCalendarDatePicker = class(TInterfacedObject, ICWSCalendarDatePicker)
  private
    FDatePicker: TCWSFMXCalendarDatePicker;
    FOwner: TCWSCalendarDatePickerOwner;
    FOnDateChangedCallback: NativeInt;

    function RequireDatePicker: TCWSFMXCalendarDatePicker;
    procedure ApplyOnDateChanged;
    procedure DatePickerDateChanged(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateCalendarDatePicker(AParent: NativeInt); stdcall;
    procedure DestroyCalendarDatePicker; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetDate(AValue: Double); stdcall;
    function GetDate: Double; stdcall;
    procedure ClearDate; stdcall;
    function GetDateText: WideString; stdcall;
    procedure SetDateFormat(const AValue: WideString); stdcall;
    procedure SetMinDate(AValue: Double); stdcall;
    procedure SetMaxDate(AValue: Double); stdcall;
    procedure SetFirstDayOfWeek(AValue: Integer); stdcall;
    function GetFirstDayOfWeek: Integer; stdcall;
    procedure SetLocale(const AValue: WideString); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetPlaceholderText(const AValue: WideString); stdcall;
    procedure DropDown; stdcall;
    procedure CloseUp; stdcall;
    function IsDroppedDown: Boolean; stdcall;
    procedure SetCanFocus(AValue: Boolean); stdcall;
    procedure SetTabStop(AValue: Boolean); stdcall;
    procedure SetFocus; stdcall;
    procedure SetOnDateChanged(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSCalendarDatePicker: ICWSCalendarDatePicker; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSCalendarDatePickerOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FDatePicker := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnDateChangedCallback := 0;
  end;

  inherited;
end;

function TCWSCalendarDatePicker.RequireDatePicker: TCWSFMXCalendarDatePicker;
begin
  if FDatePicker = nil then
    raise Exception.Create
      ('CWStudio calendar date picker has not been created.');

  Result := FDatePicker;
end;

procedure TCWSCalendarDatePicker.ApplyOnDateChanged;
begin
  if FDatePicker = nil then
    Exit;

  if FOnDateChangedCallback = 0 then
    FDatePicker.OnDateChanged := nil
  else
    FDatePicker.OnDateChanged := DatePickerDateChanged;
end;

procedure TCWSCalendarDatePicker.DatePickerDateChanged(Sender: TObject);
var
  Callback: TCWSCalendarDatePickerChangeCallback;
begin
  if FOnDateChangedCallback = 0 then
    Exit;

  Callback := TCWSCalendarDatePickerChangeCallback
    (Pointer(FOnDateChangedCallback));
  Callback;
end;

procedure TCWSCalendarDatePicker.CreateCalendarDatePicker(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FDatePicker <> nil then
    raise Exception.Create
      ('CWStudio calendar date picker has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSCalendarDatePickerOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FDatePicker := TCWSFMXCalendarDatePicker.Create(TComponent(ParentObject));
    FDatePicker.Parent := ParentObject;
    ApplyOnDateChanged;
  except
    if FDatePicker <> nil then
    begin
      FDatePicker.OnDateChanged := nil;
      FDatePicker.CloseUp;
      FDatePicker.Free;
      FDatePicker := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSCalendarDatePicker.DestroyCalendarDatePicker;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FDatePicker <> nil then
  begin
    FDatePicker.OnDateChanged := nil;
    FDatePicker.CloseUp;
    FDatePicker.Free;
    FDatePicker := nil;
  end;

  FreeAndNil(FOwner);
  FOnDateChangedCallback := 0;
end;

destructor TCWSCalendarDatePicker.Destroy;
begin
  DestroyCalendarDatePicker;
  inherited;
end;

procedure TCWSCalendarDatePicker.SetPosition(X, Y: Single);
begin
  RequireDatePicker.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSCalendarDatePicker.SetBounds(X, Y, AWidth, AHeight: Single);
var
  C: TCWSFMXCalendarDatePicker;
begin
  C := RequireDatePicker;
  C.Position.Point := TPointF.Create(X, Y);
  C.Width := AWidth;
  C.Height := AHeight;
end;

procedure TCWSCalendarDatePicker.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid calendar date picker alignment.');

  RequireDatePicker.Align := TAlignLayout(AValue);
end;

procedure TCWSCalendarDatePicker.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid calendar date picker anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireDatePicker.Anchors := Anchors;
end;

procedure TCWSCalendarDatePicker.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  C: TCWSFMXCalendarDatePicker;
begin
  C := RequireDatePicker;
  C.Margins.Left := ALeft;
  C.Margins.Top := ATop;
  C.Margins.Right := ARight;
  C.Margins.Bottom := ABottom;
end;

procedure TCWSCalendarDatePicker.SetAutoSize(AValue: Boolean);
begin
  RequireDatePicker.AutoSize := AValue;
end;

procedure TCWSCalendarDatePicker.SetDate(AValue: Double);
begin
  RequireDatePicker.Date := AValue;
end;

function TCWSCalendarDatePicker.GetDate: Double;
begin
  Result := RequireDatePicker.Date;
end;

procedure TCWSCalendarDatePicker.ClearDate;
begin
  RequireDatePicker.Date := 0;
end;

function TCWSCalendarDatePicker.GetDateText: WideString;
var
  C: TCWSFMXCalendarDatePicker;
begin
  C := RequireDatePicker;
  if C.Date = 0 then
    Result := ''
  else if C.DateFormat <> '' then
    Result := FormatDateTime(C.DateFormat, C.Date)
  else
    Result := DateToStr(C.Date);
end;

procedure TCWSCalendarDatePicker.SetDateFormat(const AValue: WideString);
begin
  RequireDatePicker.DateFormat := AValue;
end;

procedure TCWSCalendarDatePicker.SetMinDate(AValue: Double);
begin
  RequireDatePicker.MinDate := AValue;
end;

procedure TCWSCalendarDatePicker.SetMaxDate(AValue: Double);
begin
  RequireDatePicker.MaxDate := AValue;
end;

procedure TCWSCalendarDatePicker.SetFirstDayOfWeek(AValue: Integer);
var
  C: TCWSFMXCalendarDatePicker;
begin
  if (AValue < Ord(Low(TCWSFMXFirstDayOfWeek))) or
    (AValue > Ord(High(TCWSFMXFirstDayOfWeek))) then
    raise Exception.Create('Invalid first day of week.');

  C := RequireDatePicker;
  C.FirstDayOfWeek := TCWSFMXFirstDayOfWeek(AValue);
end;

function TCWSCalendarDatePicker.GetFirstDayOfWeek: Integer;
begin
  Result := Ord(RequireDatePicker.FirstDayOfWeek);
end;

procedure TCWSCalendarDatePicker.SetLocale(const AValue: WideString);
begin
  RequireDatePicker.Locale := AValue;
end;

procedure TCWSCalendarDatePicker.SetHeader(const AValue: WideString);
begin
  RequireDatePicker.Header := AValue;
end;

procedure TCWSCalendarDatePicker.SetPlaceholderText(const AValue: WideString);
begin
  RequireDatePicker.PlaceholderText := AValue;
end;

procedure TCWSCalendarDatePicker.DropDown;
begin
  RequireDatePicker.DropDown;
end;

procedure TCWSCalendarDatePicker.CloseUp;
begin
  RequireDatePicker.CloseUp;
end;

function TCWSCalendarDatePicker.IsDroppedDown: Boolean;
begin
  Result := RequireDatePicker.IsDroppedDown;
end;

procedure TCWSCalendarDatePicker.SetCanFocus(AValue: Boolean);
begin
  RequireDatePicker.CanFocus := AValue;
end;

procedure TCWSCalendarDatePicker.SetTabStop(AValue: Boolean);
begin
  RequireDatePicker.TabStop := AValue;
end;

procedure TCWSCalendarDatePicker.SetFocus;
begin
  RequireDatePicker.SetFocus;
end;

procedure TCWSCalendarDatePicker.SetOnDateChanged(ACallback: NativeInt);
begin
  FOnDateChangedCallback := ACallback;
  ApplyOnDateChanged;
end;

procedure TCWSCalendarDatePicker.SetEnabled(AValue: Boolean);
begin
  RequireDatePicker.Enabled := AValue;
end;

procedure TCWSCalendarDatePicker.SetVisible(AValue: Boolean);
begin
  RequireDatePicker.Visible := AValue;
end;

function InitCWSCalendarDatePicker: ICWSCalendarDatePicker;
begin
  Result := TCWSCalendarDatePicker.Create;
end;

exports
  InitCWSCalendarDatePicker;

end.
