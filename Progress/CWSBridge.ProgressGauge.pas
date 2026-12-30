unit CWSBridge.ProgressGauge;

interface

uses
  System.Classes,
  CWSFMX.WinUI.ProgressGauge;

type
  ICWSProgressGauge = interface(IUnknown)
    ['{A31E9C62-4A7D-4F85-9B21-C6D3E8A5074F}']
    procedure CreateProgressGauge(AParent: NativeInt); stdcall;
    procedure DestroyProgressGauge; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetMinimum(AValue: Double); stdcall;
    procedure SetMaximum(AValue: Double); stdcall;
    procedure SetValue(AValue: Double); stdcall;
    function GetValue: Double; stdcall;
    procedure SetShape(AValue: Integer); stdcall;
    procedure SetSegments(AValue: Integer); stdcall;
    procedure SetSegmentGap(AValue: Single); stdcall;
    procedure SetThickness(AValue: Single); stdcall;
    procedure SetCap(AValue: Integer); stdcall;
    procedure SetIndicatorColor(AValue: Cardinal); stdcall;
    procedure SetTrackColor(AValue: Cardinal); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetTextKind(AValue: Integer); stdcall;
    procedure SetDecimalPlaces(AValue: Integer); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetFontSize(AValue: Single); stdcall;
    procedure SetFontWeight(AValue: Integer); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSProgressGauge = class;

  TCWSProgressGaugeOwner = class(TComponent)
  private
    FWrapper: TCWSProgressGauge;
  public
    destructor Destroy; override;
  end;

  TCWSProgressGauge = class(TInterfacedObject, ICWSProgressGauge)
  private
    FProgressGauge: TCWSFMXProgressGauge;
    FOwner: TCWSProgressGaugeOwner;

    function RequireProgressGauge: TCWSFMXProgressGauge;
  public
    destructor Destroy; override;

    procedure CreateProgressGauge(AParent: NativeInt); stdcall;
    procedure DestroyProgressGauge; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetMinimum(AValue: Double); stdcall;
    procedure SetMaximum(AValue: Double); stdcall;
    procedure SetValue(AValue: Double); stdcall;
    function GetValue: Double; stdcall;
    procedure SetShape(AValue: Integer); stdcall;
    procedure SetSegments(AValue: Integer); stdcall;
    procedure SetSegmentGap(AValue: Single); stdcall;
    procedure SetThickness(AValue: Single); stdcall;
    procedure SetCap(AValue: Integer); stdcall;
    procedure SetIndicatorColor(AValue: Cardinal); stdcall;
    procedure SetTrackColor(AValue: Cardinal); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetTextKind(AValue: Integer); stdcall;
    procedure SetDecimalPlaces(AValue: Integer); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetFontSize(AValue: Single); stdcall;
    procedure SetFontWeight(AValue: Integer); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSProgressGauge: ICWSProgressGauge; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Graphics, FMX.Types;

destructor TCWSProgressGaugeOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FProgressGauge := nil;
    FWrapper.FOwner := nil;
  end;

  inherited;
end;

function TCWSProgressGauge.RequireProgressGauge: TCWSFMXProgressGauge;
begin
  if FProgressGauge = nil then
    raise Exception.Create('CWStudio progress gauge has not been created.');

  Result := FProgressGauge;
end;

procedure TCWSProgressGauge.CreateProgressGauge(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FProgressGauge <> nil then
    raise Exception.Create('CWStudio progress gauge has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSProgressGaugeOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FProgressGauge := TCWSFMXProgressGauge.Create(TComponent(ParentObject));
    FProgressGauge.Parent := ParentObject;
  except
    if FProgressGauge <> nil then
    begin
      FProgressGauge.Free;
      FProgressGauge := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSProgressGauge.DestroyProgressGauge;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FProgressGauge <> nil then
  begin
    FProgressGauge.Free;
    FProgressGauge := nil;
  end;

  FreeAndNil(FOwner);
end;

destructor TCWSProgressGauge.Destroy;
begin
  DestroyProgressGauge;
  inherited;
end;

procedure TCWSProgressGauge.SetPosition(X, Y: Single);
begin
  RequireProgressGauge.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSProgressGauge.SetBounds(X, Y, AWidth, AHeight: Single);
var
  G: TCWSFMXProgressGauge;
begin
  G := RequireProgressGauge;
  G.Position.Point := TPointF.Create(X, Y);
  G.Width := AWidth;
  G.Height := AHeight;
end;

procedure TCWSProgressGauge.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid progress gauge alignment.');

  RequireProgressGauge.Align := TAlignLayout(AValue);
end;

procedure TCWSProgressGauge.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid progress gauge anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireProgressGauge.Anchors := Anchors;
end;

procedure TCWSProgressGauge.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  G: TCWSFMXProgressGauge;
begin
  G := RequireProgressGauge;
  G.Margins.Left := ALeft;
  G.Margins.Top := ATop;
  G.Margins.Right := ARight;
  G.Margins.Bottom := ABottom;
end;

procedure TCWSProgressGauge.SetMinimum(AValue: Double);
begin
  RequireProgressGauge.Minimum := AValue;
end;

procedure TCWSProgressGauge.SetMaximum(AValue: Double);
begin
  RequireProgressGauge.Maximum := AValue;
end;

procedure TCWSProgressGauge.SetValue(AValue: Double);
begin
  RequireProgressGauge.Value := AValue;
end;

function TCWSProgressGauge.GetValue: Double;
begin
  Result := RequireProgressGauge.Value;
end;

procedure TCWSProgressGauge.SetShape(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXGaugeShape))) or
    (AValue > Ord(High(TCWSFMXGaugeShape))) then
    raise Exception.Create('Invalid progress gauge shape.');

  RequireProgressGauge.Shape := TCWSFMXGaugeShape(AValue);
end;

procedure TCWSProgressGauge.SetSegments(AValue: Integer);
begin
  RequireProgressGauge.Segments := AValue;
end;

procedure TCWSProgressGauge.SetSegmentGap(AValue: Single);
begin
  RequireProgressGauge.SegmentGap := AValue;
end;

procedure TCWSProgressGauge.SetThickness(AValue: Single);
begin
  RequireProgressGauge.Thickness := AValue;
end;

procedure TCWSProgressGauge.SetTextKind(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXGaugeTextKind))) or
    (AValue > Ord(High(TCWSFMXGaugeTextKind))) then
    raise Exception.Create('Invalid progress gauge text kind.');

  RequireProgressGauge.TextKind := TCWSFMXGaugeTextKind(AValue);
end;

procedure TCWSProgressGauge.SetCap(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXGaugeCap))) or
    (AValue > Ord(High(TCWSFMXGaugeCap))) then
    raise Exception.Create('Invalid progress gauge cap.');

  RequireProgressGauge.Cap := TCWSFMXGaugeCap(AValue);
end;

procedure TCWSProgressGauge.SetIndicatorColor(AValue: Cardinal);
begin
  RequireProgressGauge.IndicatorColor := TAlphaColor(AValue);
end;

procedure TCWSProgressGauge.SetTrackColor(AValue: Cardinal);
begin
  RequireProgressGauge.TrackColor := TAlphaColor(AValue);
end;

procedure TCWSProgressGauge.SetTextColor(AValue: Cardinal);
begin
  RequireProgressGauge.TextColor := TAlphaColor(AValue);
end;

procedure TCWSProgressGauge.SetText(const AValue: WideString);
begin
  RequireProgressGauge.Text := AValue;
end;

procedure TCWSProgressGauge.SetDecimalPlaces(AValue: Integer);
begin
  RequireProgressGauge.DecimalPlaces := AValue;
end;

procedure TCWSProgressGauge.SetFontSize(AValue: Single);
begin
  RequireProgressGauge.FontSize := AValue;
end;

procedure TCWSProgressGauge.SetFontWeight(AValue: Integer);
begin
  if (AValue < Ord(Low(TFontWeight))) or
    (AValue > Ord(High(TFontWeight))) then
    raise Exception.Create('Invalid progress gauge font weight.');

  RequireProgressGauge.FontWeight := TFontWeight(AValue);
end;

procedure TCWSProgressGauge.SetAnimations(AValue: Boolean);
begin
  RequireProgressGauge.Animations := AValue;
end;

procedure TCWSProgressGauge.SetEnabled(AValue: Boolean);
begin
  RequireProgressGauge.Enabled := AValue;
end;

procedure TCWSProgressGauge.SetVisible(AValue: Boolean);
begin
  RequireProgressGauge.Visible := AValue;
end;

function InitCWSProgressGauge: ICWSProgressGauge;
begin
  Result := TCWSProgressGauge.Create;
end;

exports
  InitCWSProgressGauge;

end.
