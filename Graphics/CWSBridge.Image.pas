unit CWSBridge.Image;

interface

uses
  System.Classes, System.Messaging,
  FMX.Objects;

type
  ICWSImage = interface(IUnknown)
    ['{A9D6C3F1-72B8-4E05-9C41-6F2D8A7B305E}']
    procedure CreateImage(AParent: NativeInt); stdcall;
    procedure DestroyImage; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure LoadFromFile(const AFileName: WideString); stdcall;
    procedure ClearImage; stdcall;
    procedure SetWrapMode(AValue: Integer); stdcall;
    procedure SetOpacity(AValue: Single); stdcall;
    procedure SetHitTest(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    function GetHandle: NativeInt; stdcall;
  end;

  TCWSImage = class;

  TCWSImageOwner = class(TComponent)
  private
    FWrapper: TCWSImage;
  public
    destructor Destroy; override;
  end;

  TCWSImage = class(TInterfacedObject, ICWSImage)
  private
    FImage: TImage;
    FOwner: TCWSImageOwner;
    FFileName: string;
    FDeviceRestoredId: TMessageSubscriptionId;
    FDeviceRestoredSubscribed: Boolean;

    function RequireImage: TImage;
    procedure LoadBitmapFile(const AFileName: string; AStoreFileName: Boolean);
    procedure SubscribeToDeviceRestored;
    procedure UnsubscribeFromDeviceRestored;
    procedure DeviceRestoredHandler(const Sender: TObject; const M: TMessage);
    procedure ImageDestroyedByOwner;
  public
    destructor Destroy; override;

    procedure CreateImage(AParent: NativeInt); stdcall;
    procedure DestroyImage; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure LoadFromFile(const AFileName: WideString); stdcall;
    procedure ClearImage; stdcall;
    procedure SetWrapMode(AValue: Integer); stdcall;
    procedure SetOpacity(AValue: Single); stdcall;
    procedure SetHitTest(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    function GetHandle: NativeInt; stdcall;
  end;

function InitCWSImage: ICWSImage; stdcall;

implementation

uses
  System.SysUtils, System.Types, System.UITypes,
  FMX.Graphics, FMX.Types,
  CWSFMX.WinUI.Graphics;

destructor TCWSImageOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.ImageDestroyedByOwner;
    FWrapper := nil;
  end;

  inherited;
end;

function TCWSImage.RequireImage: TImage;
begin
  if FImage = nil then
    raise Exception.Create('CWStudio image has not been created.');

  Result := FImage;
end;

procedure TCWSImage.LoadBitmapFile(const AFileName: string;
  AStoreFileName: Boolean);
var
  Image: TImage;
  Bitmap: TBitmap;
begin
  if AFileName = '' then
    raise Exception.Create('Image file name is empty.');

  if not FileExists(AFileName) then
    raise Exception.CreateFmt('Image file not found: %s', [AFileName]);

  Image := RequireImage;
  Bitmap := TBitmap.Create;
  try
    Bitmap.LoadFromFile(AFileName);
    if Bitmap.IsEmpty then
      raise Exception.CreateFmt('Unable to load image file: %s', [AFileName]);

    Image.Bitmap.Assign(Bitmap);

    if AStoreFileName then
      FFileName := AFileName;
  finally
    Bitmap.Free;
  end;
end;

procedure TCWSImage.SubscribeToDeviceRestored;
begin
  if FDeviceRestoredSubscribed then
    Exit;

  FDeviceRestoredId := TMessageManager.DefaultManager.SubscribeToMessage
    (TCWSFMXDeviceRestoredMessage, DeviceRestoredHandler);
  FDeviceRestoredSubscribed := True;
end;

procedure TCWSImage.UnsubscribeFromDeviceRestored;
begin
  if not FDeviceRestoredSubscribed then
    Exit;

  TMessageManager.DefaultManager.Unsubscribe(TCWSFMXDeviceRestoredMessage,
    FDeviceRestoredId);
  FDeviceRestoredSubscribed := False;
end;

procedure TCWSImage.DeviceRestoredHandler(const Sender: TObject;
  const M: TMessage);
begin
  if (FImage = nil) or (FFileName = '') then
    Exit;

  try
    LoadBitmapFile(FFileName, False);
  except
    FImage.Bitmap.SetSize(0, 0);
  end;
end;

procedure TCWSImage.ImageDestroyedByOwner;
begin
  UnsubscribeFromDeviceRestored;
  FImage := nil;
  FOwner := nil;
  FFileName := '';
end;

procedure TCWSImage.CreateImage(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FImage <> nil then
    raise Exception.Create('CWStudio image has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSImageOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FImage := TImage.Create(TComponent(ParentObject));
    FImage.Parent := ParentObject;
    FImage.WrapMode := TImageWrapMode.Fit;
    FImage.HitTest := False;
    SubscribeToDeviceRestored;
  except
    UnsubscribeFromDeviceRestored;

    if FImage <> nil then
    begin
      FImage.Free;
      FImage := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSImage.DestroyImage;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  UnsubscribeFromDeviceRestored;

  if FImage <> nil then
  begin
    FImage.Free;
    FImage := nil;
  end;

  FFileName := '';
  FreeAndNil(FOwner);
end;

destructor TCWSImage.Destroy;
begin
  DestroyImage;
  inherited;
end;

procedure TCWSImage.SetPosition(X, Y: Single);
begin
  RequireImage.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSImage.SetBounds(X, Y, AWidth, AHeight: Single);
var
  Image: TImage;
begin
  Image := RequireImage;
  Image.Position.Point := TPointF.Create(X, Y);
  Image.Width := AWidth;
  Image.Height := AHeight;
end;

procedure TCWSImage.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid image alignment.');

  RequireImage.Align := TAlignLayout(AValue);
end;

procedure TCWSImage.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid image anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireImage.Anchors := Anchors;
end;

procedure TCWSImage.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  Image: TImage;
begin
  Image := RequireImage;
  Image.Margins.Left := ALeft;
  Image.Margins.Top := ATop;
  Image.Margins.Right := ARight;
  Image.Margins.Bottom := ABottom;
end;

procedure TCWSImage.LoadFromFile(const AFileName: WideString);
begin
  LoadBitmapFile(AFileName, True);
end;

procedure TCWSImage.ClearImage;
begin
  RequireImage.Bitmap.SetSize(0, 0);
  FFileName := '';
end;

procedure TCWSImage.SetWrapMode(AValue: Integer);
begin
  if (AValue < Ord(Low(TImageWrapMode))) or (AValue > Ord(High(TImageWrapMode)))
  then
    raise Exception.Create('Invalid image wrap mode.');

  RequireImage.WrapMode := TImageWrapMode(AValue);
end;

procedure TCWSImage.SetOpacity(AValue: Single);
begin
  if (AValue < 0) or (AValue > 1) then
    raise Exception.Create('Image opacity must be between 0 and 1.');

  RequireImage.Opacity := AValue;
end;

procedure TCWSImage.SetHitTest(AValue: Boolean);
begin
  RequireImage.HitTest := AValue;
end;

procedure TCWSImage.SetVisible(AValue: Boolean);
begin
  RequireImage.Visible := AValue;
end;

function TCWSImage.GetHandle: NativeInt;
begin
  Result := NativeInt(Pointer(RequireImage));
end;

function InitCWSImage: ICWSImage;
begin
  Result := TCWSImage.Create;
end;

exports
  InitCWSImage;

end.
