unit CWSBridge.AppVersion;

interface

uses
  System.Classes,
  CWSFMX.WinUI.AppVersion;

type
  ICWSAppVersion = interface(IUnknown)
    ['{A7D4E1C8-5B39-4F62-9D10-7C2E8A6B5031}']
    procedure SetFileName(const AValue: WideString); stdcall;
    function GetFileName: WideString; stdcall;
    procedure Refresh; stdcall;
    function IsAvailable: Boolean; stdcall;
    function GetVersion: WideString; stdcall;
    function GetFileVersion: WideString; stdcall;
    function GetProductVersion: WideString; stdcall;
    function GetProductName: WideString; stdcall;
    function GetCompanyName: WideString; stdcall;
    function GetFileDescription: WideString; stdcall;
    function CompareTo(const AVersion: WideString): Integer; stdcall;
  end;

  TCWSAppVersion = class(TInterfacedObject, ICWSAppVersion)
  private
    FAppVersion: TCWSFMXAppVersion;
    function RequireAppVersion: TCWSFMXAppVersion;
  public
    constructor Create;
    destructor Destroy; override;

    procedure SetFileName(const AValue: WideString); stdcall;
    function GetFileName: WideString; stdcall;
    procedure Refresh; stdcall;
    function IsAvailable: Boolean; stdcall;
    function GetVersion: WideString; stdcall;
    function GetFileVersion: WideString; stdcall;
    function GetProductVersion: WideString; stdcall;
    function GetProductName: WideString; stdcall;
    function GetCompanyName: WideString; stdcall;
    function GetFileDescription: WideString; stdcall;
    function CompareTo(const AVersion: WideString): Integer; stdcall;
  end;

function InitCWSAppVersion: ICWSAppVersion; stdcall;

implementation

uses
  System.SysUtils;

constructor TCWSAppVersion.Create;
begin
  inherited Create;
  FAppVersion := TCWSFMXAppVersion.Create(nil);
end;

destructor TCWSAppVersion.Destroy;
begin
  FreeAndNil(FAppVersion);
  inherited;
end;

function TCWSAppVersion.RequireAppVersion: TCWSFMXAppVersion;
begin
  if FAppVersion = nil then
    raise Exception.Create('CWStudio app version reader has been destroyed.');

  Result := FAppVersion;
end;

procedure TCWSAppVersion.SetFileName(const AValue: WideString);
begin
  RequireAppVersion.FileName := AValue;
end;

function TCWSAppVersion.GetFileName: WideString;
begin
  Result := RequireAppVersion.FileName;
end;

procedure TCWSAppVersion.Refresh;
begin
  RequireAppVersion.Refresh;
end;

function TCWSAppVersion.IsAvailable: Boolean;
begin
  Result := RequireAppVersion.IsAvailable;
end;

function TCWSAppVersion.GetVersion: WideString;
begin
  Result := RequireAppVersion.Version;
end;

function TCWSAppVersion.GetFileVersion: WideString;
begin
  Result := RequireAppVersion.FileVersion;
end;

function TCWSAppVersion.GetProductVersion: WideString;
begin
  Result := RequireAppVersion.ProductVersion;
end;

function TCWSAppVersion.GetProductName: WideString;
begin
  Result := RequireAppVersion.ProductName;
end;

function TCWSAppVersion.GetCompanyName: WideString;
begin
  Result := RequireAppVersion.CompanyName;
end;

function TCWSAppVersion.GetFileDescription: WideString;
begin
  Result := RequireAppVersion.FileDescription;
end;

function TCWSAppVersion.CompareTo(const AVersion: WideString): Integer;
begin
  Result := RequireAppVersion.CompareTo(AVersion);
end;

function InitCWSAppVersion: ICWSAppVersion;
begin
  Result := TCWSAppVersion.Create;
end;

exports
  InitCWSAppVersion;

end.
