unit CWSBridge.TrendLabel;

interface

uses
  System.Classes,
  CWSFMX.WinUI.Icon, CWSFMX.WinUI.TrendLabel;

type
  ICWSTrendLabel = interface(IUnknown)
    ['{C7E52A91-3F64-4D08-A6B2-91E73C5F840D}']
    procedure CreateTrendLabel(AParent: NativeInt); stdcall;
    procedure DestroyTrendLabel; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetSeverity(AValue: Integer); stdcall;
    procedure SetCapsule(AValue: Boolean); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetFillColor(AValue: Cardinal); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetBorderColor(AValue: Cardinal); stdcall;
    procedure SetBorderWidth(AValue: Single); stdcall;
    procedure SetPaddingHorz(AValue: Single); stdcall;
    procedure SetPaddingVert(AValue: Single); stdcall;
    procedure SetFontSize(AValue: Single); stdcall;
    procedure SetLeftIconColor(AValue: Cardinal); stdcall;
    procedure SetRightIconColor(AValue: Cardinal); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  ICWSTrendLabelIconAccess = interface(IUnknown)
    ['{B4A7D2E9-6C31-4F85-9A20-7E3D1C6B5048}']
    procedure AssignLeftIcon(AIcon: TCWSFMXIcon); stdcall;
    procedure AssignRightIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

  TCWSTrendLabel = class;

  TCWSTrendLabelOwner = class(TComponent)
  private
    FWrapper: TCWSTrendLabel;
  public
    destructor Destroy; override;
  end;

  TCWSTrendLabel = class(TInterfacedObject, ICWSTrendLabel,
    ICWSTrendLabelIconAccess)
  private
    FTrendLabel: TCWSFMXTrendLabel;
    FOwner: TCWSTrendLabelOwner;

    function RequireTrendLabel: TCWSFMXTrendLabel;

  public
    destructor Destroy; override;

    procedure CreateTrendLabel(AParent: NativeInt); stdcall;
    procedure DestroyTrendLabel; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetText(const AValue: WideString); stdcall;
    procedure SetSeverity(AValue: Integer); stdcall;
    procedure SetCapsule(AValue: Boolean); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    procedure SetFillColor(AValue: Cardinal); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetBorderColor(AValue: Cardinal); stdcall;
    procedure SetBorderWidth(AValue: Single); stdcall;
    procedure SetPaddingHorz(AValue: Single); stdcall;
    procedure SetPaddingVert(AValue: Single); stdcall;
    procedure SetFontSize(AValue: Single); stdcall;
    procedure SetLeftIconColor(AValue: Cardinal); stdcall;
    procedure SetRightIconColor(AValue: Cardinal); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;

    procedure AssignLeftIcon(AIcon: TCWSFMXIcon); stdcall;
    procedure AssignRightIcon(AIcon: TCWSFMXIcon); stdcall;
  end;

procedure AssignIconToTrendLabelLeftIcon(const ALabel: ICWSTrendLabel;
  AIcon: TCWSFMXIcon);

procedure AssignIconToTrendLabelRightIcon(const ALabel: ICWSTrendLabel;
  AIcon: TCWSFMXIcon);

function InitCWSTrendLabel: ICWSTrendLabel; stdcall;

implementation

uses
  System.UITypes, System.Types, System.SysUtils,
  FMX.Types;

destructor TCWSTrendLabelOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FTrendLabel := nil;
    FWrapper.FOwner := nil;
  end;

  inherited;
end;

function TCWSTrendLabel.RequireTrendLabel: TCWSFMXTrendLabel;
begin
  if FTrendLabel = nil then
    raise Exception.Create('CWStudio trend label has not been created.');

  Result := FTrendLabel;
end;

procedure TCWSTrendLabel.CreateTrendLabel(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FTrendLabel <> nil then
    raise Exception.Create('CWStudio trend label has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSTrendLabelOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FTrendLabel := TCWSFMXTrendLabel.Create(TComponent(ParentObject));
    FTrendLabel.Parent := ParentObject;
  except
    if FTrendLabel <> nil then
    begin
      FTrendLabel.Free;
      FTrendLabel := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSTrendLabel.DestroyTrendLabel;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FTrendLabel <> nil then
  begin
    FTrendLabel.Free;
    FTrendLabel := nil;
  end;

  FreeAndNil(FOwner);
end;

destructor TCWSTrendLabel.Destroy;
begin
  DestroyTrendLabel;
  inherited;
end;

procedure TCWSTrendLabel.SetPosition(X, Y: Single);
begin
  RequireTrendLabel.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSTrendLabel.SetSize(AWidth, AHeight: Single);
var
  L: TCWSFMXTrendLabel;
begin
  L := RequireTrendLabel;
  L.Width := AWidth;
  L.Height := AHeight;
end;

procedure TCWSTrendLabel.SetBounds(X, Y, AWidth, AHeight: Single);
var
  L: TCWSFMXTrendLabel;
begin
  L := RequireTrendLabel;
  L.Position.Point := TPointF.Create(X, Y);
  L.Width := AWidth;
  L.Height := AHeight;
end;

procedure TCWSTrendLabel.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or (AValue > Ord(High(TAlignLayout)))
  then
    raise Exception.Create('Invalid trend label alignment.');

  RequireTrendLabel.Align := TAlignLayout(AValue);
end;

procedure TCWSTrendLabel.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid trend label anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireTrendLabel.Anchors := Anchors;
end;

procedure TCWSTrendLabel.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  L: TCWSFMXTrendLabel;
begin
  L := RequireTrendLabel;
  L.Margins.Left := ALeft;
  L.Margins.Top := ATop;
  L.Margins.Right := ARight;
  L.Margins.Bottom := ABottom;
end;

procedure TCWSTrendLabel.SetText(const AValue: WideString);
begin
  RequireTrendLabel.Text := AValue;
end;

procedure TCWSTrendLabel.SetSeverity(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXTrendSeverity))) or
    (AValue > Ord(High(TCWSFMXTrendSeverity))) then
    raise Exception.Create('Invalid trend label severity.');

  RequireTrendLabel.Severity := TCWSFMXTrendSeverity(AValue);
end;

procedure TCWSTrendLabel.SetCapsule(AValue: Boolean);
begin
  RequireTrendLabel.Capsule := AValue;
end;

procedure TCWSTrendLabel.SetAutoSize(AValue: Boolean);
begin
  RequireTrendLabel.AutoSize := AValue;
end;

procedure TCWSTrendLabel.SetFillColor(AValue: Cardinal);
begin
  RequireTrendLabel.FillColor := TAlphaColor(AValue);
end;

procedure TCWSTrendLabel.SetTextColor(AValue: Cardinal);
begin
  RequireTrendLabel.TextColor := TAlphaColor(AValue);
end;

procedure TCWSTrendLabel.SetBorderColor(AValue: Cardinal);
begin
  RequireTrendLabel.BorderColor := TAlphaColor(AValue);
end;

procedure TCWSTrendLabel.SetBorderWidth(AValue: Single);
begin
  RequireTrendLabel.BorderWidth := AValue;
end;

procedure TCWSTrendLabel.SetPaddingHorz(AValue: Single);
begin
  RequireTrendLabel.PaddingHorz := AValue;
end;

procedure TCWSTrendLabel.SetPaddingVert(AValue: Single);
begin
  RequireTrendLabel.PaddingVert := AValue;
end;

procedure TCWSTrendLabel.SetFontSize(AValue: Single);
begin
  RequireTrendLabel.FontSize := AValue;
end;

procedure TCWSTrendLabel.SetLeftIconColor(AValue: Cardinal);
begin
  RequireTrendLabel.LeftIcon.Color := TAlphaColor(AValue);
end;

procedure TCWSTrendLabel.SetRightIconColor(AValue: Cardinal);
begin
  RequireTrendLabel.RightIcon.Color := TAlphaColor(AValue);
end;

procedure TCWSTrendLabel.SetEnabled(AValue: Boolean);
begin
  RequireTrendLabel.Enabled := AValue;
end;

procedure TCWSTrendLabel.SetVisible(AValue: Boolean);
begin
  RequireTrendLabel.Visible := AValue;
end;

procedure TCWSTrendLabel.AssignLeftIcon(AIcon: TCWSFMXIcon);
begin
  if AIcon = nil then
    RequireTrendLabel.LeftIcon.Icon.Clear
  else
    RequireTrendLabel.LeftIcon.Icon.Assign(AIcon);
end;

procedure TCWSTrendLabel.AssignRightIcon(AIcon: TCWSFMXIcon);
begin
  if AIcon = nil then
    RequireTrendLabel.RightIcon.Icon.Clear
  else
    RequireTrendLabel.RightIcon.Icon.Assign(AIcon);
end;

procedure AssignIconToTrendLabelLeftIcon(const ALabel: ICWSTrendLabel;
  AIcon: TCWSFMXIcon);
var
  TrendLabelAccess: ICWSTrendLabelIconAccess;
begin
  if ALabel = nil then
    raise Exception.Create('A trend label is required to apply the left icon.');

  if not Supports(ALabel, ICWSTrendLabelIconAccess, TrendLabelAccess) then
    raise Exception.Create
      ('The target does not support CWStudio trend label icons.');

  TrendLabelAccess.AssignLeftIcon(AIcon);
end;

procedure AssignIconToTrendLabelRightIcon(const ALabel: ICWSTrendLabel;
  AIcon: TCWSFMXIcon);
var
  TrendLabelAccess: ICWSTrendLabelIconAccess;
begin
  if ALabel = nil then
    raise Exception.Create
      ('A trend label is required to apply the right icon.');

  if not Supports(ALabel, ICWSTrendLabelIconAccess, TrendLabelAccess) then
    raise Exception.Create
      ('The target does not support CWStudio trend label icons.');

  TrendLabelAccess.AssignRightIcon(AIcon);
end;

function InitCWSTrendLabel: ICWSTrendLabel;
begin
  Result := TCWSTrendLabel.Create;
end;

exports
  InitCWSTrendLabel;

end.
