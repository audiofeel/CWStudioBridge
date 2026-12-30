unit CWSBridge.ToggleSwitch;

interface

uses
  System.Classes,
  CWSFMX.WinUI.ToggleSwitch;

type
  ICWSToggleSwitch = interface(IUnknown)
    ['{C9A6E5B4-7D31-4F82-9B63-1D8A5E2C740F}']
    procedure CreateToggleSwitch(AParent: NativeInt); stdcall;
    procedure DestroyToggleSwitch; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetOnText(const AValue: WideString); stdcall;
    procedure SetOffText(const AValue: WideString); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetRightAlignedCompact(AValue: Boolean); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetIsOn(AValue: Boolean); stdcall;
    function GetIsOn: Boolean; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
  end;

  TCWSToggleSwitch = class;

  TCWSToggleSwitchOwner = class(TComponent)
  private
    FWrapper: TCWSToggleSwitch;
  public
    destructor Destroy; override;
  end;

  TCWSToggleSwitchChangeCallback = procedure; stdcall;

  TCWSToggleSwitch = class(TInterfacedObject, ICWSToggleSwitch)
  private
    FToggleSwitch: TCWSFMXToggleSwitch;
    FOwner: TCWSToggleSwitchOwner;
    FOnChangeCallback: NativeInt;

    function RequireToggleSwitch: TCWSFMXToggleSwitch;
    procedure ApplyOnChange;
    procedure ToggleSwitchChange(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateToggleSwitch(AParent: NativeInt); stdcall;
    procedure DestroyToggleSwitch; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetOnText(const AValue: WideString); stdcall;
    procedure SetOffText(const AValue: WideString); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetRightAlignedCompact(AValue: Boolean); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetIsOn(AValue: Boolean); stdcall;
    function GetIsOn: Boolean; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
  end;

function InitCWSToggleSwitch: ICWSToggleSwitch; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSToggleSwitchOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FToggleSwitch := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnChangeCallback := 0;
  end;

  inherited;
end;

function TCWSToggleSwitch.RequireToggleSwitch: TCWSFMXToggleSwitch;
begin
  if FToggleSwitch = nil then
    raise Exception.Create('CWStudio toggle switch has not been created.');

  Result := FToggleSwitch;
end;

procedure TCWSToggleSwitch.ApplyOnChange;
begin
  if FToggleSwitch = nil then
    Exit;

  if FOnChangeCallback = 0 then
    FToggleSwitch.OnChange := nil
  else
    FToggleSwitch.OnChange := ToggleSwitchChange;
end;

procedure TCWSToggleSwitch.ToggleSwitchChange(Sender: TObject);
var
  Callback: TCWSToggleSwitchChangeCallback;
begin
  if FOnChangeCallback = 0 then
    Exit;

  Callback := TCWSToggleSwitchChangeCallback(Pointer(FOnChangeCallback));
  Callback;
end;

procedure TCWSToggleSwitch.CreateToggleSwitch(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FToggleSwitch <> nil then
    raise Exception.Create('CWStudio toggle switch has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSToggleSwitchOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FToggleSwitch := TCWSFMXToggleSwitch.Create(TComponent(ParentObject));
    FToggleSwitch.Parent := ParentObject;
    ApplyOnChange;
  except
    if FToggleSwitch <> nil then
    begin
      FToggleSwitch.OnChange := nil;
      FToggleSwitch.Free;
      FToggleSwitch := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSToggleSwitch.DestroyToggleSwitch;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FToggleSwitch <> nil then
  begin
    FToggleSwitch.OnChange := nil;
    FToggleSwitch.Free;
    FToggleSwitch := nil;
  end;

  FreeAndNil(FOwner);
  FOnChangeCallback := 0;
end;

destructor TCWSToggleSwitch.Destroy;
begin
  DestroyToggleSwitch;
  inherited;
end;

procedure TCWSToggleSwitch.SetPosition(X, Y: Single);
begin
  RequireToggleSwitch.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSToggleSwitch.SetBounds(X, Y, AWidth, AHeight: Single);
var
  S: TCWSFMXToggleSwitch;
begin
  S := RequireToggleSwitch;
  S.Position.Point := TPointF.Create(X, Y);
  S.Width := AWidth;
  S.Height := AHeight;
end;

procedure TCWSToggleSwitch.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid toggle switch alignment.');

  RequireToggleSwitch.Align := TAlignLayout(AValue);
end;

procedure TCWSToggleSwitch.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid toggle switch anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireToggleSwitch.Anchors := Anchors;
end;

procedure TCWSToggleSwitch.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  S: TCWSFMXToggleSwitch;
begin
  S := RequireToggleSwitch;
  S.Margins.Left := ALeft;
  S.Margins.Top := ATop;
  S.Margins.Right := ARight;
  S.Margins.Bottom := ABottom;
end;

procedure TCWSToggleSwitch.SetAutoSize(AValue: Boolean);
begin
  RequireToggleSwitch.AutoSize := AValue;
end;

procedure TCWSToggleSwitch.SetAnimations(AValue: Boolean);
begin
  RequireToggleSwitch.Animations := AValue;
end;

procedure TCWSToggleSwitch.SetText(const AValue: WideString);
begin
  RequireToggleSwitch.Text := AValue;
end;

procedure TCWSToggleSwitch.SetOnText(const AValue: WideString);
begin
  RequireToggleSwitch.OnText := AValue;
end;

procedure TCWSToggleSwitch.SetOffText(const AValue: WideString);
begin
  RequireToggleSwitch.OffText := AValue;
end;

procedure TCWSToggleSwitch.SetAccentColor(AValue: Cardinal);
begin
  RequireToggleSwitch.AccentColor := TAlphaColor(AValue);
end;

procedure TCWSToggleSwitch.SetRightAlignedCompact(AValue: Boolean);
begin
  RequireToggleSwitch.RightAlignedCompact := AValue;
end;

procedure TCWSToggleSwitch.SetTextColor(AValue: Cardinal);
begin
  RequireToggleSwitch.TextColor := TAlphaColor(AValue);
end;

procedure TCWSToggleSwitch.SetIsOn(AValue: Boolean);
begin
  RequireToggleSwitch.IsOn := AValue;
end;

function TCWSToggleSwitch.GetIsOn: Boolean;
begin
  Result := RequireToggleSwitch.IsOn;
end;

procedure TCWSToggleSwitch.SetEnabled(AValue: Boolean);
begin
  RequireToggleSwitch.Enabled := AValue;
end;

procedure TCWSToggleSwitch.SetVisible(AValue: Boolean);
begin
  RequireToggleSwitch.Visible := AValue;
end;

procedure TCWSToggleSwitch.SetOnChange(ACallback: NativeInt);
begin
  FOnChangeCallback := ACallback;
  ApplyOnChange;
end;

function InitCWSToggleSwitch: ICWSToggleSwitch;
begin
  Result := TCWSToggleSwitch.Create;
end;

exports
  InitCWSToggleSwitch;

end.
