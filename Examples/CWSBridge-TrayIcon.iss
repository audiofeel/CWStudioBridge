
[Setup]
AppName=CWSBridge-TrayIcon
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
  CWSTray: ICWSTrayIcon;
  CWSTrayMenu: ICWSPopupMenu;
  CWSHeader: ICWSTextBlock;
  CWSDescription: ICWSTextBlock;
  CWSStatus: ICWSTextBlock;
  CWSToggleButton: ICWSButton;
  CWSMinimizeToTray: ICWSCheckBox;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure SetStatus(const AText: String);
begin
  if CWSStatus <> nil then
    CWSStatus.SetText(AText);
end;

procedure MinimizeToTrayChanged;
begin
  CWSTray.SetMinimizeToTray(CWSMinimizeToTray.GetState = CWS_CHECK_STATE_CHECKED);

  if CWSMinimizeToTray.GetState = CWS_CHECK_STATE_CHECKED then
    SetStatus('Minimizing the window will send it back to the system tray.')
  else
    SetStatus('Minimizing the window will use normal taskbar behavior.');
end;

procedure TrayIconClick;
begin
  SetStatus('The tray icon was clicked. The demo window is being restored.');
end;

procedure TrayMenuOpenClick;
begin
  CWSTray.RestoreFromTray;
  SetStatus('Open demo selected from the tray context menu.');
end;

procedure TrayMenuNotificationClick;
begin
  CWSTray.SetBalloonTitle('CWStudioBridge TrayIcon');
  CWSTray.SetBalloonHint('This notification was sent by the TrayIcon component.');
  CWSTray.SetBalloonFlags(CWS_TRAY_BALLOON_INFO);
  CWSTray.ShowBalloonHint;
  SetStatus('A notification was requested from the system tray.');
end;

procedure TrayMenuRefreshClick;
begin
  CWSTray.Refresh;
  SetStatus('The tray icon was refreshed.');
end;

procedure TrayBalloonClick;
begin
  CWSTray.RestoreFromTray;
  SetStatus('The notification balloon was clicked.');
end;

procedure TrayBalloonClose;
begin
  SetStatus('The notification balloon was closed or dismissed.');
end;

procedure ToggleTrayVisibilityClick;
begin
  if CWSTray.GetVisible then
  begin
    CWSTray.SetVisible(False);
    CWSToggleButton.SetText('Show tray icon');
    SetStatus('The tray icon is hidden. Use this button to show it again.');
  end
  else
  begin
    CWSTray.SetVisible(True);
    CWSToggleButton.SetText('Hide tray icon');
    SetStatus('The tray icon is visible in the Windows notification area.');
  end;
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(720, 470);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_SYSTEM);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSHeader := InitCWSTextBlock;
  CWSHeader.CreateTextBlock(CWSForm.Handle);
  CWSHeader.SetBounds(34, 30, 650, 42);
  CWSHeader.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSHeader.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHeader.SetText('System tray icon');

  CWSDescription := InitCWSTextBlock;
  CWSDescription.CreateTextBlock(CWSForm.Handle);
  CWSDescription.SetBounds(36, 88, 646, 68);
  CWSDescription.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSDescription.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  CWSDescription.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CWSDescription.SetText('The demo starts in the system tray. Left-click its icon to open the window; right-click for the context menu. Minimize to tray is enabled by default.');

  CWSStatus := InitCWSTextBlock;
  CWSStatus.CreateTextBlock(CWSForm.Handle);
  CWSStatus.SetBounds(36, 174, 646, 60);
  CWSStatus.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSStatus.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CWSStatus.SetText('Initializing tray icon...');

  CWSToggleButton := InitCWSButton;
  CWSToggleButton.CreateButton(CWSForm.Handle);
  CWSToggleButton.SetAutoSize(False);
  CWSToggleButton.SetBounds(36, 260, 154, 38);
  CWSToggleButton.SetText('Hide tray icon');
  CWSToggleButton.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSToggleButton.SetOnClick(CreateCallback(@ToggleTrayVisibilityClick));

  CWSMinimizeToTray := InitCWSCheckBox;
  CWSMinimizeToTray.CreateCheckBox(CWSForm.Handle);
  CWSMinimizeToTray.SetAutoSize(False);
  CWSMinimizeToTray.SetBounds(36, 322, 300, 34);
  CWSMinimizeToTray.SetText('Minimize window to tray');
  CWSMinimizeToTray.SetState(CWS_CHECK_STATE_CHECKED);

  CWSTrayMenu := InitCWSPopupMenu;
  CWSTrayMenu.CreatePopupMenu(CWSForm.Handle);
  CWSTrayMenu.AddMenuItem('Open demo', CreateCallback(@TrayMenuOpenClick));
  CWSTrayMenu.AddMenuItem('Show notification', CreateCallback(@TrayMenuNotificationClick));
  CWSTrayMenu.AddMenuSeparator;
  CWSTrayMenu.AddMenuItem('Refresh icon', CreateCallback(@TrayMenuRefreshClick));

  CWSTray := InitCWSTrayIcon;
  CWSTray.SetHint('CWStudioBridge - TrayIcon demo');
  CWSTray.SetIconGlyph(#$E713);
  CWSTray.SetIconFontFamily('Segoe MDL2 Assets');
  CWSTray.SetBalloonTitle('CWStudioBridge TrayIcon');
  CWSTray.SetBalloonHint('The tray icon is ready.');
  CWSTray.SetBalloonTimeout(5000);
  CWSTray.SetBalloonFlags(CWS_TRAY_BALLOON_INFO);
  CWSTray.SetPopupMenu(CWSTrayMenu);
  CWSTray.SetOnClick(CreateCallback(@TrayIconClick));
  CWSTray.SetOnBalloonClick(CreateCallback(@TrayBalloonClick));
  CWSTray.SetOnBalloonClose(CreateCallback(@TrayBalloonClose));
  CWSMinimizeToTray.SetOnChange(CreateCallback(@MinimizeToTrayChanged));
  CWSTray.SetMinimizeToTray(CWSMinimizeToTray.GetState = CWS_CHECK_STATE_CHECKED);
  CWSTray.HideToTray;

  SetStatus('The application starts in the system tray. Click the tray icon to open the demo window.');
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
