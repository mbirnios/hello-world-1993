# PUL$O$ (1996)

A two-part MS-DOS utility for keeping track of what modem calls cost, back when local calls were billed in metered "pulses" (*pulsos*). A small memory-resident program written in assembler, `PULTSR`, was meant to notice when the modem connected and hung up and append a time stamp to a log file; a Turbo Pascal front end, `PULSOS`, reads that log, pairs the time stamps into calls and lists each call with its duration and estimated cost. The source is an unfinished work-in-progress snapshot, and no executable survives: the screens below come from a rebuild made in 2026.

![Title screen, the install question, the main menu, the outgoing-calls list with the bar moving, and installing into AUTOEXEC.BAT](screenshots/pulsos.gif)

| | |
|---|---|
| **Year** | 1996 (original file dates ran from 26 November to 20 December 1996; no year appears on screen or in the source) |
| **Platform** | MS-DOS, 80×25 color text mode; the resident part is a `.COM` TSR |
| **Language** | Borland Turbo Pascal for the front end (version not recorded; the source uses units, `{$N+}` and `{$L}` object linking) and Turbo Assembler syntax for the TSR (`MODEL TINY` without a dot, `PROC Cargar`) |
| **Interface language** | Spanish |
| **Credited author** | Mariano Nicolás Birnios (title screen and source headers; the credit line was updated by the author in 2026, see [About this copy](#about-this-copy)) |
| **Status** | Unfinished snapshot. No original executable exists. The Pascal front end was rebuilt in 2026 with Free Pascal after three small edits to a build copy (see [About this copy](#about-this-copy)) and run for this README: title, install question, main menu, outgoing-calls list and AUTOEXEC.BAT installation work; "Llamadas Recibidas" and "Sistema de tarifas" are empty procedures in the source and do nothing. The durations and costs in the list are wrong, for reasons visible in the source. The TSR was **not** assembled or run; everything said about it here comes from reading [`PULTSR.ASM`](PULTSR.ASM), and as saved its modem check is commented out. |

## How to use

The intended setup, according to the source, is:

1. Run `PULSOS`. After the title screen (any key), if `C:\AUTOEXEC.BAT` has no line containing `<current directory>\PULTSR.COM`, a red box explains that the program is only useful when installed there and asks *Instalar ahora?* (SI / NO).
2. Installing asks for the modem's I/O port address in hexadecimal (the box lists the usual ones: COM1 = 3f8, COM2 = 2f8, COM3 = 3e8, COM4 = 2e8) and appends one line to `C:\AUTOEXEC.BAT`:
   `<dir>\PULTSR.COM -p <port> -r <dir>`
3. From the next boot the TSR stays in memory and writes a record to `<dir>\datos.pul` on every connection and disconnection.
4. Run `PULSOS` again at any time to see the calls.

Main menu (arrows and Enter, or the highlighted letter; Esc leaves):

| Item | What it does in this snapshot |
|---|---|
| *Llamadas Recibidas* (calls received) | Nothing: `LRecibidos` is an empty procedure |
| *Llamadas Efectuadas* (calls made) | Lists the calls in `DATOS.PUL`: day and start time, duration, cost. Up/Down, Home/End, PgUp/PgDn move the bar; Esc or Enter returns |
| *Sistema de tarifas* (tariff system) | Nothing: `Tarifas` is an empty procedure |
| *Instalar en el AUTOEXEC.BAT* | The installation described above, or a message that it is already installed |
| *Rajemos ...* ("let's get out of here") | Quit |

`PULTSR` run with no arguments prints its usage text (`pultsr -p Direccion_Port_Modem -r Ruta_de_PULSOS`, example `pultsr -p 3e8 -r C:\PULSOS`). Both programs refer to a `LEAME.TXT` that is not in the folder.

| Title | Main menu |
|---|---|
| ![Title screen with the PUL$O$ logo and a telephone drawn in text characters](screenshots/title.png) | ![Main menu](screenshots/main-menu.png) |

| Calls made | Installing |
|---|---|
| ![List of outgoing calls with date, duration and cost](screenshots/outgoing-calls.png) | ![Dialog asking for the modem port address](screenshots/install-port.png) |

The four calls in the list are the author's own test data: `DATOS.PUL` was produced by [`GENERA.PAS`](GENERA.PAS), not by a modem. The odd values (`05:80:40`, `Miércoles 1406:45:00,`) are explained below.

## How it's built

### The TSR: [`PULTSR.ASM`](PULTSR.ASM)

A tiny-model `.COM` program (`ORG 100h`) laid out in the usual TSR way: resident data and handlers first, between the labels `InicioResidente` and `FinResidente`, then the messages, the command-line parser and the installer `Cargar`, which are thrown away once the program is resident.

**Installation (`Cargar`).**

- `ChkInstalado` calls `INT 50h` with `AX = FFFFh`. The resident copy hooks that otherwise unused vector (`NuevaInt50`) and answers `AX = 1234h`, in which case the new copy prints "Pulsos TSR ya esta residente" plus a modem status line and exits. (That status line tests `EstabaConectado` in the copy that has just been loaded, not in the resident one, so it can only say "NO CONECTADO".)
- `Parametros` scans the command tail in the PSP for `-p` and `-r`. `CargarEnPort` upper-cases the port text with `INT 21h` function 6521h, turns exactly three hex digits into nibbles and packs them into the word `Port`. `CargarEnRuta` copies the directory into `Ruta`, checks that it exists with function 4300h, and appends `\datos.pul`.
- It records what the resident part will need later: the address of DOS's InDOS flag (function 34h) and, as the byte just before it, the critical-error flag; its own PSP segment (5100h) and DTA (2Fh); and a private stack pointer placed 512 bytes (`StackSize`) past the resident code.
- It saves the old vectors and installs its own for `INT 50h`, `08h`, `13h` and `28h`, then terminates with `INT 21h` function 31h (terminate and stay resident), keeping `(FinResidente - InicioResidente + StackSize + 15) SHR 4` paragraphs. That count does not include the 256-byte PSP in front of the code, while the stack pointer is computed with the extra `100h`, so by this reading the top of the private stack lies just past the block that is kept. This was not tested.

**Hooked interrupts and why.**

| Vector | Handler | Purpose |
|---|---|---|
| `08h` timer tick (18.2 times a second) | `NuevaInt08` | The polling loop. Chains to the previous handler first, then checks whether there is something to log and whether it is safe to do so. |
| `28h` DOS idle | `NuevaInt28` | The same check, as a second chance: DOS calls `INT 28h` while it waits for keyboard input, when it is busy from the timer's point of view but file functions can still be called safely. |
| `13h` BIOS disk | `NuevaInt13` | Only sets and clears the `EnInt13` bit around the real call, so the TSR never starts writing while a disk operation is in progress. |
| `50h` | `NuevaInt50` | The "already loaded?" check described above. |
| `1Bh`, `23h`, `24h` | `ProcIRET`, `NuevaInt24` | Replaced only while the TSR is writing: Ctrl-Break and Ctrl-C point at a bare `IRET`, and the critical-error handler returns `AL = 0` (ignore), so a disk error cannot pop up DOS's "Abort, Retry, Fail?" inside someone else's program. All three are restored afterwards. |

A hook for `INT 21h` (`NuevaInt21`) is present but commented out, and a slot for `INT 1Ch` is declared and never used.

**Watching the modem.** The intended test is still in the file, commented out, in both `NuevaInt08` and `NuevaInt28`: read the UART's Modem Status Register at `Port + 6`, keep bit 7 (DCD, carrier detect), compare it with the last state stored in `EstabaConectado`, and act only when it has changed. So the log gets one record when the carrier appears and one when it drops. It never touches the serial data or the UART's own interrupt, so it does not interfere with the communications program. [`MODEM.PAS`](MODEM.PAS) is a small stand-alone Pascal test of the same bit.

In the snapshot that was saved, those lines are disabled and replaced by a test trigger: the handler reads the keyboard controller at port `60h` and proceeds when the value is `1`, the scan code of Esc. The author was evidently debugging the resident machinery with the keyboard instead of a modem when the file was last saved; the comparison with `EstabaConectado` is commented out too, so as written a record would be attempted on every tick for as long as that port reads `1`.

**Not re-entering DOS.** DOS is not re-entrant, so a TSR that wants to write a file from a timer interrupt has to prove that nobody is in the middle of a DOS call. The pieces are:

- `TsrMode`, a byte of flags (`EnInt08`, `EnInt13`, `EnInt28`, `En28Call`, `EnPopup`, `InDosClr`). Each handler returns at once if its own bit, or in `INT 28h`'s case any of the others, is already set, so the TSR cannot interrupt itself.
- `TestearSeguridad`, which refuses (carry set) if a BIOS disk call is in progress; if the 8259 interrupt controller's in-service register, read by writing `0Bh` to port `20h`, shows any hardware interrupt still being serviced; or if the InDOS and critical-error flags are not both zero. The one exception is when it was called from `INT 28h`, where an InDOS count of exactly 1 is accepted. (The comments in the 8259 block are in English, unlike the rest of the file.)
- `PrepararPopUp`, which makes the machine look like the TSR's own process before any file call: it switches to the private stack, saves every register, turns off Ctrl-Break checking (function 3302h), swaps the three vectors listed above, saves the interrupted program's DTA and PSP and activates its own (functions 1Ah and 50h), calls `PopUp`, and then undoes everything in reverse order.

**What it writes (`PopUp`).** It opens `<dir>\datos.pul` for writing (function 3Dh), creating it (3Ch) if it does not exist, reads the date (2Ah) and time (2Ch) from DOS, seeks to the end of the file (4202h), writes 8 bytes starting at the variable `Dia` and closes the file. Nothing in a record says whether it is a connection or a disconnection; that is implied by the order.

One detail to be aware of when reading the listing: `SHL Bl, 4` in `CargarEnPort` is a 186-or-later instruction form and the file has no processor directive. Whether the file assembled as it stands was not checked.

### The log format: `DATOS.PUL`

A plain sequence of 8-byte records, declared identically on both sides (`Dia`...`Segundos` in the assembler, `T_Registro` in Pascal):

| Offset | Size | Field | Contents |
|---|---|---|---|
| 0 | 1 | `Dia` | Day of the week, 0 = Sunday ... 6 = Saturday (as returned by DOS) |
| 1 | 1 | `NroDia` | Day of the month |
| 2 | 1 | `Mes` | Month |
| 3 | 2 | `Anio` | Year (little-endian word) |
| 5 | 1 | `Hora` | Hour |
| 6 | 1 | `Minutos` | Minutes |
| 7 | 1 | `Segundos` | Seconds |

The included [`DATOS.PUL`](DATOS.PUL) is 64 bytes: eight records, four connect/disconnect pairs, written by `GENERA.PAS` with the year stored as `96`. The TSR would store the full year DOS returns (1996), and the month arithmetic in `LEfectuados` subtracts 1900 from the current year, so the two halves had not yet agreed on that field.

### The front end: [`PULSOS.PAS`](PULSOS.PAS)

| File | Contents |
|---|---|
| [`PULSOS.PAS`](PULSOS.PAS) | The program: title screen, AUTOEXEC.BAT check and installer, main menu, the calls-made list and the cost calculation. |
| [`IMAGEN.OBJ`](IMAGEN.OBJ), [`P_MENU.OBJ`](P_MENU.OBJ), [`P_LIS_E.OBJ`](P_LIS_E.OBJ), [`P_LIS_R.OBJ`](P_LIS_R.OBJ) | Four full text screens (80×25 character + attribute bytes, 4000 bytes each) exported as linkable object files: the title, the menu background, and the backgrounds for the calls-made and calls-received lists. They are linked with `{$L}`, declared as `External` procedures only to get an address, and copied straight into video memory with `Move`. `P_LIS_R` is linked but never shown. |
| [`MENU2.PAS`](MENU2.PAS) | `CrearMenu`: a boxed vertical menu with hot keys marked by `#` in the item text. |
| [`MENSAJES.PAS`](MENSAJES.PAS), [`MMENU.PAS`](MMENU.PAS), [`CUADROS.PAS`](CUADROS.PAS) | Centered message boxes (`Mensaje`, `MensajePreg`), the small horizontal SI/NO menu inside them, and the box-drawing routine. The last two are used through `Mensajes` and `Menu2`. |
| [`INPUT.PAS`](INPUT.PAS) | Line input with a filter of allowed characters (`Intro`); the port prompt accepts hex digits only. |
| [`TECS.PAS`](TECS.PAS) | Cursor-key handling for scrolling lists (`TecAbajo`, `TecPgDn`, ...). |
| [`PANTALLA.PAS`](PANTALLA.PAS), [`PANTBLOQ.PAS`](PANTBLOQ.PAS), [`CURSOR.PAS`](CURSOR.PAS), [`TECLADO.PAS`](TECLADO.PAS) | Colors and direct screen writes, saving and restoring screen blocks, cursor on/off, keyboard reading. |
| [`TIEMPOS.PAS`](TIEMPOS.PAS), [`BEEPS.PAS`](BEEPS.PAS), [`ARCHIVOS.PAS`](ARCHIVOS.PAS) | Delays based on the DOS clock, PC-speaker sounds, file helpers (`Existe`, `TArchivo`). |

These units are the author's general-purpose library; each has a header describing its routines.

Things worth noticing in the code:

- **Title effect.** `Presentacion` copies the title screen to video memory and then, until a key is pressed, rotates a 22-entry table of grey/white attribute values through the attribute bytes of the e-mail address on the bottom line, which makes a highlight sweep across it.
- **Install check.** `EnAUTOEXEC` reads `C:\AUTOEXEC.BAT` line by line looking for `<current directory>\PULTSR.COM`. `Instalar` appends the line with `Append`. When the program runs from a root directory, `GetDir` already ends in a backslash, so the line gets a doubled one; the recording, made from the root of a scratch drive, wrote `C:\\PULTSR.COM -p 3e8 -r C:\`.
- **Pairing records into calls.** `LEfectuados` loads the whole file into a heap array of 5,000 records (40,000 bytes) and `PrepararDatos` walks it two records at a time, incrementing the `For` counter inside the loop body: the first record of each pair is the connection, the second the disconnection. The array is passed by value, which is why the program asks for a 62,000-byte stack (`{$M 62000,0,655360}`).
- **Cost from the pulse tariff.** `Pulso.Valor` is the price of one pulse, `0.0430 + 21 %` (that is, 0.05203 with tax). `CostoSegs` charges one pulse per 2 minutes when the call starts inside the weekday "normal" band, set to 8 to 20 hours, and one pulse per 6 minutes otherwise, always plus one pulse: `(Segundos div 120 + 1) * Valor` or `(Segundos div 360 + 1) * Valor`. Saturdays and Sundays have their own band variables, but the initialisation assigns `CNormalS` and `CNormalD` twice and never `FNormalS` or `FNormalD`, so weekend calls always get the cheap rate. The tariff is fixed in the code; the menu entry meant to edit it is one of the empty procedures.

**Why the list shows odd values.** The rebuilt program shows exactly what the saved source computes from the test file; each of these can be reproduced by hand:

- *Durations such as `05:80:40` and `02:175:00`.* `TiempoVal` turns a time into the number `hour × 10000 + minutes × 100 + seconds` (07:45:00 becomes 74500), which sorts correctly but is not a count of seconds. `PrepararDatos` subtracts two such numbers and then treats the result as seconds: for the first call, 94700 − 74500 = 20200, giving `20200 mod 60 = 40` seconds, `20200 div 60 = 336` minutes stored in a byte (336 − 256 = 80) and never reduced modulo 60, and `20200 div 3600 = 5` hours. The real length of that test call is 2 h 02 min.
- *Costs.* The same number is passed to `CostoSegs` as the call's seconds: `(20200 div 360 + 1) × 0.05203 = 2.97`.
- *`Miércoles 1406:45:00,`.* Each line is built with `Insert` into a string of spaces: the day text at column 2 and the time at column 14. "Miércoles 14," is 13 characters long and so already reaches column 14; the time is inserted in front of its final comma. Shorter day names leave room.
- *Empty `Total [ ]` box.* The frame is part of the `P_LIS_E` screen image; no code writes a total.
- *Menu letters.* `CrearMenu` deletes the `#` markers from the item strings in place, and `PULSOS.PAS` sets the strings only once, before its menu loop. From the second time the menu is drawn there are no markers left: the highlighted hot letters disappear and the items shift one column to the right, as the GIF shows once the menu comes back after the call list.

Also in the source, but deliberately not exercised: Left and Right in the list are meant to change month (`NroMes`, `MaxMes`), but `PrepararDatos` ignores the month and overwrites its `Total` parameter with the number of lines, so each press would rebuild the list from half as many records.

### Other files in the folder

| File | What it is |
|---|---|
| [`GENERA.PAS`](GENERA.PAS) | Test-data generator: fills eight `T_Registro` records by hand and writes them to `datos.pul`. It has the same date and time as the included `DATOS.PUL` (20 December 1996, 17:13). |
| [`MODEM.PAS`](MODEM.PAS) | Stand-alone experiment: `DCDStat` reads bit 7 of the Modem Status Register of COM1-COM4 and the program prints whether COM3 is "CONNECTED" or "NO CARRIER". The commented-out modem test in the TSR does the same thing. |
| [`DEBUGGER.PAS`](DEBUGGER.PAS) | Not Pascal despite the extension: a dozen lines of assembler that poke the parsed `Port` value into screen memory and exit, plus a commented-out BIOS call that would print `Ruta`. It reads as a scrap pasted into `PULTSR.ASM` while debugging the command-line parser; nothing includes it. |
| [`PELI.PAS`](PELI.PAS) | A different program: a reminder list of films on TV (title, date, time, channel) with its own AUTOEXEC.BAT installer (`PELI.EXE -C`). It needs a unit (`Unidad`) and screen `.OBJ` files that are not here, so it cannot be built from this folder. `PULSOS.PAS` clearly started from it: the install question and the `Instalar` procedure are almost word for word the same. |
| [`MAT.PAS`](MAT.PAS) | A unit from the same library (powers and number-base conversion). Nothing in this program uses it. |
| [`Z.BAT`](Z.BAT) | The author's housekeeping batch: deletes `*.bak`, `*.tpu`, `*.$$$`, `*.tmp` and `*.exe`, then copies the folder to `c:\mnb\backups\pulsos`. Since it deletes executables before backing up, it is consistent with only source having survived. |

## Running it today

There is nothing to run as shipped: the folder has no `PULSOS.EXE` and no `PULTSR.COM`.

**The front end** can be rebuilt with [Free Pascal](https://www.freepascal.org/)'s MS-DOS cross-compiler, which is how the screenshots were made (Free Pascal 3.2.2, `ppcross8086`, with the i8086-msdos units built for the 80286 large model):

1. Copy the folder and convert the `.PAS` files back from UTF-8 to DOS code page 437.
2. In the copy of `PULSOS.PAS`, make the three edits listed under [About this copy](#about-this-copy).
3. From that directory, with `U` set to the `units/msdos/80286-large` directory of the Free Pascal installation:

   ```
   ppcross8086 -Tmsdos -Mtp -WmLarge -Cp80286 -Cs62000 -XX -CX -Fu"$U/*" -Fo"$U/rtl" -Fl"$U/rtl" PULSOS.PAS
   ```

   `-Mtp` selects Turbo Pascal compatibility, and `-Cs62000` gives the 62,000-byte stack the source asks for; without it the rebuilt program dropped back to DOS when opening the call list. The four `.OBJ` screens link unchanged and all thirteen units compile unmodified.
4. Run `PULSOS.EXE` in [DOSBox-X](https://dosbox-x.com/) from a directory containing `DATOS.PUL`. `C:\AUTOEXEC.BAT` must exist: the program opens it at start-up without `{$I-}`, and the rebuild stopped with a runtime error when it was missing. The recording used a scratch drive with a one-line `AUTOEXEC.BAT`, and only that file was modified by the install option.

Building with a real Turbo Pascal should need only the first edit, but that was not tried.

**The TSR** was not assembled. It is written for Borland's Turbo Assembler; a tiny-model `.COM` would normally be produced with `tasm pultsr` and `tlink /t pultsr`, untested here. Remember that in this snapshot it reacts to the Esc key rather than to the modem. If you experiment with it, do so in an emulator: it hooks the timer and disk interrupts and writes to disk from inside them.

## About this copy

- **The screenshots and the GIF are from a 2026 rebuild, not from an original executable.** They show what the saved source does when compiled with Free Pascal for MS-DOS and run in DOSBox-X. Colors, layout and text come from the original screen files and source; timing and sound were not compared with anything, since there is no original to compare with. Every value shown in the call list was checked by hand against the source's arithmetic and matches it.
- **Three edits were made, in the build copy only.** They are not in the files published here.
  1. Line 379, `DHora := DifSeg div 60 div 60;`: `DifSeg` was changed to `DifSegs`. `DifSeg` is not declared anywhere, so the file as saved could not have compiled with Turbo Pascal either.
  2. `FillChar (Datos^, SizeOf (T_Datos), 0)` was split into two `FillChar` calls of 20,000 bytes each. `T_Datos` is 40,000 bytes; Turbo Pascal's count parameter is an unsigned 16-bit `Word`, Free Pascal's 16-bit one is a signed integer.
  3. `BlockRead (Archivo, Datos^, SizeOf (T_Datos), NumLeidos)` was split into two reads of 20,000 bytes, for the same reason.
- **The source is a work-in-progress snapshot.** Besides the undeclared identifier, two of the five menu procedures (`LRecibidos`, `Tarifas`) are empty, and the TSR has its modem test commented out in favour of a keyboard test.
- **The TSR was never assembled or run for this archive.** Its description above is a reading of the source, not an observation.
- **Encoding.** The `.PAS` and `.ASM` files were converted from DOS code page 437 to UTF-8 so the accented letters and box-drawing characters display correctly on GitHub; convert them back before compiling. `DATOS.PUL` is an unchanged binary file, and the `.OBJ` screens are unchanged apart from the credit line described below. Nothing else was altered.
- **File dates.** Before the 2026 changes, `IMAGEN.OBJ`, `MODEM.PAS` and `Z.BAT` carried dates in 2096, presumably from a mis-set clock (the latter two still do), and the other files that had kept their original dates (`DEBUGGER.PAS`, the three `P_*.OBJ` screens, `GENERA.PAS`, `DATOS.PUL`) fell between 26 November and 20 December 1996. The re-encoded text files and the four edited `.OBJ` screens now carry 2026 dates.
- **Credit line.** The credit line on the program's screens (in the four `.OBJ` screen files) and in two places in the source (the `PULSOS.PAS` header comment and the first line of the TSR's help text) was updated by the author in 2026, so those files differ from the 1996 originals in that respect. The screenshots were taken after that change.
- The title screen shows the author's e-mail address and telephone number of the time; they are left as they were.
