unit CWSBridge.Icon;

interface

uses
  CWSFMX.WinUI.Icon, CWSBridge.Button, CWSBridge.InfoBadge, CWSBridge.InfoBar,
  CWSBridge.ListView;

type
  ICWSIcon = interface(IUnknown)
    ['{6D5E8B21-4F73-4A90-B2C6-81D3E5F70942}']
    procedure SetGlyph(const AValue: WideString); stdcall;
    procedure SetAccentGlyph(const AValue: WideString); stdcall;
    procedure SetFontFamily(const AValue: WideString); stdcall;
    function SetPathData(const AData, AViewBox: WideString): Boolean; stdcall;
    function SetAccentPathData(const AData: WideString): Boolean; stdcall;
    function LoadFromSvgFile(const AFileName: WideString; ATwoTone: Boolean)
      : Boolean; stdcall;
    procedure SetOffset(X, Y: Single); stdcall;
    procedure Clear; stdcall;
    procedure ClearAccent; stdcall;
    function IsEmpty: Boolean; stdcall;
    function HasAccent: Boolean; stdcall;
    procedure ApplyToButton(const AButton: ICWSButton); stdcall;
    procedure ApplyToInfoBadge(const ABadge: ICWSInfoBadge); stdcall;
    procedure ApplyToInfoBar(const AInfoBar: ICWSInfoBar); stdcall;
    procedure ApplyToListViewItem(const AListView: ICWSListView;
      AIndex: Integer); stdcall;
  end;

  TCWSIcon = class(TInterfacedObject, ICWSIcon)
  private
    FIcon: TCWSFMXIcon;
    function RequireIcon: TCWSFMXIcon;
  public
    constructor Create;
    destructor Destroy; override;

    procedure SetGlyph(const AValue: WideString); stdcall;
    procedure SetAccentGlyph(const AValue: WideString); stdcall;
    procedure SetFontFamily(const AValue: WideString); stdcall;
    function SetPathData(const AData, AViewBox: WideString): Boolean; stdcall;
    function SetAccentPathData(const AData: WideString): Boolean; stdcall;
    function LoadFromSvgFile(const AFileName: WideString; ATwoTone: Boolean)
      : Boolean; stdcall;
    procedure SetOffset(X, Y: Single); stdcall;
    procedure Clear; stdcall;
    procedure ClearAccent; stdcall;
    function IsEmpty: Boolean; stdcall;
    function HasAccent: Boolean; stdcall;
    procedure ApplyToButton(const AButton: ICWSButton); stdcall;
    procedure ApplyToInfoBadge(const ABadge: ICWSInfoBadge); stdcall;
    procedure ApplyToInfoBar(const AInfoBar: ICWSInfoBar); stdcall;
    procedure ApplyToListViewItem(const AListView: ICWSListView;
      AIndex: Integer); stdcall;
  end;

function InitCWSIcon: ICWSIcon; stdcall;

implementation

uses
  System.SysUtils,
  CWSFMX.WinUI.SvgImport;

constructor TCWSIcon.Create;
begin
  inherited Create;
  FIcon := TCWSFMXIcon.Create(nil);
end;

destructor TCWSIcon.Destroy;
begin
  FreeAndNil(FIcon);
  inherited;
end;

function TCWSIcon.RequireIcon: TCWSFMXIcon;
begin
  if FIcon = nil then
    raise Exception.Create('CWStudio icon has been destroyed.');

  Result := FIcon;
end;

procedure TCWSIcon.SetGlyph(const AValue: WideString);
begin
  RequireIcon.Glyph := AValue;
end;

procedure TCWSIcon.SetAccentGlyph(const AValue: WideString);
begin
  RequireIcon.AccentGlyph := AValue;
end;

procedure TCWSIcon.SetFontFamily(const AValue: WideString);
begin
  RequireIcon.FontFamily := AValue;
end;

function TCWSIcon.SetPathData(const AData, AViewBox: WideString): Boolean;
begin
  Result := RequireIcon.SetPathData(AData, AViewBox);
end;

function TCWSIcon.SetAccentPathData(const AData: WideString): Boolean;
begin
  Result := RequireIcon.SetAccentPathData(AData);
end;

function TCWSIcon.LoadFromSvgFile(const AFileName: WideString;
  ATwoTone: Boolean): Boolean;
begin
  if ATwoTone then
    Result := RequireIcon.LoadFromSvgFile(AFileName, scmTwoTone)
  else
    Result := RequireIcon.LoadFromSvgFile(AFileName);
end;

procedure TCWSIcon.SetOffset(X, Y: Single);
begin
  RequireIcon.OffsetX := X;
  RequireIcon.OffsetY := Y;
end;

procedure TCWSIcon.Clear;
begin
  RequireIcon.Clear;
end;

procedure TCWSIcon.ClearAccent;
begin
  RequireIcon.ClearAccent;
end;

function TCWSIcon.IsEmpty: Boolean;
begin
  Result := RequireIcon.IsEmpty;
end;

function TCWSIcon.HasAccent: Boolean;
begin
  Result := RequireIcon.HasAccent;
end;

procedure TCWSIcon.ApplyToButton(const AButton: ICWSButton);
begin
  AssignIconToButton(AButton, RequireIcon);
end;

procedure TCWSIcon.ApplyToInfoBadge(const ABadge: ICWSInfoBadge);
begin
  AssignIconToInfoBadge(ABadge, RequireIcon);
end;

procedure TCWSIcon.ApplyToInfoBar(const AInfoBar: ICWSInfoBar);
begin
  AssignIconToInfoBar(AInfoBar, RequireIcon);
end;

procedure TCWSIcon.ApplyToListViewItem(const AListView: ICWSListView;
  AIndex: Integer);
begin
  AssignIconToListViewItem(AListView, AIndex, RequireIcon);
end;

function InitCWSIcon: ICWSIcon;
begin
  Result := TCWSIcon.Create;
end;

exports
  InitCWSIcon;

end.
