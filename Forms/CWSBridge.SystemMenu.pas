unit CWSBridge.SystemMenu;

interface

uses
  System.Classes,
  CWSFMX.WinUI.Form, CWSFMX.WinUI.SystemMenu;

type
  ICWSSystemMenu = interface(IUnknown)
    ['{41E76D2A-9C53-4B18-A6D0-2F85C1E739B4}']
    function AddItem(const ACaption, AShortcutText, AGlyph: WideString;
      ACallback: NativeInt): Integer; stdcall;
    function AddSeparator: Integer; stdcall;
    procedure SetItemCaption(AIndex: Integer;
      const ACaption: WideString); stdcall;
    procedure SetItemShortcutText(AIndex: Integer;
      const AShortcutText: WideString); stdcall;
    procedure SetItemGlyph(AIndex: Integer; const AGlyph: WideString); stdcall;
    procedure SetItemEnabled(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetItemVisible(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetItemChecked(AIndex: Integer; AValue: Boolean); stdcall;
    procedure ClearItems; stdcall;
    function GetItemCount: Integer; stdcall;
    procedure SetActive(AValue: Boolean); stdcall;
    function GetActive: Boolean; stdcall;
  end;

  TCWSSystemMenu = class;

  TCWSSystemMenuOwner = class(TComponent)
  private
    FWrapper: TCWSSystemMenu;
  public
    destructor Destroy; override;
  end;

  TCWSSystemMenuItemClickCallback = procedure; stdcall;

  TCWSSystemMenu = class(TInterfacedObject, ICWSSystemMenu)
  private
    FSystemMenu: TCWSFMXSystemMenu;
    FOwner: TCWSSystemMenuOwner;

    function RequireSystemMenu: TCWSFMXSystemMenu;
    function RequireItem(AIndex: Integer): TCWSFMXSystemMenuItem;
    procedure MenuItemClick(Sender: TObject; AItem: TCWSFMXSystemMenuItem);
    procedure FormDestroyed;
  public
    constructor Create(AForm: NativeInt);
    destructor Destroy; override;

    function AddItem(const ACaption, AShortcutText, AGlyph: WideString;
      ACallback: NativeInt): Integer; stdcall;
    function AddSeparator: Integer; stdcall;
    procedure SetItemCaption(AIndex: Integer;
      const ACaption: WideString); stdcall;
    procedure SetItemShortcutText(AIndex: Integer;
      const AShortcutText: WideString); stdcall;
    procedure SetItemGlyph(AIndex: Integer; const AGlyph: WideString); stdcall;
    procedure SetItemEnabled(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetItemVisible(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetItemChecked(AIndex: Integer; AValue: Boolean); stdcall;
    procedure ClearItems; stdcall;
    function GetItemCount: Integer; stdcall;
    procedure SetActive(AValue: Boolean); stdcall;
    function GetActive: Boolean; stdcall;
  end;

function InitCWSSystemMenu(AForm: NativeInt): ICWSSystemMenu; stdcall;

implementation

uses
  System.SysUtils;

const
  SystemMenuOwnerName = 'CWSBridgeSystemMenuOwner';

destructor TCWSSystemMenuOwner.Destroy;
begin
  if FWrapper <> nil then
    FWrapper.FormDestroyed;

  inherited;
end;

constructor TCWSSystemMenu.Create(AForm: NativeInt);
var
  FormObject: TObject;
  Form: TCWSFMXFormWinUI;
begin
  inherited Create;

  if AForm = 0 then
    raise Exception.Create('Invalid CWStudio form handle.');

  FormObject := TObject(Pointer(AForm));
  if not(FormObject is TCWSFMXFormWinUI) then
    raise Exception.Create('System menu requires a CWStudio WinUI form.');

  Form := TCWSFMXFormWinUI(FormObject);

  if Form.SystemMenu = nil then
    raise Exception.Create('The CWStudio form has no system menu.');

  if Form.FindComponent(SystemMenuOwnerName) <> nil then
    raise Exception.Create
      ('A CWStudio system menu wrapper already exists for this form.');

  FSystemMenu := Form.SystemMenu;
  FOwner := TCWSSystemMenuOwner.Create(Form);
  FOwner.Name := SystemMenuOwnerName;
  FOwner.FWrapper := Self;

  FSystemMenu.OnItemClick := MenuItemClick;
end;

destructor TCWSSystemMenu.Destroy;
begin
  if FSystemMenu <> nil then
  begin
    FSystemMenu.OnItemClick := nil;
    FSystemMenu.Items.Clear;
  end;

  if FOwner <> nil then
  begin
    FOwner.FWrapper := nil;
    FOwner.Free;
    FOwner := nil;
  end;

  FSystemMenu := nil;

  inherited;
end;

procedure TCWSSystemMenu.FormDestroyed;
begin
  if FSystemMenu <> nil then
    FSystemMenu.OnItemClick := nil;

  FSystemMenu := nil;
  FOwner := nil;
end;

function TCWSSystemMenu.RequireSystemMenu: TCWSFMXSystemMenu;
begin
  if FSystemMenu = nil then
    raise Exception.Create('CWStudio system menu is no longer available.');

  Result := FSystemMenu;
end;

function TCWSSystemMenu.RequireItem(AIndex: Integer): TCWSFMXSystemMenuItem;
var
  M: TCWSFMXSystemMenu;
begin
  M := RequireSystemMenu;

  if (AIndex < 0) or (AIndex >= M.Items.Count) then
    raise Exception.Create('Invalid system menu item index.');

  Result := M.Items[AIndex];
end;

procedure TCWSSystemMenu.MenuItemClick(Sender: TObject;
  AItem: TCWSFMXSystemMenuItem);
var
  CallbackAddress: NativeInt;
  Callback: TCWSSystemMenuItemClickCallback;
begin
  if AItem = nil then
    Exit;

  CallbackAddress := AItem.Tag;
  if CallbackAddress = 0 then
    Exit;

  Callback := TCWSSystemMenuItemClickCallback(Pointer(CallbackAddress));
  Callback;
end;

function TCWSSystemMenu.AddItem(const ACaption, AShortcutText,
  AGlyph: WideString; ACallback: NativeInt): Integer;
var
  Item: TCWSFMXSystemMenuItem;
begin
  Item := RequireSystemMenu.Items.Add;
  try
    Item.Caption := ACaption;
    Item.ShortcutText := AShortcutText;
    Item.Glyph := AGlyph;
    Item.Tag := ACallback;
    Result := Item.Index;
  except
    Item.Free;
    raise;
  end;
end;

function TCWSSystemMenu.AddSeparator: Integer;
begin
  Result := AddItem('-', '', '', 0);
end;

procedure TCWSSystemMenu.SetItemCaption(AIndex: Integer;
  const ACaption: WideString);
begin
  RequireItem(AIndex).Caption := ACaption;
end;

procedure TCWSSystemMenu.SetItemShortcutText(AIndex: Integer;
  const AShortcutText: WideString);
begin
  RequireItem(AIndex).ShortcutText := AShortcutText;
end;

procedure TCWSSystemMenu.SetItemGlyph(AIndex: Integer;
  const AGlyph: WideString);
begin
  RequireItem(AIndex).Glyph := AGlyph;
end;

procedure TCWSSystemMenu.SetItemEnabled(AIndex: Integer; AValue: Boolean);
begin
  RequireItem(AIndex).Enabled := AValue;
end;

procedure TCWSSystemMenu.SetItemVisible(AIndex: Integer; AValue: Boolean);
begin
  RequireItem(AIndex).Visible := AValue;
end;

procedure TCWSSystemMenu.SetItemChecked(AIndex: Integer; AValue: Boolean);
begin
  RequireItem(AIndex).Checked := AValue;
end;

procedure TCWSSystemMenu.ClearItems;
begin
  RequireSystemMenu.Items.Clear;
end;

function TCWSSystemMenu.GetItemCount: Integer;
begin
  Result := RequireSystemMenu.Items.Count;
end;

procedure TCWSSystemMenu.SetActive(AValue: Boolean);
begin
  RequireSystemMenu.Active := AValue;
end;

function TCWSSystemMenu.GetActive: Boolean;
begin
  Result := RequireSystemMenu.Active;
end;

function InitCWSSystemMenu(AForm: NativeInt): ICWSSystemMenu;
begin
  Result := TCWSSystemMenu.Create(AForm);
end;

exports
  InitCWSSystemMenu;

end.
