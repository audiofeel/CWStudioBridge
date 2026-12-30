unit CWSBridge.InfoBadge;

interface

uses
  System.Classes,
  CWSFMX.WinUI.Icon, CWSFMX.WinUI.InfoBadge;

type
  ICWSInfoBadge = interface(IUnknown)
    ['{3F6B2D81-9A47-4C05-BE12-7D8A5F31C604}']
    procedure CreateInfoBadge(AParent: NativeInt); stdcall;
    procedure DestroyInfoBadge; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetValue(AValue: Integer); stdcall;
    function GetValue: Integer; stdcall;
    procedure SetMaxValue(AValue: Integer); stdcall;
    procedure SetStyle(AValue: Integer); stdcall;
    function GetStyle: Integer; stdcall;
    procedure SetShowStyleIcon(AValue: Boolean); stdcall;
    procedure SetCornerRadius(AValue: Single); stdcall;
    procedure SetFillColor(AColor: Cardinal); stdcall;
    procedure SetForegroundColor(AColor: Cardinal); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  ICWSInfoBadgeIconAccess = interface(IUnknown)
    ['{E77A4294-3433-4DB1-9823-8A7B8D249059}']
    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

  TCWSInfoBadge = class;

  TCWSInfoBadgeOwner = class(TComponent)
  private
    FWrapper: TCWSInfoBadge;
  public
    destructor Destroy; override;
  end;

  TCWSInfoBadge = class(TInterfacedObject, ICWSInfoBadge,
    ICWSInfoBadgeIconAccess)
  private
    FInfoBadge: TCWSFMXInfoBadge;
    FOwner: TCWSInfoBadgeOwner;

    function RequireInfoBadge: TCWSFMXInfoBadge;
  public
    destructor Destroy; override;

    procedure CreateInfoBadge(AParent: NativeInt); stdcall;
    procedure DestroyInfoBadge; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetValue(AValue: Integer); stdcall;
    function GetValue: Integer; stdcall;
    procedure SetMaxValue(AValue: Integer); stdcall;
    procedure SetStyle(AValue: Integer); stdcall;
    function GetStyle: Integer; stdcall;
    procedure SetShowStyleIcon(AValue: Boolean); stdcall;
    procedure SetCornerRadius(AValue: Single); stdcall;
    procedure SetFillColor(AColor: Cardinal); stdcall;
    procedure SetForegroundColor(AColor: Cardinal); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;

    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

procedure AssignIconToInfoBadge(const ABadge: ICWSInfoBadge;
  AIcon: TCWSFMXIcon);

function InitCWSInfoBadge: ICWSInfoBadge; stdcall;

implementation

uses
  System.UITypes, System.Types, System.SysUtils,
  FMX.Types;

destructor TCWSInfoBadgeOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FInfoBadge := nil;
    FWrapper.FOwner := nil;
  end;

  inherited;
end;

function TCWSInfoBadge.RequireInfoBadge: TCWSFMXInfoBadge;
begin
  if FInfoBadge = nil then
    raise Exception.Create('CWStudio info badge has not been created.');

  Result := FInfoBadge;
end;

procedure TCWSInfoBadge.CreateInfoBadge(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FInfoBadge <> nil then
    raise Exception.Create('CWStudio info badge has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSInfoBadgeOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FInfoBadge := TCWSFMXInfoBadge.Create(TComponent(ParentObject));
    FInfoBadge.Parent := ParentObject;
  except
    FreeAndNil(FInfoBadge);
    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSInfoBadge.DestroyInfoBadge;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  FreeAndNil(FInfoBadge);
  FreeAndNil(FOwner);
end;

destructor TCWSInfoBadge.Destroy;
begin
  DestroyInfoBadge;
  inherited;
end;

procedure TCWSInfoBadge.SetPosition(X, Y: Single);
begin
  RequireInfoBadge.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSInfoBadge.SetBounds(X, Y, AWidth, AHeight: Single);
var
  C: TCWSFMXInfoBadge;
begin
  C := RequireInfoBadge;
  C.Position.Point := TPointF.Create(X, Y);
  C.Width := AWidth;
  C.Height := AHeight;
end;

procedure TCWSInfoBadge.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid info badge alignment.');

  RequireInfoBadge.Align := TAlignLayout(AValue);
end;

procedure TCWSInfoBadge.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid info badge anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireInfoBadge.Anchors := Anchors;
end;

procedure TCWSInfoBadge.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  C: TCWSFMXInfoBadge;
begin
  C := RequireInfoBadge;
  C.Margins.Left := ALeft;
  C.Margins.Top := ATop;
  C.Margins.Right := ARight;
  C.Margins.Bottom := ABottom;
end;

procedure TCWSInfoBadge.SetAutoSize(AValue: Boolean);
begin
  RequireInfoBadge.AutoSize := AValue;
end;

procedure TCWSInfoBadge.SetValue(AValue: Integer);
begin
  RequireInfoBadge.Value := AValue;
end;

function TCWSInfoBadge.GetValue: Integer;
begin
  Result := RequireInfoBadge.Value;
end;

procedure TCWSInfoBadge.SetMaxValue(AValue: Integer);
begin
  RequireInfoBadge.MaxValue := AValue;
end;

procedure TCWSInfoBadge.SetStyle(AValue: Integer);
var
  C: TCWSFMXInfoBadge;
begin
  if (AValue < Ord(Low(TCWSFMXInfoBadgeStyle))) or
    (AValue > Ord(High(TCWSFMXInfoBadgeStyle))) then
    raise Exception.Create('Invalid info badge style.');

  C := RequireInfoBadge;
  C.Style := TCWSFMXInfoBadgeStyle(AValue);
end;

function TCWSInfoBadge.GetStyle: Integer;
begin
  Result := Ord(RequireInfoBadge.Style);
end;

procedure TCWSInfoBadge.SetShowStyleIcon(AValue: Boolean);
begin
  RequireInfoBadge.ShowStyleIcon := AValue;
end;

procedure TCWSInfoBadge.AssignIcon(AIcon: TCWSFMXIcon);
var
  Badge: TCWSFMXInfoBadge;
begin
  Badge := RequireInfoBadge;

  if AIcon = nil then
    Badge.Icon.Clear
  else
    Badge.Icon.Assign(AIcon);
end;

procedure AssignIconToInfoBadge(const ABadge: ICWSInfoBadge;
  AIcon: TCWSFMXIcon);
var
  BadgeAccess: ICWSInfoBadgeIconAccess;
begin
  if ABadge = nil then
    raise Exception.Create('A CWStudio info badge is required to apply the icon.');

  if not Supports(ABadge, ICWSInfoBadgeIconAccess, BadgeAccess) then
    raise Exception.Create
      ('The target does not support CWStudio info badge icons.');

  BadgeAccess.AssignIcon(AIcon);
end;

procedure TCWSInfoBadge.SetCornerRadius(AValue: Single);
begin
  RequireInfoBadge.CornerRadius := AValue;
end;

procedure TCWSInfoBadge.SetFillColor(AColor: Cardinal);
begin
  RequireInfoBadge.FillColor := TAlphaColor(AColor);
end;

procedure TCWSInfoBadge.SetForegroundColor(AColor: Cardinal);
begin
  RequireInfoBadge.ForegroundColor := TAlphaColor(AColor);
end;

procedure TCWSInfoBadge.SetEnabled(AValue: Boolean);
begin
  RequireInfoBadge.Enabled := AValue;
end;

procedure TCWSInfoBadge.SetVisible(AValue: Boolean);
begin
  RequireInfoBadge.Visible := AValue;
end;

function InitCWSInfoBadge: ICWSInfoBadge;
begin
  Result := TCWSInfoBadge.Create;
end;

exports
  InitCWSInfoBadge;

end.
