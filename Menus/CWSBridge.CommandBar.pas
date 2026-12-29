unit CWSBridge.CommandBar;

interface

uses
  System.Classes,
  FMX.Types,
  CWSFMX.WinUI.CommandBar, CWSFMX.WinUI.Icon;

type
  ICWSCommandBar = interface(IUnknown)
    ['{D37A9E61-4B82-4C5F-9A13-E6B7028D451C}']
    procedure CreateCommandBar(AParent: NativeInt); stdcall;
    procedure DestroyCommandBar; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetLabelPosition(AValue: Integer); stdcall;
    procedure SetCommandAlignment(AValue: Integer); stdcall;
    procedure SetOverflowButtonVisibility(AValue: Integer); stdcall;
    procedure SetDynamicOverflowEnabled(AValue: Boolean); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    function AddPrimaryCommand(AKind: Integer;
      const AText, AGlyph, AIconFontFamily: WideString; ACallback: NativeInt)
      : Integer; stdcall;
    function AddSecondaryCommand(AKind: Integer;
      const AText, AGlyph, AIconFontFamily: WideString; ACallback: NativeInt)
      : Integer; stdcall;
    function GetPrimaryCommandCount: Integer; stdcall;
    function GetSecondaryCommandCount: Integer; stdcall;
    procedure SetCommandEnabled(ASecondary: Boolean; AIndex: Integer;
      AValue: Boolean); stdcall;
    procedure SetCommandVisible(ASecondary: Boolean; AIndex: Integer;
      AValue: Boolean); stdcall;
    procedure SetCommandChecked(ASecondary: Boolean; AIndex: Integer;
      AValue: Boolean); stdcall;
    function GetCommandChecked(ASecondary: Boolean; AIndex: Integer)
      : Boolean; stdcall;
    procedure OpenOverflow; stdcall;
    procedure CloseOverflow; stdcall;
    function IsOverflowOpen: Boolean; stdcall;
    procedure SetOnOpened(ACallback: NativeInt); stdcall;
    procedure SetOnClosed(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSCommandBar = class;

  TCWSCommandBarOwner = class(TComponent)
  private
    FWrapper: TCWSCommandBar;
  public
    destructor Destroy; override;
  end;

  TCWSCommandBarCallback = procedure; stdcall;

  TCWSCommandBar = class(TInterfacedObject, ICWSCommandBar)
  private
    FCommandBar: TCWSFMXCommandBar;
    FOwner: TCWSCommandBarOwner;
    FOnOpenedCallback: NativeInt;
    FOnClosedCallback: NativeInt;

    function RequireCommandBar: TCWSFMXCommandBar;
    function RequireCommand(ASecondary: Boolean; AIndex: Integer)
      : TCWSFMXAppBarCommand;
    function AddCommand(ASecondary: Boolean; AKind: Integer;
      const AText, AGlyph, AIconFontFamily: WideString;
      ACallback: NativeInt): Integer;
    procedure ApplyCallbacks;
    procedure CommandClick(Sender: TObject);
    procedure CommandBarOpened(Sender: TObject);
    procedure CommandBarClosed(Sender: TObject);
  public
    destructor Destroy; override;

    procedure CreateCommandBar(AParent: NativeInt); stdcall;
    procedure DestroyCommandBar; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetLabelPosition(AValue: Integer); stdcall;
    procedure SetCommandAlignment(AValue: Integer); stdcall;
    procedure SetOverflowButtonVisibility(AValue: Integer); stdcall;
    procedure SetDynamicOverflowEnabled(AValue: Boolean); stdcall;
    procedure SetAutoSize(AValue: Boolean); stdcall;
    function AddPrimaryCommand(AKind: Integer;
      const AText, AGlyph, AIconFontFamily: WideString; ACallback: NativeInt)
      : Integer; stdcall;
    function AddSecondaryCommand(AKind: Integer;
      const AText, AGlyph, AIconFontFamily: WideString; ACallback: NativeInt)
      : Integer; stdcall;
    function GetPrimaryCommandCount: Integer; stdcall;
    function GetSecondaryCommandCount: Integer; stdcall;
    procedure SetCommandEnabled(ASecondary: Boolean; AIndex: Integer;
      AValue: Boolean); stdcall;
    procedure SetCommandVisible(ASecondary: Boolean; AIndex: Integer;
      AValue: Boolean); stdcall;
    procedure SetCommandChecked(ASecondary: Boolean; AIndex: Integer;
      AValue: Boolean); stdcall;
    function GetCommandChecked(ASecondary: Boolean; AIndex: Integer)
      : Boolean; stdcall;
    procedure OpenOverflow; stdcall;
    procedure CloseOverflow; stdcall;
    function IsOverflowOpen: Boolean; stdcall;
    procedure SetOnOpened(ACallback: NativeInt); stdcall;
    procedure SetOnClosed(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSCommandBar: ICWSCommandBar; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Forms, FMX.Controls;

destructor TCWSCommandBarOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FCommandBar := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnOpenedCallback := 0;
    FWrapper.FOnClosedCallback := 0;
  end;

  inherited;
end;

function TCWSCommandBar.RequireCommandBar: TCWSFMXCommandBar;
begin
  if FCommandBar = nil then
    raise Exception.Create('CWStudio command bar has not been created.');

  Result := FCommandBar;
end;

function TCWSCommandBar.RequireCommand(ASecondary: Boolean; AIndex: Integer)
  : TCWSFMXAppBarCommand;
var
  Bar: TCWSFMXCommandBar;
begin
  Bar := RequireCommandBar;

  if ASecondary then
  begin
    if (AIndex < 0) or (AIndex >= Bar.SecondaryCommands.Count) then
      raise Exception.Create('Invalid secondary command index.');
    Result := Bar.SecondaryCommands[AIndex];
  end
  else
  begin
    if (AIndex < 0) or (AIndex >= Bar.PrimaryCommands.Count) then
      raise Exception.Create('Invalid primary command index.');
    Result := Bar.PrimaryCommands[AIndex];
  end;
end;

procedure TCWSCommandBar.ApplyCallbacks;
begin
  if FCommandBar = nil then
    Exit;

  if FOnOpenedCallback = 0 then
    FCommandBar.OnOpened := nil
  else
    FCommandBar.OnOpened := CommandBarOpened;

  if FOnClosedCallback = 0 then
    FCommandBar.OnClosed := nil
  else
    FCommandBar.OnClosed := CommandBarClosed;
end;

procedure TCWSCommandBar.CommandClick(Sender: TObject);
var
  Command: TCWSFMXAppBarCommand;
  Callback: TCWSCommandBarCallback;
begin
  if not(Sender is TCWSFMXAppBarCommand) then
    Exit;

  Command := TCWSFMXAppBarCommand(Sender);
  if Command.Tag = 0 then
    Exit;

  Callback := TCWSCommandBarCallback(Pointer(Command.Tag));
  Callback;
end;

procedure TCWSCommandBar.CommandBarOpened(Sender: TObject);
var
  Callback: TCWSCommandBarCallback;
begin
  if FOnOpenedCallback = 0 then
    Exit;

  Callback := TCWSCommandBarCallback(Pointer(FOnOpenedCallback));
  Callback;
end;

procedure TCWSCommandBar.CommandBarClosed(Sender: TObject);
var
  Callback: TCWSCommandBarCallback;
begin
  if FOnClosedCallback = 0 then
    Exit;

  Callback := TCWSCommandBarCallback(Pointer(FOnClosedCallback));
  Callback;
end;

procedure TCWSCommandBar.CreateCommandBar(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FCommandBar <> nil then
    raise Exception.Create('CWStudio command bar has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if (ParentObject = nil) or not((ParentObject is TControl) or
    (ParentObject is TCommonCustomForm)) then
    raise Exception.Create
      ('Command bar parent must be an FMX control or form.');

  FOwner := TCWSCommandBarOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FCommandBar := TCWSFMXCommandBar.Create(TComponent(ParentObject));
    FCommandBar.Parent := ParentObject;
    ApplyCallbacks;
  except
    FreeAndNil(FCommandBar);
    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSCommandBar.DestroyCommandBar;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FCommandBar <> nil then
  begin
    FCommandBar.OnOpened := nil;
    FCommandBar.OnClosed := nil;
    FOnOpenedCallback := 0;
    FOnClosedCallback := 0;
    FCommandBar.CloseOverflow;
    FCommandBar.Free;
    FCommandBar := nil;
  end;

  FreeAndNil(FOwner);
end;

destructor TCWSCommandBar.Destroy;
begin
  DestroyCommandBar;
  inherited;
end;

function TCWSCommandBar.GetHandle: TFmxObject;
begin
  Result := RequireCommandBar;
end;

procedure TCWSCommandBar.SetPosition(X, Y: Single);
begin
  RequireCommandBar.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSCommandBar.SetBounds(X, Y, AWidth, AHeight: Single);
var
  Bar: TCWSFMXCommandBar;
begin
  Bar := RequireCommandBar;
  Bar.Position.Point := TPointF.Create(X, Y);
  Bar.Width := AWidth;
  Bar.Height := AHeight;
end;

procedure TCWSCommandBar.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid command bar alignment.');

  RequireCommandBar.Align := TAlignLayout(AValue);
end;

procedure TCWSCommandBar.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid command bar anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireCommandBar.Anchors := Anchors;
end;

procedure TCWSCommandBar.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  Bar: TCWSFMXCommandBar;
begin
  Bar := RequireCommandBar;
  Bar.Margins.Left := ALeft;
  Bar.Margins.Top := ATop;
  Bar.Margins.Right := ARight;
  Bar.Margins.Bottom := ABottom;
end;

procedure TCWSCommandBar.SetLabelPosition(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXCommandLabelPosition))) or
    (AValue > Ord(High(TCWSFMXCommandLabelPosition))) then
    raise Exception.Create('Invalid command label position.');

  RequireCommandBar.DefaultLabelPosition := TCWSFMXCommandLabelPosition(AValue);
end;

procedure TCWSCommandBar.SetCommandAlignment(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXCommandAlignment))) or
    (AValue > Ord(High(TCWSFMXCommandAlignment))) then
    raise Exception.Create('Invalid command alignment.');

  RequireCommandBar.CommandAlignment := TCWSFMXCommandAlignment(AValue);
end;

procedure TCWSCommandBar.SetOverflowButtonVisibility(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXOverflowButtonVisibility))) or
    (AValue > Ord(High(TCWSFMXOverflowButtonVisibility))) then
    raise Exception.Create('Invalid overflow button visibility.');

  RequireCommandBar.OverflowButtonVisibility :=
    TCWSFMXOverflowButtonVisibility(AValue);
end;

procedure TCWSCommandBar.SetDynamicOverflowEnabled(AValue: Boolean);
begin
  RequireCommandBar.IsDynamicOverflowEnabled := AValue;
end;

procedure TCWSCommandBar.SetAutoSize(AValue: Boolean);
begin
  RequireCommandBar.AutoSize := AValue;
end;

function TCWSCommandBar.AddCommand(ASecondary: Boolean; AKind: Integer;
  const AText, AGlyph, AIconFontFamily: WideString;
  ACallback: NativeInt): Integer;
var
  Commands: TCWSFMXAppBarCommands;
  Command: TCWSFMXAppBarCommand;
begin
  if (AKind < Ord(Low(TCWSFMXAppBarCommandKind))) or
    (AKind > Ord(High(TCWSFMXAppBarCommandKind))) then
    raise Exception.Create('Invalid command kind.');

  if ASecondary then
    Commands := RequireCommandBar.SecondaryCommands
  else
    Commands := RequireCommandBar.PrimaryCommands;

  Result := Commands.Count;
  Command := Commands.Add;
  try
    Command.Kind := TCWSFMXAppBarCommandKind(AKind);

    if Command.Kind <> cbkSeparator then
    begin
      Command.Text := AText;
      Command.Icon.Glyph := AGlyph;
      if AIconFontFamily <> '' then
        Command.Icon.FontFamily := AIconFontFamily;

      Command.Tag := ACallback;
      if ACallback <> 0 then
        Command.OnClick := CommandClick;
    end;
  except
    Command.Free;
    raise;
  end;
end;

function TCWSCommandBar.AddPrimaryCommand(AKind: Integer;
  const AText, AGlyph, AIconFontFamily: WideString;
  ACallback: NativeInt): Integer;
begin
  Result := AddCommand(False, AKind, AText, AGlyph, AIconFontFamily, ACallback);
end;

function TCWSCommandBar.AddSecondaryCommand(AKind: Integer;
  const AText, AGlyph, AIconFontFamily: WideString;
  ACallback: NativeInt): Integer;
begin
  Result := AddCommand(True, AKind, AText, AGlyph, AIconFontFamily, ACallback);
end;

function TCWSCommandBar.GetPrimaryCommandCount: Integer;
begin
  Result := RequireCommandBar.PrimaryCommands.Count;
end;

function TCWSCommandBar.GetSecondaryCommandCount: Integer;
begin
  Result := RequireCommandBar.SecondaryCommands.Count;
end;

procedure TCWSCommandBar.SetCommandEnabled(ASecondary: Boolean; AIndex: Integer;
  AValue: Boolean);
begin
  RequireCommand(ASecondary, AIndex).Enabled := AValue;
end;

procedure TCWSCommandBar.SetCommandVisible(ASecondary: Boolean; AIndex: Integer;
  AValue: Boolean);
begin
  RequireCommand(ASecondary, AIndex).Visible := AValue;
end;

procedure TCWSCommandBar.SetCommandChecked(ASecondary: Boolean; AIndex: Integer;
  AValue: Boolean);
var
  Command: TCWSFMXAppBarCommand;
begin
  Command := RequireCommand(ASecondary, AIndex);
  if Command.Kind <> cbkToggle then
    raise Exception.Create('Only toggle commands have a checked state.');

  Command.IsChecked := AValue;
end;

function TCWSCommandBar.GetCommandChecked(ASecondary: Boolean;
  AIndex: Integer): Boolean;
var
  Command: TCWSFMXAppBarCommand;
begin
  Command := RequireCommand(ASecondary, AIndex);
  if Command.Kind <> cbkToggle then
    raise Exception.Create('Only toggle commands have a checked state.');

  Result := Command.IsChecked;
end;

procedure TCWSCommandBar.OpenOverflow;
begin
  RequireCommandBar.OpenOverflow(False);
end;

procedure TCWSCommandBar.CloseOverflow;
begin
  RequireCommandBar.CloseOverflow;
end;

function TCWSCommandBar.IsOverflowOpen: Boolean;
begin
  Result := RequireCommandBar.IsOverflowOpen;
end;

procedure TCWSCommandBar.SetOnOpened(ACallback: NativeInt);
begin
  FOnOpenedCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSCommandBar.SetOnClosed(ACallback: NativeInt);
begin
  FOnClosedCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSCommandBar.SetEnabled(AValue: Boolean);
begin
  RequireCommandBar.Enabled := AValue;
end;

procedure TCWSCommandBar.SetVisible(AValue: Boolean);
begin
  RequireCommandBar.Visible := AValue;
end;

function InitCWSCommandBar: ICWSCommandBar;
begin
  Result := TCWSCommandBar.Create;
end;

exports
  InitCWSCommandBar;

end.
