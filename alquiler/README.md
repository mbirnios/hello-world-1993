# MNB Alquileres (1994)

A rental-management program for a real-estate office, written in QuickBASIC for MS-DOS. It keeps a file of rental contracts (owner, tenant, up to two guarantors, dates and monthly amount), lists them, and prints monthly rent receipts for owners and tenants on a dot-matrix printer, including late-payment interest and the agency's commission.

It appears to be the predecessor of [Alquindex DeLuxe](../adl) (1995): the contract file has the same 36 fields in the same order, to which the later program adds a currency field. The owner's program collection also has a folder named `ALQEPSON` with the same two modules in QuickBASIC binary format, the project file and data files; it looks like the working folder this program was built in (its `ALQUILER.BAS` is dated one minute before `ALQUILER.EXE`). Whether its source is identical to the copy here was not checked.

![Entering a contract and preparing a receipt](screenshots/alquiler.gif)

| | |
|---|---|
| **Year** | 1994 (source and executable dated 11 June 1994; data files from April 1994) |
| **Platform** | MS-DOS, 80x25 text mode, Epson-compatible printer for receipts |
| **Language** | Microsoft QuickBASIC (two modules) |
| **Interface language** | Spanish |
| **Credited author** | "MNB Sistemas.- Mariano Nicolás Birnios Sistemas Computarizados" (title screen) |
| **Status** | Runs. Recorded: title, menus, adding a contract, owner/tenant/guarantor lists, colour toggle, and a single ("unitario") tenant receipt up to the confirmation prompt. Not exercised: actual printing, delete/modify, batch receipts, backup, indexing, commission and expiry lists (described from the source). |

## How to use

Menus are driven with the Up/Down arrows and Enter. `F1` toggles between the colour and the monochrome palette (saved in `COLOR.ALQ`); `F10` quits from anywhere.

| Main menu option | What it does |
|---|---|
| `OPERACIONES CONTRATOS` | Add a contract, delete one, or modify one. Contracts are found by the owner's or tenant's surname or by folder ("carpeta") number. |
| `ACTUALIZACIONES ARCHIVOS` | Set the daily late-payment rate (`PTORIOS.DIA`), sort the contract file by folder number, edit the header line and agency name printed on receipts, and enter up to six note lines for the receipts. |
| `RECIBOS PROPIETARIO/INQULINO` | Print receipts for all owners or all tenants for a given month, or a single receipt ("unitario") with editable lines. |
| `COPIAS BACKUP DE SEGURIDAD` | Copy `CONTRATO.DAT` to or from a diskette in A: or B:. |
| `LISTADOS DE DATOS VARIOS` | List owners, tenants or guarantors (Enter for the next page, `I` to print), commissions for a month, and contracts expiring between two dates. |
| `SALIR & TERMINAR PROGRAMA` | Exit. |

Adding a contract walks through about 36 fields on two screens. Telephone numbers, dates and amounts have fixed masks (`555-1234`, `dd/mm/yy`, `99999.99`): the separators are inserted automatically as you type.

For a single tenant receipt the program shows a DETALLE / DEBE / HABER / SALDO table. The rent comes from the contract, the late-payment interest ("punitorios") is proposed from the number of days between the due date and the payment date, and up to four more lines can be added by hand; the running balance is updated after every line.

| Title | Main menu | Contract entry |
|---|---|---|
| ![Title screen](screenshots/title.png) | ![Main menu](screenshots/main-menu.png) | ![Contract entry form](screenshots/contract-form.png) |

| Owner list | Single receipt |
|---|---|
| ![Owner list](screenshots/owners-list.png) | ![Receipt form with interest and balance](screenshots/receipt.png) |

All names, addresses and the agency header shown in the screenshots are fictitious sample data typed for the recording.

## How it's built

| File | What it contains |
|---|---|
| [`ALQUILER.BAS`](ALQUILER.BAS) | Main module: start-up, main menu, contract add/delete/modify, the input-field routines, most listings, backup, sorting, the number-to-words function and the title screen. |
| [`ALQUI2.BAS`](ALQUI2.BAS) | Second module: the generic `MENU` routine, receipts (`RecibosInquilinos`, `RecibosPropietarios`, `Unitarios`, and the printer layouts `PrintUnit` / `PPUnit`), late-payment rate, header titles, the owner list, and the box-drawing helpers. |
| [`ALQUILER.MAK`](ALQUILER.MAK) | QuickBASIC project file listing the two modules. |
| `CONTRATO.DAT`, `COMISION.DAT` | Contracts and the commissions log, as comma-separated text written with `WRITE #`. |
| `NEGOCIO.NOM`, `PROP.COR`, `NOTAS.REC`, `PTORIOS.DIA`, `COLOR.ALQ` | Receipt header line, agency name, receipt notes, daily interest rate, and the five colour numbers of the current palette. |

Things worth noticing in the code:

- **Sequential files as a database.** Each contract is one line of 36 quoted fields. Deleting or modifying copies every other record to a temporary file called `null`, deletes `CONTRATO.DAT` and renames the temporary file.
- **`Index`** loads the whole file into a two-dimensional string array (up to 200 contracts) and bubble-sorts it by folder number, swapping the 36 columns one by one.
- **Masked input.** `Intro`, `Introtel`, `IntroFe`, `FeMesAno` and `Intronum` build the field one key at a time with `INPUT$(1)` and insert the `-`, `/` or `.` at fixed positions.
- **Amounts in words.** `DOLAR$` turns an amount such as `350.00` into Spanish words for the receipt, with long `SELECT CASE` tables for units, tens and hundreds.
- **Interest.** `Dife` computes the days between two dates assuming 30-day months; the proposed interest is `days x daily rate x rent / 100`.
- **One `MENU` for every menu.** It takes nine row positions and nine captions; unused entries are passed as 0 and `""`.
- **Printer control.** Receipts are sent with `LPRINT` using Epson `ESC !` print-mode codes, each receipt is printed twice (the second copy marked `****DUPLICADO****`), and the `ON ERROR` handler turns error 25 into "La Impresora no está preparada".
- **`ON KEY(10)`** traps F10 globally to end the program.

## Running it today

Load `ALQUILER.MAK` in QuickBASIC 4.5 under [DOSBox-X](https://dosbox-x.com/). The program expects `COLOR.ALQ`, `PROP.COR`, `NEGOCIO.NOM`, `NOTAS.REC` and `PTORIOS.DIA` in the current directory. These data files are not included in this archive; see below.

## About this copy

The original sources were saved in QuickBASIC's binary format. They were converted to plain text for this archive, and the character encoding of the text files changed from DOS code page 437 to UTF-8 so the accented letters and box-drawing characters display correctly on GitHub.

The converter left a few glitches that were corrected by hand: empty `LPRINT` statements had come out as `LPRINTPRINT` in `ALQUI2.BAS`, and two lines of `ALQUILER.BAS` were garbled. `ELSEIF Opcion = 3 THENEXIT SUB` (in `Backup`) was split into `ELSEIF Opcion = 3 THEN` and `EXIT SUB`, and `IF DO UNTIL EOF(1) THEN q = q + 1` (in `Index`) was restored as `DO UNTIL EOF(1): q = q + 1`. Those two repairs are reconstructions from context, not checked against the binary original. The program's data files held real records and are not included.
