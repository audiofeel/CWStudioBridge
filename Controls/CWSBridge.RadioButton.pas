unit CWSBridge.RadioButton;

interface

uses
  System.Classes,
  CWSFMX.WinUI.RadioButton;

type
  ICWSRadioButton = interface(IUnknown)
    ['{4E7B93D1-8C25-4A60-AF31-6D92B5E70C48}']
    procedure CreateRadioButton(AParent: NativeInt); stdcall;
    procedure DestroyRadioButton; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetGroupName(const AValue: WideString); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetChecked(AValue: Boolean); stdcall;
    function GetChecked: Boolean; stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
  end;

  TCWSRadioButton = class;

  TCWSRadioButtonOwner = class(TComponent)
  private
    FWrapper: TCWSRadioButton;
  public
    destructor Destroy; override;
  end;

  TCWSRadioButtonChangeCallback = procedure; stdcall;

  TCWSRadioButton = class(TInterfacedObject, ICWSRadioButton)
  private
    FRadioButton: TCWSFMXRadioButton;
    FOwner: TCWSRadioButtonOwner;
    FOnChangeCallback: NativeInt;

    function RequireRadioButton: TCWSFMXRadioButton;
    procedure ApplyOnChange;
    procedure RadioButtonChange(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateRadioButton(AParent: NativeInt); stdcall;
    procedure DestroyRadioButton; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetGroupName(const AValue: WideString); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetChecked(AValue: Boolean); stdcall;
    function GetChecked: Boolean; stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
  end;

function InitCWSRadioButton: ICWSRadioButton; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSRadioButtonOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FRadioButton := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnChangeCallback := 0;
  end;

  inherited;
end;

function TCWSRadioButton.RequireRadioButton: TCWSFMXRadioButton;
begin
  if FRadioButton = nil then
    raise Exception.Create('CWStudio radio button has not been created.');

  Result := FRadioButton;
end;

procedure TCWSRadioButton.ApplyOnChange;
begin
  if FRadioButton = nil then
    Exit;

  if FOnChangeCallback = 0 then
    FRadioButton.OnChange := nil
  else
    FRadioButton.OnChange := RadioButtonChange;
end;

procedure TCWSRadioButton.RadioButtonChange(Sender: TObject);
var
  Callback: TCWSRadioButtonChangeCallback;
begin
  if FOnChangeCallback = 0 then
    Exit;

  Callback := TCWSRadioButtonChangeCallback(Pointer(FOnChangeCallback));
  Callback;
end;

procedure TCWSRadioButton.CreateRadioButton(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FRadioButton <> nil then
    raise Exception.Create('CWStudio radio button has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSRadioButtonOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FRadioButton := TCWSFMXRadioButton.Create(TComponent(ParentObject));
    FRadioButton.Parent := ParentObject;
    ApplyOnChange;
  except
    if FRadioButton <> nil then
    begin
      FRadioButton.OnChange := nil;
      FRadioButton.Free;
      FRadioButton := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSRadioButton.DestroyRadioButton;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FRadioButton <> nil then
  begin
    FRadioButton.OnChange := nil;
    FRadioButton.Free;
    FRadioButton := nil;
  end;

  FreeAndNil(FOwner);
  FOnChangeCallback := 0;
end;

destructor TCWSRadioButton.Destroy;
begin
  DestroyRadioButton;
  inherited;
end;

procedure TCWSRadioButton.SetPosition(X, Y: Single);
begin
  RequireRadioButton.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSRadioButton.SetBounds(X, Y, AWidth, AHeight: Single);
var
  B: TCWSFMXRadioButton;
begin
  B := RequireRadioButton;
  B.Position.Point := TPointF.Create(X, Y);
  B.Width := AWidth;
  B.Height := AHeight;
end;

procedure TCWSRadioButton.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid check box alignment.');

  RequireRadioButton.Align := TAlignLayout(AValue);
end;

procedure TCWSRadioButton.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid radio button anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireRadioButton.Anchors := Anchors;
end;

procedure TCWSRadioButton.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  B: TCWSFMXRadioButton;
begin
  B := RequireRadioButton;
  B.Margins.Left := ALeft;
  B.Margins.Top := ATop;
  B.Margins.Right := ARight;
  B.Margins.Bottom := ABottom;
end;

procedure TCWSRadioButton.SetAutoSize(AValue: Boolean);
begin
  RequireRadioButton.AutoSize := AValue;
end;

procedure TCWSRadioButton.SetAnimations(AValue: Boolean);
begin
  RequireRadioButton.Animations := AValue;
end;

procedure TCWSRadioButton.SetText(const AValue: WideString);
begin
  RequireRadioButton.Text := AValue;
end;

procedure TCWSRadioButton.SetTextColor(AValue: Cardinal);
begin
  RequireRadioButton.TextColor := TAlphaColor(AValue);
end;

procedure TCWSRadioButton.SetGroupName(const AValue: WideString);
begin
  RequireRadioButton.GroupName := AValue;
end;

procedure TCWSRadioButton.SetAccentColor(AValue: Cardinal);
begin
  RequireRadioButton.AccentColor := TAlphaColor(AValue);
end;

procedure TCWSRadioButton.SetEnabled(AValue: Boolean);
begin
  RequireRadioButton.Enabled := AValue;
end;

procedure TCWSRadioButton.SetVisible(AValue: Boolean);
begin
  RequireRadioButton.Visible := AValue;
end;

procedure TCWSRadioButton.SetChecked(AValue: Boolean);
begin
  RequireRadioButton.Checked := AValue;
end;

function TCWSRadioButton.GetChecked: Boolean;
begin
  Result := RequireRadioButton.Checked;
end;

procedure TCWSRadioButton.SetOnChange(ACallback: NativeInt);
begin
  FOnChangeCallback := ACallback;
  ApplyOnChange;
end;

function InitCWSRadioButton: ICWSRadioButton;
begin
  Result := TCWSRadioButton.Create;
end;

exports
  InitCWSRadioButton;

end.
