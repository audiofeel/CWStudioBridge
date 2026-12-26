# Third-party notices

CWStudioBridge is a mixed-source repository. The MIT license for original code authored by audiofeel applies only within the scope defined in the root [LICENSE](LICENSE). It does not supersede the terms of CWStudio source, Embarcadero platform source, third-party code, binaries, resources, or external packages.

This file records the origins and licensing boundaries currently identified by the project author. It is not a substitute for each upstream project's license or the applicable vendor agreement.

## CWStudio FMX Components Library

- **Author:** Czesław Włudarczyk, CWStudio
- **Source:** https://github.com/czeslaw-wludarczyk/CWStudio-FMX-Components-Library
- **Related files:** Original CWStudio component implementation under `Source/`.
- **License:** MIT License with attribution requirement, Copyright (c) 2026 Czesław Włudarczyk, CWStudio.

The original copyright and attribution requirement are preserved. Applications built using CWStudio components must display visible attribution, for example:

`Uses CWStudio components by Czesław Włudarczyk`

The complete upstream license text is reproduced in the root [LICENSE](LICENSE), in the separate `Third-party license: CWStudio FMX Components Library` section. The CWStudio source is excluded from the CWStudioBridge MIT license.

## Embarcadero FireMonkey platform source

- **File:** `Fixes/D13/FMX.Platform.Win.pas`
- **Copyright notice in source:** Copyright (c) 2011–2026 Embarcadero Technologies, Inc.
- **Origin:** Embarcadero Delphi / FireMonkey source, modified for this project.

The file retains its Embarcadero copyright and proprietary-rights notice. It is not covered by the CWStudioBridge MIT license or by the CWStudio component license. Its use and redistribution remain subject to the applicable RAD Studio license and Embarcadero distribution requirements. Preserve the original notice in the source file.

## External build packages

### Skia4Delphi

- Upstream: https://github.com/skia4delphi/skia4delphi
- Role: External package referenced by the RAD Studio project configuration.
- The complete Skia4Delphi library is not included in this repository. Its own source code and license remain subject to the upstream terms.

### RadiantShapes FMX

- Role: External FMX package referenced by the RAD Studio project configuration.
- The RadiantShapes implementation is not included in this repository. The package is subject to its own vendor terms.

## CWStudioBridge-specific code

The DLL interface wrappers, Pascal Script declarations, Inno Setup examples, and project documentation authored by audiofeel are covered by the MIT license in the root [LICENSE](LICENSE), only to the extent that these files contain original audiofeel-authored material and do not include code covered by third-party terms.
