unit CWSBridge.ProgressBar;

interface

uses
  System.Classes,
  CWSFMX.WinUI.Progress;

type
  ICWSProgressBar = interface(IUnknown)
    ['{83CE1A47-5B92-4E06-A7D3-29F4C861B05E}']
    procedure CreateProgressBar(AParent: NativeInt); stdcall;
    procedure DestroyProgressBar; stdcall;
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
    procedure SetShowPaused(AValue: Boolean); stdcall;
    procedure SetShowError(AValue: Boolean); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSProgressBar = class;

  TCWSProgressBarOwner = class(TComponent)
  private
    FWrapper: TCWSProgressBar;
  public
    destructor Destroy; override;
  end;

  TCWSProgressBar = class(TInterfacedObject, ICWSProgressBar)
  private
    FProgressBar: TCWSFMXProgressBar;
    FOwner: TCWSProgressBarOwner;

    function RequireProgressBar: TCWSFMXProgressBar;
  public
    destructor Destroy; override;

    procedure CreateProgressBar(AParent: NativeInt); stdcall;
    procedure DestroyProgressBar; stdcall;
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
    procedure SetShowPaused(AValue: Boolean); stdcall;
    procedure SetShowError(AValue: Boolean); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSProgressBar: ICWSProgressBar; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSProgressBarOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FProgressBar := nil;
    FWrapper.FOwner := nil;
  end;

  inherited;
end;

function TCWSProgressBar.RequireProgressBar: TCWSFMXProgressBar;
begin
  if FProgressBar = nil then
    raise Exception.Create('CWStudio progress bar has not been created.');

  Result := FProgressBar;
end;

procedure TCWSProgressBar.CreateProgressBar(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FProgressBar <> nil then
    raise Exception.Create('CWStudio progress bar has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSProgressBarOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FProgressBar := TCWSFMXProgressBar.Create(TComponent(ParentObject));
    FProgressBar.Parent := ParentObject;
  except
    if FProgressBar <> nil then
    begin
      FProgressBar.Free;
      FProgressBar := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSProgressBar.DestroyProgressBar;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FProgressBar <> nil then
  begin
    FProgressBar.Free;
    FProgressBar := nil;
  end;

  FreeAndNil(FOwner);
end;

destructor TCWSProgressBar.Destroy;
begin
  DestroyProgressBar;
  inherited;
end;

procedure TCWSProgressBar.SetPosition(X, Y: Single);
begin
  RequireProgressBar.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSProgressBar.SetBounds(X, Y, AWidth, AHeight: Single);
var
  B: TCWSFMXProgressBar;
begin
  B := RequireProgressBar;
  B.Position.Point := TPointF.Create(X, Y);
  B.Width := AWidth;
  B.Height := AHeight;
end;

procedure TCWSProgressBar.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid progress bar alignment.');

  RequireProgressBar.Align := TAlignLayout(AValue);
end;

procedure TCWSProgressBar.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid progress bar anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireProgressBar.Anchors := Anchors;
end;

procedure TCWSProgressBar.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  B: TCWSFMXProgressBar;
begin
  B := RequireProgressBar;
  B.Margins.Left := ALeft;
  B.Margins.Top := ATop;
  B.Margins.Right := ARight;
  B.Margins.Bottom := ABottom;
end;

procedure TCWSProgressBar.SetMinimum(AValue: Double);
begin
  RequireProgressBar.Minimum := AValue;
end;

procedure TCWSProgressBar.SetMaximum(AValue: Double);
begin
  RequireProgressBar.Maximum := AValue;
end;

procedure TCWSProgressBar.SetValue(AValue: Double);
begin
  RequireProgressBar.Value := AValue;
end;

function TCWSProgressBar.GetValue: Double;
begin
  Result := RequireProgressBar.Value;
end;

procedure TCWSProgressBar.SetIsIndeterminate(AValue: Boolean);
begin
  RequireProgressBar.IsIndeterminate := AValue;
end;

procedure TCWSProgressBar.SetShowPaused(AValue: Boolean);
begin
  RequireProgressBar.ShowPaused := AValue;
end;

procedure TCWSProgressBar.SetShowError(AValue: Boolean);
begin
  RequireProgressBar.ShowError := AValue;
end;

procedure TCWSProgressBar.SetAnimations(AValue: Boolean);
begin
  RequireProgressBar.Animations := AValue;
end;

procedure TCWSProgressBar.SetEnabled(AValue: Boolean);
begin
  RequireProgressBar.Enabled := AValue;
end;

procedure TCWSProgressBar.SetVisible(AValue: Boolean);
begin
  RequireProgressBar.Visible := AValue;
end;

function InitCWSProgressBar: ICWSProgressBar;
begin
  Result := TCWSProgressBar.Create;
end;

exports
  InitCWSProgressBar;

end.
