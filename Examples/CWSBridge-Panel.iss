
[Setup]
AppName=CWSBridge-Panel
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
  CWSPanel: ICWSPanel;
  CWSContent: ICWSTextBlock;
  CWSActionButton: ICWSButton;
  CWSHelp: ICWSTextBlock;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure ActionButtonClick;
begin
  CWSContent.SetText('The button is a child of the panel. Its parent handle comes from CWSPanel.GetHandle.');
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(640, 410);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_ACRYLIC);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSPanel := InitCWSPanel;
  CWSPanel.CreatePanel(CWSForm.Handle);
  CWSPanel.SetBounds(40, 100, 550, 225);
  CWSPanel.SetSurface(CWS_PANEL_SURFACE_LAYER);
  CWSPanel.SetFillColor($FF252525);
  CWSPanel.SetBorderColor($FF454545);
  CWSPanel.SetCornerRadius(12);
  CWSPanel.SetBorderThickness(1);
  CWSPanel.SetCornerSmoothing(0.6);
  CWSPanel.SetClipChildren(True);
  CWSPanel.SetShadow(CWS_PANEL_SHADOW_FLYOUT);

  CWSContent := InitCWSTextBlock;
  CWSContent.CreateTextBlock(CWSPanel.GetHandle);
  CWSContent.SetBounds(24, 24, 490, 65);
  CWSContent.SetStyle(CWS_TEXTBLOCK_STYLE_BODY_LARGE);
  CWSContent.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CWSContent.SetText('This text block is parented to the panel, not to the form. The panel clips its child controls to the rounded inner edge.');

  CWSActionButton := InitCWSButton;
  CWSActionButton.CreateButton(CWSPanel.GetHandle);
  CWSActionButton.SetBounds(24, 125, 190, 40);
  CWSActionButton.SetText('Test nested control');
  CWSActionButton.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSActionButton.SetOnClick(CreateCallback(@ActionButtonClick));

  CWSHelp := InitCWSTextBlock;
  CWSHelp.CreateTextBlock(CWSForm.Handle);
  CWSHelp.SetBounds(40, 350, 550, 32);
  CWSHelp.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSHelp.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHelp.SetText('Panel is a container: other CWStudioBridge controls can use its handle as their FMX parent.');

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
