unit CWSBridge.WinUtils;

interface

uses
  Winapi.Windows;

procedure HideInnoSetup(AWnd: HWND);

procedure SetWindowIconFromApplication(AWnd: HWND);

procedure CWStudioBridgeShutDown(const UnInstall: Boolean); stdcall;

implementation

uses
  System.Classes, System.SysUtils,
  Winapi.Messages,
  FMX.Forms, FMX.Platform.Win;

procedure HideInnoSetup(AWnd: HWND);
var
  ExStyle: LONG_PTR;
begin
  ExStyle := GetWindowLongPtr(AWnd, GWL_EXSTYLE);
  ExStyle := (ExStyle or WS_EX_LAYERED or WS_EX_TRANSPARENT or WS_EX_TOOLWINDOW)
    and not WS_EX_APPWINDOW;

  SetWindowLongPtr(AWnd, GWL_EXSTYLE, ExStyle);

  SetWindowPos(AWnd, HWND_BOTTOM, 0, 0, 0, 0, SWP_NOMOVE or SWP_NOSIZE or
    SWP_HIDEWINDOW or SWP_NOACTIVATE);

  SendMessage(AWnd, WM_SYSCOMMAND, SC_MINIMIZE, 0);
end;

procedure SetWindowIconFromApplication(AWnd: HWND);
var
  Icon: HICON;
begin
  if AWnd = 0 then
    Exit;

  Icon := LoadIcon(GetModuleHandle(nil), PChar('MAINICON'));
  if Icon = 0 then
    Exit;

  SendMessage(AWnd, WM_SETICON, ICON_BIG, LPARAM(Icon));
  SendMessage(AWnd, WM_SETICON, ICON_SMALL, LPARAM(Icon));
end;

procedure CWStudioBridgeShutDown(const UnInstall: Boolean);
var
  DLLPath: string;
  DirPath: string;
  BatDir: string;
  BatPath: string;
  BatText: string;
  CmdLine: string;
  SL: TStringList;
  StartupInfo: TStartupInfo;
  ProcInfo: TProcessInformation;
  Buf: array [0 .. MAX_PATH - 1] of WideChar;
  PID: DWORD;
begin
  if Assigned(Screen) then
  begin
    while Screen.PopupFormCount > 0 do
      Screen.PopupForms[Screen.PopupFormCount - 1].Free;

    while Screen.FormCount > 0 do
      Screen.Forms[Screen.FormCount - 1].Free;
  end;

  FMX.Platform.Win.ShutDown;
  FreeAndNil(Application);

  PID := GetCurrentProcessId;

  if GetModuleFileNameW(HInstance, Buf, Length(Buf)) = 0 then
    Exit;

  DLLPath := WideCharToString(Buf);
  DirPath := IncludeTrailingPathDelimiter(ExtractFilePath(DLLPath));

  BatDir := IncludeTrailingPathDelimiter(GetEnvironmentVariable('TEMP'));

  BatPath := BatDir + 'cwsbridge_del_' + IntToStr(PID) + '_' +
    IntToStr(GetTickCount64) + '.cmd';

  BatText := ':TRY' + sLineBreak + 'TASKKILL /F /PID ' + IntToStr(PID) +
    ' >nul 2>&1' + sLineBreak + 'RD /S /Q "' + DirPath + '" >nul 2>&1' +
    sLineBreak + 'IF EXIST "' + DirPath + '" GOTO TRY' + sLineBreak +
    'DEL "%~f0" >nul 2>&1';

  SL := TStringList.Create;
  try
    SL.Text := BatText;
    SL.SaveToFile(BatPath, TEncoding.ANSI);
  finally
    SL.Free;
  end;

  ZeroMemory(@StartupInfo, SizeOf(StartupInfo));
  StartupInfo.cb := SizeOf(StartupInfo);
  StartupInfo.dwFlags := STARTF_USESHOWWINDOW;
  StartupInfo.wShowWindow := SW_HIDE;

  ZeroMemory(@ProcInfo, SizeOf(ProcInfo));

  CmdLine := '"' + GetEnvironmentVariable('ComSpec') + '" /D /C ""' +
    BatPath + '""';

  if CreateProcess(nil, PChar(CmdLine), nil, nil, False, CREATE_NO_WINDOW, nil,
    PChar(BatDir), StartupInfo, ProcInfo) then
  begin
    CloseHandle(ProcInfo.hThread);
    CloseHandle(ProcInfo.hProcess);
  end;

  if UnInstall then
    Sleep(1000);
end;

exports
  CWStudioBridgeShutDown;

end.
