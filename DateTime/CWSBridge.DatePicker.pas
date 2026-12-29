unit CWSBridge.DatePicker;

interface

uses
  System.Classes,
  CWSFMX.WinUI.DatePicker;

type
  ICWSDatePicker = interface(IUnknown)
    ['{B1347D2A-6F51-4A92-8C3D-5E7A1B9D6048}']
    procedure CreateDatePicker(AParent: NativeInt); stdcall;
    procedure DestroyDatePicker; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetDate(AValue: Double); stdcall;
    function GetDate: Double; stdcall;
    function GetDateText: WideString; stdcall;
    procedure ClearDate; stdcall;
    procedure SetHasDate(AValue: Boolean); stdcall;
    function GetHasDate: Boolean; stdcall;
    procedure SetMinYear(AValue: Integer); stdcall;
    procedure SetMaxYear(AValue: Integer); stdcall;
    procedure SetDayVisible(AValue: Boolean); stdcall;
    procedure SetMonthVisible(AValue: Boolean); stdcall;
    procedure SetYearVisible(AValue: Boolean); stdcall;
    procedure SetMonthFormat(AValue: Integer); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetPlaceholderText(const AValue: WideString); stdcall;
    procedure DropDown(AKeyboard: Boolean); stdcall;
    procedure CloseUp; stdcall;
    function IsDroppedDown: Boolean; stdcall;
    procedure SetOnDateChanged(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSDatePicker = class;

  TCWSDatePickerOwner = class(TComponent)
  private
    FWrapper: TCWSDatePicker;
  public
    destructor Destroy; override;
  end;

  TCWSDatePickerChangeCallback = procedure; stdcall;

  TCWSDatePicker = class(TInterfacedObject, ICWSDatePicker)
  private
    FDatePicker: TCWSFMXDatePicker;
    FOwner: TCWSDatePickerOwner;
    FOnDateChangedCallback: NativeInt;

    function RequireDatePicker: TCWSFMXDatePicker;
    procedure ApplyOnDateChanged;
    procedure DatePickerDateChanged(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateDatePicker(AParent: NativeInt); stdcall;
    procedure DestroyDatePicker; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetDate(AValue: Double); stdcall;
    function GetDate: Double; stdcall;
    function GetDateText: WideString; stdcall;
    procedure ClearDate; stdcall;
    procedure SetHasDate(AValue: Boolean); stdcall;
    function GetHasDate: Boolean; stdcall;
    procedure SetMinYear(AValue: Integer); stdcall;
    procedure SetMaxYear(AValue: Integer); stdcall;
    procedure SetDayVisible(AValue: Boolean); stdcall;
    procedure SetMonthVisible(AValue: Boolean); stdcall;
    procedure SetYearVisible(AValue: Boolean); stdcall;
    procedure SetMonthFormat(AValue: Integer); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetPlaceholderText(const AValue: WideString); stdcall;
    procedure DropDown(AKeyboard: Boolean); stdcall;
    procedure CloseUp; stdcall;
    function IsDroppedDown: Boolean; stdcall;
    procedure SetOnDateChanged(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSDatePicker: ICWSDatePicker; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSDatePickerOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FDatePicker := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnDateChangedCallback := 0;
  end;

  inherited;
end;

function TCWSDatePicker.RequireDatePicker: TCWSFMXDatePicker;
begin
  if FDatePicker = nil then
    raise Exception.Create('CWStudio date picker has not been created.');

  Result := FDatePicker;
end;

procedure TCWSDatePicker.ApplyOnDateChanged;
begin
  if FDatePicker = nil then
    Exit;

  if FOnDateChangedCallback = 0 then
    FDatePicker.OnDateChanged := nil
  else
    FDatePicker.OnDateChanged := DatePickerDateChanged;
end;

procedure TCWSDatePicker.DatePickerDateChanged(Sender: TObject);
var
  Callback: TCWSDatePickerChangeCallback;
begin
  if FOnDateChangedCallback = 0 then
    Exit;

  Callback := TCWSDatePickerChangeCallback(Pointer(FOnDateChangedCallback));
  Callback;
end;

procedure TCWSDatePicker.CreateDatePicker(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FDatePicker <> nil then
    raise Exception.Create('CWStudio date picker has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSDatePickerOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FDatePicker := TCWSFMXDatePicker.Create(TComponent(ParentObject));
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

procedure TCWSDatePicker.DestroyDatePicker;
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

destructor TCWSDatePicker.Destroy;
begin
  DestroyDatePicker;
  inherited;
end;

procedure TCWSDatePicker.SetPosition(X, Y: Single);
begin
  RequireDatePicker.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSDatePicker.SetBounds(X, Y, AWidth, AHeight: Single);
var
  C: TCWSFMXDatePicker;
begin
  C := RequireDatePicker;
  C.Position.Point := TPointF.Create(X, Y);
  C.Width := AWidth;
  C.Height := AHeight;
end;

procedure TCWSDatePicker.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid date picker alignment.');

  RequireDatePicker.Align := TAlignLayout(AValue);
end;

procedure TCWSDatePicker.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid date picker anchors.');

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

procedure TCWSDatePicker.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  C: TCWSFMXDatePicker;
begin
  C := RequireDatePicker;
  C.Margins.Left := ALeft;
  C.Margins.Top := ATop;
  C.Margins.Right := ARight;
  C.Margins.Bottom := ABottom;
end;

procedure TCWSDatePicker.SetAutoSize(AValue: Boolean);
begin
  RequireDatePicker.AutoSize := AValue;
end;

procedure TCWSDatePicker.SetDate(AValue: Double);
begin
  RequireDatePicker.Date := AValue;
end;

function TCWSDatePicker.GetDate: Double;
var
  C: TCWSFMXDatePicker;
begin
  C := RequireDatePicker;
  if C.HasDate then
    Result := C.Date
  else
    Result := 0;
end;

function TCWSDatePicker.GetDateText: WideString;
var
  C: TCWSFMXDatePicker;
begin
  C := RequireDatePicker;
  if C.HasDate then
    Result := DateToStr(C.Date)
  else
    Result := '';
end;

procedure TCWSDatePicker.ClearDate;
begin
  RequireDatePicker.ClearDate;
end;

procedure TCWSDatePicker.SetHasDate(AValue: Boolean);
begin
  RequireDatePicker.HasDate := AValue;
end;

function TCWSDatePicker.GetHasDate: Boolean;
begin
  Result := RequireDatePicker.HasDate;
end;

procedure TCWSDatePicker.SetMinYear(AValue: Integer);
begin
  RequireDatePicker.MinYear := AValue;
end;

procedure TCWSDatePicker.SetMaxYear(AValue: Integer);
begin
  RequireDatePicker.MaxYear := AValue;
end;

procedure TCWSDatePicker.SetDayVisible(AValue: Boolean);
begin
  RequireDatePicker.DayVisible := AValue;
end;

procedure TCWSDatePicker.SetMonthVisible(AValue: Boolean);
begin
  RequireDatePicker.MonthVisible := AValue;
end;

procedure TCWSDatePicker.SetYearVisible(AValue: Boolean);
begin
  RequireDatePicker.YearVisible := AValue;
end;

procedure TCWSDatePicker.SetMonthFormat(AValue: Integer);
var
  C: TCWSFMXDatePicker;
begin
  if (AValue < Ord(Low(TCWSFMXMonthFormat))) or
    (AValue > Ord(High(TCWSFMXMonthFormat))) then
    raise Exception.Create('Invalid date picker month format.');

  C := RequireDatePicker;
  C.MonthFormat := TCWSFMXMonthFormat(AValue);
end;

procedure TCWSDatePicker.SetHeader(const AValue: WideString);
begin
  RequireDatePicker.Header := AValue;
end;

procedure TCWSDatePicker.SetPlaceholderText(const AValue: WideString);
begin
  RequireDatePicker.PlaceholderText := AValue;
end;

procedure TCWSDatePicker.DropDown(AKeyboard: Boolean);
begin
  RequireDatePicker.DropDown(AKeyboard);
end;

procedure TCWSDatePicker.CloseUp;
begin
  RequireDatePicker.CloseUp;
end;

function TCWSDatePicker.IsDroppedDown: Boolean;
begin
  Result := RequireDatePicker.IsDroppedDown;
end;

procedure TCWSDatePicker.SetOnDateChanged(ACallback: NativeInt);
begin
  FOnDateChangedCallback := ACallback;
  ApplyOnDateChanged;
end;

procedure TCWSDatePicker.SetEnabled(AValue: Boolean);
begin
  RequireDatePicker.Enabled := AValue;
end;

procedure TCWSDatePicker.SetVisible(AValue: Boolean);
begin
  RequireDatePicker.Visible := AValue;
end;

function InitCWSDatePicker: ICWSDatePicker;
begin
  Result := TCWSDatePicker.Create;
end;

exports
  InitCWSDatePicker;

end.
