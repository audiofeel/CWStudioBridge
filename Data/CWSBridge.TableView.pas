unit CWSBridge.TableView;

interface

uses
  System.Classes,
  FMX.Types,
  CWSFMX.WinUI.TableView;

type
  ICWSTableView = interface(IUnknown)
    ['{F52C8A71-3D94-4B60-9E17-A6C1D8042F35}']
    procedure CreateTableView(AParent: NativeInt); stdcall;
    procedure DestroyTableView; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetCanFocus(AValue: Boolean); stdcall;
    procedure SetTabStop(AValue: Boolean); stdcall;
    function AddColumn(const AHeader: WideString; AWidth: Integer)
      : Integer; stdcall;
    procedure DeleteColumn(AIndex: Integer); stdcall;
    procedure ClearColumns; stdcall;
    function GetColumnCount: Integer; stdcall;
    function GetColumnHeader(AIndex: Integer): WideString; stdcall;
    procedure SetColumnHeader(AIndex: Integer;
      const AHeader: WideString); stdcall;
    function GetColumnWidth(AIndex: Integer): Integer; stdcall;
    procedure SetColumnWidth(AIndex, AWidth: Integer); stdcall;
    procedure SetColumnMinWidth(AIndex, AWidth: Integer); stdcall;
    procedure SetColumnMaxWidth(AIndex, AWidth: Integer); stdcall;
    procedure SetColumnVisible(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetColumnAlignment(AIndex, AValue: Integer); stdcall;
    procedure SetColumnCanSort(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetColumnCanResize(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetColumnStretch(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetColumnSortCycle(AIndex, AValue: Integer); stdcall;
    procedure SetColumnTag(AIndex: Integer; AValue: NativeInt); stdcall;
    function GetColumnTag(AIndex: Integer): NativeInt; stdcall;
    procedure SetColumnReadOnly(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetColumnKind(AIndex, AValue: Integer); stdcall;
    procedure SetColumnMinValue(AIndex: Integer; AValue: Double); stdcall;
    procedure SetColumnMaxValue(AIndex: Integer; AValue: Double); stdcall;
    procedure SetColumnShowText(AIndex: Integer; AValue: Boolean); stdcall;
    function AddRow(const ADelimitedValues: WideString): Integer; stdcall;
    procedure DeleteRow(ASourceRow: Integer); stdcall;
    procedure ClearRows; stdcall;
    function GetRowCount: Integer; stdcall;
    procedure SetDelimiter(const AValue: WideString); stdcall;
    function GetDelimiter: WideString; stdcall;
    function GetCellText(AColumn, ASourceRow: Integer): WideString; stdcall;
    procedure SetCellText(AColumn, ASourceRow: Integer;
      const AValue: WideString); stdcall;
    function GetDisplayCellText(AColumn, ADisplayRow: Integer)
      : WideString; stdcall;
    function GetSourceRow(ADisplayRow: Integer): Integer; stdcall;
    function GetDisplayRow(ASourceRow: Integer): Integer; stdcall;
    function IsCellLoaded(AColumn, ADisplayRow: Integer): Boolean; stdcall;
    procedure SetVirtualMode(AValue: Boolean); stdcall;
    procedure SetRowCount(AValue: Integer); stdcall;
    procedure SetHasMoreItems(AValue: Boolean); stdcall;
    function GetHasMoreItems: Boolean; stdcall;
    procedure SetVirtualCellText(const AValue: WideString); stdcall;
    procedure SetVirtualCellLoaded(AValue: Boolean); stdcall;
    procedure InvalidateRows(AFirst, ALast: Integer); stdcall;
    procedure RefreshData; stdcall;
    procedure SetDensity(AValue: Integer); stdcall;
    procedure SetGridLines(AValue: Integer); stdcall;
    procedure SetShowHeader(AValue: Boolean); stdcall;
    procedure SetCanUserSortColumns(AValue: Boolean); stdcall;
    procedure SetCanUserResizeColumns(AValue: Boolean); stdcall;
    procedure SetAutoFitColumns(AValue: Boolean); stdcall;
    procedure SetFrozenColumns(AValue: Integer); stdcall;
    procedure SetAlternatingRows(AValue: Boolean); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetReadOnly(AValue: Boolean); stdcall;
    procedure SetEmptyText(const AValue: WideString); stdcall;
    procedure SetSmoothScrolling(AValue: Boolean); stdcall;
    procedure SetSelectionMode(AValue: Integer); stdcall;
    procedure SetSelectionUnit(AValue: Integer); stdcall;
    procedure SetSelectedIndex(ADisplayRow: Integer); stdcall;
    function GetSelectedIndex: Integer; stdcall;
    function GetSelectedSourceRow: Integer; stdcall;
    function GetCurrentIndex: Integer; stdcall;
    procedure SetCurrentColumn(AValue: Integer); stdcall;
    function GetCurrentColumn: Integer; stdcall;
    function GetSelectedCount: Integer; stdcall;
    function GetSelectedDisplayRow(AIndex: Integer): Integer; stdcall;
    function GetSelectedSourceRowAt(AIndex: Integer): Integer; stdcall;
    function IsRowSelected(ADisplayRow: Integer): Boolean; stdcall;
    procedure SelectRange(AFrom, ATo: Integer; AKeep: Boolean); stdcall;
    function IsCellSelected(AColumn, ADisplayRow: Integer): Boolean; stdcall;
    procedure SelectCells(AFromColumn, AFromRow, AToColumn,
      AToRow: Integer); stdcall;
    procedure SelectColumns(AFrom, ATo: Integer; AKeep: Boolean); stdcall;
    function GetSelectedCellCount: Int64; stdcall;
    function GetSelectedColumnCount: Integer; stdcall;
    function GetSelectedColumn(AIndex: Integer): Integer; stdcall;
    procedure SelectAll; stdcall;
    procedure ClearSelection; stdcall;
    procedure ScrollToRow(ADisplayRow: Integer); stdcall;
    function GetSelectionText: WideString; stdcall;
    function CopySelection: Boolean; stdcall;
    function GetSortColumn: Integer; stdcall;
    function GetSortDirection: Integer; stdcall;
    procedure SortByColumn(AColumn, ADirection: Integer); stdcall;
    procedure SetOnSelectionChanged(ACallback: NativeInt); stdcall;
    procedure SetOnSorted(ACallback: NativeInt); stdcall;
    procedure SetOnColumnResized(ACallback: NativeInt); stdcall;
    procedure SetOnCellClick(ACallback: NativeInt); stdcall;
    procedure SetOnCellValueChanged(ACallback: NativeInt); stdcall;
    procedure SetOnGetCellText(ACallback: NativeInt); stdcall;
    procedure SetOnSetCellText(ACallback: NativeInt); stdcall;
    procedure SetOnRangeNeeded(ACallback: NativeInt); stdcall;
    procedure SetOnLoadMore(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

  TCWSTableView = class;

  TCWSTableViewOwner = class(TComponent)
  private
    FWrapper: TCWSTableView;
  public
    destructor Destroy; override;
  end;

  TCWSTableViewCallback = procedure; stdcall;
  TCWSTableViewIntegerPairCallback = procedure(AValue1,
    AValue2: Integer); stdcall;
  TCWSTableViewCellClickCallback = procedure(AColumn, ARow,
    AElement: Integer); stdcall;
  TCWSTableViewRangeCallback = procedure(AFirst, ALast: Integer); stdcall;
  TCWSTableViewSetCellTextCallback = procedure(AColumn, ARow: Integer;
    const AValue: WideString); stdcall;

  TCWSTableView = class(TInterfacedObject, ICWSTableView)
  private
    FTable: TCWSFMXTableView;
    FOwner: TCWSTableViewOwner;

    FOnSelectionChangedCallback: NativeInt;
    FOnSortedCallback: NativeInt;
    FOnColumnResizedCallback: NativeInt;
    FOnCellClickCallback: NativeInt;
    FOnCellValueChangedCallback: NativeInt;
    FOnGetCellTextCallback: NativeInt;
    FOnSetCellTextCallback: NativeInt;
    FOnRangeNeededCallback: NativeInt;
    FOnLoadMoreCallback: NativeInt;

    FVirtualCellText: string;
    FVirtualCellLoaded: Boolean;
    FVirtualCellActive: Boolean;

    function RequireTable: TCWSFMXTableView;
    function RequireColumn(AIndex: Integer): TCWSFMXTableColumn;
    procedure ApplyCallbacks;

    procedure TableSelectionChanged(Sender: TObject);
    procedure TableSorted(Sender: TObject; const AColumn: TCWSFMXTableColumn;
      const ADirection: TCWSFMXTableSortDirection);
    procedure TableColumnResized(Sender: TObject;
      const AColumn: TCWSFMXTableColumn);
    procedure TableCellClick(Sender: TObject; const AColumn: TCWSFMXTableColumn;
      const ARow, AElement: Integer);
    procedure TableCellValueChanged(Sender: TObject;
      const AColumn: TCWSFMXTableColumn; const ARow: Integer);
    procedure TableGetCellText(Sender: TObject;
      const AColumn: TCWSFMXTableColumn; const ARow: Integer; var AText: string;
      var ALoaded: Boolean);
    procedure TableSetCellText(Sender: TObject;
      const AColumn: TCWSFMXTableColumn; const ARow: Integer;
      const AText: string);
    procedure TableRangeNeeded(Sender: TObject; const AFirst, ALast: Integer);
    procedure TableLoadMore(Sender: TObject);

  public
    destructor Destroy; override;

    procedure CreateTableView(AParent: NativeInt); stdcall;
    procedure DestroyTableView; stdcall;
    function GetHandle: TFmxObject; stdcall;
    procedure SetPosition(X, Y: Single); stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); stdcall;
    procedure SetAlign(AValue: Integer); stdcall;
    procedure SetAnchors(AValue: Integer); stdcall;
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single); stdcall;
    procedure SetCanFocus(AValue: Boolean); stdcall;
    procedure SetTabStop(AValue: Boolean); stdcall;
    function AddColumn(const AHeader: WideString; AWidth: Integer)
      : Integer; stdcall;
    procedure DeleteColumn(AIndex: Integer); stdcall;
    procedure ClearColumns; stdcall;
    function GetColumnCount: Integer; stdcall;
    function GetColumnHeader(AIndex: Integer): WideString; stdcall;
    procedure SetColumnHeader(AIndex: Integer;
      const AHeader: WideString); stdcall;
    function GetColumnWidth(AIndex: Integer): Integer; stdcall;
    procedure SetColumnWidth(AIndex, AWidth: Integer); stdcall;
    procedure SetColumnMinWidth(AIndex, AWidth: Integer); stdcall;
    procedure SetColumnMaxWidth(AIndex, AWidth: Integer); stdcall;
    procedure SetColumnVisible(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetColumnAlignment(AIndex, AValue: Integer); stdcall;
    procedure SetColumnCanSort(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetColumnCanResize(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetColumnStretch(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetColumnSortCycle(AIndex, AValue: Integer); stdcall;
    procedure SetColumnTag(AIndex: Integer; AValue: NativeInt); stdcall;
    function GetColumnTag(AIndex: Integer): NativeInt; stdcall;
    procedure SetColumnReadOnly(AIndex: Integer; AValue: Boolean); stdcall;
    procedure SetColumnKind(AIndex, AValue: Integer); stdcall;
    procedure SetColumnMinValue(AIndex: Integer; AValue: Double); stdcall;
    procedure SetColumnMaxValue(AIndex: Integer; AValue: Double); stdcall;
    procedure SetColumnShowText(AIndex: Integer; AValue: Boolean); stdcall;
    function AddRow(const ADelimitedValues: WideString): Integer; stdcall;
    procedure DeleteRow(ASourceRow: Integer); stdcall;
    procedure ClearRows; stdcall;
    function GetRowCount: Integer; stdcall;
    procedure SetDelimiter(const AValue: WideString); stdcall;
    function GetDelimiter: WideString; stdcall;
    function GetCellText(AColumn, ASourceRow: Integer): WideString; stdcall;
    procedure SetCellText(AColumn, ASourceRow: Integer;
      const AValue: WideString); stdcall;
    function GetDisplayCellText(AColumn, ADisplayRow: Integer)
      : WideString; stdcall;
    function GetSourceRow(ADisplayRow: Integer): Integer; stdcall;
    function GetDisplayRow(ASourceRow: Integer): Integer; stdcall;
    function IsCellLoaded(AColumn, ADisplayRow: Integer): Boolean; stdcall;
    procedure SetVirtualMode(AValue: Boolean); stdcall;
    procedure SetRowCount(AValue: Integer); stdcall;
    procedure SetHasMoreItems(AValue: Boolean); stdcall;
    function GetHasMoreItems: Boolean; stdcall;
    procedure SetVirtualCellText(const AValue: WideString); stdcall;
    procedure SetVirtualCellLoaded(AValue: Boolean); stdcall;
    procedure InvalidateRows(AFirst, ALast: Integer); stdcall;
    procedure RefreshData; stdcall;
    procedure SetDensity(AValue: Integer); stdcall;
    procedure SetGridLines(AValue: Integer); stdcall;
    procedure SetShowHeader(AValue: Boolean); stdcall;
    procedure SetCanUserSortColumns(AValue: Boolean); stdcall;
    procedure SetCanUserResizeColumns(AValue: Boolean); stdcall;
    procedure SetAutoFitColumns(AValue: Boolean); stdcall;
    procedure SetFrozenColumns(AValue: Integer); stdcall;
    procedure SetAlternatingRows(AValue: Boolean); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetReadOnly(AValue: Boolean); stdcall;
    procedure SetEmptyText(const AValue: WideString); stdcall;
    procedure SetSmoothScrolling(AValue: Boolean); stdcall;
    procedure SetSelectionMode(AValue: Integer); stdcall;
    procedure SetSelectionUnit(AValue: Integer); stdcall;
    procedure SetSelectedIndex(ADisplayRow: Integer); stdcall;
    function GetSelectedIndex: Integer; stdcall;
    function GetSelectedSourceRow: Integer; stdcall;
    function GetCurrentIndex: Integer; stdcall;
    procedure SetCurrentColumn(AValue: Integer); stdcall;
    function GetCurrentColumn: Integer; stdcall;
    function GetSelectedCount: Integer; stdcall;
    function GetSelectedDisplayRow(AIndex: Integer): Integer; stdcall;
    function GetSelectedSourceRowAt(AIndex: Integer): Integer; stdcall;
    function IsRowSelected(ADisplayRow: Integer): Boolean; stdcall;
    procedure SelectRange(AFrom, ATo: Integer; AKeep: Boolean); stdcall;
    function IsCellSelected(AColumn, ADisplayRow: Integer): Boolean; stdcall;
    procedure SelectCells(AFromColumn, AFromRow, AToColumn,
      AToRow: Integer); stdcall;
    procedure SelectColumns(AFrom, ATo: Integer; AKeep: Boolean); stdcall;
    function GetSelectedCellCount: Int64; stdcall;
    function GetSelectedColumnCount: Integer; stdcall;
    function GetSelectedColumn(AIndex: Integer): Integer; stdcall;
    procedure SelectAll; stdcall;
    procedure ClearSelection; stdcall;
    procedure ScrollToRow(ADisplayRow: Integer); stdcall;
    function GetSelectionText: WideString; stdcall;
    function CopySelection: Boolean; stdcall;
    function GetSortColumn: Integer; stdcall;
    function GetSortDirection: Integer; stdcall;
    procedure SortByColumn(AColumn, ADirection: Integer); stdcall;
    procedure SetOnSelectionChanged(ACallback: NativeInt); stdcall;
    procedure SetOnSorted(ACallback: NativeInt); stdcall;
    procedure SetOnColumnResized(ACallback: NativeInt); stdcall;
    procedure SetOnCellClick(ACallback: NativeInt); stdcall;
    procedure SetOnCellValueChanged(ACallback: NativeInt); stdcall;
    procedure SetOnGetCellText(ACallback: NativeInt); stdcall;
    procedure SetOnSetCellText(ACallback: NativeInt); stdcall;
    procedure SetOnRangeNeeded(ACallback: NativeInt); stdcall;
    procedure SetOnLoadMore(ACallback: NativeInt); stdcall;
    procedure SetEnabled(AValue: Boolean); stdcall;
    procedure SetVisible(AValue: Boolean); stdcall;
  end;

function InitCWSTableView: ICWSTableView; stdcall;

implementation

uses
  System.SysUtils, System.Types, System.UITypes,
  FMX.Forms, FMX.Controls;

destructor TCWSTableViewOwner.Destroy;
begin
  if FWrapper <> nil then
  begin
    FWrapper.FTable := nil;
    FWrapper.FOwner := nil;

    FWrapper.FOnSelectionChangedCallback := 0;
    FWrapper.FOnSortedCallback := 0;
    FWrapper.FOnColumnResizedCallback := 0;
    FWrapper.FOnCellClickCallback := 0;
    FWrapper.FOnCellValueChangedCallback := 0;
    FWrapper.FOnGetCellTextCallback := 0;
    FWrapper.FOnSetCellTextCallback := 0;
    FWrapper.FOnRangeNeededCallback := 0;
    FWrapper.FOnLoadMoreCallback := 0;

    FWrapper.FVirtualCellActive := False;
  end;

  inherited;
end;

function TCWSTableView.RequireTable: TCWSFMXTableView;
begin
  if FTable = nil then
    raise Exception.Create('CWStudio table view has not been created.');

  Result := FTable;
end;

function TCWSTableView.RequireColumn(AIndex: Integer): TCWSFMXTableColumn;
var
  Table: TCWSFMXTableView;
begin
  Table := RequireTable;
  if (AIndex < 0) or (AIndex >= Table.Columns.Count) then
    raise Exception.Create('Invalid table column index.');

  Result := Table.Columns[AIndex];
end;

procedure TCWSTableView.ApplyCallbacks;
begin
  if FTable = nil then
    Exit;

  if FOnSelectionChangedCallback = 0 then
    FTable.OnSelectionChanged := nil
  else
    FTable.OnSelectionChanged := TableSelectionChanged;

  if FOnSortedCallback = 0 then
    FTable.OnSorted := nil
  else
    FTable.OnSorted := TableSorted;

  if FOnColumnResizedCallback = 0 then
    FTable.OnColumnResized := nil
  else
    FTable.OnColumnResized := TableColumnResized;

  if FOnCellClickCallback = 0 then
    FTable.OnCellClick := nil
  else
    FTable.OnCellClick := TableCellClick;

  if FOnCellValueChangedCallback = 0 then
    FTable.OnCellValueChanged := nil
  else
    FTable.OnCellValueChanged := TableCellValueChanged;

  if FOnGetCellTextCallback = 0 then
    FTable.OnGetCellText := nil
  else
    FTable.OnGetCellText := TableGetCellText;

  if FOnSetCellTextCallback = 0 then
    FTable.OnSetCellText := nil
  else
    FTable.OnSetCellText := TableSetCellText;

  if FOnRangeNeededCallback = 0 then
    FTable.OnRangeNeeded := nil
  else
    FTable.OnRangeNeeded := TableRangeNeeded;

  if FOnLoadMoreCallback = 0 then
    FTable.OnLoadMore := nil
  else
    FTable.OnLoadMore := TableLoadMore;
end;

procedure TCWSTableView.TableSelectionChanged(Sender: TObject);
var
  Callback: TCWSTableViewCallback;
begin
  if FOnSelectionChangedCallback = 0 then
    Exit;

  Callback := TCWSTableViewCallback(Pointer(FOnSelectionChangedCallback));
  Callback;
end;

procedure TCWSTableView.TableSorted(Sender: TObject;
  const AColumn: TCWSFMXTableColumn;
  const ADirection: TCWSFMXTableSortDirection);
var
  Callback: TCWSTableViewIntegerPairCallback;
  ColumnIndex: Integer;
begin
  if FOnSortedCallback = 0 then
    Exit;

  if AColumn = nil then
    ColumnIndex := -1
  else
    ColumnIndex := AColumn.Index;

  Callback := TCWSTableViewIntegerPairCallback(Pointer(FOnSortedCallback));
  Callback(ColumnIndex, Ord(ADirection));
end;

procedure TCWSTableView.TableColumnResized(Sender: TObject;
  const AColumn: TCWSFMXTableColumn);
var
  Callback: TCWSTableViewIntegerPairCallback;
begin
  if (FOnColumnResizedCallback = 0) or (AColumn = nil) then
    Exit;

  Callback := TCWSTableViewIntegerPairCallback
    (Pointer(FOnColumnResizedCallback));
  Callback(AColumn.Index, AColumn.Width);
end;

procedure TCWSTableView.TableCellClick(Sender: TObject;
  const AColumn: TCWSFMXTableColumn; const ARow, AElement: Integer);
var
  Callback: TCWSTableViewCellClickCallback;
begin
  if (FOnCellClickCallback = 0) or (AColumn = nil) then
    Exit;

  Callback := TCWSTableViewCellClickCallback(Pointer(FOnCellClickCallback));
  Callback(AColumn.Index, ARow, AElement);
end;

procedure TCWSTableView.TableCellValueChanged(Sender: TObject;
  const AColumn: TCWSFMXTableColumn; const ARow: Integer);
var
  Callback: TCWSTableViewIntegerPairCallback;
begin
  if (FOnCellValueChangedCallback = 0) or (AColumn = nil) then
    Exit;

  Callback := TCWSTableViewIntegerPairCallback
    (Pointer(FOnCellValueChangedCallback));
  Callback(AColumn.Index, ARow);
end;

procedure TCWSTableView.TableGetCellText(Sender: TObject;
  const AColumn: TCWSFMXTableColumn; const ARow: Integer; var AText: string;
  var ALoaded: Boolean);
var
  Callback: TCWSTableViewIntegerPairCallback;
begin
  FVirtualCellText := '';
  FVirtualCellLoaded := True;
  FVirtualCellActive := True;
  try
    if (FOnGetCellTextCallback <> 0) and (AColumn <> nil) then
    begin
      Callback := TCWSTableViewIntegerPairCallback
        (Pointer(FOnGetCellTextCallback));
      Callback(AColumn.Index, ARow);
    end;

    AText := FVirtualCellText;
    ALoaded := FVirtualCellLoaded;
  finally
    FVirtualCellActive := False;
  end;
end;

procedure TCWSTableView.TableSetCellText(Sender: TObject;
  const AColumn: TCWSFMXTableColumn; const ARow: Integer; const AText: string);
var
  Callback: TCWSTableViewSetCellTextCallback;
begin
  if (FOnSetCellTextCallback = 0) or (AColumn = nil) then
    Exit;

  Callback := TCWSTableViewSetCellTextCallback(Pointer(FOnSetCellTextCallback));
  Callback(AColumn.Index, ARow, WideString(AText));
end;

procedure TCWSTableView.TableRangeNeeded(Sender: TObject;
  const AFirst, ALast: Integer);
var
  Callback: TCWSTableViewRangeCallback;
begin
  if FOnRangeNeededCallback = 0 then
    Exit;

  Callback := TCWSTableViewRangeCallback(Pointer(FOnRangeNeededCallback));
  Callback(AFirst, ALast);
end;

procedure TCWSTableView.TableLoadMore(Sender: TObject);
var
  Callback: TCWSTableViewCallback;
begin
  if FOnLoadMoreCallback = 0 then
    Exit;

  Callback := TCWSTableViewCallback(Pointer(FOnLoadMoreCallback));
  Callback;
end;

procedure TCWSTableView.CreateTableView(AParent: NativeInt);
var
  ParentObject: TFmxObject;
begin
  if FTable <> nil then
    raise Exception.Create('CWStudio table view has already been created.');

  if AParent = 0 then
    raise Exception.Create('Invalid FMX parent handle.');

  ParentObject := TFmxObject(Pointer(AParent));
  if (ParentObject = nil) or not((ParentObject is TControl) or
    (ParentObject is TCommonCustomForm)) then
    raise Exception.Create('Table view parent must be an FMX control or form.');

  FOwner := TCWSTableViewOwner.Create(TComponent(ParentObject));
  FOwner.FWrapper := Self;

  try
    FTable := TCWSFMXTableView.Create(TComponent(ParentObject));
    FTable.Parent := ParentObject;
    ApplyCallbacks;
  except
    FreeAndNil(FTable);
    FOwner.FWrapper := nil;
    FreeAndNil(FOwner);
    raise;
  end;
end;

procedure TCWSTableView.DestroyTableView;
begin
  if FOwner <> nil then
    FOwner.FWrapper := nil;

  if FTable <> nil then
  begin
    FTable.OnSelectionChanged := nil;
    FTable.OnSorted := nil;
    FTable.OnColumnResized := nil;
    FTable.OnCellClick := nil;
    FTable.OnCellValueChanged := nil;
    FTable.OnGetCellText := nil;
    FTable.OnSetCellText := nil;
    FTable.OnRangeNeeded := nil;
    FTable.OnLoadMore := nil;

    FOnSelectionChangedCallback := 0;
    FOnSortedCallback := 0;
    FOnColumnResizedCallback := 0;
    FOnCellClickCallback := 0;
    FOnCellValueChangedCallback := 0;
    FOnGetCellTextCallback := 0;
    FOnSetCellTextCallback := 0;
    FOnRangeNeededCallback := 0;
    FOnLoadMoreCallback := 0;
    FVirtualCellActive := False;

    FTable.EndEdit(False);
    FTable.Free;
    FTable := nil;
  end;

  FreeAndNil(FOwner);
end;

destructor TCWSTableView.Destroy;
begin
  DestroyTableView;
  inherited;
end;

function TCWSTableView.GetHandle: TFmxObject;
begin
  Result := RequireTable;
end;

procedure TCWSTableView.SetPosition(X, Y: Single);
begin
  RequireTable.Position.Point := TPointF.Create(X, Y);
end;

procedure TCWSTableView.SetSize(AWidth, AHeight: Single);
var
  Table: TCWSFMXTableView;
begin
  Table := RequireTable;
  Table.Width := AWidth;
  Table.Height := AHeight;
end;

procedure TCWSTableView.SetBounds(X, Y, AWidth, AHeight: Single);
var
  Table: TCWSFMXTableView;
begin
  Table := RequireTable;
  Table.Position.Point := TPointF.Create(X, Y);
  Table.Width := AWidth;
  Table.Height := AHeight;
end;

procedure TCWSTableView.SetAlign(AValue: Integer);
begin
  if (AValue < Ord(Low(TAlignLayout))) or (AValue > Ord(High(TAlignLayout)))
  then
    raise Exception.Create('Invalid table view alignment.');

  RequireTable.Align := TAlignLayout(AValue);
end;

procedure TCWSTableView.SetAnchors(AValue: Integer);
var
  Anchors: TAnchors;
begin
  if (AValue < 0) or (AValue > 15) then
    raise Exception.Create('Invalid table view anchors.');

  Anchors := [];
  if (AValue and 1) <> 0 then
    Include(Anchors, TAnchorKind.akLeft);
  if (AValue and 2) <> 0 then
    Include(Anchors, TAnchorKind.akTop);
  if (AValue and 4) <> 0 then
    Include(Anchors, TAnchorKind.akRight);
  if (AValue and 8) <> 0 then
    Include(Anchors, TAnchorKind.akBottom);

  RequireTable.Anchors := Anchors;
end;

procedure TCWSTableView.SetMargins(ALeft, ATop, ARight, ABottom: Single);
var
  Table: TCWSFMXTableView;
begin
  Table := RequireTable;
  Table.Margins.Left := ALeft;
  Table.Margins.Top := ATop;
  Table.Margins.Right := ARight;
  Table.Margins.Bottom := ABottom;
end;

procedure TCWSTableView.SetCanFocus(AValue: Boolean);
begin
  RequireTable.CanFocus := AValue;
end;

procedure TCWSTableView.SetTabStop(AValue: Boolean);
begin
  RequireTable.TabStop := AValue;
end;

function TCWSTableView.AddColumn(const AHeader: WideString;
  AWidth: Integer): Integer;
var
  Columns: TCWSFMXTableColumns;
begin
  if AWidth <= 0 then
    raise Exception.Create('Table column width must be positive.');

  Columns := RequireTable.Columns;
  Result := Columns.Count;
  Columns.Add(AHeader, AWidth);
end;

procedure TCWSTableView.DeleteColumn(AIndex: Integer);
var
  Table: TCWSFMXTableView;
begin
  Table := RequireTable;
  if (AIndex < 0) or (AIndex >= Table.Columns.Count) then
    raise Exception.Create('Invalid table column index.');

  Table.Columns.Delete(AIndex);
end;

procedure TCWSTableView.ClearColumns;
begin
  RequireTable.Columns.Clear;
end;

function TCWSTableView.GetColumnCount: Integer;
begin
  Result := RequireTable.Columns.Count;
end;

function TCWSTableView.GetColumnHeader(AIndex: Integer): WideString;
begin
  Result := RequireColumn(AIndex).Header;
end;

procedure TCWSTableView.SetColumnHeader(AIndex: Integer;
  const AHeader: WideString);
begin
  RequireColumn(AIndex).Header := AHeader;
end;

function TCWSTableView.GetColumnWidth(AIndex: Integer): Integer;
begin
  Result := RequireColumn(AIndex).Width;
end;

procedure TCWSTableView.SetColumnWidth(AIndex, AWidth: Integer);
begin
  if AWidth <= 0 then
    raise Exception.Create('Table column width must be positive.');

  RequireColumn(AIndex).Width := AWidth;
end;

procedure TCWSTableView.SetColumnMinWidth(AIndex, AWidth: Integer);
begin
  if AWidth <= 0 then
    raise Exception.Create('Table column minimum width must be positive.');

  RequireColumn(AIndex).MinWidth := AWidth;
end;

procedure TCWSTableView.SetColumnMaxWidth(AIndex, AWidth: Integer);
begin
  if AWidth < 0 then
    raise Exception.Create('Table column maximum width cannot be negative.');

  RequireColumn(AIndex).MaxWidth := AWidth;
end;

procedure TCWSTableView.SetColumnVisible(AIndex: Integer; AValue: Boolean);
begin
  RequireColumn(AIndex).Visible := AValue;
end;

procedure TCWSTableView.SetColumnAlignment(AIndex, AValue: Integer);
begin
  if (AValue < Ord(Low(TTextAlign))) or (AValue > Ord(High(TTextAlign))) then
    raise Exception.Create('Invalid table column text alignment.');

  RequireColumn(AIndex).Alignment := TTextAlign(AValue);
end;

procedure TCWSTableView.SetColumnCanSort(AIndex: Integer; AValue: Boolean);
begin
  RequireColumn(AIndex).CanSort := AValue;
end;

procedure TCWSTableView.SetColumnCanResize(AIndex: Integer; AValue: Boolean);
begin
  RequireColumn(AIndex).CanResize := AValue;
end;

procedure TCWSTableView.SetColumnStretch(AIndex: Integer; AValue: Boolean);
begin
  RequireColumn(AIndex).Stretch := AValue;
end;

procedure TCWSTableView.SetColumnSortCycle(AIndex, AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXTableSortCycle))) or
    (AValue > Ord(High(TCWSFMXTableSortCycle))) then
    raise Exception.Create('Invalid table column sort cycle.');

  RequireColumn(AIndex).SortCycle := TCWSFMXTableSortCycle(AValue);
end;

procedure TCWSTableView.SetColumnTag(AIndex: Integer; AValue: NativeInt);
begin
  RequireColumn(AIndex).Tag := AValue;
end;

function TCWSTableView.GetColumnTag(AIndex: Integer): NativeInt;
begin
  Result := RequireColumn(AIndex).Tag;
end;

procedure TCWSTableView.SetColumnReadOnly(AIndex: Integer; AValue: Boolean);
begin
  RequireColumn(AIndex).ReadOnly := AValue;
end;

procedure TCWSTableView.SetColumnKind(AIndex, AValue: Integer);
begin
  if (AValue <> Ord(tckText)) and (AValue <> Ord(tckProgress)) then
    raise Exception.Create
      ('Only Text and Progress table cell kinds are available in the installer interface.');

  RequireColumn(AIndex).Kind := TCWSFMXTableCellKind(AValue);
end;

procedure TCWSTableView.SetColumnMinValue(AIndex: Integer; AValue: Double);
begin
  RequireColumn(AIndex).MinValue := AValue;
end;

procedure TCWSTableView.SetColumnMaxValue(AIndex: Integer; AValue: Double);
begin
  RequireColumn(AIndex).MaxValue := AValue;
end;

procedure TCWSTableView.SetColumnShowText(AIndex: Integer; AValue: Boolean);
begin
  RequireColumn(AIndex).ShowText := AValue;
end;

function TCWSTableView.AddRow(const ADelimitedValues: WideString): Integer;
var
  Table: TCWSFMXTableView;
begin
  Table := RequireTable;
  if Table.VirtualMode then
    raise EInvalidOpException.Create
      ('Rows cannot be added while VirtualMode is enabled. Set RowCount instead.');

  Result := Table.Rows.Add(ADelimitedValues);
end;

procedure TCWSTableView.DeleteRow(ASourceRow: Integer);
var
  Table: TCWSFMXTableView;
begin
  Table := RequireTable;
  if (ASourceRow < 0) or (ASourceRow >= Table.RowCount) then
    raise Exception.Create('Invalid table source row index.');

  Table.DeleteRow(ASourceRow);
end;

procedure TCWSTableView.ClearRows;
begin
  RequireTable.Clear;
end;

function TCWSTableView.GetRowCount: Integer;
begin
  Result := RequireTable.RowCount;
end;

procedure TCWSTableView.SetDelimiter(const AValue: WideString);
begin
  if Length(AValue) <> 1 then
    raise Exception.Create('Table delimiter must be exactly one character.');

  RequireTable.Delimiter := AValue[1];
end;

function TCWSTableView.GetDelimiter: WideString;
begin
  Result := RequireTable.Delimiter;
end;

function TCWSTableView.GetCellText(AColumn, ASourceRow: Integer): WideString;
begin
  Result := RequireTable.Cells[AColumn, ASourceRow];
end;

procedure TCWSTableView.SetCellText(AColumn, ASourceRow: Integer;
  const AValue: WideString);
begin
  RequireTable.Cells[AColumn, ASourceRow] := AValue;
end;

function TCWSTableView.GetDisplayCellText(AColumn, ADisplayRow: Integer)
  : WideString;
begin
  Result := RequireTable.DisplayText[AColumn, ADisplayRow];
end;

function TCWSTableView.GetSourceRow(ADisplayRow: Integer): Integer;
begin
  Result := RequireTable.DisplayToSource(ADisplayRow);
end;

function TCWSTableView.GetDisplayRow(ASourceRow: Integer): Integer;
begin
  Result := RequireTable.SourceToDisplay(ASourceRow);
end;

function TCWSTableView.IsCellLoaded(AColumn, ADisplayRow: Integer): Boolean;
begin
  Result := RequireTable.IsCellLoaded(AColumn, ADisplayRow);
end;

procedure TCWSTableView.SetVirtualMode(AValue: Boolean);
begin
  RequireTable.VirtualMode := AValue;
end;

procedure TCWSTableView.SetRowCount(AValue: Integer);
begin
  RequireTable.RowCount := AValue;
end;

procedure TCWSTableView.SetHasMoreItems(AValue: Boolean);
begin
  RequireTable.HasMoreItems := AValue;
end;

function TCWSTableView.GetHasMoreItems: Boolean;
begin
  Result := RequireTable.HasMoreItems;
end;

procedure TCWSTableView.SetVirtualCellText(const AValue: WideString);
begin
  if not FVirtualCellActive then
    raise EInvalidOpException.Create
      ('Virtual cell setters are only valid inside OnGetCellText.');

  FVirtualCellText := AValue;
end;

procedure TCWSTableView.SetVirtualCellLoaded(AValue: Boolean);
begin
  if not FVirtualCellActive then
    raise EInvalidOpException.Create
      ('Virtual cell setters are only valid inside OnGetCellText.');

  FVirtualCellLoaded := AValue;
end;

procedure TCWSTableView.InvalidateRows(AFirst, ALast: Integer);
begin
  RequireTable.InvalidateRows(AFirst, ALast);
end;

procedure TCWSTableView.RefreshData;
begin
  RequireTable.RefreshData;
end;

procedure TCWSTableView.SetDensity(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXTableDensity))) or
    (AValue > Ord(High(TCWSFMXTableDensity))) then
    raise Exception.Create('Invalid table density.');

  RequireTable.Density := TCWSFMXTableDensity(AValue);
end;

procedure TCWSTableView.SetGridLines(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXTableGridLines))) or
    (AValue > Ord(High(TCWSFMXTableGridLines))) then
    raise Exception.Create('Invalid table grid line mode.');

  RequireTable.GridLines := TCWSFMXTableGridLines(AValue);
end;

procedure TCWSTableView.SetShowHeader(AValue: Boolean);
begin
  RequireTable.ShowHeader := AValue;
end;

procedure TCWSTableView.SetCanUserSortColumns(AValue: Boolean);
begin
  RequireTable.CanUserSortColumns := AValue;
end;

procedure TCWSTableView.SetCanUserResizeColumns(AValue: Boolean);
begin
  RequireTable.CanUserResizeColumns := AValue;
end;

procedure TCWSTableView.SetAutoFitColumns(AValue: Boolean);
begin
  RequireTable.AutoFitColumns := AValue;
end;

procedure TCWSTableView.SetFrozenColumns(AValue: Integer);
begin
  if AValue < 0 then
    raise Exception.Create('Frozen column count cannot be negative.');

  RequireTable.FrozenColumns := AValue;
end;

procedure TCWSTableView.SetAlternatingRows(AValue: Boolean);
begin
  RequireTable.AlternatingRows := AValue;
end;

procedure TCWSTableView.SetAccentColor(AValue: Cardinal);
begin
  RequireTable.AccentColor := TAlphaColor(AValue);
end;

procedure TCWSTableView.SetReadOnly(AValue: Boolean);
begin
  RequireTable.ReadOnly := AValue;
end;

procedure TCWSTableView.SetEmptyText(const AValue: WideString);
begin
  RequireTable.EmptyText := AValue;
end;

procedure TCWSTableView.SetSmoothScrolling(AValue: Boolean);
begin
  RequireTable.SmoothScrolling := AValue;
end;

procedure TCWSTableView.SetSelectionMode(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXTableSelectionMode))) or
    (AValue > Ord(High(TCWSFMXTableSelectionMode))) then
    raise Exception.Create('Invalid table selection mode.');

  RequireTable.SelectionMode := TCWSFMXTableSelectionMode(AValue);
end;

procedure TCWSTableView.SetSelectionUnit(AValue: Integer);
begin
  if (AValue < Ord(Low(TCWSFMXTableSelectionUnit))) or
    (AValue > Ord(High(TCWSFMXTableSelectionUnit))) then
    raise Exception.Create('Invalid table selection unit.');

  RequireTable.SelectionUnit := TCWSFMXTableSelectionUnit(AValue);
end;

procedure TCWSTableView.SetSelectedIndex(ADisplayRow: Integer);
var
  Table: TCWSFMXTableView;
begin
  Table := RequireTable;
  if (ADisplayRow < -1) or (ADisplayRow >= Table.RowCount) then
    raise Exception.Create('Invalid table display row index.');

  Table.SelectedIndex := ADisplayRow;
end;

function TCWSTableView.GetSelectedIndex: Integer;
begin
  Result := RequireTable.SelectedIndex;
end;

function TCWSTableView.GetSelectedSourceRow: Integer;
begin
  Result := RequireTable.SelectedRow;
end;

function TCWSTableView.GetCurrentIndex: Integer;
begin
  Result := RequireTable.CurrentIndex;
end;

procedure TCWSTableView.SetCurrentColumn(AValue: Integer);
var
  Table: TCWSFMXTableView;
begin
  Table := RequireTable;
  if (AValue < -1) or (AValue >= Table.Columns.Count) then
    raise Exception.Create('Invalid current table column index.');

  Table.CurrentColumn := AValue;
end;

function TCWSTableView.GetCurrentColumn: Integer;
begin
  Result := RequireTable.CurrentColumn;
end;

function TCWSTableView.GetSelectedCount: Integer;
begin
  Result := RequireTable.SelectedCount;
end;

function TCWSTableView.GetSelectedDisplayRow(AIndex: Integer): Integer;
var
  Rows: TArray<Integer>;
begin
  Rows := RequireTable.SelectedIndexes;
  if (AIndex < 0) or (AIndex >= Length(Rows)) then
    raise Exception.Create('Invalid selected table row index.');

  Result := Rows[AIndex];
end;

function TCWSTableView.GetSelectedSourceRowAt(AIndex: Integer): Integer;
var
  Rows: TArray<Integer>;
begin
  Rows := RequireTable.SelectedRows;
  if (AIndex < 0) or (AIndex >= Length(Rows)) then
    raise Exception.Create('Invalid selected table source row index.');

  Result := Rows[AIndex];
end;

function TCWSTableView.IsRowSelected(ADisplayRow: Integer): Boolean;
begin
  Result := RequireTable.IsRowSelected(ADisplayRow);
end;

procedure TCWSTableView.SelectRange(AFrom, ATo: Integer; AKeep: Boolean);
begin
  RequireTable.SelectRange(AFrom, ATo, AKeep);
end;

function TCWSTableView.IsCellSelected(AColumn, ADisplayRow: Integer): Boolean;
begin
  Result := RequireTable.IsCellSelected(AColumn, ADisplayRow);
end;

procedure TCWSTableView.SelectCells(AFromColumn, AFromRow, AToColumn,
  AToRow: Integer);
begin
  RequireTable.SelectCells(AFromColumn, AFromRow, AToColumn, AToRow);
end;

procedure TCWSTableView.SelectColumns(AFrom, ATo: Integer; AKeep: Boolean);
begin
  RequireTable.SelectColumns(AFrom, ATo, AKeep);
end;

function TCWSTableView.GetSelectedCellCount: Int64;
begin
  Result := RequireTable.SelectedCellCount;
end;

function TCWSTableView.GetSelectedColumnCount: Integer;
begin
  Result := Length(RequireTable.SelectedColumns);
end;

function TCWSTableView.GetSelectedColumn(AIndex: Integer): Integer;
var
  Columns: TArray<Integer>;
begin
  Columns := RequireTable.SelectedColumns;
  if (AIndex < 0) or (AIndex >= Length(Columns)) then
    raise Exception.Create('Invalid selected table column index.');

  Result := Columns[AIndex];
end;

procedure TCWSTableView.SelectAll;
begin
  RequireTable.SelectAll;
end;

procedure TCWSTableView.ClearSelection;
begin
  RequireTable.ClearSelection;
end;

procedure TCWSTableView.ScrollToRow(ADisplayRow: Integer);
var
  Table: TCWSFMXTableView;
begin
  Table := RequireTable;
  if (ADisplayRow < 0) or (ADisplayRow >= Table.RowCount) then
    raise Exception.Create('Invalid table display row index.');

  Table.ScrollToRow(ADisplayRow);
end;

function TCWSTableView.GetSelectionText: WideString;
begin
  Result := RequireTable.SelectionText;
end;

function TCWSTableView.CopySelection: Boolean;
begin
  Result := RequireTable.CopyToClipboard;
end;

function TCWSTableView.GetSortColumn: Integer;
begin
  Result := RequireTable.SortColumn;
end;

function TCWSTableView.GetSortDirection: Integer;
begin
  Result := Ord(RequireTable.SortDirection);
end;

procedure TCWSTableView.SortByColumn(AColumn, ADirection: Integer);
var
  Table: TCWSFMXTableView;
  Column: TCWSFMXTableColumn;
begin
  Table := RequireTable;

  if (ADirection < Ord(Low(TCWSFMXTableSortDirection))) or
    (ADirection > Ord(High(TCWSFMXTableSortDirection))) then
    raise Exception.Create('Invalid table sort direction.');

  if AColumn = -1 then
  begin
    if ADirection <> Ord(tsdNone) then
      raise Exception.Create
        ('Unsorted table requires the None sort direction.');
    Column := nil;
  end
  else
    Column := RequireColumn(AColumn);

  Table.SortBy(Column, TCWSFMXTableSortDirection(ADirection));
end;

procedure TCWSTableView.SetOnSelectionChanged(ACallback: NativeInt);
begin
  FOnSelectionChangedCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSTableView.SetOnSorted(ACallback: NativeInt);
begin
  FOnSortedCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSTableView.SetOnColumnResized(ACallback: NativeInt);
begin
  FOnColumnResizedCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSTableView.SetOnCellClick(ACallback: NativeInt);
begin
  FOnCellClickCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSTableView.SetOnCellValueChanged(ACallback: NativeInt);
begin
  FOnCellValueChangedCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSTableView.SetOnGetCellText(ACallback: NativeInt);
begin
  FOnGetCellTextCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSTableView.SetOnSetCellText(ACallback: NativeInt);
begin
  FOnSetCellTextCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSTableView.SetOnRangeNeeded(ACallback: NativeInt);
begin
  FOnRangeNeededCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSTableView.SetOnLoadMore(ACallback: NativeInt);
begin
  FOnLoadMoreCallback := ACallback;
  ApplyCallbacks;
end;

procedure TCWSTableView.SetEnabled(AValue: Boolean);
begin
  RequireTable.Enabled := AValue;
end;

procedure TCWSTableView.SetVisible(AValue: Boolean);
begin
  RequireTable.Visible := AValue;
end;

function InitCWSTableView: ICWSTableView;
begin
  Result := TCWSTableView.Create;
end;

exports
  InitCWSTableView;

end.
