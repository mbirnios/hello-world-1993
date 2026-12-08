# MS-DOS programs, 1993–1997

Thirteen programs written for MS-DOS in Buenos Aires, Argentina, between 1993 and 1997, in Microsoft QuickBASIC and Borland Turbo Pascal. They are credited on their own screens to Mariano Nicolás Birnios ("MNB Sistemas"), or to Mariano and Baltazar Benito Birnios together ("Bal-Mar Software"). The interfaces are in Spanish.

This repository is an archive of the source code. Each folder holds one program with its own README: what it does, how to use it, how it is built, and screenshots recorded from the original executable running in [DOSBox-X](https://dosbox-x.com/).

| Year | Program | Kind | Language |
|---|---|---|---|
| 1993 | [14 Pit Stop Traga Monedas](14pit/) | Game | QuickBASIC |
| 1993 | [MASTER Black Jack 1.0](mbj/) | Game | QuickBASIC |
| 1993 | [MeMo Plus Eagle Test](mpet/) | Game | QuickBASIC |
| 1994 | [Agindex](agindex/) | Utility | QuickBASIC |
| 1994 | [MNB Alquileres](alquiler/) | Business | QuickBASIC |
| 1994 | [Dynamic Help](dynamic/) | Tutorial | QuickBASIC |
| 1994 | [FaSil Battle](fasil/) | Game | QuickBASIC |
| 1994 | [Generala](generala/) | Game | QuickBASIC |
| 1995 | [Alquindex DeLuxe 1.0](adl/) | Business | QuickBASIC |
| 1995 | [Easy·File](easyfile/) | Utility | Turbo Pascal |
| 1996 | [Super Reset](sr/) | Utility | Turbo Pascal |
| 1997 | [Agen·Desk](agendesk/) | Utility | Turbo Pascal |
| 1997 | [Consultex](consultx/) | Utility | Turbo Pascal |

## 1993

### [14 Pit Stop Traga Monedas](14pit/)

A slot machine: bet, pull the lever with the space bar, and try to turn 10,000 into 1,000,000.

<a href="14pit/"><img src="14pit/screenshots/14pit.gif" width="480" alt="14 Pit Stop Traga Monedas running in DOSBox-X"></a>

### [MASTER Black Jack 1.0](mbj/)

Text-mode blackjack against the computer, with a Top 3 table for anyone who reaches 100,000.

<a href="mbj/"><img src="mbj/screenshots/mbj.gif" width="480" alt="MASTER Black Jack 1.0 running in DOSBox-X"></a>

### [MeMo Plus Eagle Test](mpet/)

A memory game for two players: forty face-down tiles hiding twenty pairs of small drawings.

<a href="mpet/"><img src="mpet/screenshots/mpet.gif" width="480" alt="MeMo Plus Eagle Test running in DOSBox-X"></a>

## 1994

### [Agindex](agindex/)

A small address book that keeps up to 300 people in alphabetical order in a plain text file.

<a href="agindex/"><img src="agindex/screenshots/agindex.gif" width="480" alt="Agindex running in DOSBox-X"></a>

### [MNB Alquileres](alquiler/)

Rental management for a real-estate office: a contract file, listings, and monthly rent receipts.

<a href="alquiler/"><img src="alquiler/screenshots/alquiler.gif" width="480" alt="MNB Alquileres running in DOSBox-X"></a>

### [Dynamic Help](dynamic/)

An interactive introduction to the PC, built around a line drawing of a computer whose parts you can point at, switch on and read about.

<a href="dynamic/"><img src="dynamic/screenshots/dynamic.gif" width="480" alt="Dynamic Help running in DOSBox-X"></a>

### [FaSil Battle](fasil/)

Battleship for two players sharing one keyboard, on an 18 × 18 grid.

<a href="fasil/"><img src="fasil/screenshots/fasil.gif" width="480" alt="FaSil Battle running in DOSBox-X"></a>

### [Generala](generala/)

The Latin American five-dice game for two players; the computer is the dice cup and the score sheet.

<a href="generala/"><img src="generala/screenshots/generala.gif" width="480" alt="Generala running in DOSBox-X"></a>

## 1995

### [Alquindex DeLuxe 1.0](adl/)

A larger rental-management program along the same lines as MNB Alquileres, with an installer, help, backups, and separate shareware and registered builds.

<a href="adl/"><img src="adl/screenshots/adl.gif" width="480" alt="Alquindex DeLuxe 1.0 running in DOSBox-X"></a>

### [Easy·File](easyfile/)

A text-mode file manager with up to four directory panels, pull-down menus, a text and hex viewer, a calculator and an ASCII table. Written 1995–1996.

<a href="easyfile/"><img src="easyfile/screenshots/easyfile.gif" width="480" alt="Easy·File running in DOSBox-X"></a>

## 1996

### [Super Reset](sr/)

A boot-configuration manager: keeps up to 14 named CONFIG.SYS + AUTOEXEC.BAT pairs and reboots into the one you pick.

<a href="sr/"><img src="sr/screenshots/sr.gif" width="480" alt="Super Reset running in DOSBox-X"></a>

## 1997

### [Agen·Desk](agendesk/)

A personal organiser: multi-user address book, appointment diary, reminders, calendar and pop-up calculator.

<a href="agendesk/"><img src="agendesk/screenshots/agendesk.gif" width="480" alt="Agen·Desk running in DOSBox-X"></a>

### [Consultex](consultx/)

A medical appointment book: upcoming appointments, past visits by speciality, and a reminder list at boot.

<a href="consultx/"><img src="consultx/screenshots/consultx.gif" width="480" alt="Consultex running in DOSBox-X"></a>

## About the files

- **Source only.** No executables are included. The programs' data files are not included either, apart from a few placeholders.
- **QuickBASIC sources were converted to text.** Most `.BAS` files had been saved in QuickBASIC's binary format, which is unreadable outside the editor. They were converted to plain text with the QB45BIN converter from [QB64 Phoenix Edition](https://www.qb64phoenix.com/). A few converter glitches were corrected by hand; the affected READMEs say where.
- **Text encoding.** DOS text was re-encoded from code page 437 to UTF-8 so accents and box-drawing characters display correctly here. To load a file in the original tools, convert it back to code page 437.
- **Turbo Pascal `.OBJ` files** are screen images and data linked into the programs with `{$L}`; they are needed to build and are kept for that reason.
- **Screenshots** show sample data typed for the recording. Each README states which parts of the program were actually run and which are described from the source only.
