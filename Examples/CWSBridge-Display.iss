
[Setup]
AppName=CWSBridge-Display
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
  CWSTextTitle: ICWSTextBlock;
  CWSTextBody: ICWSTextBlock;
  CWSTextTrimmed: ICWSTextBlock;
  CWSTextCaption: ICWSTextBlock;
  CWSRatingControl: ICWSRatingControl;
  CWSPersonAda: ICWSPersonPicture;
  CWSPersonGrace: ICWSPersonPicture;
  CWSPersonGroup: ICWSPersonPicture;
  CWSPersonAdaLabel: ICWSTextBlock;
  CWSPersonGraceLabel: ICWSTextBlock;
  CWSPersonGroupLabel: ICWSTextBlock;
  CWSToolTipHintLabel: ICWSTextBlock;
  CWSToolTip: ICWSToolTip;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure RatingChanged;
begin
  if CWSRatingControl.GetValue < 0 then
    CWSRatingControl.SetCaption('Your rating: not rated')
  else
    CWSRatingControl.SetCaption('Your rating: ' + FloatToStr(CWSRatingControl.GetValue) + ' / 5');
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(580, 725);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSTextTitle := InitCWSTextBlock;
  CWSTextTitle.CreateTextBlock(CWSForm.Handle);
  CWSTextTitle.SetPosition(95, 115);
  CWSTextTitle.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE_LARGE);
  CWSTextTitle.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSTextTitle.SetText('Display controls');

  CWSTextBody := InitCWSTextBlock;
  CWSTextBody.CreateTextBlock(CWSForm.Handle);
  CWSTextBody.SetBounds(95, 185, 390, 105);
  CWSTextBody.SetStyle(CWS_TEXTBLOCK_STYLE_BODY_LARGE);
  CWSTextBody.SetMaxLines(4);
  CWSTextBody.SetText('TextBlock uses the WinUI type ramp and supports automatic wrapping. ' +
    'The control measures its text and adjusts its height while preserving ' + 'the assigned width.');

  CWSTextTrimmed := InitCWSTextBlock;
  CWSTextTrimmed.CreateTextBlock(CWSForm.Handle);
  CWSTextTrimmed.SetBounds(95, 325, 390, 34);
  CWSTextTrimmed.SetAutoSize(False);
  CWSTextTrimmed.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSTextTrimmed.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSTextTrimmed.SetTextTrimming(CWS_TEXTBLOCK_TRIMMING_WORD_ELLIPSIS);
  CWSTextTrimmed.SetMaxLines(1);
  CWSTextTrimmed.SetText('This long line does not fit into the available width and ends with an ellipsis.');

  CWSTextCaption := InitCWSTextBlock;
  CWSTextCaption.CreateTextBlock(CWSForm.Handle);
  CWSTextCaption.SetPosition(95, 395);
  CWSTextCaption.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSTextCaption.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  CWSTextCaption.SetText('Caption style with secondary foreground.');

  CWSRatingControl := InitCWSRatingControl;
  CWSRatingControl.CreateRatingControl(CWSForm.Handle);
  CWSRatingControl.SetPosition(95, 465);
  CWSRatingControl.SetMaxRating(5);
  CWSRatingControl.SetHalfRating(True);
  CWSRatingControl.SetIsClearEnabled(True);
  CWSRatingControl.SetValue(3.5);
  CWSRatingControl.SetCaption('Your rating: 3.5 / 5');
  CWSRatingControl.SetOnValueChanged(CreateCallback(@RatingChanged));

  CWSPersonAda := InitCWSPersonPicture;
  CWSPersonAda.CreatePersonPicture(CWSForm.Handle);
  CWSPersonAda.SetBounds(115, 545, 80, 80);
  CWSPersonAda.SetDisplayName('Ada Lovelace');
  CWSPersonAda.SetBadgeNumber(3);

  CWSPersonGrace := InitCWSPersonPicture;
  CWSPersonGrace.CreatePersonPicture(CWSForm.Handle);
  CWSPersonGrace.SetBounds(250, 545, 80, 80);
  CWSPersonGrace.SetInitials('GH');
  CWSPersonGrace.SetShape(CWS_PERSON_PICTURE_SHAPE_ROUNDEDRECT);
  CWSPersonGrace.SetCornerRadius(18);
  CWSPersonGrace.SetBadgeGlyph(#$E8BD);

  CWSPersonGroup := InitCWSPersonPicture;
  CWSPersonGroup.CreatePersonPicture(CWSForm.Handle);
  CWSPersonGroup.SetBounds(385, 545, 80, 80);
  CWSPersonGroup.SetIsGroup(True);
  CWSPersonGroup.SetBadgeNumber(12);

  CWSPersonAdaLabel := InitCWSTextBlock;
  CWSPersonAdaLabel.CreateTextBlock(CWSForm.Handle);
  CWSPersonAdaLabel.SetPosition(105, 635);
  CWSPersonAdaLabel.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSPersonAdaLabel.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  CWSPersonAdaLabel.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSPersonAdaLabel.SetText('Display name');

  CWSPersonGraceLabel := InitCWSTextBlock;
  CWSPersonGraceLabel.CreateTextBlock(CWSForm.Handle);
  CWSPersonGraceLabel.SetPosition(240, 635);
  CWSPersonGraceLabel.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSPersonGraceLabel.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  CWSPersonGraceLabel.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSPersonGraceLabel.SetText('Custom initials');

  CWSPersonGroupLabel := InitCWSTextBlock;
  CWSPersonGroupLabel.CreateTextBlock(CWSForm.Handle);
  CWSPersonGroupLabel.SetPosition(375, 635);
  CWSPersonGroupLabel.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSPersonGroupLabel.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  CWSPersonGroupLabel.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSPersonGroupLabel.SetText('Group picture');

  CWSToolTipHintLabel := InitCWSTextBlock;
  CWSToolTipHintLabel.CreateTextBlock(CWSForm.Handle);
  CWSToolTipHintLabel.SetPosition(95, 510);
  CWSToolTipHintLabel.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSToolTipHintLabel.SetForeground(CWS_TEXTBLOCK_FOREGROUND_SECONDARY);
  CWSToolTipHintLabel.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSToolTipHintLabel.SetText('Hover over the rating stars and wait 600 ms to see the ToolTip.');

  CWSToolTip := InitCWSToolTip;
  CWSToolTip.CreateToolTip(CWSForm.Handle);
  CWSToolTip.SetEnabled(True);
  CWSToolTip.SetInitialDelay(600);
  CWSToolTip.SetShowDuration(5000);
  CWSToolTip.SetPlacement(CWS_TOOLTIP_PLACEMENT_TOP);
  CWSToolTip.SetMaxWidth(300);
  CWSToolTip.SetAcrylic(True);
  CWSToolTip.SetControlHint(CWSForm.Handle, 'WinUI ToolTip: hints on child controls inherit from their nearest parent.');

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
