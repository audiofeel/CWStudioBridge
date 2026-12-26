
[Setup]
AppName=CWSBridge-TrayIcon
AppVersion=1.0
CreateAppDir=no
SetupIconFile=Files\setup.ico
SetupArchitecture=x64
Compression=zip

[Files]
Source: "Modules\CWStudioBridge.dll"; Flags: dontcopy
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

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure SetStatus(const AText: String);
begin
  if CWSStatus <> nil then
    CWSStatus.SetText(AText);
end;

procedure TrayIconClick;
begin
  CWSForm.Show;
  SetStatus('The tray icon was clicked. The demo window is still available.');
end;

procedure TrayMenuOpenClick;
begin
  CWSForm.Show;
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
  CWSForm.Show;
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
  CWSDescription.SetText('The icon appears in the Windows notification area. Left-click opens this window; right-click opens its context menu. Windows may place it inside the hidden-icons flyout.');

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
  CWSTray.SetVisible(True);

  SetStatus('The tray icon is visible. Right-click it to open the context menu.');

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
