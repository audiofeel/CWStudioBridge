
[Setup]
AppName=CWSBridge-StackPanel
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
  CWSStackPanel: ICWSStackPanel;
  CWSLayoutButton: ICWSButton;
  CWSActionOne: ICWSButton;
  CWSActionTwo: ICWSButton;
  CWSActionThree: ICWSButton;
  CWSHeader: ICWSTextBlock;
  CWSStatus: ICWSTextBlock;
  CWSIsHorizontal: Boolean;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure ActionOneClick;
begin
  CWSStatus.SetText('First child control received the click.');
end;

procedure ActionTwoClick;
begin
  CWSStatus.SetText('Second child control received the click.');
end;

procedure ActionThreeClick;
begin
  CWSStatus.SetText('Third child control received the click.');
end;

procedure ResetActionBounds;
begin
  CWSActionOne.SetBounds(0, 0, 180, 36);
  CWSActionTwo.SetBounds(0, 0, 180, 36);
  CWSActionThree.SetBounds(0, 0, 180, 36);
end;

procedure ToggleOrientation;
begin
  if CWSIsHorizontal then
  begin
    CWSIsHorizontal := False;
    CWSStackPanel.SetOrientation(CWS_STACKPANEL_VERTICAL);
    CWSStackPanel.SetBounds(48, 124, 664, 60);
    ResetActionBounds;
    CWSLayoutButton.SetText('Switch to horizontal');
    CWSStatus.SetText('Vertical: children are arranged from top to bottom.');
  end
  else
  begin
    CWSIsHorizontal := True;
    CWSStackPanel.SetOrientation(CWS_STACKPANEL_HORIZONTAL);
    CWSStackPanel.SetBounds(48, 124, 664, 60);
    ResetActionBounds;
    CWSLayoutButton.SetText('Switch to vertical');
    CWSStatus.SetText('Horizontal: children are arranged from left to right.');
  end;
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
  CWSHeader.SetBounds(48, 40, 430, 36);
  CWSHeader.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSHeader.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHeader.SetText('Stack panel');

  CWSLayoutButton := InitCWSButton;
  CWSLayoutButton.CreateButton(CWSForm.Handle);
  CWSLayoutButton.SetBounds(510, 40, 202, 36);
  CWSLayoutButton.SetText('Switch to horizontal');
  CWSLayoutButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSLayoutButton.SetOnClick(CreateCallback(@ToggleOrientation));

  CWSStackPanel := InitCWSStackPanel;
  CWSStackPanel.CreateStackPanel(CWSForm.Handle);
  CWSStackPanel.SetBounds(48, 124, 664, 60);
  CWSStackPanel.SetAutoSize(True);
  CWSStackPanel.SetOrientation(CWS_STACKPANEL_VERTICAL);
  CWSStackPanel.SetSpacing(12);
  CWSStackPanel.SetPadding(14, 12, 14, 12);

  CWSActionOne := InitCWSButton;
  CWSActionOne.CreateButton(CWSStackPanel.GetHandle);
  CWSActionOne.SetBounds(0, 0, 180, 36);
  CWSActionOne.SetText('First action');
  CWSActionOne.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSActionOne.SetOnClick(CreateCallback(@ActionOneClick));

  CWSActionTwo := InitCWSButton;
  CWSActionTwo.CreateButton(CWSStackPanel.GetHandle);
  CWSActionTwo.SetBounds(0, 0, 180, 36);
  CWSActionTwo.SetText('Second action');
  CWSActionTwo.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSActionTwo.SetOnClick(CreateCallback(@ActionTwoClick));

  CWSActionThree := InitCWSButton;
  CWSActionThree.CreateButton(CWSStackPanel.GetHandle);
  CWSActionThree.SetBounds(0, 0, 180, 36);
  CWSActionThree.SetText('Third action');
  CWSActionThree.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSActionThree.SetOnClick(CreateCallback(@ActionThreeClick));

  CWSStatus := InitCWSTextBlock;
  CWSStatus.CreateTextBlock(CWSForm.Handle);
  CWSStatus.SetBounds(48, 342, 664, 28);
  CWSStatus.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSStatus.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSStatus.SetText('Vertical: children are arranged from top to bottom.');

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
