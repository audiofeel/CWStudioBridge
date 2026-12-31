
[Setup]
AppName=CWSBridge-Data
AppVersion=1.0
CreateAppDir=no
SetupIconFile=Files\setup.ico
SetupArchitecture=x64
Compression=zip

[Files]
#if SetupSetting("SetupArchitecture") == "x64"
Source: "Modules\CWStudioBridge_x64.dll"; DestName: "CWStudioBridge.dll"; Flags: dontcopy
#else
Source: "Modules\CWStudioBridge_x86.dll"; DestName: "CWStudioBridge.dll"; Flags: dontcopy
#endif

Source: "Files\setup.ico"; Flags: dontcopy

[Code]
#include "Modules\CWStudioBridgeHandle.iss"

const
  { Number of virtual rows added by one incremental-load request. }
  DATA_VIRTUAL_PAGE_SIZE = 200;
  DATA_VIRTUAL_MAX_ROWS = 1200;

var
  CWSForm: ICWSForm;
  CWSHeader: ICWSTextBlock;
  CWSSubtitle: ICWSTextBlock;
  CWSListTitle: ICWSTextBlock;
  CWSListNote: ICWSTextBlock;
  CWSListStatus: ICWSTextBlock;
  CWSTableTitle: ICWSTextBlock;
  CWSTableNote: ICWSTextBlock;
  CWSTableStatus: ICWSTextBlock;

  CWSDataList: ICWSListView;
  CWSDataTable: ICWSTableView;

  CWSListRecommendedButton: ICWSButton;
  CWSListSelectAllButton: ICWSButton;
  CWSListClearButton: ICWSButton;

  CWSTableSelectAllButton: ICWSButton;
  CWSTableClearButton: ICWSButton;
  CWSTableCopyButton: ICWSButton;
  CWSTableSelectionUnitButton: ICWSButton;
  CWSTableVirtualButton: ICWSButton;
  CWSTableResetSortButton: ICWSButton;

  VirtualTableMode: Boolean;
  TableCellSelectionMode: Boolean;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure CreateLabel(var ALabel: ICWSTextBlock; AParent: NativeInt; X, Y, AWidth, AHeight, AStyle: Integer; const AText: WideString);
begin
  ALabel := InitCWSTextBlock;
  ALabel.CreateTextBlock(AParent);
  ALabel.SetBounds(X, Y, AWidth, AHeight);
  ALabel.SetStyle(AStyle);
  ALabel.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  ALabel.SetText(AText);
end;

procedure CreateActionButton(var AButton: ICWSButton; AParent: NativeInt; X, Y, AWidth, AHeight: Integer; const AText: WideString; AStyle: Integer; ACallback: NativeInt);
begin
  AButton := InitCWSButton;
  AButton.CreateButton(AParent);
  AButton.SetAutoSize(False);
  AButton.SetBounds(X, Y, AWidth, AHeight);
  AButton.SetText(AText);
  AButton.SetButtonStyle(AStyle);
  AButton.SetOnClick(ACallback);
end;

procedure UpdateListStatus;
var
  I: Integer;
  SelectedCount: Integer;
  TotalMB: NativeInt;
  SizeText: String;
begin
  SelectedCount := 0;
  TotalMB := 0;

  for I := 0 to CWSDataList.GetCount - 1 do
  begin
    if CWSDataList.GetItemSelected(I) then
    begin
      SelectedCount := SelectedCount + 1;
      TotalMB := TotalMB + CWSDataList.GetItemTag(I);
    end;
  end;

  if TotalMB >= 1024 then
    SizeText := FloatToStr(TotalMB / 1024) + ' GB'
  else
    SizeText := IntToStr(TotalMB) + ' MB';

  CWSListStatus.SetText('Selected: ' + IntToStr(SelectedCount) + ' optional items  |  Estimated extra space: ' + SizeText);
end;

procedure ListSelectionChanged;
begin
  UpdateListStatus;
end;

procedure ListRecommendedClick;
begin
  CWSDataList.ClearSelection;
  CWSDataList.SetItemSelected(1, True);  { English language }
  CWSDataList.SetItemSelected(4, True);  { Desktop shortcut }
  CWSDataList.SetItemSelected(5, True);  { Start Menu shortcut }
  CWSDataList.SetItemSelected(7, True);  { DirectX runtime }
  UpdateListStatus;
end;

procedure ListSelectAllClick;
begin
  CWSDataList.SelectAll;
  UpdateListStatus;
end;

procedure ListClearClick;
begin
  CWSDataList.ClearSelection;
  UpdateListStatus;
end;

procedure UpdateTableStatus;
var
  I: Integer;
  SelectedCount: Integer;
  DisplayRow: Integer;
  Summary: String;
begin
  if VirtualTableMode then
  begin
    CWSTableStatus.SetText('Virtual manifest: ' + IntToStr(CWSDataTable.GetRowCount) + ' rows loaded in the view model. ' + 'Scroll down to request the next page.');
    Exit;
  end;

  if TableCellSelectionMode then
  begin
    CWSTableStatus.SetText('Cell selection: ' + IntToStr(CWSDataTable.GetSelectedCellCount) + ' cells selected  |  ' + IntToStr(CWSDataTable.GetSelectedColumnCount) + ' columns involved.');
    Exit;
  end;

  SelectedCount := CWSDataTable.GetSelectedCount;
  Summary := 'Selected rows: ' + IntToStr(SelectedCount);

  for I := 0 to SelectedCount - 1 do
  begin
    DisplayRow := CWSDataTable.GetSelectedDisplayRow(I);
    if DisplayRow >= 0 then
      Summary := Summary + '  |  ' + CWSDataTable.GetDisplayCellText(0, DisplayRow);
  end;

  CWSTableStatus.SetText(Summary);
end;

procedure TableSelectionChanged;
begin
  UpdateTableStatus;
end;

procedure TableSorted(AColumn, ADirection: Integer);
var
  DirectionText: String;
  ColumnText: String;
begin
  case ADirection of
    CWS_TABLE_SORT_ASCENDING: DirectionText := 'ascending';
    CWS_TABLE_SORT_DESCENDING: DirectionText := 'descending';
  else
    DirectionText := 'source order';
  end;

  if AColumn < 0 then
    ColumnText := 'all columns'
  else
    ColumnText := CWSDataTable.GetColumnHeader(AColumn);

  CWSTableStatus.SetText('Sorted by ' + ColumnText + ': ' + DirectionText + '.');
  Log('TableView sorted: column=' + IntToStr(AColumn) + ', direction=' + IntToStr(ADirection));
end;

procedure TableColumnResized(AColumn, AWidth: Integer);
begin
  CWSTableStatus.SetText('Column "' + CWSDataTable.GetColumnHeader(AColumn) + '" resized to ' + IntToStr(AWidth) + ' px.');
end;

procedure TableCellClick(AColumn, ARow, AElement: Integer);
var
  CellText: String;
begin
  CellText := CWSDataTable.GetDisplayCellText(AColumn, ARow);
  CWSTableStatus.SetText('Cell: ' + CWSDataTable.GetColumnHeader(AColumn) + '  |  Row: ' + IntToStr(ARow + 1) + '  |  Value: ' + CellText);
end;

procedure TableCellValueChanged(AColumn, ARow: Integer);
var
  CellText: String;
  SourceRow: Integer;
begin
  CellText := CWSDataTable.GetDisplayCellText(AColumn, ARow);
  SourceRow := CWSDataTable.GetSourceRow(ARow);
  CWSTableStatus.SetText('Destination/data updated: row ' + IntToStr(SourceRow + 1) + ', ' + CWSDataTable.GetColumnHeader(AColumn) + ' = ' + CellText);
  Log('TableView cell changed: column=' + IntToStr(AColumn) + ', display row=' + IntToStr(ARow) + ', source row=' + IntToStr(SourceRow));
end;

procedure TableGetCellText(AColumn, ARow: Integer);
var
  ValueText: String;
begin
  case AColumn of
    0: ValueText := 'asset_' + IntToStr(ARow + 1) + '.pak';
    1: ValueText := 'Data\Packages\Group' + IntToStr((ARow mod 12) + 1);
    2: ValueText := IntToStr(40 + ((ARow * 37) mod 860)) + ' MB';
    3: ValueText := IntToStr((ARow * 17) mod 101);
  else
    ValueText := '';
  end;

  CWSDataTable.SetVirtualCellText(ValueText);
  CWSDataTable.SetVirtualCellLoaded(True);
end;

procedure TableRangeNeeded(AFirst, ALast: Integer);
begin
  Log('TableView virtual range requested: ' + IntToStr(AFirst) + '..' + IntToStr(ALast));
end;

procedure TableLoadMore;
var
  NewCount: Integer;
begin
  NewCount := CWSDataTable.GetRowCount + DATA_VIRTUAL_PAGE_SIZE;
  if NewCount > DATA_VIRTUAL_MAX_ROWS then
    NewCount := DATA_VIRTUAL_MAX_ROWS;

  CWSDataTable.SetHasMoreItems(NewCount < DATA_VIRTUAL_MAX_ROWS);
  CWSDataTable.SetRowCount(NewCount);

  CWSTableStatus.SetText('Incremental loading: ' + IntToStr(NewCount) + ' rows available. ' + IntToStr(DATA_VIRTUAL_MAX_ROWS - NewCount) + ' rows remain.');
  Log('TableView loaded another page. RowCount=' + IntToStr(NewCount));
end;

procedure AddNormalTableRows;
var
  InstallRoot: String;
begin
  InstallRoot := ExpandConstant('{autopf}') + '\Northstar';

  CWSDataTable.AddRow('Core files;' + InstallRoot + ';18.4 GB;100');
  CWSDataTable.AddRow('HD texture pack;' + InstallRoot + '\Textures;6.2 GB;65');
  CWSDataTable.AddRow('English language;' + InstallRoot + '\Languages\en;1.0 GB;100');
  CWSDataTable.AddRow('German language;' + InstallRoot + '\Languages\de;1.1 GB;0');
  CWSDataTable.AddRow('Original soundtrack;' + InstallRoot + '\Bonus;320 MB;0');
  CWSDataTable.AddRow('Visual C++ runtime;' + InstallRoot + '\Redist;25 MB;100');
  CWSDataTable.AddRow('DirectX runtime;' + InstallRoot + '\Redist;90 MB;100');
  CWSDataTable.AddRow('Desktop shortcut;' + ExpandConstant('{userdesktop}') + ';2 KB;100');
end;

procedure BuildNormalTable;
begin
  CWSDataTable.SetHasMoreItems(False);
  CWSDataTable.SetOnGetCellText(0);
  CWSDataTable.SetOnSetCellText(0);
  CWSDataTable.SetOnRangeNeeded(0);
  CWSDataTable.SetOnLoadMore(0);
  CWSDataTable.SetVirtualMode(False);
  CWSDataTable.ClearRows;
  CWSDataTable.SetCanUserSortColumns(True);
  CWSDataTable.SetReadOnly(False);
  CWSDataTable.SetEmptyText('No packages in the installation plan.');
  AddNormalTableRows;

  VirtualTableMode := False;
  TableCellSelectionMode := False;
  CWSDataTable.SetSelectionUnit(CWS_TABLE_SELECTION_ROW);
  CWSDataTable.SetSelectionMode(CWS_TABLE_SELECTION_EXTENDED);
  CWSDataTable.SetSelectedIndex(0);

  CWSTableVirtualButton.SetText('Show large manifest');
  CWSTableSelectionUnitButton.SetText('Select cells');
  CWSTableResetSortButton.SetEnabled(True);
  UpdateTableStatus;
end;

procedure BuildVirtualTable;
begin
  CWSDataTable.ClearSelection;
  CWSDataTable.SetCanUserSortColumns(False);
  CWSDataTable.SetReadOnly(True);
  CWSDataTable.SetEmptyText('Requesting package manifest...');

  CWSDataTable.SetOnGetCellText(CreateCallback(@TableGetCellText));
  CWSDataTable.SetOnRangeNeeded(CreateCallback(@TableRangeNeeded));
  CWSDataTable.SetOnLoadMore(CreateCallback(@TableLoadMore));
  CWSDataTable.SetOnSetCellText(0);

  CWSDataTable.SetVirtualMode(True);
  CWSDataTable.SetRowCount(DATA_VIRTUAL_PAGE_SIZE);
  CWSDataTable.SetHasMoreItems(True);

  VirtualTableMode := True;
  TableCellSelectionMode := False;
  CWSDataTable.SetSelectionUnit(CWS_TABLE_SELECTION_ROW);
  CWSDataTable.SetSelectionMode(CWS_TABLE_SELECTION_EXTENDED);

  CWSTableVirtualButton.SetText('Show normal table');
  CWSTableSelectionUnitButton.SetText('Select cells');
  CWSTableResetSortButton.SetEnabled(False);
  UpdateTableStatus;
end;

procedure TableVirtualClick;
begin
  if VirtualTableMode then
    BuildNormalTable
  else
    BuildVirtualTable;
end;

procedure TableSelectAllClick;
begin
  CWSDataTable.SelectAll;
  UpdateTableStatus;
end;

procedure TableClearSelectionClick;
begin
  CWSDataTable.ClearSelection;
  UpdateTableStatus;
end;

procedure TableCopyClick;
begin
  if CWSDataTable.CopySelection then
    CWSTableStatus.SetText('Selection copied to the clipboard as tab-separated text.')
  else
    CWSTableStatus.SetText('Nothing selected to copy.');
end;

procedure TableSelectionUnitClick;
begin
  CWSDataTable.ClearSelection;

  if TableCellSelectionMode then
  begin
    TableCellSelectionMode := False;
    CWSDataTable.SetSelectionUnit(CWS_TABLE_SELECTION_ROW);
    CWSTableSelectionUnitButton.SetText('Select cells');
  end
  else
  begin
    TableCellSelectionMode := True;
    CWSDataTable.SetSelectionUnit(CWS_TABLE_SELECTION_CELL);
    CWSTableSelectionUnitButton.SetText('Select rows');
  end;

  UpdateTableStatus;
end;

procedure TableResetSortClick;
begin
  if VirtualTableMode then
    Exit;

  CWSDataTable.SortByColumn(-1, CWS_TABLE_SORT_NONE);
  UpdateTableStatus;
end;

procedure InitializeWizard;
var
  I: Integer;
begin
  EmptyWizardForm(1160, 780);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_SYSTEM);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.SetXYFocusKeyboardNavigation(CWS_XY_FOCUS_AUTO);
  CWSForm.CreateForm(WizardForm.Handle);

  CreateLabel(CWSHeader, CWSForm.Handle, 38, 26, 760, 42, CWS_TEXTBLOCK_STYLE_TITLE_LARGE, 'Installer data playground');
  CreateLabel(CWSSubtitle, CWSForm.Handle, 40, 76, 900, 24, CWS_TEXTBLOCK_STYLE_CAPTION, 'ListView and TableView: component selection, install destinations, sorting and large manifests.');
  CreateLabel(CWSListTitle, CWSForm.Handle, 40, 116, 420, 26, CWS_TEXTBLOCK_STYLE_SUBTITLE, 'Optional components');
  CreateLabel(CWSListNote, CWSForm.Handle, 40, 144, 420, 22, CWS_TEXTBLOCK_STYLE_CAPTION, 'Multiple selection uses checkboxes; installed prerequisites are disabled.');
  CreateLabel(CWSTableTitle, CWSForm.Handle, 490, 116, 630, 26, CWS_TEXTBLOCK_STYLE_SUBTITLE, 'Package and destination table');
  CreateLabel(CWSTableNote, CWSForm.Handle, 490, 144, 630, 22, CWS_TEXTBLOCK_STYLE_CAPTION, 'Sort by headers; double-click a destination or press F2 to edit it.');

  { Status labels are created before event handlers are connected. }
  CreateLabel(CWSListStatus, CWSForm.Handle, 38, 638, 430, 54, CWS_TEXTBLOCK_STYLE_CAPTION, '');
  CWSListStatus.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CreateLabel(CWSTableStatus, CWSForm.Handle, 490, 678, 630, 48, CWS_TEXTBLOCK_STYLE_CAPTION, '');
  CWSTableStatus.SetTextWrapping(CWS_TEXTBLOCK_WRAP);

  { ListView: optional installer components with details and multi-selection. }
  CWSDataList := InitCWSListView;
  CWSDataList.CreateListView(CWSForm.Handle);
  CWSDataList.SetBounds(38, 174, 430, 392);
  CWSDataList.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP);
  CWSDataList.SetSelectionMode(CWS_LIST_SELECTION_MULTIPLE);
  CWSDataList.SetSelectionFollowsFocus(False);
  CWSDataList.SetItemPreset(CWS_LIST_PRESET_TEXT_DETAIL);
  CWSDataList.SetItemHeight(58);
  CWSDataList.SetEmptyText('No optional components are available.');
  CWSDataList.SetSmoothScrolling(True);

  I := CWSDataList.AddItem('HD texture pack', '6.2 GB  |  Optional');
  CWSDataList.SetItemTag(I, 6350);

  I := CWSDataList.AddItem('English language', '1.0 GB  |  Optional');
  CWSDataList.SetItemTag(I, 1040);

  I := CWSDataList.AddItem('German language', '1.1 GB  |  Optional');
  CWSDataList.SetItemTag(I, 1120);

  I := CWSDataList.AddItem('Original soundtrack', '320 MB  |  Optional');
  CWSDataList.SetItemTag(I, 320);

  I := CWSDataList.AddItem('Desktop shortcut', '2 KB  |  Optional');
  CWSDataList.SetItemTag(I, 0);

  I := CWSDataList.AddItem('Start Menu shortcut', '2 KB  |  Optional');
  CWSDataList.SetItemTag(I, 0);

  I := CWSDataList.AddItem('Visual C++ runtime', '25 MB  |  Already installed');
  CWSDataList.SetItemTag(I, 25);
  CWSDataList.SetItemEnabled(I, False);

  I := CWSDataList.AddItem('DirectX runtime', '90 MB  |  Install only when missing');
  CWSDataList.SetItemTag(I, 90);

  CWSDataList.SetOnSelectionChanged(CreateCallback(@ListSelectionChanged));
  CWSDataList.SetItemSelected(1, True);
  CWSDataList.SetItemSelected(4, True);
  CWSDataList.SetItemSelected(5, True);
  CWSDataList.SetItemSelected(7, True);

  { TableView: package plan, sorting, resizing, row selection and progress cells. }
  CWSDataTable := InitCWSTableView;
  CWSDataTable.CreateTableView(CWSForm.Handle);
  CWSDataTable.SetBounds(490, 174, 630, 392);
  CWSDataTable.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP);
  CWSDataTable.SetCanFocus(True);
  CWSDataTable.SetTabStop(True);
  CWSDataTable.SetDensity(CWS_TABLE_DENSITY_STANDARD);
  CWSDataTable.SetGridLines(CWS_TABLE_GRIDLINES_ALL);
  CWSDataTable.SetShowHeader(True);
  CWSDataTable.SetCanUserSortColumns(True);
  CWSDataTable.SetCanUserResizeColumns(True);
  CWSDataTable.SetFrozenColumns(1);
  CWSDataTable.SetAlternatingRows(True);
  CWSDataTable.SetSmoothScrolling(True);
  CWSDataTable.SetEmptyText('No packages in the installation plan.');
  CWSDataTable.SetDelimiter(';');
  CWSDataTable.SetSelectionMode(CWS_TABLE_SELECTION_EXTENDED);
  CWSDataTable.SetSelectionUnit(CWS_TABLE_SELECTION_ROW);

  CWSDataTable.AddColumn('Component', 170);
  CWSDataTable.AddColumn('Destination', 225);
  CWSDataTable.AddColumn('Required space', 105);
  CWSDataTable.AddColumn('Ready', 100);

  CWSDataTable.SetColumnMinWidth(0, 150);
  CWSDataTable.SetColumnMaxWidth(0, 260);
  CWSDataTable.SetColumnCanSort(0, True);
  CWSDataTable.SetColumnCanResize(0, True);
  CWSDataTable.SetColumnSortCycle(0, CWS_TABLE_SORT_CYCLE_ASCENDING_FIRST);
  CWSDataTable.SetColumnReadOnly(0, True);

  CWSDataTable.SetColumnMinWidth(1, 180);
  CWSDataTable.SetColumnMaxWidth(1, 340);
  CWSDataTable.SetColumnStretch(1, True);
  CWSDataTable.SetColumnCanSort(1, True);
  CWSDataTable.SetColumnCanResize(1, True);
  CWSDataTable.SetColumnReadOnly(1, False);

  CWSDataTable.SetColumnMinWidth(2, 90);
  CWSDataTable.SetColumnMaxWidth(2, 140);
  CWSDataTable.SetColumnAlignment(2, CWS_TABLE_TEXT_ALIGN_TRAILING);
  CWSDataTable.SetColumnCanSort(2, True);
  CWSDataTable.SetColumnReadOnly(2, True);

  CWSDataTable.SetColumnKind(3, CWS_TABLE_CELL_PROGRESS);
  CWSDataTable.SetColumnMinValue(3, 0);
  CWSDataTable.SetColumnMaxValue(3, 100);
  CWSDataTable.SetColumnShowText(3, True);
  CWSDataTable.SetColumnAlignment(3, CWS_TABLE_TEXT_ALIGN_CENTER);
  CWSDataTable.SetColumnCanSort(3, False);
  CWSDataTable.SetColumnCanResize(3, True);
  CWSDataTable.SetColumnReadOnly(3, True);

  CWSDataTable.SetOnSelectionChanged(CreateCallback(@TableSelectionChanged));
  CWSDataTable.SetOnSorted(CreateCallback(@TableSorted));
  CWSDataTable.SetOnColumnResized(CreateCallback(@TableColumnResized));
  CWSDataTable.SetOnCellClick(CreateCallback(@TableCellClick));
  CWSDataTable.SetOnCellValueChanged(CreateCallback(@TableCellValueChanged));

  { ListView actions. }
  CreateActionButton(CWSListRecommendedButton, CWSForm.Handle, 38, 584, 142, 38, 'Recommended', CWS_BUTTON_STYLE_ACCENT, CreateCallback(@ListRecommendedClick));
  CreateActionButton(CWSListSelectAllButton, CWSForm.Handle, 188, 584, 112, 38, 'Select all', CWS_BUTTON_STYLE_STANDARD, CreateCallback(@ListSelectAllClick));
  CreateActionButton(CWSListClearButton, CWSForm.Handle, 308, 584, 100, 38, 'Clear', CWS_BUTTON_STYLE_SUBTLE, CreateCallback(@ListClearClick));

  { TableView actions. }
  CreateActionButton(CWSTableSelectAllButton, CWSForm.Handle, 490, 584, 100, 38, 'Select all', CWS_BUTTON_STYLE_STANDARD, CreateCallback(@TableSelectAllClick));
  CreateActionButton(CWSTableClearButton, CWSForm.Handle, 598, 584, 78, 38, 'Clear', CWS_BUTTON_STYLE_SUBTLE, CreateCallback(@TableClearSelectionClick));
  CreateActionButton(CWSTableCopyButton, CWSForm.Handle, 684, 584, 88, 38, 'Copy', CWS_BUTTON_STYLE_STANDARD, CreateCallback(@TableCopyClick));
  CreateActionButton(CWSTableSelectionUnitButton, CWSForm.Handle, 780, 584, 138, 38, 'Select cells', CWS_BUTTON_STYLE_STANDARD, CreateCallback(@TableSelectionUnitClick));

  CreateActionButton(CWSTableVirtualButton, CWSForm.Handle, 490, 630, 158, 38, 'Show large manifest', CWS_BUTTON_STYLE_ACCENT, CreateCallback(@TableVirtualClick));
  CreateActionButton(CWSTableResetSortButton, CWSForm.Handle, 658, 630, 130, 38, 'Reset sorting', CWS_BUTTON_STYLE_SUBTLE, CreateCallback(@TableResetSortClick));

  { BuildNormalTable updates the two table-action button captions. }
  BuildNormalTable;
  UpdateListStatus;
  UpdateTableStatus;

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
