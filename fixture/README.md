# Fixture Esperanza 98 (1998)

A companion program for the France 98 football World Cup, written in Visual Basic 5 for Windows 95/98. It holds the complete match schedule, lets you type in each result as the tournament goes on, works out the group tables and who meets whom in the knock-out rounds, keeps per-team statistics and shows a map of the ten stadiums with a photo and a few facts about each. The whole interface is made of 640×480 pictures with hot zones instead of standard Windows controls, and a tune plays in the background.

![A tour of Fixture Esperanza 98: menu, results by group and by round, the knock-out diagram, statistics and stadiums](screenshots/fixture.gif)

| | |
|---|---|
| **Year** | 1998. First packaged in February 1998 (readme and `FILE_ID.DIZ` dated 22–23 February); the sources were last changed between June and September 1998. The executable used for the screenshots was built on 25 June 1998, during the tournament. |
| **Platform** | Windows 95/98 (32-bit), laid out for a 640×480 screen. The readme asks for a 486 (Pentium recommended), VGA, 8 MB of RAM (16 recommended) and says "Windows 98 imprescindible". |
| **Language** | Microsoft Visual Basic 5.0 (form files are `VERSION 5.00`; the program runs on `MSVBVM50.DLL`) |
| **Interface language** | Spanish |
| **Credited author** | Credits screen: "Bal-Mar Software, 1998 – Baltazar y Mariano Birnios"; idea: Jorge Birnios; production: Mariano Birnios and Baltazar Birnios. The project file gives the company name "Bal - Mar Software". |
| **Status** | Complete (version 1.0). Captured working: the menu with its previews, the results screens for the groups and every knock-out round, the fixture screens, statistics with their highlight buttons, the stadium map, saving and loading of the data files. Not working in the capture: typing a new result (see [Running it today](#running-it-today)). Not exercised: the manual tie-break, the penalty shoot-out dialog, the splash screen, the music. |

## How to use

**Menu.** The program opens on a menu with four sections plus *Salir* (exit) and *Créditos*. Everything is done with the mouse. Moving the pointer over an option lights it up and shows a small preview of that section on the right; clicking opens it. Each section has a small *Salir* button that returns to the menu.

**Resultados (results).** This is the only screen where data is entered.

- The round buttons along the bottom choose the stage: *Grupos*, *Octavos* (round of 16), *Cuartos* (quarter-finals), *Semi*, *Tercero* (third place) and *Final*.
- In the group stage, the letters A to H choose the group. The six matches of the group are listed with date, kick-off time and city (the times correspond to Argentine time, five hours behind France). Type the goals of each team in the two boxes; Enter moves from one box to the next, and Enter on the second box records the match.
- The table below is recalculated after every result: points (3 for a win, 1 for a draw), played, won, lost, drawn, goals for, goals against and goal difference. Teams are ordered by points, then goal difference, then goals scored, then the result of the match between them. When the six matches are in, the two teams that go through are shown in yellow.
- If two or more teams are still level after all of that, a message asks you to settle it by clicking on the table the team (or the two teams, in order) that qualify. Until you do, the rest of the screen only beeps.
- The knock-out screens fill in by themselves. Until a pairing is known, the program shows where each team will come from ("1ro Grupo B", "Octavos 3", "Perd. Semi 1"...) and keeps the goal boxes greyed out. A drawn knock-out match opens a small dialog asking for the penalty shoot-out score. The winner of each match is shown in red, and the final screen shows the trophy next to the champion's name.
- Correcting an earlier result clears the later matches that depended on it.
- Results are saved to disk when you leave the screen with *Salir*.

**Fixture.** Read-only. *Grupos* shows the eight groups; *Finales* shows the knock-out tree from the round of 16 to the champion, filled in from the results entered so far.

**Estadísticas (statistics).** One line per team for all 32 teams, in alphabetical order: matches played, won, lost and drawn, goals for and against, goal difference, and penalties scored and conceded in shoot-outs. Six buttons on the right highlight in yellow the team or teams with the most or fewest goals scored (`+ G.F.`, `- G.F.`), goals conceded (`+ G.C.`, `- G.C.`) and goal difference (`+ D. GOL`, `- D. GOL`).

**Estadios (stadiums).** A map of France with the ten venues. Clicking a city shows a photo of its stadium with its name, capacity, cost of refurbishment and home club.

| Menu | Results | Knock-out tree | Statistics | Stadiums |
|---|---|---|---|---|
| ![Main menu with the Resultados option highlighted and its preview](screenshots/menu.png) | ![Results of group A with its table](screenshots/results-group.png) | ![Knock-out diagram filled in up to the champion](screenshots/fixture-bracket.png) | ![Statistics for the 32 teams](screenshots/statistics.png) | ![Stadium map with the Stade de France selected](screenshots/stadiums.png) |

The scores in the screenshots are the actual results of the 1998 tournament, used as sample data. They were not typed in during the capture; see [About this copy](#about-this-copy).

## How it's built

The project ([`fixture.vbp`](fixture.vbp)) is eight forms and one code module, about 3,450 lines of hand-written code. The form files are much longer than that because every control and its properties are listed in them as text.

| File | Lines (code) | What it is |
|---|---|---|
| [`Modulo.bas`](Modulo.bas) | 864 | The shared module: record types, global arrays, the whole match schedule as assignments (`CargarDatos`), loading and saving of the data files, the routines that carry winners from one round to the next, the music, and `Main`. |
| [`frmInicio.frm`](frmInicio.frm) | 29 (8) | Start-up form: a splash picture with an hourglass pointer. Its `Form_Paint` event calls `Main`, so the picture is on screen while the other forms load. |
| [`frmFondo.frm`](frmFondo.frm) | 23 (2) | A black, maximised, disabled form with no code. It sits behind everything to hide the desktop, so the 640×480 forms look full-screen at any resolution. |
| [`Frmmenu.frm`](Frmmenu.frm) | 289 (126) | The main menu and the credits panel. |
| [`frmResultados.frm`](frmResultados.frm) | 3,292 (1,275) | Result entry for all stages, group table calculation and ordering, tie-breaks. |
| [`frmEmpate.frm`](frmEmpate.frm) | 147 (35) | The only form that looks like a normal Windows dialog: two text boxes and a button, shown modally to ask for a penalty shoot-out score. It refuses a drawn shoot-out with a beep. |
| [`frmFixture.frm`](frmFixture.frm) | 875 (133) | The groups picture and the knock-out tree, whose 31 labels are filled in by `CargarFixture`. |
| [`frmEstadisticas.frm`](frmEstadisticas.frm) | 7,618 (695) | The statistics grid: 328 separate label controls, one per cell. |
| [`frmEstadios.frm`](frmEstadios.frm) | 649 (325) | The stadium map. The data for each stadium is written directly in the click handler of its city. |
| `*.frx` | – | The binary halves of the forms (see below). |
| [`LEAME.TXT`](LEAME.TXT), [`FILE_ID.DIZ`](FILE_ID.DIZ), [`Z.BAT`](Z.BAT) | – | The text of the readme shipped with the program (originally a Word 95 document, `LEAME.DOC`), the short description file used by BBSs and shareware collections, and a batch file the authors used to clean up and back up the project folder. |

### The `.frx` files

Visual Basic saves each form as two files. The `.frm` is text: the list of controls, their properties and the code. Anything that cannot be written as text, mainly pictures, goes into a binary `.frx` file with the same name, and the `.frm` refers to it by byte offset, as in `Picture = "Frmmenu.frx":20977`. In this program almost everything you see is a picture, so the six `.frx` files hold the real interface: the full-screen backgrounds, the normal and highlighted versions of every button, the menu previews, the knock-out diagram, the trophy and the stadium photos. They are needed to open or rebuild the project. The artwork was composed by the authors from their own lettering and buttons together with material they did not make: the official France 98 logo and mascot, a FIFA Fair Play emblem and press and stadium photographs.

### An interface made of pictures

- **Hot zones.** Every button is a pair of `Image` controls. One holds the highlighted or pressed picture and starts hidden. The other, whose name ends in `Masc`, has no picture at all: it is an invisible rectangle placed over the button drawn in the background, and it is the one that receives `MouseMove` and `Click`. To "press" a button the code hides the highlighted pictures of its neighbours and shows its own.
- **Rollovers.** On the menu, each mask's `MouseMove` shows the lit version of its option and one of four preview pictures (`picOpcion1` to `4`), and `Form_MouseMove` turns everything off again when the pointer moves onto the bare background. The credits panel appears the same way when the pointer is over *Créditos*.
- **One form per screen.** `Main` loads all the forms at start-up and each menu option just calls `Show`; *Salir* calls `Hide`. The forms have no border or title bar.
- **Enter as Tab.** In the goal boxes, `KeyPress` turns Enter into `SendKeys "{Tab}"` to move to the next box.

### Data model

Four record types in `Modulo.bas` describe the tournament:

- `T_Partido` is one match: the two teams, city, date, time, goals, penalties, winner and a "played" flag. It also holds two `T_Puesto` entries that say where each team comes from: a group and a position in it (for the round of 16) or the number of an earlier knock-out match (`ElimNro`).
- `T_Grupo` is a group: four team names, six `T_Partido`, the number of matches played, and which two teams qualified.
- `T_Tabla` is one line of a group table. `Tabla(8, 4)` holds the tables of all groups in memory; they are never saved, only recalculated.
- The knock-out rounds are plain arrays and variables of `T_Partido`: `Octavos(8)`, `Cuartos(4)`, `Semi(2)`, `Tercero` and `Final`.

`CargarDatos` fills all of this in at start-up with about 500 lines of assignments: every team, pairing, city, date and time of the 48 group matches, and the bracket wiring for the 16 knock-out matches.

### Group tables and tie-breaks

In [`frmResultados.frm`](frmResultados.frm), `CalcularTabla` rebuilds the current group's table from scratch from the goal boxes on screen, and `OrdenarTabla` bubble-sorts its four lines by points, goal difference, goals scored and finally `Gano`, a function that looks up whether one team beat the other. Once the six matches are played, `Empates` checks the top of the table with `Mejor` and classifies what it finds with a code: `12` (first and second level, both qualify but the order matters), `23`, `234`, `123` or `1234`. Any of these puts the form in "define ties" mode, in which `lblTabla_Click` moves the clicked team up and marks it as qualified, and every other handler starts by checking `DefEmpates` and beeping.

### From one round to the next

The `CargarDatos…` routines in `Modulo.bas` follow the `T_Puesto` wiring: `CargarDatosOctavos` takes first and second place of each finished group from `Tabla`, `CargarDatosCuartos` and `CargarDatosSemi` take the winner of the matches named by `ElimNro`, `CargarDatosTercero` takes the two semi-final losers and `CargarDatosFinal` the two winners. `AnalizarGanador` decides the winner of a knock-out match and opens `frmEmpate` when the score is level. In the other direction, changing a result that had already been entered calls a chain of `ReiniciarPartidos…` routines that clear every later match fed by it.

### Storage

`GrabarDatosArchivo` writes two random-access files next to the program when the results screen is closed: `grupos.dat`, the eight `T_Grupo` records, and `finales.dat`, the sixteen knock-out `T_Partido` records in round order. `CargarDatosArchivo` reads them back at start-up and ignores them unless their sizes are exactly 6,672 and 1,712 bytes. That is 834 bytes per group and 107 per match; the arrays inside the records are stored with an unused element 0, which is why the records are larger than the fields they use. The schedule itself is stored in these files too, since it is part of the records.

### Statistics

Nothing is accumulated. Each time the statistics screen is opened, `CargarEstadisticas` calls `EstatEquipo` for each of the 32 teams, which scans the six matches of the team's group and then every knock-out match, comparing team names, and adds up the figures. A knock-out match decided on penalties counts as won or lost, and the shoot-out goals go into their own two columns. The six highlight buttons run six nearly identical routines (`MostrarGF1`, `MostrarGF2`, `MostrarGC1`...) that find the maximum or minimum of a column by reading the numbers back from the label captions.

### Music

`Musica` plays `musica.dat` with the Windows multimedia call `sndPlaySound`, asynchronously and in a loop. The file is an ordinary WAV recording (8-bit mono, 22 kHz) with a different extension. The menu's *Salir* stops it before ending the program.

### Small things in the code

- A comment in `frmEmpate` about what kind of user enters a drawn penalty shoot-out is not flattering.
- The schedule has a few slips that show on screen: "Saint Ettiene" in one match, and two dates entered as "24" and "25" without the month.
- `frmEstadisticas` still has a row of empty procedures (`DGs`, `Es`, `GCs`, `GFs`, `Gs`, `Ps`, `PenSI`, `PenNO`), apparently left over from an earlier design.

## Running it today

This archive contains the source only. To rebuild the program you need Visual Basic 5.0 (the project has no third-party controls; its only reference is OLE Automation) and a WAV file named `musica.dat` next to the executable if you want music (the call is made with the "no default sound" flag, so a missing file should simply mean no music). Convert the `.frm` and `.bas` files back to the Windows-1252 code page before opening them, because they contain accented characters. Rebuilding has not been tested.

For the screenshots, the original 1998 executable was run on a current version of Windows with its 1997 runtime DLLs beside it. It started, played its part in every screen shown above and read and wrote its data files. One thing did not work: pressing Enter in a goal box stopped the program with "Run-time error '70': Permission denied". The error comes from the `SendKeys` call that moves to the next box; in the group stage that call runs before the result is recorded, so no result could be entered. This was seen in the capture set-up, where the program runs on a separate, hidden desktop; it was not tested on a normal desktop.

## About this copy

The `.frm` and `.bas` files are unchanged apart from their character encoding, converted from the Windows code page to UTF-8 so that the Spanish text displays correctly on GitHub. The `.frx` files are the original binary files. The readme was a Word 95 document; it is included as a plain-text extract of its visible text, `LEAME.TXT`. The executable, the Visual Basic runtime and the music file are not included.

The screenshots were captured from the original executable and cropped to the program's 640×480 form. Because results could not be typed in (see above), the sample data was put in place another way: the program was first left to save its own empty `grupos.dat` and `finales.dat`, the actual scores of the 1998 tournament were then written into those two files in the same record layout, and the program loaded them at start-up. Everything derived from the scores (tables, qualified teams, knock-out pairings, the tree, the champion and the statistics) is the program's own work. The program has no animation, so the GIF was assembled from one captured frame per screen, each held for a second or two. The credits panel is left out of the screenshots because it shows the authors' photographs and their 1998 contact details.
