unit CWSBridge.Forms;

interface

uses
  System.UITypes,
  Winapi.Windows,
  FMX.Types,
  CWSFMX.WinUI.Theme, CWSFMX.WinUI.WindowChrome, CWSFMX.WinUI.Graphics,
  CWSFMX.WinUI.Form;

type
  ICWSForm = interface(IUnknown)
    ['{8A15C69D-1C61-4D17-AE34-0F877C3E21A8}']
    procedure CreateForm(HostHWND: HWND); stdcall;
    procedure Show; stdcall;
    procedure Hide; stdcall;
    procedure DestroyForm; stdcall;
    procedure SetTheme(ATheme: Integer); stdcall;
    function GetTheme: Integer; stdcall;
    procedure SetOnThemeChanged(ACallback: NativeInt); stdcall;
    procedure SetOnDeviceRestored(ACallback: NativeInt); stdcall;
    procedure SetBackdrop(ABackdrop: Integer); stdcall;
    function GetBackdrop: Integer; stdcall;
    procedure SetUseThemeBackground(AValue: Boolean); stdcall;
    function GetUseThemeBackground: Boolean; stdcall;
    procedure SetAccentColor(AColor: Cardinal); stdcall;
    procedure ResetAccentColor; stdcall;
    procedure SetBorderKind(AKind: Integer); stdcall;
    function GetBorderKind: Integer; stdcall;
    procedure SetBorderColor(AColor: Cardinal); stdcall;
    function GetBorderColor: Cardinal; stdcall;
    procedure SetCorners(ACorners: Integer); stdcall;
    function GetCorners: Integer; stdcall;
    procedure SetResizable(AValue: Boolean); stdcall;
    function GetResizable: Boolean; stdcall;
    procedure SetStayOnTop(AValue: Boolean); stdcall;
    procedure SetBorderIcons(AValue: Integer); stdcall;
    function GetBorderIcons: Integer; stdcall;
    procedure SetXYFocusKeyboardNavigation(AValue: Integer); stdcall;
    function GetXYFocusKeyboardNavigation: Integer; stdcall;
    function IsDarkTheme: Boolean; stdcall;
    function IsBackdropActive: Boolean; stdcall;
    function IsCustomChromeActive: Boolean; stdcall;
    function Handle: TFmxObject; stdcall;
    function HandleHWND: HWND; stdcall;
  end;

type
  TCWSFormNotifyCallback = procedure; stdcall;

  TCWSForm = class(TInterfacedObject, ICWSForm)
  private
    FForm: TCWSFMXFormWinUI;
    FFormHWND: HWND;
    FHostHWND: HWND;

    FTheme: TCWSFMXTheme;
    FOnThemeChangedCallback: NativeInt;
    FOnDeviceRestoredCallback: NativeInt;
    FBackdrop: TCWSFMXBackdrop;
    FUseThemeBackground: Boolean;
    FAccentColor: TAlphaColor;

    FBorderKind: TCWSFMXBorderKind;
    FBorderColor: TAlphaColor;
    FCorners: TCWSFMXWindowCorners;
    FBorderIcons: TBorderIcons;

    FResizable: Boolean;
    FStayOnTop: Boolean;
    FXYFocusKeyboardNavigation: TCWSFMXXYFocusNavigation;

    function FormReady: Boolean;
    procedure ApplySettings;
    procedure UpdateFormHWND;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ApplyOnThemeChanged;
    procedure ApplyOnDeviceRestored;
    procedure FormThemeChanged(Sender: TObject);
    procedure FormDeviceRestored(Sender: TObject);
  public
    constructor Create; reintroduce;
    destructor Destroy; override;

    procedure CreateForm(HostHWND: HWND); stdcall;
    procedure Show; stdcall;
    procedure Hide; stdcall;
    procedure DestroyForm; stdcall;
    procedure SetTheme(ATheme: Integer); stdcall;
    function GetTheme: Integer; stdcall;
    procedure SetOnThemeChanged(ACallback: NativeInt); stdcall;
    procedure SetOnDeviceRestored(ACallback: NativeInt); stdcall;
    procedure SetBackdrop(ABackdrop: Integer); stdcall;
    function GetBackdrop: Integer; stdcall;
    procedure SetUseThemeBackground(AValue: Boolean); stdcall;
    function GetUseThemeBackground: Boolean; stdcall;
    procedure SetAccentColor(AColor: Cardinal); stdcall;
    procedure ResetAccentColor; stdcall;
    procedure SetBorderKind(AKind: Integer); stdcall;
    function GetBorderKind: Integer; stdcall;
    procedure SetBorderColor(AColor: Cardinal); stdcall;
    function GetBorderColor: Cardinal; stdcall;
    procedure SetCorners(ACorners: Integer); stdcall;
    function GetCorners: Integer; stdcall;
    procedure SetResizable(AValue: Boolean); stdcall;
    function GetResizable: Boolean; stdcall;
    procedure SetStayOnTop(AValue: Boolean); stdcall;
    procedure SetBorderIcons(AValue: Integer); stdcall;
    function GetBorderIcons: Integer; stdcall;
    procedure SetXYFocusKeyboardNavigation(AValue: Integer); stdcall;
    function GetXYFocusKeyboardNavigation: Integer; stdcall;
    function IsDarkTheme: Boolean; stdcall;
    function IsBackdropActive: Boolean; stdcall;
    function IsCustomChromeActive: Boolean; stdcall;
    function Handle: TFmxObject; stdcall;
    function HandleHWND: HWND; stdcall;
  end;

function InitCWSFormHandle: ICWSForm; stdcall;

implementation

uses
  System.SysUtils,
  FMX.Forms, FMX.Platform.Win,
  CWSFMX.WinUI.TitleBar, CWSBridge.WinUtils;

var
  FMXInitialized: Boolean = False;

const
  CWS_BORDERICON_MINIMIZE = $01;
  CWS_BORDERICON_MAXIMIZE = $02;

function BorderIconsFromMask(AMask: Integer): TBorderIcons;
begin
  Result := [TBorderIcon.biSystemMenu];

  if (AMask and CWS_BORDERICON_MINIMIZE) <> 0 then
    Include(Result, TBorderIcon.biMinimize);

  if (AMask and CWS_BORDERICON_MAXIMIZE) <> 0 then
    Include(Result, TBorderIcon.biMaximize);
end;

function BorderIconsToMask(AIcons: TBorderIcons): Integer;
begin
  Result := 0;

  if TBorderIcon.biMinimize in AIcons then
    Result := Result or CWS_BORDERICON_MINIMIZE;

  if TBorderIcon.biMaximize in AIcons then
    Result := Result or CWS_BORDERICON_MAXIMIZE;
end;

constructor TCWSForm.Create;
begin
  inherited Create;

  FTheme := wtSystem;
  FBackdrop := wbdNone;
  FUseThemeBackground := True;
  FAccentColor := TAlphaColorRec.Null;

  FBorderKind := wbkSystem;
  FBorderColor := TAlphaColorRec.Null;
  FCorners := wcDefault;

  FBorderIcons := [TBorderIcon.biSystemMenu, TBorderIcon.biMinimize,
    TBorderIcon.biMaximize];

  FResizable := True;
  FStayOnTop := False;
  FXYFocusKeyboardNavigation := xyfAuto;
end;

function ApplicationStateRunning: TApplicationState;
begin
  Result := TApplicationState.Running;
end;

procedure EnsureFMXInitialized;
begin
  if not FMXInitialized then
  begin
    Application.Initialize;
    Application.ApplicationStateQuery := ApplicationStateRunning;

    FMXInitialized := True;
  end;
end;

function TCWSForm.FormReady: Boolean;
begin
  Result := Assigned(FForm) and (FFormHWND <> 0);
end;

procedure TCWSForm.UpdateFormHWND;
begin
  if not Assigned(FForm) then
    Exit;

  FForm.HandleNeeded;
  FFormHWND := WindowHandleToPlatform(FForm.Handle).Wnd;

  if FFormHWND = 0 then
    raise Exception.Create('Unable to obtain CWStudio form handle.');

  SetWindowIconFromApplication(FFormHWND);
end;

procedure TCWSForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FHostHWND <> 0 then
    PostMessage(FHostHWND, $0010, 0, 0);

  Action := TCloseAction.caNone;
end;

procedure TCWSForm.ApplySettings;
begin
  if not Assigned(FForm) then
    Exit;

  ApplyOnThemeChanged;
  ApplyOnDeviceRestored;

  if FStayOnTop then
    FForm.FormStyle := TFormStyle.StayOnTop
  else
    FForm.FormStyle := TFormStyle.Normal;

  FForm.Theme := FTheme;
  FForm.UseThemeBackground := FUseThemeBackground;
  FForm.AccentColor := FAccentColor;
  FForm.Backdrop := FBackdrop;

  FForm.BorderColor := FBorderColor;
  FForm.BorderKind := FBorderKind;
  FForm.Corners := FCorners;

  if FResizable then
    FForm.BorderStyle := TFmxFormBorderStyle.Sizeable
  else
    FForm.BorderStyle := TFmxFormBorderStyle.Single;

  if FForm.BorderIcons <> FBorderIcons then
    FForm.BorderIcons := FBorderIcons;

  FForm.XYFocusKeyboardNavigation := FXYFocusKeyboardNavigation;
end;

procedure TCWSForm.SetTheme(ATheme: Integer);
begin
  case ATheme of
    0:
      FTheme := wtSystem;
    1:
      FTheme := wtLight;
    2:
      FTheme := wtDark;
  else
    Exit;
  end;

  if Assigned(FForm) then
    FForm.Theme := FTheme;
end;

function TCWSForm.GetTheme: Integer;
begin
  Result := Ord(FTheme);
end;

procedure TCWSForm.ApplyOnThemeChanged;
begin
  if not Assigned(FForm) then
    Exit;

  if FOnThemeChangedCallback = 0 then
    FForm.OnThemeChanged := nil
  else
    FForm.OnThemeChanged := FormThemeChanged;
end;

procedure TCWSForm.ApplyOnDeviceRestored;
begin
  if not Assigned(FForm) then
    Exit;

  if FOnDeviceRestoredCallback = 0 then
    FForm.OnDeviceRestored := nil
  else
    FForm.OnDeviceRestored := FormDeviceRestored;
end;

procedure TCWSForm.FormThemeChanged(Sender: TObject);
var
  Callback: TCWSFormNotifyCallback;
begin
  if FOnThemeChangedCallback = 0 then
    Exit;

  Callback := TCWSFormNotifyCallback(Pointer(FOnThemeChangedCallback));
  Callback;
end;

procedure TCWSForm.FormDeviceRestored(Sender: TObject);
var
  Callback: TCWSFormNotifyCallback;
begin
  if FOnDeviceRestoredCallback = 0 then
    Exit;

  Callback := TCWSFormNotifyCallback(Pointer(FOnDeviceRestoredCallback));
  Callback;
end;

procedure TCWSForm.SetOnThemeChanged(ACallback: NativeInt);
begin
  FOnThemeChangedCallback := ACallback;
  ApplyOnThemeChanged;
end;

procedure TCWSForm.SetOnDeviceRestored(ACallback: NativeInt);
begin
  FOnDeviceRestoredCallback := ACallback;
  ApplyOnDeviceRestored;
end;

procedure TCWSForm.SetBackdrop(ABackdrop: Integer);
begin
  case ABackdrop of
    0:
      FBackdrop := wbdNone;
    1:
      FBackdrop := wbdMica;
    2:
      FBackdrop := wbdMicaAlt;
    3:
      FBackdrop := wbdAcrylic;
  else
    Exit;
  end;

  if Assigned(FForm) then
    FForm.Backdrop := FBackdrop;
end;

function TCWSForm.GetBackdrop: Integer;
begin
  Result := Ord(FBackdrop);
end;

procedure TCWSForm.SetUseThemeBackground(AValue: Boolean);
begin
  FUseThemeBackground := AValue;

  if Assigned(FForm) then
    FForm.UseThemeBackground := AValue;
end;

function TCWSForm.GetUseThemeBackground: Boolean;
begin
  Result := FUseThemeBackground;
end;

procedure TCWSForm.SetAccentColor(AColor: Cardinal);
begin
  FAccentColor := TAlphaColor(AColor);

  if Assigned(FForm) then
    FForm.AccentColor := FAccentColor;
end;

procedure TCWSForm.ResetAccentColor;
begin
  SetAccentColor(TAlphaColorRec.Null);
end;

procedure TCWSForm.SetBorderKind(AKind: Integer);
begin
  case AKind of
    0:
      FBorderKind := wbkSystem;
    1:
      FBorderKind := wbkNone;
    2:
      FBorderKind := wbkCustom;
  else
    Exit;
  end;

  if Assigned(FForm) then
    FForm.BorderKind := FBorderKind;
end;

function TCWSForm.GetBorderKind: Integer;
begin
  Result := Ord(FBorderKind);
end;

procedure TCWSForm.SetBorderColor(AColor: Cardinal);
begin
  FBorderColor := TAlphaColor(AColor);
  FBorderKind := wbkCustom;

  if Assigned(FForm) then
  begin
    FForm.BorderColor := FBorderColor;
    FForm.BorderKind := wbkCustom;
  end;
end;

function TCWSForm.GetBorderColor: Cardinal;
begin
  Result := Cardinal(FBorderColor);
end;

procedure TCWSForm.SetCorners(ACorners: Integer);
begin
  case ACorners of
    0:
      FCorners := wcDefault;
    1:
      FCorners := wcSquare;
    2:
      FCorners := wcRound;
    3:
      FCorners := wcRoundSmall;
  else
    Exit;
  end;

  if Assigned(FForm) then
    FForm.Corners := FCorners;
end;

function TCWSForm.GetCorners: Integer;
begin
  Result := Ord(FCorners);
end;

procedure TCWSForm.SetResizable(AValue: Boolean);
begin
  if FResizable = AValue then
    Exit;

  FResizable := AValue;

  if Assigned(FForm) then
  begin
    if FResizable then
      FForm.BorderStyle := TFmxFormBorderStyle.Sizeable
    else
      FForm.BorderStyle := TFmxFormBorderStyle.Single;

    UpdateFormHWND;
  end;
end;

function TCWSForm.GetResizable: Boolean;
begin
  Result := FResizable;
end;

procedure TCWSForm.SetStayOnTop(AValue: Boolean);
begin
  FStayOnTop := AValue;

  if Assigned(FForm) then
  begin
    if AValue then
      FForm.FormStyle := TFormStyle.StayOnTop
    else
      FForm.FormStyle := TFormStyle.Normal;
  end;
end;

procedure TCWSForm.SetBorderIcons(AValue: Integer);
var
  Icons: TBorderIcons;
begin
  Icons := BorderIconsFromMask(AValue);
  FBorderIcons := Icons;

  if not Assigned(FForm) then
    Exit;

  if FForm.BorderIcons <> Icons then
  begin
    FForm.BorderIcons := Icons;
    UpdateFormHWND;
  end;
end;

function TCWSForm.GetBorderIcons: Integer;
begin
  if Assigned(FForm) then
    Result := BorderIconsToMask(FForm.BorderIcons)
  else
    Result := BorderIconsToMask(FBorderIcons);
end;

procedure TCWSForm.SetXYFocusKeyboardNavigation(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXXYFocusNavigation))) or
    (AValue > Ord(High(TCWSFMXXYFocusNavigation))) then
    raise Exception.Create('Invalid XY focus keyboard navigation mode.');

  FXYFocusKeyboardNavigation := TCWSFMXXYFocusNavigation(AValue);

  if Assigned(FForm) then
    FForm.XYFocusKeyboardNavigation := FXYFocusKeyboardNavigation;
end;

function TCWSForm.GetXYFocusKeyboardNavigation: Integer;
begin
  Result := Ord(FXYFocusKeyboardNavigation);
end;

function TCWSForm.IsDarkTheme: Boolean;
begin
  Result := Assigned(FForm) and FForm.IsDarkTheme;
end;

function TCWSForm.IsBackdropActive: Boolean;
begin
  Result := Assigned(FForm) and FForm.IsBackdropActive;
end;

function TCWSForm.IsCustomChromeActive: Boolean;
begin
  Result := Assigned(FForm) and FForm.IsCustomChromeActive;
end;

procedure TCWSForm.CreateForm(HostHWND: HWND);
var
  HostRect: TRect;
  HostCaption: string;
  CaptionLength: Integer;
begin
  if Assigned(FForm) then
    Exit;

  if not IsWindow(HostHWND) then
    raise EArgumentException.Create('Invalid host window handle.');

  if not GetWindowRect(HostHWND, HostRect) then
    RaiseLastOSError;

  CaptionLength := GetWindowTextLength(HostHWND);
  HostCaption := '';

  if CaptionLength > 0 then
  begin
    SetLength(HostCaption, CaptionLength + 1);
    CaptionLength := GetWindowText(HostHWND, PChar(HostCaption),
      Length(HostCaption));
    SetLength(HostCaption, CaptionLength);
  end;

  FHostHWND := HostHWND;
  HideInnoSetup(FHostHWND);

  EnsureFMXInitialized;

  FForm := TCWSFMXFormWinUI.CreateNew(Application);
  try
    if Application.MainForm = nil then
      Application.MainForm := FForm;

    FForm.ClientWidth := HostRect.Right - HostRect.Left;
    FForm.ClientHeight := HostRect.Bottom - HostRect.Top;
    FForm.Position := TFormPosition.ScreenCenter;
    FForm.Caption := HostCaption;
    FForm.OnClose := FormClose;

    FForm.TitleBar := TCWSFMXTitleBar.Create(FForm);

    ApplySettings;

    UpdateFormHWND;
  except
    DestroyForm;
    raise;
  end;
end;

procedure TCWSForm.Show;
begin
  if not FormReady then
    Exit;

  FForm.Show;
  SetForegroundWindow(FFormHWND);
end;

procedure TCWSForm.Hide;
begin
  if FormReady then
    FForm.Hide;
end;

procedure TCWSForm.DestroyForm;
begin
  if Assigned(FForm) then
  begin
    if Application.MainForm = FForm then
      Application.MainForm := nil;

    FreeAndNil(FForm);
  end;

  FFormHWND := 0;
  FHostHWND := 0;
end;

function TCWSForm.Handle: TFmxObject;
begin
  Result := FForm;
end;

function TCWSForm.HandleHWND: HWND;
begin
  Result := FFormHWND;
end;

destructor TCWSForm.Destroy;
begin
  DestroyForm;

  inherited;
end;

function InitCWSFormHandle: ICWSForm;
begin
  Result := TCWSForm.Create;
end;

exports
  InitCWSFormHandle;

end.
