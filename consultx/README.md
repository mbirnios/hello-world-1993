# Consultex (1997)

A medical appointment book for MS-DOS, written in Turbo Pascal. You record upcoming doctor's appointments (who, when, what kind of doctor, where, which doctor), list or cancel the pending ones, and look up past visits by speciality. Run with `-LISTADO` it just prints the appointments for today, tomorrow and the day after, which is meant to be called from `AUTOEXEC.BAT` so the reminder appears every time the PC boots.

![Entering an appointment, listing upcoming ones, the extras, and the past-visit queries](screenshots/consultx.gif)

| | |
|---|---|
| **Year** | 1997 (copyright on the main screen; executable dated February 1997) |
| **Platform** | MS-DOS, 80×25 text mode, color or monochrome |
| **Language** | Turbo Pascal 7.0 (the executable carries the Borland 1983-92 runtime copyright) |
| **Interface language** | Spanish |
| **Credited author** | "Bal-Mar Software" on screen; the accompanying manual names Baltazar and Mariano Birnios |
| **Status** | Complete. Entering, listing and querying appointments, the extras menu and `-LISTADO` were all run for this README. Cancelling an appointment, changing the work file, the `AUTOEXEC.BAT` installer and the `/?` syntax screen were read in the source but not exercised. |

## How to use

Start `CONSULTX` with no parameters to get the menu. Move with the arrow keys, choose with Enter, go back with Esc (Esc on the main menu quits).

| Menu entry | What it does |
|---|---|
| **Archivo de trabajo** | Type a name of up to 8 letters/digits to switch to another data file (`name.CTX`). Each person can keep their own file; the default is `CONSULTX.CTX`. A file is created the first time an appointment is saved into it. |
| **Ingresar turno** | New appointment: first name, surname, date (`dd/mm/yyyy`, today or later), time, kind of doctor, place and doctor's name. Leaving "Clase Dr." empty and pressing Enter opens a pick list of 13 specialities plus "Otros". Each file holds up to 500 records. |
| **Cancelar turno** | Type a date to step through that day's appointments, or press Enter for the full list of pending ones; `Del` removes the selected appointment. Only appointments dated today or later can be cancelled. |
| **Consultas** | *Próximos turnos*: pending appointments, as a scrolling list or for one date. *Últimas visitas*: the most recent past visit to each speciality. *Historial*: every past visit to one speciality. |
| **Varios** | *Almanaque*: calendar of the current year, six months per page. *Vacunas*: a childhood vaccination schedule. *Tipo sangre*: a blood-group compatibility diagram. |
| **AUTOEXEC.BAT** | Appends `<current dir>\CONSULTX.EXE -LISTADO` to `C:\AUTOEXEC.BAT` unless a line containing `CONSULTX.EXE -LISTADO` is already there. |
| **Salir** | Quit. |

Command line: `CONSULTX -LISTADO` scans every `.CTX` file next to the executable and prints the appointments falling on today (`HOY`), tomorrow (`MAÑANA`) and the day after (`PASADO MAÑANA`). Any other parameter shows a syntax screen.

Appointments move from "upcoming" to "past" simply by comparing their date with the system date, so the history queries only show entries whose date has gone by. In the recording above the emulator's clock was set to March 1997 to enter two appointments and to April 1997 to query them as past visits.

| New appointment | Upcoming appointments |
|---|---|
| ![Appointment entry form](screenshots/new-appointment.png) | ![List of upcoming appointments](screenshots/upcoming-appointments.png) |

| Last visit per speciality | Blood groups |
|---|---|
| ![Last visits table](screenshots/last-visits.png) | ![Blood group compatibility screen](screenshots/blood-types.png) |

The main screen of the original program shows a postal address and telephone number under the copyright line. That line has been blanked in the images and GIF here; nothing else in them was changed.

## How it's built

Everything is in one 2,088-line file, [`CONSULTX.PAS`](CONSULTX.PAS), which uses only the standard `Crt` and `Dos` units. The eleven `.OBJ` files are not code: each one is a full or partial text screen (character and attribute bytes) drawn in a screen editor and exported as a linkable object. They are pulled in with `{$L ...}` and declared as `External` procedures purely so the program can take their address.

| File | Screen |
|---|---|
| `PANTALLA.OBJ` | Main screen with the logo |
| `SINTAXIS.OBJ` | Command-line syntax help |
| `P_TURNOS.OBJ` | Appointment entry form |
| `P_TIPODR.OBJ` | Frame for the speciality pick list |
| `P_CANCEL.OBJ` | Single-appointment card (cancel / query by date) |
| `P_CONSUL.OBJ` | Upcoming appointments list |
| `P_VISITA.OBJ` | "Last visits" table |
| `P_HISTOR.OBJ` | History list |
| `P_CALEND.OBJ` | Calendar background |
| `P_VACUNA.OBJ` | Vaccination schedule |
| `P_SANGRE.OBJ` | Blood group diagram |

Routines worth a look:

| Routine | What it does |
|---|---|
| `MostrarOBJ` | Blits a linked screen straight into video memory at `$B800`. The row and column counts are read from the bytes just before the image data. |
| `GetScreen` / `PutScreen` | Save and restore a rectangle of the text screen, used to put the speciality list on top of the entry form. |
| `Intro`, `IntroConTipo` | Hand-written field editors. `Intro` takes a six-character `+`/`-` mask saying which character classes are allowed; `IntroConTipo` takes a picture such as `##/##/####` and skips over the fixed characters as you type. `IngFecha` and `IngHora` build date and time validation on top of it. |
| `MenuBarra`, `Barras` | The highlight-bar menu and the scrolling list (arrows, PgUp/PgDn, Home/End, and `Del` when deleting is allowed). |
| `Ordenar` | Loads the whole file into a heap-allocated array, bubble-sorts it by date and writes it back; it runs after every new appointment. |
| `DiaSemana`, `DiasMes`, `Almanaque`, `CambiaFecha` | Date arithmetic: day of the week by a Zeller-style formula, month lengths, the calendar printer, and adding or subtracting a few days across a month boundary. |
| `Linea_Comando` | The `-LISTADO` mode. |
| `Instalar` | The `AUTOEXEC.BAT` installer. |
| `Ctrl_Break` | Points interrupts `$1B` and `$23` at an empty handler so Ctrl-Break cannot interrupt the program. |

The data file is a plain `File Of Registro`: fixed-length records of seven Pascal strings (name, surname, date, time, speciality, place, doctor). Dates are stored as `dd/mm/yyyy` text and compared by rearranging them to `yyyymmdd`.

## Running it today

The source should compile with Turbo Pascal 7 (it uses `Break` and `Continue`) under [DOSBox-X](https://dosbox-x.com/) or any DOS environment, with the `.OBJ` files in the same directory; this was not re-tested for this archive. The session shown above was recorded from the original 1997 executable in DOSBox-X at about 3000 cycles. Because the program uses Turbo Pascal 7's `Crt` unit, keep the emulated CPU slow (or rebuild with a patched `Crt`) to avoid the well-known "Runtime error 200" on fast machines.

## About this copy

The source file's character encoding was changed from DOS code page 437 to UTF-8 so the accented letters and box-drawing characters display correctly on GitHub; to compile it, convert it back to code page 437. The `.OBJ` files are unchanged binary files. Nothing else was altered.
