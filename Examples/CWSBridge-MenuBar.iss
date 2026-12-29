
[Setup]
AppName=CWSBridge-MenuBar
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
  CWSPopupMenu: ICWSPopupMenu;
  CWSMenuBar: ICWSMenuBar;
  CWSHeader: ICWSTextBlock;
  CWSStatus: ICWSTextBlock;
  CWSFileTitle: Integer;
  CWSEditTitle: Integer;
  CWSHelpTitle: Integer;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure NewClick;
begin
  CWSStatus.SetText('New command selected.');
end;

procedure OpenClick;
begin
  CWSStatus.SetText('Open command selected.');
end;

procedure ExitClick;
begin
  CWSStatus.SetText('Exit command selected.');
end;

procedure UndoClick;
begin
  CWSStatus.SetText('Undo command selected.');
end;

procedure CopyClick;
begin
  CWSStatus.SetText('Copy command selected.');
end;

procedure AboutClick;
begin
  CWSStatus.SetText('CWStudio MenuBar demo.');
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(760, 470);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSHeader := InitCWSTextBlock;
  CWSHeader.CreateTextBlock(CWSForm.Handle);
  CWSHeader.SetBounds(48, 36, 664, 36);
  CWSHeader.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSHeader.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHeader.SetText('Menu bar');

  CWSPopupMenu := InitCWSPopupMenu;
  CWSPopupMenu.CreatePopupMenu(CWSForm.Handle);
  CWSPopupMenu.SetMenuMode(CWS_POPUPMENU_MODE_LIST);
  CWSPopupMenu.SetAcrylicEnabled(True);
  CWSPopupMenu.SetShadowEnabled(True);

  CWSFileTitle := CWSPopupMenu.AddMenuItem('&File', 0);
  CWSPopupMenu.AddSubMenuItem(CWSFileTitle, 'New', CreateCallback(@NewClick));
  CWSPopupMenu.AddSubMenuItem(CWSFileTitle, 'Open', CreateCallback(@OpenClick));
  CWSPopupMenu.AddSubMenuItem(CWSFileTitle, 'Exit', CreateCallback(@ExitClick));

  CWSEditTitle := CWSPopupMenu.AddMenuItem('&Edit', 0);
  CWSPopupMenu.AddSubMenuItem(CWSEditTitle, 'Undo', CreateCallback(@UndoClick));
  CWSPopupMenu.AddSubMenuItem(CWSEditTitle, 'Copy', CreateCallback(@CopyClick));

  CWSHelpTitle := CWSPopupMenu.AddMenuItem('&Help', 0);
  CWSPopupMenu.AddSubMenuItem(CWSHelpTitle, 'About', CreateCallback(@AboutClick));

  CWSMenuBar := InitCWSMenuBar;
  CWSMenuBar.CreateMenuBar(CWSForm.Handle);
  CWSMenuBar.SetBounds(32, 96, 696, 40);
  CWSMenuBar.SetMenu(CWSPopupMenu);

  CWSStatus := InitCWSTextBlock;
  CWSStatus.CreateTextBlock(CWSForm.Handle);
  CWSStatus.SetBounds(48, 180, 664, 32);
  CWSStatus.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSStatus.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSStatus.SetText('Choose File, Edit or Help. Try the Left / Right keys and Alt access keys.');
  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
