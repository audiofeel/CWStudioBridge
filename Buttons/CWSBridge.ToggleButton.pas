unit CWSBridge.ToggleButton;

interface

uses
  System.Classes,
  CWSFMX.WinUI.ToggleButton, CWSFMX.WinUI.Icon;

type
  ICWSToggleButton = interface(IUnknown)
    ['{DBB3F9C6-6B28-4C23-B4DB-3BFA8A8B241F}']
    procedure CreateToggleButton(AParent: NativeInt); stdcall;
    procedure DestroyToggleButton; stdcall;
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
    procedure SetDefault(AValue: Boolean); stdcall;
    procedure SetCancel(AValue: Boolean); stdcall;
    procedure SetModalResult(AValue: Integer); stdcall;
    procedure SetAllowGrayed(AValue: Boolean); stdcall;
    procedure SetState(AValue: Integer); stdcall;
    function GetState: Integer; stdcall;
    procedure SetChecked(AValue: Boolean); stdcall;
    function GetChecked: Boolean; stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure Toggle; stdcall;
    procedure Click; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  ICWSToggleButtonIconAccess = interface(IUnknown)
    ['{C38E0B72-4A95-4DAE-9E31-7F2B6D8A541C}']
    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

  TCWSToggleButton = class;

  TCWSToggleButtonOwner = class(TComponent)
  private
    FWrapper: TCWSToggleButton;
  public
    destructor Destroy; override;
  end;

  TCWSToggleButtonClickCallback = procedure; stdcall;
  TCWSToggleButtonChangeCallback = procedure(AState: Integer); stdcall;

  TCWSToggleButton = class(
    TInterfacedObject,
    ICWSToggleButton,
    ICWSToggleButtonIconAccess)
  private
    FButton: TCWSFMXToggleButton;
    FOwner: TCWSToggleButtonOwner;

    FOnClickCallback: NativeInt;
    FOnChangeCallback: NativeInt;

    function RequireButton: TCWSFMXToggleButton;

    procedure ApplyOnClick;
    procedure ApplyOnChange;

    procedure ButtonClick(Sender: TObject);
    procedure ButtonChange(Sender: TObject);

  public
    destructor Destroy; override;

    procedure CreateToggleButton(AParent: NativeInt); stdcall;
    procedure DestroyToggleButton; stdcall;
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
    procedure SetDefault(AValue: Boolean); stdcall;
    procedure SetCancel(AValue: Boolean); stdcall;
    procedure SetModalResult(AValue: Integer); stdcall;
    procedure SetAllowGrayed(AValue: Boolean); stdcall;
    procedure SetState(AValue: Integer); stdcall;
    function GetState: Integer; stdcall;
    procedure SetChecked(AValue: Boolean); stdcall;
    function GetChecked: Boolean; stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure Toggle; stdcall;
    procedure Click; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;

    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

procedure AssignIconToToggleButton(const AButton: ICWSToggleButton;
  AIcon: TCWSFMXIcon);

function InitCWSToggleButton: ICWSToggleButton; stdcall;

implementation

uses
  System.SysUtils, System.Types, System.UITypes,
  FMX.Types,
  CWSFMX.WinUI.Button, CWSFMX.WinUI.CheckBox;

destructor TCWSToggleButtonOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FButton := nil;
    FWrapper.FOwner := nil;
  end;

  inherited;
end;

function TCWSToggleButton.RequireButton: TCWSFMXToggleButton;
begin
  if FButton = nil then
    raise Exception.Create(
      'CWStudio toggle button has not been created.');

  Result := FButton;
end;

procedure TCWSToggleButton.ApplyOnClick;
begin
  if FButton = nil then
    Exit;

  if FOnClickCallback = 0 then
    FButton.OnClick := nil
  else
    FButton.OnClick := ButtonClick;
end;

procedure TCWSToggleButton.ApplyOnChange;
begin
  if FButton = nil then
    Exit;

  if FOnChangeCallback = 0 then
    FButton.OnChange := nil
  else
    FButton.OnChange := ButtonChange;
end;

procedure TCWSToggleButton.ButtonClick(Sender: TObject);
var
  Callback: TCWSToggleButtonClickCallback;
begin
  if FOnClickCallback = 0 then
    Exit;

  Callback := TCWSToggleButtonClickCallback(Pointer(FOnClickCallback));

  Callback;
end;

procedure TCWSToggleButton.ButtonChange(Sender: TObject);
var
  Callback: TCWSToggleButtonChangeCallback;
  AState: Integer;
begin
  if FOnChangeCallback = 0 then
    Exit;

  Callback := TCWSToggleButtonChangeCallback(Pointer(FOnChangeCallback));

  AState := Ord(TCWSFMXToggleButton(Sender).State);

  Callback(AState);
end;

procedure TCWSToggleButton.CreateToggleButton(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FButton <> nil then
    raise Exception.Create('CWStudio toggle button has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));

  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSToggleButtonOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FButton := TCWSFMXToggleButton.Create(TComponent(ParentObject));
    FButton.Parent := ParentObject;

    ApplyOnChange;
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

procedure TCWSToggleButton.DestroyToggleButton;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FButton <> nil then
  begin
    FButton.OnChange := nil;
    FButton.OnClick := nil;

    FButton.Free;
    FButton := nil;
  end;

  FreeAndNil(FOwner);
end;

destructor TCWSToggleButton.Destroy;
begin
  DestroyToggleButton;
  inherited;
end;

procedure TCWSToggleButton.SetPosition(X, Y: Single);
begin
  RequireButton.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSToggleButton.SetBounds(
  X, Y, AWidth, AHeight: Single);
var
  B: TCWSFMXToggleButton;
begin
  B := RequireButton;

  B.Position.Point := TPointF.Create(X, Y);
  B.Width := AWidth;
  B.Height := AHeight;
end;

procedure TCWSToggleButton.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
     (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid toggle button alignment.');

  RequireButton.Align := TAlignLayout(AValue);
end;

procedure TCWSToggleButton.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid toggle button anchors.');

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

procedure TCWSToggleButton.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  B: TCWSFMXToggleButton;
begin
  B := RequireButton;

  B.Margins.Left := ALeft;
  B.Margins.Top := ATop;
  B.Margins.Right := ARight;
  B.Margins.Bottom := ABottom;
end;

procedure TCWSToggleButton.SetText(const AValue: WideString);
begin
  RequireButton.Text := AValue;
end;

procedure TCWSToggleButton.SetAutoSize(AValue: Boolean);
begin
  RequireButton.AutoSize := AValue;
end;

procedure TCWSToggleButton.SetButtonStyle(AValue: Integer);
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

procedure TCWSToggleButton.SetAccentColor(AValue: Cardinal);
begin
  RequireButton.AccentColor := TAlphaColor(AValue);
end;

procedure TCWSToggleButton.SetFillColor(AValue: Cardinal);
begin
  RequireButton.FillColor := TAlphaColor(AValue);
end;

procedure TCWSToggleButton.SetHoverFillColor(AValue: Cardinal);
begin
  RequireButton.HoverFillColor := TAlphaColor(AValue);
end;

procedure TCWSToggleButton.SetPressedFillColor(AValue: Cardinal);
begin
  RequireButton.PressedFillColor := TAlphaColor(AValue);
end;

procedure TCWSToggleButton.SetBorderColor(AValue: Cardinal);
begin
  RequireButton.BorderColor := TAlphaColor(AValue);
end;

procedure TCWSToggleButton.SetTextColor(AValue: Cardinal);
begin
  RequireButton.TextColor := TAlphaColor(AValue);
end;

procedure TCWSToggleButton.SetOpaqueFill(AValue: Boolean);
begin
  RequireButton.OpaqueFill := AValue;
end;

procedure TCWSToggleButton.SetOpaqueFillColor(AValue: Cardinal);
begin
  RequireButton.OpaqueFillColor := TAlphaColor(AValue);
end;

procedure TCWSToggleButton.SetIconSize(AValue: Single);
begin
  RequireButton.IconSize := AValue;
end;

procedure TCWSToggleButton.SetIconPosition(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXButtonIconPosition))) or
     (AValue > Ord(High(TCWSFMXButtonIconPosition))) then
    raise Exception.Create('Invalid toggle button icon position.');

  RequireButton.IconPosition := TCWSFMXButtonIconPosition(AValue);
end;

procedure TCWSToggleButton.SetIconSpacing(AValue: Single);
begin
  RequireButton.IconSpacing := AValue;
end;

procedure TCWSToggleButton.SetDefault(AValue: Boolean);
begin
  RequireButton.Default := AValue;
end;

procedure TCWSToggleButton.SetCancel(AValue: Boolean);
begin
  RequireButton.Cancel := AValue;
end;

procedure TCWSToggleButton.SetModalResult(AValue: Integer);
begin
  RequireButton.ModalResult := TModalResult(AValue);
end;

procedure TCWSToggleButton.SetAllowGrayed(AValue: Boolean);
begin
  RequireButton.AllowGrayed := AValue;
end;

procedure TCWSToggleButton.SetState(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXCheckState))) or
     (AValue > Ord(High(TCWSFMXCheckState))) then
    raise Exception.Create('Invalid toggle button state.');

  RequireButton.State := TCWSFMXCheckState(AValue);
end;

function TCWSToggleButton.GetState: Integer;
begin
  Result := Ord(RequireButton.State);
end;

procedure TCWSToggleButton.SetChecked(AValue: Boolean);
begin
  RequireButton.Checked := AValue;
end;

function TCWSToggleButton.GetChecked: Boolean;
begin
  Result := RequireButton.Checked;
end;

procedure TCWSToggleButton.SetOnChange(ACallback: NativeInt);
begin
  FOnChangeCallback := ACallback;
  ApplyOnChange;
end;

procedure TCWSToggleButton.SetOnClick(ACallback: NativeInt);
begin
  FOnClickCallback := ACallback;
  ApplyOnClick;
end;

procedure TCWSToggleButton.Toggle;
begin
  RequireButton.Toggle;
end;

procedure TCWSToggleButton.Click;
begin
  RequireButton.Click;
end;

procedure TCWSToggleButton.SetEnabled(AValue: Boolean);
begin
  RequireButton.Enabled := AValue;
end;

procedure TCWSToggleButton.SetVisible(AValue: Boolean);
begin
  RequireButton.Visible := AValue;
end;

procedure TCWSToggleButton.AssignIcon(AIcon: TCWSFMXIcon);
begin
  if AIcon = nil then
    RequireButton.Icon.Clear
  else
    RequireButton.Icon.Assign(AIcon);
end;

procedure AssignIconToToggleButton(const AButton: ICWSToggleButton;
  AIcon: TCWSFMXIcon);
var
  ButtonAccess: ICWSToggleButtonIconAccess;
begin
  if AButton = nil then
    raise Exception.Create('A toggle button is required to apply the icon.');

  if not Supports(AButton, ICWSToggleButtonIconAccess, ButtonAccess) then
    raise Exception.Create(
      'The target does not support CWStudio toggle button icons.');

  ButtonAccess.AssignIcon(AIcon);
end;

function InitCWSToggleButton: ICWSToggleButton;
begin
  Result := TCWSToggleButton.Create;
end;

exports
  InitCWSToggleButton;

end.
