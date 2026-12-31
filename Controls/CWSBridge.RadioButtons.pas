unit CWSBridge.RadioButtons;

interface

uses
  System.Classes,
  CWSFMX.WinUI.RadioButton;

type
  ICWSRadioButtons = interface(IUnknown)
    ['{73F9C2A1-5E64-4D8B-9B21-C76A0F3E8D52}']
    procedure CreateRadioButtons(AParent: NativeInt); stdcall;
    procedure DestroyRadioButtons; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure AddItem(const AValue: WideString); stdcall;
    procedure ClearItems; stdcall;
    procedure SetItemIndex(AValue: Integer); stdcall;
    function GetItemIndex: Integer; stdcall;
    procedure SetMaxColumns(AValue: Integer); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSRadioButtons = class;

  TCWSRadioButtonsOwner = class(TComponent)
  private
    FWrapper: TCWSRadioButtons;
  public
    destructor Destroy; override;
  end;

  TCWSRadioButtonsChangeCallback = procedure; stdcall;

  TCWSRadioButtons = class(TInterfacedObject, ICWSRadioButtons)
  private
    FRadioButtons: TCWSFMXRadioButtons;
    FOwner: TCWSRadioButtonsOwner;
    FOnChangeCallback: NativeInt;

    function RequireRadioButtons: TCWSFMXRadioButtons;
    procedure ApplyOnChange;
    procedure RadioButtonsChange(Sender: TObject);

  public
    destructor Destroy; override;

    procedure CreateRadioButtons(AParent: NativeInt); stdcall;
    procedure DestroyRadioButtons; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure AddItem(const AValue: WideString); stdcall;
    procedure ClearItems; stdcall;
    procedure SetItemIndex(AValue: Integer); stdcall;
    function GetItemIndex: Integer; stdcall;
    procedure SetMaxColumns(AValue: Integer); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSRadioButtons: ICWSRadioButtons; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSRadioButtonsOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FRadioButtons := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnChangeCallback := 0;
  end;

  inherited;
end;

function TCWSRadioButtons.RequireRadioButtons: TCWSFMXRadioButtons;
begin
  if FRadioButtons = nil then
    raise Exception.Create('CWStudio radio buttons have not been created.');

  Result := FRadioButtons;
end;

procedure TCWSRadioButtons.ApplyOnChange;
begin
  if FRadioButtons = nil then
    Exit;

  if FOnChangeCallback = 0 then
    FRadioButtons.OnChange := nil
  else
    FRadioButtons.OnChange := RadioButtonsChange;
end;

procedure TCWSRadioButtons.RadioButtonsChange(Sender: TObject);
var
  Callback: TCWSRadioButtonsChangeCallback;
begin
  if FOnChangeCallback = 0 then
    Exit;

  Callback := TCWSRadioButtonsChangeCallback(Pointer(FOnChangeCallback));
  Callback;
end;

procedure TCWSRadioButtons.CreateRadioButtons(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FRadioButtons <> nil then
    raise Exception.Create('CWStudio radio buttons have already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSRadioButtonsOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FRadioButtons := TCWSFMXRadioButtons.Create(TComponent(ParentObject));
    FRadioButtons.Parent := ParentObject;
    ApplyOnChange;
  except
    if FRadioButtons <> nil then
    begin
      FRadioButtons.OnChange := nil;
      FRadioButtons.Free;
      FRadioButtons := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSRadioButtons.DestroyRadioButtons;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FRadioButtons <> nil then
  begin
    FRadioButtons.OnChange := nil;
    FRadioButtons.Free;
    FRadioButtons := nil;
  end;

  FreeAndNil(FOwner);
  FOnChangeCallback := 0;
end;

destructor TCWSRadioButtons.Destroy;
begin
  DestroyRadioButtons;
  inherited;
end;

procedure TCWSRadioButtons.SetPosition(X, Y: Single);
begin
  RequireRadioButtons.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSRadioButtons.SetSize(AWidth, AHeight: Single);
var
  B: TCWSFMXRadioButtons;
begin
  B := RequireRadioButtons;
  B.Width := AWidth;
  B.Height := AHeight;
end;

procedure TCWSRadioButtons.SetBounds(X, Y, AWidth, AHeight: Single);
var
  B: TCWSFMXRadioButtons;
begin
  B := RequireRadioButtons;
  B.Position.Point := TPointF.Create(X, Y);
  B.Width := AWidth;
  B.Height := AHeight;
end;

procedure TCWSRadioButtons.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid radio buttons alignment.');

  RequireRadioButtons.Align := TAlignLayout(AValue);
end;

procedure TCWSRadioButtons.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid radio buttons anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireRadioButtons.Anchors := Anchors;
end;

procedure TCWSRadioButtons.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  B: TCWSFMXRadioButtons;
begin
  B := RequireRadioButtons;
  B.Margins.Left := ALeft;
  B.Margins.Top := ATop;
  B.Margins.Right := ARight;
  B.Margins.Bottom := ABottom;
end;

procedure TCWSRadioButtons.SetAutoSize(AValue: Boolean);
begin
  RequireRadioButtons.AutoSize := AValue;
end;

procedure TCWSRadioButtons.SetHeader(const AValue: WideString);
begin
  RequireRadioButtons.Header := AValue;
end;

procedure TCWSRadioButtons.AddItem(const AValue: WideString);
begin
  RequireRadioButtons.Items.Add(AValue);
end;

procedure TCWSRadioButtons.ClearItems;
begin
  RequireRadioButtons.Items.Clear;
end;

procedure TCWSRadioButtons.SetItemIndex(AValue: Integer);
begin
  RequireRadioButtons.ItemIndex := AValue;
end;

function TCWSRadioButtons.GetItemIndex: Integer;
begin
  Result := RequireRadioButtons.ItemIndex;
end;

procedure TCWSRadioButtons.SetMaxColumns(AValue: Integer);
begin
  RequireRadioButtons.MaxColumns := AValue;
end;

procedure TCWSRadioButtons.SetTextColor(AValue: Cardinal);
begin
  RequireRadioButtons.TextColor := TAlphaColor(AValue);
end;

procedure TCWSRadioButtons.SetAccentColor(AValue: Cardinal);
begin
  RequireRadioButtons.AccentColor := TAlphaColor(AValue);
end;

procedure TCWSRadioButtons.SetAnimations(AValue: Boolean);
begin
  RequireRadioButtons.Animations := AValue;
end;

procedure TCWSRadioButtons.SetOnChange(ACallback: NativeInt);
begin
  FOnChangeCallback := ACallback;
  ApplyOnChange;
end;

procedure TCWSRadioButtons.SetEnabled(AValue: Boolean);
begin
  RequireRadioButtons.Enabled := AValue;
end;

procedure TCWSRadioButtons.SetVisible(AValue: Boolean);
begin
  RequireRadioButtons.Visible := AValue;
end;

function InitCWSRadioButtons: ICWSRadioButtons;
begin
  Result := TCWSRadioButtons.Create;
end;

exports
  InitCWSRadioButtons;

end.
