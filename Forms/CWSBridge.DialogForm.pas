unit CWSBridge.DialogForm;

interface

uses
  FMX.Types, FMX.Forms, FMX.Layouts,
  CWSFMX.WinUI.ContentDialog, CWSFMX.WinUI.DialogForm;

type
  ICWSDialogForm = interface(IUnknown)
    ['{C8F3A2D7-5B14-4E69-9A82-1D6F0B7C435E}']
    procedure CreateDialogForm; stdcall;
    procedure DestroyDialogForm; stdcall;
    function GetContentHandle: TFmxObject; stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetTitle(const AValue: WideString); stdcall;
    procedure SetContent(const AValue: WideString); stdcall;
    procedure SetPrimaryButtonText(const AValue: WideString); stdcall;
    procedure SetSecondaryButtonText(const AValue: WideString); stdcall;
    procedure SetCloseButtonText(const AValue: WideString); stdcall;
    procedure SetDefaultButton(AValue: Integer); stdcall;
    procedure SetPrimaryButtonEnabled(AValue: Boolean); stdcall;
    procedure SetSecondaryButtonEnabled(AValue: Boolean); stdcall;
    procedure SetFullSizeDesired(AValue: Boolean); stdcall;
    procedure SetMaxWidth(AValue: Integer); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetTitleColor(AValue: Cardinal); stdcall;
    procedure SetContentColor(AValue: Cardinal); stdcall;
    function Execute(AForm: TFmxObject): Integer; stdcall;
  end;

  TCWSDialogForm = class(TInterfacedObject, ICWSDialogForm)
  private
    FDialogForm: TCWSFMXDialogForm;
    FContentRoot: TLayout;
    function RequireDialogForm: TCWSFMXDialogForm;
    function RequireHostForm(AForm: TFmxObject): TCommonCustomForm;
    function ButtonFromValue(AValue: Integer): TCWSFMXContentDialogButton;
  public
    destructor Destroy; override;

    procedure CreateDialogForm; stdcall;
    procedure DestroyDialogForm; stdcall;
    function GetContentHandle: TFmxObject; stdcall;
    procedure SetSize(AWidth, AHeight: Single); stdcall;
    procedure SetTitle(const AValue: WideString); stdcall;
    procedure SetContent(const AValue: WideString); stdcall;
    procedure SetPrimaryButtonText(const AValue: WideString); stdcall;
    procedure SetSecondaryButtonText(const AValue: WideString); stdcall;
    procedure SetCloseButtonText(const AValue: WideString); stdcall;
    procedure SetDefaultButton(AValue: Integer); stdcall;
    procedure SetPrimaryButtonEnabled(AValue: Boolean); stdcall;
    procedure SetSecondaryButtonEnabled(AValue: Boolean); stdcall;
    procedure SetFullSizeDesired(AValue: Boolean); stdcall;
    procedure SetMaxWidth(AValue: Integer); stdcall;
    procedure SetAnimations(AValue: Boolean); stdcall;
    procedure SetAccentColor(AValue: Cardinal); stdcall;
    procedure SetTitleColor(AValue: Cardinal); stdcall;
    procedure SetContentColor(AValue: Cardinal); stdcall;
    function Execute(AForm: TFmxObject): Integer; stdcall;
  end;

function InitCWSDialogForm: ICWSDialogForm; stdcall;

implementation

uses
  System.SysUtils, System.UITypes,
  FMX.Controls;

destructor TCWSDialogForm.Destroy;
begin
  DestroyDialogForm;
  inherited;
end;

function TCWSDialogForm.RequireDialogForm: TCWSFMXDialogForm;
begin
  if FDialogForm = nil then
    raise Exception.Create('CWStudio dialog form has not been created.');

  Result := FDialogForm;
end;

function TCWSDialogForm.RequireHostForm(AForm: TFmxObject): TCommonCustomForm;
begin
  if AForm = nil then
    raise EArgumentNilException.Create('A host form is required.');

  if not(AForm is TCommonCustomForm) then
    raise EArgumentException.Create('The host object must be an FMX form.');

  Result := TCommonCustomForm(AForm);
end;

function TCWSDialogForm.ButtonFromValue(AValue: Integer)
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

procedure TCWSDialogForm.CreateDialogForm;
begin
  if FDialogForm <> nil then
    raise Exception.Create('CWStudio dialog form has already been created.');

  FDialogForm := TCWSFMXDialogForm.CreateNew(nil);
  try
    FContentRoot := TLayout.Create(FDialogForm);
    FContentRoot.Stored := False;
    FContentRoot.Align := TAlignLayout.Contents;
    FContentRoot.Parent := FDialogForm;
  except
    FreeAndNil(FDialogForm);
    FContentRoot := nil;
    raise;
  end;
end;

procedure TCWSDialogForm.DestroyDialogForm;
begin
  FreeAndNil(FDialogForm);
  FContentRoot := nil;
end;

function TCWSDialogForm.GetContentHandle: TFmxObject;
begin
  if FContentRoot = nil then
    raise Exception.Create('CWStudio dialog form has not been created.');

  Result := FContentRoot;
end;

procedure TCWSDialogForm.SetSize(AWidth, AHeight: Single);
var
  F: TCWSFMXDialogForm;
begin
  if (AWidth <= 0) or (AHeight <= 0) then
    raise EArgumentOutOfRangeException.Create
      ('Dialog form size must be positive.');

  F := RequireDialogForm;
  F.ClientWidth := Round(AWidth);
  F.ClientHeight := Round(AHeight);
end;

procedure TCWSDialogForm.SetTitle(const AValue: WideString);
begin
  RequireDialogForm.Title := AValue;
end;

procedure TCWSDialogForm.SetContent(const AValue: WideString);
begin
  RequireDialogForm.Content := AValue;
end;

procedure TCWSDialogForm.SetPrimaryButtonText(const AValue: WideString);
begin
  RequireDialogForm.PrimaryButtonText := AValue;
end;

procedure TCWSDialogForm.SetSecondaryButtonText(const AValue: WideString);
begin
  RequireDialogForm.SecondaryButtonText := AValue;
end;

procedure TCWSDialogForm.SetCloseButtonText(const AValue: WideString);
begin
  RequireDialogForm.CloseButtonText := AValue;
end;

procedure TCWSDialogForm.SetDefaultButton(AValue: Integer);
begin
  RequireDialogForm.DefaultButton := ButtonFromValue(AValue);
end;

procedure TCWSDialogForm.SetPrimaryButtonEnabled(AValue: Boolean);
begin
  RequireDialogForm.IsPrimaryButtonEnabled := AValue;
end;

procedure TCWSDialogForm.SetSecondaryButtonEnabled(AValue: Boolean);
begin
  RequireDialogForm.IsSecondaryButtonEnabled := AValue;
end;

procedure TCWSDialogForm.SetFullSizeDesired(AValue: Boolean);
begin
  RequireDialogForm.FullSizeDesired := AValue;
end;

procedure TCWSDialogForm.SetMaxWidth(AValue: Integer);
begin
  RequireDialogForm.MaxWidth := AValue;
end;

procedure TCWSDialogForm.SetAnimations(AValue: Boolean);
begin
  RequireDialogForm.Animations := AValue;
end;

procedure TCWSDialogForm.SetAccentColor(AValue: Cardinal);
begin
  RequireDialogForm.AccentColor := TAlphaColor(AValue);
end;

procedure TCWSDialogForm.SetTitleColor(AValue: Cardinal);
begin
  RequireDialogForm.TitleColor := TAlphaColor(AValue);
end;

procedure TCWSDialogForm.SetContentColor(AValue: Cardinal);
begin
  RequireDialogForm.ContentColor := TAlphaColor(AValue);
end;

function TCWSDialogForm.Execute(AForm: TFmxObject): Integer;
begin
  Result := Ord(RequireDialogForm.Execute(RequireHostForm(AForm)));
end;

function InitCWSDialogForm: ICWSDialogForm;
begin
  Result := TCWSDialogForm.Create;
end;

exports
  InitCWSDialogForm;

end.
