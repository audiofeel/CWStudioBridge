
[Setup]
AppName=CWSBridge-PopupMenu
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
  CWSShowMenuButton: ICWSButton;
  CWSHeader: ICWSTextBlock;
  CWSStatus: ICWSTextBlock;
  CWSRecentMenuIndex: Integer;
  CWSShowHiddenMenuIndex: Integer;
  CWSShowHidden: Boolean;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure NewDocumentClick;
begin
  CWSStatus.SetText('New document command selected.');
end;

procedure RecentAlphaClick;
begin
  CWSStatus.SetText('Recent project: Alpha.');
end;

procedure RecentBetaClick;
begin
  CWSStatus.SetText('Recent project: Beta.');
end;

procedure SaveClick;
begin
  CWSStatus.SetText('Save command selected.');
end;

procedure ShowHiddenClick;
begin
  CWSShowHidden := not CWSShowHidden;
  CWSPopupMenu.SetItemChecked(CWSShowHiddenMenuIndex, CWSShowHidden);

  if CWSShowHidden then
    CWSStatus.SetText('Hidden files are now shown.')
  else
    CWSStatus.SetText('Hidden files are now hidden.');
end;

procedure ShowDisabledClick;
begin
  CWSStatus.SetText('This command should be disabled.');
end;

procedure ShowPopupMenu;
begin
  CWSPopupMenu.PopupAt(48, 158);
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(760, 470);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA_ALT);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSHeader := InitCWSTextBlock;
  CWSHeader.CreateTextBlock(CWSForm.Handle);
  CWSHeader.SetBounds(48, 40, 664, 36);
  CWSHeader.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSHeader.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHeader.SetText('Popup menu');

  CWSShowMenuButton := InitCWSButton;
  CWSShowMenuButton.CreateButton(CWSForm.Handle);
  CWSShowMenuButton.SetBounds(48, 104, 210, 38);
  CWSShowMenuButton.SetText('Open popup menu');
  CWSShowMenuButton.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSShowMenuButton.SetOnClick(CreateCallback(@ShowPopupMenu));

  CWSStatus := InitCWSTextBlock;
  CWSStatus.CreateTextBlock(CWSForm.Handle);
  CWSStatus.SetBounds(48, 226, 664, 32);
  CWSStatus.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSStatus.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSStatus.SetText('Click the button to open the WinUI flyout menu.');

  CWSPopupMenu := InitCWSPopupMenu;
  CWSPopupMenu.CreatePopupMenu(CWSForm.Handle);
  CWSPopupMenu.SetMenuMode(CWS_POPUPMENU_MODE_LIST);
  CWSPopupMenu.SetAcrylicEnabled(True);
  CWSPopupMenu.SetShadowEnabled(True);
  CWSPopupMenu.SetMaxVisibleItems(8);

  CWSPopupMenu.AddMenuItem('New document', CreateCallback(@NewDocumentClick));

  CWSRecentMenuIndex := CWSPopupMenu.AddMenuItem('Open recent', 0);
  CWSPopupMenu.AddSubMenuItem(CWSRecentMenuIndex, 'Project Alpha', CreateCallback(@RecentAlphaClick));
  CWSPopupMenu.AddSubMenuItem(CWSRecentMenuIndex, 'Project Beta', CreateCallback(@RecentBetaClick));

  CWSPopupMenu.AddMenuSeparator;
  CWSPopupMenu.AddMenuItem('Save', CreateCallback(@SaveClick));
  CWSShowHiddenMenuIndex := CWSPopupMenu.AddMenuItem('Show hidden files', CreateCallback(@ShowHiddenClick));
  CWSPopupMenu.SetItemChecked(CWSShowHiddenMenuIndex, CWSShowHidden);

  CWSPopupMenu.AddMenuItem('Unavailable command', CreateCallback(@ShowDisabledClick));
  CWSPopupMenu.SetItemEnabled(CWSPopupMenu.GetItemCount - 1, False);

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
