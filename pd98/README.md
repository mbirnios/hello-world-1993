# Plata Dulce 98' (PD98) (1998)

A roulette workbench for Windows 95 written in Visual Basic 5. Its main part, the *Ruleta Virtual*, is a casino roulette table on which any combination of bets can be laid out with the mouse; the program immediately shows how many of the 37 numbers win, lose or break even with that layout, the best and worst outcome in chips, and then lets you spin the wheel as many times as you like to see how the bet behaves. A built-in "book" lists all 1,323 combinations of the outside bets with the same statistics. A second screen, the *Sistema de Doblaje*, tabulates a doubling (martingale) staking plan for any game of chance. The program was distributed as shareware with its own installer and a registration screen.

![A session in Plata Dulce 98': main menu, laying bets on the roulette table, three spins, and the doubling-system screen](screenshots/pd98.gif)

| | |
|---|---|
| **Year** | 1998 (sources dated December 1997 to June 1998; About box: "Ultima revisión: 1/1/1998"; executable compiled 18 June 1998) |
| **Platform** | Windows 95/98, 640×480 screen (the documentation asks for Windows 95 and recommends a Pentium) |
| **Language** | Visual Basic 5.0 (forms saved as `VERSION 5.00`, executable linked to `MSVBVM50.DLL`), with three ActiveX controls: `COMCTL32.OCX`, `MCI32.OCX` and `MCIWNDX.OCX` |
| **Interface language** | Spanish |
| **Credited author** | About box: "Idea general y producción: Mariano Nicolás Birnios (18)", "Gran colaboración: Baltazar Benito Birnios (21)", "Bal - Mar Software". `LEAME.DOC`: "(C) 1998 Bal-Mar Software, Baltazar y Mariano Birnios" |
| **Status** | Complete (version 1.0, unregistered shareware copy). Captured working on Windows 11: splash screen, main menu, roulette table, placing bets, live statistics, spins and their results, repeating a bet, the chance book, the doubling-system input screen and its method text, the About box. Not captured: the 1.4-second spinning-wheel video, the per-number overlay of the "Detalles" view, and the results of the doubling system, which ends in a run-time error on current Windows (all three explained under [Running it today](#running-it-today)). Registration, music and sound were not exercised. |

## How to use

**Start.** After a splash screen the main menu offers three picture buttons: *Ruleta Virtual*, *Sistema de Doblaje* and *Acerca de...*, plus two check boxes that switch the wheel sound and the background MIDI music on and off. An unregistered copy first shows a registration screen; *Seguir* skips it.

**Ruleta Virtual.** The top half of the window is the table. Moving the mouse over it highlights the bet under the pointer and the status line names it and says what it pays, for example "Cuadro (14, 15, 17, 18)" and "Paga 8 veces la postura, más la apuesta".

- Left click adds one chip to that bet, right click removes one. Up to 10 chips can be stacked on a bet; the colour and thickness of the chip's border show how many there are.
- 161 different bets are available: the 37 straight-up numbers (*plenos*), splits (*semiplenos*), streets (*calles*), corners (*cuadros*), six-lines (*líneas*), dozens, columns, the six even-money bets (*menores/mayores*, red/black, *pares/impares*) and the "a caballo" bets on two neighbouring dozens or columns.
- The *Datos de la Jugada* panel is recalculated after every click: chips staked, how many numbers win, lose and break even, the winning percentage, and the most that can be won or lost.
- *Tirar* spins the wheel. A short video of the wheel plays, the number that came out is shown in its centre, and the panel adds the result to *Jugadas positivas* / *Jugadas negativas* and to the running balance in chips (*Estado financiero*). The table is then cleared.
- *Repetir última jugada* puts the previous layout back; the same button then becomes a second *Tirar*.
- *Detalles de la Jugada* marks every number on the table as winner, loser or neutral, with the chips gained or lost on each.
- *Libro de Jugadas de Chance* replaces the statistics panel with a sortable list of 1,323 combinations of dozens, columns and even-money bets, each with its count of winning, losing and neutral numbers. Clicking a row lays that combination on the table; *Usar jugada* keeps it and returns to normal play.
- *Comenzar de Nuevo* clears the table and the running totals, and *Ayuda !* opens a help text. It ends with: "Pero recuerde... EN LA REALIDAD, NO EXISTE UN BOTON 'COMENZAR DE NUEVO'."

**Sistema de Doblaje.** Five fields describe a bet in any game: possibilities covered, total possibilities, units paid by a hit (stake included), cost of each possibility and the maximum to invest (0 for no limit). Enter moves from field to field. The program then shows the winning and losing percentage of a single play and how many consecutive plays the budget allows, and two arrow buttons step through the progression: for play number *n*, the stake, the money needed to get that far, the money lost so far, the profit if this play wins and the probability of having won at least once in *n* plays. *Detalles del Método y Ayuda* explains the method, its drawbacks and a worked example.

| Splash screen | Bets on the table | After a spin |
|---|---|---|
| ![Splash screen](screenshots/splash.png) | ![Roulette table with chips on 17, a corner, red and the first dozen](screenshots/roulette-bets.png) | ![Number 11 came out; the previous bet has been repeated](screenshots/roulette-result.png) |

| Chance book | Doubling system | About box |
|---|---|---|
| ![The chance book with one combination selected and laid on the table](screenshots/chance-book.png) | ![Doubling-system screen with the input fields filled in](screenshots/doblaje.png) | ![About box](screenshots/about.png) |

## How it's built

The project file [`Pd98.vbp`](Pd98.vbp) lists six forms and one module, with `Sub Main` as the start-up object. Each `.frm` file is text: first the form's controls and their properties, then its code. The `.frx` file with the same name is the binary half of that form. It holds what cannot be written as text properties: the pictures shown on the form and its buttons, the icon and the long multi-line texts of the help boxes. Both files are needed to open a form in Visual Basic.

| File | Lines | What it is |
|---|---|---|
| [`MODULO.BAS`](MODULO.BAS) | 71 | Start-up and shared data. `Sub Main` checks the registration, shows the splash screen modally, then the main menu and, if unregistered, the registration screen. It declares the record type of `chance.dat` and the 1,323-element array that holds it, and `CargarLibroChance`, which fills the chance-book list. |
| [`Frminicio.frm`](Frminicio.frm) | 58 | The borderless splash screen. Loading it starts the MIDI music; its first paint reads `chance.dat` into memory and fills the list, and a timer closes it one second later. |
| [`frmPrincipal.frm`](frmPrincipal.frm) | 190 | The main menu: a full-screen picture with three graphical buttons and the two check boxes. It owns the hidden Multimedia MCI control that plays `musica.mid`; the control's `Done` event starts the tune again, so it loops. |
| [`frmRuleta.frm`](frmRuleta.frm) | 6,163 | The roulette. About 4,600 lines are control definitions, the rest is code: `Apostar`, `Actualizar`, `CalcularGanancia`, the spin (`cmdTirar_Click`), the details view, the chance book and the status-line texts. |
| [`frmDoblaje.frm`](frmDoblaje.frm) | 1,168 | The doubling system: input validation, the progression formulas and the two help texts. |
| [`frmAcerca.frm`](frmAcerca.frm) | 385 | The About box, built from labels over a picture. Any key closes it. |
| [`frmRegistrar.frm`](frmRegistrar.frm) | 220 | The shareware registration screen. |
| [`GENERAR.FRM`](GENERAR.FRM), [`GENERAR.VBP`](GENERAR.VBP) | 402 | A separate one-button developer tool that generates `chance.dat` (see below). |

### The table: 161 hot spots and 161 chips

The table itself is one bitmap in a picture box. On top of it lie two control arrays with the same indices, 1 to 161: `Grilla`, invisible `Image` controls that mark where each bet can be clicked, and `shpApuesta`, circle `Shape` controls that are the chips. `Grilla_MouseMove` moves a yellow marker (`shpApostador`) over the hot spot under the pointer and calls `MostrarNombreJugada` and `MostrarPaga` for the status line. `Grilla_MouseDown` passes the index and the mouse button to `Apostar`: the constants `Mas = 1` and `Menos = 2` are chosen to coincide with Visual Basic's values for the left and right buttons. The number of chips on a bet is not kept in a variable: it is stored as text in the `Tag` property of its shape, and the shape is centred on the hot spot and made visible when the first chip is placed.

### Bets and payouts

`Actualizar` recomputes everything after each click. For each number from 0 to 36 it has a hand-written block that adds up what would be collected if that number came out: the chips on every bet that covers the number, each multiplied by what that kind of bet returns, stake included.

| Bet | Numbers covered | Returns per chip |
|---|---|---|
| Pleno | 1 | 36 |
| Semipleno | 2 | 18 |
| Calle | 3 | 12 |
| Cuadro | 4 | 9 |
| Línea | 6 | 6 |
| Docena, columna | 12 | 3 |
| Menores/mayores, rojo/negro, pares/impares | 18 | 2 |
| Two dozens or two columns "a caballo" | 24 | 1.5 |

`CalcularGanancia` subtracts the total number of chips staked, stores the net result in `Ganancias(n)` and counts the number as winner, loser, neutral or non-loser. The panel then shows those counts, the winning percentage (winners × 100 / 37) and the largest and smallest values in `Ganancias`. Zero only pays the bets that include it (straight up, the splits and streets with 1, 2 and 3, and the 0-1-2-3 corner); the even-money bets simply lose on zero.

The "Detalles" view uses the same array: it draws a circle over each number directly on the picture box, yellow for a winner, white for neutral and red for a loser, and prints the chips won or lost inside it.

### The spin

`cmdTirar_Click` calls `Randomize Timer` and picks the number with `Int((36 * Rnd))` before anything moves. It writes the number into a label in the centre of the wheel, in that number's colour, and covers it with an MCIWnd video control that plays `ruleta.tir`. The code then waits in an empty `Do ... Loop` until the video's position reaches its end, hides the control to reveal the number, updates the positive/negative counters and the balance from `Ganancias`, saves the layout for *Repetir* (`SalvarJugada`) and clears the table (`NuevaJugada`).

Two slips are visible in this routine. `Int(36 * Rnd)` yields 0 to 35, so 36 can never come out. And a negative balance is displayed as `-- 3`, a text whose numeric value is 0, so the next spin adds to zero instead of to the real balance; in the animation above the balance reads -3, then -6, then -6 again after three losing spins of 3, 6 and 6 chips.

### The chance book and the GENERAR project

`chance.dat` is a random-access file of 1,323 records of 89 bytes (type `T_DatosChance`): the number of winning, losing and neutral numbers, a 9-character description of the combination and the net result for each of the 37 numbers. The description has three characters for the dozens and three for the columns (`X` or `.`), then `<`, `>` or `.` for low/high, `R`, `N` or `.` for red/black and `I`, `P` or `.` for odd/even.

The file is not edited by hand. [`GENERAR.FRM`](GENERAR.FRM) is a second, tiny Visual Basic project whose single button writes it: five nested loops enumerate 7 choices of dozens (none, one, or two of the three) × 7 of columns × 3 × 3 × 3 = 1,323 combinations, and `Ganancia` works out the result of each one for every number with one chip per bet. Its table of the numbers' properties was typed by hand, and the colours of 34 and 35 are exchanged in it compared with the table in `frmRuleta.frm`.

In the main program the book is a ListView from `COMCTL32.OCX`. Full-row selection is switched on by sending the control `LVM_SETEXTENDEDLISTVIEWSTYLE` through the Windows API. Clicking a column header sorts by that column, as text. Clicking a row decodes the 9-character description, which travels in the list item's `Tag`, and calls `Apostar` for each part. The dozens and the even-money bets are placed; the columns are decoded but never placed, so for combinations that include columns the table shows fewer chips than the row describes.

### The doubling system

All of it is arithmetic on the five inputs. For play number *n* the stake is 2^(n-1) × cost × possibilities covered; the money needed is the sum of the stakes up to *n*; the profit is 2^(n-1) × cost × units paid, minus the stake and what was lost before. The "winning percentage in *n* plays" adds up the binomial probabilities of 1 to *n* hits (`Binomial`, `Factorial`). `AveriguarMaxJugada` finds how many plays fit in the maximum investment; with no maximum the screen stops at 30. Overflows are caught with `On Error` and reported as "Cálculo demasiado grande!!".

### Registration

An unregistered copy shows a random identification number. The key is `Int(ID * 2 / 3 + 1500)`; a matching pair is saved in `pd.dat`, and `chkRegistrada` in `MODULO.BAS` repeats the check at every start. The only differences in a registered copy are the window title and the missing registration screen. The 30-day trial mentioned on that screen is not enforced anywhere in the code.

### Other files

| File | What it is, as far as the source shows |
|---|---|
| `chance.dat` | The chance-book data described above. |
| `RULETA.TIR` | The spinning-wheel video. Despite the extension it is an AVI file: 104×104 pixels, 21 frames at 15 frames per second, Cinepak video with an 11 kHz sound track. |
| `RULETA.PAE` | The project file of the video editor used to build that AVI ("Personal AVI Editor"). It lists the six frames `GIRA1.BMP` to `GIRA6.BMP` in playing order and `MNB.WAV` as the sound. |
| `Pd98.vbp`, `GENERAR.VBP` | Project files. |
| `*.GIF`, `*.BMP`, `*.ICO`, `*.JPG`, `FONDO.PSD` | The original artwork that was loaded into the forms: the table, the main-menu background, button pictures, cartoons, the About-box background and the arrow icons. |
| `MNB.WAV` | The sound used in the wheel video. The background music the main menu plays, `MUSICA.MID`, is not included. |
| `LEAME.DOC`, `NOTA!!.TXT` | The user documentation (a Word document: introduction, installation, requirements, a note from the authors) and a note saying that the Visual Basic 5 run-time files are required. |

## Running it today

The executable is a 32-bit Windows program and still runs on Windows 11, but not by itself. It needs the Visual Basic 5 run-time library `MSVBVM50.DLL` and the three ActiveX controls, which Windows no longer includes. For the screenshots these four files were taken from the program's original installation package and placed in the program's folder, and the controls were declared in a side-by-side manifest, `PD98.exe.manifest`, so that nothing had to be installed or registered:

```xml
<assembly xmlns="urn:schemas-microsoft-com:asm.v1" manifestVersion="1.0">
  <assemblyIdentity name="BalMar.PD98" version="1.0.0.0" type="win32" processorArchitecture="x86"/>
  <file name="MCI32.OCX">
    <comClass clsid="{C1A8AF25-1257-101B-8FB0-0020AF039CA3}" tlbid="{C1A8AF28-1257-101B-8FB0-0020AF039CA3}" threadingModel="Apartment"/>
    <typelib tlbid="{C1A8AF28-1257-101B-8FB0-0020AF039CA3}" version="1.1" helpdir="" flags="control,hasdiskimage"/>
  </file>
  <file name="MCIWNDX.OCX">
    <comClass clsid="{288F1523-FAC4-11CE-B16F-00AA0060D93D}" tlbid="{288F1520-FAC4-11CE-B16F-00AA0060D93D}" threadingModel="Apartment"/>
    <typelib tlbid="{288F1520-FAC4-11CE-B16F-00AA0060D93D}" version="1.0" helpdir="" flags="control,hasdiskimage"/>
  </file>
  <file name="COMCTL32.OCX">
    <comClass clsid="{58DA8D8A-9D6A-101B-AFC0-4210102A8DA7}" tlbid="{6B7E6392-850A-101B-AFC0-4210102A8DA7}" threadingModel="Apartment"/>
    <typelib tlbid="{6B7E6392-850A-101B-AFC0-4210102A8DA7}" version="1.1" helpdir="" flags="control,hasdiskimage"/>
  </file>
</assembly>
```

(The manifest actually used also carried `progid`, `description` and `miscStatusContent` attributes on each `comClass`.) Without the controls the program stops at start with "Run-time error '339': Component 'MCI32.OCX' not correctly registered: file is missing or invalid". The data files `chance.dat`, `RULETA.TIR` and `musica.mid` must be in the current folder.

What was seen on Windows 11:

- The roulette, the chance book, the help screens and the About box work.
- In the doubling system, pressing Enter in an input field ends the program with "Run-time error '70': Permission denied". Every Enter there calls Visual Basic's `SendKeys "{Tab}"` to move to the next field, and that call failed in this environment, so the results of the doubling system could not be captured. The calculation itself is described above from the source.
- The program was captured off-screen, on a separate hidden desktop. Two things that are drawn straight to the screen therefore do not appear in the screenshots: the wheel video (the program waits in a busy loop while it plays, so the animation above jumps from the bet to the result) and the coloured circles of the "Detalles" view, of which only the legend panel is visible.

To open or rebuild the project you need Visual Basic 5.0 with the three controls installed; `Pd98.vbp` is the main project and `GENERAR.VBP` the generator. Rebuilding has not been tested.

## About this copy

The source files are the originals, with one change: the four forms that contain accented Spanish text (`frmAcerca.frm`, `frmDoblaje.frm`, `frmRegistrar.frm`, `frmRuleta.frm`) were re-encoded from Windows-1252 to UTF-8 so the accents display correctly on GitHub. Convert them back to Windows-1252 before opening the project in Visual Basic 5. The executable, the editor's window-position files, an editor error log, the installer's file list and the background music file are not included.

The screenshots were captured from the original 1998 executable on Windows 11. The main windows open maximized on a black or grey background; the images are cropped to the 640×480 area the forms were designed for, and the small splash and About windows are shown at their own size. The About box shows the authors' 1998 street address, telephone number and e-mail addresses; those lines have been blanked in the screenshot. The chips on the table and the values typed into the doubling screen are sample input made for the recording.
