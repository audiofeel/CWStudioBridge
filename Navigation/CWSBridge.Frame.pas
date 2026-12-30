unit CWSBridge.Frame;

interface

uses
  System.Classes, System.Rtti,
  FMX.Types, FMX.Forms, FMX.Layouts,
  CWSFMX.WinUI.Frame, CWSFMX.WinUI.NavigationView;

const
  CWSBridgeBlankPageClassName = 'TCWSBridgeBlankPage';

type
  TCWSFrame = class;

  TCWSBridgeBlankPage = class(TCWSFMXPage)
  private
    FContent: TLayout;
    FPageKey: string;
    function GetBridgeWrapper: TCWSFrame;
  protected
    procedure NavigatedTo(const AParameter: TValue;
      AMode: TCWSFMXNavigationMode); override;
    procedure NavigatingFrom(AMode: TCWSFMXNavigationMode;
      var ACancel: Boolean); override;
    procedure NavigatedFrom(AMode: TCWSFMXNavigationMode); override;
  public
    constructor Create(AOwner: TComponent); override;
    function GetContentHandle: NativeInt;
    property PageKey: string read FPageKey;
  end;

  ICWSFrame = interface(IUnknown)
    ['{C7A51E83-9D24-4F60-A218-6E3B5D7C9042}']
    procedure CreateFrame(AParent: NativeInt); stdcall;
    procedure DestroyFrame; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetNavigationView(AView: NativeInt); stdcall;
    function Navigate(const APageKey: WideString): Boolean; stdcall;
    function GetCurrentPageContent: NativeInt; stdcall;
    function GetCurrentPageKey: WideString; stdcall;
    function GetEventPageKey: WideString; stdcall;
    function GoBack: Boolean; stdcall;
    function GoForward: Boolean; stdcall;
    procedure ClearBackStack; stdcall;
    procedure ClearCache; stdcall;
    function GetCanGoBack: Boolean; stdcall;
    function GetCanGoForward: Boolean; stdcall;
    function GetBackStackDepth: Integer; stdcall;
    procedure SetTransition(AValue: Integer); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetOnNavigated(ACallback: NativeInt); stdcall;
    procedure SetOnNavigatedTo(ACallback: NativeInt); stdcall;
    procedure SetOnNavigatingFrom(ACallback: NativeInt); stdcall;
    procedure SetOnNavigatedFrom(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSFrameOwner = class(TComponent)
  private
    FWrapper: TCWSFrame;
  public
    destructor Destroy; override;
  end;

  TCWSFrameCallback = procedure; stdcall;
  TCWSFramePageEventCallback = procedure(AMode: Integer); stdcall;
  TCWSFrameNavigatingFromCallback = function(AMode: Integer): Boolean; stdcall;

  TCWSFrame = class(TInterfacedObject, ICWSFrame)
  private
    FFrame: TCWSFMXFrame;
    FOwner: TCWSFrameOwner;
    FOnNavigatedCallback: NativeInt;
    FOnNavigatedToCallback: NativeInt;
    FOnNavigatingFromCallback: NativeInt;
    FOnNavigatedFromCallback: NativeInt;
    FEventPageKey: string;

    function RequireFrame: TCWSFMXFrame;
    procedure ApplyCallbacks;
    procedure FrameNavigated(Sender: TObject; APage: TCommonCustomForm;
      AMode: TCWSFMXNavigationMode);
    procedure PageNavigatedTo(const APageKey: string;
      AMode: TCWSFMXNavigationMode);
    function PageNavigatingFrom(const APageKey: string;
      AMode: TCWSFMXNavigationMode): Boolean;
    procedure PageNavigatedFrom(const APageKey: string;
      AMode: TCWSFMXNavigationMode);
  public
    destructor Destroy; override;

    procedure CreateFrame(AParent: NativeInt); stdcall;
    procedure DestroyFrame; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetNavigationView(AView: NativeInt); stdcall;
    function Navigate(const APageKey: WideString): Boolean; stdcall;
    function GetCurrentPageContent: NativeInt; stdcall;
    function GetCurrentPageKey: WideString; stdcall;
    function GetEventPageKey: WideString; stdcall;
    function GoBack: Boolean; stdcall;
    function GoForward: Boolean; stdcall;
    procedure ClearBackStack; stdcall;
    procedure ClearCache; stdcall;
    function GetCanGoBack: Boolean; stdcall;
    function GetCanGoForward: Boolean; stdcall;
    function GetBackStackDepth: Integer; stdcall;
    procedure SetTransition(AValue: Integer); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetOnNavigated(ACallback: NativeInt); stdcall;
    procedure SetOnNavigatedTo(ACallback: NativeInt); stdcall;
    procedure SetOnNavigatingFrom(ACallback: NativeInt); stdcall;
    procedure SetOnNavigatedFrom(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSFrame: ICWSFrame; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Controls;

constructor TCWSBridgeBlankPage.Create(AOwner: TComponent);
begin
  inherited CreateNew(AOwner);

  NavigationCacheMode := ncmDisabled;

  FContent := TLayout.Create(Self);
  FContent.Parent := Self;
  FContent.Align := TAlignLayout.Client;
  FContent.HitTest := False;
  FContent.Stored := False;
end;

function TCWSBridgeBlankPage.GetBridgeWrapper: TCWSFrame;
var
  I: Integer;
  Component: TComponent;
  FrameOwner: TCWSFrameOwner;
begin
  Result := nil;

  if (Frame = nil) or (Frame.Owner = nil) then
    Exit;

  for I := 0 to Frame.Owner.ComponentCount - 1 do
  begin
    Component := Frame.Owner.Components[I];

    if Component is TCWSFrameOwner then
    begin
      FrameOwner := TCWSFrameOwner(Component);

      if (FrameOwner.FWrapper <> nil) and
         (FrameOwner.FWrapper.FFrame = Frame) then
      begin
        Result := FrameOwner.FWrapper;
        Exit;
      end;
    end;
  end;
end;

procedure TCWSBridgeBlankPage.NavigatedTo(
  const AParameter: TValue; AMode: TCWSFMXNavigationMode);
var
  Wrapper: TCWSFrame;
begin
  FPageKey := '';

  if (Frame <> nil) and (Frame.NavigationView <> nil) and
    (Frame.NavigationView.SelectedItem <> nil) then
    FPageKey := Frame.NavigationView.SelectedItem.TagString;

  inherited;

  Wrapper := GetBridgeWrapper;
  if Wrapper <> nil then
    Wrapper.PageNavigatedTo(FPageKey, AMode);
end;

procedure TCWSBridgeBlankPage.NavigatingFrom(
  AMode: TCWSFMXNavigationMode; var ACancel: Boolean);
var
  Wrapper: TCWSFrame;
begin
  inherited;

  Wrapper := GetBridgeWrapper;
  if (Wrapper <> nil) and
     Wrapper.PageNavigatingFrom(FPageKey, AMode) then
    ACancel := True;
end;

procedure TCWSBridgeBlankPage.NavigatedFrom(
  AMode: TCWSFMXNavigationMode);
var
  Wrapper: TCWSFrame;
begin
  inherited;

  Wrapper := GetBridgeWrapper;
  if Wrapper <> nil then
    Wrapper.PageNavigatedFrom(FPageKey, AMode);
end;

function TCWSBridgeBlankPage.GetContentHandle: NativeInt;
begin
  Result := NativeInt(Pointer(FContent));
end;

destructor TCWSFrameOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FFrame := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnNavigatedCallback := 0;
    FWrapper.FOnNavigatedToCallback := 0;
    FWrapper.FOnNavigatingFromCallback := 0;
    FWrapper.FOnNavigatedFromCallback := 0;
    FWrapper.FEventPageKey := '';
  end;

  inherited;
end;

function TCWSFrame.RequireFrame: TCWSFMXFrame;
begin
  if FFrame = nil then
    raise Exception.Create('CWStudio frame has not been created.');

  Result := FFrame;
end;

procedure TCWSFrame.ApplyCallbacks;
begin
  if FFrame = nil then
    Exit;

  if FOnNavigatedCallback = 0 then
    FFrame.OnNavigated := nil
  else
    FFrame.OnNavigated := FrameNavigated;
end;

procedure TCWSFrame.FrameNavigated(Sender: TObject; APage: TCommonCustomForm;
  AMode: TCWSFMXNavigationMode);
var
  Callback: TCWSFrameCallback;
begin
  if FOnNavigatedCallback = 0 then
    Exit;

  Callback := TCWSFrameCallback(Pointer(FOnNavigatedCallback));
  Callback;
end;

procedure TCWSFrame.PageNavigatedTo(
  const APageKey: string; AMode: TCWSFMXNavigationMode);
var
  Callback: TCWSFramePageEventCallback;
begin
  if FOnNavigatedToCallback = 0 then
    Exit;

  FEventPageKey := APageKey;
  try
    Callback := TCWSFramePageEventCallback(
      Pointer(FOnNavigatedToCallback));
    Callback(Ord(AMode));
  finally
    FEventPageKey := '';
  end;
end;

function TCWSFrame.PageNavigatingFrom(
  const APageKey: string; AMode: TCWSFMXNavigationMode): Boolean;
var
  Callback: TCWSFrameNavigatingFromCallback;
begin
  Result := False;

  if FOnNavigatingFromCallback = 0 then
    Exit;

  FEventPageKey := APageKey;
  try
    Callback := TCWSFrameNavigatingFromCallback(
      Pointer(FOnNavigatingFromCallback));
    Result := Callback(Ord(AMode));
  finally
    FEventPageKey := '';
  end;
end;

procedure TCWSFrame.PageNavigatedFrom(
  const APageKey: string; AMode: TCWSFMXNavigationMode);
var
  Callback: TCWSFramePageEventCallback;
begin
  if FOnNavigatedFromCallback = 0 then
    Exit;

  FEventPageKey := APageKey;
  try
    Callback := TCWSFramePageEventCallback(
      Pointer(FOnNavigatedFromCallback));
    Callback(Ord(AMode));
  finally
    FEventPageKey := '';
  end;
end;

procedure TCWSFrame.CreateFrame(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FFrame <> nil then
    raise Exception.Create('CWStudio frame has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if (ParentObject = nil) or not((ParentObject is TControl) or
    (ParentObject is TCommonCustomForm)) then
    raise Exception.Create('Frame parent must be an FMX control or form.');

  FOwner := TCWSFrameOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FFrame := TCWSFMXFrame.Create(TComponent(ParentObject));
    FFrame.Parent := ParentObject;

    if ParentObject is TCWSFMXNavigationView then
    begin
      FFrame.NavigationView := TCWSFMXNavigationView(ParentObject);
      FFrame.Align := TAlignLayout.Client;
    end;

    ApplyCallbacks;
  except
    FreeAndNil(FFrame);
    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSFrame.DestroyFrame;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FFrame <> nil then
  begin
    FFrame.OnNavigated := nil;
    FFrame.NavigationView := nil;
    FFrame.Free;
    FFrame := nil;
  end;

  FOnNavigatedCallback := 0;
  FOnNavigatedToCallback := 0;
  FOnNavigatingFromCallback := 0;
  FOnNavigatedFromCallback := 0;
  FEventPageKey := '';
  FreeAndNil(FOwner);
end;

destructor TCWSFrame.Destroy;
begin
  DestroyFrame;
  inherited;
end;

function TCWSFrame.GetHandle: TFmxObject;
begin
  Result := RequireFrame;
end;

procedure TCWSFrame.SetPosition(X, Y: Single);
begin
  RequireFrame.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSFrame.SetBounds(X, Y, AWidth, AHeight: Single);
var
  F: TCWSFMXFrame;
begin
  F := RequireFrame;
  F.Position.Point := TPointF.Create(X, Y);
  F.Width := AWidth;
  F.Height := AHeight;
end;

procedure TCWSFrame.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid frame alignment.');

  RequireFrame.Align := TAlignLayout(AValue);
end;

procedure TCWSFrame.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid frame anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireFrame.Anchors := Anchors;
end;

procedure TCWSFrame.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  F: TCWSFMXFrame;
begin
  F := RequireFrame;
  F.Margins.Left := ALeft;
  F.Margins.Top := ATop;
  F.Margins.Right := ARight;
  F.Margins.Bottom := ABottom;
end;

procedure TCWSFrame.SetNavigationView(AView: NativeInt);
var
  ViewObject: TFmxObject;
begin
  if AView = 0 then
  begin
    RequireFrame.NavigationView := nil;
    Exit;
  end;

  ViewObject := TFmxObject(Pointer(AView));
  if not(ViewObject is TCWSFMXNavigationView) then
    raise Exception.Create
      ('Navigation view handle must point to a TCWSFMXNavigationView.');

  RequireFrame.NavigationView := TCWSFMXNavigationView(ViewObject);
end;

function TCWSFrame.Navigate(const APageKey: WideString): Boolean;
var
  View: TCWSFMXNavigationView;
  Item: TCWSFMXNavItem;
  I: Integer;
begin
  View := RequireFrame.NavigationView;
  if View = nil then
    raise Exception.Create
      ('A navigation view must be assigned before navigating by page key.');

  Item := nil;
  for I := 0 to View.MenuItems.Count - 1 do
    if (View.MenuItems[I].Kind = nikItem) and View.MenuItems[I].Visible and
      View.MenuItems[I].IsEffectivelyEnabled and
      (View.MenuItems[I].PageClass = CWSBridgeBlankPageClassName) and
      (View.MenuItems[I].TagString = APageKey) then
    begin
      Item := View.MenuItems[I];
      Break;
    end;

  if Item = nil then
    for I := 0 to View.FooterMenuItems.Count - 1 do
      if (View.FooterMenuItems[I].Kind = nikItem) and View.FooterMenuItems[I]
        .Visible and View.FooterMenuItems[I].IsEffectivelyEnabled and
        (View.FooterMenuItems[I].PageClass = CWSBridgeBlankPageClassName) and
        (View.FooterMenuItems[I].TagString = APageKey) then
      begin
        Item := View.FooterMenuItems[I];
        Break;
      end;

  if Item = nil then
    Exit(False);

  View.InvokeItem(Item);

  Result := RequireFrame.CurrentPage = nil;
  if not Result then
    Result := (RequireFrame.CurrentPage is TCWSBridgeBlankPage) and
      (TCWSBridgeBlankPage(RequireFrame.CurrentPage).PageKey = APageKey);
end;

function TCWSFrame.GetCurrentPageContent: NativeInt;
var
  Page: TCommonCustomForm;
begin
  Page := RequireFrame.CurrentPage;
  if Page is TCWSBridgeBlankPage then
    Result := TCWSBridgeBlankPage(Page).GetContentHandle
  else
    Result := 0;
end;

function TCWSFrame.GetCurrentPageKey: WideString;
var
  Page: TCommonCustomForm;
begin
  Page := RequireFrame.CurrentPage;
  if Page is TCWSBridgeBlankPage then
    Result := TCWSBridgeBlankPage(Page).PageKey
  else
    Result := '';
end;

function TCWSFrame.GetEventPageKey: WideString;
begin
  Result := FEventPageKey;
end;

function TCWSFrame.GoBack: Boolean;
begin
  Result := RequireFrame.GoBack;
end;

function TCWSFrame.GoForward: Boolean;
begin
  Result := RequireFrame.GoForward;
end;

procedure TCWSFrame.ClearBackStack;
begin
  RequireFrame.ClearBackStack;
end;

procedure TCWSFrame.ClearCache;
begin
  RequireFrame.ClearCache;
end;

function TCWSFrame.GetCanGoBack: Boolean;
begin
  Result := RequireFrame.CanGoBack;
end;

function TCWSFrame.GetCanGoForward: Boolean;
begin
  Result := RequireFrame.CanGoForward;
end;

function TCWSFrame.GetBackStackDepth: Integer;
begin
  Result := RequireFrame.BackStackDepth;
end;

procedure TCWSFrame.SetTransition(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXFrameTransition))) or
    (AValue > Ord(High(TCWSFMXFrameTransition))) then
    raise Exception.Create('Invalid frame transition.');

  RequireFrame.Transition := TCWSFMXFrameTransition(AValue);
end;

procedure TCWSFrame.SetAnimations(AValue: Boolean);
begin
  RequireFrame.Animations := AValue;
end;

procedure TCWSFrame.SetOnNavigated(ACallback: NativeInt);
begin
  FOnNavigatedCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSFrame.SetOnNavigatedTo(ACallback: NativeInt);
begin
  FOnNavigatedToCallback := ACallback;
end;

procedure TCWSFrame.SetOnNavigatingFrom(ACallback: NativeInt);
begin
  FOnNavigatingFromCallback := ACallback;
end;

procedure TCWSFrame.SetOnNavigatedFrom(ACallback: NativeInt);
begin
  FOnNavigatedFromCallback := ACallback;
end;

procedure TCWSFrame.SetEnabled(AValue: Boolean);
begin
  RequireFrame.Enabled := AValue;
end;

procedure TCWSFrame.SetVisible(AValue: Boolean);
begin
  RequireFrame.Visible := AValue;
end;

function InitCWSFrame: ICWSFrame;
begin
  Result := TCWSFrame.Create;
end;

exports
  InitCWSFrame;

initialization
  RegisterClass(TCWSBridgeBlankPage);

finalization
  UnRegisterClass(TCWSBridgeBlankPage);

end.
