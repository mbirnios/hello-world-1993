# Dynamic Help (1994)

An interactive introduction to the PC for beginners, written in QuickBASIC for MS-DOS. The main screen is a line drawing of a desktop computer: you move a pointer over its parts to read what each one is, press `F10` on the buttons to see what they would do (switch the monitor off, toggle Turbo, reset the machine and watch a simulated BIOS start-up), and open a "library" with three illustrated manuals: MS-DOS commands, the keyboard and the monitor.

![Exploring the drawn PC, the simulated reset, the help text and the library](screenshots/dynamic.gif)

| | |
|---|---|
| **Year** | 1994 (copyright on the opening screen; executable dated January 1995) |
| **Platform** | MS-DOS, EGA 640×350 in 16 colors (`SCREEN 9`) with text-mode pages for the manuals; a monochrome option uses Hercules graphics (`SCREEN 3`) |
| **Language** | Microsoft QuickBASIC (multi-module program; the sources were saved in QuickBASIC's binary format) |
| **Interface language** | Spanish |
| **Credited author** | "Bal-Mar Software Inc." |
| **Status** | Complete. The color mode, the PC screen, the DOS command reference and the monitor manual were run for this README. The keyboard manual and the monochrome mode were read in the source but not exercised (the keyboard lessons ask for capital letters, which the recording tool could not type). |

## How to use

1. At the opening screen answer `C` (color) or `M` (monochrome). The answer is saved in `SETUP.DAT`.
2. In color mode you get the drawing of the PC with a small square pointer. Move it with the arrow keys; the two lines at the bottom right describe whatever it is over: disk drive, drive light and lever, Turbo and Reset buttons, key lock, speed display, speaker slots, keyboard, monitor and its power button.
3. Press `F10` where the description offers it:
   - monitor button: switches the drawn monitor off and on (with it off, the other buttons answer "Prenda el Monitor!");
   - Turbo: the speed display changes between 25 and 20 and the Turbo light changes color;
   - Reset: plays a memory count and a BIOS summary screen on the drawn monitor, with speaker clicks and a blinking disk light;
   - power button: quits.
4. `F1` shows two pages of help. `F5` opens the library; `Esc` quits.
5. In the library choose *El DOS*, *El Teclado* or *El Monitor* with the arrows and Enter.
   - **El DOS** is an alphabetical index of 32 MS-DOS commands, from `ATTRIB` to `XCOPY`. Arrows move between the two columns, Enter opens a command's page (syntax, parameters, notes; some have a second page), Esc goes back.
   - **El Teclado** shows a diagram of the keyboard and walks through Shift, Caps Lock, Num Lock, Backspace, Tab, the function keys, Ctrl, Alt (with a table of extended ASCII codes) and Print Screen, highlighting each key on the diagram. Three of the lessons include a typing exercise that must be answered correctly to continue.
   - **El Monitor** explains pixels, resolution and related terms over several pages.

   In the monochrome mode the program skips the drawn PC's pointer and goes straight to the library.

| The PC, pointer on the Turbo button | Simulated reset |
|---|---|
| ![PC drawing with the pointer on the Turbo button](screenshots/pc-turbo-button.png) | ![BIOS summary shown on the drawn monitor](screenshots/reset-bios-screen.png) |

| DOS reference: `DIR` | Monitor manual |
|---|---|
| ![Reference page for the DIR command](screenshots/dos-dir-command.png) | ![A page of the monitor manual](screenshots/monitor-manual.png) |

## How it's built

The program is four QuickBASIC modules listed in [`DH.MAK`](DH.MAK). They share their state through two identical `COMMON SHARED` lines.

| Module | Contents |
|---|---|
| [`DH.BAS`](DH.BAS) | Main module: monitor-type prompt (`SelectMon`), the drawing of the PC (`Computer`), the pointer loop (`Cursor`), hit-testing and descriptions (`Lugar`), the `F10` actions (`MonitorEstado`, `TurboEstado`, `ResetEj`), help (`Ayuda`), the library menu (`Biblioteca`) and the whole keyboard manual (`Teclado`, `LugTeclas`, `EjemTec`). |
| [`MSDOS.BAS`](MSDOS.BAS) | The DOS command index (`MsDos`), the page frame (`DosMark`), the parameter-line printer (`Pmt`), the dispatcher (`SelectCom`) and the pages for `ATTRIB` to `MOVE`, one `SUB` per command (`xAttrib`, `xCd`, ...). |
| [`MXDOS.BAS`](MXDOS.BAS) | The remaining command pages, `MSD` to `XCOPY`. |
| [`MONITOR.BAS`](MONITOR.BAS) | The monitor manual (`Monit`). |
| `SETUP.DAT` | Three-byte random-access file holding the last monitor choice (`C` or `M`). |

Things worth noticing in the code:

- **The PC is drawn, not loaded.** `Computer` prints the case with box-drawing characters and then adds the details with `CIRCLE`, `PAINT` and `DRAW` strings. One key cap is drawn once, captured with `GET` and stamped across three rows with `PUT ... OR`; the larger keys and the keyboard outline are individual `DRAW` strings.
- **Pointer with background save.** `Cursor` keeps the 6×6 pixels under the pointer in a small array (`GET` before drawing, `PUT ... PSET` before moving), moving 5 pixels per key press.
- **Hit-testing by rectangles.** `Lugar` compares the pointer position against some twenty hard-coded rectangles and sets `Lug$` to a place name, which both selects the description and decides what `F10` does.
- **A real prompt on the fake monitor.** `Pantalla2` prints `DATE$`, `TIME$` and the actual current directory on the drawn screen. To get the directory it runs `SHELL "chdir>Dir.tmp"` and reads the file back.
- **Two palettes through one table.** Every color goes through the `Pl()` array. In color mode `Pl(n) = n`; in monochrome mode the entries collapse to 7 or 15, and a set of coordinates (`Num1`...`Num7`, `Cir1`, `Cir2`, `PanDer`) shifts the drawing for the 720-pixel-wide Hercules screen. Each module repeats this setup after re-reading `SETUP.DAT`.
- **Inline color markup.** The manual pages are arrays of strings in which `!`, `@`, `#`, `$` or `^` starts a colored word and `%` ends it; `PrintTec` splits each line with `INSTR`/`MID$` (one highlighted span per line).
- **Screens loaded with `BLOAD`.** The keyboard diagram and the monitor picture are text screens saved with `BSAVE` (`TECLADO.BSV`, `MONITOR.BSV`) and reloaded every time a page is redrawn.
- **Sound.** The reset sequence uses `SOUND` for the memory-count ticks and the beep, with `SOUND 32767, n` as a silent delay.

## Running it today

Load `DH.MAK` in QuickBASIC 4.x under [DOSBox-X](https://dosbox-x.com/) (an EGA/VGA machine is needed for `SCREEN 9`). The keyboard and monitor manuals `BLOAD` the screen files `TECLADO.BSV` and `MONITOR.BSV`, which are binary data and are not part of this source-only archive; without them those two chapters cannot run, while the PC screen and the DOS reference do not need them. The program writes `SETUP.DAT` and `DIR.TMP` in the current directory. Loading and rebuilding from the converted sources was not tested for this archive; the recording was made with the original executable in DOSBox-X at about 3000 cycles.

## About this copy

The four `.BAS` files were saved in QuickBASIC's binary format. They were converted to plain text for this archive, and their character encoding changed from DOS code page 437 to UTF-8 so the accented letters and box-drawing characters display correctly on GitHub. Nothing else was altered. A few arrow and pointer symbols in the strings are DOS characters with codes below 32 (for example `CHR$(16)`); they are still there as raw control bytes and show up as blanks in most viewers.
