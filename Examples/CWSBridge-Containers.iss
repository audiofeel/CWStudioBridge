
[Setup]
AppName=CWSBridge-Containers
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
  CWSHeader: ICWSTextBlock;
  CWSSubtitle: ICWSTextBlock;
  CWSActionStackHeader: ICWSTextBlock;
  CWSStatus: ICWSTextBlock;

  { ScrollBox and the vertical content StackPanel. }
  CWSScrollBox: ICWSScrollBox;
  CWSContentStack: ICWSStackPanel;
  CWSScrollTopButton: ICWSButton;
  CWSScrollBottomButton: ICWSButton;

  { Panel + AcrylicPanel. }
  CWSBackdrop: ICWSPanel;
  CWSBackdropTileOne: ICWSPanel;
  CWSBackdropTileTwo: ICWSPanel;
  CWSBackdropTileThree: ICWSPanel;
  CWSAcrylicPanel: ICWSAcrylicPanel;
  CWSAcrylicTitle: ICWSTextBlock;
  CWSAcrylicInfo: ICWSTextBlock;
  CWSBlurSlider: ICWSSlider;
  CWSBlurValue: ICWSTextBlock;

  { Expander. }
  CWSExpander: ICWSExpander;
  CWSProfileTypical: ICWSButton;
  CWSProfileCompact: ICWSButton;
  CWSProfileComplete: ICWSButton;

  { SettingsCard. }
  CWSSettingsCard: ICWSSettingsCard;

  { SettingsExpander. }
  CWSSettingsExpander: ICWSSettingsExpander;
  CWSWifiRow: TFmxObject;
  CWSMeteredRow: TFmxObject;
  CWSProxyRow: TFmxObject;
  CWSToggleWifi: ICWSToggleSwitch;
  CWSToggleMetered: ICWSToggleSwitch;
  CWSProxyButton: ICWSButton;

  { Horizontal StackPanel. }
  CWSActionStack: ICWSStackPanel;
  CWSActionOne: ICWSButton;
  CWSActionTwo: ICWSButton;
  CWSActionThree: ICWSButton;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure SetStatus(const AText: String);
begin
  CWSStatus.SetText(AText);
end;

procedure CreateLabel(var ALabel: ICWSTextBlock; AParent: NativeInt; X, Y, AWidth, AHeight, AStyle: Integer; const AText: WideString);
begin
  ALabel := InitCWSTextBlock;
  ALabel.CreateTextBlock(AParent);
  ALabel.SetBounds(X, Y, AWidth, AHeight);
  ALabel.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP);
  ALabel.SetStyle(AStyle);
  ALabel.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  ALabel.SetText(AText);
end;

procedure UpdateBlurValue;
begin
  CWSBlurValue.SetText('Blur radius: ' + FloatToStr(CWSAcrylicPanel.GetBlurRadius));
end;

procedure BlurValueChanged;
begin
  CWSAcrylicPanel.SetBlurRadius(CWSBlurSlider.GetValue);
  CWSAcrylicPanel.InvalidateBackdrop;
  UpdateBlurValue;
end;

procedure ProfileTypicalClick;
begin
  SetStatus('Expander: Typical profile selected.');
end;

procedure ProfileCompactClick;
begin
  SetStatus('Expander: Compact profile selected.');
end;

procedure ProfileCompleteClick;
begin
  SetStatus('Expander: Complete profile selected.');
end;

procedure ExpanderExpanding;
begin
  SetStatus('Expander: content is expanding.');
end;

procedure ExpanderCollapsed;
begin
  SetStatus('Expander: content is collapsed.');
end;

procedure SettingsCardClick;
begin
  SetStatus('SettingsCard: card action activated.');
end;

procedure WifiChanged;
begin
  if CWSToggleWifi.GetIsOn then
    SetStatus('SettingsExpander: Wi-Fi is enabled.')
  else
    SetStatus('SettingsExpander: Wi-Fi is disabled.');
end;

procedure MeteredChanged;
begin
  if CWSToggleMetered.GetIsOn then
    SetStatus('SettingsExpander: metered connection is enabled.')
  else
    SetStatus('SettingsExpander: metered connection is disabled.');
end;

procedure ProxyClick;
begin
  SetStatus('SettingsExpander: proxy action activated.');
end;

procedure SettingsExpandedChanged;
begin
  if CWSSettingsExpander.GetIsExpanded then
    SetStatus('SettingsExpander expanded. Rows: ' + IntToStr(CWSSettingsExpander.GetItemCount) + ', expanded height: ' + FloatToStr(CWSSettingsExpander.GetExpandedHeight))
  else
    SetStatus('SettingsExpander collapsed. Rows: ' + IntToStr(CWSSettingsExpander.GetItemCount) + ', collapsed height: ' + FloatToStr(CWSSettingsExpander.GetCollapsedHeight));
end;

procedure ActionOneClick;
begin
  SetStatus('Horizontal StackPanel: first child received the click.');
end;

procedure ActionTwoClick;
begin
  SetStatus('Horizontal StackPanel: second child received the click.');
end;

procedure ActionThreeClick;
begin
  SetStatus('Horizontal StackPanel: third child received the click.');
end;

procedure ScrollToTopClick;
begin
  CWSScrollBox.SetScrollPosition(True, 0);
  SetStatus('ScrollBox: returned to the top.');
end;

procedure ScrollToBottomClick;
begin
  CWSScrollBox.SetScrollPosition(
    True, CWSScrollBox.GetScrollRange(True));
  SetStatus('ScrollBox: moved to the bottom of the content.');
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(1040, 720);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.SetXYFocusKeyboardNavigation(CWS_XY_FOCUS_AUTO);
  CWSForm.CreateForm(WizardForm.Handle);

  CreateLabel(CWSHeader, CWSForm.Handle, 36, 28, 590, 40, CWS_TEXTBLOCK_STYLE_TITLE_LARGE, 'Containers playground');
  CreateLabel(CWSSubtitle, CWSForm.Handle, 36, 82, 650, 24, CWS_TEXTBLOCK_STYLE_CAPTION, 'One test page for all seven CWStudioBridge container components.');

  CWSScrollTopButton := InitCWSButton;
  CWSScrollTopButton.CreateButton(CWSForm.Handle);
  CWSScrollTopButton.SetBounds(778, 42, 104, 36);
  CWSScrollTopButton.SetAnchors(CWS_ANCHOR_RIGHT or CWS_ANCHOR_TOP);
  CWSScrollTopButton.SetText('Scroll to top');
  CWSScrollTopButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);

  CWSScrollBottomButton := InitCWSButton;
  CWSScrollBottomButton.CreateButton(CWSForm.Handle);
  CWSScrollBottomButton.SetBounds(890, 42, 114, 36);
  CWSScrollBottomButton.SetAnchors(CWS_ANCHOR_RIGHT or CWS_ANCHOR_TOP);
  CWSScrollBottomButton.SetText('Scroll to bottom');
  CWSScrollBottomButton.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);

  { ScrollBox fills the area between the fixed header and footer. }
  CWSScrollBox := InitCWSScrollBox;
  CWSScrollBox.CreateScrollBox(CWSForm.Handle);
  CWSScrollBox.SetBounds(36, 112, 968, 530);
  CWSScrollBox.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP or CWS_ANCHOR_RIGHT or CWS_ANCHOR_BOTTOM);
  CWSScrollBox.SetPadding(8, 8, 8, 8);
  CWSScrollBox.SetScrollDirections(CWS_SCROLL_DIRECTIONS_VERTICAL);
  CWSScrollBox.SetShowScrollBars(True);
  CWSScrollBox.SetSmoothScrolling(True);
  CWSScrollBox.SetContentMaxWidth(920);
  CWSScrollBox.SetContentAlignment(CWS_SCROLL_CONTENT_STRETCH);
  CWSScrollBox.SetSurface(CWS_PANEL_SURFACE_CARD);
  CWSScrollBox.SetFillColor($FF202020);
  CWSScrollBox.SetBorderColor($FF454545);
  CWSScrollBox.SetCornerRadius(14);
  CWSScrollBox.SetBorderThickness(1);
  CWSScrollBox.SetClipChildren(True);
  CWSScrollBox.SetTabStop(True);
  CWSScrollBox.SetXYFocusKeyboardNavigation(CWS_XY_FOCUS_AUTO);

  { This vertical StackPanel is the ScrollBox content column. Align=Top makes
    it take the available content width; AutoSize updates its height when an
    Expander or SettingsExpander opens and closes. }
  CWSContentStack := InitCWSStackPanel;
  CWSContentStack.CreateStackPanel(CWSScrollBox.GetHandle);
  CWSContentStack.SetAlign(CWS_ALIGN_TOP);
  CWSContentStack.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP or CWS_ANCHOR_RIGHT);
  CWSContentStack.SetSize(920, 100);
  CWSContentStack.SetMinWidth(0);
  CWSContentStack.SetMaxWidth(0);
  CWSContentStack.SetOrientation(CWS_STACKPANEL_VERTICAL);
  CWSContentStack.SetSpacing(16);
  CWSContentStack.SetPadding(12, 12, 12, 12);
  CWSContentStack.SetHorizontalAlignment(CWS_STACKPANEL_HORIZONTAL_ALIGNMENT_STRETCH);
  CWSContentStack.SetAutoSize(True);

  { Panel + AcrylicPanel }
  CWSBackdrop := InitCWSPanel;
  CWSBackdrop.CreatePanel(CWSContentStack.GetHandle);
  CWSBackdrop.SetPosition(0, 0);
  CWSBackdrop.SetSize(896, 230);
  CWSBackdrop.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP or CWS_ANCHOR_RIGHT);
  CWSBackdrop.SetSurface(CWS_PANEL_SURFACE_NONE);
  CWSBackdrop.SetFillColor($FF26364A);
  CWSBackdrop.SetBorderColor($FF52657D);
  CWSBackdrop.SetCornerRadius(16);
  CWSBackdrop.SetBorderThickness(1);
  CWSBackdrop.SetCornerSmoothing(0.65);
  CWSBackdrop.SetPadding(18, 18, 18, 18);
  CWSBackdrop.SetClipChildren(True);
  CWSBackdrop.SetShadow(CWS_PANEL_SHADOW_FLYOUT);
  CWSBackdrop.SetXYFocusKeyboardNavigation(CWS_XY_FOCUS_AUTO);

  CWSBackdropTileOne := InitCWSPanel;
  CWSBackdropTileOne.CreatePanel(CWSBackdrop.GetHandle);
  CWSBackdropTileOne.SetBounds(30, 34, 250, 150);
  CWSBackdropTileOne.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP);
  CWSBackdropTileOne.SetSurface(CWS_PANEL_SURFACE_NONE);
  CWSBackdropTileOne.SetFillColor($FF3467A5);
  CWSBackdropTileOne.SetCornerRadius(10);

  CWSBackdropTileTwo := InitCWSPanel;
  CWSBackdropTileTwo.CreatePanel(CWSBackdrop.GetHandle);
  CWSBackdropTileTwo.SetBounds(322, 34, 250, 150);
  CWSBackdropTileTwo.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP);
  CWSBackdropTileTwo.SetSurface(CWS_PANEL_SURFACE_NONE);
  CWSBackdropTileTwo.SetFillColor($FFB66B32);
  CWSBackdropTileTwo.SetCornerRadius(10);

  CWSBackdropTileThree := InitCWSPanel;
  CWSBackdropTileThree.CreatePanel(CWSBackdrop.GetHandle);
  CWSBackdropTileThree.SetBounds(614, 34, 250, 150);
  CWSBackdropTileThree.SetAnchors(CWS_ANCHOR_RIGHT or CWS_ANCHOR_TOP);
  CWSBackdropTileThree.SetSurface(CWS_PANEL_SURFACE_NONE);
  CWSBackdropTileThree.SetFillColor($FF39785D);
  CWSBackdropTileThree.SetCornerRadius(10);

  CWSAcrylicPanel := InitCWSAcrylicPanel;
  CWSAcrylicPanel.CreateAcrylicPanel(CWSBackdrop.GetHandle);
  CWSAcrylicPanel.SetBounds(18, 18, 860, 194);
  CWSAcrylicPanel.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP or CWS_ANCHOR_RIGHT or CWS_ANCHOR_BOTTOM);
  CWSAcrylicPanel.SetBackdropSource(CWSBackdrop.GetHandle);
  CWSAcrylicPanel.SetBlurRadius(CWS_ACRYLIC_DEFAULT_BLUR_RADIUS);
  CWSAcrylicPanel.SetSurface(CWS_PANEL_SURFACE_NONE);
  CWSAcrylicPanel.SetFillColor($88304760);
  CWSAcrylicPanel.SetBorderColor($99FFFFFF);
  CWSAcrylicPanel.SetBorderThickness(1);
  CWSAcrylicPanel.SetCornerRadius(14);
  CWSAcrylicPanel.SetCornerSmoothing(0.65);
  CWSAcrylicPanel.SetShadow(CWS_PANEL_SHADOW_FLYOUT);
  CWSAcrylicPanel.SetClipChildren(True);
  CWSAcrylicPanel.SetXYFocusKeyboardNavigation(CWS_XY_FOCUS_AUTO);

  CreateLabel(CWSAcrylicTitle, CWSAcrylicPanel.GetHandle, 22, 16, 800, 32, CWS_TEXTBLOCK_STYLE_TITLE, 'AcrylicPanel over a Panel backdrop');
  CreateLabel(CWSAcrylicInfo, CWSAcrylicPanel.GetHandle, 22, 52, 800, 24, CWS_TEXTBLOCK_STYLE_BODY_LARGE, 'The blur is rendered from the parent Panel and can be changed live.');

  CWSBlurSlider := InitCWSSlider;
  CWSBlurSlider.CreateSlider(CWSAcrylicPanel.GetHandle);
  CWSBlurSlider.SetBounds(22, 100, 430, 48);
  CWSBlurSlider.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_BOTTOM);
  CWSBlurSlider.SetMinimum(0);
  CWSBlurSlider.SetMaximum(CWS_ACRYLIC_MAX_BLUR_RADIUS);
  CWSBlurSlider.SetValue(CWS_ACRYLIC_DEFAULT_BLUR_RADIUS);
  CWSBlurSlider.SetStepFrequency(5);
  CWSBlurSlider.SetHeader('Blur radius');

  CreateLabel(CWSBlurValue, CWSAcrylicPanel.GetHandle, 490, 112, 320, 28, CWS_TEXTBLOCK_STYLE_BODY, 'Blur radius: 30');
  CWSBlurValue.SetAnchors(CWS_ANCHOR_RIGHT or CWS_ANCHOR_BOTTOM);

  CWSAcrylicPanel.InvalidateBackdrop;

  { Expander - starts collapsed; click its header to reveal the buttons. }
  CWSExpander := InitCWSExpander;
  CWSExpander.CreateExpander(CWSContentStack.GetHandle);
  CWSExpander.SetPosition(0, 0);
  CWSExpander.SetSize(896, CWS_EXPANDER_HEADER_HEIGHT);
  CWSExpander.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP or CWS_ANCHOR_RIGHT);
  CWSExpander.SetMargins(0, 0, 0, 0);
  CWSExpander.SetPadding(12, 8, 12, 8);
  CWSExpander.SetHeader('Installation profile');
  CWSExpander.SetExpandDirection(CWS_EXPAND_DIRECTION_DOWN);
  CWSExpander.SetAnimations(True);
  CWSExpander.SetContentHeight(68);
  CWSExpander.SetHeaderFillColor($FF303030);
  CWSExpander.SetContentFillColor($FF252525);
  CWSExpander.SetBorderColor($FF454545);
  CWSExpander.SetTextColor($FFF3F3F3);

  CWSProfileTypical := InitCWSButton;
  CWSProfileTypical.CreateButton(CWSExpander.GetHandle);
  CWSProfileTypical.SetBounds(16, 16, 180, 36);
  CWSProfileTypical.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP);
  CWSProfileTypical.SetText('Typical');
  CWSProfileTypical.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);

  CWSProfileCompact := InitCWSButton;
  CWSProfileCompact.CreateButton(CWSExpander.GetHandle);
  CWSProfileCompact.SetBounds(212, 16, 180, 36);
  CWSProfileCompact.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP);
  CWSProfileCompact.SetText('Compact');
  CWSProfileCompact.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);

  CWSProfileComplete := InitCWSButton;
  CWSProfileComplete.CreateButton(CWSExpander.GetHandle);
  CWSProfileComplete.SetBounds(408, 16, 180, 36);
  CWSProfileComplete.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP);
  CWSProfileComplete.SetText('Complete');
  CWSProfileComplete.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);

  CWSExpander.SetIsExpanded(False);

  { SettingsCard - clickable card with an action chevron. }
  CWSSettingsCard := InitCWSSettingsCard;
  CWSSettingsCard.CreateSettingsCard(CWSContentStack.GetHandle);
  CWSSettingsCard.SetPosition(0, 0);
  CWSSettingsCard.SetSize(896, 76);
  CWSSettingsCard.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP or CWS_ANCHOR_RIGHT);
  CWSSettingsCard.SetHeader('Default applications');
  CWSSettingsCard.SetDescription('Choose which applications open supported file types.');
  CWSSettingsCard.SetIconGlyph(#$E8D7);
  CWSSettingsCard.SetContentAlignment(CWS_SETTINGS_CONTENT_RIGHT);
  CWSSettingsCard.SetIsClickEnabled(True);
  CWSSettingsCard.SetActionIconVisible(True);
  CWSSettingsCard.SetTabStop(True);
  CWSSettingsCard.SetAutoSize(True);
  CWSSettingsCard.SetTextColor($FFF3F3F3);
  CWSSettingsCard.SetSize(896, CWSSettingsCard.GetDesiredHeight);

  { SettingsExpander - rows stay hidden until its header is activated. }
  CWSSettingsExpander := InitCWSSettingsExpander;
  CWSSettingsExpander.CreateSettingsExpander(CWSContentStack.GetHandle);
  CWSSettingsExpander.SetPosition(0, 0);
  CWSSettingsExpander.SetSize(896, 72);
  CWSSettingsExpander.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP or CWS_ANCHOR_RIGHT);
  CWSSettingsExpander.SetHeader('Network & internet');
  CWSSettingsExpander.SetDescription('Manage wireless, data usage and proxy settings.');
  CWSSettingsExpander.SetIconGlyph(#$E774);
  CWSSettingsExpander.SetAnimations(True);
  CWSSettingsExpander.SetTextColor($FFF3F3F3);
  CWSSettingsExpander.SetCanFocus(True);
  CWSSettingsExpander.SetTabStop(True);

  CWSWifiRow := CWSSettingsExpander.AddItem('Wi-Fi', 'Connect to available wireless networks.');
  CWSToggleWifi := InitCWSToggleSwitch;
  CWSToggleWifi.CreateToggleSwitch(CWSWifiRow);
  CWSToggleWifi.SetBounds(0, 0, 148, 32);
  CWSToggleWifi.SetAnchors(CWS_ANCHOR_RIGHT or CWS_ANCHOR_TOP);
  CWSToggleWifi.SetText('Wi-Fi');
  CWSToggleWifi.SetIsOn(True);

  CWSMeteredRow := CWSSettingsExpander.AddItem('Metered connection', 'Reduce background data usage.');
  CWSToggleMetered := InitCWSToggleSwitch;
  CWSToggleMetered.CreateToggleSwitch(CWSMeteredRow);
  CWSToggleMetered.SetBounds(0, 0, 148, 32);
  CWSToggleMetered.SetAnchors(CWS_ANCHOR_RIGHT or CWS_ANCHOR_TOP);
  CWSToggleMetered.SetText('Limit data');
  CWSToggleMetered.SetIsOn(False);

  CWSProxyRow := CWSSettingsExpander.AddItem('Proxy', 'Configure a proxy server for this device.');
  CWSProxyButton := InitCWSButton;
  CWSProxyButton.CreateButton(CWSProxyRow);
  CWSProxyButton.SetBounds(0, 0, 112, 32);
  CWSProxyButton.SetAnchors(CWS_ANCHOR_RIGHT or CWS_ANCHOR_TOP);
  CWSProxyButton.SetText('Edit');
  CWSProxyButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);

  CWSSettingsExpander.SetIsExpanded(False);

  { Horizontal StackPanel - fixed horizontal layout, no reflow toggle. 
    The vertical content StackPanel above demonstrates vertical orientation. }
  CreateLabel(CWSActionStackHeader, CWSContentStack.GetHandle, 0, 0, 500, 28, CWS_TEXTBLOCK_STYLE_BODY_STRONG, 'StackPanel - Horizontal');

  CWSActionStack := InitCWSStackPanel;
  CWSActionStack.CreateStackPanel(CWSContentStack.GetHandle);
  CWSActionStack.SetAlign(CWS_ALIGN_TOP);
  CWSActionStack.SetBounds(0, 0, 896, 60);
  CWSActionStack.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP or CWS_ANCHOR_RIGHT);
  CWSActionStack.SetOrientation(CWS_STACKPANEL_HORIZONTAL);
  CWSActionStack.SetSpacing(12);
  CWSActionStack.SetPadding(12, 12, 12, 12);
  CWSActionStack.SetAutoSize(False);
  CWSActionStack.SetHorizontalAlignment(CWS_STACKPANEL_HORIZONTAL_ALIGNMENT_STRETCH);

  CWSActionOne := InitCWSButton;
  CWSActionOne.CreateButton(CWSActionStack.GetHandle);
  CWSActionOne.SetBounds(0, 0, 180, 36);
  CWSActionOne.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP);
  CWSActionOne.SetText('First action');
  CWSActionOne.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);

  CWSActionTwo := InitCWSButton;
  CWSActionTwo.CreateButton(CWSActionStack.GetHandle);
  CWSActionTwo.SetBounds(0, 0, 180, 36);
  CWSActionTwo.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP);
  CWSActionTwo.SetText('Second action');
  CWSActionTwo.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);

  CWSActionThree := InitCWSButton;
  CWSActionThree.CreateButton(CWSActionStack.GetHandle);
  CWSActionThree.SetBounds(0, 0, 180, 36);
  CWSActionThree.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_TOP);
  CWSActionThree.SetText('Third action');
  CWSActionThree.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);

  { Footer status is outside the ScrollBox and remains at the bottom. }
  CWSStatus := InitCWSTextBlock;
  CWSStatus.CreateTextBlock(CWSForm.Handle);
  CWSStatus.SetBounds(36, 668, 968, 24);
  CWSStatus.SetAnchors(CWS_ANCHOR_LEFT or CWS_ANCHOR_RIGHT or CWS_ANCHOR_BOTTOM);
  CWSStatus.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSStatus.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSStatus.SetText('Ready. Expand a section or use the ScrollBox controls.');

  { Event handlers are attached after initial control values are set. }
  CWSScrollTopButton.SetOnClick(CreateCallback(@ScrollToTopClick));
  CWSScrollBottomButton.SetOnClick(CreateCallback(@ScrollToBottomClick));
  CWSBlurSlider.SetOnChange(CreateCallback(@BlurValueChanged));
  CWSProfileTypical.SetOnClick(CreateCallback(@ProfileTypicalClick));
  CWSProfileCompact.SetOnClick(CreateCallback(@ProfileCompactClick));
  CWSProfileComplete.SetOnClick(CreateCallback(@ProfileCompleteClick));
  CWSExpander.SetOnExpanding(CreateCallback(@ExpanderExpanding));
  CWSExpander.SetOnCollapsed(CreateCallback(@ExpanderCollapsed));
  CWSSettingsCard.SetOnClick(CreateCallback(@SettingsCardClick));
  CWSToggleWifi.SetOnChange(CreateCallback(@WifiChanged));
  CWSToggleMetered.SetOnChange(CreateCallback(@MeteredChanged));
  CWSProxyButton.SetOnClick(CreateCallback(@ProxyClick));
  CWSSettingsExpander.SetOnExpandedChanged(CreateCallback(@SettingsExpandedChanged));
  CWSActionOne.SetOnClick(CreateCallback(@ActionOneClick));
  CWSActionTwo.SetOnClick(CreateCallback(@ActionTwoClick));
  CWSActionThree.SetOnClick(CreateCallback(@ActionThreeClick));

  CWSScrollBox.SetScrollPosition(True, 0);
  UpdateBlurValue;
  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
