unit CWSBridge.AcrylicPanel;

interface

uses
  System.Classes,
  FMX.Types,
  CWSFMX.WinUI.AcrylicPanel, CWSFMX.WinUI.Panel, CWSFMX.WinUI.Graphics;

type
  ICWSAcrylicPanel = interface(IUnknown)
    ['{A73E8C15-2D64-4F91-B5A7-6C3D9E204851}']
    procedure CreateAcrylicPanel(AParent: NativeInt); stdcall;
    procedure DestroyAcrylicPanel; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetPadding(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetXYFocusKeyboardNavigation(AValue: Integer); stdcall;
    procedure SetSurface(AValue: Integer); stdcall;
    procedure SetFillColor(AValue: Cardinal); stdcall;
    procedure SetBorderColor(AValue: Cardinal); stdcall;
    procedure SetCornerRadius(AValue: Single); stdcall;
    procedure SetBorderThickness(AValue: Single); stdcall;
    procedure SetCornerSmoothing(AValue: Single); stdcall;
    procedure SetClipChildren(AValue: Boolean); stdcall;
    procedure SetShadow(AValue: Integer); stdcall;
    procedure SetBackdropSource(AValue: NativeInt); stdcall;
    procedure SetBlurRadius(AValue: Single); stdcall;
    function GetBlurRadius: Single; stdcall;
    procedure InvalidateBackdrop; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSAcrylicPanel = class;

  TCWSAcrylicPanelOwner = class(TComponent)
  private
    FWrapper: TCWSAcrylicPanel;
  public
    destructor Destroy; override;
  end;

  TCWSAcrylicPanel = class(TInterfacedObject, ICWSAcrylicPanel)
  private
    FAcrylicPanel: TCWSFMXAcrylicPanel;
    FOwner: TCWSAcrylicPanelOwner;

    function RequireAcrylicPanel: TCWSFMXAcrylicPanel;

  public
    destructor Destroy; override;

    procedure CreateAcrylicPanel(AParent: NativeInt); stdcall;
    procedure DestroyAcrylicPanel; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetPadding(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetXYFocusKeyboardNavigation(AValue: Integer); stdcall;
    procedure SetSurface(AValue: Integer); stdcall;
    procedure SetFillColor(AValue: Cardinal); stdcall;
    procedure SetBorderColor(AValue: Cardinal); stdcall;
    procedure SetCornerRadius(AValue: Single); stdcall;
    procedure SetBorderThickness(AValue: Single); stdcall;
    procedure SetCornerSmoothing(AValue: Single); stdcall;
    procedure SetClipChildren(AValue: Boolean); stdcall;
    procedure SetShadow(AValue: Integer); stdcall;
    procedure SetBackdropSource(AValue: NativeInt); stdcall;
    procedure SetBlurRadius(AValue: Single); stdcall;
    function GetBlurRadius: Single; stdcall;
    procedure InvalidateBackdrop; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSAcrylicPanel: ICWSAcrylicPanel; stdcall;

implementation

uses
  System.UITypes, System.Types, System.SysUtils,
  FMX.Controls;

destructor TCWSAcrylicPanelOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FAcrylicPanel := nil;
    FWrapper.FOwner := nil;
  end;

  inherited;
end;

function TCWSAcrylicPanel.RequireAcrylicPanel: TCWSFMXAcrylicPanel;
begin
  if FAcrylicPanel = nil then
    raise Exception.Create('CWStudio acrylic panel has not been created.');

  Result := FAcrylicPanel;
end;

procedure TCWSAcrylicPanel.CreateAcrylicPanel(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FAcrylicPanel <> nil then
    raise Exception.Create('CWStudio acrylic panel has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSAcrylicPanelOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FAcrylicPanel := TCWSFMXAcrylicPanel.Create(TComponent(ParentObject));
    FAcrylicPanel.Parent := ParentObject;
  except
    if FAcrylicPanel <> nil then
    begin
      FAcrylicPanel.Free;
      FAcrylicPanel := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSAcrylicPanel.DestroyAcrylicPanel;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FAcrylicPanel <> nil then
  begin
    FAcrylicPanel.Free;
    FAcrylicPanel := nil;
  end;

  FreeAndNil(FOwner);
end;

destructor TCWSAcrylicPanel.Destroy;
begin
  DestroyAcrylicPanel;
  inherited;
end;

function TCWSAcrylicPanel.GetHandle: TFmxObject;
begin
  Result := RequireAcrylicPanel;
end;

procedure TCWSAcrylicPanel.SetPosition(X, Y: Single);
begin
  RequireAcrylicPanel.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSAcrylicPanel.SetBounds(X, Y, AWidth, AHeight: Single);
var
  P: TCWSFMXAcrylicPanel;
begin
  P := RequireAcrylicPanel;
  P.Position.Point := TPointF.Create(X, Y);
  P.Width := AWidth;
  P.Height := AHeight;
end;

procedure TCWSAcrylicPanel.SetSize(AWidth, AHeight: Single);
var
  P: TCWSFMXAcrylicPanel;
begin
  P := RequireAcrylicPanel;
  P.Width := AWidth;
  P.Height := AHeight;
end;

procedure TCWSAcrylicPanel.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
     (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid acrylic panel alignment.');

  RequireAcrylicPanel.Align := TAlignLayout(AValue);
end;

procedure TCWSAcrylicPanel.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid acrylic panel anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireAcrylicPanel.Anchors := Anchors;
end;

procedure TCWSAcrylicPanel.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  P: TCWSFMXAcrylicPanel;
begin
  P := RequireAcrylicPanel;

  P.Margins.Left := ALeft;
  P.Margins.Top := ATop;
  P.Margins.Right := ARight;
  P.Margins.Bottom := ABottom;
end;

procedure TCWSAcrylicPanel.SetPadding(ALeft, ATop, ARight, ABottom: Single);
var
  P: TCWSFMXAcrylicPanel;
begin
  P := RequireAcrylicPanel;

  P.Padding.Left := ALeft;
  P.Padding.Top := ATop;
  P.Padding.Right := ARight;
  P.Padding.Bottom := ABottom;
end;

procedure TCWSAcrylicPanel.SetXYFocusKeyboardNavigation(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXXYFocusNavigation))) or
     (AValue > Ord(High(TCWSFMXXYFocusNavigation))) then
    raise Exception.Create(
      'Invalid XY focus keyboard navigation mode.');

  RequireAcrylicPanel.XYFocusKeyboardNavigation :=
    TCWSFMXXYFocusNavigation(AValue);
end;

procedure TCWSAcrylicPanel.SetSurface(AValue: Integer);
var
  P: TCWSFMXAcrylicPanel;
begin
  if (AValue < Ord(Low(TCWSFMXSurface))) or
     (AValue > Ord(High(TCWSFMXSurface))) then
    raise Exception.Create('Invalid acrylic panel surface.');

  P := RequireAcrylicPanel;
  P.Surface := TCWSFMXSurface(AValue);
end;

procedure TCWSAcrylicPanel.SetFillColor(AValue: Cardinal);
begin
  RequireAcrylicPanel.FillColor := TAlphaColor(AValue);
end;

procedure TCWSAcrylicPanel.SetBorderColor(AValue: Cardinal);
begin
  RequireAcrylicPanel.BorderColor := TAlphaColor(AValue);
end;

procedure TCWSAcrylicPanel.SetCornerRadius(AValue: Single);
begin
  RequireAcrylicPanel.CornerRadius.SetAll(AValue);
end;

procedure TCWSAcrylicPanel.SetBorderThickness(AValue: Single);
begin
  RequireAcrylicPanel.BorderThickness.SetAll(AValue);
end;

procedure TCWSAcrylicPanel.SetCornerSmoothing(AValue: Single);
begin
  RequireAcrylicPanel.CornerSmoothing := AValue;
end;

procedure TCWSAcrylicPanel.SetClipChildren(AValue: Boolean);
begin
  RequireAcrylicPanel.ClipChildren := AValue;
end;

procedure TCWSAcrylicPanel.SetShadow(AValue: Integer);
var
  P: TCWSFMXAcrylicPanel;
begin
  if (AValue < Ord(Low(TCWSFMXPanelShadow))) or
     (AValue > Ord(High(TCWSFMXPanelShadow))) then
    raise Exception.Create('Invalid acrylic panel shadow.');

  P := RequireAcrylicPanel;
  P.Shadow := TCWSFMXPanelShadow(AValue);
end;

procedure TCWSAcrylicPanel.SetBackdropSource(AValue: NativeInt);
var
  P: TCWSFMXAcrylicPanel;
  SourceObject: TObject;
begin
  P := RequireAcrylicPanel;

  if AValue = 0 then
  begin
    P.BackdropSource := nil;
    Exit;
  end;

  SourceObject := TObject(Pointer(AValue));

  if not (SourceObject is TControl) then
    raise Exception.Create('Backdrop source must be an FMX TControl.');

  P.BackdropSource := TControl(SourceObject);
end;

procedure TCWSAcrylicPanel.SetBlurRadius(AValue: Single);
begin
  RequireAcrylicPanel.BlurRadius := AValue;
end;

function TCWSAcrylicPanel.GetBlurRadius: Single;
begin
  Result := RequireAcrylicPanel.BlurRadius;
end;

procedure TCWSAcrylicPanel.InvalidateBackdrop;
begin
  RequireAcrylicPanel.InvalidateBackdrop;
end;

procedure TCWSAcrylicPanel.SetEnabled(AValue: Boolean);
begin
  RequireAcrylicPanel.Enabled := AValue;
end;

procedure TCWSAcrylicPanel.SetVisible(AValue: Boolean);
begin
  RequireAcrylicPanel.Visible := AValue;
end;

function InitCWSAcrylicPanel: ICWSAcrylicPanel;
begin
  Result := TCWSAcrylicPanel.Create;
end;

exports
  InitCWSAcrylicPanel;

end.
