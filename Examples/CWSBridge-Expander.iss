
[Setup]
AppName=CWSBridge-Expander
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
  CWSExpander: ICWSExpander;
  CWSButtonTypical: ICWSButton;
  CWSButtonCompact: ICWSButton;
  CWSButtonComplete: ICWSButton;
  CWSHeader: ICWSTextBlock;
  CWSHelp: ICWSTextBlock;
  CWSStatus: ICWSTextBlock;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure ChooseTypical;
begin
  CWSStatus.SetText('Selected profile: Typical - recommended.');
end;

procedure ChooseCompact;
begin
  CWSStatus.SetText('Selected profile: Compact - core files only.');
end;

procedure ChooseComplete;
begin
  CWSStatus.SetText('Selected profile: Complete - all optional components.');
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(720, 440);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSHeader := InitCWSTextBlock;
  CWSHeader.CreateTextBlock(CWSForm.Handle);
  CWSHeader.SetBounds(42, 42, 620, 36);
  CWSHeader.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSHeader.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHeader.SetText('Expandable content');

  CWSExpander := InitCWSExpander;
  CWSExpander.CreateExpander(CWSForm.Handle);
  CWSExpander.SetBounds(42, 100, 636, CWS_EXPANDER_HEADER_HEIGHT);
  CWSExpander.SetHeader('Installation options');
  CWSExpander.SetExpandDirection(CWS_EXPAND_DIRECTION_DOWN);
  CWSExpander.SetAnimations(True);
  CWSExpander.SetContentHeight(0);
  CWSExpander.SetHeaderFillColor($FF303030);
  CWSExpander.SetContentFillColor($FF252525);
  CWSExpander.SetBorderColor($FF454545);
  CWSExpander.SetTextColor($FFF3F3F3);

  CWSButtonTypical := InitCWSButton;
  CWSButtonTypical.CreateButton(CWSExpander.GetHandle);
  CWSButtonTypical.SetBounds(16, 18, 176, 32);
  CWSButtonTypical.SetText('Typical');
  CWSButtonTypical.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSButtonTypical.SetOnClick(CreateCallback(@ChooseTypical));

  CWSButtonCompact := InitCWSButton;
  CWSButtonCompact.CreateButton(CWSExpander.GetHandle);
  CWSButtonCompact.SetBounds(212, 18, 176, 32);
  CWSButtonCompact.SetText('Compact');
  CWSButtonCompact.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSButtonCompact.SetOnClick(CreateCallback(@ChooseCompact));

  CWSButtonComplete := InitCWSButton;
  CWSButtonComplete.CreateButton(CWSExpander.GetHandle);
  CWSButtonComplete.SetBounds(408, 18, 176, 32);
  CWSButtonComplete.SetText('Complete');
  CWSButtonComplete.SetButtonStyle(CWS_BUTTON_STYLE_STANDARD);
  CWSButtonComplete.SetOnClick(CreateCallback(@ChooseComplete));

  CWSHelp := InitCWSTextBlock;
  CWSHelp.CreateTextBlock(CWSForm.Handle);
  CWSHelp.SetBounds(42, 292, 636, 28);
  CWSHelp.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSHelp.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHelp.SetText('Click a button inside the expanded section to choose a profile.');

  CWSStatus := InitCWSTextBlock;
  CWSStatus.CreateTextBlock(CWSForm.Handle);
  CWSStatus.SetBounds(42, 330, 636, 28);
  CWSStatus.SetStyle(CWS_TEXTBLOCK_STYLE_BODY);
  CWSStatus.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSStatus.SetText('No profile selected.');

  CWSExpander.SetIsExpanded(True);
  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
