unit CWSBridge.SplitButton;

interface

uses
  System.Classes,
  FMX.Menus,
  CWSFMX.WinUI.SplitButton;

type
  ICWSSplitButton = interface(IUnknown)
    ['{6A2E53C1-1D29-4F86-9C67-2F9A6B8C41D0}']
    procedure CreateSplitButton(AParent: NativeInt); stdcall;
    procedure DestroySplitButton; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure AddMenuItem(const AText: WideString;
      ACallback: NativeInt); stdcall;
    procedure AddMenuSeparator; stdcall;
  end;

  TCWSSplitButton = class;

  TCWSSplitButtonOwner = class(TComponent)
  private
    FWrapper: TCWSSplitButton;
  public
    destructor Destroy; override;
  end;

  TCWSSplitButtonCallback = procedure; stdcall;

  TCWSSplitButton = class(TInterfacedObject, ICWSSplitButton)
  private
    FButton: TCWSFMXSplitButton;
    FMenu: TPopupMenu;
    FOwner: TCWSSplitButtonOwner;
    FOnClickCallback: NativeInt;

    function RequireButton: TCWSFMXSplitButton;
    function RequireMenu: TPopupMenu;
    procedure ApplyOnClick;
    procedure ButtonClick(Sender: TObject);
    procedure MenuItemClick(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateSplitButton(AParent: NativeInt); stdcall;
    procedure DestroySplitButton; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure AddMenuItem(const AText: WideString;
      ACallback: NativeInt); stdcall;
    procedure AddMenuSeparator; stdcall;
  end;

function InitCWSSplitButton: ICWSSplitButton; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSSplitButtonOwner.Destroy;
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

function TCWSSplitButton.RequireButton: TCWSFMXSplitButton;
begin
  if FButton = nil then
    raise Exception.Create('CWStudio split button has not been created.');

  Result := FButton;
end;

function TCWSSplitButton.RequireMenu: TPopupMenu;
begin
  if FMenu = nil then
    raise Exception.Create('CWStudio split button menu has not been created.');

  Result := FMenu;
end;

procedure TCWSSplitButton.ApplyOnClick;
begin
  if FButton = nil then
    Exit;

  if FOnClickCallback = 0 then
    FButton.OnClick := nil
  else
    FButton.OnClick := ButtonClick;
end;

procedure TCWSSplitButton.ButtonClick(Sender: TObject);
var
  Callback: TCWSSplitButtonCallback;
begin
  if FOnClickCallback = 0 then
    Exit;

  Callback := TCWSSplitButtonCallback(Pointer(FOnClickCallback));
  Callback;
end;

procedure TCWSSplitButton.MenuItemClick(Sender: TObject);
var
  Callback: TCWSSplitButtonCallback;
  CallbackAddress: NativeInt;
begin
  if not(Sender is TMenuItem) then
    Exit;

  CallbackAddress := TMenuItem(Sender).Tag;
  if CallbackAddress = 0 then
    Exit;

  Callback := TCWSSplitButtonCallback(Pointer(CallbackAddress));
  Callback;
end;

procedure TCWSSplitButton.CreateSplitButton(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FButton <> nil then
    raise Exception.Create('CWStudio split button has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSSplitButtonOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FMenu := TPopupMenu.Create(TComponent(ParentObject));
    FButton := TCWSFMXSplitButton.Create(TComponent(ParentObject));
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

procedure TCWSSplitButton.DestroySplitButton;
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

destructor TCWSSplitButton.Destroy;
begin
  DestroySplitButton;
  inherited;
end;

procedure TCWSSplitButton.SetPosition(X, Y: Single);
begin
  RequireButton.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSSplitButton.SetBounds(X, Y, AWidth, AHeight: Single);
var
  B: TCWSFMXSplitButton;
begin
  B := RequireButton;
  B.Position.Point := TPointF.Create(X, Y);
  B.Width := AWidth;
  B.Height := AHeight;
end;

procedure TCWSSplitButton.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid split button alignment.');

  RequireButton.Align := TAlignLayout(AValue);
end;

procedure TCWSSplitButton.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid split button anchors.');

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

procedure TCWSSplitButton.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  B: TCWSFMXSplitButton;
begin
  B := RequireButton;
  B.Margins.Left := ALeft;
  B.Margins.Top := ATop;
  B.Margins.Right := ARight;
  B.Margins.Bottom := ABottom;
end;

procedure TCWSSplitButton.SetAutoSize(AValue: Boolean);
begin
  RequireButton.AutoSize := AValue;
end;

procedure TCWSSplitButton.SetText(const AValue: WideString);
begin
  RequireButton.Text := AValue;
end;

procedure TCWSSplitButton.SetEnabled(AValue: Boolean);
begin
  RequireButton.Enabled := AValue;
end;

procedure TCWSSplitButton.SetVisible(AValue: Boolean);
begin
  RequireButton.Visible := AValue;
end;

procedure TCWSSplitButton.SetOnClick(ACallback: NativeInt);
begin
  FOnClickCallback := ACallback;
  ApplyOnClick;
end;

procedure TCWSSplitButton.AddMenuItem(const AText: WideString;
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

procedure TCWSSplitButton.AddMenuSeparator;
var
  Item: TMenuItem;
begin
  Item := TMenuItem.Create(RequireMenu);
  Item.Text := '-';
  RequireMenu.AddObject(Item);
end;

function InitCWSSplitButton: ICWSSplitButton;
begin
  Result := TCWSSplitButton.Create;
end;

exports
  InitCWSSplitButton;

end.
