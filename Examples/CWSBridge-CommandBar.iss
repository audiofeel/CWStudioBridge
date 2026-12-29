
[Setup]
AppName=CWSBridge-CommandBar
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
  CWSCommandBar: ICWSCommandBar;
  CWSHeader: ICWSTextBlock;
  CWSStatus: ICWSTextBlock;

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

procedure SaveClick;
begin
  CWSStatus.SetText('Save command selected.');
end;

procedure ShareClick;
begin
  CWSStatus.SetText('Share command selected.');
end;

procedure PrintClick;
begin
  CWSStatus.SetText('Print command selected.');
end;

procedure CompactModeClick;
begin
  if CWSCommandBar.GetCommandChecked(True, 0) then
    CWSStatus.SetText('Compact mode enabled.')
  else
    CWSStatus.SetText('Compact mode disabled.');
end;

procedure SettingsClick;
begin
  CWSStatus.SetText('Settings selected from the overflow menu.');
end;

procedure HelpClick;
begin
  CWSStatus.SetText('Help selected from the overflow menu.');
end;

procedure CommandBarOpened;
begin
  CWSStatus.SetText('Overflow menu opened.');
end;

procedure CommandBarClosed;
begin
  CWSStatus.SetText('Overflow menu closed.');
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
  CWSHeader.SetBounds(32, 32, 696, 36);
  CWSHeader.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSHeader.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHeader.SetText('Command bar');

  CWSCommandBar := InitCWSCommandBar;
  CWSCommandBar.CreateCommandBar(CWSForm.Handle);
  CWSCommandBar.SetAutoSize(False);
  CWSCommandBar.SetBounds(32, 104, 370, 48);
  CWSCommandBar.SetLabelPosition(CWS_COMMAND_LABEL_RIGHT);
  CWSCommandBar.SetCommandAlignment(CWS_COMMAND_ALIGNMENT_LEFT);
  CWSCommandBar.SetDynamicOverflowEnabled(True);
  CWSCommandBar.SetOverflowButtonVisibility(CWS_OVERFLOW_AUTO);
  CWSCommandBar.SetOnOpened(CreateCallback(@CommandBarOpened));
  CWSCommandBar.SetOnClosed(CreateCallback(@CommandBarClosed));

  CWSCommandBar.AddPrimaryCommand(CWS_COMMAND_BUTTON, 'New', #$E710, '', CreateCallback(@NewClick));
  CWSCommandBar.AddPrimaryCommand(CWS_COMMAND_BUTTON, 'Open', #$E8E5, '', CreateCallback(@OpenClick));
  CWSCommandBar.AddPrimaryCommand(CWS_COMMAND_BUTTON, 'Save', #$E74E, '', CreateCallback(@SaveClick));
  CWSCommandBar.AddPrimaryCommand(CWS_COMMAND_SEPARATOR, '', '', '', 0);
  CWSCommandBar.AddPrimaryCommand(CWS_COMMAND_BUTTON, 'Share', #$E72D, '', CreateCallback(@ShareClick));
  CWSCommandBar.AddPrimaryCommand(CWS_COMMAND_BUTTON, 'Print', #$E749, '', CreateCallback(@PrintClick));

  CWSCommandBar.AddSecondaryCommand(CWS_COMMAND_TOGGLE, 'Compact mode', #$E8A5, '', CreateCallback(@CompactModeClick));
  CWSCommandBar.AddSecondaryCommand(CWS_COMMAND_BUTTON, 'Settings', #$E713, '', CreateCallback(@SettingsClick));
  CWSCommandBar.AddSecondaryCommand(CWS_COMMAND_SEPARATOR, '', '', '', 0);
  CWSCommandBar.AddSecondaryCommand(CWS_COMMAND_BUTTON, 'Help', #$E897, '', CreateCallback(@HelpClick));

  CWSStatus := InitCWSTextBlock;
  CWSStatus.CreateTextBlock(CWSForm.Handle);
  CWSStatus.SetBounds(32, 190, 696, 56);
  CWSStatus.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSStatus.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CWSStatus.SetText('Select a primary command or open More to see secondary commands. Resize is fixed so the overflow behavior is visible.');

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
