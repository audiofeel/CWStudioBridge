unit CWSBridge.ContentDialog;

interface

uses
  FMX.Types, FMX.Forms,
  CWSFMX.WinUI.ContentDialog;

type
  ICWSContentDialog = interface(IUnknown)
    ['{B2C7F1A4-6E35-4D89-A023-7C51E9B604D2}']
    procedure SetTitle(const AValue: WideString); stdcall;
    procedure SetContent(const AValue: WideString); stdcall;
    procedure SetPrimaryButtonText(const AValue: WideString); stdcall;
    procedure SetSecondaryButtonText(const AValue: WideString); stdcall;
    procedure SetCloseButtonText(const AValue: WideString); stdcall;
    procedure SetDefaultButton(AValue: Integer); stdcall;
    procedure SetPrimaryButtonEnabled(AValue: Boolean); stdcall;
    procedure SetSecondaryButtonEnabled(AValue: Boolean); stdcall;
    procedure SetContentControl(AControl: TFmxObject); stdcall;
    procedure SetFullSizeDesired(AValue: Boolean); stdcall;
    procedure SetMaxWidth(AValue: Integer); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetTitleColor(AValue: Cardinal); stdcall;
    procedure SetContentColor(AValue: Cardinal); stdcall;
    function ShowModal(AForm: TFmxObject): Integer; stdcall;
  end;

  TCWSContentDialog = class(TInterfacedObject, ICWSContentDialog)
  private
    FDialog: TCWSFMXContentDialog;
    function RequireDialog: TCWSFMXContentDialog;
    function RequireHostForm(AForm: TFmxObject): TCommonCustomForm;
    function ButtonFromValue(AValue: Integer): TCWSFMXContentDialogButton;
  public
    constructor Create;
    destructor Destroy; override;

    procedure SetTitle(const AValue: WideString); stdcall;
    procedure SetContent(const AValue: WideString); stdcall;
    procedure SetPrimaryButtonText(const AValue: WideString); stdcall;
    procedure SetSecondaryButtonText(const AValue: WideString); stdcall;
    procedure SetCloseButtonText(const AValue: WideString); stdcall;
    procedure SetDefaultButton(AValue: Integer); stdcall;
    procedure SetPrimaryButtonEnabled(AValue: Boolean); stdcall;
    procedure SetSecondaryButtonEnabled(AValue: Boolean); stdcall;
    procedure SetContentControl(AControl: TFmxObject); stdcall;
    procedure SetFullSizeDesired(AValue: Boolean); stdcall;
    procedure SetMaxWidth(AValue: Integer); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetTitleColor(AValue: Cardinal); stdcall;
    procedure SetContentColor(AValue: Cardinal); stdcall;
    function ShowModal(AForm: TFmxObject): Integer; stdcall;
  end;

function InitCWSContentDialog: ICWSContentDialog; stdcall;

implementation

uses
  System.SysUtils, System.UITypes,
  FMX.Controls;

constructor TCWSContentDialog.Create;
begin
  inherited Create;
  FDialog := TCWSFMXContentDialog.Create(nil);
end;

destructor TCWSContentDialog.Destroy;
begin
  FreeAndNil(FDialog);
  inherited;
end;

function TCWSContentDialog.RequireDialog: TCWSFMXContentDialog;
begin
  if FDialog = nil then
    raise Exception.Create('CWStudio content dialog has been destroyed.');

  Result := FDialog;
end;

function TCWSContentDialog.RequireHostForm(AForm: TFmxObject)
  : TCommonCustomForm;
begin
  if AForm = nil then
    raise EArgumentNilException.Create('A host form is required.');

  if not(AForm is TCommonCustomForm) then
    raise EArgumentException.Create('The host object must be an FMX form.');

  Result := TCommonCustomForm(AForm);
end;

function TCWSContentDialog.ButtonFromValue(AValue: Integer)
  : TCWSFMXContentDialogButton;
begin
  case AValue of
    0:
      Result := cdbNone;
    1:
      Result := cdbPrimary;
    2:
      Result := cdbSecondary;
    3:
      Result := cdbClose;
  else
    raise EArgumentOutOfRangeException.Create('Invalid content dialog button.');
  end;
end;

procedure TCWSContentDialog.SetTitle(const AValue: WideString);
begin
  RequireDialog.Title := AValue;
end;

procedure TCWSContentDialog.SetContent(const AValue: WideString);
begin
  RequireDialog.Content := AValue;
end;

procedure TCWSContentDialog.SetPrimaryButtonText(const AValue: WideString);
begin
  RequireDialog.PrimaryButtonText := AValue;
end;

procedure TCWSContentDialog.SetSecondaryButtonText(const AValue: WideString);
begin
  RequireDialog.SecondaryButtonText := AValue;
end;

procedure TCWSContentDialog.SetCloseButtonText(const AValue: WideString);
begin
  RequireDialog.CloseButtonText := AValue;
end;

procedure TCWSContentDialog.SetDefaultButton(AValue: Integer);
begin
  RequireDialog.DefaultButton := ButtonFromValue(AValue);
end;

procedure TCWSContentDialog.SetPrimaryButtonEnabled(AValue: Boolean);
begin
  RequireDialog.IsPrimaryButtonEnabled := AValue;
end;

procedure TCWSContentDialog.SetSecondaryButtonEnabled(AValue: Boolean);
begin
  RequireDialog.IsSecondaryButtonEnabled := AValue;
end;

procedure TCWSContentDialog.SetContentControl(AControl: TFmxObject);
begin
  if AControl = nil then
  begin
    RequireDialog.ContentControl := nil;
    Exit;
  end;

  if not(AControl is TControl) then
    raise EArgumentException.Create
      ('The content object must be an FMX control.');

  RequireDialog.ContentControl := TControl(AControl);
end;

procedure TCWSContentDialog.SetFullSizeDesired(AValue: Boolean);
begin
  RequireDialog.FullSizeDesired := AValue;
end;

procedure TCWSContentDialog.SetMaxWidth(AValue: Integer);
begin
  RequireDialog.MaxWidth := AValue;
end;

procedure TCWSContentDialog.SetAnimations(AValue: Boolean);
begin
  RequireDialog.Animations := AValue;
end;

procedure TCWSContentDialog.SetAccentColor(AValue: Cardinal);
begin
  RequireDialog.AccentColor := TAlphaColor(AValue);
end;

procedure TCWSContentDialog.SetTitleColor(AValue: Cardinal);
begin
  RequireDialog.TitleColor := TAlphaColor(AValue);
end;

procedure TCWSContentDialog.SetContentColor(AValue: Cardinal);
begin
  RequireDialog.ContentColor := TAlphaColor(AValue);
end;

function TCWSContentDialog.ShowModal(AForm: TFmxObject): Integer;
begin
  Result := Ord(RequireDialog.ShowModal(RequireHostForm(AForm)));
end;

function InitCWSContentDialog: ICWSContentDialog;
begin
  Result := TCWSContentDialog.Create;
end;

exports
  InitCWSContentDialog;

end.
