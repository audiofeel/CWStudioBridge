
[Setup]
AppName=CWSBridge-SystemMenu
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
  CWSSystemMenu: ICWSSystemMenu;
  CWSHeader: ICWSTextBlock;
  CWSStatus: ICWSTextBlock;
  CWSShowDetailsIndex: Integer;
  CWSShowDetails: Boolean;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure AboutClick;
begin
  CWSStatus.SetText('About command selected from the system menu.');
end;

procedure HelpClick;
begin
  CWSStatus.SetText('Help command selected from the system menu.');
end;

procedure ShowDetailsClick;
begin
  CWSShowDetails := not CWSShowDetails;
  CWSSystemMenu.SetItemChecked(CWSShowDetailsIndex, CWSShowDetails);

  if CWSShowDetails then
    CWSStatus.SetText('Detailed information is enabled.')
  else
    CWSStatus.SetText('Detailed information is disabled.');
end;

procedure InitializeWizard;
var
  DisabledIndex: Integer;
begin
  EmptyWizardForm(760, 420);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSHeader := InitCWSTextBlock;
  CWSHeader.CreateTextBlock(CWSForm.Handle);
  CWSHeader.SetBounds(48, 40, 664, 36);
  CWSHeader.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSHeader.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHeader.SetText('Window system menu');

  CWSStatus := InitCWSTextBlock;
  CWSStatus.CreateTextBlock(CWSForm.Handle);
  CWSStatus.SetBounds(48, 112, 664, 48);
  CWSStatus.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSStatus.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CWSStatus.SetText('Open the system menu with Alt+Space, right-click the title bar, or click the window icon.');

  CWSSystemMenu := InitCWSSystemMenu(CWSForm.Handle);
  CWSSystemMenu.SetActive(True);

  CWSSystemMenu.AddItem('About this installer', '', '', CreateCallback(@AboutClick));
  CWSSystemMenu.AddItem('Help', 'F1', '', CreateCallback(@HelpClick));

  CWSSystemMenu.AddSeparator;

  CWSShowDetailsIndex := CWSSystemMenu.AddItem('Show detailed information', '', '', CreateCallback(@ShowDetailsClick));
  CWSSystemMenu.SetItemChecked(CWSShowDetailsIndex, CWSShowDetails);

  DisabledIndex := CWSSystemMenu.AddItem('Unavailable command', '', '', CreateCallback(@HelpClick));
  CWSSystemMenu.SetItemEnabled(DisabledIndex, False);

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
