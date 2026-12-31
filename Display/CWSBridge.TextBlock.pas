unit CWSBridge.TextBlock;

interface

uses
  System.Classes,
  CWSFMX.WinUI.TextBlock;

type
  ICWSTextBlock = interface(IUnknown)
    ['{B2D7A941-5F63-4C8E-9A21-D6F0B3C75842}']
    procedure CreateTextBlock(AParent: NativeInt); stdcall;
    procedure DestroyTextBlock; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetPadding(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetStyle(AValue: Integer); stdcall;
    procedure SetFontFamily(const AValue: WideString); stdcall;
    procedure SetFontSize(AValue: Single); stdcall;
    procedure SetFontWeight(AValue: Integer); stdcall;
    procedure SetFontStyle(AValue: Integer); stdcall;
    procedure SetForeground(AValue: Integer); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetTextAlignment(AValue: Integer); stdcall;
    procedure SetVertAlignment(AValue: Integer); stdcall;
    procedure SetTextWrapping(AValue: Integer); stdcall;
    procedure SetTextTrimming(AValue: Integer); stdcall;
    procedure SetMaxLines(AValue: Integer); stdcall;
    procedure SetLineHeight(AValue: Single); stdcall;
    function GetIsTextTrimmed: Boolean; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSTextBlock = class;

  TCWSTextBlockOwner = class(TComponent)
  private
    FWrapper: TCWSTextBlock;
  public
    destructor Destroy; override;
  end;

  TCWSTextBlock = class(TInterfacedObject, ICWSTextBlock)
  private
    FTextBlock: TCWSFMXTextBlock;
    FOwner: TCWSTextBlockOwner;

    function RequireTextBlock: TCWSFMXTextBlock;
  public
    destructor Destroy; override;

    procedure CreateTextBlock(AParent: NativeInt); stdcall;
    procedure DestroyTextBlock; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetPadding(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetStyle(AValue: Integer); stdcall;
    procedure SetFontFamily(const AValue: WideString); stdcall;
    procedure SetFontSize(AValue: Single); stdcall;
    procedure SetFontWeight(AValue: Integer); stdcall;
    procedure SetFontStyle(AValue: Integer); stdcall;
    procedure SetForeground(AValue: Integer); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetTextAlignment(AValue: Integer); stdcall;
    procedure SetVertAlignment(AValue: Integer); stdcall;
    procedure SetTextWrapping(AValue: Integer); stdcall;
    procedure SetTextTrimming(AValue: Integer); stdcall;
    procedure SetMaxLines(AValue: Integer); stdcall;
    procedure SetLineHeight(AValue: Single); stdcall;
    function GetIsTextTrimmed: Boolean; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSTextBlock: ICWSTextBlock; stdcall;

implementation

uses
  System.UITypes, System.Types, System.SysUtils,
  FMX.Types, FMX.Graphics;

destructor TCWSTextBlockOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FTextBlock := nil;
    FWrapper.FOwner := nil;
  end;

  inherited;
end;

function TCWSTextBlock.RequireTextBlock: TCWSFMXTextBlock;
begin
  if FTextBlock = nil then
    raise Exception.Create('CWStudio text block has not been created.');

  Result := FTextBlock;
end;

procedure TCWSTextBlock.CreateTextBlock(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FTextBlock <> nil then
    raise Exception.Create('CWStudio text block has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSTextBlockOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FTextBlock := TCWSFMXTextBlock.Create(TComponent(ParentObject));
    FTextBlock.Parent := ParentObject;
  except
    if FTextBlock <> nil then
    begin
      FTextBlock.Free;
      FTextBlock := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSTextBlock.DestroyTextBlock;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FTextBlock <> nil then
  begin
    FTextBlock.Free;
    FTextBlock := nil;
  end;

  FreeAndNil(FOwner);
end;

destructor TCWSTextBlock.Destroy;
begin
  DestroyTextBlock;
  inherited;
end;

procedure TCWSTextBlock.SetPosition(X, Y: Single);
begin
  RequireTextBlock.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSTextBlock.SetSize(AWidth, AHeight: Single);
var
  T: TCWSFMXTextBlock;
begin
  T := RequireTextBlock;
  T.Width := AWidth;
  T.Height := AHeight;
end;

procedure TCWSTextBlock.SetBounds(X, Y, AWidth, AHeight: Single);
var
  T: TCWSFMXTextBlock;
begin
  T := RequireTextBlock;
  T.Position.Point := TPointF.Create(X, Y);
  T.Width := AWidth;
  T.Height := AHeight;
end;

procedure TCWSTextBlock.SetAlign(AValue: Integer);
var
  TextBlock: TCWSFMXTextBlock;
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise EArgumentException.Create('Invalid text block alignment.');

  TextBlock := RequireTextBlock;
  TextBlock.Align := TAlignLayout(AValue);
end;

procedure TCWSTextBlock.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid text block anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireTextBlock.Anchors := Anchors;
end;

procedure TCWSTextBlock.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  T: TCWSFMXTextBlock;
begin
  T := RequireTextBlock;
  T.Margins.Left := ALeft;
  T.Margins.Top := ATop;
  T.Margins.Right := ARight;
  T.Margins.Bottom := ABottom;
end;

procedure TCWSTextBlock.SetPadding(ALeft, ATop, ARight, ABottom: Single);
var
  T: TCWSFMXTextBlock;
begin
  T := RequireTextBlock;
  T.Padding.Left := ALeft;
  T.Padding.Top := ATop;
  T.Padding.Right := ARight;
  T.Padding.Bottom := ABottom;
end;

procedure TCWSTextBlock.SetAutoSize(AValue: Boolean);
begin
  RequireTextBlock.AutoSize := AValue;
end;

procedure TCWSTextBlock.SetText(const AValue: WideString);
begin
  RequireTextBlock.Text := AValue;
end;

procedure TCWSTextBlock.SetStyle(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXTextBlockStyle))) or
    (AValue > Ord(High(TCWSFMXTextBlockStyle))) then
    raise Exception.Create('Invalid text block style.');

  RequireTextBlock.Style := TCWSFMXTextBlockStyle(AValue);
end;

procedure TCWSTextBlock.SetFontFamily(const AValue: WideString);
begin
  RequireTextBlock.FontFamily := AValue;
end;

procedure TCWSTextBlock.SetFontSize(AValue: Single);
begin
  RequireTextBlock.FontSize := AValue;
end;

procedure TCWSTextBlock.SetFontWeight(AValue: Integer);
begin
  if (AValue < Ord(Low(TFontWeight))) or
    (AValue > Ord(High(TFontWeight))) then
    raise Exception.Create('Invalid text block font weight.');

  RequireTextBlock.FontWeight := TFontWeight(AValue);
end;

procedure TCWSTextBlock.SetFontStyle(AValue: Integer);
var
  Styles: TFontStyles;
begin
  if (AValue < 0) or ((AValue and not $0E) <> 0) then
    raise Exception.Create('Invalid text block font style.');

  Styles := [];

  if (AValue and $02) <> 0 then
    Include(Styles, TFontStyle.fsItalic);

  if (AValue and $04) <> 0 then
    Include(Styles, TFontStyle.fsUnderline);

  if (AValue and $08) <> 0 then
    Include(Styles, TFontStyle.fsStrikeOut);

  RequireTextBlock.FontStyle := Styles;
end;

procedure TCWSTextBlock.SetForeground(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXTextForeground))) or
    (AValue > Ord(High(TCWSFMXTextForeground))) then
    raise Exception.Create('Invalid text block foreground.');

  RequireTextBlock.Foreground := TCWSFMXTextForeground(AValue);
end;

procedure TCWSTextBlock.SetTextColor(AValue: Cardinal);
begin
  RequireTextBlock.TextColor := TAlphaColor(AValue);
end;

procedure TCWSTextBlock.SetTextAlignment(AValue: Integer);
begin
  if (AValue < Ord(Low(TTextAlign))) or
    (AValue > Ord(High(TTextAlign))) then
    raise Exception.Create('Invalid text block horizontal alignment.');

  RequireTextBlock.TextAlignment := TTextAlign(AValue);
end;

procedure TCWSTextBlock.SetVertAlignment(AValue: Integer);
begin
  if (AValue < Ord(Low(TTextAlign))) or
    (AValue > Ord(High(TTextAlign))) then
    raise Exception.Create('Invalid text block vertical alignment.');

  RequireTextBlock.VertAlignment := TTextAlign(AValue);
end;

procedure TCWSTextBlock.SetTextWrapping(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXTextWrapping))) or
    (AValue > Ord(High(TCWSFMXTextWrapping))) then
    raise Exception.Create('Invalid text block wrapping mode.');

  RequireTextBlock.TextWrapping := TCWSFMXTextWrapping(AValue);
end;

procedure TCWSTextBlock.SetTextTrimming(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXTextTrimming))) or
    (AValue > Ord(High(TCWSFMXTextTrimming))) then
    raise Exception.Create('Invalid text block trimming mode.');

  RequireTextBlock.TextTrimming := TCWSFMXTextTrimming(AValue);
end;

procedure TCWSTextBlock.SetMaxLines(AValue: Integer);
begin
  RequireTextBlock.MaxLines := AValue;
end;

procedure TCWSTextBlock.SetLineHeight(AValue: Single);
begin
  RequireTextBlock.LineHeight := AValue;
end;

function TCWSTextBlock.GetIsTextTrimmed: Boolean;
begin
  Result := RequireTextBlock.IsTextTrimmed;
end;

procedure TCWSTextBlock.SetEnabled(AValue: Boolean);
begin
  RequireTextBlock.Enabled := AValue;
end;

procedure TCWSTextBlock.SetVisible(AValue: Boolean);
begin
  RequireTextBlock.Visible := AValue;
end;

function InitCWSTextBlock: ICWSTextBlock;
begin
  Result := TCWSTextBlock.Create;
end;

exports
  InitCWSTextBlock;

end.
