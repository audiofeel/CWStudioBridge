unit CWSBridge.DropDownButton;

interface

uses
  System.Classes,
  FMX.Menus,
  CWSFMX.WinUI.DropDownButton;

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
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetButtonStyle(AValue: Integer); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure AddMenuItem(const AText: WideString;
      ACallback: NativeInt); stdcall;
    procedure AddMenuSeparator; stdcall;
  end;

  TCWSDropDownButton = class;

  TCWSDropDownButtonOwner = class(TComponent)
  private
    FWrapper: TCWSDropDownButton;
  public
    destructor Destroy; override;
  end;

  TCWSDropDownMenuClickCallback = procedure; stdcall;

  TCWSDropDownButton = class(TInterfacedObject, ICWSDropDownButton)
  private
    FButton: TCWSFMXDropDownButton;
    FMenu: TPopupMenu;
    FOwner: TCWSDropDownButtonOwner;

    function RequireButton: TCWSFMXDropDownButton;
    function RequireMenu: TPopupMenu;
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
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetButtonStyle(AValue: Integer); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure AddMenuItem(const AText: WideString;
      ACallback: NativeInt); stdcall;
    procedure AddMenuSeparator; stdcall;
  end;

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
  end;

  inherited;
end;

function TCWSDropDownButton.RequireButton: TCWSFMXDropDownButton;
begin
  if FButton = nil then
    raise Exception.Create('CWStudio drop-down button has not been created.');

  Result := FButton;
end;

function TCWSDropDownButton.RequireMenu: TPopupMenu;
begin
  if FMenu = nil then
    raise Exception.Create('CWStudio drop-down menu has not been created.');

  Result := FMenu;
end;

procedure TCWSDropDownButton.MenuItemClick(Sender: TObject);
var
  Callback: TCWSDropDownMenuClickCallback;
  CallbackAddress: NativeInt;
begin
  if not(Sender is TMenuItem) then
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
    raise Exception.Create
      ('CWStudio drop-down button has already been created.');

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
  except
    if FButton <> nil then
    begin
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

procedure TCWSDropDownButton.SetAutoSize(AValue: Boolean);
begin
  RequireButton.AutoSize := AValue;
end;

procedure TCWSDropDownButton.SetText(const AValue: WideString);
begin
  RequireButton.Text := AValue;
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
    raise Exception.Create('Invalid CWStudio button style.');
  end;
end;

procedure TCWSDropDownButton.SetEnabled(AValue: Boolean);
begin
  RequireButton.Enabled := AValue;
end;

procedure TCWSDropDownButton.SetVisible(AValue: Boolean);
begin
  RequireButton.Visible := AValue;
end;

procedure TCWSDropDownButton.AddMenuItem(const AText: WideString;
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

procedure TCWSDropDownButton.AddMenuSeparator;
var
  Item: TMenuItem;
begin
  Item := TMenuItem.Create(RequireMenu);
  Item.Text := '-';
  RequireMenu.AddObject(Item);
end;

function InitCWSDropDownButton: ICWSDropDownButton;
begin
  Result := TCWSDropDownButton.Create;
end;

exports
  InitCWSDropDownButton;

end.
