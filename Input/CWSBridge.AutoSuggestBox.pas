unit CWSBridge.AutoSuggestBox;

interface

uses
  System.Classes,
  CWSFMX.WinUI.AutoSuggestBox;

type
  ICWSAutoSuggestBox = interface(IUnknown)
    ['{F2A64B91-3D7C-4E85-A019-6B2D9F40C753}']
    procedure CreateAutoSuggestBox(AParent: NativeInt); stdcall;
    procedure DestroyAutoSuggestBox; stdcall;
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
    procedure SetReadOnly(AValue: Boolean); stdcall;
    procedure SetShowClearButton(AValue: Boolean); stdcall;
    procedure AddItem(const AValue: WideString); stdcall;
    procedure ClearItems; stdcall;
    function GetItemCount: Integer; stdcall;
    procedure AddSuggestion(const AValue: WideString); stdcall;
    procedure ClearSuggestions; stdcall;
    function GetSuggestionCount: Integer; stdcall;
    procedure SetAutoFilter(AValue: Boolean); stdcall;
    procedure SetShowQueryButton(AValue: Boolean); stdcall;
    procedure SetMaxSuggestionCount(AValue: Integer); stdcall;
    procedure ShowSuggestions; stdcall;
    procedure HideSuggestions; stdcall;
    function SuggestionsOpen: Boolean; stdcall;
    function GetLastChosenIndex: Integer; stdcall;
    function GetLastSubmittedIndex: Integer; stdcall;
    function GetLastSubmittedQuery: WideString; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SelectAll; stdcall;
    procedure SetOnTextChanged(ACallback: NativeInt); stdcall;
    procedure SetOnSuggestionChosen(ACallback: NativeInt); stdcall;
    procedure SetOnQuerySubmitted(ACallback: NativeInt); stdcall;
  end;

  TCWSAutoSuggestBox = class;

  TCWSAutoSuggestBoxOwner = class(TComponent)
  private
    FWrapper: TCWSAutoSuggestBox;
  public
    destructor Destroy; override;
  end;

  TCWSAutoSuggestBoxCallback = procedure; stdcall;

  TCWSAutoSuggestBox = class(TInterfacedObject, ICWSAutoSuggestBox)
  private
    FAutoSuggestBox: TCWSFMXAutoSuggestBox;
    FOwner: TCWSAutoSuggestBoxOwner;
    FOnTextChangedCallback: NativeInt;
    FOnSuggestionChosenCallback: NativeInt;
    FOnQuerySubmittedCallback: NativeInt;
    FLastChosenIndex: Integer;
    FLastSubmittedIndex: Integer;
    FLastSubmittedQuery: string;

    function RequireAutoSuggestBox: TCWSFMXAutoSuggestBox;
    procedure ApplyCallbacks;
    procedure AutoSuggestTextChanged(Sender: TObject);
    procedure AutoSuggestSuggestionChosen(Sender: TObject;
      const AIndex: Integer);
    procedure AutoSuggestQuerySubmitted(Sender: TObject;
      const AQueryText: string; const AChosenIndex: Integer);
  public
    destructor Destroy; override;

    procedure CreateAutoSuggestBox(AParent: NativeInt); stdcall;
    procedure DestroyAutoSuggestBox; stdcall;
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
    procedure SetReadOnly(AValue: Boolean); stdcall;
    procedure SetShowClearButton(AValue: Boolean); stdcall;
    procedure AddItem(const AValue: WideString); stdcall;
    procedure ClearItems; stdcall;
    function GetItemCount: Integer; stdcall;
    procedure AddSuggestion(const AValue: WideString); stdcall;
    procedure ClearSuggestions; stdcall;
    function GetSuggestionCount: Integer; stdcall;
    procedure SetAutoFilter(AValue: Boolean); stdcall;
    procedure SetShowQueryButton(AValue: Boolean); stdcall;
    procedure SetMaxSuggestionCount(AValue: Integer); stdcall;
    procedure ShowSuggestions; stdcall;
    procedure HideSuggestions; stdcall;
    function SuggestionsOpen: Boolean; stdcall;
    function GetLastChosenIndex: Integer; stdcall;
    function GetLastSubmittedIndex: Integer; stdcall;
    function GetLastSubmittedQuery: WideString; stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
    procedure SelectAll; stdcall;
    procedure SetOnTextChanged(ACallback: NativeInt); stdcall;
    procedure SetOnSuggestionChosen(ACallback: NativeInt); stdcall;
    procedure SetOnQuerySubmitted(ACallback: NativeInt); stdcall;
  end;

function InitCWSAutoSuggestBox: ICWSAutoSuggestBox; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Types;

destructor TCWSAutoSuggestBoxOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FAutoSuggestBox := nil;
    FWrapper.FOwner := nil;
    FWrapper.FOnTextChangedCallback := 0;
    FWrapper.FOnSuggestionChosenCallback := 0;
    FWrapper.FOnQuerySubmittedCallback := 0;
  end;

  inherited;
end;

function TCWSAutoSuggestBox.RequireAutoSuggestBox: TCWSFMXAutoSuggestBox;
begin
  if FAutoSuggestBox = nil then
    raise Exception.Create('CWStudio auto-suggest box has not been created.');

  Result := FAutoSuggestBox;
end;

procedure TCWSAutoSuggestBox.ApplyCallbacks;
begin
  if FAutoSuggestBox = nil then
    Exit;

  if FOnTextChangedCallback = 0 then
    FAutoSuggestBox.OnTextChanged := nil
  else
    FAutoSuggestBox.OnTextChanged := AutoSuggestTextChanged;

  if FOnSuggestionChosenCallback = 0 then
    FAutoSuggestBox.OnSuggestionChosen := nil
  else
    FAutoSuggestBox.OnSuggestionChosen := AutoSuggestSuggestionChosen;

  if FOnQuerySubmittedCallback = 0 then
    FAutoSuggestBox.OnQuerySubmitted := nil
  else
    FAutoSuggestBox.OnQuerySubmitted := AutoSuggestQuerySubmitted;
end;

procedure TCWSAutoSuggestBox.AutoSuggestTextChanged(Sender: TObject);
var
  Callback: TCWSAutoSuggestBoxCallback;
begin
  if FOnTextChangedCallback = 0 then
    Exit;

  Callback := TCWSAutoSuggestBoxCallback(Pointer(FOnTextChangedCallback));
  Callback;
end;

procedure TCWSAutoSuggestBox.AutoSuggestSuggestionChosen(Sender: TObject;
  const AIndex: Integer);
var
  Callback: TCWSAutoSuggestBoxCallback;
begin
  FLastChosenIndex := AIndex;

  if FOnSuggestionChosenCallback = 0 then
    Exit;

  Callback := TCWSAutoSuggestBoxCallback(Pointer(FOnSuggestionChosenCallback));
  Callback;
end;

procedure TCWSAutoSuggestBox.AutoSuggestQuerySubmitted(Sender: TObject;
  const AQueryText: string; const AChosenIndex: Integer);
var
  Callback: TCWSAutoSuggestBoxCallback;
begin
  FLastSubmittedQuery := AQueryText;
  FLastSubmittedIndex := AChosenIndex;

  if FOnQuerySubmittedCallback = 0 then
    Exit;

  Callback := TCWSAutoSuggestBoxCallback(Pointer(FOnQuerySubmittedCallback));
  Callback;
end;

procedure TCWSAutoSuggestBox.CreateAutoSuggestBox(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FAutoSuggestBox <> nil then
    raise Exception.Create
      ('CWStudio auto-suggest box has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if ParentObject = nil then
    raise Exception.Create('Invalid FMX parent handle.');

  FOwner := TCWSAutoSuggestBoxOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FAutoSuggestBox := TCWSFMXAutoSuggestBox.Create(TComponent(ParentObject));
    FAutoSuggestBox.Parent := ParentObject;
    FLastChosenIndex := -1;
    FLastSubmittedIndex := -1;
    FLastSubmittedQuery := '';
    ApplyCallbacks;
  except
    if FAutoSuggestBox <> nil then
    begin
      FAutoSuggestBox.OnTextChanged := nil;
      FAutoSuggestBox.OnSuggestionChosen := nil;
      FAutoSuggestBox.OnQuerySubmitted := nil;
      FAutoSuggestBox.HideSuggestions;
      FAutoSuggestBox.Free;
      FAutoSuggestBox := nil;
    end;

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSAutoSuggestBox.DestroyAutoSuggestBox;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FAutoSuggestBox <> nil then
  begin
    FAutoSuggestBox.OnTextChanged := nil;
    FAutoSuggestBox.OnSuggestionChosen := nil;
    FAutoSuggestBox.OnQuerySubmitted := nil;
    FAutoSuggestBox.HideSuggestions;
    FAutoSuggestBox.Free;
    FAutoSuggestBox := nil;
  end;

  FreeAndNil(FOwner);
  FOnTextChangedCallback := 0;
  FOnSuggestionChosenCallback := 0;
  FOnQuerySubmittedCallback := 0;
  FLastChosenIndex := -1;
  FLastSubmittedIndex := -1;
  FLastSubmittedQuery := '';
end;

destructor TCWSAutoSuggestBox.Destroy;
begin
  DestroyAutoSuggestBox;
  inherited;
end;

procedure TCWSAutoSuggestBox.SetPosition(X, Y: Single);
begin
  RequireAutoSuggestBox.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSAutoSuggestBox.SetBounds(X, Y, AWidth, AHeight: Single);
var
  C: TCWSFMXAutoSuggestBox;
begin
  C := RequireAutoSuggestBox;
  C.Position.Point := TPointF.Create(X, Y);
  C.Width := AWidth;
  C.Height := AHeight;
end;

procedure TCWSAutoSuggestBox.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
    (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid auto-suggest box alignment.');

  RequireAutoSuggestBox.Align := TAlignLayout(AValue);
end;

procedure TCWSAutoSuggestBox.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid auto suggest box anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireAutoSuggestBox.Anchors := Anchors;
end;

procedure TCWSAutoSuggestBox.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  C: TCWSFMXAutoSuggestBox;
begin
  C := RequireAutoSuggestBox;
  C.Margins.Left := ALeft;
  C.Margins.Top := ATop;
  C.Margins.Right := ARight;
  C.Margins.Bottom := ABottom;
end;

procedure TCWSAutoSuggestBox.SetAutoSize(AValue: Boolean);
begin
  RequireAutoSuggestBox.AutoSize := AValue;
end;

procedure TCWSAutoSuggestBox.SetText(const AValue: WideString);
begin
  RequireAutoSuggestBox.Text := AValue;
end;

function TCWSAutoSuggestBox.GetText: WideString;
begin
  Result := RequireAutoSuggestBox.Text;
end;

procedure TCWSAutoSuggestBox.SetHeader(const AValue: WideString);
begin
  RequireAutoSuggestBox.Header := AValue;
end;

procedure TCWSAutoSuggestBox.SetPlaceholderText(const AValue: WideString);
begin
  RequireAutoSuggestBox.PlaceholderText := AValue;
end;

procedure TCWSAutoSuggestBox.SetMaxLength(AValue: Integer);
begin
  RequireAutoSuggestBox.MaxLength := AValue;
end;

procedure TCWSAutoSuggestBox.SetReadOnly(AValue: Boolean);
begin
  RequireAutoSuggestBox.ReadOnly := AValue;
end;

procedure TCWSAutoSuggestBox.SetShowClearButton(AValue: Boolean);
begin
  RequireAutoSuggestBox.ShowClearButton := AValue;
end;

procedure TCWSAutoSuggestBox.AddItem(const AValue: WideString);
begin
  RequireAutoSuggestBox.Items.Add(AValue);
end;

procedure TCWSAutoSuggestBox.ClearItems;
var
  C: TCWSFMXAutoSuggestBox;
begin
  C := RequireAutoSuggestBox;
  C.Items.Clear;
  C.Suggestions.Clear;
end;

function TCWSAutoSuggestBox.GetItemCount: Integer;
begin
  Result := RequireAutoSuggestBox.Items.Count;
end;

procedure TCWSAutoSuggestBox.AddSuggestion(const AValue: WideString);
begin
  RequireAutoSuggestBox.Suggestions.Add(AValue);
end;

procedure TCWSAutoSuggestBox.ClearSuggestions;
begin
  RequireAutoSuggestBox.Suggestions.Clear;
end;

function TCWSAutoSuggestBox.GetSuggestionCount: Integer;
begin
  Result := RequireAutoSuggestBox.Suggestions.Count;
end;

procedure TCWSAutoSuggestBox.SetAutoFilter(AValue: Boolean);
begin
  RequireAutoSuggestBox.AutoFilter := AValue;
end;

procedure TCWSAutoSuggestBox.SetShowQueryButton(AValue: Boolean);
begin
  RequireAutoSuggestBox.ShowQueryButton := AValue;
end;

procedure TCWSAutoSuggestBox.SetMaxSuggestionCount(AValue: Integer);
begin
  RequireAutoSuggestBox.MaxSuggestionCount := AValue;
end;

procedure TCWSAutoSuggestBox.ShowSuggestions;
begin
  RequireAutoSuggestBox.ShowSuggestions;
end;

procedure TCWSAutoSuggestBox.HideSuggestions;
begin
  RequireAutoSuggestBox.HideSuggestions;
end;

function TCWSAutoSuggestBox.SuggestionsOpen: Boolean;
begin
  Result := RequireAutoSuggestBox.SuggestionsOpen;
end;

function TCWSAutoSuggestBox.GetLastChosenIndex: Integer;
begin
  Result := FLastChosenIndex;
end;

function TCWSAutoSuggestBox.GetLastSubmittedIndex: Integer;
begin
  Result := FLastSubmittedIndex;
end;

function TCWSAutoSuggestBox.GetLastSubmittedQuery: WideString;
begin
  Result := FLastSubmittedQuery;
end;

procedure TCWSAutoSuggestBox.SetEnabled(AValue: Boolean);
begin
  RequireAutoSuggestBox.Enabled := AValue;
end;

procedure TCWSAutoSuggestBox.SetVisible(AValue: Boolean);
begin
  RequireAutoSuggestBox.Visible := AValue;
end;

procedure TCWSAutoSuggestBox.SelectAll;
begin
  RequireAutoSuggestBox.SelectAll;
end;

procedure TCWSAutoSuggestBox.SetOnTextChanged(ACallback: NativeInt);
begin
  FOnTextChangedCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSAutoSuggestBox.SetOnSuggestionChosen(ACallback: NativeInt);
begin
  FOnSuggestionChosenCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSAutoSuggestBox.SetOnQuerySubmitted(ACallback: NativeInt);
begin
  FOnQuerySubmittedCallback := ACallback;
  ApplyCallbacks;
end;

function InitCWSAutoSuggestBox: ICWSAutoSuggestBox;
begin
  Result := TCWSAutoSuggestBox.Create;
end;

exports
  InitCWSAutoSuggestBox;

end.
