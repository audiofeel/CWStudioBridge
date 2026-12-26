unit CWSBridge.ToolTip;

interface

uses
  System.Classes,
  CWSFMX.WinUI.ToolTip;

type
  ICWSToolTip = interface(IUnknown)
    ['{9E6C2A41-7B35-4D80-AF12-5C8E3B716D94}']
    procedure CreateToolTip(AOwner: NativeInt); stdcall;
    procedure DestroyToolTip; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetInitialDelay(AValue: Integer); stdcall;
    procedure SetReshowDelay(AValue: Integer); stdcall;
    procedure SetShowDuration(AValue: Integer); stdcall;
    procedure SetPlacement(AValue: Integer); stdcall;
    procedure SetMaxWidth(AValue: Single); stdcall;
    procedure SetAcrylic(AValue: Boolean); stdcall;
    { AControl may be a TControl or a TFmxObject container; containers apply the hint to child controls. }
    procedure SetControlHint(AControl: NativeInt;
      const AText: WideString); stdcall;
    procedure Hide; stdcall;
    function IsOpen: Boolean; stdcall;
  end;

  TCWSToolTip = class;

  TCWSToolTipOwner = class(TComponent)
  private
    FWrapper: TCWSToolTip;
  public
    destructor Destroy; override;
  end;

  TCWSToolTip = class(TInterfacedObject, ICWSToolTip)
  private
    FToolTip: TCWSFMXToolTip;
    FOwner: TCWSToolTipOwner;

    function RequireToolTip: TCWSFMXToolTip;
  public
    destructor Destroy; override;

    procedure CreateToolTip(AOwner: NativeInt); stdcall;
    procedure DestroyToolTip; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetInitialDelay(AValue: Integer); stdcall;
    procedure SetReshowDelay(AValue: Integer); stdcall;
    procedure SetShowDuration(AValue: Integer); stdcall;
    procedure SetPlacement(AValue: Integer); stdcall;
    procedure SetMaxWidth(AValue: Single); stdcall;
    procedure SetAcrylic(AValue: Boolean); stdcall;
    procedure SetControlHint(AControl: NativeInt;
      const AText: WideString); stdcall;
    procedure Hide; stdcall;
    function IsOpen: Boolean; stdcall;
  end;

function InitCWSToolTip: ICWSToolTip; stdcall;

implementation

uses
  System.Types, System.SysUtils,
  FMX.Types, FMX.Controls;

destructor TCWSToolTipOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FToolTip := nil;
    FWrapper.FOwner := nil;
  end;

  inherited;
end;

function TCWSToolTip.RequireToolTip: TCWSFMXToolTip;
begin
  if FToolTip = nil then
    raise Exception.Create('CWStudio tool tip has not been created.');

  Result := FToolTip;
end;

procedure TCWSToolTip.CreateToolTip(AOwner: NativeInt);
var
  OwnerComponent: TComponent;
begin
  if FToolTip <> nil then
    raise Exception.Create('CWStudio tool tip has already been created.');

  if AOwner = 0 then
    raise Exception.Create('Invalid FMX owner handle.');

  OwnerComponent := TComponent(Pointer(AOwner));
  if OwnerComponent = nil then
    raise Exception.Create('Invalid FMX owner handle.');

  FOwner := TCWSToolTipOwner.Create(OwnerComponent);
  FOwner.FWrapper := Self;

  try
    FToolTip := TCWSFMXToolTip.Create(FOwner);
  except
    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSToolTip.DestroyToolTip;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  FToolTip := nil;
  FreeAndNil(FOwner);
end;

destructor TCWSToolTip.Destroy;
begin
  DestroyToolTip;
  inherited;
end;

procedure TCWSToolTip.SetEnabled(AValue: Boolean);
begin
  RequireToolTip.Enabled := AValue;
end;

procedure TCWSToolTip.SetInitialDelay(AValue: Integer);
begin
  RequireToolTip.InitialDelay := AValue;
end;

procedure TCWSToolTip.SetReshowDelay(AValue: Integer);
begin
  RequireToolTip.ReshowDelay := AValue;
end;

procedure TCWSToolTip.SetShowDuration(AValue: Integer);
begin
  RequireToolTip.ShowDuration := AValue;
end;

procedure TCWSToolTip.SetPlacement(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXToolTipPlacement))) or
    (AValue > Ord(High(TCWSFMXToolTipPlacement))) then
    raise Exception.Create('Invalid tool tip placement.');

  RequireToolTip.Placement := TCWSFMXToolTipPlacement(AValue);
end;

procedure TCWSToolTip.SetMaxWidth(AValue: Single);
begin
  RequireToolTip.MaxWidth := AValue;
end;

procedure TCWSToolTip.SetAcrylic(AValue: Boolean);
begin
  RequireToolTip.Acrylic := AValue;
end;

procedure TCWSToolTip.SetControlHint(AControl: NativeInt;
  const AText: WideString);
var
  RootObject: TFmxObject;

  procedure ApplyHint(AObject: TFmxObject);
  var
    I: Integer;
  begin
    if AObject is TControl then
    begin
      TControl(AObject).Hint := AText;
      TControl(AObject).ShowHint := AText <> '';
    end;

    for I := 0 to AObject.ChildrenCount - 1 do
      ApplyHint(AObject.Children[I]);
  end;

begin
  if AControl = 0 then
    raise Exception.Create('Invalid FMX control or container handle.');

  RootObject := TFmxObject(Pointer(AControl));
  ApplyHint(RootObject);
end;

procedure TCWSToolTip.Hide;
begin
  RequireToolTip.Hide;
end;

function TCWSToolTip.IsOpen: Boolean;
begin
  Result := RequireToolTip.IsOpen;
end;

function InitCWSToolTip: ICWSToolTip;
begin
  Result := TCWSToolTip.Create;
end;

exports
  InitCWSToolTip;

end.
