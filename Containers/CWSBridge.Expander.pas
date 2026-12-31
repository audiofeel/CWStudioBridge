unit CWSBridge.Expander;

interface

uses
  System.Classes,
  FMX.Types,
  CWSFMX.WinUI.Expander;

type
  ICWSExpander = interface(IUnknown)
    ['{A62E4F91-7C35-4B18-9D02-E6A1C8F57340}']
    procedure CreateExpander(AParent: NativeInt); stdcall;
    procedure DestroyExpander; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetPadding(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetIsExpanded(AValue: Boolean); stdcall;
    function GetIsExpanded: Boolean; stdcall;
    procedure Toggle; stdcall;
    procedure SetExpandDirection(AValue: Integer); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetContentHeight(AValue: Single); stdcall;
    procedure SetHeaderFillColor(AValue: Cardinal); stdcall;
    procedure SetContentFillColor(AValue: Cardinal); stdcall;
    procedure SetBorderColor(AValue: Cardinal); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetOnExpanding(ACallback: NativeInt); stdcall;
    procedure SetOnCollapsed(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSExpander = class;

  TCWSExpanderOwner = class(TComponent)
  private
    FWrapper: TCWSExpander;
  public
    destructor Destroy; override;
  end;

  TCWSExpanderCallback = procedure; stdcall;

  TCWSExpander = class(TInterfacedObject, ICWSExpander)
  private
    FExpander: TCWSFMXExpander;
    FOwner: TCWSExpanderOwner;
    FOnExpandingCallback: NativeInt;
    FOnCollapsedCallback: NativeInt;

    function RequireExpander: TCWSFMXExpander;

    procedure ApplyCallbacks;
    procedure ExpanderExpanding(Sender: TObject);
    procedure ExpanderCollapsed(Sender: TObject);

  public
    destructor Destroy; override;

    procedure CreateExpander(AParent: NativeInt); stdcall;
    procedure DestroyExpander; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetPadding(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetHeader(const AValue: WideString); stdcall;
    procedure SetIsExpanded(AValue: Boolean); stdcall;
    function GetIsExpanded: Boolean; stdcall;
    procedure Toggle; stdcall;
    procedure SetExpandDirection(AValue: Integer); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetContentHeight(AValue: Single); stdcall;
    procedure SetHeaderFillColor(AValue: Cardinal); stdcall;
    procedure SetContentFillColor(AValue: Cardinal); stdcall;
    procedure SetBorderColor(AValue: Cardinal); stdcall;
    procedure SetTextColor(AValue: Cardinal); stdcall;
    procedure SetOnExpanding(ACallback: NativeInt); stdcall;
    procedure SetOnCollapsed(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSExpander: ICWSExpander; stdcall;

implementation

uses
  System.UITypes, System.Types, System.SysUtils;

destructor TCWSExpanderOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FExpander := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnExpandingCallback := 0;
    FWrapper.FOnCollapsedCallback := 0;
  end;

  inherited;
end;

function TCWSExpander.RequireExpander: TCWSFMXExpander;
begin
  if FExpander = nil then
    raise Exception.Create('CWStudio expander has not been created.');

  Result := FExpander;
end;

procedure TCWSExpander.ApplyCallbacks;
begin
  if FExpander = nil then
    Exit;

  if FOnExpandingCallback = 0 then
    FExpander.OnExpanding := nil
  else
    FExpander.OnExpanding := ExpanderExpanding;

  if FOnCollapsedCallback = 0 then
    FExpander.OnCollapsed := nil
  else
    FExpander.OnCollapsed := ExpanderCollapsed;
end;

procedure TCWSExpander.ExpanderExpanding(Sender: TObject);
var
  Callback: TCWSExpanderCallback;
begin
  if FOnExpandingCallback = 0 then
    Exit;

  Callback := TCWSExpanderCallback(Pointer(FOnExpandingCallback));
  Callback;
end;

procedure TCWSExpander.ExpanderCollapsed(Sender: TObject);
var
  Callback: TCWSExpanderCallback;
begin
  if FOnCollapsedCallback = 0 then
    Exit;

  Callback := TCWSExpanderCallback(Pointer(FOnCollapsedCallback));
  Callback;
end;

procedure TCWSExpander.SetOnExpanding(ACallback: NativeInt);
begin
  FOnExpandingCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSExpander.SetOnCollapsed(ACallback: NativeInt);
begin
  FOnCollapsedCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSExpander.CreateExpander(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FExpander <> nil then
    raise Exception.Create('CWStudio expander has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSExpanderOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FExpander := TCWSFMXExpander.Create(TComponent(ParentObject));
    FExpander.Parent := ParentObject;

    ApplyCallbacks;
  except
    if FExpander <> nil then
    begin
      FExpander.Free;
      FExpander := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSExpander.DestroyExpander;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FExpander <> nil then
  begin
    FExpander.OnExpanding := nil;
    FExpander.OnCollapsed := nil;

    FExpander.Free;
    FExpander := nil;
  end;

  FreeAndNil(FOwner);

  FOnExpandingCallback := 0;
  FOnCollapsedCallback := 0;
end;

destructor TCWSExpander.Destroy;
begin
  DestroyExpander;
  inherited;
end;

function TCWSExpander.GetHandle: TFmxObject;
begin
  Result := RequireExpander;
end;

procedure TCWSExpander.SetPosition(X, Y: Single);
begin
  RequireExpander.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSExpander.SetBounds(
  X, Y, AWidth, AHeight: Single);
var
  E: TCWSFMXExpander;
begin
  E := RequireExpander;

  E.Position.Point := TPointF.Create(X, Y);
  E.Width := AWidth;
  E.Height := AHeight;
end;

procedure TCWSExpander.SetSize(AWidth, AHeight: Single);
var
  E: TCWSFMXExpander;
begin
  E := RequireExpander;

  E.Width := AWidth;
  E.Height := AHeight;
end;

procedure TCWSExpander.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
     (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid expander alignment.');

  RequireExpander.Align := TAlignLayout(AValue);
end;

procedure TCWSExpander.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid expander anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireExpander.Anchors := Anchors;
end;

procedure TCWSExpander.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  E: TCWSFMXExpander;
begin
  E := RequireExpander;

  E.Margins.Left := ALeft;
  E.Margins.Top := ATop;
  E.Margins.Right := ARight;
  E.Margins.Bottom := ABottom;
end;

procedure TCWSExpander.SetPadding(ALeft, ATop, ARight, ABottom: Single);
var
  E: TCWSFMXExpander;
begin
  E := RequireExpander;

  E.Padding.Left := ALeft;
  E.Padding.Top := ATop;
  E.Padding.Right := ARight;
  E.Padding.Bottom := ABottom;
end;

procedure TCWSExpander.SetHeader(const AValue: WideString);
begin
  RequireExpander.Header := AValue;
end;

procedure TCWSExpander.SetIsExpanded(AValue: Boolean);
begin
  RequireExpander.IsExpanded := AValue;
end;

function TCWSExpander.GetIsExpanded: Boolean;
begin
  Result := RequireExpander.IsExpanded;
end;

procedure TCWSExpander.Toggle;
begin
  RequireExpander.Toggle;
end;

procedure TCWSExpander.SetExpandDirection(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXExpandDirection))) or
     (AValue > Ord(High(TCWSFMXExpandDirection))) then
    raise Exception.Create('Invalid expander direction.');

  RequireExpander.ExpandDirection := TCWSFMXExpandDirection(AValue);
end;

procedure TCWSExpander.SetAnimations(AValue: Boolean);
begin
  RequireExpander.Animations := AValue;
end;

procedure TCWSExpander.SetContentHeight(AValue: Single);
begin
  RequireExpander.ContentHeight := AValue;
end;

procedure TCWSExpander.SetHeaderFillColor(AValue: Cardinal);
begin
  RequireExpander.HeaderFillColor := TAlphaColor(AValue);
end;

procedure TCWSExpander.SetContentFillColor(AValue: Cardinal);
begin
  RequireExpander.ContentFillColor := TAlphaColor(AValue);
end;

procedure TCWSExpander.SetBorderColor(AValue: Cardinal);
begin
  RequireExpander.BorderColor := TAlphaColor(AValue);
end;

procedure TCWSExpander.SetTextColor(AValue: Cardinal);
begin
  RequireExpander.TextColor := TAlphaColor(AValue);
end;

procedure TCWSExpander.SetEnabled(AValue: Boolean);
begin
  RequireExpander.Enabled := AValue;
end;

procedure TCWSExpander.SetVisible(AValue: Boolean);
begin
  RequireExpander.Visible := AValue;
end;

function InitCWSExpander: ICWSExpander;
begin
  Result := TCWSExpander.Create;
end;

exports
  InitCWSExpander;

end.
