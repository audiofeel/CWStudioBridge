
[Setup]
AppName=CWSBridge-HeroImage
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

Source: "Files\HomeHeroLight.jpg"; Flags: dontcopy skipifsourcedoesntexist
Source: "Files\HomeHeroDark.jpg"; Flags: dontcopy skipifsourcedoesntexist
Source: "Files\setup.ico"; Flags: dontcopy

[Code]
#include "Modules\CWStudioBridgeHandle.iss"

var
  CWSForm: ICWSForm;
  CWSHeader: ICWSTextBlock;
  CWSDescription: ICWSTextBlock;
  CWSHeroHost: ICWSPanel;
  CWSHeroImage: ICWSHeroImage;
  CWSAcrylicPanel: ICWSAcrylicPanel;
  CWSOverlayTitle: ICWSTextBlock;
  CWSOverlayText: ICWSTextBlock;
  CWSThemeButton: ICWSButton;
  CWSFadeSlider: ICWSSlider;
  CWSCropSlider: ICWSSlider;
  CWSOpacitySlider: ICWSSlider;
  CWSFadeValue: ICWSTextBlock;
  CWSCropValue: ICWSTextBlock;
  CWSOpacityValue: ICWSTextBlock;
  CWSStatus: ICWSTextBlock;
  CWSCredits: ICWSTextBlock;
  DarkTheme: Boolean;

function InitializeSetup: Boolean;
begin
  Result := True;

  try
    ExtractTemporaryFile('HomeHeroLight.jpg');
    ExtractTemporaryFile('HomeHeroDark.jpg');
  except
    MsgBox('The HeroImage demo requires HomeHeroLight.jpg and HomeHeroDark.jpg. Copy both files from the original CWStudio library Demo\Images folder to Examples\Files, then compile again.', mbError, MB_OK);
    Result := False;
  end;
end;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure UpdateSliderValues;
begin
  CWSFadeValue.SetText('Fade height: ' + FloatToStr(CWSFadeSlider.GetValue) + ' dp');
  CWSCropValue.SetText('Crop anchor: ' + FloatToStr(CWSCropSlider.GetValue));
  CWSOpacityValue.SetText('Opacity: ' + FloatToStr(CWSOpacitySlider.GetValue));
end;

procedure FadeHeightChanged;
begin
  CWSHeroImage.SetFadeHeight(CWSFadeSlider.GetValue);
  CWSAcrylicPanel.InvalidateBackdrop;
  UpdateSliderValues;
end;

procedure CropAnchorChanged;
begin
  CWSHeroImage.SetCropAnchor(CWSCropSlider.GetValue);
  CWSAcrylicPanel.InvalidateBackdrop;
  UpdateSliderValues;
end;

procedure OpacityChanged;
begin
  CWSHeroImage.SetOpacity(CWSOpacitySlider.GetValue);
  CWSAcrylicPanel.InvalidateBackdrop;
  UpdateSliderValues;
end;

procedure ToggleThemeClick;
begin
  DarkTheme := not DarkTheme;

  if DarkTheme then
  begin
    CWSForm.SetTheme(CWS_THEME_DARK);
    CWSThemeButton.SetText('Use light theme');
    CWSStatus.SetText('Current theme: Dark. HeroImage selected the dark image automatically.');
  end
  else
  begin
    CWSForm.SetTheme(CWS_THEME_LIGHT);
    CWSThemeButton.SetText('Use dark theme');
    CWSStatus.SetText('Current theme: Light. HeroImage selected the light image automatically.');
  end;

  CWSAcrylicPanel.InvalidateBackdrop;
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(820, 650);

  DarkTheme := True;

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSHeader := InitCWSTextBlock;
  CWSHeader.CreateTextBlock(CWSForm.Handle);
  CWSHeader.SetBounds(40, 28, 520, 40);
  CWSHeader.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE_LARGE);
  CWSHeader.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHeader.SetText('Hero image');

  CWSDescription := InitCWSTextBlock;
  CWSDescription.CreateTextBlock(CWSForm.Handle);
  CWSDescription.SetBounds(40, 82, 650, 24);
  CWSDescription.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSDescription.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  CWSDescription.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSDescription.SetText('Theme-aware image rendering, crop positioning, alpha fade and Acrylic backdrop.');

  CWSThemeButton := InitCWSButton;
  CWSThemeButton.CreateButton(CWSForm.Handle);
  CWSThemeButton.SetBounds(640, 34, 140, 38);
  CWSThemeButton.SetText('Use light theme');
  CWSThemeButton.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSThemeButton.SetOnClick(CreateCallback(@ToggleThemeClick));

  CWSHeroHost := InitCWSPanel;
  CWSHeroHost.CreatePanel(CWSForm.Handle);
  CWSHeroHost.SetBounds(40, 110, 740, 300);
  CWSHeroHost.SetSurface(CWS_PANEL_SURFACE_NONE);
  CWSHeroHost.SetFillColor($FF263B51);
  CWSHeroHost.SetBorderColor($FF526B83);
  CWSHeroHost.SetCornerRadius(16);
  CWSHeroHost.SetClipChildren(True);

  CWSHeroImage := InitCWSHeroImage;
  CWSHeroImage.CreateHeroImage(CWSHeroHost.GetHandle);
  CWSHeroImage.SetBounds(0, 0, 740, 300);
  CWSHeroImage.LoadThemeFiles(ExpandConstant('{tmp}\HomeHeroLight.jpg'), ExpandConstant('{tmp}\HomeHeroDark.jpg'));
  CWSHeroImage.SetOpacity(1.0);

  CWSAcrylicPanel := InitCWSAcrylicPanel;
  CWSAcrylicPanel.CreateAcrylicPanel(CWSHeroHost.GetHandle);
  CWSAcrylicPanel.SetBounds(34, 174, 672, 104);
  CWSAcrylicPanel.SetBackdropSource(CWSHeroImage.GetHandle);
  CWSAcrylicPanel.SetBlurRadius(28);
  CWSAcrylicPanel.SetCornerRadius(14);
  CWSAcrylicPanel.SetBorderColor($66FFFFFF);
  CWSAcrylicPanel.SetBorderThickness(1);
  CWSAcrylicPanel.SetShadow(CWS_PANEL_SHADOW_FLYOUT);
  CWSAcrylicPanel.SetClipChildren(True);

  CWSOverlayTitle := InitCWSTextBlock;
  CWSOverlayTitle.CreateTextBlock(CWSAcrylicPanel.GetHandle);
  CWSOverlayTitle.SetBounds(22, 16, 620, 32);
  CWSOverlayTitle.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSOverlayTitle.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSOverlayTitle.SetText('Acrylic backdrop source');

  CWSOverlayText := InitCWSTextBlock;
  CWSOverlayText.CreateTextBlock(CWSAcrylicPanel.GetHandle);
  CWSOverlayText.SetBounds(22, 56, 620, 28);
  CWSOverlayText.SetStyle(CWS_TEXTBLOCK_STYLE_BODY_LARGE);
  CWSOverlayText.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSOverlayText.SetText('This panel samples the HeroImage control behind it.');

  CWSFadeSlider := InitCWSSlider;
  CWSFadeSlider.CreateSlider(CWSForm.Handle);
  CWSFadeSlider.SetBounds(40, 432, 220, 54);
  CWSFadeSlider.SetHeader('Fade height (dp)');
  CWSFadeSlider.SetMinimum(0);
  CWSFadeSlider.SetMaximum(160);
  CWSFadeSlider.SetValue(40);
  CWSFadeSlider.SetStepFrequency(4);
  CWSFadeSlider.SetOnChange(CreateCallback(@FadeHeightChanged));

  CWSCropSlider := InitCWSSlider;
  CWSCropSlider.CreateSlider(CWSForm.Handle);
  CWSCropSlider.SetBounds(300, 432, 220, 54);
  CWSCropSlider.SetHeader('Crop anchor');
  CWSCropSlider.SetMinimum(0);
  CWSCropSlider.SetMaximum(1);
  CWSCropSlider.SetValue(0.7);
  CWSCropSlider.SetStepFrequency(0.05);
  CWSCropSlider.SetOnChange(CreateCallback(@CropAnchorChanged));

  CWSOpacitySlider := InitCWSSlider;
  CWSOpacitySlider.CreateSlider(CWSForm.Handle);
  CWSOpacitySlider.SetBounds(560, 432, 220, 54);
  CWSOpacitySlider.SetHeader('Image opacity');
  CWSOpacitySlider.SetMinimum(0);
  CWSOpacitySlider.SetMaximum(1);
  CWSOpacitySlider.SetValue(1);
  CWSOpacitySlider.SetStepFrequency(0.05);
  CWSOpacitySlider.SetOnChange(CreateCallback(@OpacityChanged));

  CWSFadeValue := InitCWSTextBlock;
  CWSFadeValue.CreateTextBlock(CWSForm.Handle);
  CWSFadeValue.SetPosition(40, 492);
  CWSFadeValue.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSFadeValue.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  CWSFadeValue.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);

  CWSCropValue := InitCWSTextBlock;
  CWSCropValue.CreateTextBlock(CWSForm.Handle);
  CWSCropValue.SetPosition(300, 492);
  CWSCropValue.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSCropValue.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  CWSCropValue.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);

  CWSOpacityValue := InitCWSTextBlock;
  CWSOpacityValue.CreateTextBlock(CWSForm.Handle);
  CWSOpacityValue.SetPosition(560, 492);
  CWSOpacityValue.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSOpacityValue.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  CWSOpacityValue.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);

  CWSStatus := InitCWSTextBlock;
  CWSStatus.CreateTextBlock(CWSForm.Handle);
  CWSStatus.SetBounds(40, 536, 740, 30);
  CWSStatus.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSStatus.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSStatus.SetText('Current theme: Dark. HeroImage selected the dark image automatically.');

  CWSCredits := InitCWSTextBlock;
  CWSCredits.CreateTextBlock(CWSForm.Handle);
  CWSCredits.SetBounds(40, 594, 740, 24);
  CWSCredits.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSCredits.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  CWSCredits.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSCredits.SetText('Uses CWStudio components by Czesław Włudarczyk.');

  UpdateSliderValues;
  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
