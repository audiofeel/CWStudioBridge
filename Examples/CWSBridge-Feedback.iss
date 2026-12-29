
[Setup]
AppName=CWSBridge-Feedback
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
  CWSInfoBarInfo: ICWSInfoBar;
  CWSInfoBarSuccess: ICWSInfoBar;
  CWSInfoBarWarning: ICWSInfoBar;
  CWSInfoBarError: ICWSInfoBar;
  CWSBadgeDot: ICWSInfoBadge;
  CWSBadgeIcon: ICWSInfoBadge;
  CWSBadgeValue: ICWSInfoBadge;
  CWSBadgeOverflow: ICWSInfoBadge;
  CWSBadgeSuccess: ICWSInfoBadge;
  CWSBadgeCustom: ICWSInfoBadge;
  CWSFeedbackTitle: ICWSTextBlock;
  CWSFeedbackInfo: ICWSTextBlock;
  CWSBadgeLabelDot: ICWSTextBlock;
  CWSBadgeLabelIcon: ICWSTextBlock;
  CWSBadgeLabelValue: ICWSTextBlock;
  CWSBadgeLabelOverflow: ICWSTextBlock;
  CWSBadgeLabelSuccess: ICWSTextBlock;
  CWSBadgeLabelCustom: ICWSTextBlock;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure InfoBarInfoClosed;
begin
  CWSFeedbackInfo.SetText('Informational bar closed.');
end;

procedure InfoBarSuccessClosed;
begin
  CWSFeedbackInfo.SetText('Success bar closed.');
end;

procedure InfoBarWarningClosed;
begin
  CWSFeedbackInfo.SetText('Warning bar closed.');
end;

procedure InfoBarErrorClosed;
begin
  CWSFeedbackInfo.SetText('Error bar closed.');
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(760, 500);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_LIGHT);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA_ALT);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSFeedbackTitle := InitCWSTextBlock;
  CWSFeedbackTitle.CreateTextBlock(CWSForm.Handle);
  CWSFeedbackTitle.SetPosition(50, 35);
  CWSFeedbackTitle.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSFeedbackTitle.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSFeedbackTitle.SetText('Feedback controls');

  CWSInfoBarInfo := InitCWSInfoBar;
  CWSInfoBarInfo.CreateInfoBar(CWSForm.Handle);
  CWSInfoBarInfo.SetBounds(50, 95, 660, 50);
  CWSInfoBarInfo.SetTitle('Information');
  CWSInfoBarInfo.SetMessage('A new version is available.');
  CWSInfoBarInfo.SetSeverity(CWS_INFOBAR_SEVERITY_INFORMATIONAL);
  CWSInfoBarInfo.SetOnClosed(CreateCallback(@InfoBarInfoClosed));

  CWSInfoBarSuccess := InitCWSInfoBar;
  CWSInfoBarSuccess.CreateInfoBar(CWSForm.Handle);
  CWSInfoBarSuccess.SetBounds(50, 165, 660, 50);
  CWSInfoBarSuccess.SetTitle('Installation complete');
  CWSInfoBarSuccess.SetMessage('All selected components were installed.');
  CWSInfoBarSuccess.SetSeverity(CWS_INFOBAR_SEVERITY_SUCCESS);
  CWSInfoBarSuccess.SetOnClosed(CreateCallback(@InfoBarSuccessClosed));

  CWSInfoBarWarning := InitCWSInfoBar;
  CWSInfoBarWarning.CreateInfoBar(CWSForm.Handle);
  CWSInfoBarWarning.SetBounds(50, 235, 660, 50);
  CWSInfoBarWarning.SetTitle('Restart required');
  CWSInfoBarWarning.SetMessage('Some changes require a restart.');
  CWSInfoBarWarning.SetSeverity(CWS_INFOBAR_SEVERITY_WARNING);
  CWSInfoBarWarning.SetOnClosed(CreateCallback(@InfoBarWarningClosed));

  CWSInfoBarError := InitCWSInfoBar;
  CWSInfoBarError.CreateInfoBar(CWSForm.Handle);
  CWSInfoBarError.SetBounds(50, 305, 660, 50);
  CWSInfoBarError.SetTitle('Connection failed');
  CWSInfoBarError.SetMessage('The update server could not be reached.');
  CWSInfoBarError.SetSeverity(CWS_INFOBAR_SEVERITY_ERROR);
  CWSInfoBarError.SetOnClosed(CreateCallback(@InfoBarErrorClosed));

  CWSFeedbackInfo := InitCWSTextBlock;
  CWSFeedbackInfo.CreateTextBlock(CWSForm.Handle);
  CWSFeedbackInfo.SetPosition(50, 390);
  CWSFeedbackInfo.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSFeedbackInfo.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSFeedbackInfo.SetText('Click the close button on any InfoBar to test OnClosed.');

  CWSBadgeLabelDot := InitCWSTextBlock;
  CWSBadgeLabelDot.CreateTextBlock(CWSForm.Handle);
  CWSBadgeLabelDot.SetPosition(50, 430);
  CWSBadgeLabelDot.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSBadgeLabelDot.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSBadgeLabelDot.SetText('Dot');

  CWSBadgeLabelIcon := InitCWSTextBlock;
  CWSBadgeLabelIcon.CreateTextBlock(CWSForm.Handle);
  CWSBadgeLabelIcon.SetPosition(155, 430);
  CWSBadgeLabelIcon.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSBadgeLabelIcon.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSBadgeLabelIcon.SetText('Style icon');

  CWSBadgeLabelValue := InitCWSTextBlock;
  CWSBadgeLabelValue.CreateTextBlock(CWSForm.Handle);
  CWSBadgeLabelValue.SetPosition(260, 430);
  CWSBadgeLabelValue.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSBadgeLabelValue.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSBadgeLabelValue.SetText('Value');

  CWSBadgeLabelOverflow := InitCWSTextBlock;
  CWSBadgeLabelOverflow.CreateTextBlock(CWSForm.Handle);
  CWSBadgeLabelOverflow.SetPosition(365, 430);
  CWSBadgeLabelOverflow.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSBadgeLabelOverflow.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSBadgeLabelOverflow.SetText('9+ overflow');

  CWSBadgeLabelSuccess := InitCWSTextBlock;
  CWSBadgeLabelSuccess.CreateTextBlock(CWSForm.Handle);
  CWSBadgeLabelSuccess.SetPosition(470, 430);
  CWSBadgeLabelSuccess.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSBadgeLabelSuccess.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSBadgeLabelSuccess.SetText('Success');

  CWSBadgeLabelCustom := InitCWSTextBlock;
  CWSBadgeLabelCustom.CreateTextBlock(CWSForm.Handle);
  CWSBadgeLabelCustom.SetPosition(575, 430);
  CWSBadgeLabelCustom.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSBadgeLabelCustom.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSBadgeLabelCustom.SetText('Custom');

  CWSBadgeDot := InitCWSInfoBadge;
  CWSBadgeDot.CreateInfoBadge(CWSForm.Handle);
  CWSBadgeDot.SetPosition(56, 455);
  CWSBadgeDot.SetValue(CWS_INFOBADGE_VALUE_DOT);
  CWSBadgeDot.SetStyle(CWS_INFOBADGE_STYLE_INFORMATIONAL);

  CWSBadgeIcon := InitCWSInfoBadge;
  CWSBadgeIcon.CreateInfoBadge(CWSForm.Handle);
  CWSBadgeIcon.SetPosition(161, 455);
  CWSBadgeIcon.SetStyle(CWS_INFOBADGE_STYLE_ATTENTION);
  CWSBadgeIcon.SetShowStyleIcon(True);

  CWSBadgeValue := InitCWSInfoBadge;
  CWSBadgeValue.CreateInfoBadge(CWSForm.Handle);
  CWSBadgeValue.SetPosition(266, 455);
  CWSBadgeValue.SetValue(5);

  CWSBadgeOverflow := InitCWSInfoBadge;
  CWSBadgeOverflow.CreateInfoBadge(CWSForm.Handle);
  CWSBadgeOverflow.SetPosition(371, 455);
  CWSBadgeOverflow.SetStyle(CWS_INFOBADGE_STYLE_CAUTION);
  CWSBadgeOverflow.SetValue(12);
  CWSBadgeOverflow.SetMaxValue(9);

  CWSBadgeSuccess := InitCWSInfoBadge;
  CWSBadgeSuccess.CreateInfoBadge(CWSForm.Handle);
  CWSBadgeSuccess.SetPosition(476, 455);
  CWSBadgeSuccess.SetStyle(CWS_INFOBADGE_STYLE_SUCCESS);
  CWSBadgeSuccess.SetShowStyleIcon(True);

  CWSBadgeCustom := InitCWSInfoBadge;
  CWSBadgeCustom.CreateInfoBadge(CWSForm.Handle);
  CWSBadgeCustom.SetPosition(581, 455);
  CWSBadgeCustom.SetValue(3);
  CWSBadgeCustom.SetFillColor($FF7F3FBF);
  CWSBadgeCustom.SetForegroundColor($FFFFFFFF);
  CWSBadgeCustom.SetCornerRadius(3);

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
