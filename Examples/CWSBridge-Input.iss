
[Setup]
AppName=CWSBridge-Input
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
  CWSTextBox: ICWSTextBox;
  CWSReadOnlyTextBox: ICWSTextBox;
  CWSPasswordBox: ICWSPasswordBox;
  CWSNumberBox: ICWSNumberBox;
  CWSComboBox: ICWSComboBox;
  CWSMemo: ICWSMemo;
  CWSAutoSuggestBox: ICWSAutoSuggestBox;
  CWSInputTitle: ICWSTextBlock;
  CWSInputInfo: ICWSTextBlock;
  CWSPasswordInfo: ICWSTextBlock;
  CWSNumberInfo: ICWSTextBlock;
  CWSComboInfo: ICWSTextBlock;
  CWSMemoInfo: ICWSTextBlock;
  CWSAutoSuggestInfo: ICWSTextBlock;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure TextBoxChanged;
begin
  CWSInputInfo.SetText('Characters entered: ' + IntToStr(Length(CWSTextBox.GetText)));
end;

procedure PasswordChanged;
begin
  CWSPasswordInfo.SetText('Password length: ' + IntToStr(Length(CWSPasswordBox.GetPassword)));
end;

procedure PasswordRevealChanged;
begin
  if CWSPasswordBox.GetRevealed then
    CWSPasswordInfo.SetText('Password is visible while the reveal button is held.')
  else
    CWSPasswordInfo.SetText('Password is masked.');
end;

procedure NumberTextChanged;
begin
  CWSNumberInfo.SetText('Input: ' + CWSNumberBox.GetText);
end;

procedure NumberValueChanged;
begin
  if CWSNumberBox.GetHasValue then
    CWSNumberInfo.SetText('Value: ' + FloatToStr(CWSNumberBox.GetValue))
  else
    CWSNumberInfo.SetText('Value: empty');
end;

procedure ComboBoxChanged;
begin
  if CWSComboBox.GetItemIndex >= 0 then
    CWSComboInfo.SetText('Selected: ' + CWSComboBox.GetText)
  else
    CWSComboInfo.SetText('No selection');
end;

procedure MemoChanged;
begin
  CWSMemoInfo.SetText('Characters: ' + IntToStr(Length(CWSMemo.GetText)));
end;

procedure AutoSuggestTextChanged;
begin
  CWSAutoSuggestInfo.SetText(
    'Suggestions: ' + IntToStr(CWSAutoSuggestBox.GetSuggestionCount));
end;

procedure AutoSuggestSuggestionChosen;
begin
  CWSAutoSuggestInfo.SetText(
    'Chosen item index: ' + IntToStr(CWSAutoSuggestBox.GetLastChosenIndex));
end;

procedure AutoSuggestQuerySubmitted;
begin
  CWSAutoSuggestInfo.SetText(
    'Submitted: ' + CWSAutoSuggestBox.GetLastSubmittedQuery + ' (index ' + IntToStr(CWSAutoSuggestBox.GetLastSubmittedIndex) + ')');
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(580, 705);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA_ALT);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSInputTitle := InitCWSTextBlock;
  CWSInputTitle.CreateTextBlock(CWSForm.Handle);
  CWSInputTitle.SetPosition(35, 55);
  CWSInputTitle.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSInputTitle.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSInputTitle.SetText('Input controls');

  CWSInputInfo := InitCWSTextBlock;
  CWSInputInfo.CreateTextBlock(CWSForm.Handle);
  CWSInputInfo.SetPosition(35, 190);
  CWSInputInfo.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSInputInfo.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);

  CWSTextBox := InitCWSTextBox;
  CWSTextBox.CreateTextBox(CWSForm.Handle);
  CWSTextBox.SetAutoSize(False);
  CWSTextBox.SetBounds(35, 110, 245, 32);
  CWSTextBox.SetHeader('Display name');
  CWSTextBox.SetPlaceholderText('Enter your name');
  CWSTextBox.SetMaxLength(40);
  CWSTextBox.SetShowClearButton(True);
  CWSTextBox.SetOnChangeTracking(CreateCallback(@TextBoxChanged));
  CWSInputInfo.SetText('Characters entered: 0');

  CWSReadOnlyTextBox := InitCWSTextBox;
  CWSReadOnlyTextBox.CreateTextBox(CWSForm.Handle);
  CWSReadOnlyTextBox.SetAutoSize(False);
  CWSReadOnlyTextBox.SetBounds(35, 275, 245, 32);
  CWSReadOnlyTextBox.SetHeader('Read-only value');
  CWSReadOnlyTextBox.SetText('This field cannot be edited.');
  CWSReadOnlyTextBox.SetReadOnly(True);
  CWSReadOnlyTextBox.SetShowClearButton(False);

  CWSPasswordBox := InitCWSPasswordBox;
  CWSPasswordBox.CreatePasswordBox(CWSForm.Handle);
  CWSPasswordBox.SetAutoSize(False);
  CWSPasswordBox.SetBounds(35, 440, 245, 32);
  CWSPasswordBox.SetHeader('Password');
  CWSPasswordBox.SetPlaceholderText('Enter your password');
  CWSPasswordBox.SetMaxLength(64);
  CWSPasswordBox.SetRevealMode(CWS_PASSWORD_REVEAL_PEEK);
  CWSPasswordBox.SetPassword('CWS-demo-2026');
  CWSPasswordBox.SetOnChangeTracking(CreateCallback(@PasswordChanged));
  CWSPasswordBox.SetOnReveal(CreateCallback(@PasswordRevealChanged));

  CWSPasswordInfo := InitCWSTextBlock;
  CWSPasswordInfo.CreateTextBlock(CWSForm.Handle);
  CWSPasswordInfo.SetPosition(35, 525);
  CWSPasswordInfo.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSPasswordInfo.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSPasswordInfo.SetText('Hold reveal to show the password.');

  CWSNumberBox := InitCWSNumberBox;
  CWSNumberBox.CreateNumberBox(CWSForm.Handle);
  CWSNumberBox.SetAutoSize(False);
  CWSNumberBox.SetBounds(300, 110, 245, 32);
  CWSNumberBox.SetHeader('Quantity');
  CWSNumberBox.SetPlaceholderText('Enter a number or expression');
  CWSNumberBox.SetMinimum(0);
  CWSNumberBox.SetMaximum(100);
  CWSNumberBox.SetSmallChange(0.5);
  CWSNumberBox.SetLargeChange(10);
  CWSNumberBox.SetFractionDigits(1);
  CWSNumberBox.SetAcceptsExpression(True);
  CWSNumberBox.SetSpinButtonPlacementMode(CWS_NUMBER_SPIN_INLINE);
  CWSNumberBox.SetValidationMode(CWS_NUMBER_VALIDATION_OVERWRITE);
  CWSNumberBox.SetValue(12.5);
  CWSNumberBox.SetOnChangeTracking(CreateCallback(@NumberTextChanged));
  CWSNumberBox.SetOnValueChanged(CreateCallback(@NumberValueChanged));

  CWSNumberInfo := InitCWSTextBlock;
  CWSNumberInfo.CreateTextBlock(CWSForm.Handle);
  CWSNumberInfo.SetPosition(300, 190);
  CWSNumberInfo.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSNumberInfo.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSNumberInfo.SetText('Value: 12.5');

  CWSComboBox := InitCWSComboBox;
  CWSComboBox.CreateComboBox(CWSForm.Handle);
  CWSComboBox.SetAutoSize(False);
  CWSComboBox.SetBounds(300, 275, 245, 32);
  CWSComboBox.SetHeader('Installation type');
  CWSComboBox.SetPlaceholderText('Choose an installation type');
  CWSComboBox.AddItem('Typical');
  CWSComboBox.AddItem('Minimal');
  CWSComboBox.AddItem('Custom');
  CWSComboBox.SetItemIndex(0);
  CWSComboBox.SetOnChange(CreateCallback(@ComboBoxChanged));

  CWSComboInfo := InitCWSTextBlock;
  CWSComboInfo.CreateTextBlock(CWSForm.Handle);
  CWSComboInfo.SetPosition(300, 360);
  CWSComboInfo.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSComboInfo.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSComboInfo.SetText('Selected: Typical');

  CWSMemo := InitCWSMemo;
  CWSMemo.CreateMemo(CWSForm.Handle);
  CWSMemo.SetBounds(300, 440, 245, 115);
  CWSMemo.SetHeader('Notes');
  CWSMemo.SetPlaceholderText('Enter your notes');
  CWSMemo.SetMaxLength(2000);
  CWSMemo.SetWordWrap(True);
  CWSMemo.SetSmoothScrolling(True);
  CWSMemo.SetText(
    'First line of notes.' + #13#10 +
    'The memo supports multiple lines of text.' + #13#10 +
    'Long lines wrap at the right edge of the editor.' + #13#10 +
    'The content can be scrolled vertically.' + #13#10 +
    'You can edit or remove any part of this sample.' + #13#10 +
    'Use Enter to start a new line.' + #13#10 +
    'The scroll indicator appears when the content overflows.' + #13#10 +
    'Continue typing to add more notes.' + #13#10 +
    'Additional line eight.' + #13#10 +
    'Additional line nine.' + #13#10 +
    'Additional line ten.');
  CWSMemo.SetOnChangeTracking(CreateCallback(@MemoChanged));

  CWSMemoInfo := InitCWSTextBlock;
  CWSMemoInfo.CreateTextBlock(CWSForm.Handle);
  CWSMemoInfo.SetPosition(300, 595);
  CWSMemoInfo.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSMemoInfo.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSMemoInfo.SetText('Characters: ' + IntToStr(Length(CWSMemo.GetText)));

  CWSAutoSuggestBox := InitCWSAutoSuggestBox;
  CWSAutoSuggestBox.CreateAutoSuggestBox(CWSForm.Handle);
  CWSAutoSuggestBox.SetAutoSize(False);
  CWSAutoSuggestBox.SetBounds(35, 575, 245, 32);
  CWSAutoSuggestBox.SetHeader('Search');
  CWSAutoSuggestBox.SetPlaceholderText('Type Delphi or Windows');
  CWSAutoSuggestBox.SetMaxLength(80);
  CWSAutoSuggestBox.SetShowQueryButton(True);
  CWSAutoSuggestBox.SetAutoFilter(True);
  CWSAutoSuggestBox.SetMaxSuggestionCount(4);
  CWSAutoSuggestBox.AddItem('Delphi');
  CWSAutoSuggestBox.AddItem('Delphi FMX');
  CWSAutoSuggestBox.AddItem('Delphi Win64');
  CWSAutoSuggestBox.AddItem('Inno Setup');
  CWSAutoSuggestBox.AddItem('Windows API');
  CWSAutoSuggestBox.AddItem('FireMonkey');
  CWSAutoSuggestBox.AddItem('Skia4Delphi');
  CWSAutoSuggestBox.SetOnTextChanged(CreateCallback(@AutoSuggestTextChanged));
  CWSAutoSuggestBox.SetOnSuggestionChosen(CreateCallback(@AutoSuggestSuggestionChosen));
  CWSAutoSuggestBox.SetOnQuerySubmitted(CreateCallback(@AutoSuggestQuerySubmitted));

  CWSAutoSuggestInfo := InitCWSTextBlock;
  CWSAutoSuggestInfo.CreateTextBlock(CWSForm.Handle);
  CWSAutoSuggestInfo.SetPosition(35, 660);
  CWSAutoSuggestInfo.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSAutoSuggestInfo.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSAutoSuggestInfo.SetText('Suggestions: 0');

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
