# CWStudioBridge

<p align="center">
  <img src="Examples/Files/setup.ico" alt="CWStudioBridge" width="160">
</p>

**CWStudioBridge — это DLL на Delphi FireMonkey, которая предоставляет установщикам Inno Setup доступ к компонентам CWStudio с оформлением в стиле WinUI через Pascal Script.** Проект адаптирует FMX-компоненты для создания интерфейсов установщика: формы, элементы управления, навигацию, меню, графику и системные функции.

CWStudioBridge использует исходную библиотеку [CWStudio FMX Components Library](https://github.com/czeslaw-wludarczyk/CWStudio-FMX-Components-Library) авторства Czesław Włudarczyk. Компоненты библиотеки сохраняют оригинальную реализацию и визуальный стиль; CWStudioBridge добавляет DLL-обёртки и интерфейсы для взаимодействия с Inno Setup.

Это **не нативные элементы управления Microsoft WinUI 3**. Компоненты реализованы на FireMonkey и воспроизводят визуальный стиль WinUI.

## Возможности

В DLL подключено 59 модулей-обёрток, сгруппированных по назначению:

- **Формы и окна** — формы, диалоговые окна, системное меню и пользовательский заголовок окна.
- **Кнопки** — Button, DropDownButton, HyperlinkButton, RailButton, RepeatButton, SplitButton, ToggleButton и ToggleSplitButton.
- **Контейнеры** — AcrylicPanel, Expander, Panel, ScrollBox, SettingsCard, SettingsExpander и StackPanel.
- **Элементы управления** — CheckBox, RadioButton, RadioButtons, Slider, ToggleSwitch и TrendLabel.
- **Данные** — ListView и TableView.
- **Дата и время** — CalendarDatePicker, CalendarView, DatePicker и TimePicker.
- **Отображение** — PersonPicture, RatingControl, TextBlock и ToolTip.
- **Обратная связь** — InfoBadge и InfoBar.
- **Графика** — HeroImage, Icon и Image.
- **Ввод данных** — AutoSuggestBox, ColorPicker, ComboBox, Memo, NumberBox, PasswordBox и TextBox.
- **Меню** — CommandBar, MenuBar и PopupMenu.
- **Навигация** — NavigationView и Frame.
- **Индикаторы** — ProgressBar, ProgressGauge, ProgressRing и SectionProgress.
- **Системные функции** — AppVersion и TrayIcon.

Внешний вид компонентов ориентирован на WinUI. Поддерживаются светлая, тёмная и системная темы, а также настройка акцентного цвета и параметров оформления окна там, где это предусмотрено API компонентов.

## Примеры

В каталоге [Examples](Examples/) находятся 31 пример Inno Setup. Они демонстрируют отдельные компоненты и группы компонентов, включая формы, кнопки, элементы ввода, списки, навигацию, диалоги, меню и системный трей.

Общие объявления интерфейсов и импортов для Pascal Script находятся в [CWStudioBridgeHandle.iss](Examples/Modules/CWStudioBridgeHandle.iss). В примерах этот файл подключается директивой:

```pascal
#include "Modules\\CWStudioBridgeHandle.iss"
```

Примеры используют DLL с внутренним именем `CWStudioBridge.dll`. Перед запуском соберите проект и укажите путь к полученной DLL в секции `[Files]` соответствующего ISS-файла. Например, пример форм содержит:

```ini
[Files]
Source: "Modules\\CWStudioBridge.dll"; Flags: dontcopy
```

Примеры являются исходными ISS-файлами, а не готовыми установщиками.

## Требования

- **Inno Setup 7.1.1 или новее.** Минимальная версия проверяется в файле объявлений `CWStudioBridgeHandle.iss`.
- **Inno Setup x64.** Проект предназначен для 64-разрядного процесса установщика и DLL Win64.
- **Embarcadero RAD Studio 13.2 Florence / Delphi 13.2** — среда разработки проекта.
- **FireMonkey (FMX)** — основа визуальных компонентов.
- **RadiantShapes FMX и Skia4Delphi** — пакеты, указанные в настройках проекта RAD Studio. Их исходники и установочные файлы в репозитории не поставляются.

## Структура проекта

| Путь | Назначение |
| --- | --- |
| `CWStudioBridge.dpr` | Исходный файл DLL и список подключённых модулей. |
| `CWStudioBridge.dproj` | Настройки проекта RAD Studio. |
| `Source/` | Исходные компоненты CWStudio FMX Components Library. |
| `Buttons/`, `Containers/`, `Controls/` | Обёртки кнопок, контейнеров и элементов управления. |
| `Data/`, `DateTime/`, `Display/` | Обёртки списков, таблиц, даты, времени и отображения. |
| `Feedback/`, `Forms/`, `Graphics/` | Обёртки уведомлений, форм и графики. |
| `Input/`, `Menus/`, `Navigation/` | Обёртки ввода, меню и навигации. |
| `Progress/`, `System/` | Индикаторы выполнения и системные функции. |
| `Fixes/D13/` | Модифицированный исходный файл `FMX.Platform.Win.pas` для Delphi 13.2. Он сохраняет уведомление Embarcadero и исключён из лицензии CWStudioBridge. |
| `Examples/` | Примеры Inno Setup. |
| `Examples/Modules/` | Общий файл объявлений интерфейсов и импортов для Pascal Script. |
| `Examples/Files/` | Иконка и ресурсы демонстрационных установщиков. |

## Сборка DLL

1. Откройте `CWStudioBridge.dproj` в RAD Studio 13.2.
2. Выберите конфигурацию `Release`.
3. Выберите платформу `Win64`.
4. Соберите проект.

Выходной каталог задаётся настройками проекта и включает платформу и конфигурацию: `Win64/Release/`.

Для сборки на другой машине должны быть доступны FMX и внешние пакеты, указанные в `.dproj`.

## Использование из Inno Setup

1. Соберите DLL для Win64.
2. Скопируйте её в каталог, на который ссылается директива `Source` в секции `[Files]` вашего ISS-файла.
3. Подключите `CWStudioBridgeHandle.iss`.
4. Создайте форму через `InitCWSFormHandle`, настройте её и вызовите `Show`.

Минимальный пример на основе демонстрационного скрипта:

```pascal
[Files]
Source: "Modules\\CWStudioBridge.dll"; Flags: dontcopy

[Code]
#include "Modules\\CWStudioBridgeHandle.iss"

var
  CWSForm: ICWSForm;

procedure InitializeWizard;
begin
  EmptyWizardForm(640, 480);

  CWSForm := InitCWSFormHandle;
  CWSForm.SetTheme(CWS_THEME_DARK);
  CWSForm.SetBackdrop(CWS_BACKDROP_MICA);
  CWSForm.CreateForm(WizardForm.Handle);
  CWSForm.Show;
end;

procedure DeinitializeSetup;
begin
  CWStudioBridgeShutDown;
end;
```

Подробные объявления интерфейсов, константы и остальные фабричные функции находятся в `CWStudioBridgeHandle.iss`. Имена интерфейсов, GUID, порядок методов, типы параметров и соглашение вызова должны совпадать с реализацией DLL.

## Лицензия и авторство

Оригинальные компоненты CWStudio в каталоге `Source/` распространяются по лицензии MIT с обязательным указанием авторства Czesław Włudarczyk. Условия требуют сохранять уведомление об авторских правах и текст лицензии, а также показывать в приложении видимую информацию об авторе компонентов, например:

`Uses CWStudio components by Czesław Włudarczyk`

Оригинальная лицензия CWStudio полностью приведена в корневом файле [LICENSE](LICENSE). В том же файле отдельно приведена MIT-лицензия на оригинальный код CWStudioBridge, написанный audiofeel: DLL-обёртки, объявления Pascal Script, примеры и документацию. Эти лицензии имеют разные области действия.

Модифицированный файл Embarcadero `FMX.Platform.Win.pas` сохраняет исходное уведомление Embarcadero и исключён из лицензии CWStudioBridge. Сведения о сторонних компонентах и границах лицензирования приведены в [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

## Обратная связь

Ошибки, предложения и вопросы по CWStudioBridge можно отправлять через [GitHub Issues](https://github.com/audiofeel/CWStudioBridge/issues).
