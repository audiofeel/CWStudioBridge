unit CWSBridge.HeroImage;

interface

uses
  System.Classes, System.Messaging, System.Types,
  FMX.Controls, FMX.Graphics, FMX.Surfaces,
  CWSFMX.WinUI.Theme;

type
  ICWSHeroImage = interface(IUnknown)
    ['{D54A21F8-7C36-4B91-AE50-2F8C6D13B740}']
    procedure CreateHeroImage(AParent: NativeInt); stdcall;
    procedure DestroyHeroImage; stdcall;
    function GetHandle: NativeInt; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure LoadFromFile(const AFileName: WideString); stdcall;
    procedure LoadThemeFiles(const ALightFile, ADarkFile: WideString); stdcall;
    procedure SetFadeHeight(AValue: Single); stdcall;
    procedure SetCropAnchor(AValue: Single); stdcall;
    procedure SetOpacity(AValue: Single); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSHeroImage = class;

  TCWSHeroImageOwner = class(TComponent)
  private
    FWrapper: TCWSHeroImage;
  public
    destructor Destroy; override;
  end;

  TCWSFMXHeroImageView = class(TControl, ICWSFMXPaletteClient)
  private
    FBitmap: TBitmap;
    FLightFile: string;
    FDarkFile: string;
    FCurrentFile: string;
    FFadeHeight: Single;
    FCropAnchor: Single;
    FDeviceRestoredId: TMessageSubscriptionId;
    FDeviceRestoredSubscribed: Boolean;

    procedure DeviceRestoredHandler(const Sender: TObject; const M: TMessage);
    procedure LoadBitmapFile(const AFileName: string);
    procedure FadeOut(const ASurface: TBitmapSurface);
    function CurrentThemeFile: string;
    function SourceRect(const ARect: TRectF): TRectF;
  protected
    procedure Paint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    procedure LoadFromFile(const AFileName: string);
    procedure LoadThemeFiles(const ALightFile, ADarkFile: string);
    procedure SetFadeHeight(AValue: Single);
    procedure SetCropAnchor(AValue: Single);

    procedure PaletteChanged;
  end;

  TCWSHeroImage = class(TInterfacedObject, ICWSHeroImage)
  private
    FHero: TCWSFMXHeroImageView;
    FOwner: TCWSHeroImageOwner;

    function RequireHero: TCWSFMXHeroImageView;
    procedure HeroDestroyedByOwner;
  public
    destructor Destroy; override;

    procedure CreateHeroImage(AParent: NativeInt); stdcall;
    procedure DestroyHeroImage; stdcall;
    function GetHandle: NativeInt; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure LoadFromFile(const AFileName: WideString); stdcall;
    procedure LoadThemeFiles(const ALightFile, ADarkFile: WideString); stdcall;
    procedure SetFadeHeight(AValue: Single); stdcall;
    procedure SetCropAnchor(AValue: Single); stdcall;
    procedure SetOpacity(AValue: Single); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSHeroImage: ICWSHeroImage; stdcall;

implementation

uses
  System.SysUtils, System.Math, System.UITypes,
  FMX.Types,
  CWSFMX.WinUI.Graphics;

const
  PixelsPerDp = 2;
  DefaultFadeHeight = 40;
  DefaultCropAnchor = 0.7;

destructor TCWSHeroImageOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.HeroDestroyedByOwner;
    FWrapper := nil;
  end;

  inherited;
end;

constructor TCWSFMXHeroImageView.Create(AOwner: TComponent);
begin
  inherited;
  FBitmap := TBitmap.Create;
  FFadeHeight := DefaultFadeHeight;
  FCropAnchor := DefaultCropAnchor;
  HitTest := False;

  FDeviceRestoredId := TMessageManager.DefaultManager.SubscribeToMessage
    (TCWSFMXDeviceRestoredMessage, DeviceRestoredHandler);
  FDeviceRestoredSubscribed := True;
end;

destructor TCWSFMXHeroImageView.Destroy;
begin
  if FDeviceRestoredSubscribed then
  begin
    TMessageManager.DefaultManager.Unsubscribe(TCWSFMXDeviceRestoredMessage,
      FDeviceRestoredId);
    FDeviceRestoredSubscribed := False;
  end;

  FBitmap.Free;
  inherited;
end;

procedure TCWSFMXHeroImageView.DeviceRestoredHandler(const Sender: TObject;
  const M: TMessage);
begin
  if FCurrentFile = '' then
    Exit;

  try
    LoadBitmapFile(FCurrentFile);
  except
    FBitmap.SetSize(0, 0);
    Repaint;
  end;
end;

procedure TCWSFMXHeroImageView.LoadBitmapFile(const AFileName: string);
var
  Stream: TFileStream;
  Surface: TBitmapSurface;
begin
  if AFileName = '' then
    raise Exception.Create('Hero image file name is empty.');

  if not FileExists(AFileName) then
    raise Exception.CreateFmt('Hero image file not found: %s', [AFileName]);

  Surface := TBitmapSurface.Create;
  try
    Stream := TFileStream.Create(AFileName, fmOpenRead or fmShareDenyWrite);
    try
      if not TBitmapCodecManager.LoadFromStream(Stream, Surface) then
        raise Exception.CreateFmt('Unable to decode hero image: %s',
          [AFileName]);
    finally
      Stream.Free;
    end;

    if (Surface.Width <= 0) or (Surface.Height <= 0) then
      raise Exception.CreateFmt('Hero image is empty: %s', [AFileName]);

    FadeOut(Surface);
    FBitmap.Assign(Surface);
    FCurrentFile := AFileName;
    Repaint;
  finally
    Surface.Free;
  end;
end;

procedure TCWSFMXHeroImageView.FadeOut(const ASurface: TBitmapSurface);
var
  X, Y, Rows, Alpha: Integer;
  P: PByte;
begin
  if (FFadeHeight <= 0) or (ASurface.Height <= 0) then
    Exit;

  if FFadeHeight >= ASurface.Height / PixelsPerDp then
    Rows := ASurface.Height
  else
    Rows := Round(FFadeHeight * PixelsPerDp);

  if Rows <= 0 then
    Exit;

  for Y := ASurface.Height - Rows to ASurface.Height - 1 do
  begin
    Alpha := Round((ASurface.Height - Y - 0.5) / Rows * 255);
    P := ASurface.Scanline[Y];

    for X := 0 to ASurface.Width * 4 - 1 do
    begin
      P^ := P^ * Alpha div 255;
      Inc(P);
    end;
  end;
end;

function TCWSFMXHeroImageView.CurrentThemeFile: string;
begin
  if FindPalette(Self).IsDark then
    Result := FDarkFile
  else
    Result := FLightFile;

  if Result = '' then
  begin
    if FLightFile <> '' then
      Result := FLightFile
    else
      Result := FDarkFile;
  end;
end;

procedure TCWSFMXHeroImageView.LoadFromFile(const AFileName: string);
begin
  LoadBitmapFile(AFileName);
  FLightFile := AFileName;
  FDarkFile := AFileName;
end;

procedure TCWSFMXHeroImageView.LoadThemeFiles(const ALightFile,
  ADarkFile: string);
var
  LightFile, DarkFile, ActiveFile: string;
begin
  LightFile := ALightFile;
  DarkFile := ADarkFile;

  if (LightFile = '') and (DarkFile = '') then
    raise Exception.Create('At least one hero image file must be specified.');

  if LightFile = '' then
    LightFile := DarkFile;
  if DarkFile = '' then
    DarkFile := LightFile;

  if not FileExists(LightFile) then
    raise Exception.CreateFmt('Light hero image file not found: %s',
      [LightFile]);

  if not FileExists(DarkFile) then
    raise Exception.CreateFmt('Dark hero image file not found: %s', [DarkFile]);

  if FindPalette(Self).IsDark then
    ActiveFile := DarkFile
  else
    ActiveFile := LightFile;

  LoadBitmapFile(ActiveFile);
  FLightFile := LightFile;
  FDarkFile := DarkFile;
end;

procedure TCWSFMXHeroImageView.SetFadeHeight(AValue: Single);
var
  PreviousValue: Single;
  FileName: string;
begin
  if AValue < 0 then
    raise Exception.Create('Hero image fade height cannot be negative.');

  if SameValue(FFadeHeight, AValue) then
    Exit;

  PreviousValue := FFadeHeight;
  FFadeHeight := AValue;
  FileName := FCurrentFile;

  if FileName <> '' then
    try
      LoadBitmapFile(FileName);
    except
      FFadeHeight := PreviousValue;
      raise;
    end;
end;

procedure TCWSFMXHeroImageView.SetCropAnchor(AValue: Single);
begin
  if (AValue < 0) or (AValue > 1) then
    raise Exception.Create('Hero image crop anchor must be between 0 and 1.');

  if SameValue(FCropAnchor, AValue) then
    Exit;

  FCropAnchor := AValue;
  Repaint;
end;

function TCWSFMXHeroImageView.SourceRect(const ARect: TRectF): TRectF;
var
  Scale, SourceWidth, SourceHeight, Left, Top: Single;
begin
  Result := TRectF.Create(0, 0, 0, 0);

  if (FBitmap.IsEmpty) or (ARect.Width <= 0) or (ARect.Height <= 0) then
    Exit;

  Scale := Min(PixelsPerDp, Min(FBitmap.Width / ARect.Width,
    FBitmap.Height / ARect.Height));

  if Scale <= 0 then
    Exit;

  SourceWidth := ARect.Width * Scale;
  SourceHeight := ARect.Height * Scale;
  Left := (FBitmap.Width - SourceWidth) * FCropAnchor;
  Top := FBitmap.Height - SourceHeight;

  Result := TRectF.Create(Left, Top, Left + SourceWidth, Top + SourceHeight);
end;

procedure TCWSFMXHeroImageView.Paint;
var
  DestRect: TRectF;
  SrcRect: TRectF;
begin
  inherited;

  if FBitmap.IsEmpty or (Width <= 0) or (Height <= 0) then
    Exit;

  DestRect := TRectF.Create(0, 0, Width, Height);
  SrcRect := SourceRect(DestRect);

  if (SrcRect.Width > 0) and (SrcRect.Height > 0) then
    Canvas.DrawBitmap(FBitmap, SrcRect, DestRect, AbsoluteOpacity);
end;

procedure TCWSFMXHeroImageView.PaletteChanged;
var
  FileName: string;
begin
  if (FLightFile = '') and (FDarkFile = '') then
    Exit;

  FileName := CurrentThemeFile;
  if SameText(FileName, FCurrentFile) then
    Exit;

  try
    LoadBitmapFile(FileName);
  except
    // TO DO
  end;
end;

function TCWSHeroImage.RequireHero: TCWSFMXHeroImageView;
begin
  if FHero = nil then
    raise Exception.Create('CWStudio hero image has not been created.');

  Result := FHero;
end;

procedure TCWSHeroImage.HeroDestroyedByOwner;
begin
  if FHero <> nil then
  begin
    FHero := nil;
    FOwner := nil;
  end;
end;

procedure TCWSHeroImage.CreateHeroImage(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FHero <> nil then
    raise Exception.Create('CWStudio hero image has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSHeroImageOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FHero := TCWSFMXHeroImageView.Create(TComponent(ParentObject));
    FHero.Parent := ParentObject;
  except
    if FHero <> nil then
    begin
      FHero.Free;
      FHero := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSHeroImage.DestroyHeroImage;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FHero <> nil then
  begin
    FHero.Free;
    FHero := nil;
  end;

  FreeAndNil(FOwner);
end;

destructor TCWSHeroImage.Destroy;
begin
  DestroyHeroImage;
  inherited;
end;

function TCWSHeroImage.GetHandle: NativeInt;
begin
  Result := NativeInt(Pointer(RequireHero));
end;

procedure TCWSHeroImage.SetPosition(X, Y: Single);
begin
  RequireHero.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSHeroImage.SetBounds(X, Y, AWidth, AHeight: Single);
begin
  RequireHero.Position.Point := TPointF.Create(X, Y);
  RequireHero.Width := AWidth;
  RequireHero.Height := AHeight;
end;

procedure TCWSHeroImage.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid hero image alignment.');

  RequireHero.Align := TAlignLayout(AValue);
end;

procedure TCWSHeroImage.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid hero image anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireHero.Anchors := Anchors;
end;

procedure TCWSHeroImage.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  H: TCWSFMXHeroImageView;
begin
  H := RequireHero;
  H.Margins.Left := ALeft;
  H.Margins.Top := ATop;
  H.Margins.Right := ARight;
  H.Margins.Bottom := ABottom;
end;

procedure TCWSHeroImage.LoadFromFile(const AFileName: WideString);
begin
  RequireHero.LoadFromFile(AFileName);
end;

procedure TCWSHeroImage.LoadThemeFiles(const ALightFile, ADarkFile: WideString);
begin
  RequireHero.LoadThemeFiles(ALightFile, ADarkFile);
end;

procedure TCWSHeroImage.SetFadeHeight(AValue: Single);
begin
  RequireHero.SetFadeHeight(AValue);
end;

procedure TCWSHeroImage.SetCropAnchor(AValue: Single);
begin
  RequireHero.SetCropAnchor(AValue);
end;

procedure TCWSHeroImage.SetOpacity(AValue: Single);
begin
  if (AValue < 0) or (AValue > 1) then
    raise Exception.Create('Hero image opacity must be between 0 and 1.');

  RequireHero.Opacity := AValue;
end;

procedure TCWSHeroImage.SetVisible(AValue: Boolean);
begin
  RequireHero.Visible := AValue;
end;

function InitCWSHeroImage: ICWSHeroImage;
begin
  Result := TCWSHeroImage.Create;
end;

exports
  InitCWSHeroImage;

end.
