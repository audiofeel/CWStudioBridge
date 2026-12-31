unit CWSBridge.Panel;

interface

uses
  System.Classes,
  FMX.Types,
  CWSFMX.WinUI.Panel, CWSFMX.WinUI.Graphics;

type
  ICWSPanel = interface(IUnknown)
    ['{F28D9A61-3C74-4E80-91B6-A5D2C7E34052}']
    procedure CreatePanel(AParent: NativeInt); stdcall;
    procedure DestroyPanel; stdcall;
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
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSPanel = class;

  TCWSPanelOwner = class(TComponent)
  private
    FWrapper: TCWSPanel;
  public
    destructor Destroy; override;
  end;

  TCWSPanel = class(TInterfacedObject, ICWSPanel)
  private
    FPanel: TCWSFMXPanel;
    FOwner: TCWSPanelOwner;

    function RequirePanel: TCWSFMXPanel;

  public
    destructor Destroy; override;

    procedure CreatePanel(AParent: NativeInt); stdcall;
    procedure DestroyPanel; stdcall;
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
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSPanel: ICWSPanel; stdcall;

implementation

uses
  System.UITypes, System.Types, System.SysUtils;

destructor TCWSPanelOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FPanel := nil;
    FWrapper.FOwner := nil;
  end;

  inherited;
end;

function TCWSPanel.RequirePanel: TCWSFMXPanel;
begin
  if FPanel = nil then
    raise Exception.Create('CWStudio panel has not been created.');

  Result := FPanel;
end;

procedure TCWSPanel.CreatePanel(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FPanel <> nil then
    raise Exception.Create('CWStudio panel has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSPanelOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FPanel := TCWSFMXPanel.Create(TComponent(ParentObject));
    FPanel.Parent := ParentObject;
  except
    if FPanel <> nil then
    begin
      FPanel.Free;
      FPanel := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSPanel.DestroyPanel;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FPanel <> nil then
  begin
    FPanel.Free;
    FPanel := nil;
  end;

  FreeAndNil(FOwner);
end;

destructor TCWSPanel.Destroy;
begin
  DestroyPanel;
  inherited;
end;

function TCWSPanel.GetHandle: TFmxObject;
begin
  Result := RequirePanel;
end;

procedure TCWSPanel.SetPosition(X, Y: Single);
begin
  RequirePanel.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSPanel.SetBounds(X, Y, AWidth, AHeight: Single);
var
  P: TCWSFMXPanel;
begin
  P := RequirePanel;

  P.Position.Point := TPointF.Create(X, Y);
  P.Width := AWidth;
  P.Height := AHeight;
end;

procedure TCWSPanel.SetSize(AWidth, AHeight: Single);
var
  P: TCWSFMXPanel;
begin
  P := RequirePanel;

  P.Width := AWidth;
  P.Height := AHeight;
end;

procedure TCWSPanel.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
     (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid panel alignment.');

  RequirePanel.Align := TAlignLayout(AValue);
end;

procedure TCWSPanel.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid panel anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequirePanel.Anchors := Anchors;
end;

procedure TCWSPanel.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  P: TCWSFMXPanel;
begin
  P := RequirePanel;

  P.Margins.Left := ALeft;
  P.Margins.Top := ATop;
  P.Margins.Right := ARight;
  P.Margins.Bottom := ABottom;
end;

procedure TCWSPanel.SetPadding(ALeft, ATop, ARight, ABottom: Single);
var
  P: TCWSFMXPanel;
begin
  P := RequirePanel;

  P.Padding.Left := ALeft;
  P.Padding.Top := ATop;
  P.Padding.Right := ARight;
  P.Padding.Bottom := ABottom;
end;

procedure TCWSPanel.SetXYFocusKeyboardNavigation(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXXYFocusNavigation))) or
     (AValue > Ord(High(TCWSFMXXYFocusNavigation))) then
    raise Exception.Create('Invalid XY focus keyboard navigation mode.');

  RequirePanel.XYFocusKeyboardNavigation := TCWSFMXXYFocusNavigation(AValue);
end;

procedure TCWSPanel.SetSurface(AValue: Integer);
var
  P: TCWSFMXPanel;
begin
  if (AValue < Ord(Low(TCWSFMXSurface))) or
     (AValue > Ord(High(TCWSFMXSurface))) then
    raise Exception.Create('Invalid panel surface.');

  P := RequirePanel;
  P.Surface := TCWSFMXSurface(AValue);
end;

procedure TCWSPanel.SetFillColor(AValue: Cardinal);
begin
  RequirePanel.FillColor := TAlphaColor(AValue);
end;

procedure TCWSPanel.SetBorderColor(AValue: Cardinal);
begin
  RequirePanel.BorderColor := TAlphaColor(AValue);
end;

procedure TCWSPanel.SetCornerRadius(AValue: Single);
begin
  RequirePanel.CornerRadius.SetAll(AValue);
end;

procedure TCWSPanel.SetBorderThickness(AValue: Single);
begin
  RequirePanel.BorderThickness.SetAll(AValue);
end;

procedure TCWSPanel.SetCornerSmoothing(AValue: Single);
begin
  RequirePanel.CornerSmoothing := AValue;
end;

procedure TCWSPanel.SetClipChildren(AValue: Boolean);
begin
  RequirePanel.ClipChildren := AValue;
end;

procedure TCWSPanel.SetShadow(AValue: Integer);
var
  P: TCWSFMXPanel;
begin
  if (AValue < Ord(Low(TCWSFMXPanelShadow))) or
     (AValue > Ord(High(TCWSFMXPanelShadow))) then
    raise Exception.Create('Invalid panel shadow.');

  P := RequirePanel;
  P.Shadow := TCWSFMXPanelShadow(AValue);
end;

procedure TCWSPanel.SetEnabled(AValue: Boolean);
begin
  RequirePanel.Enabled := AValue;
end;

procedure TCWSPanel.SetVisible(AValue: Boolean);
begin
  RequirePanel.Visible := AValue;
end;

function InitCWSPanel: ICWSPanel;
begin
  Result := TCWSPanel.Create;
end;

exports
  InitCWSPanel;

end.
