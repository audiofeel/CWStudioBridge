unit CWSBridge.PopupMenu;

interface

uses
  System.Classes, System.Generics.Collections,
  FMX.Types, FMX.Menus,
  CWSFMX.WinUI.PopupMenu;

type
  ICWSPopupMenu = interface(IUnknown)
    ['{F31C8A62-5D74-4E91-AB20-7C6D3E5F8142}']
    procedure CreatePopupMenu(AParent: NativeInt); stdcall;
    procedure DestroyPopupMenu; stdcall;
    function AddMenuItem(const AText: WideString; ACallback: NativeInt)
      : Integer; stdcall;
    function AddSubMenuItem(AParentIndex: Integer; const AText: WideString;
      ACallback: NativeInt): Integer; stdcall;
    procedure AddMenuSeparator; stdcall;
    procedure SetItemEnabled(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetItemChecked(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetItemVisible(AIndex: Integer; AValue: Boolean); stdcall;
    function GetItemCount: Integer; stdcall;
    procedure SetMenuMode(AValue: Integer); stdcall;
    procedure SetPrimaryCount(AValue: Integer); stdcall;
    procedure SetAcrylicEnabled(AValue: Boolean); stdcall;
    procedure SetShadowEnabled(AValue: Boolean); stdcall;
    procedure SetMaxVisibleItems(AValue: Integer); stdcall;
    procedure SetItemHeight(AValue: Single); stdcall;
    procedure SetFontFamily(const AValue: WideString); stdcall;
    procedure SetFontSize(AValue: Single); stdcall;
    procedure SetBackgroundColor(AValue: Cardinal); stdcall;
    procedure SetBorderColor(AValue: Cardinal); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetShortcutColor(AValue: Cardinal); stdcall;
    procedure SetCornerRadius(AValue: Single); stdcall;
    procedure PopupAt(X, Y: Single); stdcall;
    procedure Close; stdcall;
    function IsOpen: Boolean; stdcall;
    procedure SetOnClosed(ACallback: NativeInt); stdcall;
  end;

  ICWSPopupMenuAccess = interface(IUnknown)
    ['{A73D5E91-4B26-48C0-9F17-6D2E8A5C3147}']
    function GetFMXMenu: NativeInt; stdcall;
  end;

  TCWSPopupMenu = class;

  TCWSPopupMenuOwner = class(TComponent)
  private
    FWrapper: TCWSPopupMenu;
  public
    destructor Destroy; override;
  end;

  TCWSPopupMenuItemClickCallback = procedure; stdcall;
  TCWSPopupMenuClosedCallback = procedure; stdcall;

  TCWSPopupMenu = class(TInterfacedObject, ICWSPopupMenu, ICWSPopupMenuAccess)
  private
    FPopupMenu: TCWSFMXPopupMenu;
    FPopupOwnerObject: TFmxObject;
    FOwner: TCWSPopupMenuOwner;
    FItems: TList<TMenuItem>;
    FOnClosedCallback: NativeInt;
    FBackgroundColor: Cardinal;
    FBorderColor: Cardinal;
    FTextColor: Cardinal;
    FShortcutColor: Cardinal;

    function RequirePopupMenu: TCWSFMXPopupMenu;
    function RequireItem(AIndex: Integer): TMenuItem;
    procedure MenuItemClick(Sender: TObject);
    procedure MenuClosed(Sender: TObject);
    procedure ApplyOnClosed;
  public
    destructor Destroy; override;

    procedure CreatePopupMenu(AParent: NativeInt); stdcall;
    procedure DestroyPopupMenu; stdcall;
    function AddMenuItem(const AText: WideString; ACallback: NativeInt)
      : Integer; stdcall;
    function AddSubMenuItem(AParentIndex: Integer; const AText: WideString;
      ACallback: NativeInt): Integer; stdcall;
    procedure AddMenuSeparator; stdcall;
    procedure SetItemEnabled(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetItemChecked(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetItemVisible(AIndex: Integer; AValue: Boolean); stdcall;
    function GetItemCount: Integer; stdcall;
    procedure SetMenuMode(AValue: Integer); stdcall;
    procedure SetPrimaryCount(AValue: Integer); stdcall;
    procedure SetAcrylicEnabled(AValue: Boolean); stdcall;
    procedure SetShadowEnabled(AValue: Boolean); stdcall;
    procedure SetMaxVisibleItems(AValue: Integer); stdcall;
    procedure SetItemHeight(AValue: Single); stdcall;
    procedure SetFontFamily(const AValue: WideString); stdcall;
    procedure SetFontSize(AValue: Single); stdcall;
    procedure SetBackgroundColor(AValue: Cardinal); stdcall;
    procedure SetBorderColor(AValue: Cardinal); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetShortcutColor(AValue: Cardinal); stdcall;
    procedure SetCornerRadius(AValue: Single); stdcall;
    procedure PopupAt(X, Y: Single); stdcall;
    procedure Close; stdcall;
    function IsOpen: Boolean; stdcall;
    procedure SetOnClosed(ACallback: NativeInt); stdcall;

    function GetFMXMenu: NativeInt; stdcall;
  end;

function InitCWSPopupMenu: ICWSPopupMenu; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Controls, FMX.Forms,
  CWSFMX.WinUI.Theme;

destructor TCWSPopupMenuOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FPopupMenu := nil;
    FWrapper.FPopupOwnerObject := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnClosedCallback := 0;

    if FWrapper.FItems <> nil then
      FWrapper.FItems.Clear;
  end;

  inherited;
end;

function TCWSPopupMenu.RequirePopupMenu: TCWSFMXPopupMenu;
begin
  if FPopupMenu = nil then
    raise Exception.Create('CWStudio popup menu has not been created.');

  Result := FPopupMenu;
end;

function TCWSPopupMenu.RequireItem(AIndex: Integer): TMenuItem;
begin
  if FItems = nil then
    raise Exception.Create('CWStudio popup menu has not been created.');

  if (AIndex < 0) or (AIndex >= FItems.Count) then
    raise Exception.Create('Invalid popup menu item index.');

  Result := FItems[AIndex];
end;

procedure TCWSPopupMenu.MenuItemClick(Sender: TObject);
var
  Callback: TCWSPopupMenuItemClickCallback;
  CallbackAddress: NativeInt;
begin
  if not(Sender is TMenuItem) then
    Exit;

  CallbackAddress := TMenuItem(Sender).Tag;

  if CallbackAddress = 0 then
    Exit;

  Callback := TCWSPopupMenuItemClickCallback(Pointer(CallbackAddress));
  Callback;
end;

procedure TCWSPopupMenu.MenuClosed(Sender: TObject);
var
  Callback: TCWSPopupMenuClosedCallback;
begin
  if FOnClosedCallback = 0 then
    Exit;

  Callback := TCWSPopupMenuClosedCallback(Pointer(FOnClosedCallback));
  Callback;
end;

procedure TCWSPopupMenu.ApplyOnClosed;
begin
  if FPopupMenu = nil then
    Exit;

  if FOnClosedCallback = 0 then
    FPopupMenu.OnClosed := nil
  else
    FPopupMenu.OnClosed := MenuClosed;
end;

procedure TCWSPopupMenu.CreatePopupMenu(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FPopupMenu <> nil then
    raise Exception.Create('CWStudio popup menu has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));

  if (ParentObject = nil) or not((ParentObject is TControl) or
    (ParentObject is TCommonCustomForm)) then
    raise Exception.Create('Popup menu parent must be an FMX control or form.');

  FPopupOwnerObject := ParentObject;
  FOwner := TCWSPopupMenuOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FItems := TList<TMenuItem>.Create;
    FPopupMenu := TCWSFMXPopupMenu.Create(TComponent(ParentObject));
    ApplyOnClosed;
  except
    FreeAndNil(FPopupMenu);
    FreeAndNil(FItems);
    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    FPopupOwnerObject := nil;
    raise;
  end;
end;

procedure TCWSPopupMenu.DestroyPopupMenu;
var
  I: Integer;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FPopupMenu <> nil then
  begin
    FPopupMenu.OnClosed := nil;
    FPopupMenu.Close;

    if FItems <> nil then
      for I := 0 to FItems.Count - 1 do
      begin
        FItems[I].OnClick := nil;
        FItems[I].Tag := 0;
      end;

    FPopupMenu.Free;
    FPopupMenu := nil;
  end;

  FreeAndNil(FItems);
  FPopupOwnerObject := nil;
  FreeAndNil(FOwner);
  FOnClosedCallback := 0;
end;

destructor TCWSPopupMenu.Destroy;
begin
  DestroyPopupMenu;
  inherited;
end;

function TCWSPopupMenu.AddMenuItem(const AText: WideString;
  ACallback: NativeInt): Integer;
var
  Item: TMenuItem;
begin
  Item := TMenuItem.Create(RequirePopupMenu);
  try
    Item.Text := AText;
    Item.Tag := ACallback;
    if ACallback <> 0 then
      Item.OnClick := MenuItemClick;
    RequirePopupMenu.AddObject(Item);
    Result := FItems.Add(Item);
  except
    Item.Free;
    raise;
  end;
end;

function TCWSPopupMenu.AddSubMenuItem(AParentIndex: Integer;
  const AText: WideString; ACallback: NativeInt): Integer;
var
  ParentItem: TMenuItem;
  Item: TMenuItem;
begin
  ParentItem := RequireItem(AParentIndex);
  if ParentItem.IsSeparator then
    raise Exception.Create('A separator cannot contain submenu items.');

  Item := TMenuItem.Create(RequirePopupMenu);
  try
    Item.Text := AText;
    Item.Tag := ACallback;
    if ACallback <> 0 then
      Item.OnClick := MenuItemClick;
    ParentItem.AddObject(Item);
    Result := FItems.Add(Item);
  except
    Item.Free;
    raise;
  end;
end;

procedure TCWSPopupMenu.AddMenuSeparator;
var
  Item: TMenuItem;
begin
  Item := TMenuItem.Create(RequirePopupMenu);
  try
    Item.Text := '-';
    RequirePopupMenu.AddObject(Item);
    FItems.Add(Item);
  except
    Item.Free;
    raise;
  end;
end;

procedure TCWSPopupMenu.SetItemEnabled(AIndex: Integer; AValue: Boolean);
begin
  RequireItem(AIndex).Enabled := AValue;
end;

procedure TCWSPopupMenu.SetItemChecked(AIndex: Integer; AValue: Boolean);
begin
  RequireItem(AIndex).IsChecked := AValue;
end;

procedure TCWSPopupMenu.SetItemVisible(AIndex: Integer; AValue: Boolean);
begin
  RequireItem(AIndex).Visible := AValue;
end;

function TCWSPopupMenu.GetItemCount: Integer;
begin
  if FItems = nil then
    Result := 0
  else
    Result := FItems.Count;
end;

procedure TCWSPopupMenu.SetMenuMode(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXPopupMenuMode))) or
    (AValue > Ord(High(TCWSFMXPopupMenuMode))) then
    raise Exception.Create('Invalid popup menu mode.');

  RequirePopupMenu.MenuMode := TCWSFMXPopupMenuMode(AValue);
end;

procedure TCWSPopupMenu.SetPrimaryCount(AValue: Integer);
begin
  if AValue < -1 then
    raise Exception.Create('Invalid popup menu primary count.');

  RequirePopupMenu.PrimaryCount := AValue;
end;

procedure TCWSPopupMenu.SetAcrylicEnabled(AValue: Boolean);
begin
  RequirePopupMenu.AcrylicEnabled := AValue;
end;

procedure TCWSPopupMenu.SetShadowEnabled(AValue: Boolean);
begin
  RequirePopupMenu.ShadowEnabled := AValue;
end;

procedure TCWSPopupMenu.SetMaxVisibleItems(AValue: Integer);
begin
  if AValue < 0 then
    raise Exception.Create('Invalid popup menu maximum visible item count.');

  RequirePopupMenu.MaxVisibleItems := AValue;
end;

procedure TCWSPopupMenu.SetItemHeight(AValue: Single);
begin
  RequirePopupMenu.ItemHeight := AValue;
end;

procedure TCWSPopupMenu.SetFontFamily(const AValue: WideString);
begin
  RequirePopupMenu.FontFamily := AValue;
end;

procedure TCWSPopupMenu.SetFontSize(AValue: Single);
begin
  RequirePopupMenu.FontSize := AValue;
end;

procedure TCWSPopupMenu.SetBackgroundColor(AValue: Cardinal);
begin
  FBackgroundColor := AValue;
  RequirePopupMenu.BackgroundColor := TAlphaColor(AValue);
end;

procedure TCWSPopupMenu.SetBorderColor(AValue: Cardinal);
begin
  FBorderColor := AValue;
  RequirePopupMenu.BorderColor := TAlphaColor(AValue);
end;

procedure TCWSPopupMenu.SetTextColor(AValue: Cardinal);
begin
  FTextColor := AValue;
  RequirePopupMenu.TextColor := TAlphaColor(AValue);
end;

procedure TCWSPopupMenu.SetShortcutColor(AValue: Cardinal);
begin
  FShortcutColor := AValue;
  RequirePopupMenu.ShortcutColor := TAlphaColor(AValue);
end;

procedure TCWSPopupMenu.SetCornerRadius(AValue: Single);
begin
  RequirePopupMenu.CornerRadius := AValue;
end;

procedure TCWSPopupMenu.PopupAt(X, Y: Single);
var
  P: TPointF;
  OwnerObject: TFmxObject;
  M: TCWSFMXPopupMenu;
  Pal: TCWSFMXPalette;
  PaletteSource: ICWSFMXPaletteSource;
begin
  M := RequirePopupMenu;
  OwnerObject := FPopupOwnerObject;

  if OwnerObject = nil then
    raise Exception.Create('Popup menu owner object is no longer available.');

  if OwnerObject is TCommonCustomForm then
    P := TCommonCustomForm(OwnerObject).ClientToScreen(TPointF.Create(X, Y))
  else if OwnerObject is TControl then
    P := TControl(OwnerObject).LocalToScreen(TPointF.Create(X, Y))
  else
    raise Exception.Create('Popup menu owner must be an FMX control or form.');

  if Supports(OwnerObject, ICWSFMXPaletteSource, PaletteSource) then
    Pal := PaletteSource.GetPalette
  else
    Pal := FindPalette(OwnerObject);

  M.BackgroundColor := Pal.AcrylicBackgroundFillDefaultFallback;
  M.BorderColor := Pal.SurfaceStrokeFlyout;
  M.TextColor := Pal.TextFillPrimary;
  M.DisabledTextColor := Pal.TextFillDisabled;
  M.ShortcutColor := Pal.TextFillSecondary;
  M.HoverColor := Pal.SubtleFillSecondary;
  M.PressedColor := Pal.SubtleFillTertiary;
  M.SeparatorColor := Pal.DividerStrokeDefault;

  if FBackgroundColor <> 0 then
    M.BackgroundColor := TAlphaColor(FBackgroundColor);

  if FBorderColor <> 0 then
    M.BorderColor := TAlphaColor(FBorderColor);

  if FTextColor <> 0 then
    M.TextColor := TAlphaColor(FTextColor);

  if FShortcutColor <> 0 then
    M.ShortcutColor := TAlphaColor(FShortcutColor);

  M.PopupComponent := OwnerObject;
  M.Popup(P.X, P.Y);
end;

procedure TCWSPopupMenu.Close;
begin
  RequirePopupMenu.Close;
end;

function TCWSPopupMenu.IsOpen: Boolean;
begin
  Result := RequirePopupMenu.IsOpen;
end;

procedure TCWSPopupMenu.SetOnClosed(ACallback: NativeInt);
begin
  FOnClosedCallback := ACallback;

  ApplyOnClosed;
end;

function TCWSPopupMenu.GetFMXMenu: NativeInt;
begin
  Result := NativeInt(RequirePopupMenu);
end;

function InitCWSPopupMenu: ICWSPopupMenu;
begin
  Result := TCWSPopupMenu.Create;
end;

exports
  InitCWSPopupMenu;

end.
