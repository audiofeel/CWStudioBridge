unit CWSBridge.RailButton;

interface

uses
  System.Classes,
  CWSFMX.WinUI.RailButton, CWSFMX.WinUI.Icon;

type
  ICWSRailButton = interface(IUnknown)
    ['{D9AC4F72-8E31-4B65-A27D-5C8193F04E26}']
    procedure CreateRailButton(AParent: NativeInt); stdcall;
    procedure DestroyRailButton; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetIconGlyph(const AValue: WideString); stdcall;
    procedure SetIconFontFamily(const AValue: WideString); stdcall;
    procedure SetSelectedIconGlyph(const AValue: WideString); stdcall;
    procedure SetSelectedIconFontFamily(const AValue: WideString); stdcall;
    procedure SetGroupName(const AValue: WideString); stdcall;
    procedure SetSelected(AValue: Boolean); stdcall;
    function GetSelected: Boolean; stdcall;
    procedure SetButtonSize(AValue: Integer); stdcall;
    procedure SetPillPosition(AValue: Integer); stdcall;
    procedure SetHideTextWhenSelected(AValue: Boolean); stdcall;
    procedure SetIconSize(AValue: Single); stdcall;
    procedure SetFontSize(AValue: Single); stdcall;
    procedure SetShowBadge(AValue: Boolean); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure SetOnSelectedChanged(ACallback: NativeInt); stdcall;
    procedure Click; stdcall;
  end;

  ICWSRailButtonIconAccess = interface(IUnknown)
    ['{A6C9E2B4-7D31-4F85-9A62-C0E7B314D956}']
    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
    procedure AssignSelectedIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

  TCWSRailButton = class;

  TCWSRailButtonOwner = class(TComponent)
  private
    FWrapper: TCWSRailButton;
  public
    destructor Destroy; override;
  end;

  TCWSRailButtonCallback = procedure; stdcall;
  TCWSRailButtonSelectedChangedCallback = procedure; stdcall;

  TCWSRailButton = class(
    TInterfacedObject,
    ICWSRailButton,
    ICWSRailButtonIconAccess)
  private
    FButton: TCWSFMXRailButton;
    FOwner: TCWSRailButtonOwner;
    FOnClickCallback: NativeInt;
    FOnSelectedChangedCallback: NativeInt;

    function RequireButton: TCWSFMXRailButton;

    procedure ApplyOnClick;
    procedure ButtonClick(Sender: TObject);

    procedure ApplyOnSelectedChanged;
    procedure RailButtonSelectedChanged(Sender: TObject);

  public
    destructor Destroy; override;

    procedure CreateRailButton(AParent: NativeInt); stdcall;
    procedure DestroyRailButton; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetIconGlyph(const AValue: WideString); stdcall;
    procedure SetIconFontFamily(const AValue: WideString); stdcall;
    procedure SetSelectedIconGlyph(const AValue: WideString); stdcall;
    procedure SetSelectedIconFontFamily(const AValue: WideString); stdcall;
    procedure SetGroupName(const AValue: WideString); stdcall;
    procedure SetSelected(AValue: Boolean); stdcall;
    function GetSelected: Boolean; stdcall;
    procedure SetButtonSize(AValue: Integer); stdcall;
    procedure SetPillPosition(AValue: Integer); stdcall;
    procedure SetHideTextWhenSelected(AValue: Boolean); stdcall;
    procedure SetIconSize(AValue: Single); stdcall;
    procedure SetFontSize(AValue: Single); stdcall;
    procedure SetShowBadge(AValue: Boolean); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
    procedure SetOnSelectedChanged(ACallback: NativeInt); stdcall;
    procedure Click; stdcall;

    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
    procedure AssignSelectedIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

procedure AssignIconToRailButton(const ARailButton: ICWSRailButton;
  AIcon: TCWSFMXIcon);

procedure AssignSelectedIconToRailButton(const ARailButton: ICWSRailButton;
  AIcon: TCWSFMXIcon);

function InitCWSRailButton: ICWSRailButton; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSRailButtonOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FButton := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnClickCallback := 0;
    FWrapper.FOnSelectedChangedCallback := 0;
  end;

  inherited;
end;

function TCWSRailButton.RequireButton: TCWSFMXRailButton;
begin
  if FButton = nil then
    raise Exception.Create('CWStudio rail button has not been created.');

  Result := FButton;
end;

procedure TCWSRailButton.ApplyOnClick;
begin
  if FButton = nil then
    Exit;

  if FOnClickCallback = 0 then
    FButton.OnClick := nil
  else
    FButton.OnClick := ButtonClick;
end;

procedure TCWSRailButton.ButtonClick(Sender: TObject);
var
  Callback: TCWSRailButtonCallback;
begin
  if FOnClickCallback = 0 then
    Exit;

  Callback := TCWSRailButtonCallback(Pointer(FOnClickCallback));
  Callback;
end;

procedure TCWSRailButton.ApplyOnSelectedChanged;
begin
  if FButton = nil then
    Exit;

  if FOnSelectedChangedCallback = 0 then
    FButton.OnSelectedChanged := nil
  else
    FButton.OnSelectedChanged := RailButtonSelectedChanged;
end;

procedure TCWSRailButton.RailButtonSelectedChanged(Sender: TObject);
var
  Callback: TCWSRailButtonSelectedChangedCallback;
begin
  if FOnSelectedChangedCallback = 0 then
    Exit;

  Callback := TCWSRailButtonSelectedChangedCallback(
    Pointer(FOnSelectedChangedCallback));

  Callback;
end;

procedure TCWSRailButton.CreateRailButton(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FButton <> nil then
    raise Exception.Create(
      'CWStudio rail button has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));

  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSRailButtonOwner.Create(TComponent(ParentObject));

  FOwner.FWrapper := Self;

  try
    FButton := TCWSFMXRailButton.Create(TComponent(ParentObject));

    FButton.Parent := ParentObject;

    ApplyOnClick;
    ApplyOnSelectedChanged;
  except
    if FButton <> nil then
    begin
      FButton.OnClick := nil;
      FButton.OnSelectedChanged := nil;
      FButton.Free;
      FButton := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSRailButton.DestroyRailButton;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FButton <> nil then
  begin
    FButton.OnClick := nil;
    FButton.OnSelectedChanged := nil;
    FButton.Free;
    FButton := nil;
  end;

  FreeAndNil(FOwner);

  FOnClickCallback := 0;
  FOnSelectedChangedCallback := 0;
end;

destructor TCWSRailButton.Destroy;
begin
  DestroyRailButton;
  inherited;
end;

procedure TCWSRailButton.SetPosition(X, Y: Single);
begin
  RequireButton.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSRailButton.SetBounds(X, Y, AWidth, AHeight: Single);
var
  B: TCWSFMXRailButton;
begin
  B := RequireButton;

  B.Position.Point := TPointF.Create(X, Y);
  B.Width := AWidth;
  B.Height := AHeight;
end;

procedure TCWSRailButton.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
     (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid rail button alignment.');

  RequireButton.Align := TAlignLayout(AValue);
end;

procedure TCWSRailButton.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid rail button anchors.');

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

procedure TCWSRailButton.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  B: TCWSFMXRailButton;
begin
  B := RequireButton;

  B.Margins.Left := ALeft;
  B.Margins.Top := ATop;
  B.Margins.Right := ARight;
  B.Margins.Bottom := ABottom;
end;

procedure TCWSRailButton.SetText(const AValue: WideString);
begin
  RequireButton.Text := AValue;
end;

procedure TCWSRailButton.SetIconGlyph(const AValue: WideString);
begin
  RequireButton.Icon.Glyph := AValue;
end;

procedure TCWSRailButton.SetIconFontFamily(const AValue: WideString);
var
  B: TCWSFMXRailButton;
begin
  B := RequireButton;

  B.Icon.FontFamily := AValue;
  B.SelectedIcon.FontFamily := AValue;
end;

procedure TCWSRailButton.SetSelectedIconGlyph(const AValue: WideString);
begin
  RequireButton.SelectedIcon.Glyph := AValue;
end;

procedure TCWSRailButton.SetSelectedIconFontFamily(
  const AValue: WideString);
begin
  RequireButton.SelectedIcon.FontFamily := AValue;
end;

procedure TCWSRailButton.SetGroupName(const AValue: WideString);
begin
  RequireButton.GroupName := AValue;
end;

procedure TCWSRailButton.SetSelected(AValue: Boolean);
begin
  RequireButton.IsSelected := AValue;
end;

function TCWSRailButton.GetSelected: Boolean;
begin
  Result := RequireButton.IsSelected;
end;

procedure TCWSRailButton.SetButtonSize(AValue: Integer);
begin
  case AValue of
    0:
      RequireButton.ButtonSize := rbsCompact;

    1:
      RequireButton.ButtonSize := rbsStandard;

    2:
      RequireButton.ButtonSize := rbsLarge;

    3:
      RequireButton.ButtonSize := rbsCustom;
  else
    raise Exception.Create('Invalid CWStudio rail button size.');
  end;
end;

procedure TCWSRailButton.SetPillPosition(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXRailPillPosition))) or
     (AValue > Ord(High(TCWSFMXRailPillPosition))) then
    raise Exception.Create('Invalid rail button pill position.');

  RequireButton.PillPosition := TCWSFMXRailPillPosition(AValue);
end;

procedure TCWSRailButton.SetHideTextWhenSelected(
  AValue: Boolean);
begin
  RequireButton.HideTextWhenSelected := AValue;
end;

procedure TCWSRailButton.SetIconSize(AValue: Single);
begin
  RequireButton.IconSize := AValue;
end;

procedure TCWSRailButton.SetFontSize(AValue: Single);
begin
  RequireButton.FontSize := AValue;
end;

procedure TCWSRailButton.SetShowBadge(AValue: Boolean);
begin
  RequireButton.ShowBadge := AValue;
end;

procedure TCWSRailButton.SetAccentColor(AValue: Cardinal);
begin
  RequireButton.AccentColor := TAlphaColor(AValue);
end;

procedure TCWSRailButton.SetAnimations(AValue: Boolean);
begin
  RequireButton.Animations := AValue;
end;

procedure TCWSRailButton.SetEnabled(AValue: Boolean);
begin
  RequireButton.Enabled := AValue;
end;

procedure TCWSRailButton.SetVisible(AValue: Boolean);
begin
  RequireButton.Visible := AValue;
end;

procedure TCWSRailButton.SetOnClick(ACallback: NativeInt);
begin
  FOnClickCallback := ACallback;
  ApplyOnClick;
end;

procedure TCWSRailButton.SetOnSelectedChanged(ACallback: NativeInt);
begin
  FOnSelectedChangedCallback := ACallback;
  ApplyOnSelectedChanged;
end;

procedure TCWSRailButton.Click;
begin
  RequireButton.Click;
end;

procedure TCWSRailButton.AssignIcon(AIcon: TCWSFMXIcon);
begin
  if AIcon = nil then
    RequireButton.Icon.Clear
  else
    RequireButton.Icon.Assign(AIcon);
end;

procedure TCWSRailButton.AssignSelectedIcon(AIcon: TCWSFMXIcon);
begin
  if AIcon = nil then
    RequireButton.SelectedIcon.Clear
  else
    RequireButton.SelectedIcon.Assign(AIcon);
end;

procedure AssignIconToRailButton(const ARailButton: ICWSRailButton;
  AIcon: TCWSFMXIcon);
var
  ButtonAccess: ICWSRailButtonIconAccess;
begin
  if ARailButton = nil then
    raise Exception.Create('A rail button is required to apply the icon.');

  if not Supports(ARailButton, ICWSRailButtonIconAccess, ButtonAccess) then
    raise Exception.Create(
      'The target does not support CWStudio rail button icons.');

  ButtonAccess.AssignIcon(AIcon);
end;

procedure AssignSelectedIconToRailButton(const ARailButton: ICWSRailButton;
  AIcon: TCWSFMXIcon);
var
  ButtonAccess: ICWSRailButtonIconAccess;
begin
  if ARailButton = nil then
    raise Exception.Create(
      'A rail button is required to apply the selected icon.');

  if not Supports(ARailButton, ICWSRailButtonIconAccess, ButtonAccess) then
    raise Exception.Create(
      'The target does not support CWStudio rail button icons.');

  ButtonAccess.AssignSelectedIcon(AIcon);
end;

function InitCWSRailButton: ICWSRailButton;
begin
  Result := TCWSRailButton.Create;
end;

exports
  InitCWSRailButton;

end.
