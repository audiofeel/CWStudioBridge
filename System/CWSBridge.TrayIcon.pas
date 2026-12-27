unit CWSBridge.TrayIcon;

interface

uses
  System.Classes,
  CWSFMX.WinUI.TrayIcon, CWSFMX.WinUI.Icon, CWSBridge.PopupMenu;

type
  ICWSTrayIcon = interface(IUnknown)
    ['{C24B7D91-6A35-4E82-BF10-9D7C3A5E8146}']
    procedure SetVisible(AValue: Boolean); stdcall;
    function GetVisible: Boolean; stdcall;
    procedure SetHint(const AValue: WideString); stdcall;
    function GetHint: WideString; stdcall;

    procedure HideToTray; stdcall;
    procedure RestoreFromTray; stdcall;
    function GetInTray: Boolean; stdcall;
    procedure SetMinimizeToTray(AValue: Boolean); stdcall;

    procedure SetIconGlyph(const AValue: WideString); stdcall;
    procedure SetIconFontFamily(const AValue: WideString); stdcall;
    procedure SetBalloonTitle(const AValue: WideString); stdcall;
    procedure SetBalloonHint(const AValue: WideString); stdcall;
    procedure SetBalloonTimeout(AValue: Integer); stdcall;
    procedure SetBalloonFlags(AValue: Integer); stdcall;
    procedure ShowBalloonHint; stdcall;
    procedure HideBalloonHint; stdcall;
    procedure Refresh; stdcall;
    procedure SetPopupMenu(const AMenu: ICWSPopupMenu); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure SetOnBalloonClick(ACallback: NativeInt); stdcall;
    procedure SetOnBalloonClose(ACallback: NativeInt); stdcall;
  end;

  TCWSTrayIcon = class(TInterfacedObject, ICWSTrayIcon)
  private
    FTrayIcon: TCWSFMXTrayIcon;
    FOnClickCallback: NativeInt;
    FOnBalloonClickCallback: NativeInt;
    FOnBalloonCloseCallback: NativeInt;

    function RequireTrayIcon: TCWSFMXTrayIcon;
    procedure ApplyCallbacks;
    procedure TrayIconClick(Sender: TObject);
    procedure TrayIconBalloonClick(Sender: TObject);
    procedure TrayIconBalloonClose(Sender: TObject);
  public
    constructor Create;
    destructor Destroy; override;

    procedure SetVisible(AValue: Boolean); stdcall;
    function GetVisible: Boolean; stdcall;
    procedure SetHint(const AValue: WideString); stdcall;
    function GetHint: WideString; stdcall;

    procedure HideToTray; stdcall;
    procedure RestoreFromTray; stdcall;
    function GetInTray: Boolean; stdcall;
    procedure SetMinimizeToTray(AValue: Boolean); stdcall;

    procedure SetIconGlyph(const AValue: WideString); stdcall;
    procedure SetIconFontFamily(const AValue: WideString); stdcall;
    procedure SetBalloonTitle(const AValue: WideString); stdcall;
    procedure SetBalloonHint(const AValue: WideString); stdcall;
    procedure SetBalloonTimeout(AValue: Integer); stdcall;
    procedure SetBalloonFlags(AValue: Integer); stdcall;
    procedure ShowBalloonHint; stdcall;
    procedure HideBalloonHint; stdcall;
    procedure Refresh; stdcall;
    procedure SetPopupMenu(const AMenu: ICWSPopupMenu); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure SetOnBalloonClick(ACallback: NativeInt); stdcall;
    procedure SetOnBalloonClose(ACallback: NativeInt); stdcall;
  end;

function InitCWSTrayIcon: ICWSTrayIcon; stdcall;

implementation

uses
  System.SysUtils,
  FMX.Menus;

constructor TCWSTrayIcon.Create;
begin
  inherited Create;
  FTrayIcon := TCWSFMXTrayIcon.Create(nil);
end;

destructor TCWSTrayIcon.Destroy;
begin
  if FTrayIcon <> nil then
  begin
    FTrayIcon.OnClick := nil;
    FTrayIcon.OnBalloonClick := nil;
    FTrayIcon.OnBalloonClose := nil;
    FTrayIcon.Free;
    FTrayIcon := nil;
  end;

  FOnClickCallback := 0;
  FOnBalloonClickCallback := 0;
  FOnBalloonCloseCallback := 0;
  inherited;
end;

function TCWSTrayIcon.RequireTrayIcon: TCWSFMXTrayIcon;
begin
  if FTrayIcon = nil then
    raise Exception.Create('CWStudio tray icon has been destroyed.');

  Result := FTrayIcon;
end;

procedure TCWSTrayIcon.ApplyCallbacks;
begin
  if FTrayIcon = nil then
    Exit;

  if FOnClickCallback = 0 then
    FTrayIcon.OnClick := nil
  else
    FTrayIcon.OnClick := TrayIconClick;

  if FOnBalloonClickCallback = 0 then
    FTrayIcon.OnBalloonClick := nil
  else
    FTrayIcon.OnBalloonClick := TrayIconBalloonClick;

  if FOnBalloonCloseCallback = 0 then
    FTrayIcon.OnBalloonClose := nil
  else
    FTrayIcon.OnBalloonClose := TrayIconBalloonClose;
end;

procedure TCWSTrayIcon.TrayIconClick(Sender: TObject);
type
  TCallback = procedure; stdcall;
var
  Callback: TCallback;
begin
  if FOnClickCallback = 0 then
    Exit;

  Callback := TCallback(Pointer(FOnClickCallback));
  Callback;
end;

procedure TCWSTrayIcon.TrayIconBalloonClick(Sender: TObject);
type
  TCallback = procedure; stdcall;
var
  Callback: TCallback;
begin
  if FOnBalloonClickCallback = 0 then
    Exit;

  Callback := TCallback(Pointer(FOnBalloonClickCallback));
  Callback;
end;

procedure TCWSTrayIcon.TrayIconBalloonClose(Sender: TObject);
type
  TCallback = procedure; stdcall;
var
  Callback: TCallback;
begin
  if FOnBalloonCloseCallback = 0 then
    Exit;

  Callback := TCallback(Pointer(FOnBalloonCloseCallback));
  Callback;
end;

procedure TCWSTrayIcon.SetVisible(AValue: Boolean);
begin
  RequireTrayIcon.Visible := AValue;
end;

function TCWSTrayIcon.GetVisible: Boolean;
begin
  Result := RequireTrayIcon.Visible;
end;

procedure TCWSTrayIcon.SetHint(const AValue: WideString);
begin
  RequireTrayIcon.Hint := AValue;
end;

function TCWSTrayIcon.GetHint: WideString;
begin
  Result := RequireTrayIcon.Hint;
end;

procedure TCWSTrayIcon.HideToTray;
begin
  RequireTrayIcon.HideToTray;
end;

procedure TCWSTrayIcon.RestoreFromTray;
begin
  RequireTrayIcon.RestoreFromTray;
end;

function TCWSTrayIcon.GetInTray: Boolean;
begin
  Result := RequireTrayIcon.InTray;
end;

procedure TCWSTrayIcon.SetMinimizeToTray(AValue: Boolean);
begin
  RequireTrayIcon.MinimizeToTray := AValue;
end;

procedure TCWSTrayIcon.SetIconGlyph(const AValue: WideString);
begin
  RequireTrayIcon.VectorIcon.Glyph := AValue;
end;

procedure TCWSTrayIcon.SetIconFontFamily(const AValue: WideString);
begin
  RequireTrayIcon.VectorIcon.FontFamily := AValue;
end;

procedure TCWSTrayIcon.SetBalloonTitle(const AValue: WideString);
begin
  RequireTrayIcon.BalloonTitle := AValue;
end;

procedure TCWSTrayIcon.SetBalloonHint(const AValue: WideString);
begin
  RequireTrayIcon.BalloonHint := AValue;
end;

procedure TCWSTrayIcon.SetBalloonTimeout(AValue: Integer);
begin
  if AValue < 0 then
    raise Exception.Create('Balloon timeout cannot be negative.');

  RequireTrayIcon.BalloonTimeout := AValue;
end;

procedure TCWSTrayIcon.SetBalloonFlags(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXBalloonFlags))) or
    (AValue > Ord(High(TCWSFMXBalloonFlags))) then
    raise Exception.Create('Invalid tray balloon icon.');

  RequireTrayIcon.BalloonFlags := TCWSFMXBalloonFlags(AValue);
end;

procedure TCWSTrayIcon.ShowBalloonHint;
begin
  RequireTrayIcon.ShowBalloonHint;
end;

procedure TCWSTrayIcon.HideBalloonHint;
begin
  RequireTrayIcon.HideBalloonHint;
end;

procedure TCWSTrayIcon.Refresh;
begin
  RequireTrayIcon.Refresh;
end;

procedure TCWSTrayIcon.SetPopupMenu(const AMenu: ICWSPopupMenu);
var
  Access: ICWSPopupMenuAccess;
  MenuObject: TObject;
  MenuHandle: NativeInt;
begin
  if AMenu = nil then
  begin
    RequireTrayIcon.PopupMenu := nil;
    Exit;
  end;

  if not Supports(AMenu, ICWSPopupMenuAccess, Access) then
    raise Exception.Create
      ('The supplied popup menu does not expose a CWStudio FMX menu.');

  MenuHandle := Access.GetFMXMenu;
  if MenuHandle = 0 then
    raise Exception.Create('The supplied popup menu has not been created.');

  MenuObject := TObject(Pointer(MenuHandle));
  if not(MenuObject is TPopupMenu) then
    raise Exception.Create('The supplied FMX menu handle is invalid.');

  RequireTrayIcon.PopupMenu := TPopupMenu(MenuObject);
end;

procedure TCWSTrayIcon.SetOnClick(ACallback: NativeInt);
begin
  FOnClickCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSTrayIcon.SetOnBalloonClick(ACallback: NativeInt);
begin
  FOnBalloonClickCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSTrayIcon.SetOnBalloonClose(ACallback: NativeInt);
begin
  FOnBalloonCloseCallback := ACallback;
  ApplyCallbacks;
end;

function InitCWSTrayIcon: ICWSTrayIcon;
begin
  Result := TCWSTrayIcon.Create;
end;

exports
  InitCWSTrayIcon;

end.
