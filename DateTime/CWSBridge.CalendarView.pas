unit CWSBridge.CalendarView;

interface

uses
  System.Classes,
  CWSFMX.WinUI.CalendarView, CWSFMX.WinUI.CalendarCore;

type
  ICWSCalendarView = interface(IUnknown)
    ['{6E2A9F41-7C53-4D80-B219-5F8A3C6E7042}']
    procedure CreateCalendarView(AParent: NativeInt); stdcall;
    procedure DestroyCalendarView; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetSelectedDate(AValue: Double); stdcall;
    function GetSelectedDate: Double; stdcall;
    function GetSelectedDateText: WideString; stdcall;
    procedure ClearSelection; stdcall;
    procedure SetDisplayDate(AValue: Double); stdcall;
    function GetDisplayDate: Double; stdcall;
    function GetDisplayDateText: WideString; stdcall;
    procedure SetDisplayMode(AValue: Integer); stdcall;
    function GetDisplayMode: Integer; stdcall;
    procedure SetSelectionMode(AValue: Integer); stdcall;
    function GetSelectionMode: Integer; stdcall;
    procedure SetFirstDayOfWeek(AValue: Integer); stdcall;
    function GetFirstDayOfWeek: Integer; stdcall;
    procedure SetMinDate(AValue: Double); stdcall;
    procedure SetMaxDate(AValue: Double); stdcall;
    procedure SetLocale(const AValue: WideString); stdcall;
    procedure SetAnimate(AValue: Boolean); stdcall;
    procedure SetCanFocus(AValue: Boolean); stdcall;
    procedure SetTabStop(AValue: Boolean); stdcall;
    procedure SetFocus; stdcall;
    procedure SetOnSelectedDateChanged(ACallback: NativeInt); stdcall;
    procedure SetOnDisplayDateChanged(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSCalendarView = class;

  TCWSCalendarViewOwner = class(TComponent)
  private
    FWrapper: TCWSCalendarView;
  public
    destructor Destroy; override;
  end;

  TCWSCalendarViewNotifyCallback = procedure; stdcall;

  TCWSCalendarView = class(TInterfacedObject, ICWSCalendarView)
  private
    FCalendarView: TCWSFMXCalendarView;
    FOwner: TCWSCalendarViewOwner;
    FOnSelectedDateChangedCallback: NativeInt;
    FOnDisplayDateChangedCallback: NativeInt;

    function RequireCalendarView: TCWSFMXCalendarView;
    procedure ApplyOnSelectedDateChanged;
    procedure ApplyOnDisplayDateChanged;
    procedure CalendarSelectedDateChanged(Sender: TObject);
    procedure CalendarDisplayDateChanged(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateCalendarView(AParent: NativeInt); stdcall;
    procedure DestroyCalendarView; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetSelectedDate(AValue: Double); stdcall;
    function GetSelectedDate: Double; stdcall;
    function GetSelectedDateText: WideString; stdcall;
    procedure ClearSelection; stdcall;
    procedure SetDisplayDate(AValue: Double); stdcall;
    function GetDisplayDate: Double; stdcall;
    function GetDisplayDateText: WideString; stdcall;
    procedure SetDisplayMode(AValue: Integer); stdcall;
    function GetDisplayMode: Integer; stdcall;
    procedure SetSelectionMode(AValue: Integer); stdcall;
    function GetSelectionMode: Integer; stdcall;
    procedure SetFirstDayOfWeek(AValue: Integer); stdcall;
    function GetFirstDayOfWeek: Integer; stdcall;
    procedure SetMinDate(AValue: Double); stdcall;
    procedure SetMaxDate(AValue: Double); stdcall;
    procedure SetLocale(const AValue: WideString); stdcall;
    procedure SetAnimate(AValue: Boolean); stdcall;
    procedure SetCanFocus(AValue: Boolean); stdcall;
    procedure SetTabStop(AValue: Boolean); stdcall;
    procedure SetFocus; stdcall;
    procedure SetOnSelectedDateChanged(ACallback: NativeInt); stdcall;
    procedure SetOnDisplayDateChanged(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSCalendarView: ICWSCalendarView; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSCalendarViewOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FCalendarView := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnSelectedDateChangedCallback := 0;
    FWrapper.FOnDisplayDateChangedCallback := 0;
  end;

  inherited;
end;

function TCWSCalendarView.RequireCalendarView: TCWSFMXCalendarView;
begin
  if FCalendarView = nil then
    raise Exception.Create('CWStudio calendar view has not been created.');

  Result := FCalendarView;
end;

procedure TCWSCalendarView.ApplyOnSelectedDateChanged;
begin
  if FCalendarView = nil then
    Exit;

  if FOnSelectedDateChangedCallback = 0 then
    FCalendarView.OnSelectedDateChanged := nil
  else
    FCalendarView.OnSelectedDateChanged := CalendarSelectedDateChanged;
end;

procedure TCWSCalendarView.ApplyOnDisplayDateChanged;
begin
  if FCalendarView = nil then
    Exit;

  if FOnDisplayDateChangedCallback = 0 then
    FCalendarView.OnDisplayDateChanged := nil
  else
    FCalendarView.OnDisplayDateChanged := CalendarDisplayDateChanged;
end;

procedure TCWSCalendarView.CalendarSelectedDateChanged(Sender: TObject);
var
  Callback: TCWSCalendarViewNotifyCallback;
begin
  if FOnSelectedDateChangedCallback = 0 then
    Exit;

  Callback := TCWSCalendarViewNotifyCallback
    (Pointer(FOnSelectedDateChangedCallback));
  Callback;
end;

procedure TCWSCalendarView.CalendarDisplayDateChanged(Sender: TObject);
var
  Callback: TCWSCalendarViewNotifyCallback;
begin
  if FOnDisplayDateChangedCallback = 0 then
    Exit;

  Callback := TCWSCalendarViewNotifyCallback
    (Pointer(FOnDisplayDateChangedCallback));
  Callback;
end;

procedure TCWSCalendarView.CreateCalendarView(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FCalendarView <> nil then
    raise Exception.Create('CWStudio calendar view has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSCalendarViewOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FCalendarView := TCWSFMXCalendarView.Create(TComponent(ParentObject));
    FCalendarView.Parent := ParentObject;
    ApplyOnSelectedDateChanged;
    ApplyOnDisplayDateChanged;
  except
    if FCalendarView <> nil then
    begin
      FCalendarView.OnSelectedDateChanged := nil;
      FCalendarView.OnDisplayDateChanged := nil;
      FCalendarView.Free;
      FCalendarView := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSCalendarView.DestroyCalendarView;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FCalendarView <> nil then
  begin
    FCalendarView.OnSelectedDateChanged := nil;
    FCalendarView.OnDisplayDateChanged := nil;
    FCalendarView.Free;
    FCalendarView := nil;
  end;

  FreeAndNil(FOwner);
  FOnSelectedDateChangedCallback := 0;
  FOnDisplayDateChangedCallback := 0;
end;

destructor TCWSCalendarView.Destroy;
begin
  DestroyCalendarView;
  inherited;
end;

procedure TCWSCalendarView.SetPosition(X, Y: Single);
begin
  RequireCalendarView.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSCalendarView.SetBounds(X, Y, AWidth, AHeight: Single);
var
  C: TCWSFMXCalendarView;
begin
  C := RequireCalendarView;
  C.Position.Point := TPointF.Create(X, Y);
  C.Width := AWidth;
  C.Height := AHeight;
end;

procedure TCWSCalendarView.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid calendar view alignment.');

  RequireCalendarView.Align := TAlignLayout(AValue);
end;

procedure TCWSCalendarView.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid calendar view anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireCalendarView.Anchors := Anchors;
end;

procedure TCWSCalendarView.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  C: TCWSFMXCalendarView;
begin
  C := RequireCalendarView;
  C.Margins.Left := ALeft;
  C.Margins.Top := ATop;
  C.Margins.Right := ARight;
  C.Margins.Bottom := ABottom;
end;

procedure TCWSCalendarView.SetSelectedDate(AValue: Double);
begin
  RequireCalendarView.SelectedDate := AValue;
end;

function TCWSCalendarView.GetSelectedDate: Double;
begin
  Result := RequireCalendarView.SelectedDate;
end;

function TCWSCalendarView.GetSelectedDateText: WideString;
var
  D: TDate;
begin
  D := RequireCalendarView.SelectedDate;
  if D = 0 then
    Result := ''
  else
    Result := FormatDateTime('dddd, dd mmmm yyyy', D);
end;

procedure TCWSCalendarView.ClearSelection;
begin
  RequireCalendarView.SelectedDate := 0;
end;

procedure TCWSCalendarView.SetDisplayDate(AValue: Double);
begin
  RequireCalendarView.DisplayDate := AValue;
end;

function TCWSCalendarView.GetDisplayDate: Double;
begin
  Result := RequireCalendarView.DisplayDate;
end;

function TCWSCalendarView.GetDisplayDateText: WideString;
begin
  Result := FormatDateTime('mmmm yyyy', RequireCalendarView.DisplayDate);
end;

procedure TCWSCalendarView.SetDisplayMode(AValue: Integer);
var
  C: TCWSFMXCalendarView;
begin
  if (AValue < Ord(Low(TCWSFMXCalendarMode))) or
    (AValue > Ord(High(TCWSFMXCalendarMode))) then
    raise Exception.Create('Invalid calendar display mode.');

  C := RequireCalendarView;
  C.DisplayMode := TCWSFMXCalendarMode(AValue);
end;

function TCWSCalendarView.GetDisplayMode: Integer;
begin
  Result := Ord(RequireCalendarView.DisplayMode);
end;

procedure TCWSCalendarView.SetSelectionMode(AValue: Integer);
var
  C: TCWSFMXCalendarView;
begin
  if (AValue < Ord(Low(TCWSFMXCalendarSelectionMode))) or
    (AValue > Ord(High(TCWSFMXCalendarSelectionMode))) then
    raise Exception.Create('Invalid calendar selection mode.');

  C := RequireCalendarView;
  C.SelectionMode := TCWSFMXCalendarSelectionMode(AValue);
end;

function TCWSCalendarView.GetSelectionMode: Integer;
begin
  Result := Ord(RequireCalendarView.SelectionMode);
end;

procedure TCWSCalendarView.SetFirstDayOfWeek(AValue: Integer);
var
  C: TCWSFMXCalendarView;
begin
  if (AValue < Ord(Low(TCWSFMXFirstDayOfWeek))) or
    (AValue > Ord(High(TCWSFMXFirstDayOfWeek))) then
    raise Exception.Create('Invalid first day of week.');

  C := RequireCalendarView;
  C.FirstDayOfWeek := TCWSFMXFirstDayOfWeek(AValue);
end;

function TCWSCalendarView.GetFirstDayOfWeek: Integer;
begin
  Result := Ord(RequireCalendarView.FirstDayOfWeek);
end;

procedure TCWSCalendarView.SetMinDate(AValue: Double);
begin
  RequireCalendarView.MinDate := AValue;
end;

procedure TCWSCalendarView.SetMaxDate(AValue: Double);
begin
  RequireCalendarView.MaxDate := AValue;
end;

procedure TCWSCalendarView.SetLocale(const AValue: WideString);
begin
  RequireCalendarView.Locale := AValue;
end;

procedure TCWSCalendarView.SetAnimate(AValue: Boolean);
begin
  RequireCalendarView.Animate := AValue;
end;

procedure TCWSCalendarView.SetCanFocus(AValue: Boolean);
begin
  RequireCalendarView.CanFocus := AValue;
end;

procedure TCWSCalendarView.SetTabStop(AValue: Boolean);
begin
  RequireCalendarView.TabStop := AValue;
end;

procedure TCWSCalendarView.SetFocus;
begin
  RequireCalendarView.SetFocus;
end;

procedure TCWSCalendarView.SetOnSelectedDateChanged(ACallback: NativeInt);
begin
  FOnSelectedDateChangedCallback := ACallback;
  ApplyOnSelectedDateChanged;
end;

procedure TCWSCalendarView.SetOnDisplayDateChanged(ACallback: NativeInt);
begin
  FOnDisplayDateChangedCallback := ACallback;
  ApplyOnDisplayDateChanged;
end;

procedure TCWSCalendarView.SetEnabled(AValue: Boolean);
begin
  RequireCalendarView.Enabled := AValue;
end;

procedure TCWSCalendarView.SetVisible(AValue: Boolean);
begin
  RequireCalendarView.Visible := AValue;
end;

function InitCWSCalendarView: ICWSCalendarView;
begin
  Result := TCWSCalendarView.Create;
end;

exports
  InitCWSCalendarView;

end.
