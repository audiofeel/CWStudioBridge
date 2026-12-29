unit CWSBridge.ComboBox;

interface

uses
  System.Classes,
  CWSFMX.WinUI.ComboBox;

type
  ICWSComboBox = interface(IUnknown)
    ['{B81D4E72-9C36-4A05-AF18-6D2E7B3C9051}']
    procedure CreateComboBox(AParent: NativeInt); stdcall;
    procedure DestroyComboBox; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetPlaceholderText(const AValue: WideString); stdcall;
    procedure AddItem(const AValue: WideString); stdcall;
    procedure ClearItems; stdcall;
    function GetItemCount: Integer; stdcall;
    procedure SetItemIndex(AValue: Integer); stdcall;
    function GetItemIndex: Integer; stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    function GetText: WideString; stdcall;
    procedure DropDown; stdcall;
    procedure CloseUp; stdcall;
    function IsDroppedDown: Boolean; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
  end;

  TCWSComboBox = class;

  TCWSComboBoxOwner = class(TComponent)
  private
    FWrapper: TCWSComboBox;
  public
    destructor Destroy; override;
  end;

  TCWSComboBoxChangeCallback = procedure; stdcall;

  TCWSComboBox = class(TInterfacedObject, ICWSComboBox)
  private
    FComboBox: TCWSFMXComboBox;
    FOwner: TCWSComboBoxOwner;
    FOnChangeCallback: NativeInt;

    function RequireComboBox: TCWSFMXComboBox;
    procedure ApplyOnChange;
    procedure ComboBoxChange(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateComboBox(AParent: NativeInt); stdcall;
    procedure DestroyComboBox; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetPlaceholderText(const AValue: WideString); stdcall;
    procedure AddItem(const AValue: WideString); stdcall;
    procedure ClearItems; stdcall;
    function GetItemCount: Integer; stdcall;
    procedure SetItemIndex(AValue: Integer); stdcall;
    function GetItemIndex: Integer; stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    function GetText: WideString; stdcall;
    procedure DropDown; stdcall;
    procedure CloseUp; stdcall;
    function IsDroppedDown: Boolean; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SetOnChange(ACallback: NativeInt); stdcall;
  end;

function InitCWSComboBox: ICWSComboBox; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSComboBoxOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FComboBox := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnChangeCallback := 0;
  end;

  inherited;
end;

function TCWSComboBox.RequireComboBox: TCWSFMXComboBox;
begin
  if FComboBox = nil then
    raise Exception.Create('CWStudio combo box has not been created.');

  Result := FComboBox;
end;

procedure TCWSComboBox.ApplyOnChange;
begin
  if FComboBox = nil then
    Exit;

  if FOnChangeCallback = 0 then
    FComboBox.OnChange := nil
  else
    FComboBox.OnChange := ComboBoxChange;
end;

procedure TCWSComboBox.ComboBoxChange(Sender: TObject);
var
  Callback: TCWSComboBoxChangeCallback;
begin
  if FOnChangeCallback = 0 then
    Exit;

  Callback := TCWSComboBoxChangeCallback(Pointer(FOnChangeCallback));
  Callback;
end;

procedure TCWSComboBox.CreateComboBox(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FComboBox <> nil then
    raise Exception.Create('CWStudio combo box has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSComboBoxOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FComboBox := TCWSFMXComboBox.Create(TComponent(ParentObject));
    FComboBox.Parent := ParentObject;
    ApplyOnChange;
  except
    if FComboBox <> nil then
    begin
      FComboBox.OnChange := nil;
      FComboBox.Free;
      FComboBox := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSComboBox.DestroyComboBox;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FComboBox <> nil then
  begin
    FComboBox.OnChange := nil;
    FComboBox.CloseUp;
    FComboBox.Free;
    FComboBox := nil;
  end;

  FreeAndNil(FOwner);
  FOnChangeCallback := 0;
end;

destructor TCWSComboBox.Destroy;
begin
  DestroyComboBox;
  inherited;
end;

procedure TCWSComboBox.SetPosition(X, Y: Single);
begin
  RequireComboBox.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSComboBox.SetBounds(X, Y, AWidth, AHeight: Single);
var
  C: TCWSFMXComboBox;
begin
  C := RequireComboBox;
  C.Position.Point := TPointF.Create(X, Y);
  C.Width := AWidth;
  C.Height := AHeight;
end;

procedure TCWSComboBox.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid combo box alignment.');

  RequireComboBox.Align := TAlignLayout(AValue);
end;

procedure TCWSComboBox.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid combo box anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireComboBox.Anchors := Anchors;
end;

procedure TCWSComboBox.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  C: TCWSFMXComboBox;
begin
  C := RequireComboBox;
  C.Margins.Left := ALeft;
  C.Margins.Top := ATop;
  C.Margins.Right := ARight;
  C.Margins.Bottom := ABottom;
end;

procedure TCWSComboBox.SetAutoSize(AValue: Boolean);
begin
  RequireComboBox.AutoSize := AValue;
end;

procedure TCWSComboBox.SetHeader(const AValue: WideString);
begin
  RequireComboBox.Header := AValue;
end;

procedure TCWSComboBox.SetPlaceholderText(const AValue: WideString);
begin
  RequireComboBox.PlaceholderText := AValue;
end;

procedure TCWSComboBox.AddItem(const AValue: WideString);
begin
  RequireComboBox.Items.Add(AValue);
end;

procedure TCWSComboBox.ClearItems;
var
  C: TCWSFMXComboBox;
begin
  C := RequireComboBox;
  C.ItemIndex := -1;
  C.Items.Clear;
end;

function TCWSComboBox.GetItemCount: Integer;
begin
  Result := RequireComboBox.Items.Count;
end;

procedure TCWSComboBox.SetItemIndex(AValue: Integer);
begin
  RequireComboBox.ItemIndex := AValue;
end;

function TCWSComboBox.GetItemIndex: Integer;
begin
  Result := RequireComboBox.ItemIndex;
end;

procedure TCWSComboBox.SetText(const AValue: WideString);
begin
  RequireComboBox.Text := AValue;
end;

function TCWSComboBox.GetText: WideString;
begin
  Result := RequireComboBox.Text;
end;

procedure TCWSComboBox.DropDown;
begin
  RequireComboBox.DropDown;
end;

procedure TCWSComboBox.CloseUp;
begin
  RequireComboBox.CloseUp;
end;

function TCWSComboBox.IsDroppedDown: Boolean;
begin
  Result := RequireComboBox.IsDroppedDown;
end;

procedure TCWSComboBox.SetEnabled(AValue: Boolean);
begin
  RequireComboBox.Enabled := AValue;
end;

procedure TCWSComboBox.SetVisible(AValue: Boolean);
begin
  RequireComboBox.Visible := AValue;
end;

procedure TCWSComboBox.SetOnChange(ACallback: NativeInt);
begin
  FOnChangeCallback := ACallback;
  ApplyOnChange;
end;

function InitCWSComboBox: ICWSComboBox;
begin
  Result := TCWSComboBox.Create;
end;

exports
  InitCWSComboBox;

end.
