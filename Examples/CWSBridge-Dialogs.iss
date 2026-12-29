
[Setup]
AppName=CWSBridge-Dialogs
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
  CWSDescription: ICWSTextBlock;
  CWSContentButton: ICWSButton;
  CWSDialogFormButton: ICWSButton;

  CWSContentDialog: ICWSContentDialog;
  CWSContentStack: ICWSStackPanel;
  CWSContentInfo: ICWSTextBlock;
  CWSContentCheck: ICWSCheckBox;

  CWSDialogForm: ICWSDialogForm;
  CWSDialogStack: ICWSStackPanel;
  CWSNameBox: ICWSTextBox;
  CWSDialogCheck: ICWSCheckBox;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure OpenContentDialogClick;
var
  DialogResult: Integer;
begin
  DialogResult := CWSContentDialog.ShowModal(CWSForm.Handle);

  if DialogResult = CWS_DIALOG_RESULT_PRIMARY then
  begin
    if CWSContentCheck.GetState = 1 then
      MsgBox('The option was accepted.', mbInformation, MB_OK)
    else
      MsgBox('The dialog was accepted without selecting the option.', mbInformation, MB_OK);
  end
  else
    MsgBox('The content dialog was dismissed.', mbInformation, MB_OK);
end;

procedure OpenDialogFormClick;
var
  DialogResult: Integer;
begin
  DialogResult := CWSDialogForm.Execute(CWSForm.Handle);

  if DialogResult = CWS_DIALOG_RESULT_PRIMARY then
  begin
    MsgBox(
      'Name: ' + CWSNameBox.GetText + #13#10 + 'Create shortcut: ' + IntToStr(CWSDialogCheck.GetState),
      mbInformation, MB_OK);
  end
  else
    MsgBox('The dialog form was dismissed.', mbInformation, MB_OK);
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(650, 430);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSHeader := InitCWSTextBlock;
  CWSHeader.CreateTextBlock(CWSForm.Handle);
  CWSHeader.SetBounds(42, 42, 560, 48);
  CWSHeader.SetText('Dialog components');
  CWSHeader.SetFontSize(28);

  CWSDescription := InitCWSTextBlock;
  CWSDescription.CreateTextBlock(CWSForm.Handle);
  CWSDescription.SetBounds(42, 98, 560, 58);
  CWSDescription.SetText('Two ways to present a WinUI-style modal dialog: content hosted by the current form, ' +
    'or a separate dialog form with its own controls.');

  CWSContentButton := InitCWSButton;
  CWSContentButton.CreateButton(CWSForm.Handle);
  CWSContentButton.SetBounds(42, 195, 260, 44);
  CWSContentButton.SetText('Open ContentDialog');
  CWSContentButton.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSContentButton.SetOnClick(CreateCallback(@OpenContentDialogClick));

  CWSDialogFormButton := InitCWSButton;
  CWSDialogFormButton.CreateButton(CWSForm.Handle);
  CWSDialogFormButton.SetBounds(330, 195, 260, 44);
  CWSDialogFormButton.SetText('Open DialogForm');
  CWSDialogFormButton.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSDialogFormButton.SetOnClick(CreateCallback(@OpenDialogFormClick));

  { ContentDialog: a hidden panel is temporarily moved into the dialog card. }
  CWSContentStack := InitCWSStackPanel;
  CWSContentStack.CreateStackPanel(CWSForm.Handle);
  CWSContentStack.SetBounds(0, 0, 450, 104);
  CWSContentStack.SetOrientation(CWS_STACKPANEL_VERTICAL);
  CWSContentStack.SetSpacing(10);
  CWSContentStack.SetVisible(False);

  CWSContentInfo := InitCWSTextBlock;
  CWSContentInfo.CreateTextBlock(CWSContentStack.GetHandle);
  CWSContentInfo.SetBounds(0, 0, 450, 40);
  CWSContentInfo.SetText('The original parent, bounds and visibility are restored when the dialog closes.');

  CWSContentCheck := InitCWSCheckBox;
  CWSContentCheck.CreateCheckBox(CWSContentStack.GetHandle);
  CWSContentCheck.SetBounds(0, 0, 450, 32);
  CWSContentCheck.SetText('Keep this option enabled');
  CWSContentCheck.SetState(0);

  CWSContentDialog := InitCWSContentDialog;
  CWSContentDialog.SetTitle('Review the option');
  CWSContentDialog.SetContent('ContentDialog is a non-visual component. It displays the selected content control ' +
    'inside a modal card on the host form.');
  CWSContentDialog.SetPrimaryButtonText('Accept');
  CWSContentDialog.SetCloseButtonText('Cancel');
  CWSContentDialog.SetDefaultButton(CWS_DIALOG_BUTTON_PRIMARY);
  CWSContentDialog.SetContentControl(CWSContentStack.GetHandle);
  CWSContentDialog.SetAnimations(True);

  { DialogForm: controls are created on its content handle and remain there
    after the dialog closes, so their values can be read or reused. }
  CWSDialogForm := InitCWSDialogForm;
  CWSDialogForm.CreateDialogForm;
  CWSDialogForm.SetSize(540, 330);
  CWSDialogForm.SetTitle('Create a profile');
  CWSDialogForm.SetContent('This dialog has its own control tree. The library moves its content into ' +
    'the dialog card and returns it to the form when closed.');
  CWSDialogForm.SetPrimaryButtonText('Save');
  CWSDialogForm.SetCloseButtonText('Cancel');
  CWSDialogForm.SetDefaultButton(CWS_DIALOG_BUTTON_PRIMARY);
  CWSDialogForm.SetAnimations(True);

  CWSDialogStack := InitCWSStackPanel;
  CWSDialogStack.CreateStackPanel(CWSDialogForm.GetContentHandle);
  CWSDialogStack.SetBounds(0, 0, 470, 150);
  CWSDialogStack.SetOrientation(CWS_STACKPANEL_VERTICAL);
  CWSDialogStack.SetSpacing(12);

  CWSNameBox := InitCWSTextBox;
  CWSNameBox.CreateTextBox(CWSDialogStack.GetHandle);
  CWSNameBox.SetBounds(0, 0, 460, 32);
  CWSNameBox.SetHeader('Profile name');
  CWSNameBox.SetPlaceholderText('Enter a name');
  CWSNameBox.SetText('Default profile');

  CWSDialogCheck := InitCWSCheckBox;
  CWSDialogCheck.CreateCheckBox(CWSDialogStack.GetHandle);
  CWSDialogCheck.SetBounds(0, 0, 460, 32);
  CWSDialogCheck.SetText('Create a desktop shortcut');
  CWSDialogCheck.SetState(1);

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
