unit CWSBridge.HyperlinkButton;

interface

uses
  System.Classes,
  CWSFMX.WinUI.HyperlinkButton,
  CWSFMX.WinUI.Icon;

type
  ICWSHyperlinkButton = interface(IUnknown)
    ['{4F7AA6AD-63B6-4D0A-9E9C-93D02AFB95BC}']
    procedure CreateHyperlinkButton(AParent: NativeInt); stdcall;
    procedure DestroyHyperlinkButton; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetNavigateUri(const AValue: WideString); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetFillColor(AValue: Cardinal); stdcall;
    procedure SetHoverFillColor(AValue: Cardinal); stdcall;
    procedure SetPressedFillColor(AValue: Cardinal); stdcall;
    procedure SetBorderColor(AValue: Cardinal); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetOpaqueFill(AValue: Boolean); stdcall;
    procedure SetOpaqueFillColor(AValue: Cardinal); stdcall;
    procedure SetIconSize(AValue: Single); stdcall;
    procedure SetIconPosition(AValue: Integer); stdcall;
    procedure SetIconSpacing(AValue: Single); stdcall;
    procedure SetDefault(AValue: Boolean); stdcall;
    procedure SetCancel(AValue: Boolean); stdcall;
    procedure SetModalResult(AValue: Integer); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure Click; stdcall;
  end;

  ICWSHyperlinkButtonIconAccess = interface(IUnknown)
    ['{B76D1C42-9E35-4A81-AC57-6F20D3B894E1}']
    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

  TCWSHyperlinkButton = class;

  TCWSHyperlinkButtonOwner = class(TComponent)
  private
    FWrapper: TCWSHyperlinkButton;
  public
    destructor Destroy; override;
  end;

  TCWSHyperlinkButtonClickCallback = procedure; stdcall;

  TCWSHyperlinkButton = class(TInterfacedObject,
    ICWSHyperlinkButton, ICWSHyperlinkButtonIconAccess)
  private
    FButton: TCWSFMXHyperlinkButton;
    FOwner: TCWSHyperlinkButtonOwner;
    FOnClickCallback: NativeInt;

    function RequireButton: TCWSFMXHyperlinkButton;
    procedure ApplyOnClick;
    procedure ButtonClick(Sender: TObject);

  public
    destructor Destroy; override;

    procedure CreateHyperlinkButton(AParent: NativeInt); stdcall;
    procedure DestroyHyperlinkButton; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetNavigateUri(const AValue: WideString); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetFillColor(AValue: Cardinal); stdcall;
    procedure SetHoverFillColor(AValue: Cardinal); stdcall;
    procedure SetPressedFillColor(AValue: Cardinal); stdcall;
    procedure SetBorderColor(AValue: Cardinal); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetOpaqueFill(AValue: Boolean); stdcall;
    procedure SetOpaqueFillColor(AValue: Cardinal); stdcall;
    procedure SetIconSize(AValue: Single); stdcall;
    procedure SetIconPosition(AValue: Integer); stdcall;
    procedure SetIconSpacing(AValue: Single); stdcall;
    procedure SetDefault(AValue: Boolean); stdcall;
    procedure SetCancel(AValue: Boolean); stdcall;
    procedure SetModalResult(AValue: Integer); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure Click; stdcall;

    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

procedure AssignIconToHyperlinkButton(
  const AButton: ICWSHyperlinkButton; AIcon: TCWSFMXIcon);

function InitCWSHyperlinkButton: ICWSHyperlinkButton; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types,
  CWSFMX.WinUI.Button;

destructor TCWSHyperlinkButtonOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FButton := nil;
    FWrapper.FOwner := nil;
  end;

  inherited;
end;

function TCWSHyperlinkButton.RequireButton: TCWSFMXHyperlinkButton;
begin
  if FButton = nil then
    raise Exception.Create(
      'CWStudio hyperlink button has not been created.');

  Result := FButton;
end;

procedure TCWSHyperlinkButton.ApplyOnClick;
begin
  if FButton = nil then
    Exit;

  if FOnClickCallback = 0 then
    FButton.OnClick := nil
  else
    FButton.OnClick := ButtonClick;
end;

procedure TCWSHyperlinkButton.ButtonClick(Sender: TObject);
var
  Callback: TCWSHyperlinkButtonClickCallback;
begin
  if FOnClickCallback = 0 then
    Exit;

  Callback := TCWSHyperlinkButtonClickCallback(Pointer(FOnClickCallback));
  Callback;
end;

procedure TCWSHyperlinkButton.CreateHyperlinkButton(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FButton <> nil then
    raise Exception.Create(
      'CWStudio hyperlink button has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSHyperlinkButtonOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FButton := TCWSFMXHyperlinkButton.Create(TComponent(ParentObject));
    FButton.Parent := ParentObject;
    ApplyOnClick;
  except
    if FButton <> nil then
    begin
      FButton.Free;
      FButton := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSHyperlinkButton.DestroyHyperlinkButton;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FButton <> nil then
  begin
    FButton.OnClick := nil;
    FButton.Free;
    FButton := nil;
  end;

  FreeAndNil(FOwner);
end;

destructor TCWSHyperlinkButton.Destroy;
begin
  DestroyHyperlinkButton;
  inherited;
end;

procedure TCWSHyperlinkButton.SetPosition(X, Y: Single);
begin
  RequireButton.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSHyperlinkButton.SetBounds(X, Y, AWidth, AHeight: Single);
var
  B: TCWSFMXHyperlinkButton;
begin
  B := RequireButton;
  B.Position.Point := TPointF.Create(X, Y);
  B.Width := AWidth;
  B.Height := AHeight;
end;

procedure TCWSHyperlinkButton.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid hyperlink button alignment.');

  RequireButton.Align := TAlignLayout(AValue);
end;

procedure TCWSHyperlinkButton.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid hyperlink button anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireButton.Anchors := Anchors;
end;

procedure TCWSHyperlinkButton.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  B: TCWSFMXHyperlinkButton;
begin
  B := RequireButton;
  B.Margins.Left := ALeft;
  B.Margins.Top := ATop;
  B.Margins.Right := ARight;
  B.Margins.Bottom := ABottom;
end;

procedure TCWSHyperlinkButton.SetText(const AValue: WideString);
begin
  RequireButton.Text := AValue;
end;

procedure TCWSHyperlinkButton.SetAutoSize(AValue: Boolean);
begin
  RequireButton.AutoSize := AValue;
end;

procedure TCWSHyperlinkButton.SetNavigateUri(const AValue: WideString);
begin
  RequireButton.NavigateUri := AValue;
end;

procedure TCWSHyperlinkButton.SetAccentColor(AValue: Cardinal);
begin
  RequireButton.AccentColor := TAlphaColor(AValue);
end;

procedure TCWSHyperlinkButton.SetFillColor(AValue: Cardinal);
begin
  RequireButton.FillColor := TAlphaColor(AValue);
end;

procedure TCWSHyperlinkButton.SetHoverFillColor(AValue: Cardinal);
begin
  RequireButton.HoverFillColor := TAlphaColor(AValue);
end;

procedure TCWSHyperlinkButton.SetPressedFillColor(AValue: Cardinal);
begin
  RequireButton.PressedFillColor := TAlphaColor(AValue);
end;

procedure TCWSHyperlinkButton.SetBorderColor(AValue: Cardinal);
begin
  RequireButton.BorderColor := TAlphaColor(AValue);
end;

procedure TCWSHyperlinkButton.SetTextColor(AValue: Cardinal);
begin
  RequireButton.TextColor := TAlphaColor(AValue);
end;

procedure TCWSHyperlinkButton.SetOpaqueFill(AValue: Boolean);
begin
  RequireButton.OpaqueFill := AValue;
end;

procedure TCWSHyperlinkButton.SetOpaqueFillColor(AValue: Cardinal);
begin
  RequireButton.OpaqueFillColor := TAlphaColor(AValue);
end;

procedure TCWSHyperlinkButton.SetIconSize(AValue: Single);
begin
  RequireButton.IconSize := AValue;
end;

procedure TCWSHyperlinkButton.SetIconPosition(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXButtonIconPosition))) or
    (AValue > Ord(High(TCWSFMXButtonIconPosition))) then
    raise Exception.Create('Invalid hyperlink button icon position.');

  RequireButton.IconPosition := TCWSFMXButtonIconPosition(AValue);
end;

procedure TCWSHyperlinkButton.SetIconSpacing(AValue: Single);
begin
  RequireButton.IconSpacing := AValue;
end;

procedure TCWSHyperlinkButton.SetDefault(AValue: Boolean);
begin
  RequireButton.Default := AValue;
end;

procedure TCWSHyperlinkButton.SetCancel(AValue: Boolean);
begin
  RequireButton.Cancel := AValue;
end;

procedure TCWSHyperlinkButton.SetModalResult(AValue: Integer);
begin
  RequireButton.ModalResult := TModalResult(AValue);
end;

procedure TCWSHyperlinkButton.SetEnabled(AValue: Boolean);
begin
  RequireButton.Enabled := AValue;
end;

procedure TCWSHyperlinkButton.SetVisible(AValue: Boolean);
begin
  RequireButton.Visible := AValue;
end;

procedure TCWSHyperlinkButton.SetOnClick(ACallback: NativeInt);
begin
  FOnClickCallback := ACallback;
  ApplyOnClick;
end;

procedure TCWSHyperlinkButton.Click;
begin
  RequireButton.Click;
end;

procedure TCWSHyperlinkButton.AssignIcon(AIcon: TCWSFMXIcon);
begin
  if AIcon = nil then
    RequireButton.Icon.Clear
  else
    RequireButton.Icon.Assign(AIcon);
end;

procedure AssignIconToHyperlinkButton(
  const AButton: ICWSHyperlinkButton; AIcon: TCWSFMXIcon);
var
  ButtonAccess: ICWSHyperlinkButtonIconAccess;
begin
  if AButton = nil then
    raise Exception.Create(
      'A hyperlink button is required to apply the icon.');

  if not Supports(
    AButton, ICWSHyperlinkButtonIconAccess, ButtonAccess) then
    raise Exception.Create(
      'The target does not support CWStudio hyperlink button icons.');

  ButtonAccess.AssignIcon(AIcon);
end;

function InitCWSHyperlinkButton: ICWSHyperlinkButton;
begin
  Result := TCWSHyperlinkButton.Create;
end;

exports
  InitCWSHyperlinkButton;

end.
