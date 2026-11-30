# Structure Frontend

A Java Swing desktop application providing a graphical interface for the [STRUCTURE](https://web.stanford.edu/group/pritchardlab/structure.html) population genetics software. It allows users to configure simulation parameters, launch STRUCTURE runs, and visualize results through various plots (FST, Alpha, Likelihood, LnPD, Recombination, sampling ratio, phylogenetic trees).

> This is an unofficial, modified redistribution of the STRUCTURE 2.3.4 frontend, made with the permission of Jonathan Pritchard. It is not maintained or endorsed by the Pritchard lab. The official page is https://web.stanford.edu/group/pritchardlab/structure.html.

## Citation

If you use STRUCTURE, cite the original papers, not this repository:

- Pritchard JK, Stephens M, Donnelly P (2000). Inference of population structure using multilocus genotype data. *Genetics* 155:945-959.

Depending on the models used, also cite Falush et al. (2003, *Genetics* 164:1567-1587), Falush et al. (2007, *Molecular Ecology Notes* 7:574-578) and Hubisz et al. (2009, *Molecular Ecology Resources* 9:1322-1332). Full references are in [NOTICE](NOTICE).

## Licence

The original STRUCTURE code has no licence; redistribution of modified versions is permitted by its author. Changes made in this repository are under the MIT License. PHYLIP (`library/neighbor`) keeps its own non-commercial terms. See [LICENSE](LICENSE) and [NOTICE](NOTICE).

## Requirements

- **macOS** Apple Silicon (ARM64), macOS 13 or later
- **Java 1.8** (`java -version` should report `1.8.x`)
- **clang** (included with Xcode Command Line Tools: `xcode-select --install`)
- The **STRUCTURE binary** (separate download, see below)

## Quick start

### 1. Build the neighbor-joining tree binary

```bash
cd library/neighbor
make          # compiles → ./neighbor (arm64)
make verify   # confirms: Mach-O 64-bit executable arm64
```

### 2. Install the STRUCTURE binary

The simulation engine is a separate program. Place the ARM64 STRUCTURE binary at:

```
bin/structure
```

```bash
mkdir -p bin
cp /path/to/structure bin/structure
chmod +x bin/structure
```

### 3. Launch the application

```bash
java -jar class/Structure.jar
```

`class/Structure.jar` is no longer stored in the repository: it bundled precompiled third-party classes without their licences. It will be produced by the build (work in progress).

Or double-click **Structure.app** in `/Applications` (see macOS app section below).

---

## Project structure

```
structure_frontend_src/
├── class/Structure.jar          # Java application archive (built, not versioned)
├── bin/structure                # STRUCTURE binary (not included — place here)
├── library/neighbor/            # PHYLIP 3.68 neighbor-joining C source
│   ├── neighbor.c               # Main program (includes drawtree.c directly)
│   ├── phylip.c / phylip.h      # Core PHYLIP library
│   ├── dist.c / dist.h          # Distance matrix utilities
│   ├── draw.c / draw2.c / draw.h # Plot rendering
│   ├── drawtree.c               # Tree drawing (included by neighbor.c, not compiled separately)
│   └── Makefile                 # ARM64-targeted build (see below)
├── library/neighbor/plots/      # Working directory for neighbor I/O (infile, outfile, intree)
├── Controller/                  # Java: application logic
├── Gui/                         # Java: UI components, dialogs, wizards
├── Obj/                         # Java: data models (NProjObj, NSimObj, ObjIO)
├── Plot/                        # Java: plot managers (FST, Alpha, Likelihood…)
├── Graph/ Tree/ Triangle/       # Java: custom 2D charting engines
├── Proc/AppProc.java            # Java: background thread running the STRUCTURE process
├── Loader/                      # Java: .rst result file parser
├── Postscript/                  # Java: PostScript export
├── images/                      # Application icons and assets
├── Structure.app/               # macOS application bundle (see below)
├── memory/                      # Session memory for Claude Code
└── CLAUDE.md                    # Guidance file for Claude Code
```

---

## macOS application bundle

`Structure.app` is a native macOS application bundle located in the project root and installed in `/Applications`. It launches the Java frontend with the correct working directory and dock icon.

**Launcher:** `Structure.app/Contents/MacOS/Structure`

```bash
# The dock icon is fixed by passing -Xdock flags to the JVM:
exec java \
  -Xdock:name="Structure" \
  -Xdock:icon="...icon.icns" \
  -jar class/Structure.jar
```

To add it to the Dock: open Finder → Applications → drag **Structure** to the Dock, or right-click its icon while running → Options → Keep in Dock.

---

## ARM64 port — changes made

### `library/neighbor/Makefile` — rewritten

The original Makefile used `gcc` with no architecture target and enabled X11 (`-DX`), which is incompatible with Apple Silicon. The Makefile was replaced with an ARM64-targeted build:

| Setting | Old | New |
|---|---|---|
| Compiler | `gcc` | `clang` |
| Target | *(none)* | `-target arm64-apple-macos13` |
| X11 flag | `-DX` | *(removed — X11 not available on ARM64 without XQuartz)* |
| C standard | *(implicit)* | `-std=c11` |
| Suppressed warnings | *(none)* | `-Wno-deprecated-register`, `-Wno-macro-redefined`, `-Wno-implicit-function-declaration`, `-Wno-comment` |

**Critical:** `drawtree.c` is `#include`-d textually inside `neighbor.c` (line 12) and must **not** be passed as a separate compilation unit — doing so causes duplicate symbol errors at link time.

### `library/neighbor/neighbor.c` — line 11

Removed a stray semicolon after an `#include` directive:

```c
// Before
#include "draw.h";

// After
#include "draw.h"
```

### `Structure.app` — created

A macOS `.app` bundle was created to allow launching from the Dock:

- `Contents/MacOS/Structure` — shell launcher (`cd` to project root + `java -jar`)
- `Contents/Info.plist` — bundle metadata
- `Contents/Resources/icon.icns` — icon converted from `images/icon.jpeg` via `sips` + `iconutil`
- `-Xdock:name` and `-Xdock:icon` JVM flags prevent macOS from replacing the icon with the Java coffee cup during launch

---

## Known limitations

- **STRUCTURE binary not included.** The simulation engine (`bin/structure`) must be obtained separately and compiled for ARM64. The frontend will open without it, but simulation runs will fail.
- **Java 1.8 required.** The JAR was built against Java 1.6/1.8. It has not been tested with newer JVM versions.
- **Absolute path in launcher.** `Structure.app/Contents/MacOS/Structure` hardcodes `/Users/loic/structure_frontend_src` as `APP_DIR`. Update this if the project is moved.
