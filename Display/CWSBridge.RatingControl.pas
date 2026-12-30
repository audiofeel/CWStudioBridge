unit CWSBridge.RatingControl;

interface

uses
  System.Classes,
  CWSFMX.WinUI.RatingControl;

type
  ICWSRatingControl = interface(IUnknown)
    ['{D4A8F271-6C35-4E91-B82D-5F7A3C9E1046}']
    procedure CreateRatingControl(AParent: NativeInt); stdcall;
    procedure DestroyRatingControl; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetValue(AValue: Double); stdcall;
    function GetValue: Double; stdcall;
    procedure SetPlaceholderValue(AValue: Double); stdcall;
    procedure SetMaxRating(AValue: Integer); stdcall;
    procedure SetHalfRating(AValue: Boolean); stdcall;
    procedure SetIsClearEnabled(AValue: Boolean); stdcall;
    procedure SetIsReadOnly(AValue: Boolean); stdcall;
    procedure SetCaption(const AValue: WideString); stdcall;
    procedure SetUnsetColor(AValue: Cardinal); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetOnValueChanged(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSRatingControl = class;

  TCWSRatingControlOwner = class(TComponent)
  private
    FWrapper: TCWSRatingControl;
  public
    destructor Destroy; override;
  end;

  TCWSRatingControlChangeCallback = procedure; stdcall;

  TCWSRatingControl = class(TInterfacedObject, ICWSRatingControl)
  private
    FRatingControl: TCWSFMXRatingControl;
    FOwner: TCWSRatingControlOwner;
    FOnValueChangedCallback: NativeInt;

    function RequireRatingControl: TCWSFMXRatingControl;
    procedure ApplyOnValueChanged;
    procedure RatingValueChanged(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateRatingControl(AParent: NativeInt); stdcall;
    procedure DestroyRatingControl; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetValue(AValue: Double); stdcall;
    function GetValue: Double; stdcall;
    procedure SetPlaceholderValue(AValue: Double); stdcall;
    procedure SetMaxRating(AValue: Integer); stdcall;
    procedure SetHalfRating(AValue: Boolean); stdcall;
    procedure SetIsClearEnabled(AValue: Boolean); stdcall;
    procedure SetIsReadOnly(AValue: Boolean); stdcall;
    procedure SetCaption(const AValue: WideString); stdcall;
    procedure SetUnsetColor(AValue: Cardinal); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetOnValueChanged(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSRatingControl: ICWSRatingControl; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSRatingControlOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FRatingControl := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnValueChangedCallback := 0;
  end;

  inherited;
end;

function TCWSRatingControl.RequireRatingControl: TCWSFMXRatingControl;
begin
  if FRatingControl = nil then
    raise Exception.Create('CWStudio rating control has not been created.');

  Result := FRatingControl;
end;

procedure TCWSRatingControl.ApplyOnValueChanged;
begin
  if FRatingControl = nil then
    Exit;

  if FOnValueChangedCallback = 0 then
    FRatingControl.OnValueChanged := nil
  else
    FRatingControl.OnValueChanged := RatingValueChanged;
end;

procedure TCWSRatingControl.RatingValueChanged(Sender: TObject);
var
  Callback: TCWSRatingControlChangeCallback;
begin
  if FOnValueChangedCallback = 0 then
    Exit;

  Callback := TCWSRatingControlChangeCallback(Pointer(FOnValueChangedCallback));
  Callback;
end;

procedure TCWSRatingControl.CreateRatingControl(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FRatingControl <> nil then
    raise Exception.Create('CWStudio rating control has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSRatingControlOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FRatingControl := TCWSFMXRatingControl.Create(TComponent(ParentObject));
    FRatingControl.Parent := ParentObject;
    ApplyOnValueChanged;
  except
    if FRatingControl <> nil then
    begin
      FRatingControl.OnValueChanged := nil;
      FRatingControl.Free;
      FRatingControl := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSRatingControl.DestroyRatingControl;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FRatingControl <> nil then
  begin
    FRatingControl.OnValueChanged := nil;
    FRatingControl.Free;
    FRatingControl := nil;
  end;

  FreeAndNil(FOwner);
  FOnValueChangedCallback := 0;
end;

destructor TCWSRatingControl.Destroy;
begin
  DestroyRatingControl;
  inherited;
end;

procedure TCWSRatingControl.SetPosition(X, Y: Single);
begin
  RequireRatingControl.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSRatingControl.SetBounds(X, Y, AWidth, AHeight: Single);
var
  R: TCWSFMXRatingControl;
begin
  R := RequireRatingControl;
  R.Position.Point := TPointF.Create(X, Y);
  R.Width := AWidth;
  R.Height := AHeight;
end;

procedure TCWSRatingControl.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid rating control alignment.');

  RequireRatingControl.Align := TAlignLayout(AValue);
end;

procedure TCWSRatingControl.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid rating control anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireRatingControl.Anchors := Anchors;
end;

procedure TCWSRatingControl.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  R: TCWSFMXRatingControl;
begin
  R := RequireRatingControl;
  R.Margins.Left := ALeft;
  R.Margins.Top := ATop;
  R.Margins.Right := ARight;
  R.Margins.Bottom := ABottom;
end;

procedure TCWSRatingControl.SetValue(AValue: Double);
begin
  RequireRatingControl.Value := AValue;
end;

function TCWSRatingControl.GetValue: Double;
begin
  Result := RequireRatingControl.Value;
end;

procedure TCWSRatingControl.SetPlaceholderValue(AValue: Double);
begin
  RequireRatingControl.PlaceholderValue := AValue;
end;

procedure TCWSRatingControl.SetMaxRating(AValue: Integer);
begin
  RequireRatingControl.MaxRating := AValue;
end;

procedure TCWSRatingControl.SetHalfRating(AValue: Boolean);
begin
  RequireRatingControl.HalfRating := AValue;
end;

procedure TCWSRatingControl.SetIsClearEnabled(AValue: Boolean);
begin
  RequireRatingControl.IsClearEnabled := AValue;
end;

procedure TCWSRatingControl.SetIsReadOnly(AValue: Boolean);
begin
  RequireRatingControl.IsReadOnly := AValue;
end;

procedure TCWSRatingControl.SetCaption(const AValue: WideString);
begin
  RequireRatingControl.Caption := AValue;
end;

procedure TCWSRatingControl.SetUnsetColor(AValue: Cardinal);
begin
  RequireRatingControl.UnsetColor := TAlphaColor(AValue);
end;

procedure TCWSRatingControl.SetAccentColor(AValue: Cardinal);
begin
  RequireRatingControl.AccentColor := TAlphaColor(AValue);
end;

procedure TCWSRatingControl.SetAutoSize(AValue: Boolean);
begin
  RequireRatingControl.AutoSize := AValue;
end;

procedure TCWSRatingControl.SetOnValueChanged(ACallback: NativeInt);
begin
  FOnValueChangedCallback := ACallback;
  ApplyOnValueChanged;
end;

procedure TCWSRatingControl.SetEnabled(AValue: Boolean);
begin
  RequireRatingControl.Enabled := AValue;
end;

procedure TCWSRatingControl.SetVisible(AValue: Boolean);
begin
  RequireRatingControl.Visible := AValue;
end;

function InitCWSRatingControl: ICWSRatingControl;
begin
  Result := TCWSRatingControl.Create;
end;

exports
  InitCWSRatingControl;

end.
