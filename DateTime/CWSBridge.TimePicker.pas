unit CWSBridge.TimePicker;

interface

uses
  System.Classes,
  CWSFMX.WinUI.TimePicker;

type
  ICWSTimePicker = interface(IUnknown)
    ['{D7A21C84-5B39-4E60-9F12-8C3A6D5E704B}']
    procedure CreateTimePicker(AParent: NativeInt); stdcall;
    procedure DestroyTimePicker; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetTime(AValue: Double); stdcall;
    function GetTime: Double; stdcall;
    function GetTimeText: WideString; stdcall;
    procedure ClearTime; stdcall;
    procedure SetHasTime(AValue: Boolean); stdcall;
    function GetHasTime: Boolean; stdcall;
    procedure SetClockIdentifier(AValue: Integer); stdcall;
    function GetClockIdentifier: Integer; stdcall;
    function GetIs24Hour: Boolean; stdcall;
    procedure SetMinuteIncrement(AValue: Integer); stdcall;
    function GetMinuteIncrement: Integer; stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure DropDown(AKeyboard: Boolean); stdcall;
    procedure CloseUp; stdcall;
    function IsDroppedDown: Boolean; stdcall;
    procedure SetCanFocus(AValue: Boolean); stdcall;
    procedure SetTabStop(AValue: Boolean); stdcall;
    procedure SetFocus; stdcall;
    procedure SetOnTimeChanged(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSTimePicker = class;

  TCWSTimePickerOwner = class(TComponent)
  private
    FWrapper: TCWSTimePicker;
  public
    destructor Destroy; override;
  end;

  TCWSTimePickerChangeCallback = procedure; stdcall;

  TCWSTimePicker = class(TInterfacedObject, ICWSTimePicker)
  private
    FTimePicker: TCWSFMXTimePicker;
    FOwner: TCWSTimePickerOwner;
    FOnTimeChangedCallback: NativeInt;

    function RequireTimePicker: TCWSFMXTimePicker;
    procedure ApplyOnTimeChanged;
    procedure TimePickerTimeChanged(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateTimePicker(AParent: NativeInt); stdcall;
    procedure DestroyTimePicker; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetTime(AValue: Double); stdcall;
    function GetTime: Double; stdcall;
    function GetTimeText: WideString; stdcall;
    procedure ClearTime; stdcall;
    procedure SetHasTime(AValue: Boolean); stdcall;
    function GetHasTime: Boolean; stdcall;
    procedure SetClockIdentifier(AValue: Integer); stdcall;
    function GetClockIdentifier: Integer; stdcall;
    function GetIs24Hour: Boolean; stdcall;
    procedure SetMinuteIncrement(AValue: Integer); stdcall;
    function GetMinuteIncrement: Integer; stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure DropDown(AKeyboard: Boolean); stdcall;
    procedure CloseUp; stdcall;
    function IsDroppedDown: Boolean; stdcall;
    procedure SetCanFocus(AValue: Boolean); stdcall;
    procedure SetTabStop(AValue: Boolean); stdcall;
    procedure SetFocus; stdcall;
    procedure SetOnTimeChanged(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSTimePicker: ICWSTimePicker; stdcall;

implementation

uses
  System.SysUtils, System.Types, System.DateUtils, System.UITypes,
  FMX.Types;

destructor TCWSTimePickerOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FTimePicker := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnTimeChangedCallback := 0;
  end;

  inherited;
end;

function TCWSTimePicker.RequireTimePicker: TCWSFMXTimePicker;
begin
  if FTimePicker = nil then
    raise Exception.Create('CWStudio time picker has not been created.');

  Result := FTimePicker;
end;

procedure TCWSTimePicker.ApplyOnTimeChanged;
begin
  if FTimePicker = nil then
    Exit;

  if FOnTimeChangedCallback = 0 then
    FTimePicker.OnTimeChanged := nil
  else
    FTimePicker.OnTimeChanged := TimePickerTimeChanged;
end;

procedure TCWSTimePicker.TimePickerTimeChanged(Sender: TObject);
var
  Callback: TCWSTimePickerChangeCallback;
begin
  if FOnTimeChangedCallback = 0 then
    Exit;

  Callback := TCWSTimePickerChangeCallback(Pointer(FOnTimeChangedCallback));
  Callback;
end;

procedure TCWSTimePicker.CreateTimePicker(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FTimePicker <> nil then
    raise Exception.Create('CWStudio time picker has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSTimePickerOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FTimePicker := TCWSFMXTimePicker.Create(TComponent(ParentObject));
    FTimePicker.Parent := ParentObject;
    ApplyOnTimeChanged;
  except
    if FTimePicker <> nil then
    begin
      FTimePicker.OnTimeChanged := nil;
      FTimePicker.CloseUp;
      FTimePicker.Free;
      FTimePicker := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSTimePicker.DestroyTimePicker;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FTimePicker <> nil then
  begin
    FTimePicker.OnTimeChanged := nil;
    FTimePicker.CloseUp;
    FTimePicker.Free;
    FTimePicker := nil;
  end;

  FreeAndNil(FOwner);
  FOnTimeChangedCallback := 0;
end;

destructor TCWSTimePicker.Destroy;
begin
  DestroyTimePicker;
  inherited;
end;

procedure TCWSTimePicker.SetPosition(X, Y: Single);
begin
  RequireTimePicker.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSTimePicker.SetBounds(X, Y, AWidth, AHeight: Single);
var
  C: TCWSFMXTimePicker;
begin
  C := RequireTimePicker;
  C.Position.Point := TPointF.Create(X, Y);
  C.Width := AWidth;
  C.Height := AHeight;
end;

procedure TCWSTimePicker.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid time picker alignment.');

  RequireTimePicker.Align := TAlignLayout(AValue);
end;

procedure TCWSTimePicker.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid time picker anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireTimePicker.Anchors := Anchors;
end;

procedure TCWSTimePicker.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  C: TCWSFMXTimePicker;
begin
  C := RequireTimePicker;
  C.Margins.Left := ALeft;
  C.Margins.Top := ATop;
  C.Margins.Right := ARight;
  C.Margins.Bottom := ABottom;
end;

procedure TCWSTimePicker.SetAutoSize(AValue: Boolean);
begin
  RequireTimePicker.AutoSize := AValue;
end;

procedure TCWSTimePicker.SetTime(AValue: Double);
begin
  RequireTimePicker.Time := AValue;
end;

function TCWSTimePicker.GetTime: Double;
var
  C: TCWSFMXTimePicker;
begin
  C := RequireTimePicker;
  if C.HasTime then
    Result := C.Time
  else
    Result := 0;
end;

function TCWSTimePicker.GetTimeText: WideString;
var
  C: TCWSFMXTimePicker;
  H, M: Integer;
  Suffix: string;
begin
  C := RequireTimePicker;
  if not C.HasTime then
    Exit('');

  H := HourOf(C.Time);
  M := MinuteOf(C.Time);

  if C.Is24Hour then
    Result := Format('%.2d:%.2d', [H, M])
  else
  begin
    if H >= 12 then
    begin
      H := H mod 12;
      Suffix := FormatSettings.TimePMString;
      if Suffix = '' then
        Suffix := 'PM';
    end
    else
    begin
      Suffix := FormatSettings.TimeAMString;
      if Suffix = '' then
        Suffix := 'AM';
    end;

    if H = 0 then
      H := 12;

    Result := Format('%d:%.2d %s', [H, M, Suffix]);
  end;
end;

procedure TCWSTimePicker.ClearTime;
begin
  RequireTimePicker.ClearTime;
end;

procedure TCWSTimePicker.SetHasTime(AValue: Boolean);
begin
  RequireTimePicker.HasTime := AValue;
end;

function TCWSTimePicker.GetHasTime: Boolean;
begin
  Result := RequireTimePicker.HasTime;
end;

procedure TCWSTimePicker.SetClockIdentifier(AValue: Integer);
var
  C: TCWSFMXTimePicker;
begin
  if (AValue < Ord(Low(TCWSFMXClockIdentifier))) or
    (AValue > Ord(High(TCWSFMXClockIdentifier))) then
    raise Exception.Create('Invalid time picker clock identifier.');

  C := RequireTimePicker;
  C.ClockIdentifier := TCWSFMXClockIdentifier(AValue);
end;

function TCWSTimePicker.GetClockIdentifier: Integer;
begin
  Result := Ord(RequireTimePicker.ClockIdentifier);
end;

function TCWSTimePicker.GetIs24Hour: Boolean;
begin
  Result := RequireTimePicker.Is24Hour;
end;

procedure TCWSTimePicker.SetMinuteIncrement(AValue: Integer);
begin
  RequireTimePicker.MinuteIncrement := AValue;
end;

function TCWSTimePicker.GetMinuteIncrement: Integer;
begin
  Result := RequireTimePicker.MinuteIncrement;
end;

procedure TCWSTimePicker.SetHeader(const AValue: WideString);
begin
  RequireTimePicker.Header := AValue;
end;

procedure TCWSTimePicker.DropDown(AKeyboard: Boolean);
begin
  RequireTimePicker.DropDown(AKeyboard);
end;

procedure TCWSTimePicker.CloseUp;
begin
  RequireTimePicker.CloseUp;
end;

function TCWSTimePicker.IsDroppedDown: Boolean;
begin
  Result := RequireTimePicker.IsDroppedDown;
end;

procedure TCWSTimePicker.SetCanFocus(AValue: Boolean);
begin
  RequireTimePicker.CanFocus := AValue;
end;

procedure TCWSTimePicker.SetTabStop(AValue: Boolean);
begin
  RequireTimePicker.TabStop := AValue;
end;

procedure TCWSTimePicker.SetFocus;
begin
  RequireTimePicker.SetFocus;
end;

procedure TCWSTimePicker.SetOnTimeChanged(ACallback: NativeInt);
begin
  FOnTimeChangedCallback := ACallback;
  ApplyOnTimeChanged;
end;

procedure TCWSTimePicker.SetEnabled(AValue: Boolean);
begin
  RequireTimePicker.Enabled := AValue;
end;

procedure TCWSTimePicker.SetVisible(AValue: Boolean);
begin
  RequireTimePicker.Visible := AValue;
end;

function InitCWSTimePicker: ICWSTimePicker;
begin
  Result := TCWSTimePicker.Create;
end;

exports
  InitCWSTimePicker;

end.
