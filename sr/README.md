# Super Reset (1996)

A boot-configuration manager for MS-DOS, written in Turbo Pascal. It keeps up to 14 named pairs of `CONFIG.SYS` + `AUTOEXEC.BAT`, and when you pick one it writes both files to `C:\` and reboots the machine, so you can switch between, say, a memory setup for games and the everyday one without editing the files by hand.

![Help screen, saving the current configuration, creating a second one line by line, options, and the reboot prompt](screenshots/sr.gif)

| | |
|---|---|
| **Year** | 1996 (copyright on screen; source and executable dated May 1996) |
| **Platform** | MS-DOS, 80×25 color text mode |
| **Language** | Turbo Pascal 6.0 (the executable carries the Borland 1983-90 runtime copyright) |
| **Interface language** | Spanish |
| **Credited author** | "Bal-Mar Software Inc." on screen; the source header names Mariano Nicolas Birnios and Baltazar Benito Birnios |
| **Status** | Complete. Help, add, create, options and the reboot prompt were run for this README (answering "No" to the reboot). The reboot itself, deleting a configuration, changing the work directory and the `SR <n>` command-line mode were read in the source but not exercised. |

## How to use

Run `SR`. The list on the left shows the stored configurations, numbered `0`-`9` and `A`-`D`.

| Key | Action |
|---|---|
| Up / Down, Home / End | Move through the list |
| **Enter**, or `0`-`9` / `A`-`D` | Activate that configuration: `C:\CONFIG.SYS` and `C:\AUTOEXEC.BAT` are overwritten with its contents, then the program asks "¿Desea bootear la máquina ahora?" and reboots on *Sí* |
| **F1** | Help screen |
| **F2** or Ins | *Agregar*: store the PC's current `CONFIG.SYS` + `AUTOEXEC.BAT` as a new configuration; you type a name of up to 19 characters |
| **F3** | *Crear*: build a new configuration from the current files. Each file is listed line by line; Space switches a line on (`+`) or off (`-`), Enter accepts and moves on, Esc cancels. Then you name it |
| **F4** or Del | *Eliminar*: delete the highlighted configuration |
| **F5** | *Opciones*: turn the confirmation before rebooting on or off, and choose the directory where configurations are stored (default: the program's own directory) |
| **Esc** | Quit |

From the command line, `SR n` (with `n` one of `0`-`9`, `A`-`D`) writes that configuration's files without rebooting and without opening the menu, and `SR ?` prints the syntax.

Note that activating a configuration rewrites the two boot files *before* the confirmation question; answering "No" only skips the reboot.

| Menu | Creating a configuration |
|---|---|
| ![Main menu with two configurations](screenshots/menu.png) | ![Selecting AUTOEXEC.BAT lines and naming the configuration](screenshots/create-configuration.png) |

| Help | Reboot prompt |
|---|---|
| ![Help screen](screenshots/help.png) | ![Reboot confirmation dialog](screenshots/reboot-confirmation.png) |

The configurations in these images (`normal`, `juegos`) were made up for the recording.

## How it's built

| File | Contents |
|---|---|
| [`SR.PAS`](SR.PAS) | The program: menu loop, the five function-key actions, writing the boot files and rebooting. |
| [`PROCEDIM.PAS`](PROCEDIM.PAS) | `Procedim`, the authors' general-purpose unit: colors, cursor, a line-input routine, save/restore of screen areas, message boxes, list-scrolling helpers, number/string conversions, a timer, and the big clock. |
| [`OBJS/`](OBJS) | Text screens (character + attribute bytes) exported as linkable `.OBJ` files: `IMAGEN` (main screen), `PAYUDA` (help), `PCREAR` (the "create" screen), `BOTON0`-`BOTON5` and `CREARB0`-`CREARB3` (the bottom key bar in its normal state and with each button "pressed"), `MENSAJE1`-`MENSAJE5` (message boxes). |

Things worth noticing in the code:

- **Storage format.** Each configuration is one text file, `CONFIG01.SR` to `CONFIG14.SR`: the name on the first line, a separator line (`≡-≡-≡-...`), the `CONFIG.SYS` lines, the separator again, then the `AUTOEXEC.BAT` lines. `EjecutarConfig` simply splits the file back in two at the second separator. Inserting or deleting an entry renames the files after it so the numbering stays contiguous (`InsertarArchivo`, `BorrarArchivo`).
- **Rebooting.** `Bootear` stores `$1234` in the BIOS reset flag at `0040:0072` (which requests a warm boot, skipping the memory test) and then calls the BIOS entry point at `FFFF:0000` through a procedure variable.
- **Screens as code-segment data.** The `.OBJ` screens are declared as `External` procedures only to get their address; they are copied to video memory with `Move`, 4000 bytes for a full screen or 622 bytes for the key bar. The message boxes also export their width and depth as extra public symbols (`Mensaje1_Width`, ...).
- **Pressed-button feedback.** Pressing a function key briefly swaps the key bar for the version with that button highlighted (`Boton1`...`Boton5`).
- **Background hook while waiting for a key.** `LeeTecla` polls DOS function 6 in a loop and calls the procedure variables `Proc1`-`Proc3` on every pass. `SR` points `Proc1` at `MostrarHora`, which is how the large block-digit clock keeps ticking while the menu waits, and at `NoHaceNada` ("does nothing") on screens where the clock must not be drawn.
- **Scrolling transition.** `PantallaAbajo` / `PantallaArriba` slide the whole screen down and back up with `InsLine` / `DelLine` when entering and leaving the "create" screen.
- **Finding its own directory.** `VerRutaSR` looks for `sr.exe` in the current directory and then along `PATH`, where it only accepts a file of exactly 80,048 bytes, the size of the released executable.
- **High-intensity backgrounds.** `BrilloOn` calls INT 10h function 1003h to turn the blink attribute into bright background colors.

One behaviour seen while recording: in a configuration built with **F3**, the `AUTOEXEC.BAT` part was cut to as many lines as `CONFIG.SYS` had (a 2-line `CONFIG.SYS` and a 4-line `AUTOEXEC.BAT` produced a configuration with only the selected lines among the first two of `AUTOEXEC.BAT`). This matches `GrabarDatosArchivo`, whose second loop runs to `TotalC` rather than `TotalA`. **F2** copies both files whole and is not affected.

## Running it today

The program only touches `C:\CONFIG.SYS`, `C:\AUTOEXEC.BAT` and its own `CONFIGnn.SR` / `SR.CFG` files, but it does overwrite those two boot files, so run it in an emulator such as [DOSBox-X](https://dosbox-x.com/) rather than on a real DOS installation you care about. For **F2** and **F3** to work, both files must already exist in the root of `C:`.

To rebuild with Turbo Pascal 6 or 7, compile `PROCEDIM.PAS` as a unit and then `SR.PAS`. The `{$L ...}` directives use the absolute path `C:\MNB\BACKUPS\SR\OBJS\`, so either place the `.OBJ` files there or edit the paths. Rebuilding was not tested for this archive; the recording above was made with the original 1996 executable in DOSBox-X at about 3000 cycles.

## About this copy

The source files' character encoding was changed from DOS code page 437 to UTF-8 so the accented letters and box-drawing characters display correctly on GitHub; convert them back to code page 437 before compiling (the separator line written into the `.SR` files depends on it). The `.OBJ` files are unchanged binary files. Nothing else was altered. The original distribution was freeware: its text file says there is no registered version and it may be copied freely but not sold.
