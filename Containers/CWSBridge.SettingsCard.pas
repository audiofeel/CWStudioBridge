unit CWSBridge.SettingsCard;

interface

uses
  System.Classes,
  FMX.Types,
  CWSFMX.WinUI.Icon, CWSFMX.WinUI.SettingsCard;

type
  ICWSSettingsCard = interface(IUnknown)
    ['{B73C1D84-6E2A-4F91-9C35-7A2E6D1048B5}']
    procedure CreateSettingsCard(AParent: NativeInt); stdcall;
    procedure DestroySettingsCard; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetDescription(const AValue: WideString); stdcall;
    procedure SetIconGlyph(const AValue: WideString); stdcall;
    procedure SetIconFontFamily(const AValue: WideString); stdcall;
    procedure SetContentAlignment(AValue: Integer); stdcall;
    procedure SetIsClickEnabled(AValue: Boolean); stdcall;
    procedure SetActionIconVisible(AValue: Boolean); stdcall;
    procedure SetTabStop(AValue: Boolean); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    function GetDesiredHeight: Single; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  ICWSSettingsCardIconAccess = interface(IUnknown)
    ['{9E44F6A2-3D81-4B57-AB20-6C7E1D905F34}']
    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

  TCWSSettingsCard = class;

  TCWSSettingsCardOwner = class(TComponent)
  private
    FWrapper: TCWSSettingsCard;
  public
    destructor Destroy; override;
  end;

  TCWSSettingsCardClickCallback = procedure; stdcall;

  TCWSSettingsCard = class(
    TInterfacedObject,
    ICWSSettingsCard,
    ICWSSettingsCardIconAccess)
  private
    FSettingsCard: TCWSFMXSettingsCard;
    FOwner: TCWSSettingsCardOwner;
    FOnClickCallback: NativeInt;

    function RequireSettingsCard: TCWSFMXSettingsCard;
    procedure ApplyOnClick;
    procedure SettingsCardClick(Sender: TObject);

  public
    destructor Destroy; override;

    procedure CreateSettingsCard(AParent: NativeInt); stdcall;
    procedure DestroySettingsCard; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetDescription(const AValue: WideString); stdcall;
    procedure SetIconGlyph(const AValue: WideString); stdcall;
    procedure SetIconFontFamily(const AValue: WideString); stdcall;
    procedure SetContentAlignment(AValue: Integer); stdcall;
    procedure SetIsClickEnabled(AValue: Boolean); stdcall;
    procedure SetActionIconVisible(AValue: Boolean); stdcall;
    procedure SetTabStop(AValue: Boolean); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    function GetDesiredHeight: Single; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;

    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

procedure AssignIconToSettingsCard(const ACard: ICWSSettingsCard;
  AIcon: TCWSFMXIcon);

function InitCWSSettingsCard: ICWSSettingsCard; stdcall;

implementation

uses
  System.UITypes, System.Types, System.SysUtils;

destructor TCWSSettingsCardOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FSettingsCard := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnClickCallback := 0;
  end;

  inherited;
end;

function TCWSSettingsCard.RequireSettingsCard: TCWSFMXSettingsCard;
begin
  if FSettingsCard = nil then
    raise Exception.Create(
      'CWStudio settings card has not been created.');

  Result := FSettingsCard;
end;

procedure TCWSSettingsCard.ApplyOnClick;
begin
  if FSettingsCard = nil then
    Exit;

  if FOnClickCallback = 0 then
    FSettingsCard.OnClick := nil
  else
    FSettingsCard.OnClick := SettingsCardClick;
end;

procedure TCWSSettingsCard.SettingsCardClick(Sender: TObject);
var
  Callback: TCWSSettingsCardClickCallback;
begin
  if FOnClickCallback = 0 then
    Exit;

  Callback := TCWSSettingsCardClickCallback(Pointer(FOnClickCallback));

  Callback;
end;

procedure TCWSSettingsCard.CreateSettingsCard(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FSettingsCard <> nil then
    raise Exception.Create(
      'CWStudio settings card has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));

  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSSettingsCardOwner.Create(
    TComponent(ParentObject));

  FOwner.FWrapper := Self;

  try
    FSettingsCard := TCWSFMXSettingsCard.Create(TComponent(ParentObject));

    FSettingsCard.Parent := ParentObject;

    ApplyOnClick;
  except
    if FSettingsCard <> nil then
    begin
      FSettingsCard.OnClick := nil;
      FSettingsCard.Free;
      FSettingsCard := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSSettingsCard.DestroySettingsCard;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FSettingsCard <> nil then
  begin
    FSettingsCard.OnClick := nil;
    FSettingsCard.Free;
    FSettingsCard := nil;
  end;

  FreeAndNil(FOwner);
  FOnClickCallback := 0;
end;

destructor TCWSSettingsCard.Destroy;
begin
  DestroySettingsCard;
  inherited;
end;

function TCWSSettingsCard.GetHandle: TFmxObject;
begin
  Result := RequireSettingsCard;
end;

procedure TCWSSettingsCard.SetPosition(X, Y: Single);
begin
  RequireSettingsCard.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSSettingsCard.SetSize(AWidth, AHeight: Single);
var
  C: TCWSFMXSettingsCard;
begin
  C := RequireSettingsCard;
  C.Width := AWidth;
  C.Height := AHeight;
end;

procedure TCWSSettingsCard.SetBounds(X, Y, AWidth, AHeight: Single);
var
  C: TCWSFMXSettingsCard;
begin
  C := RequireSettingsCard;

  C.Position.Point := TPointF.Create(X, Y);
  C.Width := AWidth;
  C.Height := AHeight;
end;

procedure TCWSSettingsCard.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
     (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create(
      'Invalid settings card alignment.');

  RequireSettingsCard.Align := TAlignLayout(AValue);
end;

procedure TCWSSettingsCard.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid settings card anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireSettingsCard.Anchors := Anchors;
end;

procedure TCWSSettingsCard.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  C: TCWSFMXSettingsCard;
begin
  C := RequireSettingsCard;

  C.Margins.Left := ALeft;
  C.Margins.Top := ATop;
  C.Margins.Right := ARight;
  C.Margins.Bottom := ABottom;
end;

procedure TCWSSettingsCard.SetHeader(const AValue: WideString);
begin
  RequireSettingsCard.Header := AValue;
end;

procedure TCWSSettingsCard.SetDescription(const AValue: WideString);
begin
  RequireSettingsCard.Description := AValue;
end;

procedure TCWSSettingsCard.SetIconGlyph(const AValue: WideString);
begin
  RequireSettingsCard.Icon.Glyph := AValue;
end;

procedure TCWSSettingsCard.SetIconFontFamily(const AValue: WideString);
begin
  RequireSettingsCard.Icon.FontFamily := AValue;
end;

procedure TCWSSettingsCard.SetContentAlignment(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXSettingsContentAlignment))) or
     (AValue > Ord(High(TCWSFMXSettingsContentAlignment))) then
    raise Exception.Create(
      'Invalid settings card content alignment.');

  RequireSettingsCard.ContentAlignment :=TCWSFMXSettingsContentAlignment(AValue);
end;

procedure TCWSSettingsCard.SetIsClickEnabled(AValue: Boolean);
begin
  RequireSettingsCard.IsClickEnabled := AValue;
end;

procedure TCWSSettingsCard.SetActionIconVisible(AValue: Boolean);
begin
  RequireSettingsCard.IsActionIconVisible := AValue;
end;

procedure TCWSSettingsCard.SetTabStop(AValue: Boolean);
begin
  RequireSettingsCard.TabStop := AValue;
end;

procedure TCWSSettingsCard.SetOnClick(ACallback: NativeInt);
begin
  FOnClickCallback := ACallback;
  ApplyOnClick;
end;

procedure TCWSSettingsCard.SetAutoSize(AValue: Boolean);
begin
  RequireSettingsCard.AutoSize := AValue;
end;

procedure TCWSSettingsCard.SetTextColor(AValue: Cardinal);
begin
  RequireSettingsCard.TextColor := TAlphaColor(AValue);
end;

function TCWSSettingsCard.GetDesiredHeight: Single;
begin
  Result := RequireSettingsCard.DesiredHeight;
end;

procedure TCWSSettingsCard.SetEnabled(AValue: Boolean);
begin
  RequireSettingsCard.Enabled := AValue;
end;

procedure TCWSSettingsCard.SetVisible(AValue: Boolean);
begin
  RequireSettingsCard.Visible := AValue;
end;

procedure TCWSSettingsCard.AssignIcon(AIcon: TCWSFMXIcon);
begin
  if AIcon = nil then
    RequireSettingsCard.Icon.Clear
  else
    RequireSettingsCard.Icon.Assign(AIcon);
end;

procedure AssignIconToSettingsCard(
  const ACard: ICWSSettingsCard;
  AIcon: TCWSFMXIcon);
var
  SettingsCardAccess: ICWSSettingsCardIconAccess;
begin
  if ACard = nil then
    raise Exception.Create('A settings card is required to apply the icon.');

  if not Supports(ACard, ICWSSettingsCardIconAccess, SettingsCardAccess) then
    raise Exception.Create(
      'The target does not support CWStudio settings card icons.');

  SettingsCardAccess.AssignIcon(AIcon);
end;

function InitCWSSettingsCard: ICWSSettingsCard;
begin
  Result := TCWSSettingsCard.Create;
end;

exports
  InitCWSSettingsCard;

end.
