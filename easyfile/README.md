# Easy·File (1995–1996)

A text-mode file manager for MS-DOS, written in Turbo Pascal. It shows one to four directory panels at once, has pull-down menus and a DOS command line, and comes with its own file viewer (text and hex), a calculator, an ASCII table, a screen saver and a built-in help system. It was released as shareware, so the source exists in two variants: registered and shareware.

![Easy·File: start-up, menus, two panels, the viewer, the ASCII table and the calculator](screenshots/easyfile.gif)

*The animation shows the shareware build. It is slightly sped up, and most of the 10-second registration reminder at start-up has been cut.*

| | |
|---|---|
| **Year** | 1995–1996. A comment in `ENTORNO.PAS` records the project start as Saturday 18 March 1995; the About box is dated 18 January 1996; the executables are dated February 1996. |
| **Platform** | MS-DOS, 80×25 text mode |
| **Language** | Borland Turbo Pascal (the compiler version is not recorded in the source), plus three small linked-in object files |
| **Interface language** | Spanish |
| **Credited author** | Mariano Nicolás Birnios ("MNB Sistemas"), as shown on the start-up box, in the About box and in `LEAME.TXT` |
| **Status** | Complete. The shareware build was run for this page: panels, menus, viewer, ASCII table, calculator and help were all exercised. File operations (copy, move, delete, rename, attributes), search, compare, filter, the screen saver and running programs were read in the source but not exercised. The registered build was not run. |

The program calls itself v1.5 on screen, while `LEAME.TXT` and `REGISTRO.TXT` still say v1.2 and the loader passes an internal "v1.0" marker.

## How to use

Start it with `EF` (not `ENTORNO`, which refuses to run on its own). The shareware build first shows a registration reminder that counts down from 10.

**Main screen.** The highlighted bar moves over the file list; the path of the panel is shown under it, a DOS prompt below that, and the function-key bar on the last line.

| Key | Action |
|---|---|
| Arrows, `PgUp`, `PgDn`, `Home`, `End` | Move in the list |
| `Enter` | Enter a directory, or run an `.EXE`, `.COM` or `.BAT` file; if something has been typed on the command line, run that instead |
| `Tab` | Switch to the next panel |
| `Ins` | Tag or untag the file under the bar |
| `+` / `-` / `*` | Select by mask / deselect by mask / invert the selection |
| `F1` / `Ctrl+F1` | Help for the current screen / help contents |
| `F2` | View the file (EF_VER) |
| `F3` | Edit the file with the external editor configured under Opciones → Editor |
| `F4` / `F5` / `F6` | Move / copy / rename |
| `F7` / `F8` | Create a directory / delete |
| `F9` | Quit |
| `Ctrl+R` / `Ctrl+O` / `Ctrl+F` / `Ctrl+U` | Change path / sort order / filter / drive |
| `Ctrl+A` | Change file attributes |
| `Ctrl+B` / `Ctrl+C` | Search for files / compare two files |
| `Alt+F1` | Number of panels (1 to 4) |
| `Alt+F2` / `Alt+F3` / `Alt+F4` | Date and time / look at the DOS screen / save the options |
| `Alt+F5` / `Alt+F6` | ASCII table (space bar switches between codes 0–127 and 128–255) / calculator |
| `Alt+F10` | Start the screen saver now |
| `Esc` | Open the menu bar (Paneles, Archivos, Comandos, Opciones, Utiles, Ayuda); the `Alt` + highlighted-letter shortcuts open a menu directly |
| Any other character | Goes to the DOS command line at the bottom |

**Viewer (EF_VER).** `F2` cycles between three modes: *Texto* (line-based, with line and column counters), *Normal* (raw 80-column dump) and *Hex*. `F3` searches (text mode only, according to the program's own "Limitaciones" help page), `F4` opens the calculator, `Esc` returns to the panels.

**Calculator (EF_CALC).** Type numbers and `+ - * /` on the keyboard, `Enter` or `=` for the result. The display shows the value in decimal, hexadecimal, binary and octal, plus the character with that code. `S` changes sign; `%`, `P`, `M`, `H` and `\` select the other operations on the keypad. `Esc` closes it.

| Pull-down menu | Viewer showing LEAME.TXT |
|---|---|
| ![The Opciones menu](screenshots/menu.png) | ![EF_VER in text mode](screenshots/viewer.png) |

| Calculator | Help |
|---|---|
| ![EF_CALC after 125 + 75](screenshots/calculator.png) | ![First help page](screenshots/help.png) |

## How it's built

Easy·File is five separate executables, each with its own folder here:

| Folder | Builds | What it is |
|---|---|---|
| [`EF_LOAD/`](EF_LOAD) | `EF.EXE` | The loader, a single file: [`EF.PAS`](EF_LOAD/EF.PAS). |
| [`SHARE/`](SHARE) | `ENTORNO.EXE` | The file manager itself, shareware build. |
| [`REGISTER/`](REGISTER) | `ENTORNO.EXE` | The same program, registered build. |
| [`SHARE/CHECKSUM/`](SHARE/CHECKSUM), [`REGISTER/CHECKSUM/`](REGISTER/CHECKSUM) | `EF_CHK.EXE` | The integrity checker, [`EF_CHK.PAS`](SHARE/CHECKSUM/EF_CHK.PAS), one per build. |
| [`EF_VER/`](EF_VER) | `EF_VER.EXE` | The file viewer. |
| [`EF_CALC/`](EF_CALC) | `EF_CALC.EXE` | The calculator. |

### The loader and the "exit and come back" trick

A DOS file manager that runs other programs has a memory problem: while the child runs, the manager is still loaded. Easy·File solves it by splitting itself in two.

- [`EF.PAS`](EF_LOAD/EF.PAS) is tiny (`{$M 2700, 0, 0}`: a 2.7 KB stack and no heap). It finds its own directory (current directory, then each entry of `PATH`), runs `EF_CHK.EXE`, then runs `ENTORNO.EXE` with a marker string as its first parameter.
- When the user launches something, `ENTORNO` does not `Exec` it. `EjecutarAr` and `EjecutarCom` in [`PROCEDIM.PAS`](SHARE/PROCEDIM.PAS) write what to run into `EJECUTA.TMP`, save the whole session state (`PANELES.TMP`, `VARS.TMP`, `FILTRO.TMP`, and the saved DOS screen in `ARPANDOS.TMP`) and terminate with exit code 14 (a command line) or 15 (a file).
- The loader's loop sees the non-zero exit code, runs the command (through `COMSPEC /C` for command lines, directly otherwise), and starts `ENTORNO` again with a second marker (`VieneDeBucle`) so that it reloads the saved state and reappears exactly where it was.
- The viewer and the calculator are launched the same way, which is why they are separate programs.

`LEAME.TXT` tells users that only about 7 KB of Easy·File stays in memory while another program runs.

### Integrity checks

The loader sums the first 100 bytes of `EF_CHK.EXE` and checks its size; `EF_CHK` in turn sums every byte of `ENTORNO.EXE` and compares it with a constant. If either check fails, the program prints a warning that the file may be infected by a virus and then enters an endless loop that writes zeros over low memory (`Mem[$0 : n] := 0`), which wipes the interrupt vector table and hangs the machine. The two `EF_CHK.PAS` files differ only in the expected size and checksum of their `ENTORNO.EXE`.

### The main program (`SHARE/` and `REGISTER/`)

| File | Contents |
|---|---|
| [`ENTORNO.PAS`](SHARE/ENTORNO.PAS) | Main program: initialisation and `Listado`, the key-dispatch loop of the active panel. |
| [`UNIDAD.PAS`](SHARE/UNIDAD.PAS) | About 4,800 lines with nearly all the features. Its header indexes the sections: directories, panels, variables/configuration, date and time, copy and move, delete, attributes, command line, the Insert key (tagging), sorting, menus. |
| [`PROCEDIM.PAS`](SHARE/PROCEDIM.PAS) | General library: direct-to-video-memory text output, windows that save and restore what is under them, boxes, string helpers, date/time formatting, panel frames, list scrolling, the ASCII table, the start-up boxes. |
| [`AYUDA_EF.PAS`](SHARE/AYUDA_EF.PAS) | The help system: page texts stored as string arrays, a scrolling page viewer with Next/Previous/Index buttons, and the About box. |
| [`TREE.PAS`](SHARE/TREE.PAS) | Recursive directory-tree walker with callbacks for "enter directory", "leave directory" and "process file"; used by file search and by the operations that work on whole directories. |
| [`TECLADO.PAS`](SHARE/TECLADO.PAS) | Keyboard unit: reads the BIOS shift-state byte at `0040:0017` for Ctrl/Alt/Shift and the lock keys, and provides `DevTecla`, which calls user-installable procedures while waiting for a key (that is how the screen saver and `F1` help hook in). |
| [`INTROPAS.PAS`](SHARE/INTROPAS.PAS) | Input-field routines `Intro` and `IntroPath`, configured by packed strings for position, colors and allowed character classes. |
| [`EF_PP.PAS`](SHARE/EF_PP.PAS) | "Protector de Pantallas": the screen saver, its artwork stored as character/attribute strings, and its timeout setting. |
| [`BREAK.PAS`](SHARE/BREAK.PAS) | Disables Ctrl+Break by pointing interrupts `$1B` and `$23` at an empty procedure. |
| [`BITS.PAS`](SHARE/BITS.PAS) | Bit test/set/clear helpers. |
| [`GLOBALES.PAS`](SHARE/GLOBALES.PAS) | Shared types and variables, kept in one unit to avoid circular unit references. A panel holds up to 650 entries (`MaxArchs`). |
| `ASCII1.OBJ`, `ASCII2.OBJ` | The two ASCII-table screens, stored as raw screen images and linked in with `{$L}`. `TablaASCII` shows one by copying 3,680 bytes (23 rows of 80 character/attribute pairs) straight into video memory. They are data, not code, and are needed to build. |
| `LEAME.TXT`, `REGISTRO.TXT`, `FILE_ID.DIZ` | The documentation shipped with the program: read-me, registration form (shareware only) and BBS description. |
| `Z.BAT`, `__BUGS.EF` | The author's clean-up/backup batch file and a short to-do note. |

### Registered vs. shareware

The two folders are almost identical. Comparing them file by file, the shareware build differs in:

- `CuadritoShare` in `PROCEDIM.PAS`, the start-up reminder box with a beep and a 10-second countdown, and its call in `ENTORNO.PAS`;
- the About box text ("VERSION SHAREWARE" instead of "VERSION REGISTRADA") and an extra help page about registering, in `AYUDA_EF.PAS`;
- a longer `LEAME.TXT` and the `REGISTRO.TXT` form;
- the checksum constants in `EF_CHK.PAS`.

Going the other way, the registered build also saves and restores the per-panel filter flags in `VARS.TMP`, which the shareware source does not. The rest of the differences are whitespace and letter case.

### The viewer (`EF_VER/`)

[`EF_VER.PAS`](EF_VER/EF_VER.PAS) switches between three mode loops: `Principal` (text mode, in the main file), `Normal` in [`NORM.PAS`](EF_VER/NORM.PAS) and `Hex` in [`HEX_VIEW.PAS`](EF_VER/HEX_VIEW.PAS). [`VIEWER.PAS`](EF_VER/VIEWER.PAS) has the shared machinery: loading the file in blocks as the user scrolls (`MasDatos`, `MenosDatos`), the status line, the scroll bar and search. [`TEC.PAS`](EF_VER/TEC.PAS) has the cursor-key handlers and [`PANTALLA.PAS`](EF_VER/PANTALLA.PAS) the screen output. The remaining units are trimmed copies of the ones in the main program.

### The calculator (`EF_CALC/`)

[`EF_CALC.PAS`](EF_CALC/EF_CALC.PAS) draws the keypad with box characters, "presses" each button on screen for 150 ms when its key is typed, and computes with `Extended` values. It saves the part of the screen it covers and restores it on exit, so it appears as a panel on top of the file manager.

`MAT.OBJ` (present in both `EF_CALC/` and `EF_VER/`) supplies the external functions `HexStr`, `OctStr` and `BinStr`. Its header says it was assembled with Turbo Assembler 1.01 from a file called `SUCNVRT.ASM`; that assembly source is not part of this archive.

### Credits inside the source

The header of `TREE.PAS` thanks an unnamed person who provided the source that the unit was adapted from. The header of `TECLADO.PAS` is an open note from the author allowing others to modify the unit, as long as it is not redistributed under another name.

## Running it today

The original executables run under [DOSBox-X](https://dosbox-x.com/); that is how the captures on this page were made (default 3000 cycles, shareware build, started with `EF`).

Rebuilding from this source was not attempted. Anyone who tries should know:

- Each folder is a separate Turbo Pascal program; compile `EF.PAS`, `ENTORNO.PAS`, `EF_CHK.PAS`, `EF_VER.PAS` and `EF_CALC.PAS` and put the five executables in one directory, together with the `.OBJ` files where the `{$L}` directives expect them.
- **The integrity checks will fire on a rebuilt program.** A new `ENTORNO.EXE` or `EF_CHK.EXE` will not match the size and checksum constants in `EF_CHK.PAS` and `EF.PAS`, and the failure path deliberately overwrites low memory. Update the constants or remove the `CheckSum` calls first, and only experiment inside an emulator.
- The `Z.BAT` files are the author's housekeeping scripts (they delete `.BAK`, `.TPU` and `.EXE` files and copy the folder to a backup path); they are not build scripts.

## About this copy

The text files had their character encoding changed from DOS code page 437 to UTF-8, so that the Spanish accents and the many box-drawing characters in the comments and screen layouts display correctly on GitHub. To compile them with a DOS compiler they would need to be converted back to code page 437. The `.OBJ` files are unchanged binaries. Nothing else was altered.

The compiled programs are not included. The original folder also had a `CHECKSUM.EXE` tool, which was left out for the same reason; its source was not among the files.
