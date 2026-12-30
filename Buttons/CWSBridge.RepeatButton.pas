unit CWSBridge.RepeatButton;

interface

uses
  System.Classes,
  CWSFMX.WinUI.Button, CWSFMX.WinUI.RepeatButton, CWSFMX.WinUI.Icon;

type
  ICWSRepeatButton = interface(IUnknown)
    ['{F85F4A73-7DA9-49D8-9D7C-4D0AE9D8392B}']
    procedure CreateRepeatButton(AParent: NativeInt); stdcall;
    procedure DestroyRepeatButton; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetButtonStyle(AValue: Integer); stdcall;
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
    procedure SetDelay(AValue: Integer); stdcall;
    procedure SetInterval(AValue: Integer); stdcall;
    procedure SetDefault(AValue: Boolean); stdcall;
    procedure SetCancel(AValue: Boolean); stdcall;
    procedure SetModalResult(AValue: Integer); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure Click; stdcall;
  end;

  ICWSRepeatButtonIconAccess = interface(IUnknown)
    ['{E3B7A941-5D62-4A80-8C31-7F26D9B405A8}']
    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

  TCWSRepeatButton = class;

  TCWSRepeatButtonOwner = class(TComponent)
  private
    FWrapper: TCWSRepeatButton;
  public
    destructor Destroy; override;
  end;

  TCWSRepeatButtonClickCallback = procedure; stdcall;

  TCWSRepeatButton = class(
    TInterfacedObject,
    ICWSRepeatButton,
    ICWSRepeatButtonIconAccess)
  private
    FButton: TCWSFMXRepeatButton;
    FOwner: TCWSRepeatButtonOwner;
    FOnClickCallback: NativeInt;

    function RequireButton: TCWSFMXRepeatButton;

    procedure ApplyOnClick;
    procedure ButtonClick(Sender: TObject);

  public
    destructor Destroy; override;

    procedure CreateRepeatButton(AParent: NativeInt); stdcall;
    procedure DestroyRepeatButton; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetButtonStyle(AValue: Integer); stdcall;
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
    procedure SetDelay(AValue: Integer); stdcall;
    procedure SetInterval(AValue: Integer); stdcall;
    procedure SetDefault(AValue: Boolean); stdcall;
    procedure SetCancel(AValue: Boolean); stdcall;
    procedure SetModalResult(AValue: Integer); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure Click; stdcall;

    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

procedure AssignIconToRepeatButton(
  const ARepeatButton: ICWSRepeatButton;
  AIcon: TCWSFMXIcon);

function InitCWSRepeatButton: ICWSRepeatButton; stdcall;

implementation

uses
  System.Types,
  System.SysUtils,
  System.UITypes,
  FMX.Types;

destructor TCWSRepeatButtonOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FButton := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnClickCallback := 0;
  end;

  inherited;
end;

function TCWSRepeatButton.RequireButton: TCWSFMXRepeatButton;
begin
  if FButton = nil then
    raise Exception.Create('CWStudio repeat button has not been created.');

  Result := FButton;
end;

procedure TCWSRepeatButton.ApplyOnClick;
begin
  if FButton = nil then
    Exit;

  if FOnClickCallback = 0 then
    FButton.OnClick := nil
  else
    FButton.OnClick := ButtonClick;
end;

procedure TCWSRepeatButton.ButtonClick(Sender: TObject);
var
  Callback: TCWSRepeatButtonClickCallback;
begin
  if FOnClickCallback = 0 then
    Exit;

  Callback := TCWSRepeatButtonClickCallback(Pointer(FOnClickCallback));

  Callback;
end;

procedure TCWSRepeatButton.CreateRepeatButton(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FButton <> nil then
    raise Exception.Create('CWStudio repeat button has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));

  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSRepeatButtonOwner.Create(TComponent(ParentObject));

  FOwner.FWrapper := Self;

  try
    FButton := TCWSFMXRepeatButton.Create(TComponent(ParentObject));

    FButton.Parent := ParentObject;

    ApplyOnClick;
  except
    if FButton <> nil then
    begin
      FButton.OnClick := nil;
      FButton.Free;
      FButton := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSRepeatButton.DestroyRepeatButton;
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

destructor TCWSRepeatButton.Destroy;
begin
  DestroyRepeatButton;
  inherited;
end;

procedure TCWSRepeatButton.SetPosition(X, Y: Single);
begin
  RequireButton.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSRepeatButton.SetBounds(X, Y, AWidth, AHeight: Single);
var
  B: TCWSFMXRepeatButton;
begin
  B := RequireButton;

  B.Position.Point := TPointF.Create(X, Y);
  B.Width := AWidth;
  B.Height := AHeight;
end;

procedure TCWSRepeatButton.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
     (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid repeat button alignment.');

  RequireButton.Align := TAlignLayout(AValue);
end;

procedure TCWSRepeatButton.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid repeat button anchors.');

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

procedure TCWSRepeatButton.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  B: TCWSFMXRepeatButton;
begin
  B := RequireButton;

  B.Margins.Left := ALeft;
  B.Margins.Top := ATop;
  B.Margins.Right := ARight;
  B.Margins.Bottom := ABottom;
end;

procedure TCWSRepeatButton.SetText(const AValue: WideString);
begin
  RequireButton.Text := AValue;
end;

procedure TCWSRepeatButton.SetAutoSize(AValue: Boolean);
begin
  RequireButton.AutoSize := AValue;
end;

procedure TCWSRepeatButton.SetButtonStyle(AValue: Integer);
begin
  case AValue of
    0:
      RequireButton.ButtonStyle := cbsStandard;

    1:
      RequireButton.ButtonStyle := cbsAccent;

    2:
      RequireButton.ButtonStyle := cbsSubtle;
  else
    raise Exception.Create('Invalid CWStudio button style.');
  end;
end;

procedure TCWSRepeatButton.SetAccentColor(AValue: Cardinal);
begin
  RequireButton.AccentColor := TAlphaColor(AValue);
end;

procedure TCWSRepeatButton.SetFillColor(AValue: Cardinal);
begin
  RequireButton.FillColor := TAlphaColor(AValue);
end;

procedure TCWSRepeatButton.SetHoverFillColor(AValue: Cardinal);
begin
  RequireButton.HoverFillColor := TAlphaColor(AValue);
end;

procedure TCWSRepeatButton.SetPressedFillColor(AValue: Cardinal);
begin
  RequireButton.PressedFillColor := TAlphaColor(AValue);
end;

procedure TCWSRepeatButton.SetBorderColor(AValue: Cardinal);
begin
  RequireButton.BorderColor := TAlphaColor(AValue);
end;

procedure TCWSRepeatButton.SetTextColor(AValue: Cardinal);
begin
  RequireButton.TextColor := TAlphaColor(AValue);
end;

procedure TCWSRepeatButton.SetOpaqueFill(AValue: Boolean);
begin
  RequireButton.OpaqueFill := AValue;
end;

procedure TCWSRepeatButton.SetOpaqueFillColor(AValue: Cardinal);
begin
  RequireButton.OpaqueFillColor := TAlphaColor(AValue);
end;

procedure TCWSRepeatButton.SetIconSize(AValue: Single);
begin
  RequireButton.IconSize := AValue;
end;

procedure TCWSRepeatButton.SetIconPosition(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXButtonIconPosition))) or
     (AValue > Ord(High(TCWSFMXButtonIconPosition))) then
    raise Exception.Create('Invalid repeat button icon position.');

  RequireButton.IconPosition := TCWSFMXButtonIconPosition(AValue);
end;

procedure TCWSRepeatButton.SetIconSpacing(AValue: Single);
begin
  RequireButton.IconSpacing := AValue;
end;

procedure TCWSRepeatButton.SetDelay(AValue: Integer);
begin
  RequireButton.Delay := AValue;
end;

procedure TCWSRepeatButton.SetInterval(AValue: Integer);
begin
  RequireButton.Interval := AValue;
end;

procedure TCWSRepeatButton.SetDefault(AValue: Boolean);
begin
  RequireButton.Default := AValue;
end;

procedure TCWSRepeatButton.SetCancel(AValue: Boolean);
begin
  RequireButton.Cancel := AValue;
end;

procedure TCWSRepeatButton.SetModalResult(AValue: Integer);
begin
  RequireButton.ModalResult := TModalResult(AValue);
end;

procedure TCWSRepeatButton.SetEnabled(AValue: Boolean);
begin
  RequireButton.Enabled := AValue;
end;

procedure TCWSRepeatButton.SetVisible(AValue: Boolean);
begin
  RequireButton.Visible := AValue;
end;

procedure TCWSRepeatButton.SetOnClick(ACallback: NativeInt);
begin
  FOnClickCallback := ACallback;
  ApplyOnClick;
end;

procedure TCWSRepeatButton.Click;
begin
  RequireButton.Click;
end;

procedure TCWSRepeatButton.AssignIcon(AIcon: TCWSFMXIcon);
begin
  if AIcon = nil then
    RequireButton.Icon.Clear
  else
    RequireButton.Icon.Assign(AIcon);
end;

procedure AssignIconToRepeatButton(const ARepeatButton: ICWSRepeatButton;
  AIcon: TCWSFMXIcon);
var
  ButtonAccess: ICWSRepeatButtonIconAccess;
begin
  if ARepeatButton = nil then
    raise Exception.Create('A repeat button is required to apply the icon.');

  if not Supports(ARepeatButton, ICWSRepeatButtonIconAccess,
    ButtonAccess) then
    raise Exception.Create(
      'The target does not support CWStudio repeat button icons.');

  ButtonAccess.AssignIcon(AIcon);
end;

function InitCWSRepeatButton: ICWSRepeatButton;
begin
  Result := TCWSRepeatButton.Create;
end;

exports
  InitCWSRepeatButton;

end.
