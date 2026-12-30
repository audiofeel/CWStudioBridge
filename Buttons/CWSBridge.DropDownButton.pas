
unit CWSBridge.DropDownButton;

interface

uses
  System.Classes,
  FMX.Menus,
  CWSFMX.WinUI.DropDownButton, CWSFMX.WinUI.Icon;

type
  ICWSDropDownButton = interface(IUnknown)
    ['{CD7AEF72-CCB0-41C9-91E8-8D5D0F153CBD}']
    procedure CreateDropDownButton(AParent: NativeInt); stdcall;
    procedure DestroyDropDownButton; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetButtonStyle(AValue: Integer); stdcall;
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
    procedure AddMenuItem(const AText: WideString;
      ACallback: NativeInt); stdcall;
    procedure AddMenuSeparator; stdcall;
    procedure DropDown(AKeyboard: Boolean); stdcall;
    procedure CloseUp; stdcall;
    function IsDroppedDown: Boolean; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure Click; stdcall;
  end;

  ICWSDropDownButtonIconAccess = interface(IUnknown)
    ['{9D8F3A71-6B42-4E15-A8C3-2F7D91B65084}']
    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

  TCWSDropDownButton = class;

  TCWSDropDownButtonOwner = class(TComponent)
  private
    FWrapper: TCWSDropDownButton;
  public
    destructor Destroy; override;
  end;

  TCWSDropDownMenuClickCallback = procedure; stdcall;
  TCWSDropDownButtonClickCallback = procedure; stdcall;

  TCWSDropDownButton = class(
    TInterfacedObject,
    ICWSDropDownButton,
    ICWSDropDownButtonIconAccess)
  private
    FButton: TCWSFMXDropDownButton;
    FMenu: TPopupMenu;
    FOwner: TCWSDropDownButtonOwner;
    FOnClickCallback: NativeInt;

    function RequireButton: TCWSFMXDropDownButton;
    function RequireMenu: TPopupMenu;

    procedure ApplyOnClick;
    procedure ButtonClick(Sender: TObject);
    procedure MenuItemClick(Sender: TObject);

  public
    destructor Destroy; override;

    procedure CreateDropDownButton(AParent: NativeInt); stdcall;
    procedure DestroyDropDownButton; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetButtonStyle(AValue: Integer); stdcall;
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
    procedure AddMenuItem(const AText: WideString;
      ACallback: NativeInt); stdcall;
    procedure AddMenuSeparator; stdcall;
    procedure DropDown(AKeyboard: Boolean); stdcall;
    procedure CloseUp; stdcall;
    function IsDroppedDown: Boolean; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure Click; stdcall;

    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

procedure AssignIconToDropDownButton(
  const AButton: ICWSDropDownButton; AIcon: TCWSFMXIcon);

function InitCWSDropDownButton: ICWSDropDownButton; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types,
  CWSFMX.WinUI.Button;

destructor TCWSDropDownButtonOwner.Destroy;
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

function TCWSDropDownButton.RequireButton: TCWSFMXDropDownButton;
begin
  if FButton = nil then
    raise Exception.Create(
      'CWStudio drop-down button has not been created.');

  Result := FButton;
end;

function TCWSDropDownButton.RequireMenu: TPopupMenu;
begin
  if FMenu = nil then
    raise Exception.Create(
      'CWStudio drop-down menu has not been created.');

  Result := FMenu;
end;

procedure TCWSDropDownButton.ApplyOnClick;
begin
  if FButton = nil then
    Exit;

  if FOnClickCallback = 0 then
    FButton.OnClick := nil
  else
    FButton.OnClick := ButtonClick;
end;

procedure TCWSDropDownButton.ButtonClick(Sender: TObject);
var
  Callback: TCWSDropDownButtonClickCallback;
begin
  if FOnClickCallback = 0 then
    Exit;

  Callback := TCWSDropDownButtonClickCallback(
    Pointer(FOnClickCallback));
  Callback;
end;

procedure TCWSDropDownButton.MenuItemClick(Sender: TObject);
var
  Callback: TCWSDropDownMenuClickCallback;
  CallbackAddress: NativeInt;
begin
  if not (Sender is TMenuItem) then
    Exit;

  CallbackAddress := TMenuItem(Sender).Tag;
  if CallbackAddress = 0 then
    Exit;

  Callback := TCWSDropDownMenuClickCallback(Pointer(CallbackAddress));
  Callback;
end;

procedure TCWSDropDownButton.CreateDropDownButton(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FButton <> nil then
    raise Exception.Create(
      'CWStudio drop-down button has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSDropDownButtonOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FMenu := TPopupMenu.Create(TComponent(ParentObject));

    FButton := TCWSFMXDropDownButton.Create(TComponent(ParentObject));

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

procedure TCWSDropDownButton.DestroyDropDownButton;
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
end;

destructor TCWSDropDownButton.Destroy;
begin
  DestroyDropDownButton;
  inherited;
end;

procedure TCWSDropDownButton.SetPosition(X, Y: Single);
begin
  RequireButton.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSDropDownButton.SetBounds(X, Y, AWidth, AHeight: Single);
var
  B: TCWSFMXDropDownButton;
begin
  B := RequireButton;
  B.Position.Point := TPointF.Create(X, Y);
  B.Width := AWidth;
  B.Height := AHeight;
end;

procedure TCWSDropDownButton.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid drop-down button alignment.');

  RequireButton.Align := TAlignLayout(AValue);
end;

procedure TCWSDropDownButton.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid drop-down button anchors.');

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

procedure TCWSDropDownButton.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  B: TCWSFMXDropDownButton;
begin
  B := RequireButton;
  B.Margins.Left := ALeft;
  B.Margins.Top := ATop;
  B.Margins.Right := ARight;
  B.Margins.Bottom := ABottom;
end;

procedure TCWSDropDownButton.SetText(const AValue: WideString);
begin
  RequireButton.Text := AValue;
end;

procedure TCWSDropDownButton.SetAutoSize(AValue: Boolean);
begin
  RequireButton.AutoSize := AValue;
end;

procedure TCWSDropDownButton.SetButtonStyle(AValue: Integer);
begin
  case AValue of
    0:
      RequireButton.ButtonStyle := cbsStandard;
    1:
      RequireButton.ButtonStyle := cbsAccent;
    2:
      RequireButton.ButtonStyle := cbsSubtle;
  else
    raise Exception.Create('Invalid CWStudio drop-down button style.');
  end;
end;

procedure TCWSDropDownButton.SetAccentColor(AValue: Cardinal);
begin
  RequireButton.AccentColor := TAlphaColor(AValue);
end;

procedure TCWSDropDownButton.SetFillColor(AValue: Cardinal);
begin
  RequireButton.FillColor := TAlphaColor(AValue);
end;

procedure TCWSDropDownButton.SetHoverFillColor(AValue: Cardinal);
begin
  RequireButton.HoverFillColor := TAlphaColor(AValue);
end;

procedure TCWSDropDownButton.SetPressedFillColor(AValue: Cardinal);
begin
  RequireButton.PressedFillColor := TAlphaColor(AValue);
end;

procedure TCWSDropDownButton.SetBorderColor(AValue: Cardinal);
begin
  RequireButton.BorderColor := TAlphaColor(AValue);
end;

procedure TCWSDropDownButton.SetTextColor(AValue: Cardinal);
begin
  RequireButton.TextColor := TAlphaColor(AValue);
end;

procedure TCWSDropDownButton.SetOpaqueFill(AValue: Boolean);
begin
  RequireButton.OpaqueFill := AValue;
end;

procedure TCWSDropDownButton.SetOpaqueFillColor(AValue: Cardinal);
begin
  RequireButton.OpaqueFillColor := TAlphaColor(AValue);
end;

procedure TCWSDropDownButton.SetIconSize(AValue: Single);
begin
  RequireButton.IconSize := AValue;
end;

procedure TCWSDropDownButton.SetIconPosition(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXButtonIconPosition))) or
    (AValue > Ord(High(TCWSFMXButtonIconPosition))) then
    raise Exception.Create('Invalid drop-down button icon position.');

  RequireButton.IconPosition := TCWSFMXButtonIconPosition(AValue);
end;

procedure TCWSDropDownButton.SetIconSpacing(AValue: Single);
begin
  RequireButton.IconSpacing := AValue;
end;

procedure TCWSDropDownButton.AddMenuItem(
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

procedure TCWSDropDownButton.AddMenuSeparator;
var
  Item: TMenuItem;
begin
  Item := TMenuItem.Create(RequireMenu);
  Item.Text := '-';
  RequireMenu.AddObject(Item);
end;

procedure TCWSDropDownButton.DropDown(AKeyboard: Boolean);
begin
  RequireButton.DropDown(AKeyboard);
end;

procedure TCWSDropDownButton.CloseUp;
begin
  RequireButton.CloseUp;
end;

function TCWSDropDownButton.IsDroppedDown: Boolean;
begin
  Result := RequireButton.IsDroppedDown;
end;

procedure TCWSDropDownButton.SetEnabled(AValue: Boolean);
begin
  RequireButton.Enabled := AValue;
end;

procedure TCWSDropDownButton.SetVisible(AValue: Boolean);
begin
  RequireButton.Visible := AValue;
end;

procedure TCWSDropDownButton.SetOnClick(ACallback: NativeInt);
begin
  FOnClickCallback := ACallback;
  ApplyOnClick;
end;

procedure TCWSDropDownButton.Click;
begin
  RequireButton.Click;
end;

procedure TCWSDropDownButton.AssignIcon(AIcon: TCWSFMXIcon);
begin
  if AIcon = nil then
    RequireButton.Icon.Clear
  else
    RequireButton.Icon.Assign(AIcon);
end;

procedure AssignIconToDropDownButton(
  const AButton: ICWSDropDownButton; AIcon: TCWSFMXIcon);
var
  ButtonAccess: ICWSDropDownButtonIconAccess;
begin
  if AButton = nil then
    raise Exception.Create(
      'A drop-down button is required to apply the icon.');

  if not Supports(
    AButton, ICWSDropDownButtonIconAccess, ButtonAccess) then
    raise Exception.Create(
      'The target does not support CWStudio drop-down button icons.');

  ButtonAccess.AssignIcon(AIcon);
end;

function InitCWSDropDownButton: ICWSDropDownButton;
begin
  Result := TCWSDropDownButton.Create;
end;

exports
  InitCWSDropDownButton;

end.
