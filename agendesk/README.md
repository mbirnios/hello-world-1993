# Agen·Desk (1997)

A personal organiser for MS-DOS written in Turbo Pascal: a multi-user address book with search, listings, printing and mailing labels, plus a daily appointment diary, recurring reminders, a year calendar, a pop-up calculator, backups to floppy disk and a screen saver. It runs in 80×25 colour text mode with pull-down menus and overlapping windows, all drawn by the program's own text-mode UI library.

![A session in Agen·Desk: creating a user, adding records, listing, calendar, calculator and diary](screenshots/agendesk.gif)

| | |
|---|---|
| **Year** | 1997 (source header dated 24 January 1997; executable dated 30 September 1997; last source changes November 1997) |
| **Platform** | MS-DOS, 80×25 colour text mode (the manual asks for a 286 and 500 KB of free conventional memory) |
| **Language** | Turbo Pascal (Borland), with screens linked in as `.OBJ` files |
| **Interface language** | Spanish |
| **Credited author** | Source headers: Mariano Nicolas Birnios. Manual and program screens: "Bal-Mar Software", Baltazar Benito Birnios and Mariano Nicolás Birnios |
| **Status** | Complete (version 1.0). Captured working: user creation, adding records, listing and detail view, calendar, calculator, daily diary, configuration, screen saver. Not exercised: printing, labels, backup/restore, passwords, the AUTOEXEC installer and the companion `AVISOS.EXE`. |

## How to use

**Users.** The start screen lists the available users (up to 8), each with their own data file and optional password. `F2` or the space bar creates one, `F3` deletes one, Enter opens the selected one.

**Menus.** Inside, a menu bar offers *Datos*, *Memos*, *Seguridad*, *Salir* and *Acerca*. Move with the arrow keys and Enter, or press the highlighted letter. A status line at the bottom explains the current option. Three keys work almost everywhere, even in the middle of typing a field: `F1` context help, `F2` calendar for the current year, `F3` calculator.

| Menu | Options |
|---|---|
| **Datos** | *Altas* (add a record), *Bajas* (delete), *Modificaciones* (edit), *Listar/Buscar* (list and search), *Etiquetas* (labels and mailing) |
| **Memos** | *Agenda Diaria* (dated appointments), *Avisos A/M/S* (yearly, monthly and weekly reminders), *Instalar avisos* (show reminders at boot) |
| **Seguridad** | *Backup*, *Recuperar* (restore), *Contraseña* (password), *Configurar* |

**Records.** Each record has first name, surname, company, address, postal code, town, WWW/e-mail, a comment, two telephones, mobile, fax, pager number with its code, and birthday. Enter or the arrows move between fields, `F2` saves the record and starts a new one, Esc returns to the menu. Any field may be left blank.

**Listings.** *Listar/Buscar* asks for a piece of text to filter by (Enter for everything) and shows a scrolling list. Typing letters jumps to the first matching entry; Enter opens a detail window; `F4` searches inside the list, `F5` prints it, `F6` switches between column layouts (surname/name/address/phone, company-based layouts, WWW/e-mail and others).

**Diary and reminders.** The daily diary takes a task, a date (`dd/mm`; the weekday is filled in automatically) and a time. Reminders repeat yearly, monthly or weekly. When a user is opened, today's appointments and the reminders due today or in the next two days are shown first. *Instalar avisos* appends a line to `C:\AUTOEXEC.BAT` that runs the small companion program `AVISOS.EXE` at every boot to show the same summary.

**Screen saver.** After 60 seconds without a key the screen fades out and a multicoloured "snake" wanders around a black screen until a key is pressed.

| Main menu | Adding a record | Listing with detail window | Daily diary |
|---|---|---|---|
| ![Main menu with the Datos menu open](screenshots/menu.png) | ![Record entry form](screenshots/new-record.png) | ![Listing with the detail window open](screenshots/list-detail.png) | ![Daily diary with one appointment](screenshots/daily-agenda.png) |

All names and data in the screenshots are made-up samples typed for the recording.

## How it's built

About 10,000 lines of Pascal in three compilation units plus two small tools:

| File | Lines | What it is |
|---|---|---|
| [`AGENDESK.PAS`](AGENDESK.PAS) | 1,230 | The main program. One procedure per menu option (`Altas`, `Bajas`, `Modificar`, `Listados`, `Etiquetas`, `Memo`, `Avisos`, `Backup`, `Restore`, `CambiarPW`, `Configurar`, `Acerca`), the help viewer, the start-up reminder check (`CheckMA`), menu definition (`InicioAgenda`) and the main dispatch loop (`Agenda`). |
| [`ADUNIT.PAS`](ADUNIT.PAS) | 3,690 | The application unit: record and file types, user database handling (`BuscarBases`, `CrearBase`, `SeleccionarBase`), the entry form (`IngresarDatos`), search, sorted insertion, index building and sorting (`PrepararDatos`, `ShellSort`), listing printing, labels, diary and reminder storage, configuration, backup helpers and the AUTOEXEC installer. |
| [`UTILES.PAS`](UTILES.PAS) | 4,630 | A general-purpose text-mode toolkit: direct video-memory output, window save/restore, boxes with shadows, message and question dialogs, pull-down and pop-up menus with hot keys, formatted input fields, a scrolling list viewer, string and date helpers, palette fades, the clock, the calendar, the calculator and the screen saver. |
| [`AVISOS.PAS`](AVISOS.PAS) | 580 | The stand-alone boot-time reminder program. It receives the diary and reminder file names on the command line and prints what is due today, tomorrow and the day after. It repeats the few routines it needs instead of using the units, which keeps the executable small. |
| [`CARGAR.PAS`](CARGAR.PAS), [`CARGARM.PAS`](CARGARM.PAS) | 63, 32 | Developer test tools that generate a database with 100 dummy records and a diary file with 25 dummy entries. |
| [`OBJS/`](OBJS) | 25 files | Pre-drawn screens, linked into the executable (see below). |

### The linked-in screens

The 25 `.OBJ` files in [`OBJS/`](OBJS) are not compiled code. Each one holds a rectangular piece of text screen (characters and colour attributes) stored as an object module, so that `{$L OBJS\P_xxxx.OBJ}` links it into the program and it can be declared as a dummy `External` procedure. `MostrarOBJ` in `UTILES.PAS` takes the address of that "procedure", reads the block's width and height from the bytes just before it, and copies it row by row straight into video memory. This is how the large logo, the form backgrounds, the calculator keypad and the dialog frames appear instantly without any drawing code. They are required to build the program.

| Files | Screen |
|---|---|
| `P_INI_T`, `P_INI_B`, `P_INI_KB`, `P_RELOJ`, `P_CBASE` | Start screen: top logo, bottom bar, key legend, clock panel, "new user" dialog |
| `P_AGE_T`, `P_AGE_B` | Top and bottom of the main screen |
| `P_MODALT`, `P_ALTAS`, `P_MODIF`, `P_CONFIR` | Record form, its "add" / "modify" tags, delete confirmation |
| `P_LIST_T`, `P_LDATOS`, `P_LBUSC`, `P_IMPLIS` | Listing header, key legend, search bar, print dialog |
| `P_DA_I`, `P_DA_D` | Left and right decorations of the diary and reminder screens |
| `P_ETIQ`, `P_CONFIG`, `P_BACKUP`, `P_RESTOR`, `P_BRPROC`, `P_ACERCA` | Labels, configuration, backup, restore, progress and "about" panels |
| `P_CALEND`, `P_CALC` | Calendar and calculator (linked from `UTILES.PAS`) |

### Things worth noticing in the code

- **Idle-time hooks instead of interrupts.** All keyboard input goes through `LeeTecla`, which polls DOS for a key and, while none is waiting, calls three procedure variables (`Proc1`, `Proc2`, `Proc3`). The program plugs the clock and the screen saver into them, and changes them as screens change. The same routine intercepts `F1`, `F2` and `F3` and calls `ProcF1`, `ProcF2`, `ProcF3`, which is why help, calendar and calculator can pop up over any input field. Each of those saves and restores the screen region underneath.
- **Context help read from the manual.** Every screen sets three variables: a title and a first and last line number. `F1` opens `MANUAL.TXT` and shows just that range of lines in a scrolling window. The program refuses to show help if the manual's size is not exactly 23,630 bytes.
- **Data files.** Each user is a file `BASEn.AD` of fixed-size Pascal records. Record 0 is a header: its name field holds the user name and its surname field the password, lightly scrambled with a bitwise operation (`Encriptar`). Diary entries go to `BASEn.DIA`, reminders to `BASEn.ADA`, and settings to `AGENDA.CFG`. The limits are 8 users, 4,000 records per user and 255 diary entries or reminders.
- **Listings in memory blocks.** For a listing, `PrepararDatos` formats one 79-character line per record into heap blocks of 800 lines (up to five blocks) and builds an index array, which `ShellSort` orders when the column layout changes. `ListadoRAM` is a generic viewer over those blocks with arrow, page, Home/End and type-ahead search handling.
- **Formatted input.** `Intro` is a general input field with a mask saying which character classes are allowed, and a special mask for hidden password entry. `IntroCTipo` handles templates such as `###-####/####` for telephones or `##/##` for dates, skipping over the fixed characters as you type.
- **Bright backgrounds.** `BrilloOn` calls BIOS interrupt 10h, function 1003h, to turn the "blink" attribute bit into high-intensity background colours, which gives the interface its 16 background colours. `TerminarAD` switches blinking back on at exit.
- **Palette effects in text mode.** The screen saver fades the whole text screen to black by stepping the VGA palette registers down (`FadeTextoOut`, with `GetPaleta` / `SetPaleta` and the assembler routine `SetearColor`), then restores the saved screen and palette on a key press. The snake itself is written directly into video memory with random bright colours.
- **Printing** sends Epson-style `ESC` sequences to choose draft, Sans Serif or Roman quality, and paginates for A4, Letter or Legal paper using a lines-per-page table.
- A small slip visible in the detail window: the "Cumleaños" (birthday) line prints the pager code field instead of the birthday, so it stays blank even when a birthday was entered.

## Running it today

The original program runs under [DOSBox-X](https://dosbox-x.com/). To rebuild it you need Turbo Pascal or Borland Pascal for DOS (the exact version used was not recorded; the code uses 7.0-era features): compile `AGENDESK.PAS` with `UTILES.PAS`, `ADUNIT.PAS` and the `OBJS` folder alongside, and compile `AVISOS.PAS` separately. Convert the sources back to code page 437 first, because string literals contain box-drawing and accented characters.

`MANUAL.TXT`, which the `F1` help reads, is not included in this archive; without it the program works but help shows an error message. Rebuilding has not been tested.

## About this copy

The Pascal sources are unchanged apart from their character encoding, which was converted from DOS code page 437 to UTF-8 so that the Spanish text and the box-drawing characters display correctly on GitHub. The `.OBJ` files are the original binaries.

The screenshots were captured from the original 1997 executable running in DOSBox-X, starting from an empty database. The program's status bar shows the authors' 1997 contact telephone number in the bottom right corner; that line has been blanked in the screenshots and the animation.
