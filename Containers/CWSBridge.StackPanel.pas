unit CWSBridge.StackPanel;

interface

uses
  System.Classes,
  FMX.Types,
  CWSFMX.WinUI.StackPanel, CWSFMX.WinUI.Graphics;

type
  ICWSStackPanel = interface(IUnknown)
    ['{E14A6B83-2C59-4D70-9F31-8B6C5A2D7041}']
    procedure CreateStackPanel(AParent: NativeInt); stdcall;
    procedure DestroyStackPanel; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetPadding(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetOrientation(AValue: Integer); stdcall;
    procedure SetSpacing(AValue: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetMaxWidth(AValue: Single); stdcall;
    procedure SetMinWidth(AValue: Single); stdcall;
    procedure SetMaxHeight(AValue: Single); stdcall;
    procedure SetMinHeight(AValue: Single); stdcall;
    procedure SetHorizontalAlignment(AValue: Integer); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSStackPanel = class;

  TCWSStackPanelOwner = class(TComponent)
  private
    FWrapper: TCWSStackPanel;
  public
    destructor Destroy; override;
  end;

  TCWSStackPanel = class(TInterfacedObject, ICWSStackPanel)
  private
    FStackPanel: TCWSFMXStackPanel;
    FOwner: TCWSStackPanelOwner;

    function RequireStackPanel: TCWSFMXStackPanel;

  public
    destructor Destroy; override;

    procedure CreateStackPanel(AParent: NativeInt); stdcall;
    procedure DestroyStackPanel; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetPadding(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetOrientation(AValue: Integer); stdcall;
    procedure SetSpacing(AValue: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetMaxWidth(AValue: Single); stdcall;
    procedure SetMinWidth(AValue: Single); stdcall;
    procedure SetMaxHeight(AValue: Single); stdcall;
    procedure SetMinHeight(AValue: Single); stdcall;
    procedure SetHorizontalAlignment(AValue: Integer); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSStackPanel: ICWSStackPanel; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes;

destructor TCWSStackPanelOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FStackPanel := nil;
    FWrapper.FOwner := nil;
  end;

  inherited;
end;

function TCWSStackPanel.RequireStackPanel: TCWSFMXStackPanel;
begin
  if FStackPanel = nil then
    raise Exception.Create(
      'CWStudio stack panel has not been created.');

  Result := FStackPanel;
end;

procedure TCWSStackPanel.CreateStackPanel(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FStackPanel <> nil then
    raise Exception.Create(
      'CWStudio stack panel has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));

  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSStackPanelOwner.Create(
    TComponent(ParentObject));

  FOwner.FWrapper := Self;

  try
    FStackPanel := TCWSFMXStackPanel.Create(
      TComponent(ParentObject));

    FStackPanel.Parent := ParentObject;
  except
    if FStackPanel <> nil then
    begin
      FStackPanel.Free;
      FStackPanel := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSStackPanel.DestroyStackPanel;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FStackPanel <> nil then
  begin
    FStackPanel.Free;
    FStackPanel := nil;
  end;

  FreeAndNil(FOwner);
end;

destructor TCWSStackPanel.Destroy;
begin
  DestroyStackPanel;
  inherited;
end;

function TCWSStackPanel.GetHandle: TFmxObject;
begin
  Result := RequireStackPanel;
end;

procedure TCWSStackPanel.SetPosition(X, Y: Single);
begin
  RequireStackPanel.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSStackPanel.SetSize(AWidth, AHeight: Single);
var
  P: TCWSFMXStackPanel;
begin
  P := RequireStackPanel;

  P.SetBounds(P.Position.X, P.Position.Y, AWidth, AHeight);
end;

procedure TCWSStackPanel.SetBounds(X, Y, AWidth, AHeight: Single);
begin
  RequireStackPanel.SetBounds(X, Y, AWidth, AHeight);
end;

procedure TCWSStackPanel.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
     (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create(
      'Invalid stack panel alignment.');

  RequireStackPanel.Align := TAlignLayout(AValue);
end;

procedure TCWSStackPanel.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid stack panel anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireStackPanel.Anchors := Anchors;
end;

procedure TCWSStackPanel.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  P: TCWSFMXStackPanel;
begin
  P := RequireStackPanel;

  P.Margins.Left := ALeft;
  P.Margins.Top := ATop;
  P.Margins.Right := ARight;
  P.Margins.Bottom := ABottom;
end;

procedure TCWSStackPanel.SetPadding(ALeft, ATop, ARight, ABottom: Single);
var
  P: TCWSFMXStackPanel;
begin
  P := RequireStackPanel;

  P.Padding.Left := ALeft;
  P.Padding.Top := ATop;
  P.Padding.Right := ARight;
  P.Padding.Bottom := ABottom;
end;

procedure TCWSStackPanel.SetOrientation(AValue: Integer);
var
  P: TCWSFMXStackPanel;
begin
  if (AValue < Ord(Low(TCWSFMXOrientation))) or
     (AValue > Ord(High(TCWSFMXOrientation))) then
    raise Exception.Create(
      'Invalid stack panel orientation.');

  P := RequireStackPanel;
  P.Orientation := TCWSFMXOrientation(AValue);
end;

procedure TCWSStackPanel.SetSpacing(AValue: Single);
begin
  RequireStackPanel.Spacing := AValue;
end;

procedure TCWSStackPanel.SetAutoSize(AValue: Boolean);
begin
  RequireStackPanel.AutoSize := AValue;
end;

procedure TCWSStackPanel.SetMaxWidth(AValue: Single);
begin
  RequireStackPanel.MaxWidth := AValue;
end;

procedure TCWSStackPanel.SetMinWidth(AValue: Single);
begin
  RequireStackPanel.MinWidth := AValue;
end;

procedure TCWSStackPanel.SetMaxHeight(AValue: Single);
begin
  RequireStackPanel.MaxHeight := AValue;
end;

procedure TCWSStackPanel.SetMinHeight(AValue: Single);
begin
  RequireStackPanel.MinHeight := AValue;
end;

procedure TCWSStackPanel.SetHorizontalAlignment(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXHorizontalAlignment))) or
     (AValue > Ord(High(TCWSFMXHorizontalAlignment))) then
    raise Exception.Create(
      'Invalid stack panel horizontal alignment.');

  RequireStackPanel.HorizontalAlignment :=
    TCWSFMXHorizontalAlignment(AValue);
end;

procedure TCWSStackPanel.SetEnabled(AValue: Boolean);
begin
  RequireStackPanel.Enabled := AValue;
end;

procedure TCWSStackPanel.SetVisible(AValue: Boolean);
begin
  RequireStackPanel.Visible := AValue;
end;

function InitCWSStackPanel: ICWSStackPanel;
begin
  Result := TCWSStackPanel.Create;
end;

exports
  InitCWSStackPanel;

end.
