unit CWSBridge.TitleBar;

interface

uses
  System.Classes,
  CWSFMX.WinUI.Form, CWSFMX.WinUI.TitleBar;

type
  ICWSTitleBar = interface(IUnknown)
    ['{E42B6D91-7C35-4F08-A6D2-9B51E3C70482}']
    procedure SetTitle(const AValue: WideString); stdcall;
    procedure SetShowTitle(AValue: Boolean); stdcall;
    procedure SetShowIcon(AValue: Boolean); stdcall;
    procedure SetTitleAlignment(AValue: Integer); stdcall;
    procedure SetHeightMode(AValue: Integer); stdcall;
    procedure SetHeight(AValue: Single); stdcall;
    procedure SetShowMinimizeButton(AValue: Boolean); stdcall;
    procedure SetShowMaximizeButton(AValue: Boolean); stdcall;
    procedure SetShowCloseButton(AValue: Boolean); stdcall;
    procedure SetIconFontFamily(const AValue: WideString); stdcall;
    procedure SetButtonSpacing(AValue: Single); stdcall;
    function AddButton(const AGlyph, AHint, AFontFamily: WideString;
      AWidth: Single; APosition: Integer; ACallback: NativeInt)
      : Integer; stdcall;
    procedure RemoveButton(AIndex: Integer); stdcall;
    procedure ClearButtons; stdcall;
    function GetButtonCount: Integer; stdcall;
    procedure SetButtonGlyph(AIndex: Integer;
      const AGlyph: WideString); stdcall;
    procedure SetButtonFontFamily(AIndex: Integer;
      const AFontFamily: WideString); stdcall;
    procedure SetButtonFontSize(AIndex: Integer; AFontSize: Single); stdcall;
    procedure SetButtonHint(AIndex: Integer; const AHint: WideString); stdcall;
    procedure SetButtonWidth(AIndex: Integer; AWidth: Single); stdcall;
    procedure SetButtonPosition(AIndex: Integer; APosition: Integer); stdcall;
    procedure SetButtonVisible(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetButtonEnabled(AIndex: Integer; AValue: Boolean); stdcall;
  end;

  TCWSTitleBar = class;

  TCWSTitleBarOwner = class(TComponent)
  private
    FWrapper: TCWSTitleBar;
    FTitleBar: TCWSFMXTitleBar;
  protected
    procedure Notification(AComponent: TComponent;
      Operation: TOperation); override;
  public
    destructor Destroy; override;
  end;

  TCWSTitleBarButtonClickCallback = procedure; stdcall;

  TCWSTitleBar = class(TInterfacedObject, ICWSTitleBar)
  private
    FTitleBar: TCWSFMXTitleBar;
    FOwner: TCWSTitleBarOwner;

    function RequireTitleBar: TCWSFMXTitleBar;
    function RequireButton(AIndex: Integer): TCWSFMXTitleBarButtonItem;
    procedure TitleBarButtonClick(Sender: TObject;
      AItem: TCWSFMXTitleBarButtonItem);
    procedure TitleBarDestroyed;
    procedure FormDestroyed;
    procedure ClearButtonCallbacks;
  public
    constructor Create(AForm: NativeInt);
    destructor Destroy; override;

    procedure SetTitle(const AValue: WideString); stdcall;
    procedure SetShowTitle(AValue: Boolean); stdcall;
    procedure SetShowIcon(AValue: Boolean); stdcall;
    procedure SetTitleAlignment(AValue: Integer); stdcall;
    procedure SetHeightMode(AValue: Integer); stdcall;
    procedure SetHeight(AValue: Single); stdcall;
    procedure SetShowMinimizeButton(AValue: Boolean); stdcall;
    procedure SetShowMaximizeButton(AValue: Boolean); stdcall;
    procedure SetShowCloseButton(AValue: Boolean); stdcall;
    procedure SetIconFontFamily(const AValue: WideString); stdcall;
    procedure SetButtonSpacing(AValue: Single); stdcall;
    function AddButton(const AGlyph, AHint, AFontFamily: WideString;
      AWidth: Single; APosition: Integer; ACallback: NativeInt)
      : Integer; stdcall;
    procedure RemoveButton(AIndex: Integer); stdcall;
    procedure ClearButtons; stdcall;
    function GetButtonCount: Integer; stdcall;
    procedure SetButtonGlyph(AIndex: Integer;
      const AGlyph: WideString); stdcall;
    procedure SetButtonFontFamily(AIndex: Integer;
      const AFontFamily: WideString); stdcall;
    procedure SetButtonFontSize(AIndex: Integer; AFontSize: Single); stdcall;
    procedure SetButtonHint(AIndex: Integer; const AHint: WideString); stdcall;
    procedure SetButtonWidth(AIndex: Integer; AWidth: Single); stdcall;
    procedure SetButtonPosition(AIndex: Integer; APosition: Integer); stdcall;
    procedure SetButtonVisible(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetButtonEnabled(AIndex: Integer; AValue: Boolean); stdcall;
  end;

function InitCWSTitleBar(AForm: NativeInt): ICWSTitleBar; stdcall;

implementation

uses
  System.SysUtils;

const
  TitleBarOwnerName = 'CWSBridgeTitleBarOwner';

destructor TCWSTitleBarOwner.Destroy;
begin
  if FWrapper <> nil then
    FWrapper.FormDestroyed;

  inherited;
end;

procedure TCWSTitleBarOwner.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;

  if (Operation = opRemove) and (AComponent = FTitleBar) then
  begin
    FTitleBar := nil;
    if FWrapper <> nil then
      FWrapper.TitleBarDestroyed;
  end;
end;

constructor TCWSTitleBar.Create(AForm: NativeInt);
var
  FormObject: TObject;
  Form: TCWSFMXFormWinUI;
begin
  inherited Create;

  if AForm = 0 then
    raise Exception.Create('Invalid CWStudio form handle.');

  FormObject := TObject(Pointer(AForm));
  if not(FormObject is TCWSFMXFormWinUI) then
    raise Exception.Create('Title bar requires a CWStudio WinUI form.');

  Form := TCWSFMXFormWinUI(FormObject);
  if Form.TitleBar = nil then
    raise Exception.Create('The CWStudio form has no title bar.');

  if Form.FindComponent(TitleBarOwnerName) <> nil then
    raise Exception.Create
      ('A CWStudio title bar wrapper already exists for this form.');

  FTitleBar := Form.TitleBar;
  FOwner := TCWSTitleBarOwner.Create(Form);
  FOwner.Name := TitleBarOwnerName;
  FOwner.FWrapper := Self;
  FOwner.FTitleBar := FTitleBar;
  FTitleBar.FreeNotification(FOwner);
  FTitleBar.OnButtonClick := TitleBarButtonClick;
end;

destructor TCWSTitleBar.Destroy;
begin
  if FTitleBar <> nil then
    FTitleBar.OnButtonClick := nil;

  ClearButtons;

  if FOwner <> nil then
  begin
    FOwner.FWrapper := nil;
    if FTitleBar <> nil then
      FTitleBar.RemoveFreeNotification(FOwner);
    FOwner.Free;
    FOwner := nil;
  end;

  FTitleBar := nil;

  inherited;
end;

procedure TCWSTitleBar.TitleBarDestroyed;
begin
  FTitleBar := nil;
end;

procedure TCWSTitleBar.FormDestroyed;
begin
  FTitleBar := nil;
  FOwner := nil;
end;

procedure TCWSTitleBar.ClearButtonCallbacks;
var
  I: Integer;
begin
  if FTitleBar = nil then
    Exit;

  for I := 0 to FTitleBar.Buttons.Count - 1 do
  begin
    FTitleBar.Buttons[I].Tag := 0;
  end;
end;

function TCWSTitleBar.RequireTitleBar: TCWSFMXTitleBar;
begin
  if FTitleBar = nil then
    raise Exception.Create('CWStudio title bar is no longer available.');

  Result := FTitleBar;
end;

function TCWSTitleBar.RequireButton(AIndex: Integer): TCWSFMXTitleBarButtonItem;
var
  Bar: TCWSFMXTitleBar;
begin
  Bar := RequireTitleBar;

  if (AIndex < 0) or (AIndex >= Bar.Buttons.Count) then
    raise Exception.Create('Invalid title bar button index.');

  Result := Bar.Buttons[AIndex];
end;

procedure TCWSTitleBar.TitleBarButtonClick(Sender: TObject;
  AItem: TCWSFMXTitleBarButtonItem);
var
  CallbackAddress: NativeInt;
  Callback: TCWSTitleBarButtonClickCallback;
begin
  if AItem = nil then
    Exit;
  CallbackAddress := AItem.Tag;
  if CallbackAddress = 0 then
    Exit;

  Callback := TCWSTitleBarButtonClickCallback(Pointer(CallbackAddress));
  Callback;
end;

procedure TCWSTitleBar.SetTitle(const AValue: WideString);
begin
  RequireTitleBar.Title := AValue;
end;

procedure TCWSTitleBar.SetShowTitle(AValue: Boolean);
begin
  RequireTitleBar.ShowTitle := AValue;
end;

procedure TCWSTitleBar.SetShowIcon(AValue: Boolean);
begin
  RequireTitleBar.ShowIcon := AValue;
end;

procedure TCWSTitleBar.SetTitleAlignment(AValue: Integer);
var
  Bar: TCWSFMXTitleBar;
begin
  Bar := RequireTitleBar;

  case AValue of
    0:
      Bar.TitleAlignment := ttaLeft;
    1:
      Bar.TitleAlignment := ttaCenter;
  else
    raise Exception.Create('Invalid title bar title alignment.');
  end;
end;

procedure TCWSTitleBar.SetHeightMode(AValue: Integer);
var
  Bar: TCWSFMXTitleBar;
begin
  Bar := RequireTitleBar;

  case AValue of
    0:
      Bar.HeightMode := thmStandard;
    1:
      Bar.HeightMode := thmTall;
    2:
      Bar.HeightMode := thmCustom;
  else
    raise Exception.Create('Invalid title bar height mode.');
  end;
end;

procedure TCWSTitleBar.SetHeight(AValue: Single);
begin
  RequireTitleBar.Height := AValue;
end;

procedure TCWSTitleBar.SetShowMinimizeButton(AValue: Boolean);
begin
  RequireTitleBar.ShowMinimizeButton := AValue;
end;

procedure TCWSTitleBar.SetShowMaximizeButton(AValue: Boolean);
begin
  RequireTitleBar.ShowMaximizeButton := AValue;
end;

procedure TCWSTitleBar.SetShowCloseButton(AValue: Boolean);
begin
  RequireTitleBar.ShowCloseButton := AValue;
end;

procedure TCWSTitleBar.SetIconFontFamily(const AValue: WideString);
begin
  RequireTitleBar.IconFontFamily := AValue;
end;

procedure TCWSTitleBar.SetButtonSpacing(AValue: Single);
begin
  RequireTitleBar.ButtonSpacing := AValue;
end;

function TCWSTitleBar.AddButton(const AGlyph, AHint, AFontFamily: WideString;
  AWidth: Single; APosition: Integer; ACallback: NativeInt): Integer;
var
  Bar: TCWSFMXTitleBar;
  Item: TCWSFMXTitleBarButtonItem;
begin
  Bar := RequireTitleBar;

  Item := Bar.Buttons.Add;
  try
    Item.Glyph := AGlyph;
    Item.Hint := AHint;
    Item.FontFamily := AFontFamily;
    if AWidth > 0 then
      Item.Width := AWidth;

    case APosition of
      0:
        Item.Position := tbpRight;
      1:
        Item.Position := tbpLeft;
    else
      raise Exception.Create('Invalid title bar button position.');
    end;

    Item.Tag := ACallback;

    Result := Item.Index;
  except
    Item.Free;
    raise;
  end;
end;

procedure TCWSTitleBar.RemoveButton(AIndex: Integer);
var
  Item: TCWSFMXTitleBarButtonItem;
begin
  Item := RequireButton(AIndex);
  Item.Tag := 0;
  RequireTitleBar.Buttons.Delete(AIndex);
end;

procedure TCWSTitleBar.ClearButtons;
begin
  if FTitleBar <> nil then
  begin
    ClearButtonCallbacks;
    FTitleBar.Buttons.Clear;
  end;
end;

function TCWSTitleBar.GetButtonCount: Integer;
begin
  Result := RequireTitleBar.Buttons.Count;
end;

procedure TCWSTitleBar.SetButtonGlyph(AIndex: Integer;
  const AGlyph: WideString);
begin
  RequireButton(AIndex).Glyph := AGlyph;
end;

procedure TCWSTitleBar.SetButtonFontFamily(AIndex: Integer;
  const AFontFamily: WideString);
begin
  RequireButton(AIndex).FontFamily := AFontFamily;
end;

procedure TCWSTitleBar.SetButtonHint(AIndex: Integer; const AHint: WideString);
begin
  RequireButton(AIndex).Hint := AHint;
end;

procedure TCWSTitleBar.SetButtonFontSize(AIndex: Integer; AFontSize: Single);
begin
  RequireButton(AIndex).FontSize := AFontSize;
end;

procedure TCWSTitleBar.SetButtonWidth(AIndex: Integer; AWidth: Single);
begin
  RequireButton(AIndex).Width := AWidth;
end;

procedure TCWSTitleBar.SetButtonPosition(AIndex, APosition: Integer);
var
  Item: TCWSFMXTitleBarButtonItem;
begin
  Item := RequireButton(AIndex);

  case APosition of
    0:
      Item.Position := tbpRight;
    1:
      Item.Position := tbpLeft;
  else
    raise Exception.Create('Invalid title bar button position.');
  end;
end;

procedure TCWSTitleBar.SetButtonVisible(AIndex: Integer; AValue: Boolean);
begin
  RequireButton(AIndex).Visible := AValue;
end;

procedure TCWSTitleBar.SetButtonEnabled(AIndex: Integer; AValue: Boolean);
begin
  RequireButton(AIndex).Enabled := AValue;
end;

function InitCWSTitleBar(AForm: NativeInt): ICWSTitleBar;
begin
  Result := TCWSTitleBar.Create(AForm);
end;

exports
  InitCWSTitleBar;

end.
