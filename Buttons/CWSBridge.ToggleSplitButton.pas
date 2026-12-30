unit CWSBridge.ToggleSplitButton;

interface

uses
  System.Classes,
  FMX.Menus,
  CWSFMX.WinUI.SplitButton, CWSFMX.WinUI.GridFlyout, CWSFMX.WinUI.Icon;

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
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetFillColor(AValue: Cardinal); stdcall;
    procedure SetHoverFillColor(AValue: Cardinal); stdcall;
    procedure SetPressedFillColor(AValue: Cardinal); stdcall;
    procedure SetBorderColor(AValue: Cardinal); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetOpaqueFill(AValue: Boolean); stdcall;
    procedure SetOpaqueFillColor(AValue: Cardinal); stdcall;
    procedure SetIconSize(AValue: Single); stdcall;
    procedure SetIconPosition(AValue: Integer); stdcall;
    procedure SetIconSpacing(AValue: Single); stdcall;
    procedure SetDefault(AValue: Boolean); stdcall;
    procedure SetCancel(AValue: Boolean); stdcall;
    procedure SetModalResult(AValue: Integer); stdcall;
    procedure SetChecked(AValue: Boolean); stdcall;
    function GetChecked: Boolean; stdcall;
    procedure SetCheckOnGridSelect(AValue: Boolean); stdcall;
    function GetCheckOnGridSelect: Boolean; stdcall;
    procedure AddMenuItem(const AText: WideString;
      ACallback: NativeInt); stdcall;
    procedure AddMenuSeparator; stdcall;
    procedure DropDown(AKeyboard: Boolean); stdcall;
    procedure CloseUp; stdcall;
    function IsDroppedDown: Boolean; stdcall;
    function AddGridItem(const AText: WideString): Integer; stdcall;
    procedure ClearGridItems; stdcall;
    function GetGridItemCount: Integer; stdcall;
    procedure SetGridColumns(AValue: Integer); stdcall;
    procedure SetGridItemSize(AValue: Single); stdcall;
    procedure SetGridIconSize(AValue: Single); stdcall;
    procedure SetGridItemIndex(AValue: Integer); stdcall;
    function GetGridItemIndex: Integer; stdcall;
    procedure SetShowSelectedItem(AValue: Boolean); stdcall;
    procedure SetGridItemText(AIndex: Integer;
      const AText: WideString); stdcall;
    procedure SetGridItemColor(AIndex: Integer;
      AColor: Cardinal); stdcall;
    procedure SetGridItemIconColor(AIndex: Integer;
      AColor: Cardinal); stdcall;
    procedure SetGridItemEnabled(AIndex: Integer;
      AValue: Boolean); stdcall;
    procedure SetGridItemTag(AIndex: Integer;
      AValue: NativeInt); stdcall;
    function GetGridItemTag(AIndex: Integer): NativeInt; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
    procedure SetOnGridItemClick(ACallback: NativeInt); stdcall;
    procedure Click; stdcall;
  end;

  ICWSToggleSplitButtonIconAccess = interface(IUnknown)
    ['{F9B8C2D1-6A47-4E35-8C90-2D71A5B604E3}']
    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
    procedure AssignGridItemIcon(AIndex: Integer;
      AIcon: TCWSFMXIcon); stdcall;
  end;

  TCWSToggleSplitButton = class;

  TCWSToggleSplitButtonOwner = class(TComponent)
  private
    FWrapper: TCWSToggleSplitButton;
  public
    destructor Destroy; override;
  end;

  TCWSToggleSplitButtonCallback = procedure; stdcall;
  TCWSToggleSplitButtonChangeCallback = procedure(
    AChecked: Boolean); stdcall;
  TCWSToggleSplitButtonGridItemClickCallback = procedure(
    AIndex: Integer); stdcall;

  TCWSToggleSplitButton = class(
    TInterfacedObject,
    ICWSToggleSplitButton,
    ICWSToggleSplitButtonIconAccess)
  private
    FButton: TCWSFMXToggleSplitButton;
    FMenu: TPopupMenu;
    FOwner: TCWSToggleSplitButtonOwner;

    FOnClickCallback: NativeInt;
    FOnChangeCallback: NativeInt;
    FOnGridItemClickCallback: NativeInt;

    function RequireButton: TCWSFMXToggleSplitButton;
    function RequireMenu: TPopupMenu;
    function RequireGridItem(AIndex: Integer): TCWSFMXGridItem;

    procedure ApplyOnClick;
    procedure ApplyOnChange;
    procedure ApplyOnGridItemClick;

    procedure ButtonClick(Sender: TObject);
    procedure ButtonChange(Sender: TObject);
    procedure GridItemClick(Sender: TObject;
      const AIndex: Integer);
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
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetFillColor(AValue: Cardinal); stdcall;
    procedure SetHoverFillColor(AValue: Cardinal); stdcall;
    procedure SetPressedFillColor(AValue: Cardinal); stdcall;
    procedure SetBorderColor(AValue: Cardinal); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetOpaqueFill(AValue: Boolean); stdcall;
    procedure SetOpaqueFillColor(AValue: Cardinal); stdcall;
    procedure SetIconSize(AValue: Single); stdcall;
    procedure SetIconPosition(AValue: Integer); stdcall;
    procedure SetIconSpacing(AValue: Single); stdcall;
    procedure SetDefault(AValue: Boolean); stdcall;
    procedure SetCancel(AValue: Boolean); stdcall;
    procedure SetModalResult(AValue: Integer); stdcall;
    procedure SetChecked(AValue: Boolean); stdcall;
    function GetChecked: Boolean; stdcall;
    procedure SetCheckOnGridSelect(AValue: Boolean); stdcall;
    function GetCheckOnGridSelect: Boolean; stdcall;
    procedure AddMenuItem(const AText: WideString;
      ACallback: NativeInt); stdcall;
    procedure AddMenuSeparator; stdcall;
    procedure DropDown(AKeyboard: Boolean); stdcall;
    procedure CloseUp; stdcall;
    function IsDroppedDown: Boolean; stdcall;
    function AddGridItem(const AText: WideString): Integer; stdcall;
    procedure ClearGridItems; stdcall;
    function GetGridItemCount: Integer; stdcall;
    procedure SetGridColumns(AValue: Integer); stdcall;
    procedure SetGridItemSize(AValue: Single); stdcall;
    procedure SetGridIconSize(AValue: Single); stdcall;
    procedure SetGridItemIndex(AValue: Integer); stdcall;
    function GetGridItemIndex: Integer; stdcall;
    procedure SetShowSelectedItem(AValue: Boolean); stdcall;
    procedure SetGridItemText(AIndex: Integer;
      const AText: WideString); stdcall;
    procedure SetGridItemColor(AIndex: Integer;
      AColor: Cardinal); stdcall;
    procedure SetGridItemIconColor(AIndex: Integer;
      AColor: Cardinal); stdcall;
    procedure SetGridItemEnabled(AIndex: Integer;
      AValue: Boolean); stdcall;
    procedure SetGridItemTag(AIndex: Integer;
      AValue: NativeInt); stdcall;
    function GetGridItemTag(AIndex: Integer): NativeInt; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
    procedure SetOnGridItemClick(ACallback: NativeInt); stdcall;
    procedure Click; stdcall;

    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
    procedure AssignGridItemIcon(AIndex: Integer;
      AIcon: TCWSFMXIcon); stdcall;
  end;

procedure AssignIconToToggleSplitButton(const AButton: ICWSToggleSplitButton;
  AIcon: TCWSFMXIcon);

procedure AssignGridItemIconToToggleSplitButton(
  const AButton: ICWSToggleSplitButton; AIndex: Integer; AIcon: TCWSFMXIcon);

function InitCWSToggleSplitButton: ICWSToggleSplitButton; stdcall;

implementation

uses
  System.Types,
  System.SysUtils,
  System.UITypes,
  FMX.Types,
  CWSFMX.WinUI.Button;

destructor TCWSToggleSplitButtonOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FButton := nil;
    FWrapper.FMenu := nil;
    FWrapper.FOwner := nil;

    FWrapper.FOnClickCallback := 0;
    FWrapper.FOnChangeCallback := 0;
    FWrapper.FOnGridItemClickCallback := 0;
  end;

  inherited;
end;

function TCWSToggleSplitButton.RequireButton: TCWSFMXToggleSplitButton;
begin
  if FButton = nil then
    raise Exception.Create(
      'CWStudio toggle split button has not been created.');

  Result := FButton;
end;

function TCWSToggleSplitButton.RequireMenu: TPopupMenu;
begin
  if FMenu = nil then
    raise Exception.Create(
      'CWStudio toggle split button menu has not been created.');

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

procedure TCWSToggleSplitButton.ApplyOnChange;
begin
  if FButton = nil then
    Exit;

  if FOnChangeCallback = 0 then
    FButton.OnChange := nil
  else
    FButton.OnChange := ButtonChange;
end;

procedure TCWSToggleSplitButton.ApplyOnGridItemClick;
begin
  if FButton = nil then
    Exit;

  if FOnGridItemClickCallback = 0 then
    FButton.OnGridItemClick := nil
  else
    FButton.OnGridItemClick := GridItemClick;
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

procedure TCWSToggleSplitButton.ButtonChange(Sender: TObject);
var
  Callback: TCWSToggleSplitButtonChangeCallback;
begin
  if FOnChangeCallback = 0 then
    Exit;

  Callback := TCWSToggleSplitButtonChangeCallback(Pointer(FOnChangeCallback));

  Callback(TCWSFMXToggleSplitButton(Sender).Checked);
end;

procedure TCWSToggleSplitButton.GridItemClick(
  Sender: TObject; const AIndex: Integer);
var
  Callback: TCWSToggleSplitButtonGridItemClickCallback;
begin
  if FOnGridItemClickCallback = 0 then
    Exit;

  Callback := TCWSToggleSplitButtonGridItemClickCallback(
      Pointer(FOnGridItemClickCallback));

  Callback(AIndex);
end;

procedure TCWSToggleSplitButton.MenuItemClick(Sender: TObject);
var
  Callback: TCWSToggleSplitButtonCallback;
  CallbackAddress: NativeInt;
begin
  if not (Sender is TMenuItem) then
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
    raise Exception.Create(
      'CWStudio toggle split button has already been created.');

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
    ApplyOnChange;
    ApplyOnGridItemClick;
  except
    if FButton <> nil then
    begin
      FButton.OnClick := nil;
      FButton.OnChange := nil;
      FButton.OnGridItemClick := nil;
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
    FButton.OnChange := nil;
    FButton.OnGridItemClick := nil;
    FButton.DropDownMenu := nil;

    FButton.Free;
    FButton := nil;
  end;

  FreeAndNil(FMenu);
  FreeAndNil(FOwner);

  FOnClickCallback := 0;
  FOnChangeCallback := 0;
  FOnGridItemClickCallback := 0;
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

procedure TCWSToggleSplitButton.SetText(const AValue: WideString);
begin
  RequireButton.Text := AValue;
end;

procedure TCWSToggleSplitButton.SetAutoSize(AValue: Boolean);
begin
  RequireButton.AutoSize := AValue;
end;

procedure TCWSToggleSplitButton.SetAccentColor(AValue: Cardinal);
begin
  RequireButton.AccentColor := TAlphaColor(AValue);
end;

procedure TCWSToggleSplitButton.SetFillColor(AValue: Cardinal);
begin
  RequireButton.FillColor := TAlphaColor(AValue);
end;

procedure TCWSToggleSplitButton.SetHoverFillColor(AValue: Cardinal);
begin
  RequireButton.HoverFillColor := TAlphaColor(AValue);
end;

procedure TCWSToggleSplitButton.SetPressedFillColor(AValue: Cardinal);
begin
  RequireButton.PressedFillColor := TAlphaColor(AValue);
end;

procedure TCWSToggleSplitButton.SetBorderColor(AValue: Cardinal);
begin
  RequireButton.BorderColor := TAlphaColor(AValue);
end;

procedure TCWSToggleSplitButton.SetTextColor(AValue: Cardinal);
begin
  RequireButton.TextColor := TAlphaColor(AValue);
end;

procedure TCWSToggleSplitButton.SetOpaqueFill(AValue: Boolean);
begin
  RequireButton.OpaqueFill := AValue;
end;

procedure TCWSToggleSplitButton.SetOpaqueFillColor(AValue: Cardinal);
begin
  RequireButton.OpaqueFillColor := TAlphaColor(AValue);
end;

procedure TCWSToggleSplitButton.SetIconSize(AValue: Single);
begin
  RequireButton.IconSize := AValue;
end;

procedure TCWSToggleSplitButton.SetIconPosition(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXButtonIconPosition))) or
     (AValue > Ord(High(TCWSFMXButtonIconPosition))) then
    raise Exception.Create('Invalid toggle split button icon position.');

  RequireButton.IconPosition := TCWSFMXButtonIconPosition(AValue);
end;

procedure TCWSToggleSplitButton.SetIconSpacing(AValue: Single);
begin
  RequireButton.IconSpacing := AValue;
end;

procedure TCWSToggleSplitButton.SetDefault(AValue: Boolean);
begin
  RequireButton.Default := AValue;
end;

procedure TCWSToggleSplitButton.SetCancel(AValue: Boolean);
begin
  RequireButton.Cancel := AValue;
end;

procedure TCWSToggleSplitButton.SetModalResult(AValue: Integer);
begin
  RequireButton.ModalResult := TModalResult(AValue);
end;

procedure TCWSToggleSplitButton.SetChecked(AValue: Boolean);
begin
  RequireButton.Checked := AValue;
end;

function TCWSToggleSplitButton.GetChecked: Boolean;
begin
  Result := RequireButton.Checked;
end;

procedure TCWSToggleSplitButton.SetCheckOnGridSelect(AValue: Boolean);
begin
  RequireButton.CheckOnGridSelect := AValue;
end;

function TCWSToggleSplitButton.GetCheckOnGridSelect: Boolean;
begin
  Result := RequireButton.CheckOnGridSelect;
end;

procedure TCWSToggleSplitButton.AddMenuItem(
  const AText: WideString; ACallback: NativeInt);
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

procedure TCWSToggleSplitButton.DropDown(AKeyboard: Boolean);
begin
  RequireButton.DropDown(AKeyboard);
end;

procedure TCWSToggleSplitButton.CloseUp;
begin
  RequireButton.CloseUp;
end;

function TCWSToggleSplitButton.IsDroppedDown: Boolean;
begin
  Result := RequireButton.IsDroppedDown;
end;

function TCWSToggleSplitButton.AddGridItem(const AText: WideString): Integer;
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

procedure TCWSToggleSplitButton.SetGridColumns(AValue: Integer);
begin
  RequireButton.GridColumns := AValue;
end;

procedure TCWSToggleSplitButton.SetGridItemSize(AValue: Single);
begin
  RequireButton.GridItemSize := AValue;
end;

procedure TCWSToggleSplitButton.SetGridIconSize(AValue: Single);
begin
  RequireButton.GridIconSize := AValue;
end;

procedure TCWSToggleSplitButton.SetGridItemIndex(AValue: Integer);
begin
  RequireButton.GridItemIndex := AValue;
end;

function TCWSToggleSplitButton.GetGridItemIndex: Integer;
begin
  Result := RequireButton.GridItemIndex;
end;

procedure TCWSToggleSplitButton.SetShowSelectedItem(AValue: Boolean);
begin
  RequireButton.ShowSelectedItem := AValue;
end;

procedure TCWSToggleSplitButton.SetGridItemText(
  AIndex: Integer; const AText: WideString);
begin
  RequireGridItem(AIndex).Text := AText;
end;

procedure TCWSToggleSplitButton.SetGridItemColor(
  AIndex: Integer; AColor: Cardinal);
begin
  RequireGridItem(AIndex).Color := TAlphaColor(AColor);
end;

procedure TCWSToggleSplitButton.SetGridItemIconColor(
  AIndex: Integer; AColor: Cardinal);
begin
  RequireGridItem(AIndex).IconColor := TAlphaColor(AColor);
end;

procedure TCWSToggleSplitButton.SetGridItemEnabled(
  AIndex: Integer; AValue: Boolean);
begin
  RequireGridItem(AIndex).Enabled := AValue;
end;

procedure TCWSToggleSplitButton.SetGridItemTag(
  AIndex: Integer; AValue: NativeInt);
begin
  RequireGridItem(AIndex).Tag := AValue;
end;

function TCWSToggleSplitButton.GetGridItemTag(AIndex: Integer): NativeInt;
begin
  Result := RequireGridItem(AIndex).Tag;
end;

procedure TCWSToggleSplitButton.SetEnabled(AValue: Boolean);
begin
  RequireButton.Enabled := AValue;
end;

procedure TCWSToggleSplitButton.SetVisible(AValue: Boolean);
begin
  RequireButton.Visible := AValue;
end;

procedure TCWSToggleSplitButton.SetOnClick(ACallback: NativeInt);
begin
  FOnClickCallback := ACallback;
  ApplyOnClick;
end;

procedure TCWSToggleSplitButton.SetOnChange(ACallback: NativeInt);
begin
  FOnChangeCallback := ACallback;
  ApplyOnChange;
end;

procedure TCWSToggleSplitButton.SetOnGridItemClick(
  ACallback: NativeInt);
begin
  FOnGridItemClickCallback := ACallback;
  ApplyOnGridItemClick;
end;

procedure TCWSToggleSplitButton.Click;
begin
  RequireButton.Click;
end;

procedure TCWSToggleSplitButton.AssignIcon(AIcon: TCWSFMXIcon);
begin
  if AIcon = nil then
    RequireButton.Icon.Clear
  else
    RequireButton.Icon.Assign(AIcon);
end;

procedure TCWSToggleSplitButton.AssignGridItemIcon(
  AIndex: Integer; AIcon: TCWSFMXIcon);
begin
  if AIcon = nil then
    RequireGridItem(AIndex).Icon.Clear
  else
    RequireGridItem(AIndex).Icon.Assign(AIcon);
end;

procedure AssignIconToToggleSplitButton(const AButton: ICWSToggleSplitButton;
  AIcon: TCWSFMXIcon);
var
  ButtonAccess: ICWSToggleSplitButtonIconAccess;
begin
  if AButton = nil then
    raise Exception.Create(
      'A toggle split button is required to apply the icon.');

  if not Supports(
    AButton, ICWSToggleSplitButtonIconAccess, ButtonAccess) then
    raise Exception.Create(
      'The target does not support CWStudio toggle split button icons.');

  ButtonAccess.AssignIcon(AIcon);
end;

procedure AssignGridItemIconToToggleSplitButton(
  const AButton: ICWSToggleSplitButton;
  AIndex: Integer;
  AIcon: TCWSFMXIcon);
var
  ButtonAccess: ICWSToggleSplitButtonIconAccess;
begin
  if AButton = nil then
    raise Exception.Create(
      'A toggle split button is required to apply the grid item icon.');

  if not Supports(
    AButton, ICWSToggleSplitButtonIconAccess, ButtonAccess) then
    raise Exception.Create(
      'The target does not support CWStudio toggle split button icons.');

  ButtonAccess.AssignGridItemIcon(AIndex, AIcon);
end;

function InitCWSToggleSplitButton: ICWSToggleSplitButton;
begin
  Result := TCWSToggleSplitButton.Create;
end;

exports
  InitCWSToggleSplitButton;

end.
