unit CWSBridge.ProgressRing;

interface

uses
  System.Classes,
  CWSFMX.WinUI.Progress;

type
  ICWSProgressRing = interface(IUnknown)
    ['{F74B2C19-8D63-4A05-BE91-2C7D6E4F830A}']
    procedure CreateProgressRing(AParent: NativeInt); stdcall;
    procedure DestroyProgressRing; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetMinimum(AValue: Double); stdcall;
    procedure SetMaximum(AValue: Double); stdcall;
    procedure SetValue(AValue: Double); stdcall;
    function GetValue: Double; stdcall;
    procedure SetIsIndeterminate(AValue: Boolean); stdcall;
    procedure SetIsActive(AValue: Boolean); stdcall;
    procedure SetBackgroundColor(AValue: Cardinal); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSProgressRing = class;

  TCWSProgressRingOwner = class(TComponent)
  private
    FWrapper: TCWSProgressRing;
  public
    destructor Destroy; override;
  end;

  TCWSProgressRing = class(TInterfacedObject, ICWSProgressRing)
  private
    FProgressRing: TCWSFMXProgressRing;
    FOwner: TCWSProgressRingOwner;

    function RequireProgressRing: TCWSFMXProgressRing;
  public
    destructor Destroy; override;

    procedure CreateProgressRing(AParent: NativeInt); stdcall;
    procedure DestroyProgressRing; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetMinimum(AValue: Double); stdcall;
    procedure SetMaximum(AValue: Double); stdcall;
    procedure SetValue(AValue: Double); stdcall;
    function GetValue: Double; stdcall;
    procedure SetIsIndeterminate(AValue: Boolean); stdcall;
    procedure SetIsActive(AValue: Boolean); stdcall;
    procedure SetBackgroundColor(AValue: Cardinal); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSProgressRing: ICWSProgressRing; stdcall;

implementation

uses
  System.UITypes, System.Types, System.SysUtils,
  FMX.Types;

destructor TCWSProgressRingOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FProgressRing := nil;
    FWrapper.FOwner := nil;
  end;

  inherited;
end;

function TCWSProgressRing.RequireProgressRing: TCWSFMXProgressRing;
begin
  if FProgressRing = nil then
    raise Exception.Create('CWStudio progress ring has not been created.');

  Result := FProgressRing;
end;

procedure TCWSProgressRing.CreateProgressRing(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FProgressRing <> nil then
    raise Exception.Create('CWStudio progress ring has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSProgressRingOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FProgressRing := TCWSFMXProgressRing.Create(TComponent(ParentObject));
    FProgressRing.Parent := ParentObject;
  except
    if FProgressRing <> nil then
    begin
      FProgressRing.Free;
      FProgressRing := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSProgressRing.DestroyProgressRing;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FProgressRing <> nil then
  begin
    FProgressRing.Free;
    FProgressRing := nil;
  end;

  FreeAndNil(FOwner);
end;

destructor TCWSProgressRing.Destroy;
begin
  DestroyProgressRing;
  inherited;
end;

procedure TCWSProgressRing.SetPosition(X, Y: Single);
begin
  RequireProgressRing.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSProgressRing.SetBounds(X, Y, AWidth, AHeight: Single);
var
  R: TCWSFMXProgressRing;
begin
  R := RequireProgressRing;
  R.Position.Point := TPointF.Create(X, Y);
  R.Width := AWidth;
  R.Height := AHeight;
end;

procedure TCWSProgressRing.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid progress ring alignment.');

  RequireProgressRing.Align := TAlignLayout(AValue);
end;

procedure TCWSProgressRing.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid progress ring anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireProgressRing.Anchors := Anchors;
end;

procedure TCWSProgressRing.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  R: TCWSFMXProgressRing;
begin
  R := RequireProgressRing;
  R.Margins.Left := ALeft;
  R.Margins.Top := ATop;
  R.Margins.Right := ARight;
  R.Margins.Bottom := ABottom;
end;

procedure TCWSProgressRing.SetMinimum(AValue: Double);
begin
  RequireProgressRing.Minimum := AValue;
end;

procedure TCWSProgressRing.SetMaximum(AValue: Double);
begin
  RequireProgressRing.Maximum := AValue;
end;

procedure TCWSProgressRing.SetValue(AValue: Double);
begin
  RequireProgressRing.Value := AValue;
end;

function TCWSProgressRing.GetValue: Double;
begin
  Result := RequireProgressRing.Value;
end;

procedure TCWSProgressRing.SetIsIndeterminate(AValue: Boolean);
begin
  RequireProgressRing.IsIndeterminate := AValue;
end;

procedure TCWSProgressRing.SetIsActive(AValue: Boolean);
begin
  RequireProgressRing.IsActive := AValue;
end;

procedure TCWSProgressRing.SetBackgroundColor(AValue: Cardinal);
begin
  RequireProgressRing.BackgroundColor := TAlphaColor(AValue);
end;

procedure TCWSProgressRing.SetAnimations(AValue: Boolean);
begin
  RequireProgressRing.Animations := AValue;
end;

procedure TCWSProgressRing.SetEnabled(AValue: Boolean);
begin
  RequireProgressRing.Enabled := AValue;
end;

procedure TCWSProgressRing.SetVisible(AValue: Boolean);
begin
  RequireProgressRing.Visible := AValue;
end;

function InitCWSProgressRing: ICWSProgressRing;
begin
  Result := TCWSProgressRing.Create;
end;

exports
  InitCWSProgressRing;

end.
