unit CWSBridge.SectionProgress;

interface

uses
  System.Classes,
  CWSFMX.WinUI.SectionProgress;

type
  ICWSSectionProgress = interface(IUnknown)
    ['{E8B4D2F1-6C93-47A5-9D20-3F71C5A8B642}']
    procedure CreateSectionProgress(AParent: NativeInt); stdcall;
    procedure DestroySectionProgress; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    function AddSection(const AText: WideString; AValue: Double)
      : Integer; stdcall;
    procedure ClearSections; stdcall;
    function GetSectionCount: Integer; stdcall;
    procedure SetSectionValue(AIndex: Integer; AValue: Double); stdcall;
    procedure SetSectionColor(AIndex: Integer; AColor: Cardinal); stdcall;
    procedure SetSectionVisible(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetShape(AValue: Integer); stdcall;
    procedure SetOrientation(AValue: Integer); stdcall;
    procedure SetMaximum(AValue: Double); stdcall;
    procedure SetShowLegend(AValue: Boolean); stdcall;
    procedure SetLegendPosition(AValue: Integer); stdcall;
    procedure SetLegendValues(AValue: Integer); stdcall;
    procedure SetCenterText(const AValue: WideString); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSSectionProgress = class;

  TCWSSectionProgressOwner = class(TComponent)
  private
    FWrapper: TCWSSectionProgress;
  public
    destructor Destroy; override;
  end;

  TCWSSectionProgress = class(TInterfacedObject, ICWSSectionProgress)
  private
    FSectionProgress: TCWSFMXSectionProgress;
    FOwner: TCWSSectionProgressOwner;

    function RequireSectionProgress: TCWSFMXSectionProgress;
    function RequireSection(AIndex: Integer): TCWSFMXProgressSection;
  public
    destructor Destroy; override;

    procedure CreateSectionProgress(AParent: NativeInt); stdcall;
    procedure DestroySectionProgress; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    function AddSection(const AText: WideString; AValue: Double)
      : Integer; stdcall;
    procedure ClearSections; stdcall;
    function GetSectionCount: Integer; stdcall;
    procedure SetSectionValue(AIndex: Integer; AValue: Double); stdcall;
    procedure SetSectionColor(AIndex: Integer; AColor: Cardinal); stdcall;
    procedure SetSectionVisible(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetShape(AValue: Integer); stdcall;
    procedure SetOrientation(AValue: Integer); stdcall;
    procedure SetMaximum(AValue: Double); stdcall;
    procedure SetShowLegend(AValue: Boolean); stdcall;
    procedure SetLegendPosition(AValue: Integer); stdcall;
    procedure SetLegendValues(AValue: Integer); stdcall;
    procedure SetCenterText(const AValue: WideString); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSSectionProgress: ICWSSectionProgress; stdcall;

implementation

uses
  System.UITypes, System.Types, System.SysUtils,
  FMX.Controls, FMX.Types;

destructor TCWSSectionProgressOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FSectionProgress := nil;
    FWrapper.FOwner := nil;
  end;

  inherited;
end;

function TCWSSectionProgress.RequireSectionProgress: TCWSFMXSectionProgress;
begin
  if FSectionProgress = nil then
    raise Exception.Create('CWStudio section progress has not been created.');

  Result := FSectionProgress;
end;

function TCWSSectionProgress.RequireSection(AIndex: Integer)
  : TCWSFMXProgressSection;
var
  Sections: TCWSFMXProgressSections;
begin
  Sections := RequireSectionProgress.Sections;
  if (AIndex < 0) or (AIndex >= Sections.Count) then
    raise Exception.Create('Invalid section index.');

  Result := Sections.Items[AIndex];
end;

procedure TCWSSectionProgress.CreateSectionProgress(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FSectionProgress <> nil then
    raise Exception.Create
      ('CWStudio section progress has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSSectionProgressOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FSectionProgress := TCWSFMXSectionProgress.Create(TComponent(ParentObject));
    FSectionProgress.Parent := ParentObject;
  except
    if FSectionProgress <> nil then
    begin
      FSectionProgress.Free;
      FSectionProgress := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSSectionProgress.DestroySectionProgress;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FSectionProgress <> nil then
  begin
    FSectionProgress.Free;
    FSectionProgress := nil;
  end;

  FreeAndNil(FOwner);
end;

destructor TCWSSectionProgress.Destroy;
begin
  DestroySectionProgress;
  inherited;
end;

procedure TCWSSectionProgress.SetPosition(X, Y: Single);
begin
  RequireSectionProgress.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSSectionProgress.SetBounds(X, Y, AWidth, AHeight: Single);
var
  P: TCWSFMXSectionProgress;
begin
  P := RequireSectionProgress;
  P.Position.Point := TPointF.Create(X, Y);
  P.Width := AWidth;
  P.Height := AHeight;
end;

procedure TCWSSectionProgress.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid section progress alignment.');

  RequireSectionProgress.Align := TAlignLayout(AValue);
end;

procedure TCWSSectionProgress.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid section progress anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireSectionProgress.Anchors := Anchors;
end;

procedure TCWSSectionProgress.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  P: TCWSFMXSectionProgress;
begin
  P := RequireSectionProgress;
  P.Margins.Left := ALeft;
  P.Margins.Top := ATop;
  P.Margins.Right := ARight;
  P.Margins.Bottom := ABottom;
end;

function TCWSSectionProgress.AddSection(const AText: WideString;
  AValue: Double): Integer;
begin
  Result := RequireSectionProgress.Sections.Add(AText, AValue).Index;
end;

procedure TCWSSectionProgress.ClearSections;
begin
  RequireSectionProgress.Sections.Clear;
end;

function TCWSSectionProgress.GetSectionCount: Integer;
begin
  Result := RequireSectionProgress.Sections.Count;
end;

procedure TCWSSectionProgress.SetSectionValue(AIndex: Integer; AValue: Double);
begin
  RequireSection(AIndex).Value := AValue;
end;

procedure TCWSSectionProgress.SetSectionColor(AIndex: Integer;
  AColor: Cardinal);
begin
  RequireSection(AIndex).Color := TAlphaColor(AColor);
end;

procedure TCWSSectionProgress.SetSectionVisible(AIndex: Integer;
  AValue: Boolean);
begin
  RequireSection(AIndex).Visible := AValue;
end;

procedure TCWSSectionProgress.SetShape(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXSectionShape))) or
    (AValue > Ord(High(TCWSFMXSectionShape))) then
    raise Exception.Create('Invalid section progress shape.');

  RequireSectionProgress.Shape := TCWSFMXSectionShape(AValue);
end;

procedure TCWSSectionProgress.SetOrientation(AValue: Integer);
begin
  if (AValue < Ord(Low(TOrientation))) or (AValue > Ord(High(TOrientation)))
  then
    raise Exception.Create('Invalid section progress orientation.');

  RequireSectionProgress.Orientation := TOrientation(AValue);
end;

procedure TCWSSectionProgress.SetMaximum(AValue: Double);
begin
  RequireSectionProgress.Maximum := AValue;
end;

procedure TCWSSectionProgress.SetShowLegend(AValue: Boolean);
begin
  RequireSectionProgress.ShowLegend := AValue;
end;

procedure TCWSSectionProgress.SetLegendPosition(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXSectionLegendPosition))) or
    (AValue > Ord(High(TCWSFMXSectionLegendPosition))) then
    raise Exception.Create('Invalid section progress legend position.');

  RequireSectionProgress.LegendPosition := TCWSFMXSectionLegendPosition(AValue);
end;

procedure TCWSSectionProgress.SetLegendValues(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXSectionLegendValues))) or
    (AValue > Ord(High(TCWSFMXSectionLegendValues))) then
    raise Exception.Create('Invalid section progress legend values mode.');

  RequireSectionProgress.LegendValues := TCWSFMXSectionLegendValues(AValue);
end;

procedure TCWSSectionProgress.SetCenterText(const AValue: WideString);
begin
  RequireSectionProgress.CenterText := AValue;
end;

procedure TCWSSectionProgress.SetAnimations(AValue: Boolean);
begin
  RequireSectionProgress.Animations := AValue;
end;

procedure TCWSSectionProgress.SetEnabled(AValue: Boolean);
begin
  RequireSectionProgress.Enabled := AValue;
end;

procedure TCWSSectionProgress.SetVisible(AValue: Boolean);
begin
  RequireSectionProgress.Visible := AValue;
end;

function InitCWSSectionProgress: ICWSSectionProgress;
begin
  Result := TCWSSectionProgress.Create;
end;

exports
  InitCWSSectionProgress;

end.
