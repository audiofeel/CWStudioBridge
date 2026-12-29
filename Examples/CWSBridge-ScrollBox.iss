
[Setup]
AppName=CWSBridge-ScrollBox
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
  CWSScrollBox: ICWSScrollBox;
  CWSItem01: ICWSTextBlock;
  CWSItem02: ICWSTextBlock;
  CWSItem03: ICWSTextBlock;
  CWSItem04: ICWSTextBlock;
  CWSItem05: ICWSTextBlock;
  CWSItem06: ICWSTextBlock;
  CWSItem07: ICWSTextBlock;
  CWSItem08: ICWSTextBlock;
  CWSItem09: ICWSTextBlock;
  CWSItem10: ICWSTextBlock;
  CWSItem11: ICWSTextBlock;
  CWSItem12: ICWSTextBlock;
  CWSHeader: ICWSTextBlock;
  CWSHelp: ICWSTextBlock;
  CWSToBottom: ICWSButton;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure CreateScrollItem(var AItem: ICWSTextBlock; ATop: Integer;
  const AText: WideString);
begin
  AItem := InitCWSTextBlock;
  AItem.CreateTextBlock(CWSScrollBox.GetHandle);
  AItem.SetBounds(18, ATop, 570, 38);
  AItem.SetStyle(CWS_TEXTBLOCK_STYLE_BODY_LARGE);
  AItem.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  AItem.SetText(AText);
end;

procedure ScrollToBottomClick;
begin
  CWSScrollBox.SetScrollPosition(True, 10000);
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

  CWSHeader := InitCWSTextBlock;
  CWSHeader.CreateTextBlock(CWSForm.Handle);
  CWSHeader.SetBounds(42, 48, 620, 34);
  CWSHeader.SetStyle(CWS_TEXTBLOCK_STYLE_TITLE);
  CWSHeader.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHeader.SetText('Scrollable content');

  CWSScrollBox := InitCWSScrollBox;
  CWSScrollBox.CreateScrollBox(CWSForm.Handle);
  CWSScrollBox.SetBounds(42, 98, 636, 330);
  CWSScrollBox.SetScrollDirections(CWS_SCROLL_DIRECTIONS_VERTICAL);
  CWSScrollBox.SetShowScrollBars(True);
  CWSScrollBox.SetSmoothScrolling(True);
  CWSScrollBox.SetSurface(CWS_PANEL_SURFACE_CARD);
  CWSScrollBox.SetFillColor($FF252525);
  CWSScrollBox.SetBorderColor($FF454545);
  CWSScrollBox.SetCornerRadius(12);
  CWSScrollBox.SetBorderThickness(1);
  CWSScrollBox.SetClipChildren(True);

  CreateScrollItem(CWSItem01, 16, '01   General settings');
  CreateScrollItem(CWSItem02, 66, '02   Installation options');
  CreateScrollItem(CWSItem03, 116, '03   Destination folder');
  CreateScrollItem(CWSItem04, 166, '04   File associations');
  CreateScrollItem(CWSItem05, 216, '05   Desktop shortcuts');
  CreateScrollItem(CWSItem06, 266, '06   Start menu entries');
  CreateScrollItem(CWSItem07, 316, '07   Additional components');
  CreateScrollItem(CWSItem08, 366, '08   Language selection');
  CreateScrollItem(CWSItem09, 416, '09   Network configuration');
  CreateScrollItem(CWSItem10, 466, '10   Update preferences');
  CreateScrollItem(CWSItem11, 516, '11   Optional features');
  CreateScrollItem(CWSItem12, 566, '12   Completion actions');

  CWSHelp := InitCWSTextBlock;
  CWSHelp.CreateTextBlock(CWSForm.Handle);
  CWSHelp.SetBounds(42, 456, 430, 34);
  CWSHelp.SetStyle(CWS_TEXTBLOCK_STYLE_CAPTION);
  CWSHelp.SetTextWrapping(CWS_TEXTBLOCK_NOWRAP);
  CWSHelp.SetText('Use the mouse wheel or drag the scrollbar thumb.');

  CWSToBottom := InitCWSButton;
  CWSToBottom.CreateButton(CWSForm.Handle);
  CWSToBottom.SetBounds(500, 451, 178, 38);
  CWSToBottom.SetText('Go to bottom');
  CWSToBottom.SetButtonStyle(CWS_BUTTON_STYLE_ACCENT);
  CWSToBottom.SetOnClick(CreateCallback(@ScrollToBottomClick));

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
