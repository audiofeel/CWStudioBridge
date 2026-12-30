unit CWSBridge.TextBox;

interface

uses
  System.Classes,
  CWSFMX.WinUI.TextBox;

type
  ICWSTextBox = interface(IUnknown)
    ['{A74F39C2-8D61-4B05-9E37-2C6A81F4B950}']
    procedure CreateTextBox(AParent: NativeInt); stdcall;
    procedure DestroyTextBox; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    function GetText: WideString; stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetPlaceholderText(const AValue: WideString); stdcall;
    procedure SetMaxLength(AValue: Integer); stdcall;
    procedure SetTextAlign(AValue: Integer); stdcall;
    procedure SetCharCase(AValue: Integer); stdcall;
    procedure SetReadOnly(AValue: Boolean); stdcall;
    procedure SetPassword(AValue: Boolean); stdcall;
    procedure SetShowClearButton(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SelectAll; stdcall;
    procedure SetOnChangeTracking(ACallback: NativeInt); stdcall;
    procedure SetOnClear(ACallback: NativeInt); stdcall;
  end;

  TCWSTextBox = class;

  TCWSTextBoxOwner = class(TComponent)
  private
    FWrapper: TCWSTextBox;
  public
    destructor Destroy; override;
  end;

  TCWSTextBoxChangeTrackingCallback = procedure; stdcall;
  TCWSTextBoxClearCallback = procedure; stdcall;

  TCWSTextBox = class(TInterfacedObject, ICWSTextBox)
  private
    FTextBox: TCWSFMXTextBox;
    FOwner: TCWSTextBoxOwner;
    FOnChangeTrackingCallback: NativeInt;
    FOnClearCallback: NativeInt;

    function RequireTextBox: TCWSFMXTextBox;
    procedure ApplyOnChangeTracking;
    procedure TextBoxChangeTracking(Sender: TObject);
    procedure ApplyOnClear;
    procedure TextBoxClear(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateTextBox(AParent: NativeInt); stdcall;
    procedure DestroyTextBox; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    function GetText: WideString; stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetPlaceholderText(const AValue: WideString); stdcall;
    procedure SetMaxLength(AValue: Integer); stdcall;
    procedure SetTextAlign(AValue: Integer); stdcall;
    procedure SetCharCase(AValue: Integer); stdcall;
    procedure SetReadOnly(AValue: Boolean); stdcall;
    procedure SetPassword(AValue: Boolean); stdcall;
    procedure SetShowClearButton(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SelectAll; stdcall;
    procedure SetOnChangeTracking(ACallback: NativeInt); stdcall;
    procedure SetOnClear(ACallback: NativeInt); stdcall;
  end;

function InitCWSTextBox: ICWSTextBox; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSTextBoxOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FTextBox := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnChangeTrackingCallback := 0;
    FWrapper.FOnClearCallback := 0;
  end;

  inherited;
end;

function TCWSTextBox.RequireTextBox: TCWSFMXTextBox;
begin
  if FTextBox = nil then
    raise Exception.Create('CWStudio text box has not been created.');

  Result := FTextBox;
end;

procedure TCWSTextBox.ApplyOnChangeTracking;
begin
  if FTextBox = nil then
    Exit;

  if FOnChangeTrackingCallback = 0 then
    FTextBox.OnChangeTracking := nil
  else
    FTextBox.OnChangeTracking := TextBoxChangeTracking;
end;

procedure TCWSTextBox.TextBoxChangeTracking(Sender: TObject);
var
  Callback: TCWSTextBoxChangeTrackingCallback;
begin
  if FOnChangeTrackingCallback = 0 then
    Exit;

  Callback := TCWSTextBoxChangeTrackingCallback
    (Pointer(FOnChangeTrackingCallback));
  Callback;
end;

procedure TCWSTextBox.ApplyOnClear;
begin
  if FTextBox = nil then
    Exit;

  if FOnClearCallback = 0 then
    FTextBox.OnClear := nil
  else
    FTextBox.OnClear := TextBoxClear;
end;

procedure TCWSTextBox.TextBoxClear(Sender: TObject);
var
  Callback: TCWSTextBoxClearCallback;
begin
  if FOnClearCallback = 0 then
    Exit;

  Callback := TCWSTextBoxClearCallback(Pointer(FOnClearCallback));
  Callback;
end;

procedure TCWSTextBox.CreateTextBox(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FTextBox <> nil then
    raise Exception.Create('CWStudio text box has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSTextBoxOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FTextBox := TCWSFMXTextBox.Create(TComponent(ParentObject));
    FTextBox.Parent := ParentObject;
    ApplyOnChangeTracking;
    ApplyOnClear;
  except
    if FTextBox <> nil then
    begin
      FTextBox.OnChangeTracking := nil;
      FTextBox.OnClear := nil;
      FTextBox.Free;
      FTextBox := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSTextBox.DestroyTextBox;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FTextBox <> nil then
  begin
    FTextBox.OnChangeTracking := nil;
    FTextBox.OnClear := nil;
    FTextBox.Free;
    FTextBox := nil;
  end;

  FreeAndNil(FOwner);
  FOnChangeTrackingCallback := 0;
  FOnClearCallback := 0;
end;

destructor TCWSTextBox.Destroy;
begin
  DestroyTextBox;
  inherited;
end;

procedure TCWSTextBox.SetPosition(X, Y: Single);
begin
  RequireTextBox.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSTextBox.SetBounds(X, Y, AWidth, AHeight: Single);
var
  B: TCWSFMXTextBox;
begin
  B := RequireTextBox;
  B.Position.Point := TPointF.Create(X, Y);
  B.Width := AWidth;
  B.Height := AHeight;
end;

procedure TCWSTextBox.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid text box alignment.');

  RequireTextBox.Align := TAlignLayout(AValue);
end;

procedure TCWSTextBox.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid text box anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireTextBox.Anchors := Anchors;
end;

procedure TCWSTextBox.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  B: TCWSFMXTextBox;
begin
  B := RequireTextBox;
  B.Margins.Left := ALeft;
  B.Margins.Top := ATop;
  B.Margins.Right := ARight;
  B.Margins.Bottom := ABottom;
end;

procedure TCWSTextBox.SetAutoSize(AValue: Boolean);
begin
  RequireTextBox.AutoSize := AValue;
end;

procedure TCWSTextBox.SetText(const AValue: WideString);
begin
  RequireTextBox.Text := AValue;
end;

function TCWSTextBox.GetText: WideString;
begin
  Result := RequireTextBox.Text;
end;

procedure TCWSTextBox.SetHeader(const AValue: WideString);
begin
  RequireTextBox.Header := AValue;
end;

procedure TCWSTextBox.SetPlaceholderText(const AValue: WideString);
begin
  RequireTextBox.PlaceholderText := AValue;
end;

procedure TCWSTextBox.SetMaxLength(AValue: Integer);
begin
  RequireTextBox.MaxLength := AValue;
end;

procedure TCWSTextBox.SetTextAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TTextAlign))) or
    (AValue > Ord(High(TTextAlign))) then
    raise Exception.Create('Invalid text box text alignment.');

  RequireTextBox.TextAlign := TTextAlign(AValue);
end;

procedure TCWSTextBox.SetCharCase(AValue: Integer);
begin
  if (AValue < Ord(Low(TEditCharCase))) or
    (AValue > Ord(High(TEditCharCase))) then
    raise Exception.Create('Invalid text box character case.');

  RequireTextBox.CharCase := TEditCharCase(AValue);
end;

procedure TCWSTextBox.SetReadOnly(AValue: Boolean);
begin
  RequireTextBox.ReadOnly := AValue;
end;

procedure TCWSTextBox.SetPassword(AValue: Boolean);
begin
  RequireTextBox.Password := AValue;
end;

procedure TCWSTextBox.SetShowClearButton(AValue: Boolean);
begin
  RequireTextBox.ShowClearButton := AValue;
end;

procedure TCWSTextBox.SetEnabled(AValue: Boolean);
begin
  RequireTextBox.Enabled := AValue;
end;

procedure TCWSTextBox.SetVisible(AValue: Boolean);
begin
  RequireTextBox.Visible := AValue;
end;

procedure TCWSTextBox.SelectAll;
begin
  RequireTextBox.SelectAll;
end;

procedure TCWSTextBox.SetOnChangeTracking(ACallback: NativeInt);
begin
  FOnChangeTrackingCallback := ACallback;
  ApplyOnChangeTracking;
end;

procedure TCWSTextBox.SetOnClear(ACallback: NativeInt);
begin
  FOnClearCallback := ACallback;
  ApplyOnClear;
end;

function InitCWSTextBox: ICWSTextBox;
begin
  Result := TCWSTextBox.Create;
end;

exports
  InitCWSTextBox;

end.
