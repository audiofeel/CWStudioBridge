
[Setup]
AppName=CWSBridge-TableView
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

var
  CWSForm: ICWSForm;
  CWSTable: ICWSTableView;
  CWSHeader: ICWSTextBlock;
  CWSStatus: ICWSTextBlock;
  CWSCopyButton: ICWSButton;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure TableSelectionChanged;
begin
  CWSStatus.SetText('Selected rows: ' + IntToStr(CWSTable.GetSelectedCount) + '    Current row: ' + IntToStr(CWSTable.GetCurrentIndex + 1));
end;

procedure TableSorted;
var
  Column: Integer;
  Direction: Integer;
  DirectionText: String;
begin
  Column := CWSTable.GetSortColumn;
  Direction := CWSTable.GetSortDirection;

  if Column < 0 then
    DirectionText := 'source order'
  else if Direction = CWS_TABLE_SORT_ASCENDING then
    DirectionText := 'ascending'
  else
    DirectionText := 'descending';

  if Column < 0 then
    CWSStatus.SetText('Sorting cleared; source order restored.')
  else
    CWSStatus.SetText('Sorted by ' + CWSTable.GetColumnHeader(Column) + ' (' + DirectionText + ').');
end;

procedure CopySelectionClick;
begin
  if CWSTable.CopySelection then
    CWSStatus.SetText('Selection copied to the clipboard.')
  else
    CWSStatus.SetText('There is no selection to copy.');
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(820, 570);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSHeader := InitCWSTextBlock;
  CWSHeader.CreateTextBlock(CWSForm.Handle);
  CWSHeader.SetBounds(32, 28, 756, 36);
  CWSHeader.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSHeader.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHeader.SetText('Table view');

  CWSTable := InitCWSTableView;
  CWSTable.CreateTableView(CWSForm.Handle);
  CWSTable.SetBounds(32, 88, 756, 380);
  CWSTable.SetDensity(CWS_TABLE_DENSITY_STANDARD);
  CWSTable.SetGridLines(CWS_TABLE_GRIDLINES_HORIZONTAL);
  CWSTable.SetSelectionMode(CWS_TABLE_SELECTION_EXTENDED);
  CWSTable.SetSelectionUnit(CWS_TABLE_SELECTION_ROW);
  CWSTable.SetShowHeader(True);
  CWSTable.SetCanUserSortColumns(True);
  CWSTable.SetCanUserResizeColumns(True);
  CWSTable.SetAlternatingRows(True);
  CWSTable.SetAutoFitColumns(True);
  CWSTable.SetReadOnly(False);
  CWSTable.SetEmptyText('No records');
  CWSTable.SetOnSelectionChanged(CreateCallback(@TableSelectionChanged));
  CWSTable.SetOnSorted(CreateCallback(@TableSorted));

  CWSTable.AddColumn('ID', 70);
  CWSTable.AddColumn('Name', 190);
  CWSTable.AddColumn('Category', 170);
  CWSTable.AddColumn('Status', 150);
  CWSTable.AddColumn('Owner', 150);

  CWSTable.AddRow('001;Application UI;Design;In progress;Alex');
  CWSTable.AddRow('002;Installer core;Engineering;Ready;Morgan');
  CWSTable.AddRow('003;Resource pack;Localization;Review;Taylor');
  CWSTable.AddRow('004;Update service;Engineering;In progress;Jordan');
  CWSTable.AddRow('005;Documentation;Content;Ready;Casey');
  CWSTable.AddRow('006;Theme editor;Design;Planned;Riley');
  CWSTable.AddRow('007;Build pipeline;Engineering;Review;Avery');
  CWSTable.AddRow('008;Language files;Localization;Ready;Jamie');
  CWSTable.AddRow('009;Test suite;QA;In progress;Drew');
  CWSTable.AddRow('010;Release notes;Content;Planned;Quinn');
  CWSTable.AddRow('011;Image assets;Design;Ready;Skyler');
  CWSTable.AddRow('012;Package signing;Engineering;Review;Robin');

  CWSCopyButton := InitCWSButton;
  CWSCopyButton.CreateButton(CWSForm.Handle);
  CWSCopyButton.SetBounds(32, 488, 160, 36);
  CWSCopyButton.SetText('Copy selection');
  CWSCopyButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSCopyButton.SetOnClick(CreateCallback(@CopySelectionClick));

  CWSStatus := InitCWSTextBlock;
  CWSStatus.CreateTextBlock(CWSForm.Handle);
  CWSStatus.SetBounds(212, 488, 576, 42);
  CWSStatus.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSStatus.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CWSStatus.SetText('Click a column header to sort. Use Ctrl or Shift to select multiple rows.');
  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
