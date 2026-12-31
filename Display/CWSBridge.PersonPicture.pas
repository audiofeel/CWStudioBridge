unit CWSBridge.PersonPicture;

interface

uses
  System.Classes, System.Messaging,
  CWSFMX.WinUI.PersonPicture;

type
  ICWSPersonPicture = interface(IUnknown)
    ['{F31C8A72-5D94-4B60-AE27-8C1D5F903B46}']
    procedure CreatePersonPicture(AParent: NativeInt); stdcall;
    procedure DestroyPersonPicture; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetDisplayName(const AValue: WideString); stdcall;
    procedure SetInitials(const AValue: WideString); stdcall;
    procedure SetIsGroup(AValue: Boolean); stdcall;
    procedure SetProfilePictureFile(const AFileName: WideString); stdcall;
    procedure SetBadgeNumber(AValue: Integer); stdcall;
    procedure SetBadgeGlyph(const AValue: WideString); stdcall;
    procedure SetBadgeGlyphOffsetX(AValue: Single); stdcall;
    procedure SetBadgeGlyphOffsetY(AValue: Single); stdcall;
    procedure SetBadgeImageFile(const AFileName: WideString); stdcall;
    function GetHasBadge: Boolean; stdcall;
    function GetBadgeDisplayText: WideString; stdcall;
    procedure SetShape(AValue: Integer); stdcall;
    procedure SetCornerRadius(AValue: Single); stdcall;
    procedure SetFillColor(AValue: Cardinal); stdcall;
    procedure SetBorderColor(AValue: Cardinal); stdcall;
    procedure SetForegroundColor(AValue: Cardinal); stdcall;
    function GetKind: Integer; stdcall;
    function GetActualInitials: WideString; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSPersonPicture = class;

  TCWSPersonPictureOwner = class(TComponent)
  private
    FWrapper: TCWSPersonPicture;
  public
    destructor Destroy; override;
  end;

  TCWSPersonPicture = class(TInterfacedObject, ICWSPersonPicture)
  private
    FPersonPicture: TCWSFMXPersonPicture;
    FOwner: TCWSPersonPictureOwner;
    FFileName: string;
    FBadgeFileName: string;
    FDeviceRestoredId: TMessageSubscriptionId;
    FDeviceRestoredSubscribed: Boolean;

    function RequirePersonPicture: TCWSFMXPersonPicture;
    procedure LoadProfilePictureFile(const AFileName: string;
      AStoreFileName: Boolean);
    procedure LoadBadgeImageFile(const AFileName: string;
      AStoreFileName: Boolean);
    procedure SubscribeToDeviceRestored;
    procedure UnsubscribeFromDeviceRestored;
    procedure DeviceRestoredHandler(const Sender: TObject; const M: TMessage);
    procedure PersonPictureDestroyedByOwner;
  public
    destructor Destroy; override;

    procedure CreatePersonPicture(AParent: NativeInt); stdcall;
    procedure DestroyPersonPicture; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetDisplayName(const AValue: WideString); stdcall;
    procedure SetInitials(const AValue: WideString); stdcall;
    procedure SetIsGroup(AValue: Boolean); stdcall;
    procedure SetProfilePictureFile(const AFileName: WideString); stdcall;
    procedure SetBadgeNumber(AValue: Integer); stdcall;
    procedure SetBadgeGlyph(const AValue: WideString); stdcall;
    procedure SetBadgeGlyphOffsetX(AValue: Single); stdcall;
    procedure SetBadgeGlyphOffsetY(AValue: Single); stdcall;
    procedure SetBadgeImageFile(const AFileName: WideString); stdcall;
    function GetHasBadge: Boolean; stdcall;
    function GetBadgeDisplayText: WideString; stdcall;
    procedure SetShape(AValue: Integer); stdcall;
    procedure SetCornerRadius(AValue: Single); stdcall;
    procedure SetFillColor(AValue: Cardinal); stdcall;
    procedure SetBorderColor(AValue: Cardinal); stdcall;
    procedure SetForegroundColor(AValue: Cardinal); stdcall;
    function GetKind: Integer; stdcall;
    function GetActualInitials: WideString; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSPersonPicture: ICWSPersonPicture; stdcall;

implementation

uses
  System.UITypes, System.Types, System.SysUtils,
  FMX.Graphics, FMX.Types,
  CWSFMX.WinUI.Graphics;

destructor TCWSPersonPictureOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.PersonPictureDestroyedByOwner;
    FWrapper := nil;
  end;

  inherited;
end;

function TCWSPersonPicture.RequirePersonPicture: TCWSFMXPersonPicture;
begin
  if FPersonPicture = nil then
    raise Exception.Create('CWStudio person picture has not been created.');

  Result := FPersonPicture;
end;

procedure TCWSPersonPicture.LoadProfilePictureFile(const AFileName: string;
  AStoreFileName: Boolean);
var
  P: TCWSFMXPersonPicture;
  Bitmap: TBitmap;
begin
  if AFileName = '' then
    raise Exception.Create('Person picture file name is empty.');

  if not FileExists(AFileName) then
    raise Exception.CreateFmt('Person picture file not found: %s', [AFileName]);

  P := RequirePersonPicture;
  Bitmap := TBitmap.Create;
  try
    Bitmap.LoadFromFile(AFileName);
    if Bitmap.IsEmpty then
      raise Exception.CreateFmt('Unable to load person picture file: %s',
        [AFileName]);

    P.ProfilePicture.Assign(Bitmap);

    if AStoreFileName then
      FFileName := AFileName;
  finally
    Bitmap.Free;
  end;
end;

procedure TCWSPersonPicture.LoadBadgeImageFile(const AFileName: string;
  AStoreFileName: Boolean);
var
  P: TCWSFMXPersonPicture;
  Bitmap: TBitmap;
begin
  if AFileName = '' then
    raise Exception.Create('Person picture badge image file name is empty.');

  if not FileExists(AFileName) then
    raise Exception.CreateFmt('Person picture badge image file not found: %s',
      [AFileName]);

  P := RequirePersonPicture;
  Bitmap := TBitmap.Create;
  try
    Bitmap.LoadFromFile(AFileName);
    if Bitmap.IsEmpty then
      raise Exception.CreateFmt('Unable to load person picture badge image file: %s',
        [AFileName]);

    P.BadgeImage.Assign(Bitmap);

    if AStoreFileName then
      FBadgeFileName := AFileName;
  finally
    Bitmap.Free;
  end;
end;

procedure TCWSPersonPicture.SubscribeToDeviceRestored;
begin
  if FDeviceRestoredSubscribed then
    Exit;

  FDeviceRestoredId := TMessageManager.DefaultManager.SubscribeToMessage
    (TCWSFMXDeviceRestoredMessage, DeviceRestoredHandler);
  FDeviceRestoredSubscribed := True;
end;

procedure TCWSPersonPicture.UnsubscribeFromDeviceRestored;
begin
  if not FDeviceRestoredSubscribed then
    Exit;

  TMessageManager.DefaultManager.Unsubscribe(TCWSFMXDeviceRestoredMessage,
    FDeviceRestoredId);
  FDeviceRestoredSubscribed := False;
end;

procedure TCWSPersonPicture.DeviceRestoredHandler(const Sender: TObject;
  const M: TMessage);
begin
  if FPersonPicture = nil then
    Exit;

  if FFileName <> '' then
  begin
    try
      LoadProfilePictureFile(FFileName, False);
    except
      FPersonPicture.ProfilePicture.SetSize(0, 0);
    end;
  end;

  if FBadgeFileName <> '' then
  begin
    try
      LoadBadgeImageFile(FBadgeFileName, False);
    except
      FPersonPicture.BadgeImage.SetSize(0, 0);
    end;
  end;
end;

procedure TCWSPersonPicture.PersonPictureDestroyedByOwner;
begin
  UnsubscribeFromDeviceRestored;
  FPersonPicture := nil;
  FOwner := nil;
  FFileName := '';
  FBadgeFileName := '';
end;

procedure TCWSPersonPicture.CreatePersonPicture(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FPersonPicture <> nil then
    raise Exception.Create('CWStudio person picture has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSPersonPictureOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FPersonPicture := TCWSFMXPersonPicture.Create(TComponent(ParentObject));
    FPersonPicture.Parent := ParentObject;
    SubscribeToDeviceRestored;
  except
    UnsubscribeFromDeviceRestored;

    if FPersonPicture <> nil then
    begin
      FPersonPicture.Free;
      FPersonPicture := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSPersonPicture.DestroyPersonPicture;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  UnsubscribeFromDeviceRestored;

  if FPersonPicture <> nil then
  begin
    FPersonPicture.Free;
    FPersonPicture := nil;
  end;

  FFileName := '';
  FBadgeFileName := '';
  FreeAndNil(FOwner);
end;

destructor TCWSPersonPicture.Destroy;
begin
  DestroyPersonPicture;
  inherited;
end;

procedure TCWSPersonPicture.SetPosition(X, Y: Single);
begin
  RequirePersonPicture.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSPersonPicture.SetSize(AWidth, AHeight: Single);
var
  P: TCWSFMXPersonPicture;
begin
  P := RequirePersonPicture;
  P.Width := AWidth;
  P.Height := AHeight;
end;

procedure TCWSPersonPicture.SetBounds(X, Y, AWidth, AHeight: Single);
var
  P: TCWSFMXPersonPicture;
begin
  P := RequirePersonPicture;
  P.Position.Point := TPointF.Create(X, Y);
  P.Width := AWidth;
  P.Height := AHeight;
end;

procedure TCWSPersonPicture.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or (AValue > Ord(High(TAlignLayout)))
  then
    raise Exception.Create('Invalid person picture alignment.');

  RequirePersonPicture.Align := TAlignLayout(AValue);
end;

procedure TCWSPersonPicture.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid person picture anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequirePersonPicture.Anchors := Anchors;
end;

procedure TCWSPersonPicture.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  P: TCWSFMXPersonPicture;
begin
  P := RequirePersonPicture;
  P.Margins.Left := ALeft;
  P.Margins.Top := ATop;
  P.Margins.Right := ARight;
  P.Margins.Bottom := ABottom;
end;

procedure TCWSPersonPicture.SetDisplayName(const AValue: WideString);
begin
  RequirePersonPicture.DisplayName := AValue;
end;

procedure TCWSPersonPicture.SetInitials(const AValue: WideString);
begin
  RequirePersonPicture.Initials := AValue;
end;

procedure TCWSPersonPicture.SetIsGroup(AValue: Boolean);
begin
  RequirePersonPicture.IsGroup := AValue;
end;

procedure TCWSPersonPicture.SetProfilePictureFile(const AFileName: WideString);
var
  P: TCWSFMXPersonPicture;
begin
  P := RequirePersonPicture;
  P.ProfilePicture.SetSize(0, 0);
  FFileName := '';

  if AFileName = '' then
    Exit;

  LoadProfilePictureFile(AFileName, True);
end;

procedure TCWSPersonPicture.SetBadgeNumber(AValue: Integer);
begin
  RequirePersonPicture.BadgeNumber := AValue;
end;

procedure TCWSPersonPicture.SetBadgeGlyph(const AValue: WideString);
begin
  RequirePersonPicture.BadgeGlyph := AValue;
end;

procedure TCWSPersonPicture.SetBadgeGlyphOffsetX(AValue: Single);
begin
  RequirePersonPicture.BadgeGlyphOffsetX := AValue;
end;

procedure TCWSPersonPicture.SetBadgeGlyphOffsetY(AValue: Single);
begin
  RequirePersonPicture.BadgeGlyphOffsetY := AValue;
end;

procedure TCWSPersonPicture.SetBadgeImageFile(const AFileName: WideString);
var
  P: TCWSFMXPersonPicture;
begin
  P := RequirePersonPicture;
  P.BadgeImage.SetSize(0, 0);
  FBadgeFileName := '';

  if AFileName = '' then
    Exit;

  LoadBadgeImageFile(AFileName, True);
end;

function TCWSPersonPicture.GetHasBadge: Boolean;
begin
  Result := RequirePersonPicture.HasBadge;
end;

function TCWSPersonPicture.GetBadgeDisplayText: WideString;
begin
  Result := RequirePersonPicture.BadgeDisplayText;
end;

procedure TCWSPersonPicture.SetShape(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXPersonPictureShape))) or
    (AValue > Ord(High(TCWSFMXPersonPictureShape))) then
    raise Exception.Create('Invalid person picture shape.');

  RequirePersonPicture.Shape := TCWSFMXPersonPictureShape(AValue);
end;

procedure TCWSPersonPicture.SetCornerRadius(AValue: Single);
begin
  RequirePersonPicture.CornerRadius := AValue;
end;

procedure TCWSPersonPicture.SetFillColor(AValue: Cardinal);
begin
  RequirePersonPicture.FillColor := TAlphaColor(AValue);
end;

procedure TCWSPersonPicture.SetBorderColor(AValue: Cardinal);
begin
  RequirePersonPicture.BorderColor := TAlphaColor(AValue);
end;

procedure TCWSPersonPicture.SetForegroundColor(AValue: Cardinal);
begin
  RequirePersonPicture.ForegroundColor := TAlphaColor(AValue);
end;

function TCWSPersonPicture.GetKind: Integer;
begin
  Result := Ord(RequirePersonPicture.Kind);
end;

function TCWSPersonPicture.GetActualInitials: WideString;
begin
  Result := RequirePersonPicture.ActualInitials;
end;

procedure TCWSPersonPicture.SetEnabled(AValue: Boolean);
begin
  RequirePersonPicture.Enabled := AValue;
end;

procedure TCWSPersonPicture.SetVisible(AValue: Boolean);
begin
  RequirePersonPicture.Visible := AValue;
end;

function InitCWSPersonPicture: ICWSPersonPicture;
begin
  Result := TCWSPersonPicture.Create;
end;

exports
  InitCWSPersonPicture;

end.
