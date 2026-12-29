{$LIBPREFIX ''}

{$IFDEF WIN64}
  {$LIBSUFFIX '_x64'}
{$ELSE}
  {$IFDEF WIN32}
    {$LIBSUFFIX '_x86'}
  {$ENDIF}
{$ENDIF}

library CWStudioBridge;

{$WEAKLINKRTTI ON}
{$RTTI EXPLICIT METHODS([]) PROPERTIES([]) FIELDS([])}

{$R *.res}

uses
  CWSBridge.Forms in 'Forms\CWSBridge.Forms.pas',
  CWSBridge.WinUtils in 'Forms\CWSBridge.WinUtils.pas',
  CWSBridge.ContentDialog in 'Forms\CWSBridge.ContentDialog.pas',
  CWSBridge.DialogForm in 'Forms\CWSBridge.DialogForm.pas',
  CWSBridge.SystemMenu in 'Forms\CWSBridge.SystemMenu.pas',
  CWSBridge.TitleBar in 'Forms\CWSBridge.TitleBar.pas',
  CWSBridge.Button in 'Buttons\CWSBridge.Button.pas',
  CWSBridge.DropDownButton in 'Buttons\CWSBridge.DropDownButton.pas',
  CWSBridge.HyperlinkButton in 'Buttons\CWSBridge.HyperlinkButton.pas',
  CWSBridge.RailButton in 'Buttons\CWSBridge.RailButton.pas',
  CWSBridge.RepeatButton in 'Buttons\CWSBridge.RepeatButton.pas',
  CWSBridge.SplitButton in 'Buttons\CWSBridge.SplitButton.pas',
  CWSBridge.ToggleButton in 'Buttons\CWSBridge.ToggleButton.pas',
  CWSBridge.ToggleSplitButton in 'Buttons\CWSBridge.ToggleSplitButton.pas',
  CWSBridge.AcrylicPanel in 'Containers\CWSBridge.AcrylicPanel.pas',
  CWSBridge.Expander in 'Containers\CWSBridge.Expander.pas',
  CWSBridge.Panel in 'Containers\CWSBridge.Panel.pas',
  CWSBridge.ScrollBox in 'Containers\CWSBridge.ScrollBox.pas',
  CWSBridge.SettingsCard in 'Containers\CWSBridge.SettingsCard.pas',
  CWSBridge.SettingsExpander in 'Containers\CWSBridge.SettingsExpander.pas',
  CWSBridge.StackPanel in 'Containers\CWSBridge.StackPanel.pas',
  CWSBridge.CheckBox in 'Controls\CWSBridge.CheckBox.pas',
  CWSBridge.RadioButton in 'Controls\CWSBridge.RadioButton.pas',
  CWSBridge.RadioButtons in 'Controls\CWSBridge.RadioButtons.pas',
  CWSBridge.Slider in 'Controls\CWSBridge.Slider.pas',
  CWSBridge.ToggleSwitch in 'Controls\CWSBridge.ToggleSwitch.pas',
  CWSBridge.TrendLabel in 'Controls\CWSBridge.TrendLabel.pas',
  CWSBridge.ListView in 'Data\CWSBridge.ListView.pas',
  CWSBridge.TableView in 'Data\CWSBridge.TableView.pas',
  CWSBridge.CalendarDatePicker in 'DateTime\CWSBridge.CalendarDatePicker.pas',
  CWSBridge.CalendarView in 'DateTime\CWSBridge.CalendarView.pas',
  CWSBridge.DatePicker in 'DateTime\CWSBridge.DatePicker.pas',
  CWSBridge.TimePicker in 'DateTime\CWSBridge.TimePicker.pas',
  CWSBridge.PersonPicture in 'Display\CWSBridge.PersonPicture.pas',
  CWSBridge.RatingControl in 'Display\CWSBridge.RatingControl.pas',
  CWSBridge.TextBlock in 'Display\CWSBridge.TextBlock.pas',
  CWSBridge.ToolTip in 'Display\CWSBridge.ToolTip.pas',
  CWSBridge.InfoBadge in 'Feedback\CWSBridge.InfoBadge.pas',
  CWSBridge.InfoBar in 'Feedback\CWSBridge.InfoBar.pas',
  CWSBridge.HeroImage in 'Graphics\CWSBridge.HeroImage.pas',
  CWSBridge.Icon in 'Graphics\CWSBridge.Icon.pas',
  CWSBridge.Image in 'Graphics\CWSBridge.Image.pas',
  CWSBridge.AutoSuggestBox in 'Input\CWSBridge.AutoSuggestBox.pas',
  CWSBridge.ColorPicker in 'Input\CWSBridge.ColorPicker.pas',
  CWSBridge.ComboBox in 'Input\CWSBridge.ComboBox.pas',
  CWSBridge.Memo in 'Input\CWSBridge.Memo.pas',
  CWSBridge.NumberBox in 'Input\CWSBridge.NumberBox.pas',
  CWSBridge.PasswordBox in 'Input\CWSBridge.PasswordBox.pas',
  CWSBridge.TextBox in 'Input\CWSBridge.TextBox.pas',
  CWSBridge.CommandBar in 'Menus\CWSBridge.CommandBar.pas',
  CWSBridge.MenuBar in 'Menus\CWSBridge.MenuBar.pas',
  CWSBridge.PopupMenu in 'Menus\CWSBridge.PopupMenu.pas',
  CWSBridge.NavigationView in 'Navigation\CWSBridge.NavigationView.pas',
  CWSBridge.Frame in 'Navigation\CWSBridge.Frame.pas',
  CWSBridge.ProgressBar in 'Progress\CWSBridge.ProgressBar.pas',
  CWSBridge.ProgressGauge in 'Progress\CWSBridge.ProgressGauge.pas',
  CWSBridge.ProgressRing in 'Progress\CWSBridge.ProgressRing.pas',
  CWSBridge.SectionProgress in 'Progress\CWSBridge.SectionProgress.pas',
  CWSBridge.AppVersion in 'System\CWSBridge.AppVersion.pas',
  CWSBridge.TrayIcon in 'System\CWSBridge.TrayIcon.pas';
end.
