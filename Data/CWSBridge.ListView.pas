unit CWSBridge.ListView;

interface

uses
  System.Classes,
  FMX.Types,
  CWSFMX.WinUI.ListView, CWSFMX.WinUI.Icon;

type
  ICWSListView = interface(IUnknown)
    ['{E61B8A43-9D52-4F07-A3C6-81D5E7204B96}']
    procedure CreateListView(AParent: NativeInt); stdcall;
    procedure DestroyListView; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    function AddItem(const AText, ADetail: WideString): Integer; stdcall;
    procedure ClearItems; stdcall;
    function GetCount: Integer; stdcall;
    procedure SetItemText(AIndex: Integer;
      const AText: WideString); stdcall;
    function GetItemText(AIndex: Integer): WideString; stdcall;
    procedure SetItemDetail(AIndex: Integer;
      const ADetail: WideString); stdcall;
    function GetItemDetail(AIndex: Integer): WideString; stdcall;
    procedure SetItemValues(AIndex: Integer;
      const AValues: WideString); stdcall;
    function GetItemValues(AIndex: Integer): WideString; stdcall;
    procedure SetItemTag(AIndex: Integer; AValue: NativeInt); stdcall;
    function GetItemTag(AIndex: Integer): NativeInt; stdcall;
    procedure SetItemEnabled(AIndex: Integer; AValue: Boolean); stdcall;
    function GetItemEnabled(AIndex: Integer): Boolean; stdcall;
    procedure SetSelectionMode(AValue: Integer); stdcall;
    procedure SetSelectionFollowsFocus(AValue: Boolean); stdcall;
    function GetSelectionFollowsFocus: Boolean; stdcall;
    procedure SetItemSelected(AIndex: Integer; AValue: Boolean); stdcall;
    function GetItemSelected(AIndex: Integer): Boolean; stdcall;
    procedure SetSelectedIndex(AIndex: Integer); stdcall;
    function GetSelectedIndex: Integer; stdcall;
    function GetCurrentIndex: Integer; stdcall;
    function GetSelectedCount: Integer; stdcall;
    procedure SelectAll; stdcall;
    procedure ClearSelection; stdcall;
    procedure ScrollIntoView(AIndex: Integer); stdcall;
    procedure SetItemPreset(AValue: Integer); stdcall;
    procedure SetItemHeight(AValue: Integer); stdcall;
    function GetItemHeight: Integer; stdcall;
    procedure SetEmptyText(const AValue: WideString); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetSmoothScrolling(AValue: Boolean); stdcall;
    procedure SetVirtualMode(AValue: Boolean); stdcall;
    procedure SetItemCount(AValue: Integer); stdcall;
    procedure SetHasMoreItems(AValue: Boolean); stdcall;
    function GetHasMoreItems: Boolean; stdcall;
    procedure SetVirtualItemText(const AValue: WideString); stdcall;
    procedure SetVirtualItemDetail(const AValue: WideString); stdcall;
    procedure SetVirtualItemValues(const AValues: WideString); stdcall;
    procedure SetVirtualItemTag(AValue: NativeInt); stdcall;
    procedure SetVirtualItemEnabled(AValue: Boolean); stdcall;
    procedure SetVirtualItemLoaded(AValue: Boolean); stdcall;
    procedure InvalidateItems(AFirst, ALast: Integer); stdcall;
    procedure RefreshItems; stdcall;
    procedure SetOnItemClick(ACallback: NativeInt); stdcall;
    procedure SetOnSelectionChanged(ACallback: NativeInt); stdcall;
    procedure SetOnGetItem(ACallback: NativeInt); stdcall;
    procedure SetOnRangeNeeded(ACallback: NativeInt); stdcall;
    procedure SetOnLoadMore(ACallback: NativeInt); stdcall;
    procedure SetCanFocus(AValue: Boolean); stdcall;
    procedure SetTabStop(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  ICWSListViewIconAccess = interface(IUnknown)
    ['{A6C41F92-5D73-4B08-9E26-7F1D3A5C804B}']
    procedure AssignItemIcon(AIndex: Integer; AIcon: TCWSFMXIcon); stdcall;
  end;

  TCWSListView = class;

  TCWSListViewOwner = class(TComponent)
  private
    FWrapper: TCWSListView;
  public
    destructor Destroy; override;
  end;

  TCWSListViewCallback = procedure; stdcall;
  TCWSListViewItemClickCallback = procedure(AIndex: Integer); stdcall;
  TCWSListViewGetItemCallback = procedure(AIndex: Integer); stdcall;
  TCWSListViewRangeCallback = procedure(AFirst, ALast: Integer); stdcall;

  TCWSListView = class(
    TInterfacedObject,
    ICWSListView,
    ICWSListViewIconAccess)
  private
    FListView: TCWSFMXListView;
    FOwner: TCWSListViewOwner;

    FOnItemClickCallback: NativeInt;
    FOnSelectionChangedCallback: NativeInt;
    FOnGetItemCallback: NativeInt;
    FOnRangeNeededCallback: NativeInt;
    FOnLoadMoreCallback: NativeInt;

    FVirtualItem: TCWSFMXListItem;

    function RequireListView: TCWSFMXListView;
    function RequireItem(AIndex: Integer): TCWSFMXListItem;

    procedure ApplyCallbacks;

    procedure ListItemClick(
      Sender: TObject;
      const AIndex: Integer);

    procedure SelectionChanged(Sender: TObject);

    procedure GetVirtualItem(
      Sender: TObject;
      const AIndex: Integer;
      const AItem: TCWSFMXListItem);

    procedure RangeNeeded(
      Sender: TObject;
      const AFirst, ALast: Integer);

    procedure LoadMore(Sender: TObject);

  public
    destructor Destroy; override;

    procedure CreateListView(AParent: NativeInt); stdcall;
    procedure DestroyListView; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    function AddItem(const AText, ADetail: WideString): Integer; stdcall;
    procedure ClearItems; stdcall;
    function GetCount: Integer; stdcall;
    procedure SetItemText(AIndex: Integer;
      const AText: WideString); stdcall;
    function GetItemText(AIndex: Integer): WideString; stdcall;
    procedure SetItemDetail(AIndex: Integer;
      const ADetail: WideString); stdcall;
    function GetItemDetail(AIndex: Integer): WideString; stdcall;
    procedure SetItemValues(AIndex: Integer;
      const AValues: WideString); stdcall;
    function GetItemValues(AIndex: Integer): WideString; stdcall;
    procedure SetItemTag(AIndex: Integer; AValue: NativeInt); stdcall;
    function GetItemTag(AIndex: Integer): NativeInt; stdcall;
    procedure SetItemEnabled(AIndex: Integer; AValue: Boolean); stdcall;
    function GetItemEnabled(AIndex: Integer): Boolean; stdcall;
    procedure SetSelectionMode(AValue: Integer); stdcall;
    procedure SetSelectionFollowsFocus(AValue: Boolean); stdcall;
    function GetSelectionFollowsFocus: Boolean; stdcall;
    procedure SetItemSelected(AIndex: Integer; AValue: Boolean); stdcall;
    function GetItemSelected(AIndex: Integer): Boolean; stdcall;
    procedure SetSelectedIndex(AIndex: Integer); stdcall;
    function GetSelectedIndex: Integer; stdcall;
    function GetCurrentIndex: Integer; stdcall;
    function GetSelectedCount: Integer; stdcall;
    procedure SelectAll; stdcall;
    procedure ClearSelection; stdcall;
    procedure ScrollIntoView(AIndex: Integer); stdcall;
    procedure SetItemPreset(AValue: Integer); stdcall;
    procedure SetItemHeight(AValue: Integer); stdcall;
    function GetItemHeight: Integer; stdcall;
    procedure SetEmptyText(const AValue: WideString); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetSmoothScrolling(AValue: Boolean); stdcall;
    procedure SetVirtualMode(AValue: Boolean); stdcall;
    procedure SetItemCount(AValue: Integer); stdcall;
    procedure SetHasMoreItems(AValue: Boolean); stdcall;
    function GetHasMoreItems: Boolean; stdcall;
    procedure SetVirtualItemText(const AValue: WideString); stdcall;
    procedure SetVirtualItemDetail(const AValue: WideString); stdcall;
    procedure SetVirtualItemValues(const AValues: WideString); stdcall;
    procedure SetVirtualItemTag(AValue: NativeInt); stdcall;
    procedure SetVirtualItemEnabled(AValue: Boolean); stdcall;
    procedure SetVirtualItemLoaded(AValue: Boolean); stdcall;
    procedure InvalidateItems(AFirst, ALast: Integer); stdcall;
    procedure RefreshItems; stdcall;
    procedure SetOnItemClick(ACallback: NativeInt); stdcall;
    procedure SetOnSelectionChanged(ACallback: NativeInt); stdcall;
    procedure SetOnGetItem(ACallback: NativeInt); stdcall;
    procedure SetOnRangeNeeded(ACallback: NativeInt); stdcall;
    procedure SetOnLoadMore(ACallback: NativeInt); stdcall;
    procedure SetCanFocus(AValue: Boolean); stdcall;
    procedure SetTabStop(AValue: Boolean); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;

    procedure AssignItemIcon(AIndex: Integer; AIcon: TCWSFMXIcon); stdcall;
  end;

procedure AssignIconToListViewItem(
  const AListView: ICWSListView;
  AIndex: Integer;
  AIcon: TCWSFMXIcon);

function InitCWSListView: ICWSListView; stdcall;

implementation

uses
  System.Types, System.SysUtils, System.UITypes,
  FMX.Forms, FMX.Controls;

destructor TCWSListViewOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FListView := nil;
    FWrapper.FOwner := nil;

    FWrapper.FOnItemClickCallback := 0;
    FWrapper.FOnSelectionChangedCallback := 0;
    FWrapper.FOnGetItemCallback := 0;
    FWrapper.FOnRangeNeededCallback := 0;
    FWrapper.FOnLoadMoreCallback := 0;

    FWrapper.FVirtualItem := nil;
  end;

  inherited;
end;

function TCWSListView.RequireListView: TCWSFMXListView;
begin
  if FListView = nil then
    raise Exception.Create('CWStudio list view has not been created.');

  Result := FListView;
end;

function TCWSListView.RequireItem(AIndex: Integer): TCWSFMXListItem;
var
  List: TCWSFMXListView;
begin
  List := RequireListView;

  if (AIndex < 0) or (AIndex >= List.Items.Count) then
    raise Exception.Create('Invalid list view item index.');

  Result := List.Items[AIndex];
end;

procedure TCWSListView.ApplyCallbacks;
begin
  if FListView = nil then
    Exit;

  if FOnItemClickCallback = 0 then
    FListView.OnItemClick := nil
  else
    FListView.OnItemClick := ListItemClick;

  if FOnSelectionChangedCallback = 0 then
    FListView.OnSelectionChanged := nil
  else
    FListView.OnSelectionChanged := SelectionChanged;

  if FOnGetItemCallback = 0 then
    FListView.OnGetItem := nil
  else
    FListView.OnGetItem := GetVirtualItem;

  if FOnRangeNeededCallback = 0 then
    FListView.OnRangeNeeded := nil
  else
    FListView.OnRangeNeeded := RangeNeeded;

  if FOnLoadMoreCallback = 0 then
    FListView.OnLoadMore := nil
  else
    FListView.OnLoadMore := LoadMore;
end;

procedure TCWSListView.ListItemClick(Sender: TObject; const AIndex: Integer);
var
  Callback: TCWSListViewItemClickCallback;
begin
  if FOnItemClickCallback = 0 then
    Exit;

  Callback := TCWSListViewItemClickCallback(Pointer(FOnItemClickCallback));

  Callback(AIndex);
end;

procedure TCWSListView.SelectionChanged(Sender: TObject);
var
  Callback: TCWSListViewCallback;
begin
  if FOnSelectionChangedCallback = 0 then
    Exit;

  Callback := TCWSListViewCallback(Pointer(FOnSelectionChangedCallback));

  Callback;
end;

procedure TCWSListView.GetVirtualItem(Sender: TObject; const AIndex: Integer;
  const AItem: TCWSFMXListItem);
var
  Callback: TCWSListViewGetItemCallback;
begin
  FVirtualItem := AItem;
  try
    if FOnGetItemCallback = 0 then
      Exit;

    Callback := TCWSListViewGetItemCallback(Pointer(FOnGetItemCallback));

    Callback(AIndex);
  finally
    FVirtualItem := nil;
  end;
end;

procedure TCWSListView.RangeNeeded(Sender: TObject;
  const AFirst, ALast: Integer);
var
  Callback: TCWSListViewRangeCallback;
begin
  if FOnRangeNeededCallback = 0 then
    Exit;

  Callback := TCWSListViewRangeCallback(Pointer(FOnRangeNeededCallback));

  Callback(AFirst, ALast);
end;

procedure TCWSListView.LoadMore(Sender: TObject);
var
  Callback: TCWSListViewCallback;
begin
  if FOnLoadMoreCallback = 0 then
    Exit;

  Callback := TCWSListViewCallback(Pointer(FOnLoadMoreCallback));

  Callback;
end;

procedure TCWSListView.CreateListView(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FListView <> nil then
    raise Exception.Create('CWStudio list view has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));

  if (ParentObject = nil) or
    not ((ParentObject is TControl) or
         (ParentObject is TCommonCustomForm)) then
    raise Exception.Create(
      'List view parent must be an FMX control or form.');

  FOwner := TCWSListViewOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FListView := TCWSFMXListView.Create(TComponent(ParentObject));
    FListView.Parent := ParentObject;

    ApplyCallbacks;
  except
    FreeAndNil(FListView);

    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);

    raise;
  end;
end;

procedure TCWSListView.DestroyListView;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FListView <> nil then
  begin
    FListView.OnItemClick := nil;
    FListView.OnSelectionChanged := nil;
    FListView.OnGetItem := nil;
    FListView.OnRangeNeeded := nil;
    FListView.OnLoadMore := nil;

    FOnItemClickCallback := 0;
    FOnSelectionChangedCallback := 0;
    FOnGetItemCallback := 0;
    FOnRangeNeededCallback := 0;
    FOnLoadMoreCallback := 0;

    FVirtualItem := nil;

    FListView.Free;
    FListView := nil;
  end;

  FreeAndNil(FOwner);
end;

destructor TCWSListView.Destroy;
begin
  DestroyListView;
  inherited;
end;

function TCWSListView.GetHandle: TFmxObject;
begin
  Result := RequireListView;
end;

procedure TCWSListView.SetPosition(X, Y: Single);
begin
  RequireListView.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSListView.SetSize(AWidth, AHeight: Single);
var
  List: TCWSFMXListView;
begin
  List := RequireListView;

  List.Width := AWidth;
  List.Height := AHeight;
end;

procedure TCWSListView.SetBounds(X, Y, AWidth, AHeight: Single);
var
  List: TCWSFMXListView;
begin
  List := RequireListView;

  List.Position.Point := TPointF.Create(X, Y);
  List.Width := AWidth;
  List.Height := AHeight;
end;

procedure TCWSListView.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or
     (AValue > Ord(High(TAlignLayout))) then
    raise Exception.Create('Invalid list view alignment.');

  RequireListView.Align := TAlignLayout(AValue);
end;

procedure TCWSListView.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid list view anchors.');

  Anchors := [];

  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);

  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);

  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);

  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireListView.Anchors := Anchors;
end;

procedure TCWSListView.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  List: TCWSFMXListView;
begin
  List := RequireListView;

  List.Margins.Left := ALeft;
  List.Margins.Top := ATop;
  List.Margins.Right := ARight;
  List.Margins.Bottom := ABottom;
end;

function TCWSListView.AddItem(const AText, ADetail: WideString): Integer;
var
  List: TCWSFMXListView;
begin
  List := RequireListView;

  Result := List.Items.Count;
  List.Items.Add(AText, ADetail);
end;

procedure TCWSListView.ClearItems;
var
  List: TCWSFMXListView;
begin
  List := RequireListView;

  List.ClearSelection;
  List.Items.Clear;

  if List.VirtualMode then
  begin
    List.ItemCount := 0;
    List.HasMoreItems := False;
  end;
end;

function TCWSListView.GetCount: Integer;
begin
  Result := RequireListView.Count;
end;

function TCWSListView.GetItemText(AIndex: Integer): WideString;
begin
  Result := RequireItem(AIndex).Text;
end;

procedure TCWSListView.SetItemText(AIndex: Integer; const AText: WideString);
begin
  RequireItem(AIndex).Text := AText;
end;

function TCWSListView.GetItemDetail(AIndex: Integer): WideString;
begin
  Result := RequireItem(AIndex).Detail;
end;

procedure TCWSListView.SetItemDetail(AIndex: Integer; const ADetail: WideString);
begin
  RequireItem(AIndex).Detail := ADetail;
end;

function TCWSListView.GetItemValues(AIndex: Integer): WideString;
begin
  Result := RequireItem(AIndex).Values.Text;
end;

procedure TCWSListView.SetItemValues(AIndex: Integer; const AValues: WideString);
begin
  RequireItem(AIndex).Values.Text := AValues;
end;

function TCWSListView.GetItemTag(AIndex: Integer): NativeInt;
begin
  Result := RequireItem(AIndex).Tag;
end;

procedure TCWSListView.SetItemTag(AIndex: Integer; AValue: NativeInt);
begin
  RequireItem(AIndex).Tag := AValue;
end;

procedure TCWSListView.SetItemEnabled(AIndex: Integer; AValue: Boolean);
begin
  RequireItem(AIndex).Enabled := AValue;
end;

function TCWSListView.GetItemEnabled(AIndex: Integer): Boolean;
begin
  Result := RequireItem(AIndex).Enabled;
end;

procedure TCWSListView.SetSelectionMode(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXListSelectionMode))) or
     (AValue > Ord(High(TCWSFMXListSelectionMode))) then
    raise Exception.Create('Invalid list view selection mode.');

  RequireListView.SelectionMode := TCWSFMXListSelectionMode(AValue);
end;

procedure TCWSListView.SetSelectionFollowsFocus(AValue: Boolean);
begin
  RequireListView.SelectionFollowsFocus := AValue;
end;

function TCWSListView.GetSelectionFollowsFocus: Boolean;
begin
  Result := RequireListView.SelectionFollowsFocus;
end;

procedure TCWSListView.SetItemSelected(AIndex: Integer; AValue: Boolean);
begin
  RequireListView.Selected[AIndex] := AValue;
end;

function TCWSListView.GetItemSelected(AIndex: Integer): Boolean;
begin
  Result := RequireListView.Selected[AIndex];
end;

procedure TCWSListView.SetSelectedIndex(AIndex: Integer);
var
  List: TCWSFMXListView;
begin
  List := RequireListView;

  if (AIndex < -1) or (AIndex >= List.Count) then
    raise Exception.Create('Invalid selected list view index.');

  List.SelectedIndex := AIndex;
end;

function TCWSListView.GetSelectedIndex: Integer;
begin
  Result := RequireListView.SelectedIndex;
end;

function TCWSListView.GetCurrentIndex: Integer;
begin
  Result := RequireListView.CurrentIndex;
end;

function TCWSListView.GetSelectedCount: Integer;
begin
  Result := RequireListView.SelectedCount;
end;

procedure TCWSListView.SelectAll;
begin
  RequireListView.SelectAll;
end;

procedure TCWSListView.ClearSelection;
begin
  RequireListView.ClearSelection;
end;

procedure TCWSListView.ScrollIntoView(AIndex: Integer);
var
  List: TCWSFMXListView;
begin
  List := RequireListView;

  if (AIndex < 0) or (AIndex >= List.Count) then
    raise Exception.Create('Invalid list view item index.');

  List.ScrollIntoView(AIndex);
end;

procedure TCWSListView.SetItemPreset(AValue: Integer);
begin
  if (AValue < Ord(lpText)) or (AValue > Ord(lpContact)) then
    raise Exception.Create(
      'Unsupported list view item preset for Inno Setup.');

  RequireListView.ItemTemplate.Preset := TCWSFMXListPreset(AValue);
end;

procedure TCWSListView.SetItemHeight(AValue: Integer);
begin
  if AValue < 1 then
    raise Exception.Create(
      'List view item height must be positive.');

  RequireListView.ItemTemplate.ItemHeight := AValue;
end;

function TCWSListView.GetItemHeight: Integer;
begin
  Result := RequireListView.ItemTemplate.ItemHeight;
end;

procedure TCWSListView.SetEmptyText(const AValue: WideString);
begin
  RequireListView.EmptyText := AValue;
end;

procedure TCWSListView.SetAccentColor(AValue: Cardinal);
begin
  RequireListView.AccentColor := TAlphaColor(AValue);
end;

procedure TCWSListView.SetSmoothScrolling(AValue: Boolean);
begin
  RequireListView.SmoothScrolling := AValue;
end;

procedure TCWSListView.SetVirtualMode(AValue: Boolean);
begin
  RequireListView.VirtualMode := AValue;
end;

procedure TCWSListView.SetItemCount(AValue: Integer);
begin
  RequireListView.ItemCount := AValue;
end;

procedure TCWSListView.SetHasMoreItems(AValue: Boolean);
begin
  RequireListView.HasMoreItems := AValue;
end;

function TCWSListView.GetHasMoreItems: Boolean;
begin
  Result := RequireListView.HasMoreItems;
end;

procedure TCWSListView.SetVirtualItemText(const AValue: WideString);
begin
  if FVirtualItem = nil then
    raise EInvalidOpException.Create(
      'Virtual item setters are only valid inside OnGetItem.');

  FVirtualItem.Text := AValue;
end;

procedure TCWSListView.SetVirtualItemDetail(const AValue: WideString);
begin
  if FVirtualItem = nil then
    raise EInvalidOpException.Create(
      'Virtual item setters are only valid inside OnGetItem.');

  FVirtualItem.Detail := AValue;
end;

procedure TCWSListView.SetVirtualItemValues(const AValues: WideString);
begin
  if FVirtualItem = nil then
    raise EInvalidOpException.Create(
      'Virtual item setters are only valid inside OnGetItem.');

  FVirtualItem.Values.Text := AValues;
end;

procedure TCWSListView.SetVirtualItemTag(AValue: NativeInt);
begin
  if FVirtualItem = nil then
    raise EInvalidOpException.Create(
      'Virtual item setters are only valid inside OnGetItem.');

  FVirtualItem.Tag := AValue;
end;

procedure TCWSListView.SetVirtualItemEnabled(AValue: Boolean);
begin
  if FVirtualItem = nil then
    raise EInvalidOpException.Create(
      'Virtual item setters are only valid inside OnGetItem.');

  FVirtualItem.Enabled := AValue;
end;

procedure TCWSListView.SetVirtualItemLoaded(AValue: Boolean);
begin
  if FVirtualItem = nil then
    raise EInvalidOpException.Create(
      'Virtual item setters are only valid inside OnGetItem.');

  FVirtualItem.Loaded := AValue;
end;

procedure TCWSListView.InvalidateItems(AFirst, ALast: Integer);
begin
  RequireListView.InvalidateItems(AFirst, ALast);
end;

procedure TCWSListView.RefreshItems;
begin
  RequireListView.RefreshItems;
end;

procedure TCWSListView.SetOnItemClick(ACallback: NativeInt);
begin
  FOnItemClickCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSListView.SetOnSelectionChanged(ACallback: NativeInt);
begin
  FOnSelectionChangedCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSListView.SetOnGetItem(ACallback: NativeInt);
begin
  FOnGetItemCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSListView.SetOnRangeNeeded(ACallback: NativeInt);
begin
  FOnRangeNeededCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSListView.SetOnLoadMore(ACallback: NativeInt);
begin
  FOnLoadMoreCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSListView.SetCanFocus(AValue: Boolean);
begin
  RequireListView.CanFocus := AValue;
end;

procedure TCWSListView.SetTabStop(AValue: Boolean);
begin
  RequireListView.TabStop := AValue;
end;

procedure TCWSListView.SetEnabled(AValue: Boolean);
begin
  RequireListView.Enabled := AValue;
end;

procedure TCWSListView.SetVisible(AValue: Boolean);
begin
  RequireListView.Visible := AValue;
end;

procedure TCWSListView.AssignItemIcon(AIndex: Integer; AIcon: TCWSFMXIcon);
var
  List: TCWSFMXListView;
  Item: TCWSFMXListItem;
begin
  if FVirtualItem <> nil then
    Item := FVirtualItem
  else
  begin
    List := RequireListView;

    if List.VirtualMode then
      raise EInvalidOpException.Create(
        'A virtual list item icon can only be assigned inside OnGetItem.');

    Item := RequireItem(AIndex);
  end;

  if AIcon = nil then
    Item.Icon.Clear
  else
    Item.Icon.Assign(AIcon);
end;

procedure AssignIconToListViewItem(const AListView: ICWSListView;
  AIndex: Integer; AIcon: TCWSFMXIcon);
var
  ListViewAccess: ICWSListViewIconAccess;
begin
  if AListView = nil then
    raise Exception.Create(
      'A list view is required to apply the icon.');

  if not Supports(AListView, ICWSListViewIconAccess, ListViewAccess) then
    raise Exception.Create(
      'The target does not support CWStudio list view icons.');

  ListViewAccess.AssignItemIcon(AIndex, AIcon);
end;

function InitCWSListView: ICWSListView;
begin
  Result := TCWSListView.Create;
end;

exports
  InitCWSListView;

end.
