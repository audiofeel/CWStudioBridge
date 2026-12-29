unit CWSBridge.ColorPicker;

interface

uses
  System.Classes,
  CWSFMX.WinUI.ColorPicker;

type
  ICWSColorPicker = interface(IUnknown)
    ['{8E4B2D71-6C95-4FA3-B821-3D7E9A50C264}']
    procedure CreateColorPicker(AParent: NativeInt); stdcall;
    procedure DestroyColorPicker; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetColor(AValue: Cardinal); stdcall;
    function GetColor: Cardinal; stdcall;
    function GetColorHex: WideString; stdcall;
    procedure SetPreviousColor(AValue: Cardinal); stdcall;
    procedure SetColorSpectrumShape(AValue: Integer); stdcall;
    procedure SetColorModel(AValue: Integer); stdcall;
    procedure SetAlphaEnabled(AValue: Boolean); stdcall;
    procedure SetColorSliderVisible(AValue: Boolean); stdcall;
    procedure SetAlphaSliderVisible(AValue: Boolean); stdcall;
    procedure SetAlphaTextInputVisible(AValue: Boolean); stdcall;
    procedure SetColorChannelTextInputVisible(AValue: Boolean); stdcall;
    procedure SetHexInputVisible(AValue: Boolean); stdcall;
    procedure SetColorPreviewVisible(AValue: Boolean); stdcall;
    procedure SetMoreButtonVisible(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnColorChanged(ACallback: NativeInt); stdcall;
  end;

  TCWSColorPicker = class;

  TCWSColorPickerOwner = class(TComponent)
  private
    FWrapper: TCWSColorPicker;
  public
    destructor Destroy; override;
  end;

  TCWSColorPickerCallback = procedure; stdcall;

  TCWSColorPicker = class(TInterfacedObject, ICWSColorPicker)
  private
    FColorPicker: TCWSFMXColorPicker;
    FOwner: TCWSColorPickerOwner;
    FOnColorChangedCallback: NativeInt;

    function RequireColorPicker: TCWSFMXColorPicker;
    procedure ApplyOnColorChanged;
    procedure ColorPickerChanged(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateColorPicker(AParent: NativeInt); stdcall;
    procedure DestroyColorPicker; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetColor(AValue: Cardinal); stdcall;
    function GetColor: Cardinal; stdcall;
    function GetColorHex: WideString; stdcall;
    procedure SetPreviousColor(AValue: Cardinal); stdcall;
    procedure SetColorSpectrumShape(AValue: Integer); stdcall;
    procedure SetColorModel(AValue: Integer); stdcall;
    procedure SetAlphaEnabled(AValue: Boolean); stdcall;
    procedure SetColorSliderVisible(AValue: Boolean); stdcall;
    procedure SetAlphaSliderVisible(AValue: Boolean); stdcall;
    procedure SetAlphaTextInputVisible(AValue: Boolean); stdcall;
    procedure SetColorChannelTextInputVisible(AValue: Boolean); stdcall;
    procedure SetHexInputVisible(AValue: Boolean); stdcall;
    procedure SetColorPreviewVisible(AValue: Boolean); stdcall;
    procedure SetMoreButtonVisible(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnColorChanged(ACallback: NativeInt); stdcall;
  end;

function InitCWSColorPicker: ICWSColorPicker; stdcall;

implementation

uses
  System.UITypes, System.Types, System.SysUtils,
  FMX.Types;

destructor TCWSColorPickerOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FColorPicker := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnColorChangedCallback := 0;
  end;

  inherited;
end;

function TCWSColorPicker.RequireColorPicker: TCWSFMXColorPicker;
begin
  if FColorPicker = nil then
    raise Exception.Create('CWStudio color picker has not been created.');

  Result := FColorPicker;
end;

procedure TCWSColorPicker.ApplyOnColorChanged;
begin
  if FColorPicker = nil then
    Exit;

  if FOnColorChangedCallback = 0 then
    FColorPicker.OnColorChanged := nil
  else
    FColorPicker.OnColorChanged := ColorPickerChanged;
end;

procedure TCWSColorPicker.ColorPickerChanged(Sender: TObject);
var
  Callback: TCWSColorPickerCallback;
begin
  if FOnColorChangedCallback = 0 then
    Exit;

  Callback := TCWSColorPickerCallback(Pointer(FOnColorChangedCallback));
  Callback;
end;

procedure TCWSColorPicker.CreateColorPicker(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FColorPicker <> nil then
    raise Exception.Create('CWStudio color picker has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSColorPickerOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FColorPicker := TCWSFMXColorPicker.Create(TComponent(ParentObject));
    FColorPicker.Parent := ParentObject;
    ApplyOnColorChanged;
  except
    if FColorPicker <> nil then
    begin
      FColorPicker.OnColorChanged := nil;
      FColorPicker.Free;
      FColorPicker := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSColorPicker.DestroyColorPicker;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FColorPicker <> nil then
  begin
    FColorPicker.OnColorChanged := nil;
    FColorPicker.Free;
    FColorPicker := nil;
  end;

  FreeAndNil(FOwner);
  FOnColorChangedCallback := 0;
end;

destructor TCWSColorPicker.Destroy;
begin
  DestroyColorPicker;
  inherited;
end;

procedure TCWSColorPicker.SetPosition(X, Y: Single);
begin
  RequireColorPicker.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSColorPicker.SetBounds(X, Y, AWidth, AHeight: Single);
var
  C: TCWSFMXColorPicker;
begin
  C := RequireColorPicker;
  C.Position.Point := TPointF.Create(X, Y);
  C.Width := AWidth;
  C.Height := AHeight;
end;

procedure TCWSColorPicker.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid color picker alignment.');

  RequireColorPicker.Align := TAlignLayout(AValue);
end;

procedure TCWSColorPicker.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid color picker anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireColorPicker.Anchors := Anchors;
end;

procedure TCWSColorPicker.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  C: TCWSFMXColorPicker;
begin
  C := RequireColorPicker;
  C.Margins.Left := ALeft;
  C.Margins.Top := ATop;
  C.Margins.Right := ARight;
  C.Margins.Bottom := ABottom;
end;

procedure TCWSColorPicker.SetAutoSize(AValue: Boolean);
begin
  RequireColorPicker.AutoSize := AValue;
end;

procedure TCWSColorPicker.SetColor(AValue: Cardinal);
begin
  RequireColorPicker.Color := TAlphaColor(AValue);
end;

function TCWSColorPicker.GetColor: Cardinal;
begin
  Result := Cardinal(RequireColorPicker.Color);
end;

function TCWSColorPicker.GetColorHex: WideString;
begin
  Result := '#' + IntToHex(GetColor, 8);
end;

procedure TCWSColorPicker.SetPreviousColor(AValue: Cardinal);
begin
  RequireColorPicker.PreviousColor := TAlphaColor(AValue);
end;

procedure TCWSColorPicker.SetColorSpectrumShape(AValue: Integer);
var
  C: TCWSFMXColorPicker;
begin
  C := RequireColorPicker;
  case AValue of
    0:
      C.ColorSpectrumShape := cssBox;
    1:
      C.ColorSpectrumShape := cssRing;
  else
    raise Exception.Create('Invalid color spectrum shape.');
  end;
end;

procedure TCWSColorPicker.SetColorModel(AValue: Integer);
var
  C: TCWSFMXColorPicker;
begin
  C := RequireColorPicker;
  case AValue of
    0:
      C.ColorModel := ccmRGB;
    1:
      C.ColorModel := ccmHSV;
  else
    raise Exception.Create('Invalid color model.');
  end;
end;

procedure TCWSColorPicker.SetAlphaEnabled(AValue: Boolean);
begin
  RequireColorPicker.IsAlphaEnabled := AValue;
end;

procedure TCWSColorPicker.SetColorSliderVisible(AValue: Boolean);
begin
  RequireColorPicker.IsColorSliderVisible := AValue;
end;

procedure TCWSColorPicker.SetAlphaSliderVisible(AValue: Boolean);
begin
  RequireColorPicker.IsAlphaSliderVisible := AValue;
end;

procedure TCWSColorPicker.SetAlphaTextInputVisible(AValue: Boolean);
begin
  RequireColorPicker.IsAlphaTextInputVisible := AValue;
end;

procedure TCWSColorPicker.SetColorChannelTextInputVisible(AValue: Boolean);
begin
  RequireColorPicker.IsColorChannelTextInputVisible := AValue;
end;

procedure TCWSColorPicker.SetHexInputVisible(AValue: Boolean);
begin
  RequireColorPicker.IsHexInputVisible := AValue;
end;

procedure TCWSColorPicker.SetColorPreviewVisible(AValue: Boolean);
begin
  RequireColorPicker.IsColorPreviewVisible := AValue;
end;

procedure TCWSColorPicker.SetMoreButtonVisible(AValue: Boolean);
begin
  RequireColorPicker.IsMoreButtonVisible := AValue;
end;

procedure TCWSColorPicker.SetEnabled(AValue: Boolean);
begin
  RequireColorPicker.Enabled := AValue;
end;

procedure TCWSColorPicker.SetVisible(AValue: Boolean);
begin
  RequireColorPicker.Visible := AValue;
end;

procedure TCWSColorPicker.SetOnColorChanged(ACallback: NativeInt);
begin
  FOnColorChangedCallback := ACallback;
  ApplyOnColorChanged;
end;

function InitCWSColorPicker: ICWSColorPicker;
begin
  Result := TCWSColorPicker.Create;
end;

exports
  InitCWSColorPicker;

end.
