unit CWSBridge.ScrollBox;

interface

uses
  System.Classes,
  FMX.Types,
  CWSFMX.WinUI.ScrollBox, CWSFMX.WinUI.Graphics;

type
  ICWSScrollBox = interface(IUnknown)
    ['{D5B2A781-9C46-4E20-BF83-6A17D4C9502E}']
    procedure CreateScrollBox(AParent: NativeInt); stdcall;
    procedure DestroyScrollBox; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetPadding(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetScrollDirections(AValue: Integer); stdcall;
    procedure SetShowScrollBars(AValue: Boolean); stdcall;
    procedure SetSmoothScrolling(AValue: Boolean); stdcall;
    procedure SetScrollPosition(AVertical: Boolean; APosition: Single); stdcall;
    function GetScrollPosition(AVertical: Boolean): Single; stdcall;
    function GetScrollRange(AVertical: Boolean): Single; stdcall;
    procedure ScrollBy(Dx, Dy: Single); stdcall;
    procedure BringIntoView(AControl: NativeInt); stdcall;
    procedure SetContentMaxWidth(AValue: Single); stdcall;
    procedure SetContentAlignment(AValue: Integer); stdcall;
    procedure SetSurface(AValue: Integer); stdcall;
    procedure SetFillColor(AValue: Cardinal); stdcall;
    procedure SetBorderColor(AValue: Cardinal); stdcall;
    procedure SetCornerRadius(AValue: Single); stdcall;
    procedure SetBorderThickness(AValue: Single); stdcall;
    procedure SetClipChildren(AValue: Boolean); stdcall;
    procedure SetTabStop(AValue: Boolean); stdcall;
    procedure SetXYFocusKeyboardNavigation(AValue: Integer); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSScrollBox = class;

  TCWSScrollBoxOwner = class(TComponent)
  private
    FWrapper: TCWSScrollBox;
  public
    destructor Destroy; override;
  end;

  TCWSScrollBox = class(TInterfacedObject, ICWSScrollBox)
  private
    FScrollBox: TCWSFMXScrollBox;
    FOwner: TCWSScrollBoxOwner;

    function RequireScrollBox: TCWSFMXScrollBox;

  public
    destructor Destroy; override;

    procedure CreateScrollBox(AParent: NativeInt); stdcall;
    procedure DestroyScrollBox; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetPadding(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetScrollDirections(AValue: Integer); stdcall;
    procedure SetShowScrollBars(AValue: Boolean); stdcall;
    procedure SetSmoothScrolling(AValue: Boolean); stdcall;
    procedure SetScrollPosition(AVertical: Boolean; APosition: Single); stdcall;
    function GetScrollPosition(AVertical: Boolean): Single; stdcall;
    function GetScrollRange(AVertical: Boolean): Single; stdcall;
    procedure ScrollBy(Dx, Dy: Single); stdcall;
    procedure BringIntoView(AControl: NativeInt); stdcall;
    procedure SetContentMaxWidth(AValue: Single); stdcall;
    procedure SetContentAlignment(AValue: Integer); stdcall;
    procedure SetSurface(AValue: Integer); stdcall;
    procedure SetFillColor(AValue: Cardinal); stdcall;
    procedure SetBorderColor(AValue: Cardinal); stdcall;
    procedure SetCornerRadius(AValue: Single); stdcall;
    procedure SetBorderThickness(AValue: Single); stdcall;
    procedure SetClipChildren(AValue: Boolean); stdcall;
    procedure SetTabStop(AValue: Boolean); stdcall;
    procedure SetXYFocusKeyboardNavigation(AValue: Integer); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSScrollBox: ICWSScrollBox; stdcall;

implementation

uses
  System.UITypes, System.Types, System.SysUtils,
  FMX.Controls, FMX.Layouts;

destructor TCWSScrollBoxOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FScrollBox := nil;
    FWrapper.FOwner := nil;
  end;

  inherited;
end;

function TCWSScrollBox.RequireScrollBox: TCWSFMXScrollBox;
begin
  if FScrollBox = nil then
    raise Exception.Create('CWStudio scroll box has not been created.');

  Result := FScrollBox;
end;

procedure TCWSScrollBox.CreateScrollBox(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FScrollBox <> nil then
    raise Exception.Create('CWStudio scroll box has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSScrollBoxOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FScrollBox := TCWSFMXScrollBox.Create(TComponent(ParentObject));
    FScrollBox.Parent := ParentObject;
  except
    if FScrollBox <> nil then
    begin
      FScrollBox.Free;
      FScrollBox := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSScrollBox.DestroyScrollBox;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FScrollBox <> nil then
  begin
    FScrollBox.Free;
    FScrollBox := nil;
  end;

  FreeAndNil(FOwner);
end;

destructor TCWSScrollBox.Destroy;
begin
  DestroyScrollBox;
  inherited;
end;

function TCWSScrollBox.GetHandle: TFmxObject;
begin
  Result := RequireScrollBox;
end;

procedure TCWSScrollBox.SetPosition(X, Y: Single);
begin
  RequireScrollBox.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSScrollBox.SetBounds(X, Y, AWidth, AHeight: Single);
var
  S: TCWSFMXScrollBox;
begin
  S := RequireScrollBox;

  S.Position.Point := TPointF.Create(X, Y);
  S.Width := AWidth;
  S.Height := AHeight;
end;

procedure TCWSScrollBox.SetSize(AWidth, AHeight: Single);
var
  S: TCWSFMXScrollBox;
begin
  S := RequireScrollBox;

  S.Width := AWidth;
  S.Height := AHeight;
end;

procedure TCWSScrollBox.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
     (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid scroll box alignment.');

  RequireScrollBox.Align := TAlignLayout(AValue);
end;

procedure TCWSScrollBox.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid scroll box anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireScrollBox.Anchors := Anchors;
end;

procedure TCWSScrollBox.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  S: TCWSFMXScrollBox;
begin
  S := RequireScrollBox;

  S.Margins.Left := ALeft;
  S.Margins.Top := ATop;
  S.Margins.Right := ARight;
  S.Margins.Bottom := ABottom;
end;

procedure TCWSScrollBox.SetPadding(ALeft, ATop, ARight, ABottom: Single);
var
  S: TCWSFMXScrollBox;
begin
  S := RequireScrollBox;

  S.Padding.Left := ALeft;
  S.Padding.Top := ATop;
  S.Padding.Right := ARight;
  S.Padding.Bottom := ABottom;
end;

procedure TCWSScrollBox.SetScrollDirections(AValue: Integer);
var
  S: TCWSFMXScrollBox;
begin
  if (AValue < Ord(Low(TCustomScrollBox.TScrollDirections))) or
     (AValue > Ord(High(TCustomScrollBox.TScrollDirections))) then
    raise Exception.Create('Invalid scroll directions.');

  S := RequireScrollBox;
  S.ScrollDirections := TCustomScrollBox.TScrollDirections(AValue);
end;

procedure TCWSScrollBox.SetShowScrollBars(AValue: Boolean);
begin
  RequireScrollBox.ShowScrollBars := AValue;
end;

procedure TCWSScrollBox.SetSmoothScrolling(AValue: Boolean);
begin
  RequireScrollBox.SmoothScrolling := AValue;
end;

procedure TCWSScrollBox.SetScrollPosition(AVertical: Boolean; APosition: Single);
begin
  RequireScrollBox.SetScrollPosition(AVertical, APosition);
end;

function TCWSScrollBox.GetScrollPosition(AVertical: Boolean): Single;
var
  Range, Viewport, Extent: Single;
begin
  RequireScrollBox.GetScrollInfo(AVertical, Result, Range, Viewport, Extent);
end;

function TCWSScrollBox.GetScrollRange(AVertical: Boolean): Single;
var
  Position, Viewport, Extent: Single;
begin
  RequireScrollBox.GetScrollInfo(AVertical, Position, Result, Viewport, Extent);
end;

procedure TCWSScrollBox.ScrollBy(Dx, Dy: Single);
begin
  RequireScrollBox.ScrollBy(Dx, Dy);
end;

procedure TCWSScrollBox.BringIntoView(AControl: NativeInt);
var
  ControlObject: TObject;
begin
  if AControl = 0 then
    raise Exception.Create('Invalid scroll box child control handle.');

  ControlObject := TObject(Pointer(AControl));

  if not (ControlObject is TControl) then
    raise Exception.Create(
      'BringIntoView requires an FMX TControl handle.');

  RequireScrollBox.BringIntoView(TControl(ControlObject));
end;

procedure TCWSScrollBox.SetContentMaxWidth(AValue: Single);
begin
  RequireScrollBox.ContentMaxWidth := AValue;
end;

procedure TCWSScrollBox.SetContentAlignment(AValue: Integer);
var
  S: TCWSFMXScrollBox;
begin
  if (AValue < Ord(Low(TCWSFMXHorizontalAlignment))) or
     (AValue > Ord(High(TCWSFMXHorizontalAlignment))) then
    raise Exception.Create('Invalid scroll box content alignment.');

  S := RequireScrollBox;
  S.ContentAlignment := TCWSFMXHorizontalAlignment(AValue);
end;

procedure TCWSScrollBox.SetSurface(AValue: Integer);
var
  S: TCWSFMXScrollBox;
begin
  if (AValue < Ord(Low(TCWSFMXSurface))) or
     (AValue > Ord(High(TCWSFMXSurface))) then
    raise Exception.Create('Invalid scroll box surface.');

  S := RequireScrollBox;
  S.Surface := TCWSFMXSurface(AValue);
end;

procedure TCWSScrollBox.SetFillColor(AValue: Cardinal);
begin
  RequireScrollBox.FillColor := TAlphaColor(AValue);
end;

procedure TCWSScrollBox.SetBorderColor(AValue: Cardinal);
begin
  RequireScrollBox.BorderColor := TAlphaColor(AValue);
end;

procedure TCWSScrollBox.SetCornerRadius(AValue: Single);
begin
  RequireScrollBox.CornerRadius.SetAll(AValue);
end;

procedure TCWSScrollBox.SetBorderThickness(AValue: Single);
begin
  RequireScrollBox.BorderThickness.SetAll(AValue);
end;

procedure TCWSScrollBox.SetClipChildren(AValue: Boolean);
begin
  RequireScrollBox.ClipChildren := AValue;
end;

procedure TCWSScrollBox.SetTabStop(AValue: Boolean);
begin
  RequireScrollBox.TabStop := AValue;
end;

procedure TCWSScrollBox.SetXYFocusKeyboardNavigation(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXXYFocusNavigation))) or
     (AValue > Ord(High(TCWSFMXXYFocusNavigation))) then
    raise Exception.Create('Invalid XY focus keyboard navigation mode.');

  RequireScrollBox.XYFocusKeyboardNavigation :=
    TCWSFMXXYFocusNavigation(AValue);
end;

procedure TCWSScrollBox.SetEnabled(AValue: Boolean);
begin
  RequireScrollBox.Enabled := AValue;
end;

procedure TCWSScrollBox.SetVisible(AValue: Boolean);
begin
  RequireScrollBox.Visible := AValue;
end;

function InitCWSScrollBox: ICWSScrollBox;
begin
  Result := TCWSScrollBox.Create;
end;

exports
  InitCWSScrollBox;

end.
