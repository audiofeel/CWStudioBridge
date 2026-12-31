[Setup]
AppName=CWSBridge-Display
AppVersion=1.0.0
CreateAppDir=no
SetupIconFile=Files\setup.ico
SetupArchitecture=x64
Compression=zip

[Files]
Source: "Modules\CWStudioBridge_x64.dll"; DestName: "CWStudioBridge.dll"; Flags: dontcopy
Source: "Files\setup.ico"; Flags: dontcopy

[Code]
#include "Modules\CWStudioBridgeHandle.iss"

const
  { TFontWeight.Semibold in RAD Studio 13.2 Florence. }
  CWS_DISPLAY_DEMO_FONT_WEIGHT_SEMIBOLD = 6;

var
  CWSForm: ICWSForm;

  { Four cards. Panels are also used as tooltip targets because ICWSPanel
    exposes the underlying FMX control through GetHandle. }
  CWSPersonPanel: ICWSPanel;
  CWSRatingPanel: ICWSPanel;
  CWSTextPanel: ICWSPanel;
  CWSToolTipPanel: ICWSPanel;

  { PersonPicture }
  CWSPersonMain: ICWSPersonPicture;
  CWSPersonCustom: ICWSPersonPicture;
  CWSPersonGroup: ICWSPersonPicture;
  CWSPersonContact: ICWSPersonPicture;
  CWSPersonStatus: ICWSTextBlock;
  CWSPersonShapeCircleButton: ICWSButton;
  CWSPersonShapeRoundButton: ICWSButton;
  CWSPersonShapeSquareButton: ICWSButton;
  CWSPersonGroupButton: ICWSButton;
  CWSPersonLoadPhotoButton: ICWSButton;
  CWSPersonClearPhotoButton: ICWSButton;
  CWSPersonLoadBadgeButton: ICWSButton;
  CWSPersonBadgeNumberButton: ICWSButton;
  CWSPersonBadgeGlyphButton: ICWSButton;
  CWSPersonClearBadgeButton: ICWSButton;
  CWSPersonGroupMode: Boolean;

  { RatingControl }
  CWSRating: ICWSRatingControl;
  CWSRatingPlaceholder: ICWSRatingControl;
  CWSRatingStatus: ICWSTextBlock;
  CWSRatingSetButton: ICWSButton;
  CWSRatingClearButton: ICWSButton;
  CWSRatingHalfButton: ICWSButton;
  CWSRatingReadOnlyButton: ICWSButton;
  CWSRatingMaxButton: ICWSButton;
  CWSRatingColorButton: ICWSButton;
  CWSRatingClearEnabledButton: ICWSButton;
  CWSRatingHalfEnabled: Boolean;
  CWSRatingReadOnly: Boolean;
  CWSRatingClearEnabled: Boolean;
  CWSRatingMax: Integer;
  CWSRatingCustomColor: Boolean;

  { TextBlock - retain an interface reference for every created wrapper. }
  CWSPageHeading: ICWSTextBlock;
  CWSPageDescription: ICWSTextBlock;
  CWSPersonTitle: ICWSTextBlock;
  CWSPersonDescription: ICWSTextBlock;
  CWSPersonPhotoLabel: ICWSTextBlock;
  CWSPersonInitialsLabel: ICWSTextBlock;
  CWSPersonGroupLabel: ICWSTextBlock;
  CWSPersonContactLabel: ICWSTextBlock;
  CWSRatingTitle: ICWSTextBlock;
  CWSRatingDescription: ICWSTextBlock;
  CWSTextTitle: ICWSTextBlock;
  CWSTextDescription: ICWSTextBlock;
  CWSTextDisplay: ICWSTextBlock;
  CWSTextBodySample: ICWSTextBlock;
  CWSTextCaptionSample: ICWSTextBlock;
  CWSTextLong: ICWSTextBlock;
  CWSTextStatus: ICWSTextBlock;
  CWSToolTipTitle: ICWSTextBlock;
  CWSToolTipDescription: ICWSTextBlock;
  CWSToolTipPlacementLabel: ICWSTextBlock;
  CWSToolTipDurationLabel: ICWSTextBlock;

  CWSTextWrapButton: ICWSButton;
  CWSTextLinesButton: ICWSButton;
  CWSTextTrimButton: ICWSButton;
  CWSTextColorButton: ICWSButton;
  CWSTextWrapEnabled: Boolean;
  CWSTextLimitedLines: Boolean;
  CWSTextTrimMode: Integer;
  CWSTextAccentEnabled: Boolean;

  { ToolTip }
  CWSToolTip: ICWSToolTip;
  CWSToolTipStatus: ICWSTextBlock;
  CWSToolTipEnabledButton: ICWSButton;
  CWSToolTipAcrylicButton: ICWSButton;
  CWSToolTipShowButton: ICWSButton;
  CWSToolTipHideButton: ICWSButton;
  CWSToolTipTopButton: ICWSButton;
  CWSToolTipBottomButton: ICWSButton;
  CWSToolTipLeftButton: ICWSButton;
  CWSToolTipRightButton: ICWSButton;
  CWSToolTipSystemDurationButton: ICWSButton;
  CWSToolTipThreeSecondsButton: ICWSButton;
  CWSToolTipUntilLeaveButton: ICWSButton;
  CWSToolTipEnabled: Boolean;
  CWSToolTipAcrylic: Boolean;
  CWSToolTipPlacement: Integer;
  CWSToolTipPlacementName: String;
  CWSToolTipDurationName: String;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure AddPanel(var APanel: ICWSPanel; AParent: NativeInt; X, Y, AWidth, AHeight: Integer);
begin
  APanel := InitCWSPanel;
  APanel.CreatePanel(AParent);
  APanel.SetBounds(X, Y, AWidth, AHeight);
  APanel.SetCornerRadius(12);
  APanel.SetCornerSmoothing(0.6);
  APanel.SetBorderThickness(1);
end;

procedure AddTextBlock(var AText: ICWSTextBlock; AParent: NativeInt; const AValue: String; X, Y, AWidth, AHeight: Integer; AStyle, AForeground: Integer; AWrap: Boolean);
begin
  AText := InitCWSTextBlock;
  AText.CreateTextBlock(AParent);
  AText.SetAutoSize(False);
  AText.SetBounds(X, Y, AWidth, AHeight);
  AText.SetStyle(AStyle);
  AText.SetForeground(AForeground);
  if AWrap then
    AText.SetTextWrapping(CWS_TEXTBLOCK_WRAP)
  else
    AText.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  AText.SetText(AValue);
end;

procedure AddButton(var AButton: ICWSButton; AParent: NativeInt; const AText: String; X, Y, AWidth, AHeight: Integer; ACallback: NativeInt);
begin
  AButton := InitCWSButton;
  AButton.CreateButton(AParent);
  AButton.SetAutoSize(False);
  AButton.SetBounds(X, Y, AWidth, AHeight);
  AButton.SetText(AText);
  AButton.SetButtonStyle(CWS_BUTTON_STYLE_SUBTLE);
  AButton.SetOnClick(ACallback);
end;

function YesNo(AValue: Boolean): String;
begin
  if AValue then
    Result := 'On'
  else
    Result := 'Off';
end;

{ PersonPicture }
function PersonKindName(AKind: Integer): String;
begin
  case AKind of
    CWS_PERSON_PICTURE_KIND_PHOTO: Result := 'Photo';
    CWS_PERSON_PICTURE_KIND_INITIALS: Result := 'Initials';
    CWS_PERSON_PICTURE_KIND_CONTACT_GLYPH: Result := 'Contact glyph';
    CWS_PERSON_PICTURE_KIND_GROUP: Result := 'Group';
  else
    Result := 'Unknown';
  end;
end;

procedure UpdatePersonStatus;
begin
  CWSPersonStatus.SetText(
    'Main: ' + PersonKindName(CWSPersonMain.GetKind) + ' / ' + CWSPersonMain.GetActualInitials + '  |  Custom badge: ' + CWSPersonCustom.GetBadgeDisplayText + ' (present: ' + YesNo(CWSPersonCustom.GetHasBadge) + ')' + '  |  Group: ' + PersonKindName(CWSPersonGroup.GetKind));
end;

procedure PersonLoadPhotoClick;
var
  FileName: String;
begin
  FileName := '';
  if GetOpenFileName('Choose a profile picture', FileName, '', 'Image files (*.png;*.jpg;*.jpeg;*.bmp)|*.png;*.jpg;*.jpeg;*.bmp|All files (*.*)|*.*', 'jpg') then
  begin
    CWSPersonMain.SetProfilePictureFile(FileName);
    UpdatePersonStatus;
  end;
end;

procedure PersonClearPhotoClick;
begin
  CWSPersonMain.SetProfilePictureFile('');
  UpdatePersonStatus;
end;

procedure PersonLoadBadgeImageClick;
var
  FileName: String;
begin
  FileName := '';
  if GetOpenFileName('Choose a badge image', FileName, '', 'Image files (*.png;*.jpg;*.jpeg;*.bmp)|*.png;*.jpg;*.jpeg;*.bmp|All files (*.*)|*.*', 'png') then
  begin
    CWSPersonCustom.SetBadgeNumber(0);
    CWSPersonCustom.SetBadgeGlyph('');
    CWSPersonCustom.SetBadgeImageFile(FileName);
    UpdatePersonStatus;
  end;
end;

procedure PersonBadgeNumberClick;
begin
  CWSPersonCustom.SetBadgeImageFile('');
  CWSPersonCustom.SetBadgeGlyph('');
  CWSPersonCustom.SetBadgeNumber(12);
  UpdatePersonStatus;
end;

procedure PersonBadgeGlyphClick;
begin
  CWSPersonCustom.SetBadgeImageFile('');
  CWSPersonCustom.SetBadgeNumber(0);
  CWSPersonCustom.SetBadgeGlyph(#$E8BD);
  UpdatePersonStatus;
end;

procedure PersonClearBadgeClick;
begin
  CWSPersonCustom.SetBadgeImageFile('');
  CWSPersonCustom.SetBadgeNumber(0);
  CWSPersonCustom.SetBadgeGlyph('');
  UpdatePersonStatus;
end;

procedure PersonShapeCircleClick;
begin
  CWSPersonCustom.SetShape(CWS_PERSON_PICTURE_SHAPE_CIRCLE);
end;

procedure PersonShapeRoundClick;
begin
  CWSPersonCustom.SetShape(CWS_PERSON_PICTURE_SHAPE_ROUNDEDRECT);
  CWSPersonCustom.SetCornerRadius(16);
end;

procedure PersonShapeSquareClick;
begin
  CWSPersonCustom.SetShape(CWS_PERSON_PICTURE_SHAPE_SQUARE);
end;

procedure PersonGroupToggleClick;
begin
  CWSPersonGroupMode := not CWSPersonGroupMode;
  CWSPersonGroup.SetIsGroup(CWSPersonGroupMode);
  if CWSPersonGroupMode then
    CWSPersonGroupButton.SetText('Group: On')
  else
    CWSPersonGroupButton.SetText('Group: Off');
  UpdatePersonStatus;
end;

{ RatingControl }
procedure UpdateRatingStatus;
var
  ValueText: String;
begin
  if CWSRating.GetValue = CWS_RATING_NONE then
    ValueText := 'not set'
  else
    ValueText := FloatToStr(CWSRating.GetValue);

  CWSRatingStatus.SetText('Value: ' + ValueText + ' / ' + IntToStr(CWSRatingMax) + '  |  Half stars: ' + YesNo(CWSRatingHalfEnabled) + '  |  Read-only: ' + YesNo(CWSRatingReadOnly) + '  |  Clear on click: ' + YesNo(CWSRatingClearEnabled));
end;

procedure RatingValueChanged;
begin
  UpdateRatingStatus;
end;

procedure RatingSetClick;
begin
  CWSRating.SetValue(4.5);
  UpdateRatingStatus;
end;

procedure RatingClearClick;
begin
  CWSRating.SetValue(CWS_RATING_NONE);
  UpdateRatingStatus;
end;

procedure RatingHalfClick;
begin
  CWSRatingHalfEnabled := not CWSRatingHalfEnabled;
  CWSRating.SetHalfRating(CWSRatingHalfEnabled);
  if CWSRatingHalfEnabled then
    CWSRatingHalfButton.SetText('Half stars: On')
  else
    CWSRatingHalfButton.SetText('Half stars: Off');
  UpdateRatingStatus;
end;

procedure RatingReadOnlyClick;
begin
  CWSRatingReadOnly := not CWSRatingReadOnly;
  CWSRating.SetIsReadOnly(CWSRatingReadOnly);
  if CWSRatingReadOnly then
    CWSRatingReadOnlyButton.SetText('Read-only: On')
  else
    CWSRatingReadOnlyButton.SetText('Read-only: Off');
  UpdateRatingStatus;
end;

procedure RatingMaxClick;
begin
  if CWSRatingMax = 5 then
    CWSRatingMax := 10
  else
    CWSRatingMax := 5;
  CWSRating.SetMaxRating(CWSRatingMax);
  if CWSRatingMax = 10 then
    CWSRatingMaxButton.SetText('Max rating: 10')
  else
    CWSRatingMaxButton.SetText('Max rating: 5');
  UpdateRatingStatus;
end;

procedure RatingClearEnabledClick;
begin
  CWSRatingClearEnabled := not CWSRatingClearEnabled;
  CWSRating.SetIsClearEnabled(CWSRatingClearEnabled);
  if CWSRatingClearEnabled then
    CWSRatingClearEnabledButton.SetText('Clear on click: On')
  else
    CWSRatingClearEnabledButton.SetText('Clear on click: Off');
  UpdateRatingStatus;
end;

procedure RatingColorClick;
begin
  CWSRatingCustomColor := not CWSRatingCustomColor;
  if CWSRatingCustomColor then
  begin
    CWSRating.SetAccentColor($FF0078D4);
    CWSRating.SetUnsetColor($FF777777);
    CWSRatingColorButton.SetText('Use theme colors');
  end
  else
  begin
    CWSRating.SetAccentColor(0);
    CWSRating.SetUnsetColor(0);
    CWSRatingColorButton.SetText('Custom colors');
  end;
end;

{ TextBlock }
procedure UpdateTextStatus;
begin
  if CWSTextLong.GetIsTextTrimmed then
    CWSTextStatus.SetText('Text is currently trimmed. Change wrapping, line count or trimming mode to compare.')
  else
    CWSTextStatus.SetText('Text is not trimmed. The full content fits the current layout.');
end;

procedure TextWrapClick;
begin
  CWSTextWrapEnabled := not CWSTextWrapEnabled;
  if CWSTextWrapEnabled then
  begin
    CWSTextLong.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
    CWSTextWrapButton.SetText('Wrap: On');
  end
  else
  begin
    CWSTextLong.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
    CWSTextWrapButton.SetText('Wrap: Off');
  end;
  UpdateTextStatus;
end;

procedure TextLinesClick;
begin
  CWSTextLimitedLines := not CWSTextLimitedLines;
  if CWSTextLimitedLines then
  begin
    CWSTextLong.SetMaxLines(2);
    CWSTextLinesButton.SetText('Max lines: 2');
  end
  else
  begin
    CWSTextLong.SetMaxLines(0);
    CWSTextLinesButton.SetText('Max lines: 0');
  end;
  UpdateTextStatus;
end;

procedure TextTrimClick;
begin
  case CWSTextTrimMode of
    CWS_TEXTBLOCK_TRIMMING_WORD_ELLIPSIS:
      CWSTextTrimMode := CWS_TEXTBLOCK_TRIMMING_CHARACTER_ELLIPSIS;
    CWS_TEXTBLOCK_TRIMMING_CHARACTER_ELLIPSIS:
      CWSTextTrimMode := CWS_TEXTBLOCK_TRIMMING_NONE;
  else
    CWSTextTrimMode := CWS_TEXTBLOCK_TRIMMING_WORD_ELLIPSIS;
  end;

  CWSTextLong.SetTextTrimming(CWSTextTrimMode);
  case CWSTextTrimMode of
    CWS_TEXTBLOCK_TRIMMING_WORD_ELLIPSIS:
      CWSTextTrimButton.SetText('Trim: Word');
    CWS_TEXTBLOCK_TRIMMING_CHARACTER_ELLIPSIS:
      CWSTextTrimButton.SetText('Trim: Character');
  else
    CWSTextTrimButton.SetText('Trim: None');
  end;
  UpdateTextStatus;
end;

procedure TextColorClick;
begin
  CWSTextAccentEnabled := not CWSTextAccentEnabled;
  if CWSTextAccentEnabled then
  begin
    CWSTextLong.SetTextColor($FF0078D4);
    CWSTextColorButton.SetText('Use theme color');
  end
  else
  begin
    CWSTextLong.SetTextColor(0);
    CWSTextColorButton.SetText('Use accent color');
  end;
end;

{ ToolTip }
procedure UpdateToolTipStatus;
begin
  CWSToolTipStatus.SetText('Enabled: ' + YesNo(CWSToolTipEnabled) + '  |  Acrylic: ' + YesNo(CWSToolTipAcrylic) + '  |  Placement: ' + CWSToolTipPlacementName + '  |  Duration: ' + CWSToolTipDurationName + '  |  Popup open: ' + YesNo(CWSToolTip.IsOpen));
end;

procedure ToolTipTopClick;
begin
  CWSToolTipPlacement := CWS_TOOLTIP_PLACEMENT_TOP;
  CWSToolTipPlacementName := 'Top';
  CWSToolTip.SetPlacement(CWSToolTipPlacement);
  UpdateToolTipStatus;
end;

procedure ToolTipBottomClick;
begin
  CWSToolTipPlacement := CWS_TOOLTIP_PLACEMENT_BOTTOM;
  CWSToolTipPlacementName := 'Bottom';
  CWSToolTip.SetPlacement(CWSToolTipPlacement);
  UpdateToolTipStatus;
end;

procedure ToolTipLeftClick;
begin
  CWSToolTipPlacement := CWS_TOOLTIP_PLACEMENT_LEFT;
  CWSToolTipPlacementName := 'Left';
  CWSToolTip.SetPlacement(CWSToolTipPlacement);
  UpdateToolTipStatus;
end;

procedure ToolTipRightClick;
begin
  CWSToolTipPlacement := CWS_TOOLTIP_PLACEMENT_RIGHT;
  CWSToolTipPlacementName := 'Right';
  CWSToolTip.SetPlacement(CWSToolTipPlacement);
  UpdateToolTipStatus;
end;

procedure ToolTipSystemDurationClick;
begin
  CWSToolTip.SetShowDuration(CWS_TOOLTIP_SHOW_DURATION_SYSTEM);
  CWSToolTipDurationName := 'System';
  UpdateToolTipStatus;
end;

procedure ToolTipThreeSecondsClick;
begin
  CWSToolTip.SetShowDuration(3000);
  CWSToolTipDurationName := '3 seconds';
  UpdateToolTipStatus;
end;

procedure ToolTipUntilLeaveClick;
begin
  CWSToolTip.SetShowDuration(CWS_TOOLTIP_SHOW_DURATION_UNTIL_LEAVE);
  CWSToolTipDurationName := 'Until leave';
  UpdateToolTipStatus;
end;

procedure ToolTipEnabledClick;
begin
  CWSToolTipEnabled := not CWSToolTipEnabled;
  CWSToolTip.SetEnabled(CWSToolTipEnabled);
  if CWSToolTipEnabled then
    CWSToolTipEnabledButton.SetText('ToolTip: On')
  else
    CWSToolTipEnabledButton.SetText('ToolTip: Off');
  UpdateToolTipStatus;
end;

procedure ToolTipAcrylicClick;
begin
  CWSToolTipAcrylic := not CWSToolTipAcrylic;
  CWSToolTip.SetAcrylic(CWSToolTipAcrylic);
  if CWSToolTipAcrylic then
    CWSToolTipAcrylicButton.SetText('Acrylic: On')
  else
    CWSToolTipAcrylicButton.SetText('Acrylic: Off');
  UpdateToolTipStatus;
end;

procedure ToolTipShowClick;
begin
  CWSToolTip.ShowFor(CWSToolTipPanel.GetHandle, 24, 90);
  UpdateToolTipStatus;
end;

procedure ToolTipHideClick;
begin
  CWSToolTip.Hide;
  UpdateToolTipStatus;
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(1260, 920);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_SYSTEM);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA_ALT);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  { Header }
  AddTextBlock(CWSPageHeading, CWSForm.Handle, 'CWStudioBridge - Display', 32, 24, 1180, 48, CWS_TEXTBLOCK_STYLE_TITLE_LARGE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, False);
  CWSPageHeading.SetFontSize(30);
  CWSPageHeading.SetFontWeight(CWS_DISPLAY_DEMO_FONT_WEIGHT_SEMIBOLD);
  AddTextBlock(CWSPageDescription, CWSForm.Handle, 'Interactive test bench for PersonPicture, RatingControl, TextBlock and ToolTip.', 34, 76, 1180, 28, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);

  { Four WinUI card containers }
  AddPanel(CWSPersonPanel, CWSForm.Handle, 32, 126, 580, 332);
  AddPanel(CWSRatingPanel, CWSForm.Handle, 630, 126, 598, 332);
  AddPanel(CWSTextPanel, CWSForm.Handle, 32, 478, 580, 366);
  AddPanel(CWSToolTipPanel, CWSForm.Handle, 630, 478, 598, 366);

  { PersonPicture card }
  AddTextBlock(CWSPersonTitle, CWSPersonPanel.GetHandle, 'PersonPicture', 22, 16, 520, 28, CWS_TEXTBLOCK_STYLE_SUBTITLE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, False);
  AddTextBlock(CWSPersonDescription, CWSPersonPanel.GetHandle, 'Photo, automatic or custom initials, group/contact glyphs, shapes and badges.', 22, 48, 530, 34, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, True);

  CWSPersonMain := InitCWSPersonPicture;
  CWSPersonMain.CreatePersonPicture(CWSPersonPanel.GetHandle);
  CWSPersonMain.SetBounds(22, 100, 76, 76);
  CWSPersonMain.SetDisplayName('Alex Morgan');
  CWSPersonMain.SetBadgeNumber(7);
  CWSPersonMain.SetShape(CWS_PERSON_PICTURE_SHAPE_CIRCLE);

  CWSPersonCustom := InitCWSPersonPicture;
  CWSPersonCustom.CreatePersonPicture(CWSPersonPanel.GetHandle);
  CWSPersonCustom.SetBounds(116, 100, 76, 76);
  CWSPersonCustom.SetDisplayName('CWStudio');
  CWSPersonCustom.SetInitials('CW');
  CWSPersonCustom.SetShape(CWS_PERSON_PICTURE_SHAPE_ROUNDEDRECT);
  CWSPersonCustom.SetCornerRadius(16);
  CWSPersonCustom.SetFillColor($FF244A68);
  CWSPersonCustom.SetBorderColor($FF4EA1D3);
  CWSPersonCustom.SetForegroundColor($FFFFFFFF);
  CWSPersonCustom.SetBadgeGlyph(#$E8BD);
  CWSPersonCustom.SetBadgeGlyphOffsetX(-1);
  CWSPersonCustom.SetBadgeGlyphOffsetY(-1);

  CWSPersonGroup := InitCWSPersonPicture;
  CWSPersonGroup.CreatePersonPicture(CWSPersonPanel.GetHandle);
  CWSPersonGroup.SetBounds(210, 100, 76, 76);
  CWSPersonGroup.SetIsGroup(True);
  CWSPersonGroup.SetBadgeNumber(125);
  CWSPersonGroup.SetShape(CWS_PERSON_PICTURE_SHAPE_CIRCLE);
  CWSPersonGroupMode := True;

  CWSPersonContact := InitCWSPersonPicture;
  CWSPersonContact.CreatePersonPicture(CWSPersonPanel.GetHandle);
  CWSPersonContact.SetBounds(304, 100, 76, 76);
  CWSPersonContact.SetShape(CWS_PERSON_PICTURE_SHAPE_SQUARE);

  AddTextBlock(CWSPersonPhotoLabel, CWSPersonPanel.GetHandle, 'Photo + badge', 14, 182, 92, 22, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);
  AddTextBlock(CWSPersonInitialsLabel, CWSPersonPanel.GetHandle, 'Custom initials', 108, 182, 100, 22, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);
  AddTextBlock(CWSPersonGroupLabel, CWSPersonPanel.GetHandle, 'Group / 99+', 204, 182, 94, 22, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);
  AddTextBlock(CWSPersonContactLabel, CWSPersonPanel.GetHandle, 'Contact glyph', 298, 182, 96, 22, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);
  AddTextBlock(CWSPersonStatus, CWSPersonPanel.GetHandle, '', 18, 210, 372, 40, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, True);

  AddButton(CWSPersonShapeCircleButton, CWSPersonPanel.GetHandle, 'Circle', 18, 260, 76, 30, CreateCallback(@PersonShapeCircleClick));
  AddButton(CWSPersonShapeRoundButton, CWSPersonPanel.GetHandle, 'Rounded', 100, 260, 82, 30, CreateCallback(@PersonShapeRoundClick));
  AddButton(CWSPersonShapeSquareButton, CWSPersonPanel.GetHandle, 'Square', 188, 260, 76, 30, CreateCallback(@PersonShapeSquareClick));
  AddButton(CWSPersonGroupButton, CWSPersonPanel.GetHandle, 'Group: On', 270, 260, 100, 30, CreateCallback(@PersonGroupToggleClick));
  AddButton(CWSPersonLoadPhotoButton, CWSPersonPanel.GetHandle, 'Load photo...', 410, 94, 148, 32, CreateCallback(@PersonLoadPhotoClick));
  AddButton(CWSPersonClearPhotoButton, CWSPersonPanel.GetHandle, 'Clear photo', 410, 132, 148, 32, CreateCallback(@PersonClearPhotoClick));
  AddButton(CWSPersonLoadBadgeButton, CWSPersonPanel.GetHandle, 'Load badge image...', 410, 170, 148, 32, CreateCallback(@PersonLoadBadgeImageClick));
  AddButton(CWSPersonBadgeNumberButton, CWSPersonPanel.GetHandle, 'Badge number: 12', 410, 208, 148, 32, CreateCallback(@PersonBadgeNumberClick));
  AddButton(CWSPersonBadgeGlyphButton, CWSPersonPanel.GetHandle, 'Badge glyph: !', 410, 246, 148, 32, CreateCallback(@PersonBadgeGlyphClick));
  AddButton(CWSPersonClearBadgeButton, CWSPersonPanel.GetHandle, 'Clear badge', 410, 284, 148, 32, CreateCallback(@PersonClearBadgeClick));

  { RatingControl card }
  AddTextBlock(CWSRatingTitle, CWSRatingPanel.GetHandle, 'RatingControl', 22, 16, 540, 28, CWS_TEXTBLOCK_STYLE_SUBTITLE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, False);
  AddTextBlock(CWSRatingDescription, CWSRatingPanel.GetHandle, 'Interactive rating, half-star input, clear behavior, read-only mode and placeholder value.', 22, 48, 550, 34, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, True);

  CWSRating := InitCWSRatingControl;
  CWSRating.CreateRatingControl(CWSRatingPanel.GetHandle);
  CWSRating.SetAutoSize(False);
  CWSRating.SetBounds(24, 104, 330, 54);
  CWSRating.SetMaxRating(5);
  CWSRating.SetHalfRating(True);
  CWSRating.SetIsClearEnabled(True);
  CWSRating.SetIsReadOnly(False);
  CWSRating.SetCaption('Your rating');
  CWSRating.SetValue(3.5);

  CWSRatingPlaceholder := InitCWSRatingControl;
  CWSRatingPlaceholder.CreateRatingControl(CWSRatingPanel.GetHandle);
  CWSRatingPlaceholder.SetAutoSize(False);
  CWSRatingPlaceholder.SetBounds(24, 184, 330, 54);
  CWSRatingPlaceholder.SetMaxRating(5);
  CWSRatingPlaceholder.SetValue(CWS_RATING_NONE);
  CWSRatingPlaceholder.SetPlaceholderValue(4.5);
  CWSRatingPlaceholder.SetIsReadOnly(True);
  CWSRatingPlaceholder.SetCaption('Community average (placeholder)');

  CWSRatingHalfEnabled := True;
  CWSRatingReadOnly := False;
  CWSRatingClearEnabled := True;
  CWSRatingMax := 5;
  CWSRatingCustomColor := False;

  AddButton(CWSRatingClearEnabledButton, CWSRatingPanel.GetHandle, 'Clear on click: On', 382, 226, 192, 34, CreateCallback(@RatingClearEnabledClick));

  AddTextBlock(CWSRatingStatus, CWSRatingPanel.GetHandle, '', 22, 270, 548, 40, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, True);

  AddButton(CWSRatingSetButton, CWSRatingPanel.GetHandle, 'Set 4.5', 382, 100, 92, 34, CreateCallback(@RatingSetClick));
  AddButton(CWSRatingClearButton, CWSRatingPanel.GetHandle, 'Clear', 482, 100, 92, 34, CreateCallback(@RatingClearClick));
  AddButton(CWSRatingHalfButton, CWSRatingPanel.GetHandle, 'Half stars: On', 382, 142, 92, 34, CreateCallback(@RatingHalfClick));
  AddButton(CWSRatingReadOnlyButton, CWSRatingPanel.GetHandle, 'Read-only: Off', 482, 142, 92, 34, CreateCallback(@RatingReadOnlyClick));
  AddButton(CWSRatingMaxButton, CWSRatingPanel.GetHandle, 'Max rating: 5', 382, 184, 92, 34, CreateCallback(@RatingMaxClick));
  AddButton(CWSRatingColorButton, CWSRatingPanel.GetHandle, 'Custom colors', 482, 184, 92, 34, CreateCallback(@RatingColorClick));

  { TextBlock card }
  AddTextBlock(CWSTextTitle, CWSTextPanel.GetHandle, 'TextBlock', 22, 16, 530, 28, CWS_TEXTBLOCK_STYLE_SUBTITLE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, False);
  AddTextBlock(CWSTextDescription, CWSTextPanel.GetHandle, 'Typography presets, foreground tokens, custom font settings, wrapping, trimming and line limits.', 22, 48, 540, 34, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, True);

  AddTextBlock(CWSTextDisplay, CWSTextPanel.GetHandle, 'A clear message, at the right level', 24, 94, 530, 42, CWS_TEXTBLOCK_STYLE_SUBTITLE, CWS_TEXTBLOCK_FOREGROUND_ACCENT_PRIMARY, False);
  CWSTextDisplay.SetFontFamily('Segoe UI');
  CWSTextDisplay.SetFontSize(23);
  CWSTextDisplay.SetFontWeight(CWS_DISPLAY_DEMO_FONT_WEIGHT_SEMIBOLD);

  AddTextBlock(CWSTextBodySample, CWSTextPanel.GetHandle, 'Body text uses the current theme palette and keeps a readable hierarchy.', 24, 142, 530, 28, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, False);
  AddTextBlock(CWSTextCaptionSample, CWSTextPanel.GetHandle, 'Caption style with italic emphasis and secondary foreground.', 24, 174, 530, 24, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);
  CWSTextCaptionSample.SetFontStyle(CWS_TEXTBLOCK_FONT_STYLE_ITALIC);

  AddTextBlock(CWSTextLong, CWSTextPanel.GetHandle, 'TextBlock supports automatic word wrapping, word or character ellipsis, custom line limits and explicit padding. This paragraph is deliberately longer than the available area so the trimming state can be inspected while the options are changed.', 24, 208, 530, 72, CWS_TEXTBLOCK_STYLE_BODY, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, True);
  CWSTextLong.SetAutoSize(False);
  CWSTextLong.SetFontFamily('Segoe UI');
  CWSTextLong.SetFontSize(14);
  CWSTextLong.SetPadding(8, 5, 8, 5);
  CWSTextLong.SetTextAlignment(CWS_TEXTBLOCK_ALIGN_LEADING);
  CWSTextLong.SetVertAlignment(CWS_TEXTBLOCK_ALIGN_CENTER);
  CWSTextLong.SetTextWrapping(CWS_TEXTBLOCK_WRAP);
  CWSTextLong.SetTextTrimming(CWS_TEXTBLOCK_TRIMMING_WORD_ELLIPSIS);
  CWSTextLong.SetMaxLines(2);

  CWSTextWrapEnabled := True;
  CWSTextLimitedLines := True;
  CWSTextTrimMode := CWS_TEXTBLOCK_TRIMMING_WORD_ELLIPSIS;
  CWSTextAccentEnabled := False;

  AddButton(CWSTextWrapButton, CWSTextPanel.GetHandle, 'Wrap: On', 22, 292, 108, 32, CreateCallback(@TextWrapClick));
  AddButton(CWSTextLinesButton, CWSTextPanel.GetHandle, 'Max lines: 2', 138, 292, 108, 32, CreateCallback(@TextLinesClick));
  AddButton(CWSTextTrimButton, CWSTextPanel.GetHandle, 'Trim: Word', 254, 292, 108, 32, CreateCallback(@TextTrimClick));
  AddButton(CWSTextColorButton, CWSTextPanel.GetHandle, 'Use accent color', 370, 292, 108, 32, CreateCallback(@TextColorClick));
  AddTextBlock(CWSTextStatus, CWSTextPanel.GetHandle, '', 22, 332, 540, 26, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);

  { ToolTip card }
  AddTextBlock(CWSToolTipTitle, CWSToolTipPanel.GetHandle, 'ToolTip', 22, 16, 550, 28, CWS_TEXTBLOCK_STYLE_SUBTITLE, CWS_TEXTBLOCK_FOREGROUND_PRIMARY, False);
  AddTextBlock(CWSToolTipDescription, CWSToolTipPanel.GetHandle, 'Hover any card to see its hint. Change placement and duration or show this card''s hint on demand.', 22, 48, 550, 36, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, True);

  CWSToolTip := InitCWSToolTip;
  CWSToolTip.CreateToolTip(CWSForm.Handle);
  CWSToolTip.SetEnabled(True);
  CWSToolTip.SetInitialDelay(650);
  CWSToolTip.SetReshowDelay(250);
  CWSToolTip.SetShowDuration(CWS_TOOLTIP_SHOW_DURATION_SYSTEM);
  CWSToolTip.SetPlacement(CWS_TOOLTIP_PLACEMENT_TOP);
  CWSToolTip.SetMaxWidth(CWS_TOOLTIP_DEFAULT_MAX_WIDTH);
  CWSToolTip.SetAcrylic(True);

  CWSToolTipEnabled := True;
  CWSToolTipAcrylic := True;
  CWSToolTipPlacement := CWS_TOOLTIP_PLACEMENT_TOP;
  CWSToolTipPlacementName := 'Top';
  CWSToolTipDurationName := 'System';

  AddButton(CWSToolTipEnabledButton, CWSToolTipPanel.GetHandle, 'ToolTip: On', 22, 104, 112, 34, CreateCallback(@ToolTipEnabledClick));
  AddButton(CWSToolTipAcrylicButton, CWSToolTipPanel.GetHandle, 'Acrylic: On', 142, 104, 112, 34, CreateCallback(@ToolTipAcrylicClick));
  AddButton(CWSToolTipShowButton, CWSToolTipPanel.GetHandle, 'Show manually', 262, 104, 126, 34, CreateCallback(@ToolTipShowClick));
  AddButton(CWSToolTipHideButton, CWSToolTipPanel.GetHandle, 'Hide', 396, 104, 86, 34, CreateCallback(@ToolTipHideClick));

  AddTextBlock(CWSToolTipPlacementLabel, CWSToolTipPanel.GetHandle, 'Placement', 22, 158, 120, 22, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);
  AddButton(CWSToolTipTopButton, CWSToolTipPanel.GetHandle, 'Top', 22, 184, 72, 32, CreateCallback(@ToolTipTopClick));
  AddButton(CWSToolTipBottomButton, CWSToolTipPanel.GetHandle, 'Bottom', 100, 184, 78, 32, CreateCallback(@ToolTipBottomClick));
  AddButton(CWSToolTipLeftButton, CWSToolTipPanel.GetHandle, 'Left', 184, 184, 72, 32, CreateCallback(@ToolTipLeftClick));
  AddButton(CWSToolTipRightButton, CWSToolTipPanel.GetHandle, 'Right', 262, 184, 72, 32, CreateCallback(@ToolTipRightClick));

  AddTextBlock(CWSToolTipDurationLabel, CWSToolTipPanel.GetHandle, 'Show duration', 22, 232, 150, 22, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, False);
  AddButton(CWSToolTipSystemDurationButton, CWSToolTipPanel.GetHandle, 'System', 22, 258, 92, 32, CreateCallback(@ToolTipSystemDurationClick));
  AddButton(CWSToolTipThreeSecondsButton, CWSToolTipPanel.GetHandle, '3 seconds', 120, 258, 100, 32, CreateCallback(@ToolTipThreeSecondsClick));
  AddButton(CWSToolTipUntilLeaveButton, CWSToolTipPanel.GetHandle, 'Until leave', 226, 258, 108, 32, CreateCallback(@ToolTipUntilLeaveClick));

  AddTextBlock(CWSToolTipStatus, CWSToolTipPanel.GetHandle, '', 22, 304, 550, 32, CWS_TEXTBLOCK_STYLE_CAPTION, CWS_TEXTBLOCK_FOREGROUND_SECONDARY, True);

  { Each parent card supplies a distinct inherited hint to its child controls. }
  CWSToolTip.SetControlHint(CWSPersonPanel.GetHandle, 'PersonPicture: load a photo, inspect generated initials and switch badge types.');
  CWSToolTip.SetControlHint(CWSRatingPanel.GetHandle, 'RatingControl: click the stars or use the controls to change rating behavior.');
  CWSToolTip.SetControlHint(CWSTextPanel.GetHandle, 'TextBlock: experiment with the text layout options and inspect trimming.');
  CWSToolTip.SetControlHint(CWSToolTipPanel.GetHandle, 'ToolTip: this is the manual target for ShowFor. Use the placement and duration options below.');

  { Connect callbacks after initial state has been assigned. }
  CWSRating.SetOnValueChanged(CreateCallback(@RatingValueChanged));

  UpdatePersonStatus;
  UpdateRatingStatus;
  UpdateTextStatus;
  UpdateToolTipStatus;

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
