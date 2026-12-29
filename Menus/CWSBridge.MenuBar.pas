unit CWSBridge.MenuBar;

interface

uses
  System.Classes,
  FMX.Types,
  CWSFMX.WinUI.MenuBar, CWSBridge.PopupMenu;

type
  ICWSMenuBar = interface(IUnknown)
    ['{B24F8D61-7C35-4A90-9E12-6D3B5F708241}']
    procedure CreateMenuBar(AParent: NativeInt); stdcall;
    procedure DestroyMenuBar; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetMenu(const AMenu: ICWSPopupMenu); stdcall;
    function GetTitleCount: Integer; stdcall;
    function GetOpenIndex: Integer; stdcall;
    procedure OpenMenu(AIndex: Integer); stdcall;
    procedure CloseMenu; stdcall;
    procedure SetFillColor(AValue: Cardinal); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSMenuBar = class;

  TCWSMenuBarOwner = class(TComponent)
  private
    FWrapper: TCWSMenuBar;
  public
    destructor Destroy; override;
  end;

  TCWSMenuBar = class(TInterfacedObject, ICWSMenuBar)
  private
    FMenuBar: TCWSFMXMenuBar;
    FOwner: TCWSMenuBarOwner;
    FPopupMenuAccess: ICWSPopupMenuAccess;

    function RequireMenuBar: TCWSFMXMenuBar;
  public
    destructor Destroy; override;

    procedure CreateMenuBar(AParent: NativeInt); stdcall;
    procedure DestroyMenuBar; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetMenu(const AMenu: ICWSPopupMenu); stdcall;
    function GetTitleCount: Integer; stdcall;
    function GetOpenIndex: Integer; stdcall;
    procedure OpenMenu(AIndex: Integer); stdcall;
    procedure CloseMenu; stdcall;
    procedure SetFillColor(AValue: Cardinal); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSMenuBar: ICWSMenuBar; stdcall;

implementation

uses
  System.UITypes, System.Types, System.SysUtils,
  FMX.Forms, FMX.Controls,
  CWSFMX.WinUI.PopupMenu;

destructor TCWSMenuBarOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FMenuBar := nil;
    FWrapper.FOwner := nil;
    FWrapper.FPopupMenuAccess := nil;
  end;

  inherited;
end;

function TCWSMenuBar.RequireMenuBar: TCWSFMXMenuBar;
begin
  if FMenuBar = nil then
    raise Exception.Create('CWStudio menu bar has not been created.');

  Result := FMenuBar;
end;

procedure TCWSMenuBar.CreateMenuBar(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FMenuBar <> nil then
    raise Exception.Create('CWStudio menu bar has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if (ParentObject = nil) or not((ParentObject is TControl) or
    (ParentObject is TCommonCustomForm)) then
    raise Exception.Create('Menu bar parent must be an FMX control or form.');

  FOwner := TCWSMenuBarOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FMenuBar := TCWSFMXMenuBar.Create(TComponent(ParentObject));
    FMenuBar.Parent := ParentObject;
  except
    FreeAndNil(FMenuBar);
    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSMenuBar.DestroyMenuBar;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FMenuBar <> nil then
  begin
    FMenuBar.CloseMenu;
    FMenuBar.Menu := nil;
    FMenuBar.Free;
    FMenuBar := nil;
  end;

  FPopupMenuAccess := nil;
  FreeAndNil(FOwner);
end;

destructor TCWSMenuBar.Destroy;
begin
  DestroyMenuBar;
  inherited;
end;

function TCWSMenuBar.GetHandle: TFmxObject;
begin
  Result := RequireMenuBar;
end;

procedure TCWSMenuBar.SetPosition(X, Y: Single);
begin
  RequireMenuBar.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSMenuBar.SetBounds(X, Y, AWidth, AHeight: Single);
var
  M: TCWSFMXMenuBar;
begin
  M := RequireMenuBar;
  M.Position.Point := TPointF.Create(X, Y);
  M.Width := AWidth;
  M.Height := AHeight;
end;

procedure TCWSMenuBar.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid menu bar alignment.');

  RequireMenuBar.Align := TAlignLayout(AValue);
end;

procedure TCWSMenuBar.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid menu bar anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireMenuBar.Anchors := Anchors;
end;

procedure TCWSMenuBar.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  M: TCWSFMXMenuBar;
begin
  M := RequireMenuBar;
  M.Margins.Left := ALeft;
  M.Margins.Top := ATop;
  M.Margins.Right := ARight;
  M.Margins.Bottom := ABottom;
end;

procedure TCWSMenuBar.SetMenu(const AMenu: ICWSPopupMenu);
var
  Access: ICWSPopupMenuAccess;
  MenuHandle: NativeInt;
begin
  if AMenu = nil then
  begin
    RequireMenuBar.Menu := nil;
    FPopupMenuAccess := nil;
    Exit;
  end;

  if not Supports(AMenu, ICWSPopupMenuAccess, Access) then
    raise Exception.Create('Unsupported CWStudio popup menu interface.');

  MenuHandle := Access.GetFMXMenu;
  if MenuHandle = 0 then
    raise Exception.Create('CWStudio popup menu has not been created.');

  RequireMenuBar.Menu := TCWSFMXPopupMenu(Pointer(MenuHandle));
  FPopupMenuAccess := Access;
end;

function TCWSMenuBar.GetTitleCount: Integer;
begin
  Result := RequireMenuBar.TitleCount;
end;

function TCWSMenuBar.GetOpenIndex: Integer;
begin
  Result := RequireMenuBar.OpenIndex;
end;

procedure TCWSMenuBar.OpenMenu(AIndex: Integer);
begin
  RequireMenuBar.OpenMenu(AIndex, False);
end;

procedure TCWSMenuBar.CloseMenu;
begin
  RequireMenuBar.CloseMenu;
end;

procedure TCWSMenuBar.SetFillColor(AValue: Cardinal);
begin
  RequireMenuBar.FillColor := TAlphaColor(AValue);
end;

procedure TCWSMenuBar.SetTextColor(AValue: Cardinal);
begin
  RequireMenuBar.TextColor := TAlphaColor(AValue);
end;

procedure TCWSMenuBar.SetEnabled(AValue: Boolean);
begin
  RequireMenuBar.Enabled := AValue;
end;

procedure TCWSMenuBar.SetVisible(AValue: Boolean);
begin
  RequireMenuBar.Visible := AValue;
end;

function InitCWSMenuBar: ICWSMenuBar;
begin
  Result := TCWSMenuBar.Create;
end;

exports
  InitCWSMenuBar;

end.
