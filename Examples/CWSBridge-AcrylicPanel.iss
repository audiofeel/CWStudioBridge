
[Setup]
AppName=CWSBridge-AcrylicPanel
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
  CWSBackdrop: ICWSPanel;
  CWSBluePanel: ICWSPanel;
  CWSOrangePanel: ICWSPanel;
  CWSGreenPanel: ICWSPanel;
  CWSAcrylicPanel: ICWSAcrylicPanel;
  CWSAcrylicTitle: ICWSTextBlock;
  CWSAcrylicInfo: ICWSTextBlock;
  CWSBlurSlider: ICWSSlider;
  CWSBlurValue: ICWSTextBlock;
  CWSHelp: ICWSTextBlock;
  CWSBackdropChanged: Boolean;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure UpdateBlurValue;
begin
  CWSBlurValue.SetText(
    'Blur radius: ' + FloatToStr(CWSAcrylicPanel.GetBlurRadius));
end;

procedure BlurValueChanged;
begin
  CWSAcrylicPanel.SetBlurRadius(CWSBlurSlider.GetValue);
  UpdateBlurValue;
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(720, 540);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSBackdrop := InitCWSPanel;
  CWSBackdrop.CreatePanel(CWSForm.Handle);
  CWSBackdrop.SetBounds(40, 90, 640, 300);
  CWSBackdrop.SetSurface(CWS_PANEL_SURFACE_NONE);
  CWSBackdrop.SetFillColor($FF26364A);
  CWSBackdrop.SetBorderColor($FF52657D);
  CWSBackdrop.SetCornerRadius(16);

  CWSBluePanel := InitCWSPanel;
  CWSBluePanel.CreatePanel(CWSBackdrop.GetHandle);
  CWSBluePanel.SetBounds(30, 100, 160, 150);
  CWSBluePanel.SetSurface(CWS_PANEL_SURFACE_NONE);
  CWSBluePanel.SetFillColor($FF3467A5);
  CWSBluePanel.SetCornerRadius(8);

  CWSOrangePanel := InitCWSPanel;
  CWSOrangePanel.CreatePanel(CWSBackdrop.GetHandle);
  CWSOrangePanel.SetBounds(240, 100, 160, 150);
  CWSOrangePanel.SetSurface(CWS_PANEL_SURFACE_NONE);
  CWSOrangePanel.SetFillColor($FFB66B32);
  CWSOrangePanel.SetCornerRadius(8);

  CWSGreenPanel := InitCWSPanel;
  CWSGreenPanel.CreatePanel(CWSBackdrop.GetHandle);
  CWSGreenPanel.SetBounds(450, 100, 160, 150);
  CWSGreenPanel.SetSurface(CWS_PANEL_SURFACE_NONE);
  CWSGreenPanel.SetFillColor($FF39785D);
  CWSGreenPanel.SetCornerRadius(8);

  CWSAcrylicPanel := InitCWSAcrylicPanel;
  CWSAcrylicPanel.CreateAcrylicPanel(CWSBackdrop.GetHandle);
  CWSAcrylicPanel.SetBounds(55, 115, 530, 145);
  CWSAcrylicPanel.SetBackdropSource(CWSBackdrop.GetHandle);
  CWSAcrylicPanel.SetBlurRadius(30);
  CWSAcrylicPanel.SetCornerRadius(14);
  CWSAcrylicPanel.SetBorderColor($66FFFFFF);
  CWSAcrylicPanel.SetBorderThickness(1);
  CWSAcrylicPanel.SetShadow(CWS_PANEL_SHADOW_FLYOUT);
  CWSAcrylicPanel.SetClipChildren(True);

  CWSAcrylicTitle := InitCWSTextBlock;
  CWSAcrylicTitle.CreateTextBlock(CWSAcrylicPanel.GetHandle);
  CWSAcrylicTitle.SetBounds(22, 18, 480, 36);
  CWSAcrylicTitle.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSAcrylicTitle.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSAcrylicTitle.SetText('Acrylic panel');

  CWSAcrylicInfo := InitCWSTextBlock;
  CWSAcrylicInfo.CreateTextBlock(CWSAcrylicPanel.GetHandle);
  CWSAcrylicInfo.SetBounds(22, 58, 480, 30);
  CWSAcrylicInfo.SetStyle(CWS_TEXTBLOCK_STYLE_BODY_LARGE);
  CWSAcrylicInfo.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSAcrylicInfo.SetText('Blurred and tinted view of the backdrop source.');

  CWSBlurSlider := InitCWSSlider;
  CWSBlurSlider.CreateSlider(CWSForm.Handle);
  CWSBlurSlider.SetBounds(40, 420, 400, 48);
  CWSBlurSlider.SetMinimum(0);
  CWSBlurSlider.SetMaximum(100);
  CWSBlurSlider.SetValue(30);
  CWSBlurSlider.SetStepFrequency(1);
  CWSBlurSlider.SetHeader('Blur radius');
  CWSBlurSlider.SetOnChange(CreateCallback(@BlurValueChanged));

  CWSBlurValue := InitCWSTextBlock;
  CWSBlurValue.CreateTextBlock(CWSForm.Handle);
  CWSBlurValue.SetPosition(470, 438);
  CWSBlurValue.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSBlurValue.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);

  CWSHelp := InitCWSTextBlock;
  CWSHelp.CreateTextBlock(CWSForm.Handle);
  CWSHelp.SetBounds(40, 485, 640, 30);
  CWSHelp.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSHelp.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHelp.SetText(
    'BackdropSource is the parent panel. Call InvalidateBackdrop after changing its content.');

  UpdateBlurValue;
  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
