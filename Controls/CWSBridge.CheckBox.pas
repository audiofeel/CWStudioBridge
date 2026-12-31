unit CWSBridge.CheckBox;

interface

uses
  System.Classes,
  CWSFMX.WinUI.CheckBox;

type
  ICWSCheckBox = interface(IUnknown)
    ['{E76C87E5-4A2D-4D9C-9C12-B6E1A3F570D8}']
    procedure CreateCheckBox(AParent: NativeInt); stdcall;
    procedure DestroyCheckBox; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetAllowGrayed(AValue: Boolean); stdcall;
    procedure SetChecked(AValue: Boolean); stdcall;
    function GetChecked: Boolean; stdcall;
    procedure SetState(AValue: Integer); stdcall;
    function GetState: Integer; stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSCheckBox = class;

  TCWSCheckBoxOwner = class(TComponent)
  private
    FWrapper: TCWSCheckBox;
  public
    destructor Destroy; override;
  end;

  TCWSCheckBoxChangeCallback = procedure; stdcall;

  TCWSCheckBox = class(TInterfacedObject, ICWSCheckBox)
  private
    FCheckBox: TCWSFMXCheckBox;
    FOwner: TCWSCheckBoxOwner;
    FOnChangeCallback: NativeInt;

    function RequireCheckBox: TCWSFMXCheckBox;
    procedure ApplyOnChange;
    procedure CheckBoxChange(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateCheckBox(AParent: NativeInt); stdcall;
    procedure DestroyCheckBox; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetAllowGrayed(AValue: Boolean); stdcall;
    procedure SetChecked(AValue: Boolean); stdcall;
    function GetChecked: Boolean; stdcall;
    procedure SetState(AValue: Integer); stdcall;
    function GetState: Integer; stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSCheckBox: ICWSCheckBox; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSCheckBoxOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FCheckBox := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnChangeCallback := 0;
  end;

  inherited;
end;

function TCWSCheckBox.RequireCheckBox: TCWSFMXCheckBox;
begin
  if FCheckBox = nil then
    raise Exception.Create('CWStudio check box has not been created.');

  Result := FCheckBox;
end;

procedure TCWSCheckBox.ApplyOnChange;
begin
  if FCheckBox = nil then
    Exit;

  if FOnChangeCallback = 0 then
    FCheckBox.OnChange := nil
  else
    FCheckBox.OnChange := CheckBoxChange;
end;

procedure TCWSCheckBox.CheckBoxChange(Sender: TObject);
var
  Callback: TCWSCheckBoxChangeCallback;
begin
  if FOnChangeCallback = 0 then
    Exit;

  Callback := TCWSCheckBoxChangeCallback(Pointer(FOnChangeCallback));
  Callback;
end;

procedure TCWSCheckBox.CreateCheckBox(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FCheckBox <> nil then
    raise Exception.Create('CWStudio check box has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSCheckBoxOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FCheckBox := TCWSFMXCheckBox.Create(TComponent(ParentObject));
    FCheckBox.Parent := ParentObject;
    ApplyOnChange;
  except
    if FCheckBox <> nil then
    begin
      FCheckBox.OnChange := nil;
      FCheckBox.Free;
      FCheckBox := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSCheckBox.DestroyCheckBox;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FCheckBox <> nil then
  begin
    FCheckBox.OnChange := nil;
    FCheckBox.Free;
    FCheckBox := nil;
  end;

  FreeAndNil(FOwner);
  FOnChangeCallback := 0;
end;

destructor TCWSCheckBox.Destroy;
begin
  DestroyCheckBox;
  inherited;
end;

procedure TCWSCheckBox.SetPosition(X, Y: Single);
begin
  RequireCheckBox.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSCheckBox.SetSize(AWidth, AHeight: Single);
var
  B: TCWSFMXCheckBox;
begin
  B := RequireCheckBox;
  B.Width := AWidth;
  B.Height := AHeight;
end;

procedure TCWSCheckBox.SetBounds(X, Y, AWidth, AHeight: Single);
var
  B: TCWSFMXCheckBox;
begin
  B := RequireCheckBox;
  B.Position.Point := TPointF.Create(X, Y);
  B.Width := AWidth;
  B.Height := AHeight;
end;

procedure TCWSCheckBox.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid check box alignment.');

  RequireCheckBox.Align := TAlignLayout(AValue);
end;

procedure TCWSCheckBox.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid check box anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireCheckBox.Anchors := Anchors;
end;

procedure TCWSCheckBox.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  B: TCWSFMXCheckBox;
begin
  B := RequireCheckBox;
  B.Margins.Left := ALeft;
  B.Margins.Top := ATop;
  B.Margins.Right := ARight;
  B.Margins.Bottom := ABottom;
end;

procedure TCWSCheckBox.SetAutoSize(AValue: Boolean);
begin
  RequireCheckBox.AutoSize := AValue;
end;

procedure TCWSCheckBox.SetAnimations(AValue: Boolean);
begin
  RequireCheckBox.Animations := AValue;
end;

procedure TCWSCheckBox.SetText(const AValue: WideString);
begin
  RequireCheckBox.Text := AValue;
end;

procedure TCWSCheckBox.SetTextColor(AValue: Cardinal);
begin
  RequireCheckBox.TextColor := TAlphaColor(AValue);
end;

procedure TCWSCheckBox.SetAccentColor(AValue: Cardinal);
begin
  RequireCheckBox.AccentColor := TAlphaColor(AValue);
end;

procedure TCWSCheckBox.SetEnabled(AValue: Boolean);
begin
  RequireCheckBox.Enabled := AValue;
end;

procedure TCWSCheckBox.SetVisible(AValue: Boolean);
begin
  RequireCheckBox.Visible := AValue;
end;

procedure TCWSCheckBox.SetAllowGrayed(AValue: Boolean);
begin
  RequireCheckBox.AllowGrayed := AValue;
end;

procedure TCWSCheckBox.SetChecked(AValue: Boolean);
begin
  RequireCheckBox.Checked := AValue;
end;

function TCWSCheckBox.GetChecked: Boolean;
begin
  Result := RequireCheckBox.Checked;
end;

procedure TCWSCheckBox.SetState(AValue: Integer);
begin
  case AValue of
    0:
      RequireCheckBox.State := ccsUnchecked;
    1:
      RequireCheckBox.State := ccsChecked;
    2:
      RequireCheckBox.State := ccsGrayed;
  else
    raise Exception.Create('Invalid CWStudio check box state.');
  end;
end;

function TCWSCheckBox.GetState: Integer;
begin
  Result := Ord(RequireCheckBox.State);
end;

procedure TCWSCheckBox.SetOnChange(ACallback: NativeInt);
begin
  FOnChangeCallback := ACallback;
  ApplyOnChange;
end;

function InitCWSCheckBox: ICWSCheckBox;
begin
  Result := TCWSCheckBox.Create;
end;

exports
  InitCWSCheckBox;

end.
