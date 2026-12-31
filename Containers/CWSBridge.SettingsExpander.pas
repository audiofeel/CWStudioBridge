unit CWSBridge.SettingsExpander;

interface

uses
  System.Classes,
  FMX.Types,
  CWSFMX.WinUI.SettingsCard,
  CWSFMX.WinUI.Icon;

type
  ICWSSettingsExpander = interface(IUnknown)
    ['{C84F2A71-5D93-4B06-8E21-A7C5D3409F62}']
    procedure CreateSettingsExpander(AParent: NativeInt); stdcall;
    procedure DestroySettingsExpander; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetDescription(const AValue: WideString); stdcall;
    procedure SetIconGlyph(const AValue: WideString); stdcall;
    procedure SetIconFontFamily(const AValue: WideString); stdcall;
    procedure SetIsExpanded(AValue: Boolean); stdcall;
    function GetIsExpanded: Boolean; stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    function AddItem(const AHeader, ADescription: WideString)
      : TFmxObject; stdcall;
    function GetItem(AIndex: Integer): TFmxObject; stdcall;
    function GetItemCount: Integer; stdcall;
    function GetCollapsedHeight: Single; stdcall;
    function GetExpandedHeight: Single; stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetCanFocus(AValue: Boolean); stdcall;
    procedure SetTabStop(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnExpandedChanged(ACallback: NativeInt); stdcall;
  end;

  ICWSSettingsExpanderIconAccess = interface(IUnknown)
    ['{3B1F9D72-6A84-4C25-9E31-7D5A2F80B641}']
    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

  TCWSSettingsExpander = class;

  TCWSSettingsExpanderOwner = class(TComponent)
  private
    FWrapper: TCWSSettingsExpander;
  public
    destructor Destroy; override;
  end;

  TCWSSettingsExpanderCallback = procedure; stdcall;

  TCWSSettingsExpander = class(
    TInterfacedObject,
    ICWSSettingsExpander,
    ICWSSettingsExpanderIconAccess)
  private
    FSettingsExpander: TCWSFMXSettingsExpander;
    FOwner: TCWSSettingsExpanderOwner;
    FOnExpandedChangedCallback: NativeInt;

    function RequireSettingsExpander: TCWSFMXSettingsExpander;
    procedure ApplyOnExpandedChanged;
    procedure SettingsExpanderExpandedChanged(Sender: TObject);

  public
    destructor Destroy; override;

    procedure CreateSettingsExpander(AParent: NativeInt); stdcall;
    procedure DestroySettingsExpander; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetDescription(const AValue: WideString); stdcall;
    procedure SetIconGlyph(const AValue: WideString); stdcall;
    procedure SetIconFontFamily(const AValue: WideString); stdcall;
    procedure SetIsExpanded(AValue: Boolean); stdcall;
    function GetIsExpanded: Boolean; stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    function AddItem(const AHeader, ADescription: WideString)
      : TFmxObject; stdcall;
    function GetItem(AIndex: Integer): TFmxObject; stdcall;
    function GetItemCount: Integer; stdcall;
    function GetCollapsedHeight: Single; stdcall;
    function GetExpandedHeight: Single; stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetCanFocus(AValue: Boolean); stdcall;
    procedure SetTabStop(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnExpandedChanged(ACallback: NativeInt); stdcall;

    procedure AssignIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

procedure AssignIconToSettingsExpander(const AExpander: ICWSSettingsExpander;
  AIcon: TCWSFMXIcon);

function InitCWSSettingsExpander: ICWSSettingsExpander; stdcall;

implementation

uses
  System.UITypes,
  System.Types,
  System.SysUtils;

destructor TCWSSettingsExpanderOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FSettingsExpander := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnExpandedChangedCallback := 0;
  end;

  inherited;
end;

function TCWSSettingsExpander.RequireSettingsExpander:
  TCWSFMXSettingsExpander;
begin
  if FSettingsExpander = nil then
    raise Exception.Create(
      'CWStudio settings expander has not been created.');

  Result := FSettingsExpander;
end;

procedure TCWSSettingsExpander.ApplyOnExpandedChanged;
begin
  if FSettingsExpander = nil then
    Exit;

  if FOnExpandedChangedCallback = 0 then
    FSettingsExpander.OnExpandedChanged := nil
  else
    FSettingsExpander.OnExpandedChanged :=
      SettingsExpanderExpandedChanged;
end;

procedure TCWSSettingsExpander.SettingsExpanderExpandedChanged(
  Sender: TObject);
var
  Callback: TCWSSettingsExpanderCallback;
begin
  if FOnExpandedChangedCallback = 0 then
    Exit;

  Callback := TCWSSettingsExpanderCallback(Pointer(FOnExpandedChangedCallback));

  Callback;
end;

procedure TCWSSettingsExpander.CreateSettingsExpander(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FSettingsExpander <> nil then
    raise Exception.Create(
      'CWStudio settings expander has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));

  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSSettingsExpanderOwner.Create(TComponent(ParentObject));

  FOwner.FWrapper := Self;

  try
    FSettingsExpander := TCWSFMXSettingsExpander.Create(
      TComponent(ParentObject));

    FSettingsExpander.Parent := ParentObject;

    ApplyOnExpandedChanged;
  except
    if FSettingsExpander <> nil then
    begin
      FSettingsExpander.OnExpandedChanged := nil;
      FSettingsExpander.Free;
      FSettingsExpander := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSSettingsExpander.DestroySettingsExpander;
var
  I: Integer;
  E: TCWSFMXSettingsExpander;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  E := FSettingsExpander;

  if E <> nil then
  begin
    E.OnExpandedChanged := nil;

    for I := E.ItemsHost.ChildrenCount - 1 downto 0 do
      E.ItemsHost.Children[I].Free;

    E.Free;
    FSettingsExpander := nil;
  end;

  FreeAndNil(FOwner);
  FOnExpandedChangedCallback := 0;
end;

destructor TCWSSettingsExpander.Destroy;
begin
  DestroySettingsExpander;
  inherited;
end;

function TCWSSettingsExpander.GetHandle: TFmxObject;
begin
  Result := RequireSettingsExpander;
end;

procedure TCWSSettingsExpander.SetPosition(X, Y: Single);
begin
  RequireSettingsExpander.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSSettingsExpander.SetSize(AWidth, AHeight: Single);
var
  E: TCWSFMXSettingsExpander;
begin
  E := RequireSettingsExpander;

  E.Width := AWidth;
  E.Height := AHeight;
end;

procedure TCWSSettingsExpander.SetBounds(X, Y, AWidth, AHeight: Single);
var
  E: TCWSFMXSettingsExpander;
begin
  E := RequireSettingsExpander;

  E.Position.Point := TPointF.Create(X, Y);
  E.Width := AWidth;
  E.Height := AHeight;
end;

procedure TCWSSettingsExpander.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
     (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create(
      'Invalid settings expander alignment.');

  RequireSettingsExpander.Align := TAlignLayout(AValue);
end;

procedure TCWSSettingsExpander.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create(
      'Invalid settings expander anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireSettingsExpander.Anchors := Anchors;
end;

procedure TCWSSettingsExpander.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  E: TCWSFMXSettingsExpander;
begin
  E := RequireSettingsExpander;

  E.Margins.Left := ALeft;
  E.Margins.Top := ATop;
  E.Margins.Right := ARight;
  E.Margins.Bottom := ABottom;
end;

procedure TCWSSettingsExpander.SetHeader(const AValue: WideString);
begin
  RequireSettingsExpander.Header := AValue;
end;

procedure TCWSSettingsExpander.SetDescription(const AValue: WideString);
begin
  RequireSettingsExpander.Description := AValue;
end;

procedure TCWSSettingsExpander.SetIconGlyph(const AValue: WideString);
begin
  RequireSettingsExpander.Icon.Glyph := AValue;
end;

procedure TCWSSettingsExpander.SetIconFontFamily(const AValue: WideString);
begin
  RequireSettingsExpander.Icon.FontFamily := AValue;
end;

procedure TCWSSettingsExpander.SetIsExpanded(AValue: Boolean);
begin
  RequireSettingsExpander.IsExpanded := AValue;
end;

function TCWSSettingsExpander.GetIsExpanded: Boolean;
begin
  Result := RequireSettingsExpander.IsExpanded;
end;

procedure TCWSSettingsExpander.SetAnimations(AValue: Boolean);
begin
  RequireSettingsExpander.Animations := AValue;
end;

function TCWSSettingsExpander.AddItem(
  const AHeader, ADescription: WideString): TFmxObject;
begin
  Result := RequireSettingsExpander.AddItem(
    AHeader, ADescription);
end;

function TCWSSettingsExpander.GetItem(AIndex: Integer): TFmxObject;
var
  E: TCWSFMXSettingsExpander;
begin
  E := RequireSettingsExpander;

  if (AIndex < 0) or (AIndex >= E.ItemCount) then
    raise EArgumentOutOfRangeException.CreateFmt(
      'Settings expander item index %d is out of range.', [AIndex]);

  Result := E.Items[AIndex];
end;

function TCWSSettingsExpander.GetItemCount: Integer;
begin
  Result := RequireSettingsExpander.ItemCount;
end;

function TCWSSettingsExpander.GetCollapsedHeight: Single;
begin
  Result := RequireSettingsExpander.CollapsedHeight;
end;

function TCWSSettingsExpander.GetExpandedHeight: Single;
begin
  Result := RequireSettingsExpander.ExpandedHeight;
end;

procedure TCWSSettingsExpander.SetTextColor(AValue: Cardinal);
begin
  RequireSettingsExpander.TextColor := TAlphaColor(AValue);
end;

procedure TCWSSettingsExpander.SetCanFocus(AValue: Boolean);
begin
  RequireSettingsExpander.CanFocus := AValue;
end;

procedure TCWSSettingsExpander.SetTabStop(AValue: Boolean);
begin
  RequireSettingsExpander.TabStop := AValue;
end;

procedure TCWSSettingsExpander.SetEnabled(AValue: Boolean);
begin
  RequireSettingsExpander.Enabled := AValue;
end;

procedure TCWSSettingsExpander.SetVisible(AValue: Boolean);
begin
  RequireSettingsExpander.Visible := AValue;
end;

procedure TCWSSettingsExpander.SetOnExpandedChanged(
  ACallback: NativeInt);
begin
  FOnExpandedChangedCallback := ACallback;
  ApplyOnExpandedChanged;
end;

procedure TCWSSettingsExpander.AssignIcon(AIcon: TCWSFMXIcon);
begin
  if AIcon = nil then
    RequireSettingsExpander.Icon.Clear
  else
    RequireSettingsExpander.Icon.Assign(AIcon);
end;

procedure AssignIconToSettingsExpander(const AExpander: ICWSSettingsExpander;
  AIcon: TCWSFMXIcon);
var
  ExpanderAccess: ICWSSettingsExpanderIconAccess;
begin
  if AExpander = nil then
    raise Exception.Create(
      'A settings expander is required to apply the icon.');

  if not Supports(AExpander, ICWSSettingsExpanderIconAccess,ExpanderAccess) then
    raise Exception.Create(
      'The target does not support CWStudio settings expander icons.');

  ExpanderAccess.AssignIcon(AIcon);
end;

function InitCWSSettingsExpander: ICWSSettingsExpander;
begin
  Result := TCWSSettingsExpander.Create;
end;

exports
  InitCWSSettingsExpander;

end.
