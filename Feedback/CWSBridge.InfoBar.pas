unit CWSBridge.InfoBar;

interface

uses
  System.Classes,
  CWSFMX.WinUI.InfoBar, CWSFMX.WinUI.Icon;

type
  ICWSInfoBar = interface(IUnknown)
    ['{C71E5A94-2F83-4D6B-A109-8C3E7F52B640}']
    procedure CreateInfoBar(AParent: NativeInt); stdcall;
    procedure DestroyInfoBar; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetTitle(const AValue: WideString); stdcall;
    procedure SetMessage(const AValue: WideString); stdcall;
    procedure SetSeverity(AValue: Integer); stdcall;
    function GetSeverity: Integer; stdcall;
    procedure SetIsOpen(AValue: Boolean); stdcall;
    function GetIsOpen: Boolean; stdcall;
    procedure SetIsClosable(AValue: Boolean); stdcall;
    function GetIsClosable: Boolean; stdcall;
    procedure SetIsIconVisible(AValue: Boolean); stdcall;
    procedure SetActionControl(AControl: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure Close; stdcall;
    function IsHorizontal: Boolean; stdcall;
    procedure SetOnClosed(ACallback: NativeInt); stdcall;
  end;

  ICWSInfoBarIconAccess = interface(IUnknown)
    ['{4B6D2E91-83A7-4F52-9C10-6E2D8A5F7134}']
    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

  TCWSInfoBar = class;

  TCWSInfoBarOwner = class(TComponent)
  private
    FWrapper: TCWSInfoBar;
  public
    destructor Destroy; override;
  end;

  TCWSInfoBarClosedCallback = procedure; stdcall;

  TCWSInfoBar = class(TInterfacedObject, ICWSInfoBar, ICWSInfoBarIconAccess)
  private
    FInfoBar: TCWSFMXInfoBar;
    FOwner: TCWSInfoBarOwner;
    FOnClosedCallback: NativeInt;

    function RequireInfoBar: TCWSFMXInfoBar;
    procedure ApplyOnClosed;
    procedure InfoBarClosed(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateInfoBar(AParent: NativeInt); stdcall;
    procedure DestroyInfoBar; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetTitle(const AValue: WideString); stdcall;
    procedure SetMessage(const AValue: WideString); stdcall;
    procedure SetSeverity(AValue: Integer); stdcall;
    function GetSeverity: Integer; stdcall;
    procedure SetIsOpen(AValue: Boolean); stdcall;
    function GetIsOpen: Boolean; stdcall;
    procedure SetIsClosable(AValue: Boolean); stdcall;
    function GetIsClosable: Boolean; stdcall;
    procedure SetIsIconVisible(AValue: Boolean); stdcall;
    procedure SetActionControl(AControl: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure Close; stdcall;
    function IsHorizontal: Boolean; stdcall;
    procedure SetOnClosed(ACallback: NativeInt); stdcall;

    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

procedure AssignIconToInfoBar(const AInfoBar: ICWSInfoBar; AIcon: TCWSFMXIcon);

function InitCWSInfoBar: ICWSInfoBar; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types, FMX.Controls;

destructor TCWSInfoBarOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FInfoBar := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnClosedCallback := 0;
  end;

  inherited;
end;

function TCWSInfoBar.RequireInfoBar: TCWSFMXInfoBar;
begin
  if FInfoBar = nil then
    raise Exception.Create('CWStudio info bar has not been created.');

  Result := FInfoBar;
end;

procedure TCWSInfoBar.ApplyOnClosed;
begin
  if FInfoBar = nil then
    Exit;

  if FOnClosedCallback = 0 then
    FInfoBar.OnClosed := nil
  else
    FInfoBar.OnClosed := InfoBarClosed;
end;

procedure TCWSInfoBar.InfoBarClosed(Sender: TObject);
var
  Callback: TCWSInfoBarClosedCallback;
begin
  if FOnClosedCallback = 0 then
    Exit;

  Callback := TCWSInfoBarClosedCallback(Pointer(FOnClosedCallback));
  Callback;
end;

procedure TCWSInfoBar.CreateInfoBar(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FInfoBar <> nil then
    raise Exception.Create('CWStudio info bar has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSInfoBarOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FInfoBar := TCWSFMXInfoBar.Create(TComponent(ParentObject));
    FInfoBar.Parent := ParentObject;
    ApplyOnClosed;
  except
    if FInfoBar <> nil then
    begin
      FInfoBar.OnClosing := nil;
      FInfoBar.OnClosed := nil;
      FInfoBar.Free;
      FInfoBar := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSInfoBar.DestroyInfoBar;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FInfoBar <> nil then
  begin
    FInfoBar.OnClosing := nil;
    FInfoBar.OnClosed := nil;
    FInfoBar.Free;
    FInfoBar := nil;
  end;

  FreeAndNil(FOwner);
  FOnClosedCallback := 0;
end;

destructor TCWSInfoBar.Destroy;
begin
  DestroyInfoBar;
  inherited;
end;

procedure TCWSInfoBar.SetPosition(X, Y: Single);
begin
  RequireInfoBar.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSInfoBar.SetBounds(X, Y, AWidth, AHeight: Single);
var
  C: TCWSFMXInfoBar;
begin
  C := RequireInfoBar;
  C.Position.Point := TPointF.Create(X, Y);
  C.Width := AWidth;
  C.Height := AHeight;
end;

procedure TCWSInfoBar.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid info bar alignment.');

  RequireInfoBar.Align := TAlignLayout(AValue);
end;

procedure TCWSInfoBar.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid info bar anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireInfoBar.Anchors := Anchors;
end;

procedure TCWSInfoBar.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  C: TCWSFMXInfoBar;
begin
  C := RequireInfoBar;
  C.Margins.Left := ALeft;
  C.Margins.Top := ATop;
  C.Margins.Right := ARight;
  C.Margins.Bottom := ABottom;
end;

procedure TCWSInfoBar.SetAutoSize(AValue: Boolean);
begin
  RequireInfoBar.AutoSize := AValue;
end;

procedure TCWSInfoBar.SetTitle(const AValue: WideString);
begin
  RequireInfoBar.Title := AValue;
end;

procedure TCWSInfoBar.SetMessage(const AValue: WideString);
begin
  RequireInfoBar.Message := AValue;
end;

procedure TCWSInfoBar.SetSeverity(AValue: Integer);
var
  C: TCWSFMXInfoBar;
begin
  C := RequireInfoBar;
  case AValue of
    0:
      C.Severity := ibsInformational;
    1:
      C.Severity := ibsSuccess;
    2:
      C.Severity := ibsWarning;
    3:
      C.Severity := ibsError;
  else
    raise Exception.Create('Invalid info bar severity.');
  end;
end;

function TCWSInfoBar.GetSeverity: Integer;
begin
  Result := Ord(RequireInfoBar.Severity);
end;

procedure TCWSInfoBar.SetIsOpen(AValue: Boolean);
begin
  RequireInfoBar.IsOpen := AValue;
end;

function TCWSInfoBar.GetIsOpen: Boolean;
begin
  Result := RequireInfoBar.IsOpen;
end;

procedure TCWSInfoBar.SetIsClosable(AValue: Boolean);
begin
  RequireInfoBar.IsClosable := AValue;
end;

function TCWSInfoBar.GetIsClosable: Boolean;
begin
  Result := RequireInfoBar.IsClosable;
end;

procedure TCWSInfoBar.SetIsIconVisible(AValue: Boolean);
begin
  RequireInfoBar.IsIconVisible := AValue;
end;

procedure TCWSInfoBar.SetActionControl(AControl: NativeInt);
begin
  if AControl = 0 then
    RequireInfoBar.ActionControl := nil
  else
    RequireInfoBar.ActionControl := TControl(Pointer(AControl));
end;

procedure TCWSInfoBar.SetEnabled(AValue: Boolean);
begin
  RequireInfoBar.Enabled := AValue;
end;

procedure TCWSInfoBar.Close;
begin
  RequireInfoBar.Close;
end;

function TCWSInfoBar.IsHorizontal: Boolean;
begin
  Result := RequireInfoBar.IsHorizontal;
end;

procedure TCWSInfoBar.SetOnClosed(ACallback: NativeInt);
begin
  FOnClosedCallback := ACallback;
  ApplyOnClosed;
end;

procedure TCWSInfoBar.AssignIcon(AIcon: TCWSFMXIcon);
begin
  if AIcon = nil then
    RequireInfoBar.Icon.Clear
  else
    RequireInfoBar.Icon.Assign(AIcon);
end;

procedure AssignIconToInfoBar(const AInfoBar: ICWSInfoBar; AIcon: TCWSFMXIcon);
var
  InfoBarAccess: ICWSInfoBarIconAccess;
begin
  if AInfoBar = nil then
    raise Exception.Create('An info bar is required to apply the icon.');

  if not Supports(AInfoBar, ICWSInfoBarIconAccess, InfoBarAccess) then
    raise Exception.Create('The target does not support CWStudio info bar icons.');

  InfoBarAccess.AssignIcon(AIcon);
end;

function InitCWSInfoBar: ICWSInfoBar;
begin
  Result := TCWSInfoBar.Create;
end;

exports
  InitCWSInfoBar;

end.
