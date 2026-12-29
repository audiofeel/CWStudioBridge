
[Setup]
AppName=CWSBridge-ListView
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
  CWSListView: ICWSListView;
  CWSHeader: ICWSTextBlock;
  CWSStatus: ICWSTextBlock;
  CWSSelectAllButton: ICWSButton;
  CWSClearButton: ICWSButton;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure ListItemClick;
var
  Index: Integer;
begin
  Index := CWSListView.GetCurrentIndex;
  CWSStatus.SetText('Clicked: ' + CWSListView.GetItemText(Index));
end;

procedure SelectionChanged;
begin
  CWSStatus.SetText('Selected items: ' + IntToStr(CWSListView.GetSelectedCount));
end;

procedure SelectAllClick;
begin
  CWSListView.SelectAll;
end;

procedure ClearSelectionClick;
begin
  CWSListView.ClearSelection;
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(760, 560);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_ACRYLIC);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSHeader := InitCWSTextBlock;
  CWSHeader.CreateTextBlock(CWSForm.Handle);
  CWSHeader.SetBounds(32, 28, 696, 36);
  CWSHeader.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSHeader.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHeader.SetText('List view');

  CWSListView := InitCWSListView;
  CWSListView.CreateListView(CWSForm.Handle);
  CWSListView.SetBounds(32, 88, 696, 360);
  CWSListView.SetItemPreset(CWS_LIST_PRESET_TEXT_DETAIL);
  CWSListView.SetSelectionMode(CWS_LIST_SELECTION_MULTIPLE);
  CWSListView.SetEmptyText('No items');
  CWSListView.SetSmoothScrolling(True);
  CWSListView.SetOnItemClick(CreateCallback(@ListItemClick));
  CWSListView.SetOnSelectionChanged(CreateCallback(@SelectionChanged));

  CWSListView.AddItem('Documents', '12 files');
  CWSListView.AddItem('Downloads', '8 files');
  CWSListView.AddItem('Pictures', '24 files');
  CWSListView.AddItem('Music', '6 files');
  CWSListView.AddItem('Videos', '3 files');
  CWSListView.AddItem('Projects', '15 files');
  CWSListView.AddItem('Backups', '4 archives');
  CWSListView.AddItem('Shared', '9 files');
  CWSListView.AddItem('Desktop', '5 files');
  CWSListView.AddItem('Temporary', '2 files');
  CWSListView.SetItemEnabled(9, False);

  CWSSelectAllButton := InitCWSButton;
  CWSSelectAllButton.CreateButton(CWSForm.Handle);
  CWSSelectAllButton.SetBounds(32, 472, 150, 36);
  CWSSelectAllButton.SetText('Select all');
  CWSSelectAllButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSSelectAllButton.SetOnClick(CreateCallback(@SelectAllClick));

  CWSClearButton := InitCWSButton;
  CWSClearButton.CreateButton(CWSForm.Handle);
  CWSClearButton.SetBounds(194, 472, 150, 36);
  CWSClearButton.SetText('Clear selection');
  CWSClearButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSClearButton.SetOnClick(CreateCallback(@ClearSelectionClick));

  CWSStatus := InitCWSTextBlock;
  CWSStatus.CreateTextBlock(CWSForm.Handle);
  CWSStatus.SetBounds(366, 472, 362, 36);
  CWSStatus.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSStatus.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CWSStatus.SetText('Multiple selection is enabled. Select rows or use the buttons.');

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
