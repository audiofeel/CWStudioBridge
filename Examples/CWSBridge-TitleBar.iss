
[Setup]
AppName=CWSBridge-TitleBar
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
  CWSTitleBar: ICWSTitleBar;
  CWSHeader: ICWSTextBlock;
  CWSStatus: ICWSTextBlock;
  CWSSettingsButtonIndex: Integer;
  CWSHelpButtonIndex: Integer;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure SettingsButtonClick;
begin
  CWSStatus.SetText('The custom title bar Settings button was clicked.');
end;

procedure HelpButtonClick;
begin
  CWSStatus.SetText('The custom title bar Help button was clicked.');
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(760, 420);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(True);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE or CWS_BORDERICON_MAXIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSTitleBar := InitCWSTitleBar(CWSForm.Handle);
  CWSTitleBar.SetTitle('CWStudioBridge - TitleBar');
  CWSTitleBar.SetShowTitle(True);
  CWSTitleBar.SetShowIcon(True);
  CWSTitleBar.SetTitleAlignment(CWS_TITLEBAR_ALIGN_LEFT);
  CWSTitleBar.SetHeightMode(CWS_TITLEBAR_HEIGHT_TALL);
  CWSTitleBar.SetShowMinimizeButton(True);
  CWSTitleBar.SetShowMaximizeButton(True);
  CWSTitleBar.SetShowCloseButton(True);

  CWSSettingsButtonIndex := CWSTitleBar.AddButton(#$E713, 'Settings', '', 46, CWS_TITLEBAR_BUTTON_RIGHT, CreateCallback(@SettingsButtonClick));
  CWSHelpButtonIndex := CWSTitleBar.AddButton(#$E897, 'Help', '', 46, CWS_TITLEBAR_BUTTON_LEFT, CreateCallback(@HelpButtonClick));

  CWSTitleBar.SetButtonFontSize(CWSSettingsButtonIndex, 16);
  CWSTitleBar.SetButtonFontSize(CWSHelpButtonIndex, 16);

  CWSHeader := InitCWSTextBlock;
  CWSHeader.CreateTextBlock(CWSForm.Handle);
  CWSHeader.SetBounds(48, 48, 664, 36);
  CWSHeader.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSHeader.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHeader.SetText('Custom title bar buttons');

  CWSStatus := InitCWSTextBlock;
  CWSStatus.CreateTextBlock(CWSForm.Handle);
  CWSStatus.SetBounds(48, 104, 664, 48);
  CWSStatus.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSStatus.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CWSStatus.SetText('Click Settings on the right or Help on the left side of the title bar to invoke its Inno Setup callback.');

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
