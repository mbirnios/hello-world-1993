# Agindex (1994)

A small address book for MS-DOS, written in QuickBASIC. It stores name, address, telephone, postal code and town for up to 300 people in a plain text file, keeps them in alphabetical order, and lets you search, list, print, modify and delete entries from arrow-key menus.

![Adding an entry and finding it again](screenshots/agindex.gif)

| | |
|---|---|
| **Year** | 1994 (source and executable dated 10 February 1994; the program shows no year) |
| **Platform** | MS-DOS, 80×25 text mode |
| **Language** | Microsoft QuickBASIC |
| **Interface language** | Spanish |
| **Credited author** | Mariano Nicolás Birnios ("MNB Sistemas"); the program calls itself "Agindex 1.00" |
| **Status** | Complete |

## How to use

The main menu is driven with the up/down arrows and Enter:

| Option | What it does |
|---|---|
| **Escribir/Ampliar** | Add entries. Fill in the five fields, pressing Enter after each, then answer `S` (save and enter another), `N` (discard and enter another) or `X` (leave without saving). Leaving with `X` re-sorts the file by name. |
| **Buscar registro** | Search by any part of the name (up to 10 letters; Enter alone matches everyone). Results can be shown as a table (*Listado de registros*) or one card at a time (*Registro a registro*). |
| **Modificar/Borrar** | Find an entry the same way, then press `B` to delete it (with confirmation) or `M` to retype it. |
| **Listar por letra** | Like the search, but takes a single letter and matches only names that begin with it. |
| **Terminar & Salir** | Quit. |

In the table view Enter shows the next match, `I` prints the list on the printer and Esc goes back.

| Main menu | New entry | One record | Search results |
|---|---|---|---|
| ![Main menu](screenshots/menu.png) | ![Entering a new record](screenshots/new-entry.png) | ![A record shown as a card](screenshots/record.png) | ![Search results as a table](screenshots/list.png) |

The entry in the screenshots is made-up sample data typed for the recording.

## How it's built

The whole program is one file, [`AGINDEX.BAS`](AGINDEX.BAS), about 740 lines. The data lives in `AGENDA.DAT`, a sequential text file with one comma-separated, quoted record per line (written with `WRITE #`, read back with `INPUT #`).

| Routine | What it does |
|---|---|
| main module | Draws the framed background and runs the main menu loop. |
| `Menu` | A reusable vertical menu: takes up to six rows and labels, highlights the current one in reverse video and returns the chosen index. The three sub-menus use the same routine. |
| `Intro` | A hand-made input field with a maximum length, a blinking underscore as cursor, Backspace handling, and automatic conversion to upper case. It reads one key at a time with `INPUT$(1)`. |
| `Recuadro`, `CLR`, `RowCol` | Screen helpers: draw a single or double-line box, fill a rectangle with a character, print a string at a position or centred on a row. |
| `Ampliar` | Data entry and appending to the file. |
| `Index` | Loads the whole file into an array, sorts it by name with a bubble sort (case-insensitive) and writes it back. |
| `BusListado`, `BusRegxReg` | Search by substring (`INSTR` on upper-cased names), shown as a table or as cards. |
| `LisListado`, `LisRegxReg` | The same two views, matching on the first letter (`INSTR(...) = 1`). |
| `Eliminar`, `Modificar` | Delete or replace a record by rewriting the file without it (`KILL`, then `OPEN ... FOR APPEND`). |

Things worth noticing in the code:

- **No random access.** Every operation reads the sequential file from the start; deleting or modifying means rewriting all of it from the in-memory array.
- **Printing** uses `LPRINT` with raw `ESC` control sequences to set the printer's font style and line spacing before the header and the rows.
- **Errors are ignored globally**: the module starts with `ON ERROR GOTO Errores` and the handler is just `RESUME NEXT`, so a missing data file or an offline printer does not stop the program.
- Pressing any key other than the arrows or Enter in a menu briefly flashes a contact line for the author on the screen.

## Running it today

The source loads in QuickBASIC 4.5 (or QBasic) under [DOSBox-X](https://dosbox-x.com/) and needs no other files; `AGENDA.DAT` is created the first time an entry is saved. The original data file is not part of this archive.

## About this copy

The original source was saved in QuickBASIC's binary format. It was converted to plain text for this archive, and its character encoding changed from DOS code page 437 to UTF-8 so the box-drawing characters display correctly on GitHub. Nothing else was altered. The screenshots were captured from the original 1994 executable running in DOSBox-X.
