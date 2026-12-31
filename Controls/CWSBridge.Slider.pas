unit CWSBridge.Slider;

interface

uses
  System.Classes,
  CWSFMX.WinUI.Slider;

type
  ICWSSlider = interface(IUnknown)
    ['{D5C2A84E-9B71-4F36-8C20-6A3E5D7B1F94}']
    procedure CreateSlider(AParent: NativeInt); stdcall;
    procedure DestroySlider; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetMinimum(AValue: Double); stdcall;
    procedure SetMaximum(AValue: Double); stdcall;
    procedure SetValue(AValue: Double); stdcall;
    function GetValue: Double; stdcall;
    procedure SetStepFrequency(AValue: Double); stdcall;
    procedure SetSmallChange(AValue: Double); stdcall;
    procedure SetLargeChange(AValue: Double); stdcall;
    procedure SetTickFrequency(AValue: Double); stdcall;
    procedure SetTickPlacement(AValue: Integer); stdcall;
    procedure SetSnapsTo(AValue: Integer); stdcall;
    procedure SetOrientation(AValue: Integer); stdcall;
    procedure SetIsDirectionReversed(AValue: Boolean); stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSSlider = class;

  TCWSSliderOwner = class(TComponent)
  private
    FWrapper: TCWSSlider;
  public
    destructor Destroy; override;
  end;

  TCWSSliderChangeCallback = procedure; stdcall;

  TCWSSlider = class(TInterfacedObject, ICWSSlider)
  private
    FSlider: TCWSFMXSlider;
    FOwner: TCWSSliderOwner;
    FOnChangeCallback: NativeInt;

    function RequireSlider: TCWSFMXSlider;
    procedure ApplyOnChange;
    procedure SliderChange(Sender: TObject);

  public
    destructor Destroy; override;

    procedure CreateSlider(AParent: NativeInt); stdcall;
    procedure DestroySlider; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetMinimum(AValue: Double); stdcall;
    procedure SetMaximum(AValue: Double); stdcall;
    procedure SetValue(AValue: Double); stdcall;
    function GetValue: Double; stdcall;
    procedure SetStepFrequency(AValue: Double); stdcall;
    procedure SetSmallChange(AValue: Double); stdcall;
    procedure SetLargeChange(AValue: Double); stdcall;
    procedure SetTickFrequency(AValue: Double); stdcall;
    procedure SetTickPlacement(AValue: Integer); stdcall;
    procedure SetSnapsTo(AValue: Integer); stdcall;
    procedure SetOrientation(AValue: Integer); stdcall;
    procedure SetIsDirectionReversed(AValue: Boolean); stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSSlider: ICWSSlider; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

type
  TCWSBridgeSlider = class(TCWSFMXSlider)
  public
    procedure InitializeVisualState;
  end;

procedure TCWSBridgeSlider.InitializeVisualState;
begin
  StateChanged(False);
end;

destructor TCWSSliderOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FSlider := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnChangeCallback := 0;
  end;

  inherited;
end;

function TCWSSlider.RequireSlider: TCWSFMXSlider;
begin
  if FSlider = nil then
    raise Exception.Create('CWStudio slider has not been created.');

  Result := FSlider;
end;

procedure TCWSSlider.ApplyOnChange;
begin
  if FSlider = nil then
    Exit;

  if FOnChangeCallback = 0 then
    FSlider.OnChange := nil
  else
    FSlider.OnChange := SliderChange;
end;

procedure TCWSSlider.SliderChange(Sender: TObject);
var
  Callback: TCWSSliderChangeCallback;
begin
  if FOnChangeCallback = 0 then
    Exit;

  Callback := TCWSSliderChangeCallback(Pointer(FOnChangeCallback));
  Callback;
end;

procedure TCWSSlider.CreateSlider(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FSlider <> nil then
    raise Exception.Create('CWStudio slider has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));

  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSSliderOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FSlider := TCWSFMXSlider.Create(TComponent(ParentObject));
    FSlider.Parent := ParentObject;

    TCWSBridgeSlider(FSlider).InitializeVisualState;

    ApplyOnChange;
  except
    if FSlider <> nil then
    begin
      FSlider.OnChange := nil;
      FSlider.Free;
      FSlider := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSSlider.DestroySlider;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FSlider <> nil then
  begin
    FSlider.OnChange := nil;
    FSlider.Free;
    FSlider := nil;
  end;

  FreeAndNil(FOwner);
  FOnChangeCallback := 0;
end;

destructor TCWSSlider.Destroy;
begin
  DestroySlider;
  inherited;
end;

procedure TCWSSlider.SetPosition(X, Y: Single);
begin
  RequireSlider.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSSlider.SetSize(AWidth, AHeight: Single);
var
  S: TCWSFMXSlider;
begin
  S := RequireSlider;
  S.Width := AWidth;
  S.Height := AHeight;
end;

procedure TCWSSlider.SetBounds(X, Y, AWidth, AHeight: Single);
var
  S: TCWSFMXSlider;
begin
  S := RequireSlider;
  S.Position.Point := TPointF.Create(X, Y);
  S.Width := AWidth;
  S.Height := AHeight;
end;

procedure TCWSSlider.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid slider alignment.');

  RequireSlider.Align := TAlignLayout(AValue);
end;

procedure TCWSSlider.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid slider anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireSlider.Anchors := Anchors;
end;

procedure TCWSSlider.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  S: TCWSFMXSlider;
begin
  S := RequireSlider;
  S.Margins.Left := ALeft;
  S.Margins.Top := ATop;
  S.Margins.Right := ARight;
  S.Margins.Bottom := ABottom;
end;

procedure TCWSSlider.SetAutoSize(AValue: Boolean);
begin
  RequireSlider.AutoSize := AValue;
end;

procedure TCWSSlider.SetHeader(const AValue: WideString);
begin
  RequireSlider.Header := AValue;
end;

procedure TCWSSlider.SetTextColor(AValue: Cardinal);
begin
  RequireSlider.TextColor := TAlphaColor(AValue);
end;

procedure TCWSSlider.SetAccentColor(AValue: Cardinal);
begin
  RequireSlider.AccentColor := TAlphaColor(AValue);
end;

procedure TCWSSlider.SetAnimations(AValue: Boolean);
begin
  RequireSlider.Animations := AValue;
end;

procedure TCWSSlider.SetMinimum(AValue: Double);
begin
  RequireSlider.Minimum := AValue;
end;

procedure TCWSSlider.SetMaximum(AValue: Double);
begin
  RequireSlider.Maximum := AValue;
end;

procedure TCWSSlider.SetValue(AValue: Double);
begin
  RequireSlider.Value := AValue;
end;

function TCWSSlider.GetValue: Double;
begin
  Result := RequireSlider.Value;
end;

procedure TCWSSlider.SetStepFrequency(AValue: Double);
begin
  RequireSlider.StepFrequency := AValue;
end;

procedure TCWSSlider.SetSmallChange(AValue: Double);
begin
  RequireSlider.SmallChange := AValue;
end;

procedure TCWSSlider.SetLargeChange(AValue: Double);
begin
  RequireSlider.LargeChange := AValue;
end;

procedure TCWSSlider.SetTickFrequency(AValue: Double);
begin
  RequireSlider.TickFrequency := AValue;
end;

procedure TCWSSlider.SetTickPlacement(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXSliderTickPlacement))) or
    (AValue > Ord(High(TCWSFMXSliderTickPlacement))) then
    raise Exception.Create('Invalid slider tick placement.');

  RequireSlider.TickPlacement := TCWSFMXSliderTickPlacement(AValue);
end;

procedure TCWSSlider.SetSnapsTo(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXSliderSnapsTo))) or
    (AValue > Ord(High(TCWSFMXSliderSnapsTo))) then
    raise Exception.Create('Invalid slider snaps to mode.');

  RequireSlider.SnapsTo := TCWSFMXSliderSnapsTo(AValue);
end;

procedure TCWSSlider.SetOrientation(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXSliderOrientation))) or
    (AValue > Ord(High(TCWSFMXSliderOrientation))) then
    raise Exception.Create('Invalid slider orientation.');

  RequireSlider.Orientation := TCWSFMXSliderOrientation(AValue);
end;

procedure TCWSSlider.SetIsDirectionReversed(AValue: Boolean);
begin
  RequireSlider.IsDirectionReversed := AValue;
end;

procedure TCWSSlider.SetEnabled(AValue: Boolean);
begin
  RequireSlider.Enabled := AValue;
end;

procedure TCWSSlider.SetVisible(AValue: Boolean);
begin
  RequireSlider.Visible := AValue;
end;

procedure TCWSSlider.SetOnChange(ACallback: NativeInt);
begin
  FOnChangeCallback := ACallback;
  ApplyOnChange;
end;

function InitCWSSlider: ICWSSlider;
begin
  Result := TCWSSlider.Create;
end;

exports
  InitCWSSlider;

end.
