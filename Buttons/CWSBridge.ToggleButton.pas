unit CWSBridge.ToggleButton;

interface

uses
  System.Classes,
  CWSFMX.WinUI.ToggleButton;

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
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetButtonStyle(AValue: Integer); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetChecked(AValue: Boolean); stdcall;
    function GetChecked: Boolean; stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
  end;

  TCWSToggleButton = class;

  TCWSToggleButtonOwner = class(TComponent)
  private
    FWrapper: TCWSToggleButton;
  public
    destructor Destroy; override;
  end;

  TCWSToggleButtonClickCallback = procedure; stdcall;

  TCWSToggleButton = class(TInterfacedObject, ICWSToggleButton)
  private
    FButton: TCWSFMXToggleButton;
    FOwner: TCWSToggleButtonOwner;
    FOnClickCallback: NativeInt;

    function RequireButton: TCWSFMXToggleButton;
    procedure ApplyOnClick;
    procedure ButtonClick(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateToggleButton(AParent: NativeInt); stdcall;
    procedure DestroyToggleButton; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetButtonStyle(AValue: Integer); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetChecked(AValue: Boolean); stdcall;
    function GetChecked: Boolean; stdcall;
    procedure SetOnClick(ACallback: NativeInt); stdcall;
  end;

function InitCWSToggleButton: ICWSToggleButton; stdcall;

implementation

uses
  System.SysUtils, System.Types, System.UITypes,
  FMX.Types,
  CWSFMX.WinUI.Button;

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
    raise Exception.Create('CWStudio toggle button has not been created.');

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

procedure TCWSToggleButton.ButtonClick(Sender: TObject);
var
  Callback: TCWSToggleButtonClickCallback;
begin
  if FOnClickCallback = 0 then
    Exit;

  Callback := TCWSToggleButtonClickCallback(Pointer(FOnClickCallback));
  Callback;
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

procedure TCWSToggleButton.SetBounds(X, Y, AWidth, AHeight: Single);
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

procedure TCWSToggleButton.SetAutoSize(AValue: Boolean);
begin
  RequireButton.AutoSize := AValue;
end;

procedure TCWSToggleButton.SetText(const AValue: WideString);
begin
  RequireButton.Text := AValue;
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

procedure TCWSToggleButton.SetEnabled(AValue: Boolean);
begin
  RequireButton.Enabled := AValue;
end;

procedure TCWSToggleButton.SetVisible(AValue: Boolean);
begin
  RequireButton.Visible := AValue;
end;

procedure TCWSToggleButton.SetChecked(AValue: Boolean);
begin
  RequireButton.Checked := AValue;
end;

function TCWSToggleButton.GetChecked: Boolean;
begin
  Result := RequireButton.Checked;
end;

procedure TCWSToggleButton.SetOnClick(ACallback: NativeInt);
begin
  FOnClickCallback := ACallback;
  ApplyOnClick;
end;

function InitCWSToggleButton: ICWSToggleButton;
begin
  Result := TCWSToggleButton.Create;
end;

exports
  InitCWSToggleButton;

end.
