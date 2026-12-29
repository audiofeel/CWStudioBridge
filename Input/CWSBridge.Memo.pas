unit CWSBridge.Memo;

interface

uses
  System.Classes,
  CWSFMX.WinUI.Memo;

type
  ICWSMemo = interface(IUnknown)
    ['{D61A8F42-3C75-4E91-B207-5F8D2A6C9043}']
    procedure CreateMemo(AParent: NativeInt); stdcall;
    procedure DestroyMemo; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    function GetText: WideString; stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetPlaceholderText(const AValue: WideString); stdcall;
    procedure SetMaxLength(AValue: Integer); stdcall;
    procedure SetReadOnly(AValue: Boolean); stdcall;
    procedure SetWordWrap(AValue: Boolean); stdcall;
    procedure SetSmoothScrolling(AValue: Boolean); stdcall;
    procedure Clear; stdcall;
    procedure SelectAll; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
    procedure SetOnChangeTracking(ACallback: NativeInt); stdcall;
  end;

  TCWSMemo = class;

  TCWSMemoOwner = class(TComponent)
  private
    FWrapper: TCWSMemo;
  public
    destructor Destroy; override;
  end;

  TCWSMemoCallback = procedure; stdcall;

  TCWSMemo = class(TInterfacedObject, ICWSMemo)
  private
    FMemo: TCWSFMXMemo;
    FOwner: TCWSMemoOwner;
    FOnChangeCallback: NativeInt;
    FOnChangeTrackingCallback: NativeInt;

    function RequireMemo: TCWSFMXMemo;
    procedure ApplyCallbacks;
    procedure MemoChange(Sender: TObject);
    procedure MemoChangeTracking(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateMemo(AParent: NativeInt); stdcall;
    procedure DestroyMemo; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    function GetText: WideString; stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetPlaceholderText(const AValue: WideString); stdcall;
    procedure SetMaxLength(AValue: Integer); stdcall;
    procedure SetReadOnly(AValue: Boolean); stdcall;
    procedure SetWordWrap(AValue: Boolean); stdcall;
    procedure SetSmoothScrolling(AValue: Boolean); stdcall;
    procedure Clear; stdcall;
    procedure SelectAll; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
    procedure SetOnChangeTracking(ACallback: NativeInt); stdcall;
  end;

function InitCWSMemo: ICWSMemo; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSMemoOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FMemo := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnChangeCallback := 0;
    FWrapper.FOnChangeTrackingCallback := 0;
  end;

  inherited;
end;

function TCWSMemo.RequireMemo: TCWSFMXMemo;
begin
  if FMemo = nil then
    raise Exception.Create('CWStudio memo has not been created.');

  Result := FMemo;
end;

procedure TCWSMemo.ApplyCallbacks;
begin
  if FMemo = nil then
    Exit;

  if FOnChangeCallback = 0 then
    FMemo.OnChange := nil
  else
    FMemo.OnChange := MemoChange;

  if FOnChangeTrackingCallback = 0 then
    FMemo.OnChangeTracking := nil
  else
    FMemo.OnChangeTracking := MemoChangeTracking;
end;

procedure TCWSMemo.MemoChange(Sender: TObject);
var
  Callback: TCWSMemoCallback;
begin
  if FOnChangeCallback = 0 then
    Exit;

  Callback := TCWSMemoCallback(Pointer(FOnChangeCallback));
  Callback;
end;

procedure TCWSMemo.MemoChangeTracking(Sender: TObject);
var
  Callback: TCWSMemoCallback;
begin
  if FOnChangeTrackingCallback = 0 then
    Exit;

  Callback := TCWSMemoCallback(Pointer(FOnChangeTrackingCallback));
  Callback;
end;

procedure TCWSMemo.CreateMemo(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FMemo <> nil then
    raise Exception.Create('CWStudio memo has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSMemoOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FMemo := TCWSFMXMemo.Create(TComponent(ParentObject));
    FMemo.Parent := ParentObject;
    ApplyCallbacks;
  except
    if FMemo <> nil then
    begin
      FMemo.OnChange := nil;
      FMemo.OnChangeTracking := nil;
      FMemo.Free;
      FMemo := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSMemo.DestroyMemo;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FMemo <> nil then
  begin
    FMemo.OnChange := nil;
    FMemo.OnChangeTracking := nil;
    FMemo.Free;
    FMemo := nil;
  end;

  FreeAndNil(FOwner);
  FOnChangeCallback := 0;
  FOnChangeTrackingCallback := 0;
end;

destructor TCWSMemo.Destroy;
begin
  DestroyMemo;
  inherited;
end;

procedure TCWSMemo.SetPosition(X, Y: Single);
begin
  RequireMemo.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSMemo.SetBounds(X, Y, AWidth, AHeight: Single);
var
  M: TCWSFMXMemo;
begin
  M := RequireMemo;
  M.Position.Point := TPointF.Create(X, Y);
  M.Width := AWidth;
  M.Height := AHeight;
end;

procedure TCWSMemo.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid memo alignment.');

  RequireMemo.Align := TAlignLayout(AValue);
end;

procedure TCWSMemo.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid memo anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireMemo.Anchors := Anchors;
end;

procedure TCWSMemo.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  M: TCWSFMXMemo;
begin
  M := RequireMemo;
  M.Margins.Left := ALeft;
  M.Margins.Top := ATop;
  M.Margins.Right := ARight;
  M.Margins.Bottom := ABottom;
end;

procedure TCWSMemo.SetText(const AValue: WideString);
begin
  RequireMemo.Text := AValue;
end;

function TCWSMemo.GetText: WideString;
begin
  Result := RequireMemo.Text;
end;

procedure TCWSMemo.SetHeader(const AValue: WideString);
begin
  RequireMemo.Header := AValue;
end;

procedure TCWSMemo.SetPlaceholderText(const AValue: WideString);
begin
  RequireMemo.PlaceholderText := AValue;
end;

procedure TCWSMemo.SetMaxLength(AValue: Integer);
begin
  RequireMemo.MaxLength := AValue;
end;

procedure TCWSMemo.SetReadOnly(AValue: Boolean);
begin
  RequireMemo.ReadOnly := AValue;
end;

procedure TCWSMemo.SetWordWrap(AValue: Boolean);
begin
  RequireMemo.WordWrap := AValue;
end;

procedure TCWSMemo.SetSmoothScrolling(AValue: Boolean);
begin
  RequireMemo.SmoothScrolling := AValue;
end;

procedure TCWSMemo.Clear;
begin
  RequireMemo.Clear;
end;

procedure TCWSMemo.SelectAll;
begin
  RequireMemo.SelectAll;
end;

procedure TCWSMemo.SetEnabled(AValue: Boolean);
begin
  RequireMemo.Enabled := AValue;
end;

procedure TCWSMemo.SetVisible(AValue: Boolean);
begin
  RequireMemo.Visible := AValue;
end;

procedure TCWSMemo.SetOnChange(ACallback: NativeInt);
begin
  FOnChangeCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSMemo.SetOnChangeTracking(ACallback: NativeInt);
begin
  FOnChangeTrackingCallback := ACallback;
  ApplyCallbacks;
end;

function InitCWSMemo: ICWSMemo;
begin
  Result := TCWSMemo.Create;
end;

exports
  InitCWSMemo;

end.
