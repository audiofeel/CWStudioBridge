unit CWSBridge.ToggleSplitButton;

interface

uses
  System.Classes,
  FMX.Menus,
  CWSFMX.WinUI.SplitButton, CWSFMX.WinUI.GridFlyout;

type
  ICWSToggleSplitButton = interface(IUnknown)
    ['{B7D52B3E-2A6C-4D91-8F37-6A2E4C0B9D15}']
    procedure CreateToggleSplitButton(AParent: NativeInt); stdcall;
    procedure DestroyToggleSplitButton; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetChecked(AValue: Boolean); stdcall;
    function GetChecked: Boolean; stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure AddMenuItem(const AText: WideString;
      ACallback: NativeInt); stdcall;
    procedure AddMenuSeparator; stdcall;
    function AddGridItem(const AText: WideString): Integer; stdcall;
    procedure ClearGridItems; stdcall;
    function GetGridItemCount: Integer; stdcall;
    procedure SetGridItemText(AIndex: Integer; const AText: WideString); stdcall;
    procedure SetGridItemColor(AIndex: Integer; AColor: Cardinal); stdcall;
    procedure SetGridItemIconColor(AIndex: Integer; AColor: Cardinal); stdcall;
    procedure SetGridItemEnabled(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetGridItemTag(AIndex: Integer; AValue: NativeInt); stdcall;
    function GetGridItemTag(AIndex: Integer): NativeInt; stdcall;
  end;

  TCWSToggleSplitButton = class;

  TCWSToggleSplitButtonOwner = class(TComponent)
  private
    FWrapper: TCWSToggleSplitButton;
  public
    destructor Destroy; override;
  end;

  TCWSToggleSplitButtonCallback = procedure; stdcall;

  TCWSToggleSplitButton = class(TInterfacedObject, ICWSToggleSplitButton)
  private
    FButton: TCWSFMXToggleSplitButton;
    FMenu: TPopupMenu;
    FOwner: TCWSToggleSplitButtonOwner;
    FOnClickCallback: NativeInt;

    function RequireButton: TCWSFMXToggleSplitButton;
    function RequireMenu: TPopupMenu;
    function RequireGridItem(AIndex: Integer): TCWSFMXGridItem;
    procedure ApplyOnClick;
    procedure ButtonClick(Sender: TObject);
    procedure MenuItemClick(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateToggleSplitButton(AParent: NativeInt); stdcall;
    procedure DestroyToggleSplitButton; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetChecked(AValue: Boolean); stdcall;
    function GetChecked: Boolean; stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure AddMenuItem(const AText: WideString;
      ACallback: NativeInt); stdcall;
    procedure AddMenuSeparator; stdcall;
    function AddGridItem(const AText: WideString): Integer; stdcall;
    procedure ClearGridItems; stdcall;
    function GetGridItemCount: Integer; stdcall;
    procedure SetGridItemText(AIndex: Integer; const AText: WideString); stdcall;
    procedure SetGridItemColor(AIndex: Integer; AColor: Cardinal); stdcall;
    procedure SetGridItemIconColor(AIndex: Integer; AColor: Cardinal); stdcall;
    procedure SetGridItemEnabled(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetGridItemTag(AIndex: Integer; AValue: NativeInt); stdcall;
    function GetGridItemTag(AIndex: Integer): NativeInt; stdcall;
  end;

function InitCWSToggleSplitButton: ICWSToggleSplitButton; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSToggleSplitButtonOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FButton := nil;
    FWrapper.FMenu := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnClickCallback := 0;
  end;

  inherited;
end;

function TCWSToggleSplitButton.RequireButton: TCWSFMXToggleSplitButton;
begin
  if FButton = nil then
    raise Exception.Create
      ('CWStudio toggle split button has not been created.');

  Result := FButton;
end;

function TCWSToggleSplitButton.RequireMenu: TPopupMenu;
begin
  if FMenu = nil then
    raise Exception.Create
      ('CWStudio toggle split button menu has not been created.');

  Result := FMenu;
end;

function TCWSToggleSplitButton.RequireGridItem(
  AIndex: Integer): TCWSFMXGridItem;
var
  B: TCWSFMXToggleSplitButton;
begin
  B := RequireButton;

  if (AIndex < 0) or (AIndex >= B.GridItems.Count) then
    raise Exception.Create('Invalid toggle split button grid item index.');

  Result := B.GridItems[AIndex];
end;

procedure TCWSToggleSplitButton.ApplyOnClick;
begin
  if FButton = nil then
    Exit;

  if FOnClickCallback = 0 then
    FButton.OnClick := nil
  else
    FButton.OnClick := ButtonClick;
end;

procedure TCWSToggleSplitButton.ButtonClick(Sender: TObject);
var
  Callback: TCWSToggleSplitButtonCallback;
begin
  if FOnClickCallback = 0 then
    Exit;

  Callback := TCWSToggleSplitButtonCallback(Pointer(FOnClickCallback));
  Callback;
end;

procedure TCWSToggleSplitButton.MenuItemClick(Sender: TObject);
var
  Callback: TCWSToggleSplitButtonCallback;
  CallbackAddress: NativeInt;
begin
  if not(Sender is TMenuItem) then
    Exit;

  CallbackAddress := TMenuItem(Sender).Tag;
  if CallbackAddress = 0 then
    Exit;

  Callback := TCWSToggleSplitButtonCallback(Pointer(CallbackAddress));
  Callback;
end;

procedure TCWSToggleSplitButton.CreateToggleSplitButton(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FButton <> nil then
    raise Exception.Create
      ('CWStudio toggle split button has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSToggleSplitButtonOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FMenu := TPopupMenu.Create(TComponent(ParentObject));
    FButton := TCWSFMXToggleSplitButton.Create(TComponent(ParentObject));
    FButton.Parent := ParentObject;
    FButton.DropDownMenu := FMenu;
    ApplyOnClick;
  except
    if FButton <> nil then
    begin
      FButton.OnClick := nil;
      FButton.DropDownMenu := nil;
      FButton.Free;
      FButton := nil;
    end;

    if FMenu <> nil then
    begin
      FMenu.Free;
      FMenu := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSToggleSplitButton.DestroyToggleSplitButton;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FButton <> nil then
  begin
    FButton.OnClick := nil;
    FButton.DropDownMenu := nil;
    FButton.Free;
    FButton := nil;
  end;

  FreeAndNil(FMenu);
  FreeAndNil(FOwner);
  FOnClickCallback := 0;
end;

destructor TCWSToggleSplitButton.Destroy;
begin
  DestroyToggleSplitButton;
  inherited;
end;

procedure TCWSToggleSplitButton.SetPosition(X, Y: Single);
begin
  RequireButton.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSToggleSplitButton.SetBounds(X, Y, AWidth, AHeight: Single);
var
  B: TCWSFMXToggleSplitButton;
begin
  B := RequireButton;
  B.Position.Point := TPointF.Create(X, Y);
  B.Width := AWidth;
  B.Height := AHeight;
end;

procedure TCWSToggleSplitButton.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid toggle split button alignment.');

  RequireButton.Align := TAlignLayout(AValue);
end;

procedure TCWSToggleSplitButton.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid toggle split button anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireButton.Anchors := Anchors;
end;

procedure TCWSToggleSplitButton.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  B: TCWSFMXToggleSplitButton;
begin
  B := RequireButton;
  B.Margins.Left := ALeft;
  B.Margins.Top := ATop;
  B.Margins.Right := ARight;
  B.Margins.Bottom := ABottom;
end;

procedure TCWSToggleSplitButton.SetAutoSize(AValue: Boolean);
begin
  RequireButton.AutoSize := AValue;
end;

procedure TCWSToggleSplitButton.SetText(const AValue: WideString);
begin
  RequireButton.Text := AValue;
end;

procedure TCWSToggleSplitButton.SetEnabled(AValue: Boolean);
begin
  RequireButton.Enabled := AValue;
end;

procedure TCWSToggleSplitButton.SetVisible(AValue: Boolean);
begin
  RequireButton.Visible := AValue;
end;

procedure TCWSToggleSplitButton.SetChecked(AValue: Boolean);
begin
  RequireButton.Checked := AValue;
end;

function TCWSToggleSplitButton.GetChecked: Boolean;
begin
  Result := RequireButton.Checked;
end;

procedure TCWSToggleSplitButton.SetOnClick(ACallback: NativeInt);
begin
  FOnClickCallback := ACallback;
  ApplyOnClick;
end;

procedure TCWSToggleSplitButton.AddMenuItem(const AText: WideString;
  ACallback: NativeInt);
var
  Item: TMenuItem;
begin
  Item := TMenuItem.Create(RequireMenu);
  Item.Text := AText;
  Item.Tag := ACallback;
  if ACallback <> 0 then
    Item.OnClick := MenuItemClick;
  RequireMenu.AddObject(Item);
end;

procedure TCWSToggleSplitButton.AddMenuSeparator;
var
  Item: TMenuItem;
begin
  Item := TMenuItem.Create(RequireMenu);
  Item.Text := '-';
  RequireMenu.AddObject(Item);
end;

function TCWSToggleSplitButton.AddGridItem(
  const AText: WideString): Integer;
var
  Item: TCWSFMXGridItem;
begin
  Item := RequireButton.GridItems.Add;
  Item.Text := AText;
  Result := Item.Index;
end;

procedure TCWSToggleSplitButton.ClearGridItems;
begin
  RequireButton.GridItems.Clear;
end;

function TCWSToggleSplitButton.GetGridItemCount: Integer;
begin
  Result := RequireButton.GridItems.Count;
end;

procedure TCWSToggleSplitButton.SetGridItemText(AIndex: Integer;
  const AText: WideString);
begin
  RequireGridItem(AIndex).Text := AText;
end;

procedure TCWSToggleSplitButton.SetGridItemColor(AIndex: Integer;
  AColor: Cardinal);
begin
  RequireGridItem(AIndex).Color := TAlphaColor(AColor);
end;

procedure TCWSToggleSplitButton.SetGridItemIconColor(AIndex: Integer;
  AColor: Cardinal);
begin
  RequireGridItem(AIndex).IconColor := TAlphaColor(AColor);
end;

procedure TCWSToggleSplitButton.SetGridItemEnabled(AIndex: Integer;
  AValue: Boolean);
begin
  RequireGridItem(AIndex).Enabled := AValue;
end;

procedure TCWSToggleSplitButton.SetGridItemTag(AIndex: Integer;
  AValue: NativeInt);
begin
  RequireGridItem(AIndex).Tag := AValue;
end;

function TCWSToggleSplitButton.GetGridItemTag(AIndex: Integer): NativeInt;
begin
  Result := RequireGridItem(AIndex).Tag;
end;

function InitCWSToggleSplitButton: ICWSToggleSplitButton;
begin
  Result := TCWSToggleSplitButton.Create;
end;

exports
  InitCWSToggleSplitButton;

end.
