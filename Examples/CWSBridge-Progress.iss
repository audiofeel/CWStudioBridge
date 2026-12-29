
[Setup]
AppName=CWSBridge-Progress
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
  CWSProgressDeterminate: ICWSProgressBar;
  CWSProgressIndeterminate: ICWSProgressBar;
  CWSProgressRingDeterminate: ICWSProgressRing;
  CWSProgressRingIndeterminate: ICWSProgressRing;
  CWSProgressGaugeRing: ICWSProgressGauge;
  CWSProgressGaugeHalfRing: ICWSProgressGauge;
  CWSSectionProgress: ICWSSectionProgress;
  CWSSectionIndex: Integer;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
end;

procedure InitializeWizard;
begin
  EmptyWizardForm(580, 565);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_ACRYLIC);
  CWSForm.SetUseThemeBackground(True);
  CWSForm.SetResizable(False);
  CWSForm.SetBorderIcons(CWS_BORDERICON_MINIMIZE);
  CWSForm.CreateForm(WizardForm.Handle);

  CWSProgressDeterminate := InitCWSProgressBar;
  CWSProgressDeterminate.CreateProgressBar(CWSForm.Handle);
  CWSProgressDeterminate.SetBounds(95, 130, 390, 16);
  CWSProgressDeterminate.SetMinimum(0);
  CWSProgressDeterminate.SetMaximum(100);
  CWSProgressDeterminate.SetValue(68);

  CWSProgressIndeterminate := InitCWSProgressBar;
  CWSProgressIndeterminate.CreateProgressBar(CWSForm.Handle);
  CWSProgressIndeterminate.SetBounds(95, 195, 390, 16);
  CWSProgressIndeterminate.SetIsIndeterminate(True);

  CWSProgressRingDeterminate := InitCWSProgressRing;
  CWSProgressRingDeterminate.CreateProgressRing(CWSForm.Handle);
  CWSProgressRingDeterminate.SetBounds(170, 265, 64, 64);
  CWSProgressRingDeterminate.SetIsIndeterminate(False);
  CWSProgressRingDeterminate.SetMinimum(0);
  CWSProgressRingDeterminate.SetMaximum(100);
  CWSProgressRingDeterminate.SetValue(68);
  CWSProgressRingDeterminate.SetBackgroundColor($FF404040);

  CWSProgressRingIndeterminate := InitCWSProgressRing;
  CWSProgressRingIndeterminate.CreateProgressRing(CWSForm.Handle);
  CWSProgressRingIndeterminate.SetBounds(330, 265, 64, 64);

  CWSProgressGaugeRing := InitCWSProgressGauge;
  CWSProgressGaugeRing.CreateProgressGauge(CWSForm.Handle);
  CWSProgressGaugeRing.SetBounds(154, 350, 96, 96);
  CWSProgressGaugeRing.SetShape(CWS_GAUGE_SHAPE_RING);
  CWSProgressGaugeRing.SetSegments(12);
  CWSProgressGaugeRing.SetMinimum(0);
  CWSProgressGaugeRing.SetMaximum(100);
  CWSProgressGaugeRing.SetValue(68);

  CWSProgressGaugeHalfRing := InitCWSProgressGauge;
  CWSProgressGaugeHalfRing.CreateProgressGauge(CWSForm.Handle);
  CWSProgressGaugeHalfRing.SetBounds(314, 350, 96, 96);
  CWSProgressGaugeHalfRing.SetShape(CWS_GAUGE_SHAPE_HALF_RING);
  CWSProgressGaugeHalfRing.SetSegments(8);
  CWSProgressGaugeHalfRing.SetTextKind(CWS_GAUGE_TEXT_TEXT);
  CWSProgressGaugeHalfRing.SetText('{value}/{max}');
  CWSProgressGaugeHalfRing.SetMinimum(0);
  CWSProgressGaugeHalfRing.SetMaximum(100);
  CWSProgressGaugeHalfRing.SetValue(42);

  CWSSectionProgress := InitCWSSectionProgress;
  CWSSectionProgress.CreateSectionProgress(CWSForm.Handle);
  CWSSectionProgress.SetBounds(95, 465, 390, 86);
  CWSSectionProgress.SetShape(CWS_SECTION_SHAPE_BAR);
  CWSSectionProgress.SetMaximum(100);
  CWSSectionIndex := CWSSectionProgress.AddSection('Completed', 52);
  CWSSectionProgress.SetSectionColor(CWSSectionIndex, $FF4DD5C4);
  CWSSectionIndex := CWSSectionProgress.AddSection('In progress', 28);
  CWSSectionProgress.SetSectionColor(CWSSectionIndex, $FFB4A0FF);
  CWSSectionIndex := CWSSectionProgress.AddSection('Pending', 20);
  CWSSectionProgress.SetSectionColor(CWSSectionIndex, $FFFF9F5A);
  CWSSectionProgress.SetLegendPosition(CWS_SECTION_LEGEND_BOTTOM);

  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
