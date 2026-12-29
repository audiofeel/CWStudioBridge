unit CWSBridge.NumberBox;

interface

uses
  System.Classes,
  CWSFMX.WinUI.NumberBox;

type
  ICWSNumberBox = interface(IUnknown)
    ['{E3A72C91-6D54-4B08-AF39-2C7E5D1B8046}']
    procedure CreateNumberBox(AParent: NativeInt); stdcall;
    procedure DestroyNumberBox; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    function GetText: WideString; stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetPlaceholderText(const AValue: WideString); stdcall;
    procedure SetValue(AValue: Double); stdcall;
    function GetValue: Double; stdcall;
    procedure ClearValue; stdcall;
    function GetHasValue: Boolean; stdcall;
    procedure SetMinimum(AValue: Double); stdcall;
    procedure SetMaximum(AValue: Double); stdcall;
    procedure SetSmallChange(AValue: Double); stdcall;
    procedure SetLargeChange(AValue: Double); stdcall;
    procedure SetAcceptsExpression(AValue: Boolean); stdcall;
    procedure SetIsWrapEnabled(AValue: Boolean); stdcall;
    procedure SetSpinButtonPlacementMode(AValue: Integer); stdcall;
    procedure SetValidationMode(AValue: Integer); stdcall;
    procedure SetFractionDigits(AValue: Integer); stdcall;
    procedure ValidateInput; stdcall;
    procedure StepValue(AChange: Double); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SelectAll; stdcall;
    procedure SetOnChangeTracking(ACallback: NativeInt); stdcall;
    procedure SetOnValueChanged(ACallback: NativeInt); stdcall;
  end;

  TCWSNumberBox = class;

  TCWSNumberBoxOwner = class(TComponent)
  private
    FWrapper: TCWSNumberBox;
  public
    destructor Destroy; override;
  end;

  TCWSNumberBoxCallback = procedure; stdcall;

  TCWSNumberBox = class(TInterfacedObject, ICWSNumberBox)
  private
    FNumberBox: TCWSFMXNumberBox;
    FOwner: TCWSNumberBoxOwner;
    FOnChangeTrackingCallback: NativeInt;
    FOnValueChangedCallback: NativeInt;

    function RequireNumberBox: TCWSFMXNumberBox;
    procedure ApplyCallbacks;
    procedure NumberBoxChangeTracking(Sender: TObject);
    procedure NumberBoxValueChanged(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateNumberBox(AParent: NativeInt); stdcall;
    procedure DestroyNumberBox; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    function GetText: WideString; stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetPlaceholderText(const AValue: WideString); stdcall;
    procedure SetValue(AValue: Double); stdcall;
    function GetValue: Double; stdcall;
    procedure ClearValue; stdcall;
    function GetHasValue: Boolean; stdcall;
    procedure SetMinimum(AValue: Double); stdcall;
    procedure SetMaximum(AValue: Double); stdcall;
    procedure SetSmallChange(AValue: Double); stdcall;
    procedure SetLargeChange(AValue: Double); stdcall;
    procedure SetAcceptsExpression(AValue: Boolean); stdcall;
    procedure SetIsWrapEnabled(AValue: Boolean); stdcall;
    procedure SetSpinButtonPlacementMode(AValue: Integer); stdcall;
    procedure SetValidationMode(AValue: Integer); stdcall;
    procedure SetFractionDigits(AValue: Integer); stdcall;
    procedure ValidateInput; stdcall;
    procedure StepValue(AChange: Double); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SelectAll; stdcall;
    procedure SetOnChangeTracking(ACallback: NativeInt); stdcall;
    procedure SetOnValueChanged(ACallback: NativeInt); stdcall;
  end;

function InitCWSNumberBox: ICWSNumberBox; stdcall;

implementation

uses
  System.SysUtils, System.Types, System.Math, System.UITypes,
  FMX.Types;

destructor TCWSNumberBoxOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FNumberBox := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnChangeTrackingCallback := 0;
    FWrapper.FOnValueChangedCallback := 0;
  end;

  inherited;
end;

function TCWSNumberBox.RequireNumberBox: TCWSFMXNumberBox;
begin
  if FNumberBox = nil then
    raise Exception.Create('CWStudio number box has not been created.');

  Result := FNumberBox;
end;

procedure TCWSNumberBox.ApplyCallbacks;
begin
  if FNumberBox = nil then
    Exit;

  if FOnChangeTrackingCallback = 0 then
    FNumberBox.OnChangeTracking := nil
  else
    FNumberBox.OnChangeTracking := NumberBoxChangeTracking;

  if FOnValueChangedCallback = 0 then
    FNumberBox.OnValueChanged := nil
  else
    FNumberBox.OnValueChanged := NumberBoxValueChanged;
end;

procedure TCWSNumberBox.NumberBoxChangeTracking(Sender: TObject);
var
  Callback: TCWSNumberBoxCallback;
begin
  if FOnChangeTrackingCallback = 0 then
    Exit;

  Callback := TCWSNumberBoxCallback(Pointer(FOnChangeTrackingCallback));
  Callback;
end;

procedure TCWSNumberBox.NumberBoxValueChanged(Sender: TObject);
var
  Callback: TCWSNumberBoxCallback;
begin
  if FOnValueChangedCallback = 0 then
    Exit;

  Callback := TCWSNumberBoxCallback(Pointer(FOnValueChangedCallback));
  Callback;
end;

procedure TCWSNumberBox.CreateNumberBox(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FNumberBox <> nil then
    raise Exception.Create('CWStudio number box has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSNumberBoxOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FNumberBox := TCWSFMXNumberBox.Create(TComponent(ParentObject));
    FNumberBox.Parent := ParentObject;
    ApplyCallbacks;
  except
    if FNumberBox <> nil then
    begin
      FNumberBox.OnChangeTracking := nil;
      FNumberBox.OnValueChanged := nil;
      FNumberBox.Free;
      FNumberBox := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSNumberBox.DestroyNumberBox;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FNumberBox <> nil then
  begin
    FNumberBox.OnChangeTracking := nil;
    FNumberBox.OnValueChanged := nil;
    FNumberBox.Free;
    FNumberBox := nil;
  end;

  FreeAndNil(FOwner);
  FOnChangeTrackingCallback := 0;
  FOnValueChangedCallback := 0;
end;

destructor TCWSNumberBox.Destroy;
begin
  DestroyNumberBox;
  inherited;
end;

procedure TCWSNumberBox.SetPosition(X, Y: Single);
begin
  RequireNumberBox.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSNumberBox.SetBounds(X, Y, AWidth, AHeight: Single);
var
  B: TCWSFMXNumberBox;
begin
  B := RequireNumberBox;
  B.Position.Point := TPointF.Create(X, Y);
  B.Width := AWidth;
  B.Height := AHeight;
end;

procedure TCWSNumberBox.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid number box alignment.');

  RequireNumberBox.Align := TAlignLayout(AValue);
end;

procedure TCWSNumberBox.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid number box anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireNumberBox.Anchors := Anchors;
end;

procedure TCWSNumberBox.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  B: TCWSFMXNumberBox;
begin
  B := RequireNumberBox;
  B.Margins.Left := ALeft;
  B.Margins.Top := ATop;
  B.Margins.Right := ARight;
  B.Margins.Bottom := ABottom;
end;

procedure TCWSNumberBox.SetAutoSize(AValue: Boolean);
begin
  RequireNumberBox.AutoSize := AValue;
end;

procedure TCWSNumberBox.SetText(const AValue: WideString);
begin
  RequireNumberBox.Text := AValue;
end;

function TCWSNumberBox.GetText: WideString;
begin
  Result := RequireNumberBox.Text;
end;

procedure TCWSNumberBox.SetHeader(const AValue: WideString);
begin
  RequireNumberBox.Header := AValue;
end;

procedure TCWSNumberBox.SetPlaceholderText(const AValue: WideString);
begin
  RequireNumberBox.PlaceholderText := AValue;
end;

procedure TCWSNumberBox.SetValue(AValue: Double);
begin
  RequireNumberBox.Value := AValue;
end;

function TCWSNumberBox.GetValue: Double;
begin
  Result := RequireNumberBox.Value;
end;

procedure TCWSNumberBox.ClearValue;
begin
  RequireNumberBox.Value := NaN;
end;

function TCWSNumberBox.GetHasValue: Boolean;
begin
  Result := not IsNan(RequireNumberBox.Value);
end;

procedure TCWSNumberBox.SetMinimum(AValue: Double);
begin
  RequireNumberBox.Minimum := AValue;
end;

procedure TCWSNumberBox.SetMaximum(AValue: Double);
begin
  RequireNumberBox.Maximum := AValue;
end;

procedure TCWSNumberBox.SetSmallChange(AValue: Double);
begin
  RequireNumberBox.SmallChange := AValue;
end;

procedure TCWSNumberBox.SetLargeChange(AValue: Double);
begin
  RequireNumberBox.LargeChange := AValue;
end;

procedure TCWSNumberBox.SetAcceptsExpression(AValue: Boolean);
begin
  RequireNumberBox.AcceptsExpression := AValue;
end;

procedure TCWSNumberBox.SetIsWrapEnabled(AValue: Boolean);
begin
  RequireNumberBox.IsWrapEnabled := AValue;
end;

procedure TCWSNumberBox.SetSpinButtonPlacementMode(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXNumberBoxSpinMode))) or
    (AValue > Ord(High(TCWSFMXNumberBoxSpinMode))) then
    raise Exception.Create('Invalid number box spin button placement mode.');

  RequireNumberBox.SpinButtonPlacementMode := TCWSFMXNumberBoxSpinMode(AValue);
end;

procedure TCWSNumberBox.SetValidationMode(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXNumberBoxValidation))) or
    (AValue > Ord(High(TCWSFMXNumberBoxValidation))) then
    raise Exception.Create('Invalid number box validation mode.');

  RequireNumberBox.ValidationMode := TCWSFMXNumberBoxValidation(AValue);
end;

procedure TCWSNumberBox.SetFractionDigits(AValue: Integer);
begin
  RequireNumberBox.FractionDigits := AValue;
end;

procedure TCWSNumberBox.ValidateInput;
begin
  RequireNumberBox.ValidateInput;
end;

procedure TCWSNumberBox.StepValue(AChange: Double);
begin
  RequireNumberBox.StepValue(AChange);
end;

procedure TCWSNumberBox.SetEnabled(AValue: Boolean);
begin
  RequireNumberBox.Enabled := AValue;
end;

procedure TCWSNumberBox.SetVisible(AValue: Boolean);
begin
  RequireNumberBox.Visible := AValue;
end;

procedure TCWSNumberBox.SelectAll;
begin
  RequireNumberBox.SelectAll;
end;

procedure TCWSNumberBox.SetOnChangeTracking(ACallback: NativeInt);
begin
  FOnChangeTrackingCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSNumberBox.SetOnValueChanged(ACallback: NativeInt);
begin
  FOnValueChangedCallback := ACallback;
  ApplyCallbacks;
end;

function InitCWSNumberBox: ICWSNumberBox;
begin
  Result := TCWSNumberBox.Create;
end;

exports
  InitCWSNumberBox;

end.
