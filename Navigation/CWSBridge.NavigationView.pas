unit CWSBridge.NavigationView;

interface

uses
  System.Classes,
  FMX.Types,
  CWSFMX.WinUI.NavigationView;

type
  ICWSNavigationView = interface(IUnknown)
    ['{E8B42D71-5C96-4A13-8D27-1F60B3C9A542}']
    procedure CreateNavigationView(AParent: NativeInt); stdcall;
    procedure DestroyNavigationView; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    function AddMenuItem(const AText, AGlyph, APageKey: WideString)
      : Integer; stdcall;
    function AddFooterItem(const AText, AGlyph, APageKey: WideString)
      : Integer; stdcall;
    function AddMenuSeparator: Integer; stdcall;
    function AddMenuHeader(const AText: WideString): Integer; stdcall;
    function AddFooterSeparator: Integer; stdcall;
    function AddFooterHeader(const AText: WideString): Integer; stdcall;
    procedure DeleteMenuItem(AIndex: Integer); stdcall;
    procedure DeleteFooterItem(AIndex: Integer); stdcall;
    procedure ClearItems; stdcall;
    function GetMenuItemCount: Integer; stdcall;
    function GetFooterItemCount: Integer; stdcall;
    function GetItemText(AFooter: Boolean; AIndex: Integer)
      : WideString; stdcall;
    function GetItemPageKey(AFooter: Boolean; AIndex: Integer)
      : WideString; stdcall;
    procedure SetItemPageKey(AFooter: Boolean; AIndex: Integer;
      const APageKey: WideString); stdcall;
    procedure SetItemEnabled(AFooter: Boolean; AIndex: Integer;
      AValue: Boolean); stdcall;
    procedure SetItemVisible(AFooter: Boolean; AIndex: Integer;
      AValue: Boolean); stdcall;
    procedure SetSelectedIndex(AIndex: Integer); stdcall;
    procedure SetSelectedFooterIndex(AIndex: Integer); stdcall;
    function GetSelectedIndex: Integer; stdcall;
    function GetSelectedIsFooter: Boolean; stdcall;
    function GetSelectedText: WideString; stdcall;
    function GetSelectedPageKey: WideString; stdcall;
    procedure SetPaneDisplayMode(AValue: Integer); stdcall;
    procedure SetPaneStyle(AValue: Integer); stdcall;
    procedure SetPaneTitle(const AValue: WideString); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetSettingsText(const AValue: WideString); stdcall;
    procedure SetSearchPlaceholder(const AValue: WideString); stdcall;
    procedure SetPaneOpen(AValue: Boolean); stdcall;
    function GetPaneOpen: Boolean; stdcall;
    procedure SetShowSettings(AValue: Boolean); stdcall;
    procedure SetShowSearchBox(AValue: Boolean); stdcall;
    procedure SetShowBackButton(AValue: Boolean); stdcall;
    procedure SetShowPaneToggleButton(AValue: Boolean); stdcall;
    procedure SetShowContentBackground(AValue: Boolean); stdcall;
    procedure SetShowFooterSeparator(AValue: Boolean); stdcall;
    procedure SetAlwaysShowHeader(AValue: Boolean); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetOnSelectionChanged(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSNavigationView = class;

  TCWSNavigationViewOwner = class(TComponent)
  private
    FWrapper: TCWSNavigationView;
  public
    destructor Destroy; override;
  end;

  TCWSNavigationViewCallback = procedure; stdcall;

  TCWSNavigationView = class(TInterfacedObject, ICWSNavigationView)
  private
    FView: TCWSFMXNavigationView;
    FOwner: TCWSNavigationViewOwner;
    FOnSelectionChangedCallback: NativeInt;

    function RequireView: TCWSFMXNavigationView;
    function RequireItem(AFooter: Boolean; AIndex: Integer): TCWSFMXNavItem;
    procedure ApplyCallbacks;
    procedure ViewSelectionChanged(Sender: TObject; AItem: TCWSFMXNavItem);
  public
    destructor Destroy; override;

    procedure CreateNavigationView(AParent: NativeInt); stdcall;
    procedure DestroyNavigationView; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    function AddMenuItem(const AText, AGlyph, APageKey: WideString)
      : Integer; stdcall;
    function AddFooterItem(const AText, AGlyph, APageKey: WideString)
      : Integer; stdcall;
    function AddMenuSeparator: Integer; stdcall;
    function AddMenuHeader(const AText: WideString): Integer; stdcall;
    function AddFooterSeparator: Integer; stdcall;
    function AddFooterHeader(const AText: WideString): Integer; stdcall;
    procedure DeleteMenuItem(AIndex: Integer); stdcall;
    procedure DeleteFooterItem(AIndex: Integer); stdcall;
    procedure ClearItems; stdcall;
    function GetMenuItemCount: Integer; stdcall;
    function GetFooterItemCount: Integer; stdcall;
    function GetItemText(AFooter: Boolean; AIndex: Integer)
      : WideString; stdcall;
    function GetItemPageKey(AFooter: Boolean; AIndex: Integer)
      : WideString; stdcall;
    procedure SetItemPageKey(AFooter: Boolean; AIndex: Integer;
      const APageKey: WideString); stdcall;
    procedure SetItemEnabled(AFooter: Boolean; AIndex: Integer;
      AValue: Boolean); stdcall;
    procedure SetItemVisible(AFooter: Boolean; AIndex: Integer;
      AValue: Boolean); stdcall;
    procedure SetSelectedIndex(AIndex: Integer); stdcall;
    procedure SetSelectedFooterIndex(AIndex: Integer); stdcall;
    function GetSelectedIndex: Integer; stdcall;
    function GetSelectedIsFooter: Boolean; stdcall;
    function GetSelectedText: WideString; stdcall;
    function GetSelectedPageKey: WideString; stdcall;
    procedure SetPaneDisplayMode(AValue: Integer); stdcall;
    procedure SetPaneStyle(AValue: Integer); stdcall;
    procedure SetPaneTitle(const AValue: WideString); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetSettingsText(const AValue: WideString); stdcall;
    procedure SetSearchPlaceholder(const AValue: WideString); stdcall;
    procedure SetPaneOpen(AValue: Boolean); stdcall;
    function GetPaneOpen: Boolean; stdcall;
    procedure SetShowSettings(AValue: Boolean); stdcall;
    procedure SetShowSearchBox(AValue: Boolean); stdcall;
    procedure SetShowBackButton(AValue: Boolean); stdcall;
    procedure SetShowPaneToggleButton(AValue: Boolean); stdcall;
    procedure SetShowContentBackground(AValue: Boolean); stdcall;
    procedure SetShowFooterSeparator(AValue: Boolean); stdcall;
    procedure SetAlwaysShowHeader(AValue: Boolean); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetOnSelectionChanged(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSNavigationView: ICWSNavigationView; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Forms, FMX.Controls,
  CWSBridge.Frame;

destructor TCWSNavigationViewOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FView := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnSelectionChangedCallback := 0;
  end;

  inherited;
end;

function TCWSNavigationView.RequireView: TCWSFMXNavigationView;
begin
  if FView = nil then
    raise Exception.Create('CWStudio navigation view has not been created.');

  Result := FView;
end;

function TCWSNavigationView.RequireItem(AFooter: Boolean; AIndex: Integer)
  : TCWSFMXNavItem;
var
  View: TCWSFMXNavigationView;
  Items: TCWSFMXNavItems;
begin
  View := RequireView;
  if AFooter then
    Items := View.FooterMenuItems
  else
    Items := View.MenuItems;

  if (AIndex < 0) or (AIndex >= Items.Count) then
    raise Exception.Create('Invalid navigation item index.');

  Result := Items[AIndex];
end;

procedure TCWSNavigationView.ApplyCallbacks;
begin
  if FView = nil then
    Exit;

  if FOnSelectionChangedCallback = 0 then
    FView.OnSelectionChanged := nil
  else
    FView.OnSelectionChanged := ViewSelectionChanged;
end;

procedure TCWSNavigationView.ViewSelectionChanged(Sender: TObject;
  AItem: TCWSFMXNavItem);
var
  Callback: TCWSNavigationViewCallback;
begin
  if FOnSelectionChangedCallback = 0 then
    Exit;

  Callback := TCWSNavigationViewCallback(Pointer(FOnSelectionChangedCallback));
  Callback;
end;

procedure TCWSNavigationView.CreateNavigationView(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FView <> nil then
    raise Exception.Create
      ('CWStudio navigation view has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if (ParentObject = nil) or not((ParentObject is TControl) or
    (ParentObject is TCommonCustomForm)) then
    raise Exception.Create
      ('Navigation view parent must be an FMX control or form.');

  FOwner := TCWSNavigationViewOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FView := TCWSFMXNavigationView.Create(TComponent(ParentObject));
    FView.Parent := ParentObject;
    ApplyCallbacks;
  except
    FreeAndNil(FView);
    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSNavigationView.DestroyNavigationView;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FView <> nil then
  begin
    FView.OnSelectionChanged := nil;
    FView.Free;
    FView := nil;
  end;

  FOnSelectionChangedCallback := 0;
  FreeAndNil(FOwner);
end;

destructor TCWSNavigationView.Destroy;
begin
  DestroyNavigationView;
  inherited;
end;

function TCWSNavigationView.GetHandle: TFmxObject;
begin
  Result := RequireView;
end;

procedure TCWSNavigationView.SetPosition(X, Y: Single);
begin
  RequireView.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSNavigationView.SetBounds(X, Y, AWidth, AHeight: Single);
var
  View: TCWSFMXNavigationView;
begin
  View := RequireView;
  View.Position.Point := TPointF.Create(X, Y);
  View.Width := AWidth;
  View.Height := AHeight;
end;

procedure TCWSNavigationView.SetAlign(AValue: Integer);
var
  View: TCWSFMXNavigationView;
begin
  if (AValue < Ord(Low(TAlignLayout))) or
     (AValue > Ord(High(TAlignLayout))) then
    raise EArgumentException.Create('Invalid navigation view alignment.');

  View := RequireView;
  View.Align := TAlignLayout(AValue);
end;

procedure TCWSNavigationView.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid navigation view anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireView.Anchors := Anchors;
end;

procedure TCWSNavigationView.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  View: TCWSFMXNavigationView;
begin
  View := RequireView;
  View.Margins.Left := ALeft;
  View.Margins.Top := ATop;
  View.Margins.Right := ARight;
  View.Margins.Bottom := ABottom;
end;

function TCWSNavigationView.AddMenuItem(const AText, AGlyph,
  APageKey: WideString): Integer;
var
  Item: TCWSFMXNavItem;
begin
  Item := RequireView.MenuItems.AddItem(AText, AGlyph);
  Item.PageClass := CWSBridgeBlankPageClassName;
  Item.TagString := APageKey;
  Result := Item.Index;
end;

function TCWSNavigationView.AddFooterItem(const AText, AGlyph,
  APageKey: WideString): Integer;
var
  Item: TCWSFMXNavItem;
begin
  Item := RequireView.FooterMenuItems.AddItem(AText, AGlyph);
  Item.PageClass := CWSBridgeBlankPageClassName;
  Item.TagString := APageKey;
  Result := Item.Index;
end;

function TCWSNavigationView.AddMenuSeparator: Integer;
var
  Item: TCWSFMXNavItem;
begin
  Item := RequireView.MenuItems.AddSeparator;
  Result := Item.Index;
end;

function TCWSNavigationView.AddMenuHeader(const AText: WideString): Integer;
var
  Item: TCWSFMXNavItem;
begin
  Item := RequireView.MenuItems.AddHeader(AText);
  Result := Item.Index;
end;

function TCWSNavigationView.AddFooterSeparator: Integer;
var
  Item: TCWSFMXNavItem;
begin
  Item := RequireView.FooterMenuItems.AddSeparator;
  Result := Item.Index;
end;

function TCWSNavigationView.AddFooterHeader(const AText: WideString): Integer;
var
  Item: TCWSFMXNavItem;
begin
  Item := RequireView.FooterMenuItems.AddHeader(AText);
  Result := Item.Index;
end;

procedure TCWSNavigationView.DeleteMenuItem(AIndex: Integer);
var
  Items: TCWSFMXNavItems;
begin
  Items := RequireView.MenuItems;
  if (AIndex < 0) or (AIndex >= Items.Count) then
    raise Exception.Create('Invalid navigation menu item index.');

  Items.Delete(AIndex);
end;

procedure TCWSNavigationView.DeleteFooterItem(AIndex: Integer);
var
  Items: TCWSFMXNavItems;
begin
  Items := RequireView.FooterMenuItems;
  if (AIndex < 0) or (AIndex >= Items.Count) then
    raise Exception.Create('Invalid navigation footer item index.');

  Items.Delete(AIndex);
end;

procedure TCWSNavigationView.ClearItems;
var
  View: TCWSFMXNavigationView;
begin
  View := RequireView;
  View.BeginUpdate;
  try
    View.MenuItems.Clear;
    View.FooterMenuItems.Clear;
  finally
    View.EndUpdate;
  end;
end;

function TCWSNavigationView.GetMenuItemCount: Integer;
begin
  Result := RequireView.MenuItems.Count;
end;

function TCWSNavigationView.GetFooterItemCount: Integer;
begin
  Result := RequireView.FooterMenuItems.Count;
end;

function TCWSNavigationView.GetItemText(AFooter: Boolean; AIndex: Integer)
  : WideString;
begin
  Result := RequireItem(AFooter, AIndex).Text;
end;

function TCWSNavigationView.GetItemPageKey(AFooter: Boolean; AIndex: Integer)
  : WideString;
begin
  Result := RequireItem(AFooter, AIndex).TagString;
end;

procedure TCWSNavigationView.SetItemPageKey(AFooter: Boolean; AIndex: Integer;
  const APageKey: WideString);
begin
  RequireItem(AFooter, AIndex).TagString := APageKey;
end;

procedure TCWSNavigationView.SetItemEnabled(AFooter: Boolean; AIndex: Integer;
  AValue: Boolean);
begin
  RequireItem(AFooter, AIndex).Enabled := AValue;
end;

procedure TCWSNavigationView.SetItemVisible(AFooter: Boolean; AIndex: Integer;
  AValue: Boolean);
begin
  RequireItem(AFooter, AIndex).Visible := AValue;
end;

procedure TCWSNavigationView.SetSelectedIndex(AIndex: Integer);
var
  View: TCWSFMXNavigationView;
begin
  View := RequireView;
  if AIndex = -1 then
  begin
    View.SelectedItem := nil;
    Exit;
  end;

  if (AIndex < 0) or (AIndex >= View.MenuItems.Count) then
    raise Exception.Create('Invalid selected navigation menu index.');

  if View.MenuItems[AIndex].Kind <> nikItem then
    raise Exception.Create
      ('A navigation separator or header cannot be selected.');

  View.SelectedItem := View.MenuItems[AIndex];
end;

procedure TCWSNavigationView.SetSelectedFooterIndex(AIndex: Integer);
var
  View: TCWSFMXNavigationView;
begin
  View := RequireView;
  if AIndex = -1 then
  begin
    View.SelectedItem := nil;
    Exit;
  end;

  if (AIndex < 0) or (AIndex >= View.FooterMenuItems.Count) then
    raise Exception.Create('Invalid selected navigation footer index.');

  if View.FooterMenuItems[AIndex].Kind <> nikItem then
    raise Exception.Create
      ('A navigation separator or header cannot be selected.');

  View.SelectedItem := View.FooterMenuItems[AIndex];
end;

function TCWSNavigationView.GetSelectedIndex: Integer;
var
  View: TCWSFMXNavigationView;
  I: Integer;
begin
  View := RequireView;
  Result := -1;

  if View.SelectedItem = nil then
    Exit;

  for I := 0 to View.MenuItems.Count - 1 do
    if View.MenuItems[I] = View.SelectedItem then
      Exit(I);

  for I := 0 to View.FooterMenuItems.Count - 1 do
    if View.FooterMenuItems[I] = View.SelectedItem then
      Exit(I);
end;

function TCWSNavigationView.GetSelectedIsFooter: Boolean;
var
  View: TCWSFMXNavigationView;
  I: Integer;
begin
  View := RequireView;
  Result := False;

  if View.SelectedItem = nil then
    Exit;

  for I := 0 to View.FooterMenuItems.Count - 1 do
    if View.FooterMenuItems[I] = View.SelectedItem then
      Exit(True);
end;

function TCWSNavigationView.GetSelectedText: WideString;
var
  Item: TCWSFMXNavItem;
begin
  Item := RequireView.SelectedItem;
  if Item <> nil then
    Result := Item.Text
  else
    Result := '';
end;

function TCWSNavigationView.GetSelectedPageKey: WideString;
var
  Item: TCWSFMXNavItem;
begin
  Item := RequireView.SelectedItem;
  if Item <> nil then
    Result := Item.TagString
  else
    Result := '';
end;

procedure TCWSNavigationView.SetPaneDisplayMode(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXNavPaneDisplayMode))) or
    (AValue > Ord(High(TCWSFMXNavPaneDisplayMode))) then
    raise Exception.Create('Invalid navigation pane display mode.');

  RequireView.PaneDisplayMode := TCWSFMXNavPaneDisplayMode(AValue);
end;

procedure TCWSNavigationView.SetPaneStyle(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXNavPaneStyle))) or
    (AValue > Ord(High(TCWSFMXNavPaneStyle))) then
    raise Exception.Create('Invalid navigation pane style.');

  RequireView.PaneStyle := TCWSFMXNavPaneStyle(AValue);
end;

procedure TCWSNavigationView.SetPaneTitle(const AValue: WideString);
begin
  RequireView.PaneTitle := AValue;
end;

procedure TCWSNavigationView.SetHeader(const AValue: WideString);
begin
  RequireView.Header := AValue;
end;

procedure TCWSNavigationView.SetSettingsText(const AValue: WideString);
begin
  RequireView.SettingsText := AValue;
end;

procedure TCWSNavigationView.SetSearchPlaceholder(const AValue: WideString);
begin
  RequireView.SearchPlaceholder := AValue;
end;

procedure TCWSNavigationView.SetPaneOpen(AValue: Boolean);
begin
  RequireView.PaneOpen := AValue;
end;

function TCWSNavigationView.GetPaneOpen: Boolean;
begin
  Result := RequireView.PaneOpen;
end;

procedure TCWSNavigationView.SetShowSettings(AValue: Boolean);
begin
  RequireView.ShowSettings := AValue;
end;

procedure TCWSNavigationView.SetShowSearchBox(AValue: Boolean);
begin
  RequireView.ShowSearchBox := AValue;
end;

procedure TCWSNavigationView.SetShowBackButton(AValue: Boolean);
begin
  RequireView.ShowBackButton := AValue;
end;

procedure TCWSNavigationView.SetShowPaneToggleButton(AValue: Boolean);
begin
  RequireView.ShowPaneToggleButton := AValue;
end;

procedure TCWSNavigationView.SetShowContentBackground(AValue: Boolean);
begin
  RequireView.ShowContentBackground := AValue;
end;

procedure TCWSNavigationView.SetShowFooterSeparator(AValue: Boolean);
begin
  RequireView.ShowFooterSeparator := AValue;
end;

procedure TCWSNavigationView.SetAlwaysShowHeader(AValue: Boolean);
begin
  RequireView.AlwaysShowHeader := AValue;
end;

procedure TCWSNavigationView.SetAnimations(AValue: Boolean);
begin
  RequireView.Animations := AValue;
end;

procedure TCWSNavigationView.SetOnSelectionChanged(ACallback: NativeInt);
begin
  FOnSelectionChangedCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSNavigationView.SetEnabled(AValue: Boolean);
begin
  RequireView.Enabled := AValue;
end;

procedure TCWSNavigationView.SetVisible(AValue: Boolean);
begin
  RequireView.Visible := AValue;
end;

function InitCWSNavigationView: ICWSNavigationView;
begin
  Result := TCWSNavigationView.Create;
end;

exports
  InitCWSNavigationView;

end.
