# Alquindex DeLuxe 1.0 (1995)

A rental-management program for real-estate offices, written in QuickBASIC for MS-DOS. It keeps a file of rental contracts (owner, tenant, two guarantors, dates, monthly rent, commission, pesos or dollars), lists and searches them, and prepares the monthly receipts for owners and tenants, with late-payment interest and the amount written out in words, for printing on a dot-matrix printer. It comes with its own installer, a configurable menu system, nine colour schemes, built-in help and a multi-diskette backup.

The folder holds two variants of the source: `REGISTER` (the full, registered version) and `SHARE` (a cut-down shareware version with a waiting screen). It appears to be the successor of [MNB Alquileres](../alquiler) (1994): the contract record has the same fields in the same order, plus a currency field.

![Installing, entering a contract, looking it up and starting a receipt](screenshots/adl.gif)

| | |
|---|---|
| **Year** | 1995 (the read-me file is dated 11 March 1995; the executables are dated 16 March 1995) |
| **Platform** | MS-DOS, 80x25 colour text mode, Epson-compatible printer for receipts |
| **Language** | Microsoft QuickBASIC (seven modules plus a separate installer) |
| **Interface language** | Spanish |
| **Credited author** | "Mariano Nicolás Birnios" / "MNB Sistemas" (read-me file and About box) |
| **Status** | The registered version runs. Recorded: the installer (quick installation), the opening screen, the main menu, entering a contract, the owner listing with its detail pop-up, and a single tenant receipt up to the amounts table. Not exercised: printing, batch receipts, modify/delete, the other listings, options (colours, menu type, notes, interest rate), help, backup (described from the source). The SHARE executable was not run. |

## How to use

**Installing.** The distribution contains `INSTALAR.EXE`, `ALQUINDX.DAT` and `LEAME.TXT`. `ALQUINDX.DAT` is the main program under another name; the installer copies it to `ADL.EXE` in the chosen directory while showing a progress bar. Press Enter for the quick installation (directory `C:\ADL`, default settings) or `P` for the custom one, which also asks for the directory, the colour scheme, the late-payment rate, the menu type and the receipt print quality. Both ask for a short agency name and a long header line; these are shown on screen and printed on the receipts. `F1` shows help and `F3` aborts the installation.

**Menus.** The registered version offers three menu styles, chosen under `Opciones`: a pull-down bar along the top, a fixed menu in the middle of the screen, or both at once (the default, visible in the screenshots). Move with the arrow keys, choose with Enter, go back with Esc.

| Menu | What it does |
|---|---|
| `Altas/Bajas/Mods` (Contratos) | Add, modify or delete a contract. |
| `Recibos Prop/Inq` | Receipts for all owners or all tenants, in pesos or in dollars, or a single receipt (`Unitarios`). |
| `Listados Varios` | Lists of owners, tenants and guarantors, commissions, and contracts about to expire. |
| `Opciones` | Colour scheme, menu type, late-payment rate, receipt notes, receipt print quality, agency titles. |
| `Backup en diskette` | Save the contract file to diskettes or restore it. |
| `Ayuda` | Help index and the About box. |
| `Salir al Sistema` | Exit to DOS. |

With the pull-down menu active the source also defines shortcuts: `F1` help, `F2`-`F6` the listings, `F7`/`F8` backup, and Ctrl/Alt combinations for the most common actions.

**Entering a contract.** The form runs through 37 fields in five boxes: owner, tenant, first guarantor, second guarantor and general data (start and end dates, rent, folder number, commission percentage, currency). Telephone numbers, dates and amounts use masks that insert the separators as you type. The Up arrow returns to the previous field. At the end a dialog offers `Si` / `Cambiar` / `Cancelar`. A folder number that already exists is rejected.

**Listings.** Each listing is a scrolling list; Up/Down move the bar, Enter opens a pop-up with the full details of that person, Esc returns.

**Single receipt.** Type any part of a surname, name, address or folder number; the program shows each matching contract and asks whether it is the one you want. Then it asks whether the receipt is for the owner or the tenant, the month, the due date and the payment date. It computes the days of delay and shows a Detalle / Debe / Haber / Saldo table with the rent filled in and a line for late-payment interest ("punitorios").

| Installer | Main menu | Contract entry |
|---|---|---|
| ![Installer welcome screen](screenshots/installer.png) | ![Main menu with pull-down bar and fixed menu](screenshots/main-menu.png) | ![Tenant data box of the contract form](screenshots/contract-form.png) |

| Owner listing with detail pop-up | Single tenant receipt |
|---|---|
| ![Owner listing with detail pop-up](screenshots/owner-detail.png) | ![Receipt dates, days of delay and amounts table](screenshots/receipt.png) |

All names, addresses and agency titles shown in the screenshots are fictitious sample data typed for the recording.

### Registered and shareware versions

| | `REGISTER` | `SHARE` |
|---|---|---|
| Start-up | Straight to the menu | A screen explaining shareware and a "REGISTRESE YA!" countdown from 15 |
| Menu styles | Pull-down, fixed, or both | Fixed menu only |
| Backup to diskette | Yes | No (`BACKUP.BAS` only keeps the progress-bar routine and is not in the project file) |
| Listings | Owners, tenants, guarantors, commissions, expiring contracts | Owners, tenants, guarantors |
| Detail pop-up in listings | Yes | No, according to the read-me file |
| Receipt print quality option | Yes | No |

The shareware screen says the registered version cost 45 pesos; `REGISTRO.TXT` is the registration form. The countdown loop in `SHARE/ALQUINDX.BAS` also watches the keyboard: typing `mnb1415bbb` while it runs ends the wait immediately (read in the source, not tried).

## How it's built

Both folders have the same layout; links point to the `REGISTER` copy.

| File | Lines | What it contains |
|---|---|---|
| [`ALQUINDX.BAS`](REGISTER/ALQUINDX.BAS) | 1390 | Main module: start-up, the three menu systems (`DoMenu`, `HacerMenu`, `LosDos`), the scrolling list `Barra`, the masked input routines (`Intro`, `IntroFecha`, `IntroNum`, `IntroTel`), message and window helpers (`Mensaje`, `Recuadro`), the starfield background (`Estrellas`) and the error handler. |
| [`CONTRATO.BAS`](REGISTER/CONTRATO.BAS) | 752 | `CrearContrato`, `ModificarContrato`, `BorrarContrato`. |
| [`RECIBO.BAS`](REGISTER/RECIBO.BAS) | 1331 | Batch and single receipts (`RecibosInquilinos`, `RecibosPropietarios`, `RecibosUnitarios`, `RecInq`, `RecProp`), the four printer layouts (`Imprime...`), `Dolar$` (amount in Spanish words), `DifFecha`, `FechaEscrita$`. |
| [`LISTADO.BAS`](REGISTER/LISTADO.BAS) | 547 | The five listings. |
| [`OPCIONES.BAS`](REGISTER/OPCIONES.BAS) | 729 | Colour schemes, menu type, interest rate, receipt notes, print quality, titles, and `CargarDatos`, which fills the menu tables. |
| [`AYUDA.BAS`](REGISTER/AYUDA.BAS) | 595 | Help index and texts, the About box, the one-line hint bar (`Rapida`). |
| [`BACKUP.BAS`](REGISTER/BACKUP.BAS) | 513 | `BackupBajar` / `BackupSubir`: split the contract file across diskettes and join it again. |
| [`INSTALAR.BAS`](REGISTER/INSTALAR.BAS) | 969 | The installer, a separate program. |
| [`ALQUINDX.MAK`](REGISTER/ALQUINDX.MAK) | | QuickBASIC project file listing the modules of the main program. |
| [`REAME.TXT`](REGISTER/REAME.TXT) | | The read-me file (`LEAME.TXT` in the distribution). |

Things worth noticing in the code:

- **The program is its own "archive".** The installer opens `ALQUINDX.DAT` in binary mode and writes it to `ADL.EXE` in 10000-byte pieces, updating a percentage bar after each one; it then creates `ADL.CFG`, `PUNIT.DIA` and empty `CONTRATO.DAT`, `COMISION.DAT` and `RECIBO.NOT`.
- **Reading the keyboard port.** `DoMenu` and `LosDos` read scan codes directly with `INP(&H60)` to notice Alt and Ctrl combinations, which `INKEY$` alone does not report.
- **Three menu systems over one table.** `CargarDatos` loads the menu captions and hint lines into arrays; the pull-down, the fixed menu and the combined mode all draw from them, and `Ejecuta` dispatches the chosen entry.
- **Windows that "explode".** `Recuadro` draws every box, optionally growing it from the centre, and `Estrellas` scatters dots on the black background behind them.
- **Configuration in a random-access file.** `ADL.CFG` is opened `FOR RANDOM` and each setting (agency header, menu type, colour scheme, short name, print quality) lives in its own record number. The colour schemes are applied with `PALETTE`.
- **Contracts in a sequential text file.** Deleting or modifying copies the other records to `alq.tmp` and rebuilds `CONTRATO.DAT`.
- **Amounts in words.** `Dolar$` builds the Spanish wording of an amount from a table of word parts (`Partes$`) that the main module reads from `DATA` lines at start-up.
- **Multi-volume backup.** `BackupBajar` asks for the drive and diskette size, writes numbered `ADLn.BCK` files and a `MaxVol.adl` file with the number of volumes, and `BackupSubir` reads them back in order.
- **Timing by loop count.** The shareware countdown is not based on the clock: it counts loop passes (`Segun = 15 - INT(Cont / 460)`), so its length depends on the speed of the machine.

## Running it today

Load `ALQUINDX.MAK` (or `INSTALAR.BAS` on its own) in QuickBASIC 4.5 under [DOSBox-X](https://dosbox-x.com/). The main program expects `ADL.CFG`, `PUNIT.DIA`, `RECIBO.NOT`, `CONTRATO.DAT` and `COMISION.DAT` in the current directory; they are normally created by the installer. Loading the converted text sources into QuickBASIC was not tried for this archive; the recording was made with the original 1995 executables.

## About this copy

The original sources were saved in QuickBASIC's binary format. They were converted to plain text for this archive, and the character encoding of the text files changed from DOS code page 437 to UTF-8 so the accented letters and box-drawing characters display correctly on GitHub.

The converter wrote empty `LPRINT` statements as `LPRINTPRINT` (48 times in each `RECIBO.BAS`); these were corrected back to `LPRINT` by hand. The program's data and configuration files are not included.
