
#if VER < 0x07010100
  #error CWStudioBridge requires Inno Setup version 7.1.1 or higher to compile.
#endif

[Code]
type
  TFmxObject = NativeInt;

// =============================================================================
// Forms
// =============================================================================
const
  CWS_THEME_SYSTEM = 0;
  CWS_THEME_LIGHT  = 1;
  CWS_THEME_DARK   = 2;

  CWS_BACKDROP_NONE     = 0;
  CWS_BACKDROP_MICA     = 1;
  CWS_BACKDROP_MICA_ALT = 2;
  CWS_BACKDROP_ACRYLIC  = 3;

  CWS_BORDER_SYSTEM = 0;
  CWS_BORDER_NONE   = 1;
  CWS_BORDER_CUSTOM = 2;

  CWS_BORDERICON_MINIMIZE = $01;
  CWS_BORDERICON_MAXIMIZE = $02;

  CWS_CORNERS_DEFAULT     = 0;
  CWS_CORNERS_SQUARE      = 1;
  CWS_CORNERS_ROUND       = 2;
  CWS_CORNERS_ROUND_SMALL = 3;

  CWS_ALIGN_NONE   = 0;
  CWS_ALIGN_TOP    = 1;
  CWS_ALIGN_LEFT   = 5;
  CWS_ALIGN_RIGHT  = 9;
  CWS_ALIGN_BOTTOM = 13;
  CWS_ALIGN_CLIENT = 21;

  CWS_ANCHOR_LEFT   = 1;
  CWS_ANCHOR_TOP    = 2;
  CWS_ANCHOR_RIGHT  = 4;
  CWS_ANCHOR_BOTTOM = 8;

  CWS_XY_FOCUS_AUTO     = 0;
  CWS_XY_FOCUS_ENABLED  = 1;
  CWS_XY_FOCUS_DISABLED = 2;

  CWS_FONT_WEIGHT_THIN        = 0;
  CWS_FONT_WEIGHT_ULTRALIGHT  = 1;
  CWS_FONT_WEIGHT_LIGHT       = 2;
  CWS_FONT_WEIGHT_SEMILIGHT   = 3;
  CWS_FONT_WEIGHT_REGULAR     = 4;
  CWS_FONT_WEIGHT_MEDIUM      = 5;
  CWS_FONT_WEIGHT_SEMIBOLD    = 6;
  CWS_FONT_WEIGHT_BOLD        = 7;
  CWS_FONT_WEIGHT_ULTRABOLD   = 8;
  CWS_FONT_WEIGHT_BLACK       = 9;
  CWS_FONT_WEIGHT_ULTRABLACK  = 10;

  CWS_SCROLL_CONTENT_STRETCH = 0;
  CWS_SCROLL_CONTENT_LEFT    = 1;
  CWS_SCROLL_CONTENT_CENTER  = 2;
  CWS_SCROLL_CONTENT_RIGHT   = 3;

// ICWSForm --------------------------------------------------------------------
type
  ICWSForm = interface(IUnknown)
    '{8A15C69D-1C61-4D17-AE34-0F877C3E21A8}'
    procedure CreateForm(HostHWND: HWND);
    procedure Show;
    procedure Hide;
    procedure DestroyForm;
    procedure SetTheme(ATheme: Integer);
    function GetTheme: Integer;
    procedure SetOnThemeChanged(ACallback: NativeInt);
    procedure SetOnDeviceRestored(ACallback: NativeInt);
    procedure SetBackdrop(ABackdrop: Integer);
    function GetBackdrop: Integer;
    procedure SetUseThemeBackground(AValue: Boolean);
    function GetUseThemeBackground: Boolean;
    procedure SetAccentColor(AColor: Cardinal);
    procedure ResetAccentColor;
    procedure SetBorderKind(AKind: Integer);
    function GetBorderKind: Integer;
    procedure SetBorderColor(AColor: Cardinal);
    function GetBorderColor: Cardinal;
    procedure SetCorners(ACorners: Integer);
    function GetCorners: Integer;
    procedure SetResizable(AValue: Boolean);
    function GetResizable: Boolean;
    procedure SetStayOnTop(AValue: Boolean);
    procedure SetBorderIcons(AValue: Integer);
    function GetBorderIcons: Integer;
    procedure SetXYFocusKeyboardNavigation(AValue: Integer);
    function GetXYFocusKeyboardNavigation: Integer;
    function IsDarkTheme: Boolean;
    function IsBackdropActive: Boolean;
    function IsCustomChromeActive: Boolean;
    function Handle: TFmxObject;
    function HandleHWND: HWND;
  end;

function InitCWSFormHandle: ICWSForm;
  external 'InitCWSFormHandle@files:CWStudioBridge.dll stdcall delayload';

// ICWSContentDialog -----------------------------------------------------------------
const
  CWS_DIALOG_RESULT_NONE      = 0;
  CWS_DIALOG_RESULT_PRIMARY   = 1;
  CWS_DIALOG_RESULT_SECONDARY = 2;

  CWS_DIALOG_BUTTON_NONE      = 0;
  CWS_DIALOG_BUTTON_PRIMARY   = 1;
  CWS_DIALOG_BUTTON_SECONDARY = 2;
  CWS_DIALOG_BUTTON_CLOSE     = 3;

type
  ICWSContentDialog = interface(IUnknown)
    '{B2C7F1A4-6E35-4D89-A023-7C51E9B604D2}'
    procedure SetTitle(const AValue: WideString);
    procedure SetContent(const AValue: WideString);
    procedure SetPrimaryButtonText(const AValue: WideString);
    procedure SetSecondaryButtonText(const AValue: WideString);
    procedure SetCloseButtonText(const AValue: WideString);
    procedure SetDefaultButton(AValue: Integer);
    procedure SetPrimaryButtonEnabled(AValue: Boolean);
    procedure SetSecondaryButtonEnabled(AValue: Boolean);
    procedure SetContentControl(AControl: TFmxObject);
    procedure SetFullSizeDesired(AValue: Boolean);
    procedure SetMaxWidth(AValue: Integer);
    procedure SetAnimations(AValue: Boolean);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetTitleColor(AValue: Cardinal);
    procedure SetContentColor(AValue: Cardinal);
    function ShowModal(AForm: TFmxObject): Integer;
  end;

function InitCWSContentDialog: ICWSContentDialog;
  external 'InitCWSContentDialog@files:CWStudioBridge.dll stdcall delayload';

// ICWSDialogForm ---------------------------------------------------------------
type
  ICWSDialogForm = interface(IUnknown)
    '{C8F3A2D7-5B14-4E69-9A82-1D6F0B7C435E}'
    procedure CreateDialogForm;
    procedure DestroyDialogForm;
    function GetContentHandle: TFmxObject;
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetTitle(const AValue: WideString);
    procedure SetContent(const AValue: WideString);
    procedure SetPrimaryButtonText(const AValue: WideString);
    procedure SetSecondaryButtonText(const AValue: WideString);
    procedure SetCloseButtonText(const AValue: WideString);
    procedure SetDefaultButton(AValue: Integer);
    procedure SetPrimaryButtonEnabled(AValue: Boolean);
    procedure SetSecondaryButtonEnabled(AValue: Boolean);
    procedure SetFullSizeDesired(AValue: Boolean);
    procedure SetMaxWidth(AValue: Integer);
    procedure SetAnimations(AValue: Boolean);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetTitleColor(AValue: Cardinal);
    procedure SetContentColor(AValue: Cardinal);
    function Execute(AForm: TFmxObject): Integer;
  end;

function InitCWSDialogForm: ICWSDialogForm;
  external 'InitCWSDialogForm@files:CWStudioBridge.dll stdcall delayload';

// ICWSSystemMenu -------------------------------------------------------------
type
  ICWSSystemMenu = interface(IUnknown)
    '{41E76D2A-9C53-4B18-A6D0-2F85C1E739B4}'
    function AddItem(const ACaption, AShortcutText, AGlyph: WideString;
      ACallback: NativeInt): Integer;
    function AddSeparator: Integer;
    procedure SetItemCaption(AIndex: Integer;
      const ACaption: WideString);
    procedure SetItemShortcutText(AIndex: Integer;
      const AShortcutText: WideString);
    procedure SetItemGlyph(AIndex: Integer; const AGlyph: WideString);
    procedure SetItemEnabled(AIndex: Integer; AValue: Boolean);
    procedure SetItemVisible(AIndex: Integer; AValue: Boolean);
    procedure SetItemChecked(AIndex: Integer; AValue: Boolean);
    procedure ClearItems;
    function GetItemCount: Integer;
    procedure SetActive(AValue: Boolean);
    function GetActive: Boolean;
  end;

function InitCWSSystemMenu(AForm: TFmxObject): ICWSSystemMenu;
  external 'InitCWSSystemMenu@files:CWStudioBridge.dll stdcall delayload';

// ICWSTitleBar -------------------------------------------------------------
const
  CWS_TITLEBAR_HEIGHT_STANDARD = 0;
  CWS_TITLEBAR_HEIGHT_TALL     = 1;
  CWS_TITLEBAR_HEIGHT_CUSTOM   = 2;

  CWS_TITLEBAR_ALIGN_LEFT   = 0;
  CWS_TITLEBAR_ALIGN_CENTER = 1;

  CWS_TITLEBAR_BUTTON_RIGHT = 0;
  CWS_TITLEBAR_BUTTON_LEFT  = 1;

type
  ICWSTitleBar = interface(IUnknown)
    '{E42B6D91-7C35-4F08-A6D2-9B51E3C70482}'
    procedure SetTitle(const AValue: WideString);
    procedure SetShowTitle(AValue: Boolean);
    procedure SetShowIcon(AValue: Boolean);
    procedure SetTitleAlignment(AValue: Integer);
    procedure SetHeightMode(AValue: Integer);
    procedure SetHeight(AValue: Single);
    procedure SetShowMinimizeButton(AValue: Boolean);
    procedure SetShowMaximizeButton(AValue: Boolean);
    procedure SetShowCloseButton(AValue: Boolean);
    procedure SetIconFontFamily(const AValue: WideString);
    procedure SetButtonSpacing(AValue: Single);
    function AddButton(const AGlyph, AHint, AFontFamily: WideString;
      AWidth: Single; APosition: Integer; ACallback: NativeInt)
      : Integer;
    procedure RemoveButton(AIndex: Integer);
    procedure ClearButtons;
    function GetButtonCount: Integer;
    procedure SetButtonGlyph(AIndex: Integer;
      const AGlyph: WideString);
    procedure SetButtonFontFamily(AIndex: Integer;
      const AFontFamily: WideString);
    procedure SetButtonFontSize(AIndex: Integer; AFontSize: Single);
    procedure SetButtonHint(AIndex: Integer; const AHint: WideString);
    procedure SetButtonWidth(AIndex: Integer; AWidth: Single);
    procedure SetButtonPosition(AIndex: Integer; APosition: Integer);
    procedure SetButtonVisible(AIndex: Integer; AValue: Boolean);
    procedure SetButtonEnabled(AIndex: Integer; AValue: Boolean);
  end;

function InitCWSTitleBar(AForm: TFmxObject): ICWSTitleBar;
  external 'InitCWSTitleBar@files:CWStudioBridge.dll stdcall delayload';

// =============================================================================
// Buttons
// =============================================================================
const
  CWS_MODAL_RESULT_NONE       = 0;
  CWS_MODAL_RESULT_OK         = 1;
  CWS_MODAL_RESULT_CANCEL     = 2;
  CWS_MODAL_RESULT_ABORT      = 3;
  CWS_MODAL_RESULT_RETRY      = 4;
  CWS_MODAL_RESULT_IGNORE     = 5;
  CWS_MODAL_RESULT_YES        = 6;
  CWS_MODAL_RESULT_NO         = 7;
  CWS_MODAL_RESULT_CLOSE      = 8;
  CWS_MODAL_RESULT_HELP       = 9;
  CWS_MODAL_RESULT_TRY_AGAIN  = 10;
  CWS_MODAL_RESULT_CONTINUE   = 11;
  CWS_MODAL_RESULT_ALL        = 12;
  CWS_MODAL_RESULT_NO_TO_ALL  = 13;
  CWS_MODAL_RESULT_YES_TO_ALL = 14;

// ICWSButton ------------------------------------------------------------------
const
  CWS_BUTTON_STYLE_STANDARD = 0;
  CWS_BUTTON_STYLE_ACCENT   = 1;
  CWS_BUTTON_STYLE_SUBTLE   = 2;

  CWS_BUTTON_ICON_POSITION_LEFT   = 0;
  CWS_BUTTON_ICON_POSITION_TOP    = 1;
  CWS_BUTTON_ICON_POSITION_RIGHT  = 2;
  CWS_BUTTON_ICON_POSITION_BOTTOM = 3;

type
  ICWSButton = interface(IUnknown)
    '{A54ED94C-7F2B-4A66-9B9B-847E0E2A3D75}'
    procedure CreateButton(AParent: NativeInt);
    procedure DestroyButton;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetText(const AValue: WideString);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetButtonStyle(AValue: Integer);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetFillColor(AValue: Cardinal);
    procedure SetHoverFillColor(AValue: Cardinal);
    procedure SetPressedFillColor(AValue: Cardinal);
    procedure SetBorderColor(AValue: Cardinal);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetOpaqueFill(AValue: Boolean);
    procedure SetOpaqueFillColor(AValue: Cardinal);
    procedure SetIconSize(AValue: Single);
    procedure SetIconPosition(AValue: Integer);
    procedure SetIconSpacing(AValue: Single);
    procedure SetDefault(AValue: Boolean);
    procedure SetCancel(AValue: Boolean);
    procedure SetModalResult(AValue: Integer);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
    procedure SetOnClick(ACallback: NativeInt);
    procedure Click;
  end;

function InitCWSButton: ICWSButton;
  external 'InitCWSButton@files:CWStudioBridge.dll stdcall delayload';

// ICWSDropDownButton ----------------------------------------------------------
type
  ICWSDropDownButton = interface(IUnknown)
    '{CD7AEF72-CCB0-41C9-91E8-8D5D0F153CBD}'
    procedure CreateDropDownButton(AParent: NativeInt);
    procedure DestroyDropDownButton;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetText(const AValue: WideString);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetButtonStyle(AValue: Integer);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetFillColor(AValue: Cardinal);
    procedure SetHoverFillColor(AValue: Cardinal);
    procedure SetPressedFillColor(AValue: Cardinal);
    procedure SetBorderColor(AValue: Cardinal);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetOpaqueFill(AValue: Boolean);
    procedure SetOpaqueFillColor(AValue: Cardinal);
    procedure SetIconSize(AValue: Single);
    procedure SetIconPosition(AValue: Integer);
    procedure SetIconSpacing(AValue: Single);
    procedure AddMenuItem(const AText: WideString;
      ACallback: NativeInt);
    procedure AddMenuSeparator;
    procedure DropDown(AKeyboard: Boolean);
    procedure CloseUp;
    function IsDroppedDown: Boolean;
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
    procedure SetOnClick(ACallback: NativeInt);
    procedure Click;
  end;

function InitCWSDropDownButton: ICWSDropDownButton;
  external 'InitCWSDropDownButton@files:CWStudioBridge.dll stdcall delayload';

// ICWSHyperlinkButton ---------------------------------------------------------
type
  ICWSHyperlinkButton = interface(IUnknown)
    '{4F7AA6AD-63B6-4D0A-9E9C-93D02AFB95BC}'
    procedure CreateHyperlinkButton(AParent: NativeInt);
    procedure DestroyHyperlinkButton;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetText(const AValue: WideString);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetNavigateUri(const AValue: WideString);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetFillColor(AValue: Cardinal);
    procedure SetHoverFillColor(AValue: Cardinal);
    procedure SetPressedFillColor(AValue: Cardinal);
    procedure SetBorderColor(AValue: Cardinal);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetOpaqueFill(AValue: Boolean);
    procedure SetOpaqueFillColor(AValue: Cardinal);
    procedure SetIconSize(AValue: Single);
    procedure SetIconPosition(AValue: Integer);
    procedure SetIconSpacing(AValue: Single);
    procedure SetDefault(AValue: Boolean);
    procedure SetCancel(AValue: Boolean);
    procedure SetModalResult(AValue: Integer);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
    procedure SetOnClick(ACallback: NativeInt);
    procedure Click;
  end;

function InitCWSHyperlinkButton: ICWSHyperlinkButton;
  external 'InitCWSHyperlinkButton@files:CWStudioBridge.dll stdcall delayload';

// ICWSRailButton --------------------------------------------------------------
const
  CWS_RAIL_BUTTON_SIZE_COMPACT  = 0;
  CWS_RAIL_BUTTON_SIZE_STANDARD = 1;
  CWS_RAIL_BUTTON_SIZE_LARGE    = 2;
  CWS_RAIL_BUTTON_SIZE_CUSTOM   = 3;

  CWS_RAIL_BUTTON_PILL_POSITION_LEFT   = 0;
  CWS_RAIL_BUTTON_PILL_POSITION_TOP    = 1;
  CWS_RAIL_BUTTON_PILL_POSITION_RIGHT  = 2;
  CWS_RAIL_BUTTON_PILL_POSITION_BOTTOM = 3;
  CWS_RAIL_BUTTON_PILL_POSITION_NONE   = 4;

type
  ICWSRailButton = interface(IUnknown)
    '{D9AC4F72-8E31-4B65-A27D-5C8193F04E26}'
    procedure CreateRailButton(AParent: NativeInt);
    procedure DestroyRailButton;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetText(const AValue: WideString);
    procedure SetIconGlyph(const AValue: WideString);
    procedure SetIconFontFamily(const AValue: WideString);
    procedure SetSelectedIconGlyph(const AValue: WideString);
    procedure SetSelectedIconFontFamily(const AValue: WideString);
    procedure SetGroupName(const AValue: WideString);
    procedure SetSelected(AValue: Boolean);
    function GetSelected: Boolean;
    procedure SetButtonSize(AValue: Integer);
    procedure SetPillPosition(AValue: Integer);
    procedure SetHideTextWhenSelected(AValue: Boolean);
    procedure SetIconSize(AValue: Single);
    procedure SetFontSize(AValue: Single);
    procedure SetShowBadge(AValue: Boolean);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetAnimations(AValue: Boolean);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
    procedure SetOnClick(ACallback: NativeInt);
    procedure SetOnSelectedChanged(ACallback: NativeInt);
    procedure Click;
  end;

function InitCWSRailButton: ICWSRailButton;
  external 'InitCWSRailButton@files:CWStudioBridge.dll stdcall delayload';

// ICWSRepeatButton ------------------------------------------------------------
type
  ICWSRepeatButton = interface(IUnknown)
    '{F85F4A73-7DA9-49D8-9D7C-4D0AE9D8392B}'
    procedure CreateRepeatButton(AParent: NativeInt);
    procedure DestroyRepeatButton;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetText(const AValue: WideString);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetButtonStyle(AValue: Integer);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetFillColor(AValue: Cardinal);
    procedure SetHoverFillColor(AValue: Cardinal);
    procedure SetPressedFillColor(AValue: Cardinal);
    procedure SetBorderColor(AValue: Cardinal);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetOpaqueFill(AValue: Boolean);
    procedure SetOpaqueFillColor(AValue: Cardinal);
    procedure SetIconSize(AValue: Single);
    procedure SetIconPosition(AValue: Integer);
    procedure SetIconSpacing(AValue: Single);
    procedure SetDelay(AValue: Integer);
    procedure SetInterval(AValue: Integer);
    procedure SetDefault(AValue: Boolean);
    procedure SetCancel(AValue: Boolean);
    procedure SetModalResult(AValue: Integer);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
    procedure SetOnClick(ACallback: NativeInt);
    procedure Click;
  end;

function InitCWSRepeatButton: ICWSRepeatButton;
  external 'InitCWSRepeatButton@files:CWStudioBridge.dll stdcall delayload';

// ICWSSplitButton -------------------------------------------------------------
type
  ICWSSplitButton = interface(IUnknown)
    '{6A2E53C1-1D29-4F86-9C67-2F9A6B8C41D0}'
    procedure CreateSplitButton(AParent: NativeInt);
    procedure DestroySplitButton;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetText(const AValue: WideString);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetFillColor(AValue: Cardinal);
    procedure SetHoverFillColor(AValue: Cardinal);
    procedure SetPressedFillColor(AValue: Cardinal);
    procedure SetBorderColor(AValue: Cardinal);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetOpaqueFill(AValue: Boolean);
    procedure SetOpaqueFillColor(AValue: Cardinal);
    procedure SetIconSize(AValue: Single);
    procedure SetIconPosition(AValue: Integer);
    procedure SetIconSpacing(AValue: Single);
    procedure SetDefault(AValue: Boolean);
    procedure SetCancel(AValue: Boolean);
    procedure SetModalResult(AValue: Integer);
    procedure AddMenuItem(const AText: WideString;
      ACallback: NativeInt);
    procedure AddMenuSeparator;
    procedure DropDown(AKeyboard: Boolean);
    procedure CloseUp;
    function IsDroppedDown: Boolean;
    function AddGridItem(const AText: WideString): Integer;
    procedure ClearGridItems;
    function GetGridItemCount: Integer;
    procedure SetGridColumns(AValue: Integer);
    procedure SetGridItemSize(AValue: Single);
    procedure SetGridIconSize(AValue: Single);
    procedure SetGridItemIndex(AValue: Integer);
    function GetGridItemIndex: Integer;
    procedure SetShowSelectedItem(AValue: Boolean);
    procedure SetGridItemText(AIndex: Integer;
      const AText: WideString);
    procedure SetGridItemColor(AIndex: Integer;
      AColor: Cardinal);
    procedure SetGridItemIconColor(AIndex: Integer;
      AColor: Cardinal);
    procedure SetGridItemEnabled(AIndex: Integer;
      AValue: Boolean);
    procedure SetGridItemTag(AIndex: Integer;
      AValue: NativeInt);
    function GetGridItemTag(AIndex: Integer): NativeInt;
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
    procedure SetOnClick(ACallback: NativeInt);
    procedure SetOnGridItemClick(ACallback: NativeInt);
    procedure Click;
  end;

function InitCWSSplitButton: ICWSSplitButton;
  external 'InitCWSSplitButton@files:CWStudioBridge.dll stdcall delayload';

// ICWSToggleButton ------------------------------------------------------------
const
  CWS_TOGGLE_STATE_UNCHECKED = 0;
  CWS_TOGGLE_STATE_CHECKED   = 1;
  CWS_TOGGLE_STATE_GRAYED    = 2;

type
  ICWSToggleButton = interface(IUnknown)
    '{DBB3F9C6-6B28-4C23-B4DB-3BFA8A8B241F}'
    procedure CreateToggleButton(AParent: NativeInt);
    procedure DestroyToggleButton;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetText(const AValue: WideString);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetButtonStyle(AValue: Integer);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetFillColor(AValue: Cardinal);
    procedure SetHoverFillColor(AValue: Cardinal);
    procedure SetPressedFillColor(AValue: Cardinal);
    procedure SetBorderColor(AValue: Cardinal);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetOpaqueFill(AValue: Boolean);
    procedure SetOpaqueFillColor(AValue: Cardinal);
    procedure SetIconSize(AValue: Single);
    procedure SetIconPosition(AValue: Integer);
    procedure SetIconSpacing(AValue: Single);
    procedure SetDefault(AValue: Boolean);
    procedure SetCancel(AValue: Boolean);
    procedure SetModalResult(AValue: Integer);
    procedure SetAllowGrayed(AValue: Boolean);
    procedure SetState(AValue: Integer);
    function GetState: Integer;
    procedure SetChecked(AValue: Boolean);
    function GetChecked: Boolean;
    procedure SetOnChange(ACallback: NativeInt);
    procedure SetOnClick(ACallback: NativeInt);
    procedure Toggle;
    procedure Click;
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSToggleButton: ICWSToggleButton;
  external 'InitCWSToggleButton@files:CWStudioBridge.dll stdcall delayload';

// ICWSToggleSplitButton -------------------------------------------------------
type
  ICWSToggleSplitButton = interface(IUnknown)
    '{B7D52B3E-2A6C-4D91-8F37-6A2E4C0B9D15}'
    procedure CreateToggleSplitButton(AParent: NativeInt);
    procedure DestroyToggleSplitButton;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetText(const AValue: WideString);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetFillColor(AValue: Cardinal);
    procedure SetHoverFillColor(AValue: Cardinal);
    procedure SetPressedFillColor(AValue: Cardinal);
    procedure SetBorderColor(AValue: Cardinal);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetOpaqueFill(AValue: Boolean);
    procedure SetOpaqueFillColor(AValue: Cardinal);
    procedure SetIconSize(AValue: Single);
    procedure SetIconPosition(AValue: Integer);
    procedure SetIconSpacing(AValue: Single);
    procedure SetDefault(AValue: Boolean);
    procedure SetCancel(AValue: Boolean);
    procedure SetModalResult(AValue: Integer);
    procedure SetChecked(AValue: Boolean);
    function GetChecked: Boolean;
    procedure SetCheckOnGridSelect(AValue: Boolean);
    function GetCheckOnGridSelect: Boolean;
    procedure AddMenuItem(const AText: WideString;
      ACallback: NativeInt);
    procedure AddMenuSeparator;
    procedure DropDown(AKeyboard: Boolean);
    procedure CloseUp;
    function IsDroppedDown: Boolean;
    function AddGridItem(const AText: WideString): Integer;
    procedure ClearGridItems;
    function GetGridItemCount: Integer;
    procedure SetGridColumns(AValue: Integer);
    procedure SetGridItemSize(AValue: Single);
    procedure SetGridIconSize(AValue: Single);
    procedure SetGridItemIndex(AValue: Integer);
    function GetGridItemIndex: Integer;
    procedure SetShowSelectedItem(AValue: Boolean);
    procedure SetGridItemText(AIndex: Integer;
      const AText: WideString);
    procedure SetGridItemColor(AIndex: Integer;
      AColor: Cardinal);
    procedure SetGridItemIconColor(AIndex: Integer;
      AColor: Cardinal);
    procedure SetGridItemEnabled(AIndex: Integer;
      AValue: Boolean);
    procedure SetGridItemTag(AIndex: Integer;
      AValue: NativeInt);
    function GetGridItemTag(AIndex: Integer): NativeInt;
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
    procedure SetOnClick(ACallback: NativeInt);
    procedure SetOnChange(ACallback: NativeInt);
    procedure SetOnGridItemClick(ACallback: NativeInt);
    procedure Click;
  end;

function InitCWSToggleSplitButton: ICWSToggleSplitButton;
  external 'InitCWSToggleSplitButton@files:CWStudioBridge.dll stdcall delayload';

// =============================================================================
// Containers
// =============================================================================

// ICWSAcrylicPanel ----- ------------------------------------------------------
const
  CWS_ACRYLIC_DEFAULT_BLUR_RADIUS = 30;
  CWS_ACRYLIC_MAX_BLUR_RADIUS     = 250;

type
  ICWSAcrylicPanel = interface(IUnknown)
    '{A73E8C15-2D64-4F91-B5A7-6C3D9E204851}'
    procedure CreateAcrylicPanel(AParent: NativeInt);
    procedure DestroyAcrylicPanel;
    function GetHandle: TFmxObject;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetPadding(ALeft, ATop, ARight, ABottom: Single);
    procedure SetXYFocusKeyboardNavigation(AValue: Integer);
    procedure SetSurface(AValue: Integer);
    procedure SetFillColor(AValue: Cardinal);
    procedure SetBorderColor(AValue: Cardinal);
    procedure SetCornerRadius(AValue: Single);
    procedure SetBorderThickness(AValue: Single);
    procedure SetCornerSmoothing(AValue: Single);
    procedure SetClipChildren(AValue: Boolean);
    procedure SetShadow(AValue: Integer);
    procedure SetBackdropSource(AValue: NativeInt);
    procedure SetBlurRadius(AValue: Single);
    function GetBlurRadius: Single;
    procedure InvalidateBackdrop;
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSAcrylicPanel: ICWSAcrylicPanel;
  external 'InitCWSAcrylicPanel@files:CWStudioBridge.dll stdcall delayload';

// ICWSExpander ----- ----------------------------------------------------------
const
  CWS_EXPAND_DIRECTION_DOWN  = 0;
  CWS_EXPAND_DIRECTION_UP    = 1;
  CWS_EXPANDER_HEADER_HEIGHT = 48;

type
  ICWSExpander = interface(IUnknown)
    '{A62E4F91-7C35-4B18-9D02-E6A1C8F57340}'
    procedure CreateExpander(AParent: NativeInt);
    procedure DestroyExpander;
    function GetHandle: TFmxObject;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetPadding(ALeft, ATop, ARight, ABottom: Single);
    procedure SetHeader(const AValue: WideString);
    procedure SetIsExpanded(AValue: Boolean);
    function GetIsExpanded: Boolean;
    procedure Toggle;
    procedure SetExpandDirection(AValue: Integer);
    procedure SetAnimations(AValue: Boolean);
    procedure SetContentHeight(AValue: Single);
    procedure SetHeaderFillColor(AValue: Cardinal);
    procedure SetContentFillColor(AValue: Cardinal);
    procedure SetBorderColor(AValue: Cardinal);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetOnExpanding(ACallback: NativeInt);
    procedure SetOnCollapsed(ACallback: NativeInt);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSExpander: ICWSExpander;
  external 'InitCWSExpander@files:CWStudioBridge.dll stdcall delayload';

// ICWSPanel ----- -------------------------------------------------------------
const
  CWS_PANEL_SURFACE_NONE  = 0;
  CWS_PANEL_SURFACE_CARD  = 1;
  CWS_PANEL_SURFACE_LAYER = 2;

  CWS_PANEL_SHADOW_NONE   = 0;
  CWS_PANEL_SHADOW_FLYOUT = 1;
  CWS_PANEL_SHADOW_DIALOG = 2;

type
  ICWSPanel = interface(IUnknown)
    '{F28D9A61-3C74-4E80-91B6-A5D2C7E34052}'
    procedure CreatePanel(AParent: NativeInt);
    procedure DestroyPanel;
    function GetHandle: TFmxObject;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetPadding(ALeft, ATop, ARight, ABottom: Single);
    procedure SetXYFocusKeyboardNavigation(AValue: Integer);
    procedure SetSurface(AValue: Integer);
    procedure SetFillColor(AValue: Cardinal);
    procedure SetBorderColor(AValue: Cardinal);
    procedure SetCornerRadius(AValue: Single);
    procedure SetBorderThickness(AValue: Single);
    procedure SetCornerSmoothing(AValue: Single);
    procedure SetClipChildren(AValue: Boolean);
    procedure SetShadow(AValue: Integer);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSPanel: ICWSPanel;
  external 'InitCWSPanel@files:CWStudioBridge.dll stdcall delayload';

// ICWSScrollBox ----- ---------------------------------------------------------
const
  CWS_SCROLL_DIRECTIONS_BOTH       = 0;
  CWS_SCROLL_DIRECTIONS_HORIZONTAL = 1;
  CWS_SCROLL_DIRECTIONS_VERTICAL   = 2;

type
  ICWSScrollBox = interface(IUnknown)
    '{D5B2A781-9C46-4E20-BF83-6A17D4C9502E}'
    procedure CreateScrollBox(AParent: NativeInt);
    procedure DestroyScrollBox;
    function GetHandle: TFmxObject;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetPadding(ALeft, ATop, ARight, ABottom: Single);
    procedure SetScrollDirections(AValue: Integer);
    procedure SetShowScrollBars(AValue: Boolean);
    procedure SetSmoothScrolling(AValue: Boolean);
    procedure SetScrollPosition(AVertical: Boolean; APosition: Single);
    function GetScrollPosition(AVertical: Boolean): Single;
    function GetScrollRange(AVertical: Boolean): Single;
    procedure ScrollBy(Dx, Dy: Single);
    procedure BringIntoView(AControl: NativeInt);
    procedure SetContentMaxWidth(AValue: Single);
    procedure SetContentAlignment(AValue: Integer);
    procedure SetSurface(AValue: Integer);
    procedure SetFillColor(AValue: Cardinal);
    procedure SetBorderColor(AValue: Cardinal);
    procedure SetCornerRadius(AValue: Single);
    procedure SetBorderThickness(AValue: Single);
    procedure SetClipChildren(AValue: Boolean);
    procedure SetTabStop(AValue: Boolean);
    procedure SetXYFocusKeyboardNavigation(AValue: Integer);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSScrollBox: ICWSScrollBox;
  external 'InitCWSScrollBox@files:CWStudioBridge.dll stdcall delayload';

// ICWSSettingsCard ----- ------------------------------------------------------
const
  CWS_SETTINGS_CONTENT_RIGHT    = 0;
  CWS_SETTINGS_CONTENT_LEFT     = 1;
  CWS_SETTINGS_CONTENT_VERTICAL = 2;

type
  ICWSSettingsCard = interface(IUnknown)
    '{B73C1D84-6E2A-4F91-9C35-7A2E6D1048B5}'
    procedure CreateSettingsCard(AParent: NativeInt);
    procedure DestroySettingsCard;
    function GetHandle: TFmxObject;
    procedure SetPosition(X, Y: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetHeader(const AValue: WideString);
    procedure SetDescription(const AValue: WideString);
    procedure SetIconGlyph(const AValue: WideString);
    procedure SetIconFontFamily(const AValue: WideString);
    procedure SetContentAlignment(AValue: Integer);
    procedure SetIsClickEnabled(AValue: Boolean);
    procedure SetActionIconVisible(AValue: Boolean);
    procedure SetTabStop(AValue: Boolean);
    procedure SetOnClick(ACallback: NativeInt);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetTextColor(AValue: Cardinal);
    function GetDesiredHeight: Single;
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSSettingsCard: ICWSSettingsCard;
  external 'InitCWSSettingsCard@files:CWStudioBridge.dll stdcall delayload';

// ICWSSettingsExpander ----- --------------------------------------------------
type
  ICWSSettingsExpander = interface(IUnknown)
    '{C84F2A71-5D93-4B06-8E21-A7C5D3409F62}'
    procedure CreateSettingsExpander(AParent: NativeInt);
    procedure DestroySettingsExpander;
    function GetHandle: TFmxObject;
    procedure SetPosition(X, Y: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetHeader(const AValue: WideString);
    procedure SetDescription(const AValue: WideString);
    procedure SetIconGlyph(const AValue: WideString);
    procedure SetIconFontFamily(const AValue: WideString);
    procedure SetIsExpanded(AValue: Boolean);
    function GetIsExpanded: Boolean;
    procedure SetAnimations(AValue: Boolean);
    function AddItem(const AHeader, ADescription: WideString)
      : TFmxObject;
    function GetItem(AIndex: Integer): TFmxObject;
    function GetItemCount: Integer;
    function GetCollapsedHeight: Single;
    function GetExpandedHeight: Single;
    procedure SetTextColor(AValue: Cardinal);
    procedure SetCanFocus(AValue: Boolean);
    procedure SetTabStop(AValue: Boolean);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
    procedure SetOnExpandedChanged(ACallback: NativeInt);
  end;

function InitCWSSettingsExpander: ICWSSettingsExpander;
  external 'InitCWSSettingsExpander@files:CWStudioBridge.dll stdcall delayload';

// ICWSStackPanel ----- --------------------------------------------------------
const
  CWS_STACKPANEL_VERTICAL   = 0;
  CWS_STACKPANEL_HORIZONTAL = 1;

  CWS_STACKPANEL_HORIZONTAL_ALIGNMENT_STRETCH = 0;
  CWS_STACKPANEL_HORIZONTAL_ALIGNMENT_LEFT    = 1;
  CWS_STACKPANEL_HORIZONTAL_ALIGNMENT_CENTER  = 2;
  CWS_STACKPANEL_HORIZONTAL_ALIGNMENT_RIGHT   = 3;

type
  ICWSStackPanel = interface(IUnknown)
    '{E14A6B83-2C59-4D70-9F31-8B6C5A2D7041}'
    procedure CreateStackPanel(AParent: NativeInt);
    procedure DestroyStackPanel;
    function GetHandle: TFmxObject;
    procedure SetPosition(X, Y: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetPadding(ALeft, ATop, ARight, ABottom: Single);
    procedure SetOrientation(AValue: Integer);
    procedure SetSpacing(AValue: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetMaxWidth(AValue: Single);
    procedure SetMinWidth(AValue: Single);
    procedure SetMaxHeight(AValue: Single);
    procedure SetMinHeight(AValue: Single);
    procedure SetHorizontalAlignment(AValue: Integer);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSStackPanel: ICWSStackPanel;
  external 'InitCWSStackPanel@files:CWStudioBridge.dll stdcall delayload';

// =============================================================================
// Controls
// =============================================================================

// ICWSCheckBox ----- ----------------------------------------------------------
const
  CWS_CHECK_STATE_UNCHECKED = 0;
  CWS_CHECK_STATE_CHECKED   = 1;
  CWS_CHECK_STATE_GRAYED    = 2;

type
  ICWSCheckBox = interface(IUnknown)
    '{E76C87E5-4A2D-4D9C-9C12-B6E1A3F570D8}'
    procedure CreateCheckBox(AParent: NativeInt);
    procedure DestroyCheckBox;
    procedure SetPosition(X, Y: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetText(const AValue: WideString);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetAnimations(AValue: Boolean);
    procedure SetAllowGrayed(AValue: Boolean);
    procedure SetChecked(AValue: Boolean);
    function GetChecked: Boolean;
    procedure SetState(AValue: Integer);
    function GetState: Integer;
    procedure SetOnChange(ACallback: NativeInt);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSCheckBox: ICWSCheckBox;
  external 'InitCWSCheckBox@files:CWStudioBridge.dll stdcall delayload';

// ICWSRadioButton ----- -------------------------------------------------------
type
  ICWSRadioButton = interface(IUnknown)
    '{4E7B93D1-8C25-4A60-AF31-6D92B5E70C48}'
    procedure CreateRadioButton(AParent: NativeInt);
    procedure DestroyRadioButton;
    procedure SetPosition(X, Y: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetText(const AValue: WideString);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetAnimations(AValue: Boolean);
    procedure SetGroupName(const AValue: WideString);
    procedure SetChecked(AValue: Boolean);
    function GetChecked: Boolean;
    procedure SetOnChange(ACallback: NativeInt);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSRadioButton: ICWSRadioButton;
  external 'InitCWSRadioButton@files:CWStudioBridge.dll stdcall delayload';

// ICWSRadioButtons ----- ------------------------------------------------------
type
  ICWSRadioButtons = interface(IUnknown)
    '{73F9C2A1-5E64-4D8B-9B21-C76A0F3E8D52}'
    procedure CreateRadioButtons(AParent: NativeInt);
    procedure DestroyRadioButtons;
    procedure SetPosition(X, Y: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetHeader(const AValue: WideString);
    procedure AddItem(const AValue: WideString);
    procedure ClearItems;
    procedure SetItemIndex(AValue: Integer);
    function GetItemIndex: Integer;
    procedure SetMaxColumns(AValue: Integer);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetAnimations(AValue: Boolean);
    procedure SetOnChange(ACallback: NativeInt);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSRadioButtons: ICWSRadioButtons;
  external 'InitCWSRadioButtons@files:CWStudioBridge.dll stdcall delayload';

// ICWSSlider ----- ------------------------------------------------------------
const
  CWS_SLIDER_TICK_NONE         = 0;
  CWS_SLIDER_TICK_TOP_LEFT     = 1;
  CWS_SLIDER_TICK_BOTTOM_RIGHT = 2;
  CWS_SLIDER_TICK_OUTSIDE      = 3;
  CWS_SLIDER_TICK_INLINE       = 4;

  CWS_SLIDER_SNAPS_STEP_VALUES = 0;
  CWS_SLIDER_SNAPS_TICKS       = 1;

  CWS_SLIDER_ORIENTATION_HORIZONTAL = 0;
  CWS_SLIDER_ORIENTATION_VERTICAL   = 1;

type
  ICWSSlider = interface(IUnknown)
    '{D5C2A84E-9B71-4F36-8C20-6A3E5D7B1F94}'
    procedure CreateSlider(AParent: NativeInt);
    procedure DestroySlider;
    procedure SetPosition(X, Y: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetHeader(const AValue: WideString);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetAnimations(AValue: Boolean);
    procedure SetMinimum(AValue: Double);
    procedure SetMaximum(AValue: Double);
    procedure SetValue(AValue: Double);
    function GetValue: Double;
    procedure SetStepFrequency(AValue: Double);
    procedure SetSmallChange(AValue: Double);
    procedure SetLargeChange(AValue: Double);
    procedure SetTickFrequency(AValue: Double);
    procedure SetTickPlacement(AValue: Integer);
    procedure SetSnapsTo(AValue: Integer);
    procedure SetOrientation(AValue: Integer);
    procedure SetIsDirectionReversed(AValue: Boolean);
    procedure SetOnChange(ACallback: NativeInt);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSSlider: ICWSSlider;
  external 'InitCWSSlider@files:CWStudioBridge.dll stdcall delayload';

// ICWSToggleSwitch ----- ------------------------------------------------------
type
  ICWSToggleSwitch = interface(IUnknown)
    '{C9A6E5B4-7D31-4F82-9B63-1D8A5E2C740F}'
    procedure CreateToggleSwitch(AParent: NativeInt);
    procedure DestroyToggleSwitch;
    procedure SetPosition(X, Y: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetText(const AValue: WideString);
    procedure SetOnText(const AValue: WideString);
    procedure SetOffText(const AValue: WideString);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetAnimations(AValue: Boolean);
    procedure SetRightAlignedCompact(AValue: Boolean);
    procedure SetIsOn(AValue: Boolean);
    function GetIsOn: Boolean;
    procedure SetOnChange(ACallback: NativeInt);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSToggleSwitch: ICWSToggleSwitch;
  external 'InitCWSToggleSwitch@files:CWStudioBridge.dll stdcall delayload';

// ICWSTrendLabel ----- --------------------------------------------------------
const
  CWS_TREND_SEVERITY_ACCENT        = 0;
  CWS_TREND_SEVERITY_NEUTRAL       = 1;
  CWS_TREND_SEVERITY_INFORMATIONAL = 2;
  CWS_TREND_SEVERITY_SUCCESS       = 3;
  CWS_TREND_SEVERITY_CAUTION       = 4;
  CWS_TREND_SEVERITY_CRITICAL      = 5;

type
  ICWSTrendLabel = interface(IUnknown)
    '{C7E52A91-3F64-4D08-A6B2-91E73C5F840D}'
    procedure CreateTrendLabel(AParent: NativeInt);
    procedure DestroyTrendLabel;
    procedure SetPosition(X, Y: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetText(const AValue: WideString);
    procedure SetSeverity(AValue: Integer);
    procedure SetCapsule(AValue: Boolean);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetFillColor(AValue: Cardinal);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetBorderColor(AValue: Cardinal);
    procedure SetBorderWidth(AValue: Single);
    procedure SetPaddingHorz(AValue: Single);
    procedure SetPaddingVert(AValue: Single);
    procedure SetFontSize(AValue: Single);
    procedure SetLeftIconColor(AValue: Cardinal);
    procedure SetRightIconColor(AValue: Cardinal);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSTrendLabel: ICWSTrendLabel;
  external 'InitCWSTrendLabel@files:CWStudioBridge.dll stdcall delayload';

// =============================================================================
// Data
// =============================================================================

// ICWSListView ----- ----------------------------------------------------------
const
  CWS_LIST_SELECTION_NONE     = 0;
  CWS_LIST_SELECTION_SINGLE   = 1;
  CWS_LIST_SELECTION_MULTIPLE = 2;
  CWS_LIST_SELECTION_EXTENDED = 3;

  CWS_LIST_PRESET_TEXT        = 0;
  CWS_LIST_PRESET_TEXT_DETAIL = 1;
  CWS_LIST_PRESET_ICON_TEXT   = 2;
  CWS_LIST_PRESET_CONTACT     = 3;

type
  ICWSListView = interface(IUnknown)
    '{E61B8A43-9D52-4F07-A3C6-81D5E7204B96}'
    procedure CreateListView(AParent: NativeInt);
    procedure DestroyListView;
    function GetHandle: TFmxObject;
    procedure SetPosition(X, Y: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    function AddItem(const AText, ADetail: WideString): Integer;
    procedure ClearItems;
    function GetCount: Integer;
    procedure SetItemText(AIndex: Integer;
      const AText: WideString);
    function GetItemText(AIndex: Integer): WideString;
    procedure SetItemDetail(AIndex: Integer;
      const ADetail: WideString);
    function GetItemDetail(AIndex: Integer): WideString;
    procedure SetItemValues(AIndex: Integer;
      const AValues: WideString);
    function GetItemValues(AIndex: Integer): WideString;
    procedure SetItemTag(AIndex: Integer; AValue: NativeInt);
    function GetItemTag(AIndex: Integer): NativeInt;
    procedure SetItemEnabled(AIndex: Integer; AValue: Boolean);
    function GetItemEnabled(AIndex: Integer): Boolean;
    procedure SetSelectionMode(AValue: Integer);
    procedure SetSelectionFollowsFocus(AValue: Boolean);
    function GetSelectionFollowsFocus: Boolean;
    procedure SetItemSelected(AIndex: Integer; AValue: Boolean);
    function GetItemSelected(AIndex: Integer): Boolean;
    procedure SetSelectedIndex(AIndex: Integer);
    function GetSelectedIndex: Integer;
    function GetCurrentIndex: Integer;
    function GetSelectedCount: Integer;
    procedure SelectAll;
    procedure ClearSelection;
    procedure ScrollIntoView(AIndex: Integer);
    procedure SetItemPreset(AValue: Integer);
    procedure SetItemHeight(AValue: Integer);
    function GetItemHeight: Integer;
    procedure SetEmptyText(const AValue: WideString);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetSmoothScrolling(AValue: Boolean);
    procedure SetVirtualMode(AValue: Boolean);
    procedure SetItemCount(AValue: Integer);
    procedure SetHasMoreItems(AValue: Boolean);
    function GetHasMoreItems: Boolean;
    procedure SetVirtualItemText(const AValue: WideString);
    procedure SetVirtualItemDetail(const AValue: WideString);
    procedure SetVirtualItemValues(const AValues: WideString);
    procedure SetVirtualItemTag(AValue: NativeInt);
    procedure SetVirtualItemEnabled(AValue: Boolean);
    procedure SetVirtualItemLoaded(AValue: Boolean);
    procedure InvalidateItems(AFirst, ALast: Integer);
    procedure RefreshItems;
    procedure SetOnItemClick(ACallback: NativeInt);
    procedure SetOnSelectionChanged(ACallback: NativeInt);
    procedure SetOnGetItem(ACallback: NativeInt);
    procedure SetOnRangeNeeded(ACallback: NativeInt);
    procedure SetOnLoadMore(ACallback: NativeInt);
    procedure SetCanFocus(AValue: Boolean);
    procedure SetTabStop(AValue: Boolean);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSListView: ICWSListView;
  external 'InitCWSListView@files:CWStudioBridge.dll stdcall delayload';

// ICWSTableView ----- ---------------------------------------------------------
const
  CWS_TABLE_DENSITY_COMPACT     = 0;
  CWS_TABLE_DENSITY_STANDARD    = 1;
  CWS_TABLE_DENSITY_COMFORTABLE = 2;

  CWS_TABLE_GRIDLINES_ALL        = 0;
  CWS_TABLE_GRIDLINES_HORIZONTAL = 1;
  CWS_TABLE_GRIDLINES_NONE       = 2;
  CWS_TABLE_GRIDLINES_VERTICAL   = 3;

  CWS_TABLE_SELECTION_NONE     = 0;
  CWS_TABLE_SELECTION_SINGLE   = 1;
  CWS_TABLE_SELECTION_EXTENDED = 2;

  CWS_TABLE_SELECTION_ROW  = 0;
  CWS_TABLE_SELECTION_CELL = 1;

  CWS_TABLE_SORT_NONE       = 0;
  CWS_TABLE_SORT_ASCENDING  = 1;
  CWS_TABLE_SORT_DESCENDING = 2;

  CWS_TABLE_SORT_CYCLE_ASCENDING_FIRST  = 0;
  CWS_TABLE_SORT_CYCLE_DESCENDING_FIRST = 1;

  CWS_TABLE_CELL_TEXT     = 0;
  CWS_TABLE_CELL_PROGRESS = 1;

  CWS_TABLE_TEXT_ALIGN_LEADING  = 0;
  CWS_TABLE_TEXT_ALIGN_CENTER   = 1;
  CWS_TABLE_TEXT_ALIGN_TRAILING = 2;

type
  ICWSTableView = interface(IUnknown)
    '{F52C8A71-3D94-4B60-9E17-A6C1D8042F35}'
    procedure CreateTableView(AParent: NativeInt);
    procedure DestroyTableView;
    function GetHandle: TFmxObject;
    procedure SetPosition(X, Y: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetCanFocus(AValue: Boolean);
    procedure SetTabStop(AValue: Boolean);
    function AddColumn(const AHeader: WideString; AWidth: Integer)
      : Integer;
    procedure DeleteColumn(AIndex: Integer);
    procedure ClearColumns;
    function GetColumnCount: Integer;
    function GetColumnHeader(AIndex: Integer): WideString;
    procedure SetColumnHeader(AIndex: Integer;
      const AHeader: WideString);
    function GetColumnWidth(AIndex: Integer): Integer;
    procedure SetColumnWidth(AIndex, AWidth: Integer);
    procedure SetColumnMinWidth(AIndex, AWidth: Integer);
    procedure SetColumnMaxWidth(AIndex, AWidth: Integer);
    procedure SetColumnVisible(AIndex: Integer; AValue: Boolean);
    procedure SetColumnAlignment(AIndex, AValue: Integer);
    procedure SetColumnCanSort(AIndex: Integer; AValue: Boolean);
    procedure SetColumnCanResize(AIndex: Integer; AValue: Boolean);
    procedure SetColumnStretch(AIndex: Integer; AValue: Boolean);
    procedure SetColumnSortCycle(AIndex, AValue: Integer);
    procedure SetColumnTag(AIndex: Integer; AValue: NativeInt);
    function GetColumnTag(AIndex: Integer): NativeInt;
    procedure SetColumnReadOnly(AIndex: Integer; AValue: Boolean);
    procedure SetColumnKind(AIndex, AValue: Integer);
    procedure SetColumnMinValue(AIndex: Integer; AValue: Double);
    procedure SetColumnMaxValue(AIndex: Integer; AValue: Double);
    procedure SetColumnShowText(AIndex: Integer; AValue: Boolean);
    function AddRow(const ADelimitedValues: WideString): Integer;
    procedure DeleteRow(ASourceRow: Integer);
    procedure ClearRows;
    function GetRowCount: Integer;
    procedure SetDelimiter(const AValue: WideString);
    function GetDelimiter: WideString;
    function GetCellText(AColumn, ASourceRow: Integer): WideString;
    procedure SetCellText(AColumn, ASourceRow: Integer;
      const AValue: WideString);
    function GetDisplayCellText(AColumn, ADisplayRow: Integer)
      : WideString;
    function GetSourceRow(ADisplayRow: Integer): Integer;
    function GetDisplayRow(ASourceRow: Integer): Integer;
    function IsCellLoaded(AColumn, ADisplayRow: Integer): Boolean;
    procedure SetVirtualMode(AValue: Boolean);
    procedure SetRowCount(AValue: Integer);
    procedure SetHasMoreItems(AValue: Boolean);
    function GetHasMoreItems: Boolean;
    procedure SetVirtualCellText(const AValue: WideString);
    procedure SetVirtualCellLoaded(AValue: Boolean);
    procedure InvalidateRows(AFirst, ALast: Integer);
    procedure RefreshData;
    procedure SetDensity(AValue: Integer);
    procedure SetGridLines(AValue: Integer);
    procedure SetShowHeader(AValue: Boolean);
    procedure SetCanUserSortColumns(AValue: Boolean);
    procedure SetCanUserResizeColumns(AValue: Boolean);
    procedure SetAutoFitColumns(AValue: Boolean);
    procedure SetFrozenColumns(AValue: Integer);
    procedure SetAlternatingRows(AValue: Boolean);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetReadOnly(AValue: Boolean);
    procedure SetEmptyText(const AValue: WideString);
    procedure SetSmoothScrolling(AValue: Boolean);
    procedure SetSelectionMode(AValue: Integer);
    procedure SetSelectionUnit(AValue: Integer);
    procedure SetSelectedIndex(ADisplayRow: Integer);
    function GetSelectedIndex: Integer;
    function GetSelectedSourceRow: Integer;
    function GetCurrentIndex: Integer;
    procedure SetCurrentColumn(AValue: Integer);
    function GetCurrentColumn: Integer;
    function GetSelectedCount: Integer;
    function GetSelectedDisplayRow(AIndex: Integer): Integer;
    function GetSelectedSourceRowAt(AIndex: Integer): Integer;
    function IsRowSelected(ADisplayRow: Integer): Boolean;
    procedure SelectRange(AFrom, ATo: Integer; AKeep: Boolean);
    function IsCellSelected(AColumn, ADisplayRow: Integer): Boolean;
    procedure SelectCells(AFromColumn, AFromRow, AToColumn,
      AToRow: Integer);
    procedure SelectColumns(AFrom, ATo: Integer; AKeep: Boolean);
    function GetSelectedCellCount: Int64;
    function GetSelectedColumnCount: Integer;
    function GetSelectedColumn(AIndex: Integer): Integer;
    procedure SelectAll;
    procedure ClearSelection;
    procedure ScrollToRow(ADisplayRow: Integer);
    function GetSelectionText: WideString;
    function CopySelection: Boolean;
    function GetSortColumn: Integer;
    function GetSortDirection: Integer;
    procedure SortByColumn(AColumn, ADirection: Integer);
    procedure SetOnSelectionChanged(ACallback: NativeInt);
    procedure SetOnSorted(ACallback: NativeInt);
    procedure SetOnColumnResized(ACallback: NativeInt);
    procedure SetOnCellClick(ACallback: NativeInt);
    procedure SetOnCellValueChanged(ACallback: NativeInt);
    procedure SetOnGetCellText(ACallback: NativeInt);
    procedure SetOnSetCellText(ACallback: NativeInt);
    procedure SetOnRangeNeeded(ACallback: NativeInt);
    procedure SetOnLoadMore(ACallback: NativeInt);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSTableView: ICWSTableView;
  external 'InitCWSTableView@files:CWStudioBridge.dll stdcall delayload';

// =============================================================================
// DataTime
// =============================================================================
const
  CWS_CALENDAR_DATE_NONE = 0;

  CWS_CALENDAR_FIRST_DAY_SYSTEM    = 0;
  CWS_CALENDAR_FIRST_DAY_MONDAY    = 1;
  CWS_CALENDAR_FIRST_DAY_TUESDAY   = 2;
  CWS_CALENDAR_FIRST_DAY_WEDNESDAY = 3;
  CWS_CALENDAR_FIRST_DAY_THURSDAY  = 4;
  CWS_CALENDAR_FIRST_DAY_FRIDAY    = 5;
  CWS_CALENDAR_FIRST_DAY_SATURDAY  = 6;
  CWS_CALENDAR_FIRST_DAY_SUNDAY    = 7;

// ICWSCalendarDatePicker ----- ------------------------------------------------
type
  ICWSCalendarDatePicker = interface(IUnknown)
    '{8B3D6F21-4A75-4C90-AE16-2F9D7B5C8043}'
    procedure CreateCalendarDatePicker(AParent: NativeInt);
    procedure DestroyCalendarDatePicker;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetDate(AValue: Double);
    function GetDate: Double;
    procedure ClearDate;
    function GetDateText: WideString;
    procedure SetDateFormat(const AValue: WideString);
    procedure SetMinDate(AValue: Double);
    procedure SetMaxDate(AValue: Double);
    procedure SetFirstDayOfWeek(AValue: Integer);
    function GetFirstDayOfWeek: Integer;
    procedure SetLocale(const AValue: WideString);
    procedure SetHeader(const AValue: WideString);
    procedure SetPlaceholderText(const AValue: WideString);
    procedure DropDown;
    procedure CloseUp;
    function IsDroppedDown: Boolean;
    procedure SetCanFocus(AValue: Boolean);
    procedure SetTabStop(AValue: Boolean);
    procedure SetFocus;
    procedure SetOnDateChanged(ACallback: NativeInt);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSCalendarDatePicker: ICWSCalendarDatePicker;
  external 'InitCWSCalendarDatePicker@files:CWStudioBridge.dll stdcall delayload';

// ICWSCalendarView ----- ------------------------------------------------------
const
  CWS_CALENDAR_DISPLAY_MONTH  = 0;
  CWS_CALENDAR_DISPLAY_YEAR   = 1;
  CWS_CALENDAR_DISPLAY_DECADE = 2;

  CWS_CALENDAR_SELECTION_NONE   = 0;
  CWS_CALENDAR_SELECTION_SINGLE = 1;

type
  ICWSCalendarView = interface(IUnknown)
    '{6E2A9F41-7C53-4D80-B219-5F8A3C6E7042}'
    procedure CreateCalendarView(AParent: NativeInt);
    procedure DestroyCalendarView;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetSelectedDate(AValue: Double);
    function GetSelectedDate: Double;
    function GetSelectedDateText: WideString;
    procedure ClearSelection;
    procedure SetDisplayDate(AValue: Double);
    function GetDisplayDate: Double;
    function GetDisplayDateText: WideString;
    procedure SetDisplayMode(AValue: Integer);
    function GetDisplayMode: Integer;
    procedure SetSelectionMode(AValue: Integer);
    function GetSelectionMode: Integer;
    procedure SetFirstDayOfWeek(AValue: Integer);
    function GetFirstDayOfWeek: Integer;
    procedure SetMinDate(AValue: Double);
    procedure SetMaxDate(AValue: Double);
    procedure SetLocale(const AValue: WideString);
    procedure SetAnimate(AValue: Boolean);
    procedure SetCanFocus(AValue: Boolean);
    procedure SetTabStop(AValue: Boolean);
    procedure SetFocus;
    procedure SetOnSelectedDateChanged(ACallback: NativeInt);
    procedure SetOnDisplayDateChanged(ACallback: NativeInt);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSCalendarView: ICWSCalendarView;
  external 'InitCWSCalendarView@files:CWStudioBridge.dll stdcall delayload';

// ICWSDatePicker ----- --------------------------------------------------------
const
  CWS_DATEPICKER_DATE_NONE         = 0;
  CWS_DATEPICKER_MONTH_FULL        = 0;
  CWS_DATEPICKER_MONTH_ABBREVIATED = 1;
  CWS_DATEPICKER_MONTH_NUMBER      = 2;

type
  ICWSDatePicker = interface(IUnknown)
    '{B1347D2A-6F51-4A92-8C3D-5E7A1B9D6048}'
    procedure CreateDatePicker(AParent: NativeInt);
    procedure DestroyDatePicker;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetDate(AValue: Double);
    function GetDate: Double;
    function GetDateText: WideString;
    procedure ClearDate;
    procedure SetHasDate(AValue: Boolean);
    function GetHasDate: Boolean;
    procedure SetMinYear(AValue: Integer);
    procedure SetMaxYear(AValue: Integer);
    procedure SetDayVisible(AValue: Boolean);
    procedure SetMonthVisible(AValue: Boolean);
    procedure SetYearVisible(AValue: Boolean);
    procedure SetMonthFormat(AValue: Integer);
    procedure SetHeader(const AValue: WideString);
    procedure DropDown(AKeyboard: Boolean);
    procedure CloseUp;
    function IsDroppedDown: Boolean;
    procedure SetCanFocus(AValue: Boolean);
    procedure SetTabStop(AValue: Boolean);
    procedure SetFocus;
    procedure SetOnDateChanged(ACallback: NativeInt);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSDatePicker: ICWSDatePicker;
  external 'InitCWSDatePicker@files:CWStudioBridge.dll stdcall delayload';

// ICWSTimePicker ----- --------------------------------------------------------
const
  CWS_TIMEPICKER_CLOCK_AUTO    = 0;
  CWS_TIMEPICKER_CLOCK_12_HOUR = 1;
  CWS_TIMEPICKER_CLOCK_24_HOUR = 2;

type
  ICWSTimePicker = interface(IUnknown)
    '{D7A21C84-5B39-4E60-9F12-8C3A6D5E704B}'
    procedure CreateTimePicker(AParent: NativeInt);
    procedure DestroyTimePicker;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetTime(AValue: Double);
    function GetTime: Double;
    function GetTimeText: WideString;
    procedure ClearTime;
    procedure SetHasTime(AValue: Boolean);
    function GetHasTime: Boolean;
    procedure SetClockIdentifier(AValue: Integer);
    function GetClockIdentifier: Integer;
    function GetIs24Hour: Boolean;
    procedure SetMinuteIncrement(AValue: Integer);
    function GetMinuteIncrement: Integer;
    procedure SetHeader(const AValue: WideString);
    procedure DropDown(AKeyboard: Boolean);
    procedure CloseUp;
    function IsDroppedDown: Boolean;
    procedure SetCanFocus(AValue: Boolean);
    procedure SetTabStop(AValue: Boolean);
    procedure SetFocus;
    procedure SetOnTimeChanged(ACallback: NativeInt);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSTimePicker: ICWSTimePicker;
  external 'InitCWSTimePicker@files:CWStudioBridge.dll stdcall delayload';

// =============================================================================
// Display
// =============================================================================

// ICWSPersonPicture ----- -----------------------------------------------------
const
  CWS_PERSON_PICTURE_SHAPE_CIRCLE      = 0;
  CWS_PERSON_PICTURE_SHAPE_ROUNDEDRECT = 1;
  CWS_PERSON_PICTURE_SHAPE_SQUARE      = 2;

  CWS_PERSON_PICTURE_KIND_PHOTO         = 0;
  CWS_PERSON_PICTURE_KIND_INITIALS      = 1;
  CWS_PERSON_PICTURE_KIND_CONTACT_GLYPH = 2;
  CWS_PERSON_PICTURE_KIND_GROUP         = 3;

type
  ICWSPersonPicture = interface(IUnknown)
    '{F31C8A72-5D94-4B60-AE27-8C1D5F903B46}'
    procedure CreatePersonPicture(AParent: NativeInt);
    procedure DestroyPersonPicture;
    procedure SetPosition(X, Y: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetDisplayName(const AValue: WideString);
    procedure SetInitials(const AValue: WideString);
    procedure SetIsGroup(AValue: Boolean);
    procedure SetProfilePictureFile(const AFileName: WideString);
    procedure SetBadgeNumber(AValue: Integer);
    procedure SetBadgeGlyph(const AValue: WideString);
    procedure SetBadgeGlyphOffsetX(AValue: Single);
    procedure SetBadgeGlyphOffsetY(AValue: Single);
    procedure SetBadgeImageFile(const AFileName: WideString);
    function GetHasBadge: Boolean;
    function GetBadgeDisplayText: WideString;
    procedure SetShape(AValue: Integer);
    procedure SetCornerRadius(AValue: Single);
    procedure SetFillColor(AValue: Cardinal);
    procedure SetBorderColor(AValue: Cardinal);
    procedure SetForegroundColor(AValue: Cardinal);
    function GetKind: Integer;
    function GetActualInitials: WideString;
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSPersonPicture: ICWSPersonPicture;
  external 'InitCWSPersonPicture@files:CWStudioBridge.dll stdcall delayload';

// ICWSRatingControl ----- -----------------------------------------------------
const
  CWS_RATING_NONE        = -1;
  CWS_RATING_DEFAULT_MAX = 5;
  CWS_RATING_HALF_STEP   = 0.5;

type
  ICWSRatingControl = interface(IUnknown)
    '{D4A8F271-6C35-4E91-B82D-5F7A3C9E1046}'
    procedure CreateRatingControl(AParent: NativeInt);
    procedure DestroyRatingControl;
    procedure SetPosition(X, Y: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetValue(AValue: Double);
    function GetValue: Double;
    procedure SetPlaceholderValue(AValue: Double);
    procedure SetMaxRating(AValue: Integer);
    procedure SetHalfRating(AValue: Boolean);
    procedure SetIsClearEnabled(AValue: Boolean);
    procedure SetIsReadOnly(AValue: Boolean);
    procedure SetCaption(const AValue: WideString);
    procedure SetUnsetColor(AValue: Cardinal);
    procedure SetAccentColor(AValue: Cardinal);
    procedure SetOnValueChanged(ACallback: NativeInt);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSRatingControl: ICWSRatingControl;
  external 'InitCWSRatingControl@files:CWStudioBridge.dll stdcall delayload';

// ICWSTextBlock ----- ---------------------------------------------------------
const
  CWS_TEXTBLOCK_STYLE_CAPTION           = 0;
  CWS_TEXTBLOCK_STYLE_BODY              = 1;
  CWS_TEXTBLOCK_STYLE_BODY_STRONG       = 2;
  CWS_TEXTBLOCK_STYLE_BODY_LARGE        = 3;
  CWS_TEXTBLOCK_STYLE_BODY_LARGE_STRONG = 4;
  CWS_TEXTBLOCK_STYLE_SUBTITLE          = 5;
  CWS_TEXTBLOCK_STYLE_TITLE             = 6;
  CWS_TEXTBLOCK_STYLE_TITLE_LARGE       = 7;
  CWS_TEXTBLOCK_STYLE_DISPLAY           = 8;

  CWS_TEXTBLOCK_FOREGROUND_PRIMARY          = 0;
  CWS_TEXTBLOCK_FOREGROUND_SECONDARY        = 1;
  CWS_TEXTBLOCK_FOREGROUND_TERTIARY         = 2;
  CWS_TEXTBLOCK_FOREGROUND_ACCENT_PRIMARY   = 3;
  CWS_TEXTBLOCK_FOREGROUND_ACCENT_SECONDARY = 4;

  CWS_TEXTBLOCK_ALIGN_CENTER   = 0;
  CWS_TEXTBLOCK_ALIGN_LEADING  = 1;
  CWS_TEXTBLOCK_ALIGN_TRAILING = 2;

  CWS_TEXTBLOCK_NOWRAP = 0;
  CWS_TEXTBLOCK_WRAP   = 1;

  CWS_TEXTBLOCK_TRIMMING_NONE               = 0;
  CWS_TEXTBLOCK_TRIMMING_CHARACTER_ELLIPSIS = 1;
  CWS_TEXTBLOCK_TRIMMING_WORD_ELLIPSIS      = 2;

  CWS_TEXTBLOCK_FONT_STYLE_ITALIC    = $02;
  CWS_TEXTBLOCK_FONT_STYLE_UNDERLINE = $04;
  CWS_TEXTBLOCK_FONT_STYLE_STRIKEOUT = $08;

type
  ICWSTextBlock = interface(IUnknown)
    '{B2D7A941-5F63-4C8E-9A21-D6F0B3C75842}'
    procedure CreateTextBlock(AParent: NativeInt);
    procedure DestroyTextBlock;
    procedure SetPosition(X, Y: Single);
    procedure SetSize(AWidth, AHeight: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetPadding(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetText(const AValue: WideString);
    procedure SetStyle(AValue: Integer);
    procedure SetFontFamily(const AValue: WideString);
    procedure SetFontSize(AValue: Single);
    procedure SetFontWeight(AValue: Integer);
    procedure SetFontStyle(AValue: Integer);
    procedure SetForeground(AValue: Integer);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetTextAlignment(AValue: Integer);
    procedure SetVertAlignment(AValue: Integer);
    procedure SetTextWrapping(AValue: Integer);
    procedure SetTextTrimming(AValue: Integer);
    procedure SetMaxLines(AValue: Integer);
    procedure SetLineHeight(AValue: Single);
    function GetIsTextTrimmed: Boolean;
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSTextBlock: ICWSTextBlock;
  external 'InitCWSTextBlock@files:CWStudioBridge.dll stdcall delayload';

// ICWSToolTip ----- -----------------------------------------------------------
const
  CWS_TOOLTIP_PLACEMENT_TOP    = 0;
  CWS_TOOLTIP_PLACEMENT_BOTTOM = 1;
  CWS_TOOLTIP_PLACEMENT_LEFT   = 2;
  CWS_TOOLTIP_PLACEMENT_RIGHT  = 3;

  CWS_TOOLTIP_DELAY_SYSTEM              = 0;
  CWS_TOOLTIP_SHOW_DURATION_SYSTEM      = 0;
  CWS_TOOLTIP_SHOW_DURATION_UNTIL_LEAVE = -1;
  CWS_TOOLTIP_DEFAULT_MAX_WIDTH         = 320;

type
  ICWSToolTip = interface(IUnknown)
    '{9E6C2A41-7B35-4D80-AF12-5C8E3B716D94}'
    procedure CreateToolTip(AOwner: NativeInt);
    procedure DestroyToolTip;
    procedure SetEnabled(AValue: Boolean);
    procedure SetInitialDelay(AValue: Integer);
    procedure SetReshowDelay(AValue: Integer);
    procedure SetShowDuration(AValue: Integer);
    procedure SetPlacement(AValue: Integer);
    procedure SetMaxWidth(AValue: Single);
    procedure SetAcrylic(AValue: Boolean);
    procedure SetControlHint(AControl: NativeInt;
      const AText: WideString);
    procedure ShowFor(AControl: NativeInt; X, Y: Single);
    procedure Hide;
    function IsOpen: Boolean;
  end;

function InitCWSToolTip: ICWSToolTip;
  external 'InitCWSToolTip@files:CWStudioBridge.dll stdcall delayload';

// =============================================================================
// Feedback
// =============================================================================

// ICWSInfoBadge ----- ---------------------------------------------------------
const
  CWS_INFOBADGE_VALUE_DOT      = -1;
  CWS_INFOBADGE_CORNER_DEFAULT = -1;

  CWS_INFOBADGE_STYLE_ACCENT        = 0;
  CWS_INFOBADGE_STYLE_ATTENTION     = 1;
  CWS_INFOBADGE_STYLE_INFORMATIONAL = 2;
  CWS_INFOBADGE_STYLE_SUCCESS       = 3;
  CWS_INFOBADGE_STYLE_CAUTION       = 4;
  CWS_INFOBADGE_STYLE_CRITICAL      = 5;

type
  ICWSInfoBadge = interface(IUnknown)
    '{3F6B2D81-9A47-4C05-BE12-7D8A5F31C604}'
    procedure CreateInfoBadge(AParent: NativeInt);
    procedure DestroyInfoBadge;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetValue(AValue: Integer);
    function GetValue: Integer;
    procedure SetMaxValue(AValue: Integer);
    procedure SetStyle(AValue: Integer);
    function GetStyle: Integer;
    procedure SetShowStyleIcon(AValue: Boolean);
    procedure SetCornerRadius(AValue: Single);
    procedure SetFillColor(AColor: Cardinal);
    procedure SetForegroundColor(AColor: Cardinal);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSInfoBadge: ICWSInfoBadge;
  external 'InitCWSInfoBadge@files:CWStudioBridge.dll stdcall delayload';

// ICWSInfoBar ----- -----------------------------------------------------------
const
  CWS_INFOBAR_SEVERITY_INFORMATIONAL = 0;
  CWS_INFOBAR_SEVERITY_SUCCESS       = 1;
  CWS_INFOBAR_SEVERITY_WARNING       = 2;
  CWS_INFOBAR_SEVERITY_ERROR         = 3;

type
  ICWSInfoBar = interface(IUnknown)
    '{C71E5A94-2F83-4D6B-A109-8C3E7F52B640}'
    procedure CreateInfoBar(AParent: NativeInt);
    procedure DestroyInfoBar;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetTitle(const AValue: WideString);
    procedure SetMessage(const AValue: WideString);
    procedure SetSeverity(AValue: Integer);
    function GetSeverity: Integer;
    procedure SetIsOpen(AValue: Boolean);
    function GetIsOpen: Boolean;
    procedure SetIsClosable(AValue: Boolean);
    function GetIsClosable: Boolean;
    procedure SetIsIconVisible(AValue: Boolean);
    procedure SetActionControl(AControl: NativeInt);
    procedure SetEnabled(AValue: Boolean);
    procedure Close;
    function IsHorizontal: Boolean;
    procedure SetOnClosed(ACallback: NativeInt);
  end;

function InitCWSInfoBar: ICWSInfoBar;
  external 'InitCWSInfoBar@files:CWStudioBridge.dll stdcall delayload';

// =============================================================================
// Graphics
// =============================================================================

// ICWSHeroImage ----- ---------------------------------------------------------
type
  ICWSHeroImage = interface(IUnknown)
    '{D54A21F8-7C36-4B91-AE50-2F8C6D13B740}'
    procedure CreateHeroImage(AParent: NativeInt);
    procedure DestroyHeroImage;
    function GetHandle: NativeInt;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure LoadFromFile(const AFileName: WideString);
    procedure LoadThemeFiles(const ALightFile, ADarkFile: WideString);
    procedure SetFadeHeight(AValue: Single);
    procedure SetCropAnchor(AValue: Single);
    procedure SetOpacity(AValue: Single);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSHeroImage: ICWSHeroImage;
  external 'InitCWSHeroImage@files:CWStudioBridge.dll stdcall delayload';

// ICWSIcon ----- --------------------------------------------------------------
type
  ICWSIcon = interface(IUnknown)
    '{6D5E8B21-4F73-4A90-B2C6-81D3E5F70942}'
    procedure SetGlyph(const AValue: WideString);
    procedure SetAccentGlyph(const AValue: WideString);
    procedure SetFontFamily(const AValue: WideString);
    function SetPathData(const AData, AViewBox: WideString): Boolean;
    function SetAccentPathData(const AData: WideString): Boolean;
    function LoadFromSvgFile(const AFileName: WideString; ATwoTone: Boolean)
      : Boolean;
    procedure SetOffset(X, Y: Single);
    procedure Clear;
    procedure ClearAccent;
    function IsEmpty: Boolean;
    function HasAccent: Boolean;
    procedure ApplyToButton(const AButton: ICWSButton);
    procedure ApplyToDropDownButton(const AButton: ICWSDropDownButton);
    procedure ApplyToHyperlinkButton(const AButton
      : ICWSHyperlinkButton);
    procedure ApplyToRailButton(const ARailButton: ICWSRailButton);
    procedure ApplyToRailButtonSelected(const ARailButton
      : ICWSRailButton);
    procedure ApplyToRepeatButton(const ARepeatButton
      : ICWSRepeatButton);
    procedure ApplyToSplitButton(const ASplitButton: ICWSSplitButton);
    procedure ApplyToSplitButtonGridItem(const ASplitButton: ICWSSplitButton;
      AIndex: Integer);
    procedure ApplyToToggleButton(const AButton: ICWSToggleButton);
    procedure ApplyToToggleSplitButton(const AButton
      : ICWSToggleSplitButton);
    procedure ApplyToToggleSplitButtonGridItem(const AButton
      : ICWSToggleSplitButton; AIndex: Integer);
    procedure ApplyToSettingsCard(const ACard: ICWSSettingsCard);
    procedure ApplyToSettingsExpander(const AExpander
      : ICWSSettingsExpander);
    procedure ApplyToTrendLabelLeftIcon(const ALabel: ICWSTrendLabel);
    procedure ApplyToTrendLabelRightIcon(const ALabel: ICWSTrendLabel);
    procedure ApplyToInfoBadge(const ABadge: ICWSInfoBadge);
    procedure ApplyToInfoBar(const AInfoBar: ICWSInfoBar);
    procedure ApplyToListViewItem(const AListView: ICWSListView;
      AIndex: Integer);
  end;

function InitCWSIcon: ICWSIcon;
  external 'InitCWSIcon@files:CWStudioBridge.dll stdcall delayload';

// ICWSImage ----- -------------------------------------------------------------
type
  ICWSImage = interface(IUnknown)
    '{A9D6C3F1-72B8-4E05-9C41-6F2D8A7B305E}'
    procedure CreateImage(AParent: NativeInt);
    procedure DestroyImage;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure LoadFromFile(const AFileName: WideString);
    procedure ClearImage;
    procedure SetWrapMode(AValue: Integer);
    procedure SetOpacity(AValue: Single);
    procedure SetHitTest(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
    function GetHandle: NativeInt;
  end;

function InitCWSImage: ICWSImage;
  external 'InitCWSImage@files:CWStudioBridge.dll stdcall delayload';

// =============================================================================
// Input
// =============================================================================

// ICWSAutoSuggestBox ----- ----------------------------------------------------
type
  ICWSAutoSuggestBox = interface(IUnknown)
    '{F2A64B91-3D7C-4E85-A019-6B2D9F40C753}'
    procedure CreateAutoSuggestBox(AParent: NativeInt);
    procedure DestroyAutoSuggestBox;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetText(const AValue: WideString);
    function GetText: WideString;
    procedure SetHeader(const AValue: WideString);
    procedure SetPlaceholderText(const AValue: WideString);
    procedure SetMaxLength(AValue: Integer);
    procedure SetReadOnly(AValue: Boolean);
    procedure SetShowClearButton(AValue: Boolean);
    procedure AddItem(const AValue: WideString);
    procedure ClearItems;
    function GetItemCount: Integer;
    procedure AddSuggestion(const AValue: WideString);
    procedure ClearSuggestions;
    function GetSuggestionCount: Integer;
    procedure SetAutoFilter(AValue: Boolean);
    procedure SetShowQueryButton(AValue: Boolean);
    procedure SetMaxSuggestionCount(AValue: Integer);
    procedure ShowSuggestions;
    procedure HideSuggestions;
    function SuggestionsOpen: Boolean;
    function GetLastChosenIndex: Integer;
    function GetLastSubmittedIndex: Integer;
    function GetLastSubmittedQuery: WideString;
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
    procedure SelectAll;
    procedure SetOnTextChanged(ACallback: NativeInt);
    procedure SetOnSuggestionChosen(ACallback: NativeInt);
    procedure SetOnQuerySubmitted(ACallback: NativeInt);
  end;

function InitCWSAutoSuggestBox: ICWSAutoSuggestBox;
  external 'InitCWSAutoSuggestBox@files:CWStudioBridge.dll stdcall delayload';

// ICWSColorPicker ----- -------------------------------------------------------
const
  CWS_COLOR_SPECTRUM_BOX  = 0;
  CWS_COLOR_SPECTRUM_RING = 1;
  CWS_COLOR_MODEL_RGB     = 0;
  CWS_COLOR_MODEL_HSV     = 1;

type
  ICWSColorPicker = interface(IUnknown)
    '{8E4B2D71-6C95-4FA3-B821-3D7E9A50C264}'
    procedure CreateColorPicker(AParent: NativeInt);
    procedure DestroyColorPicker;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetColor(AValue: Cardinal);
    function GetColor: Cardinal;
    function GetColorHex: WideString;
    procedure SetPreviousColor(AValue: Cardinal);
    procedure SetColorSpectrumShape(AValue: Integer);
    procedure SetColorModel(AValue: Integer);
    procedure SetAlphaEnabled(AValue: Boolean);
    procedure SetColorSliderVisible(AValue: Boolean);
    procedure SetAlphaSliderVisible(AValue: Boolean);
    procedure SetAlphaTextInputVisible(AValue: Boolean);
    procedure SetColorChannelTextInputVisible(AValue: Boolean);
    procedure SetHexInputVisible(AValue: Boolean);
    procedure SetColorPreviewVisible(AValue: Boolean);
    procedure SetMoreButtonVisible(AValue: Boolean);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
    procedure SetOnColorChanged(ACallback: NativeInt);
  end;

function InitCWSColorPicker: ICWSColorPicker;
  external 'InitCWSColorPicker@files:CWStudioBridge.dll stdcall delayload';

// ICWSComboBox ----- ----------------------------------------------------------
type
  ICWSComboBox = interface(IUnknown)
    '{B81D4E72-9C36-4A05-AF18-6D2E7B3C9051}'
    procedure CreateComboBox(AParent: NativeInt);
    procedure DestroyComboBox;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetHeader(const AValue: WideString);
    procedure SetPlaceholderText(const AValue: WideString);
    procedure AddItem(const AValue: WideString);
    procedure ClearItems;
    function GetItemCount: Integer;
    procedure SetItemIndex(AValue: Integer);
    function GetItemIndex: Integer;
    procedure SetText(const AValue: WideString);
    function GetText: WideString;
    procedure DropDown;
    procedure CloseUp;
    function IsDroppedDown: Boolean;
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
    procedure SetOnChange(ACallback: NativeInt);
  end;

function InitCWSComboBox: ICWSComboBox;
  external 'InitCWSComboBox@files:CWStudioBridge.dll stdcall delayload';

// ICWSMemo ----- --------------------------------------------------------------
const
  CWS_MEMO_CHAR_CASE_NORMAL     = 0;
  CWS_MEMO_CHAR_CASE_UPPER_CASE = 1;
  CWS_MEMO_CHAR_CASE_LOWER_CASE = 2;

  CWS_MEMO_TEXT_ALIGN_CENTER   = 0;
  CWS_MEMO_TEXT_ALIGN_LEADING  = 1;
  CWS_MEMO_TEXT_ALIGN_TRAILING = 2;

type
  ICWSMemo = interface(IUnknown)
    '{D61A8F42-3C75-4E91-B207-5F8D2A6C9043}'
    procedure CreateMemo(AParent: NativeInt);
    procedure DestroyMemo;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetText(const AValue: WideString);
    function GetText: WideString;
    function GetLineCount: Integer;
    function GetLine(AIndex: Integer): WideString;
    procedure SetLine(AIndex: Integer; const AValue: WideString);
    function AddLine(const AValue: WideString): Integer;
    procedure InsertLine(AIndex: Integer; const AValue: WideString);
    procedure DeleteLine(AIndex: Integer);
    function GetSelStart: Integer;
    procedure SetSelStart(AValue: Integer);
    function GetSelLength: Integer;
    procedure SetSelLength(AValue: Integer);
    function GetSelText: WideString;
    procedure SelectAll;
    function GetCharCase: Integer;
    procedure SetCharCase(AValue: Integer);
    function GetTextAlign: Integer;
    procedure SetTextAlign(AValue: Integer);
    procedure SetMaxLength(AValue: Integer);
    procedure SetReadOnly(AValue: Boolean);
    procedure SetWordWrap(AValue: Boolean);
    procedure SetSmoothScrolling(AValue: Boolean);
    procedure GetScrollInfo(AVertical: Boolean;
      out APosition, ARange, AViewport, AExtent: Single);
    procedure SetScrollPosition(AVertical: Boolean;
      APosition: Single);
    procedure SetHeader(const AValue: WideString);
    procedure SetPlaceholderText(const AValue: WideString);
    procedure Clear;
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
    procedure SetOnChange(ACallback: NativeInt);
    procedure SetOnChangeTracking(ACallback: NativeInt);
  end;

function InitCWSMemo: ICWSMemo;
  external 'InitCWSMemo@files:CWStudioBridge.dll stdcall delayload';

// ICWSNumberBox ----- ---------------------------------------------------------
const
  CWS_NUMBER_SPIN_HIDDEN = 0;
  CWS_NUMBER_SPIN_INLINE = 1;

  CWS_NUMBER_VALIDATION_OVERWRITE = 0;
  CWS_NUMBER_VALIDATION_DISABLED  = 1;

type
  ICWSNumberBox = interface(IUnknown)
    '{E3A72C91-6D54-4B08-AF39-2C7E5D1B8046}'
    procedure CreateNumberBox(AParent: NativeInt);
    procedure DestroyNumberBox;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetText(const AValue: WideString);
    function GetText: WideString;
    procedure SetHeader(const AValue: WideString);
    procedure SetPlaceholderText(const AValue: WideString);
    procedure SetValue(AValue: Double);
    function GetValue: Double;
    procedure ClearValue;
    function GetHasValue: Boolean;
    procedure SetMinimum(AValue: Double);
    procedure SetMaximum(AValue: Double);
    procedure SetSmallChange(AValue: Double);
    procedure SetLargeChange(AValue: Double);
    procedure SetAcceptsExpression(AValue: Boolean);
    procedure SetIsWrapEnabled(AValue: Boolean);
    procedure SetSpinButtonPlacementMode(AValue: Integer);
    procedure SetValidationMode(AValue: Integer);
    procedure SetFractionDigits(AValue: Integer);
    procedure ValidateInput;
    procedure StepValue(AChange: Double);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
    procedure SelectAll;
    procedure SetOnChangeTracking(ACallback: NativeInt);
    procedure SetOnValueChanged(ACallback: NativeInt);
  end;

function InitCWSNumberBox: ICWSNumberBox;
  external 'InitCWSNumberBox@files:CWStudioBridge.dll stdcall delayload';

// ICWSPasswordBox ----- -------------------------------------------------------
const
  CWS_PASSWORD_REVEAL_PEEK    = 0;
  CWS_PASSWORD_REVEAL_HIDDEN  = 1;
  CWS_PASSWORD_REVEAL_VISIBLE = 2;

type
  ICWSPasswordBox = interface(IUnknown)
    '{C92A71E4-5B63-4D08-AF21-7C8E3B6D9052}'
    procedure CreatePasswordBox(AParent: NativeInt);
    procedure DestroyPasswordBox;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetPassword(const AValue: WideString);
    function GetPassword: WideString;
    procedure SetHeader(const AValue: WideString);
    procedure SetPlaceholderText(const AValue: WideString);
    procedure SetMaxLength(AValue: Integer);
    procedure SetReadOnly(AValue: Boolean);
    procedure SetPasswordChar(const AValue: WideString);
    function GetPasswordChar: WideString;
    procedure SetRevealMode(AValue: Integer);
    function GetRevealed: Boolean;
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
    procedure SelectAll;
    procedure SetOnChangeTracking(ACallback: NativeInt);
    procedure SetOnReveal(ACallback: NativeInt);
  end;

function InitCWSPasswordBox: ICWSPasswordBox;
  external 'InitCWSPasswordBox@files:CWStudioBridge.dll stdcall delayload';

// ICWSTextBox ----- -----------------------------------------------------------
const
  CWS_TEXTBOX_CHAR_CASE_NORMAL     = 0;
  CWS_TEXTBOX_CHAR_CASE_UPPER_CASE = 1;
  CWS_TEXTBOX_CHAR_CASE_LOWER_CASE = 2;

  CWS_TEXTBOX_TEXT_ALIGN_CENTER   = 0;
  CWS_TEXTBOX_TEXT_ALIGN_LEADING  = 1;
  CWS_TEXTBOX_TEXT_ALIGN_TRAILING = 2;

type
  ICWSTextBox = interface(IUnknown)
    '{A74F39C2-8D61-4B05-9E37-2C6A81F4B950}'
    procedure CreateTextBox(AParent: NativeInt);
    procedure DestroyTextBox;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetAutoSize(AValue: Boolean);
    procedure SetText(const AValue: WideString);
    function GetText: WideString;
    procedure SetHeader(const AValue: WideString);
    procedure SetPlaceholderText(const AValue: WideString);
    procedure SetMaxLength(AValue: Integer);
    procedure SetTextAlign(AValue: Integer);
    procedure SetCharCase(AValue: Integer);
    procedure SetReadOnly(AValue: Boolean);
    procedure SetPassword(AValue: Boolean);
    procedure SetShowClearButton(AValue: Boolean);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
    procedure SelectAll;
    procedure SetOnChangeTracking(ACallback: NativeInt);
    procedure SetOnClear(ACallback: NativeInt);
  end;

function InitCWSTextBox: ICWSTextBox;
  external 'InitCWSTextBox@files:CWStudioBridge.dll stdcall delayload';

// =============================================================================
// Menus
// =============================================================================

// ICWSCommandBar ----- --------------------------------------------------------
const
  CWS_COMMAND_BUTTON    = 0;
  CWS_COMMAND_TOGGLE    = 1;
  CWS_COMMAND_SEPARATOR = 2;

  CWS_COMMAND_LABEL_BOTTOM    = 0;
  CWS_COMMAND_LABEL_RIGHT     = 1;
  CWS_COMMAND_LABEL_COLLAPSED = 2;

  CWS_COMMAND_ALIGNMENT_RIGHT = 0;
  CWS_COMMAND_ALIGNMENT_LEFT  = 1;

  CWS_OVERFLOW_AUTO      = 0;
  CWS_OVERFLOW_VISIBLE   = 1;
  CWS_OVERFLOW_COLLAPSED = 2;

type
  ICWSCommandBar = interface(IUnknown)
    '{D37A9E61-4B82-4C5F-9A13-E6B7028D451C}'
    procedure CreateCommandBar(AParent: NativeInt);
    procedure DestroyCommandBar;
    function GetHandle: TFmxObject;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetLabelPosition(AValue: Integer);
    procedure SetCommandAlignment(AValue: Integer);
    procedure SetOverflowButtonVisibility(AValue: Integer);
    procedure SetDynamicOverflowEnabled(AValue: Boolean);
    procedure SetAutoSize(AValue: Boolean);
    function AddPrimaryCommand(AKind: Integer;
      const AText, AGlyph, AIconFontFamily: WideString; ACallback: NativeInt)
      : Integer;
    function AddSecondaryCommand(AKind: Integer;
      const AText, AGlyph, AIconFontFamily: WideString; ACallback: NativeInt)
      : Integer;
    function GetPrimaryCommandCount: Integer;
    function GetSecondaryCommandCount: Integer;
    procedure SetCommandEnabled(ASecondary: Boolean; AIndex: Integer;
      AValue: Boolean);
    procedure SetCommandVisible(ASecondary: Boolean; AIndex: Integer;
      AValue: Boolean);
    procedure SetCommandChecked(ASecondary: Boolean; AIndex: Integer;
      AValue: Boolean);
    function GetCommandChecked(ASecondary: Boolean; AIndex: Integer)
      : Boolean;
    procedure OpenOverflow;
    procedure CloseOverflow;
    function IsOverflowOpen: Boolean;
    procedure SetOnOpened(ACallback: NativeInt);
    procedure SetOnClosed(ACallback: NativeInt);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSCommandBar: ICWSCommandBar;
  external 'InitCWSCommandBar@files:CWStudioBridge.dll stdcall delayload';

// ICWSPopupMenu ----- ---------------------------------------------------------
const
  CWS_POPUPMENU_MODE_LIST        = 0;
  CWS_POPUPMENU_MODE_COMMAND_BAR = 1;

type
  ICWSPopupMenu = interface(IUnknown)
    '{F31C8A62-5D74-4E91-AB20-7C6D3E5F8142}'
    procedure CreatePopupMenu(AParent: NativeInt);
    procedure DestroyPopupMenu;
    function AddMenuItem(const AText: WideString; ACallback: NativeInt)
      : Integer;
    function AddSubMenuItem(AParentIndex: Integer; const AText: WideString;
      ACallback: NativeInt): Integer;
    procedure AddMenuSeparator;
    procedure SetItemEnabled(AIndex: Integer; AValue: Boolean);
    procedure SetItemChecked(AIndex: Integer; AValue: Boolean);
    procedure SetItemVisible(AIndex: Integer; AValue: Boolean);
    function GetItemCount: Integer;
    procedure SetMenuMode(AValue: Integer);
    procedure SetPrimaryCount(AValue: Integer);
    procedure SetAcrylicEnabled(AValue: Boolean);
    procedure SetShadowEnabled(AValue: Boolean);
    procedure SetMaxVisibleItems(AValue: Integer);
    procedure SetItemHeight(AValue: Single);
    procedure SetFontFamily(const AValue: WideString);
    procedure SetFontSize(AValue: Single);
    procedure SetBackgroundColor(AValue: Cardinal);
    procedure SetBorderColor(AValue: Cardinal);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetShortcutColor(AValue: Cardinal);
    procedure SetCornerRadius(AValue: Single);
    procedure PopupAt(X, Y: Single);
    procedure Close;
    function IsOpen: Boolean;
    procedure SetOnClosed(ACallback: NativeInt);
  end;

function InitCWSPopupMenu: ICWSPopupMenu;
  external 'InitCWSPopupMenu@files:CWStudioBridge.dll stdcall delayload';

// ICWSMenuBar ----- -----------------------------------------------------------
type
  ICWSMenuBar = interface(IUnknown)
    '{B24F8D61-7C35-4A90-9E12-6D3B5F708241}'
    procedure CreateMenuBar(AParent: NativeInt);
    procedure DestroyMenuBar;
    function GetHandle: TFmxObject;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetMenu(const AMenu: ICWSPopupMenu);
    function GetTitleCount: Integer;
    function GetOpenIndex: Integer;
    procedure OpenMenu(AIndex: Integer);
    procedure CloseMenu;
    procedure SetFillColor(AValue: Cardinal);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSMenuBar: ICWSMenuBar;
  external 'InitCWSMenuBar@files:CWStudioBridge.dll stdcall delayload';

// =============================================================================
// Navigation
// =============================================================================

// ICWSFrame ----- -------------------------------------------------------------
const
  CWS_FRAME_TRANSITION_ENTRANCE = 0;
  CWS_FRAME_TRANSITION_NONE     = 1;

type
  ICWSFrame = interface(IUnknown)
    '{C7A51E83-9D24-4F60-A218-6E3B5D7C9042}'
    procedure CreateFrame(AParent: NativeInt);
    procedure DestroyFrame;
    function GetHandle: TFmxObject;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetNavigationView(AView: NativeInt);
    function Navigate(const APageKey: WideString): Boolean;
    function GetCurrentPageContent: NativeInt;
    function GetCurrentPageKey: WideString;
    function GetEventPageKey: WideString;
    function GoBack: Boolean;
    function GoForward: Boolean;
    procedure ClearBackStack;
    procedure ClearCache;
    function GetCanGoBack: Boolean;
    function GetCanGoForward: Boolean;
    function GetBackStackDepth: Integer;
    procedure SetTransition(AValue: Integer);
    procedure SetAnimations(AValue: Boolean);
    procedure SetOnNavigated(ACallback: NativeInt);
    procedure SetOnNavigatedTo(ACallback: NativeInt);
    procedure SetOnNavigatingFrom(ACallback: NativeInt);
    procedure SetOnNavigatedFrom(ACallback: NativeInt);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSFrame: ICWSFrame;
  external 'InitCWSFrame@files:CWStudioBridge.dll stdcall delayload';

// ICWSNavigationView ----- ----------------------------------------------------
const
  CWS_NAV_PANE_AUTO         = 0;
  CWS_NAV_PANE_LEFT         = 1;
  CWS_NAV_PANE_LEFT_COMPACT = 2;
  CWS_NAV_PANE_LEFT_MINIMAL = 3;
  CWS_NAV_PANE_TOP          = 4;

  CWS_NAV_PANE_STYLE_WINUI = 0;
  CWS_NAV_PANE_STYLE_STORE = 1;

  CWS_NAV_MODE_NEW     = 0;
  CWS_NAV_MODE_BACK    = 1;
  CWS_NAV_MODE_FORWARD = 2;
  CWS_NAV_MODE_REFRESH = 3;

type
  ICWSNavigationView = interface(IUnknown)
    '{E8B42D71-5C96-4A13-8D27-1F60B3C9A542}'
    procedure CreateNavigationView(AParent: NativeInt);
    procedure DestroyNavigationView;
    function GetHandle: TFmxObject;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    function AddMenuItem(const AText, AGlyph, APageKey: WideString)
      : Integer;
    function AddFooterItem(const AText, AGlyph, APageKey: WideString)
      : Integer;
    function AddMenuSeparator: Integer;
    function AddMenuHeader(const AText: WideString): Integer;
    function AddFooterSeparator: Integer;
    function AddFooterHeader(const AText: WideString): Integer;
    procedure DeleteMenuItem(AIndex: Integer);
    procedure DeleteFooterItem(AIndex: Integer);
    procedure ClearItems;
    function GetMenuItemCount: Integer;
    function GetFooterItemCount: Integer;
    function GetItemText(AFooter: Boolean; AIndex: Integer)
      : WideString;
    function GetItemPageKey(AFooter: Boolean; AIndex: Integer)
      : WideString;
    procedure SetItemPageKey(AFooter: Boolean; AIndex: Integer;
      const APageKey: WideString);
    procedure SetItemEnabled(AFooter: Boolean; AIndex: Integer;
      AValue: Boolean);
    procedure SetItemVisible(AFooter: Boolean; AIndex: Integer;
      AValue: Boolean);
    procedure SetSelectedIndex(AIndex: Integer);
    procedure SetSelectedFooterIndex(AIndex: Integer);
    function GetSelectedIndex: Integer;
    function GetSelectedIsFooter: Boolean;
    function GetSelectedText: WideString;
    function GetSelectedPageKey: WideString;
    procedure SetPaneDisplayMode(AValue: Integer);
    procedure SetPaneStyle(AValue: Integer);
    procedure SetPaneTitle(const AValue: WideString);
    procedure SetHeader(const AValue: WideString);
    procedure SetSettingsText(const AValue: WideString);
    procedure SetSearchPlaceholder(const AValue: WideString);
    procedure SetPaneOpen(AValue: Boolean);
    function GetPaneOpen: Boolean;
    procedure SetShowSettings(AValue: Boolean);
    procedure SetShowSearchBox(AValue: Boolean);
    procedure SetShowBackButton(AValue: Boolean);
    procedure SetShowPaneToggleButton(AValue: Boolean);
    procedure SetShowContentBackground(AValue: Boolean);
    procedure SetShowFooterSeparator(AValue: Boolean);
    procedure SetAlwaysShowHeader(AValue: Boolean);
    procedure SetAnimations(AValue: Boolean);
    procedure SetOnSelectionChanged(ACallback: NativeInt);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSNavigationView: ICWSNavigationView;
  external 'InitCWSNavigationView@files:CWStudioBridge.dll stdcall delayload';

// =============================================================================
// Progress
// =============================================================================

// ICWSProgressBar ----- -------------------------------------------------------
type
  ICWSProgressBar = interface(IUnknown)
    '{83CE1A47-5B92-4E06-A7D3-29F4C861B05E}'
    procedure CreateProgressBar(AParent: NativeInt);
    procedure DestroyProgressBar;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetMinimum(AValue: Double);
    procedure SetMaximum(AValue: Double);
    procedure SetValue(AValue: Double);
    function GetValue: Double;
    procedure SetIsIndeterminate(AValue: Boolean);
    procedure SetShowPaused(AValue: Boolean);
    procedure SetShowError(AValue: Boolean);
    procedure SetAnimations(AValue: Boolean);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSProgressBar: ICWSProgressBar;
  external 'InitCWSProgressBar@files:CWStudioBridge.dll stdcall delayload';

// ICWSProgressGauge ----- -----------------------------------------------------
const
  CWS_GAUGE_SHAPE_RING      = 0;
  CWS_GAUGE_SHAPE_HALF_RING = 1;

  CWS_GAUGE_TEXT_NONE         = 0;
  CWS_GAUGE_TEXT_PERCENT      = 1;
  CWS_GAUGE_TEXT_VALUE        = 2;
  CWS_GAUGE_TEXT_VALUE_OF_MAX = 3;
  CWS_GAUGE_TEXT_TEXT         = 4;

  CWS_GAUGE_CAP_ROUND = 0;
  CWS_GAUGE_CAP_FLAT  = 1;

type
  ICWSProgressGauge = interface(IUnknown)
    '{A31E9C62-4A7D-4F85-9B21-C6D3E8A5074F}'
    procedure CreateProgressGauge(AParent: NativeInt);
    procedure DestroyProgressGauge;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetMinimum(AValue: Double);
    procedure SetMaximum(AValue: Double);
    procedure SetValue(AValue: Double);
    function GetValue: Double;
    procedure SetShape(AValue: Integer);
    procedure SetSegments(AValue: Integer);
    procedure SetSegmentGap(AValue: Single);
    procedure SetThickness(AValue: Single);
    procedure SetCap(AValue: Integer);
    procedure SetIndicatorColor(AValue: Cardinal);
    procedure SetTrackColor(AValue: Cardinal);
    procedure SetTextColor(AValue: Cardinal);
    procedure SetTextKind(AValue: Integer);
    procedure SetDecimalPlaces(AValue: Integer);
    procedure SetText(const AValue: WideString);
    procedure SetFontSize(AValue: Single);
    procedure SetFontWeight(AValue: Integer);
    procedure SetAnimations(AValue: Boolean);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSProgressGauge: ICWSProgressGauge;
  external 'InitCWSProgressGauge@files:CWStudioBridge.dll stdcall delayload';

// ICWSProgressRing ----- ------------------------------------------------------
type
  ICWSProgressRing = interface(IUnknown)
    '{F74B2C19-8D63-4A05-BE91-2C7D6E4F830A}'
    procedure CreateProgressRing(AParent: NativeInt);
    procedure DestroyProgressRing;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    procedure SetMinimum(AValue: Double);
    procedure SetMaximum(AValue: Double);
    procedure SetValue(AValue: Double);
    function GetValue: Double;
    procedure SetIsIndeterminate(AValue: Boolean);
    procedure SetIsActive(AValue: Boolean);
    procedure SetBackgroundColor(AValue: Cardinal);
    procedure SetAnimations(AValue: Boolean);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSProgressRing: ICWSProgressRing;
  external 'InitCWSProgressRing@files:CWStudioBridge.dll stdcall delayload';

// ICWSSectionProgress ----- ---------------------------------------------------
const
  CWS_SECTION_SHAPE_BAR    = 0;
  CWS_SECTION_SHAPE_BARS   = 1;
  CWS_SECTION_SHAPE_LINES  = 2;
  CWS_SECTION_SHAPE_PIE    = 3;
  CWS_SECTION_SHAPE_CIRCLE = 4;

  CWS_SECTION_ORIENTATION_HORIZONTAL = 0;
  CWS_SECTION_ORIENTATION_VERTICAL   = 1;

  CWS_SECTION_LEGEND_BOTTOM = 0;
  CWS_SECTION_LEGEND_TOP    = 1;
  CWS_SECTION_LEGEND_LEFT   = 2;
  CWS_SECTION_LEGEND_RIGHT  = 3;

  CWS_SECTION_LEGEND_VALUE             = 0;
  CWS_SECTION_LEGEND_PERCENT           = 1;
  CWS_SECTION_LEGEND_VALUE_AND_PERCENT = 2;
  CWS_SECTION_LEGEND_NONE              = 3;

type
  ICWSSectionProgress = interface(IUnknown)
    '{E8B4D2F1-6C93-47A5-9D20-3F71C5A8B642}'
    procedure CreateSectionProgress(AParent: NativeInt);
    procedure DestroySectionProgress;
    procedure SetPosition(X, Y: Single);
    procedure SetBounds(X, Y, AWidth, AHeight: Single);
    procedure SetAlign(AValue: Integer);
    procedure SetAnchors(AValue: Integer);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Single);
    function AddSection(const AText: WideString; AValue: Double)
      : Integer;
    procedure ClearSections;
    function GetSectionCount: Integer;
    procedure SetSectionValue(AIndex: Integer; AValue: Double);
    procedure SetSectionColor(AIndex: Integer; AColor: Cardinal);
    procedure SetSectionVisible(AIndex: Integer; AValue: Boolean);
    procedure SetShape(AValue: Integer);
    procedure SetOrientation(AValue: Integer);
    procedure SetMaximum(AValue: Double);
    procedure SetShowLegend(AValue: Boolean);
    procedure SetLegendPosition(AValue: Integer);
    procedure SetLegendValues(AValue: Integer);
    procedure SetCenterText(const AValue: WideString);
    procedure SetAnimations(AValue: Boolean);
    procedure SetEnabled(AValue: Boolean);
    procedure SetVisible(AValue: Boolean);
  end;

function InitCWSSectionProgress: ICWSSectionProgress;
  external 'InitCWSSectionProgress@files:CWStudioBridge.dll stdcall delayload';

// =============================================================================
// System
// =============================================================================

// ICWSAppVersion ----- --------------------------------------------------------
type
  ICWSAppVersion = interface(IUnknown)
    '{A7D4E1C8-5B39-4F62-9D10-7C2E8A6B5031}'
    procedure SetFileName(const AValue: WideString);
    function GetFileName: WideString;
    procedure Refresh;
    function IsAvailable: Boolean;
    function GetVersion: WideString;
    function GetFileVersion: WideString;
    function GetProductVersion: WideString;
    function GetProductName: WideString;
    function GetCompanyName: WideString;
    function GetFileDescription: WideString;
    function CompareTo(const AVersion: WideString): Integer;
  end;

function InitCWSAppVersion: ICWSAppVersion;
  external 'InitCWSAppVersion@files:CWStudioBridge.dll stdcall delayload';

// ICWSTrayIcon ----- ----------------------------------------------------------
const
  CWS_TRAY_BALLOON_NONE    = 0;
  CWS_TRAY_BALLOON_INFO    = 1;
  CWS_TRAY_BALLOON_WARNING = 2;
  CWS_TRAY_BALLOON_ERROR   = 3;

type
  ICWSTrayIcon = interface(IUnknown)
    '{C24B7D91-6A35-4E82-BF10-9D7C3A5E8146}'
    procedure SetVisible(AValue: Boolean);
    function GetVisible: Boolean;
    procedure SetHint(const AValue: WideString);
    function GetHint: WideString;
    procedure HideToTray;
    procedure RestoreFromTray;
    function GetInTray: Boolean;
    procedure SetMinimizeToTray(AValue: Boolean);
    procedure SetIconGlyph(const AValue: WideString);
    procedure SetIconFontFamily(const AValue: WideString);
    procedure SetBalloonTitle(const AValue: WideString);
    procedure SetBalloonHint(const AValue: WideString);
    procedure SetBalloonTimeout(AValue: Integer);
    procedure SetBalloonFlags(AValue: Integer);
    procedure ShowBalloonHint;
    procedure HideBalloonHint;
    procedure Refresh;
    procedure SetPopupMenu(const AMenu: ICWSPopupMenu);
    procedure SetOnClick(ACallback: NativeInt);
    procedure SetOnBalloonClick(ACallback: NativeInt);
    procedure SetOnBalloonClose(ACallback: NativeInt);
  end;

function InitCWSTrayIcon: ICWSTrayIcon;
  external 'InitCWSTrayIcon@files:CWStudioBridge.dll stdcall delayload';

// =============================================================================
// Helper procedures and functions
// =============================================================================

function EndTask(HWND: HWND; fShutDown, fForce: BOOL): BOOL;
  external 'EndTask@user32.dll stdcall delayload';

function EndTaskUn(HWND: HWND; fShutDown, fForce: BOOL): BOOL;
  external 'EndTask@user32.dll uninstallonly stdcall delayload';

procedure _CWStudioBridgeShutDown(const UnInstall: Boolean);
  external 'CWStudioBridgeShutDown@files:CWStudioBridge.dll stdcall delayload';

procedure _CWStudioBridgeShutDownUn(const UnInstall: Boolean);
  external 'CWStudioBridgeShutDown@{tmp}\CWStudioBridge.dll uninstallonly stdcall delayload';

procedure CWStudioBridgeShutDown;
begin
  _CWStudioBridgeShutDown(False);
  EndTask(WizardForm.Handle, False, True);
end;

procedure CWStudioBridgeShutDownUn;
begin
  _CWStudioBridgeShutDownUn(True);
  EndTaskUn(UninstallProgressForm.Handle, False, True);
end;

procedure EmptyWizardForm(BaseWidth, BaseHeight: Integer);
begin
  with WizardForm do
  begin
    Height := BaseHeight;
    Width := BaseWidth;

    NextButton.SetBounds(0, 0, 0, 0);
    CancelButton.SetBounds(0, 0, 0, 0);
    BackButton.SetBounds(0, 0, 0, 0);
  end;
end;
