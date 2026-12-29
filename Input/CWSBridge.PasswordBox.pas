unit CWSBridge.PasswordBox;

interface

uses
  System.Classes,
  CWSFMX.WinUI.PasswordBox;

type
  ICWSPasswordBox = interface(IUnknown)
    ['{C92A71E4-5B63-4D08-AF21-7C8E3B6D9052}']
    procedure CreatePasswordBox(AParent: NativeInt); stdcall;
    procedure DestroyPasswordBox; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetPassword(const AValue: WideString); stdcall;
    function GetPassword: WideString; stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetPlaceholderText(const AValue: WideString); stdcall;
    procedure SetMaxLength(AValue: Integer); stdcall;
    procedure SetReadOnly(AValue: Boolean); stdcall;
    procedure SetPasswordChar(const AValue: WideString); stdcall;
    function GetPasswordChar: WideString; stdcall;
    procedure SetRevealMode(AValue: Integer); stdcall;
    function GetRevealed: Boolean; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SelectAll; stdcall;
    procedure SetOnChangeTracking(ACallback: NativeInt); stdcall;
    procedure SetOnReveal(ACallback: NativeInt); stdcall;
  end;

  TCWSPasswordBox = class;

  TCWSPasswordBoxOwner = class(TComponent)
  private
    FWrapper: TCWSPasswordBox;
  public
    destructor Destroy; override;
  end;

  TCWSPasswordBoxCallback = procedure; stdcall;

  TCWSPasswordBox = class(TInterfacedObject, ICWSPasswordBox)
  private
    FPasswordBox: TCWSFMXPasswordBox;
    FOwner: TCWSPasswordBoxOwner;
    FOnChangeTrackingCallback: NativeInt;
    FOnRevealCallback: NativeInt;

    function RequirePasswordBox: TCWSFMXPasswordBox;
    procedure ApplyCallbacks;
    procedure PasswordBoxChangeTracking(Sender: TObject);
    procedure PasswordBoxReveal(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreatePasswordBox(AParent: NativeInt); stdcall;
    procedure DestroyPasswordBox; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetPassword(const AValue: WideString); stdcall;
    function GetPassword: WideString; stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetPlaceholderText(const AValue: WideString); stdcall;
    procedure SetMaxLength(AValue: Integer); stdcall;
    procedure SetReadOnly(AValue: Boolean); stdcall;
    procedure SetPasswordChar(const AValue: WideString); stdcall;
    function GetPasswordChar: WideString; stdcall;
    procedure SetRevealMode(AValue: Integer); stdcall;
    function GetRevealed: Boolean; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SelectAll; stdcall;
    procedure SetOnChangeTracking(ACallback: NativeInt); stdcall;
    procedure SetOnReveal(ACallback: NativeInt); stdcall;
  end;

function InitCWSPasswordBox: ICWSPasswordBox; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSPasswordBoxOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FPasswordBox := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnChangeTrackingCallback := 0;
    FWrapper.FOnRevealCallback := 0;
  end;

  inherited;
end;

function TCWSPasswordBox.RequirePasswordBox: TCWSFMXPasswordBox;
begin
  if FPasswordBox = nil then
    raise Exception.Create('CWStudio password box has not been created.');

  Result := FPasswordBox;
end;

procedure TCWSPasswordBox.ApplyCallbacks;
begin
  if FPasswordBox = nil then
    Exit;

  if FOnChangeTrackingCallback = 0 then
    FPasswordBox.OnChangeTracking := nil
  else
    FPasswordBox.OnChangeTracking := PasswordBoxChangeTracking;

  if FOnRevealCallback = 0 then
    FPasswordBox.OnReveal := nil
  else
    FPasswordBox.OnReveal := PasswordBoxReveal;
end;

procedure TCWSPasswordBox.PasswordBoxChangeTracking(Sender: TObject);
var
  Callback: TCWSPasswordBoxCallback;
begin
  if FOnChangeTrackingCallback = 0 then
    Exit;

  Callback := TCWSPasswordBoxCallback(Pointer(FOnChangeTrackingCallback));
  Callback;
end;

procedure TCWSPasswordBox.PasswordBoxReveal(Sender: TObject);
var
  Callback: TCWSPasswordBoxCallback;
begin
  if FOnRevealCallback = 0 then
    Exit;

  Callback := TCWSPasswordBoxCallback(Pointer(FOnRevealCallback));
  Callback;
end;

procedure TCWSPasswordBox.CreatePasswordBox(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FPasswordBox <> nil then
    raise Exception.Create('CWStudio password box has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSPasswordBoxOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FPasswordBox := TCWSFMXPasswordBox.Create(TComponent(ParentObject));
    FPasswordBox.Parent := ParentObject;
    ApplyCallbacks;
  except
    if FPasswordBox <> nil then
    begin
      FPasswordBox.OnChangeTracking := nil;
      FPasswordBox.OnReveal := nil;
      FPasswordBox.Free;
      FPasswordBox := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSPasswordBox.DestroyPasswordBox;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FPasswordBox <> nil then
  begin
    FPasswordBox.OnChangeTracking := nil;
    FPasswordBox.OnReveal := nil;
    FPasswordBox.Free;
    FPasswordBox := nil;
  end;

  FreeAndNil(FOwner);
  FOnChangeTrackingCallback := 0;
  FOnRevealCallback := 0;
end;

destructor TCWSPasswordBox.Destroy;
begin
  DestroyPasswordBox;
  inherited;
end;

procedure TCWSPasswordBox.SetPosition(X, Y: Single);
begin
  RequirePasswordBox.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSPasswordBox.SetBounds(X, Y, AWidth, AHeight: Single);
var
  B: TCWSFMXPasswordBox;
begin
  B := RequirePasswordBox;
  B.Position.Point := TPointF.Create(X, Y);
  B.Width := AWidth;
  B.Height := AHeight;
end;

procedure TCWSPasswordBox.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid password box alignment.');

  RequirePasswordBox.Align := TAlignLayout(AValue);
end;

procedure TCWSPasswordBox.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid password box anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequirePasswordBox.Anchors := Anchors;
end;

procedure TCWSPasswordBox.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  B: TCWSFMXPasswordBox;
begin
  B := RequirePasswordBox;
  B.Margins.Left := ALeft;
  B.Margins.Top := ATop;
  B.Margins.Right := ARight;
  B.Margins.Bottom := ABottom;
end;

procedure TCWSPasswordBox.SetAutoSize(AValue: Boolean);
begin
  RequirePasswordBox.AutoSize := AValue;
end;

procedure TCWSPasswordBox.SetPassword(const AValue: WideString);
begin
  RequirePasswordBox.Password := AValue;
end;

function TCWSPasswordBox.GetPassword: WideString;
begin
  Result := RequirePasswordBox.Password;
end;

procedure TCWSPasswordBox.SetHeader(const AValue: WideString);
begin
  RequirePasswordBox.Header := AValue;
end;

procedure TCWSPasswordBox.SetPlaceholderText(const AValue: WideString);
begin
  RequirePasswordBox.PlaceholderText := AValue;
end;

procedure TCWSPasswordBox.SetMaxLength(AValue: Integer);
begin
  RequirePasswordBox.MaxLength := AValue;
end;

procedure TCWSPasswordBox.SetReadOnly(AValue: Boolean);
begin
  RequirePasswordBox.ReadOnly := AValue;
end;

procedure TCWSPasswordBox.SetPasswordChar(const AValue: WideString);
begin
  if Length(AValue) <> 1 then
    raise Exception.Create
      ('Password character must contain exactly one UTF-16 character.');

  RequirePasswordBox.PasswordChar := AValue[1];
end;

function TCWSPasswordBox.GetPasswordChar: WideString;
begin
  Result := RequirePasswordBox.PasswordChar;
end;

procedure TCWSPasswordBox.SetRevealMode(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXPasswordRevealMode))) or
    (AValue > Ord(High(TCWSFMXPasswordRevealMode))) then
    raise Exception.Create('Invalid password reveal mode.');

  RequirePasswordBox.RevealMode := TCWSFMXPasswordRevealMode(AValue);
end;

function TCWSPasswordBox.GetRevealed: Boolean;
begin
  Result := RequirePasswordBox.Revealed;
end;

procedure TCWSPasswordBox.SetEnabled(AValue: Boolean);
begin
  RequirePasswordBox.Enabled := AValue;
end;

procedure TCWSPasswordBox.SetVisible(AValue: Boolean);
begin
  RequirePasswordBox.Visible := AValue;
end;

procedure TCWSPasswordBox.SelectAll;
begin
  RequirePasswordBox.SelectAll;
end;

procedure TCWSPasswordBox.SetOnChangeTracking(ACallback: NativeInt);
begin
  FOnChangeTrackingCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSPasswordBox.SetOnReveal(ACallback: NativeInt);
begin
  FOnRevealCallback := ACallback;
  ApplyCallbacks;
end;

function InitCWSPasswordBox: ICWSPasswordBox;
begin
  Result := TCWSPasswordBox.Create;
end;

exports
  InitCWSPasswordBox;

end.
