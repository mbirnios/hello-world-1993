# Generala (1994)

Generala, the Latin American five-dice game, for two players sharing one keyboard. Written in QuickBASIC for MS-DOS. The computer plays the part of the dice cup and the score sheet: it rolls, re-rolls the dice you pick, and keeps both players' columns, while the players work out and type in their own scores.

![Two turns of Generala](screenshots/generala.gif)

| | |
|---|---|
| **Year** | 1994 (copyright screen says 1994; executable dated 30 December 1994) |
| **Platform** | MS-DOS, colour text mode (40 columns on a colour adapter, 80 on monochrome) |
| **Language** | Microsoft QuickBASIC |
| **Interface language** | Spanish |
| **Credited author** | Baltazar Birnios and Mariano Birnios ("Bal - Mar Software") |
| **Status** | Complete. The title screen needs a data file that is not in this folder (see below). |

## How to play

1. Press any key at the title screen.
2. Type a name of up to three letters for each player, then answer `S` or `N` to *"Querés jugar con Culo?"* (an optional house rule, explained below).
3. On your turn press **Enter** to roll the five dice, labelled A to E.
4. Press **A**-**E** to mark the dice you want to throw again (press the letter again to unmark it) and **Enter** to re-roll them. You get three throws per turn.
5. After the third throw, or earlier with the **space bar**, the score sheet opens. Move with the up/down arrows to a row (`1`-`6`, `E` escalera, `F` full, `P` poker, `G` generala, `DG` doble generala), press **space**, type the points and press **Enter**. The game asks *"Anotó bien?"*: `S` to continue, `N` to correct.
6. The turn passes to the other player. When both columns are full the winner is announced with a screen of coloured sparks and a tune that speeds up each time it repeats.

Other keys: **F1** shows four pages of rules, **.** (full stop) quits from the dice table, **Esc** quits from the score sheet.

The program does not check the scores: as with a paper sheet, the players are trusted to write the right number. The only hand it recognises by itself is five equal dice on the first throw (a "served" generala), which ends the game on the spot.

*Culo* option: on the third throw, if exactly one die is being changed, the player may choose to count the face underneath the die instead of the one on top (7 minus the number shown).

| Title | Player names | Dice table | Score sheet |
|---|---|---|---|
| ![Title screen](screenshots/title.png) | ![Entering the player names](screenshots/players.png) | ![Dice after a re-roll](screenshots/dice.png) | ![Writing a score](screenshots/scoring.png) |

## How it's built

Everything is in one file, [`GENERALA.BAS`](GENERALA.BAS) (about 790 lines), organised in `SUB`s:

| Routine | What it does |
|---|---|
| main module | Detects colour or monochrome, asks for the names and the *Culo* option, draws the table and hands control to `Cursor`. |
| `Present` | Title screen: loads a saved text screen with `BLOAD "screen.bsv"` and plays a tune with `PLAY`. |
| `Cursor` | Main input loop for a turn: reads the keys, toggles the dice to change, calls the roll, help and scoring routines. |
| `Tirada` / `CambiarDados` / `Rand` | First throw of all five dice, re-roll of the marked ones, and the roll itself: each die cycles quickly through the numbers with a rattling `SOUND` before settling on `INT(RND * 6) + 1`. |
| `DoCulo` | Applies the *Culo* rule by replacing a die with `7 - d`. |
| `Verif` | Recolours the letters A-E on the key legend to show which dice are marked. |
| `Anotar` | The score sheet: cursor movement, a small numeric input routine, running totals, and the end-of-game check. |
| `Tablero` | Draws the score columns and the key legend next to the dice. |
| `Ayuda` | Four pages of rules in 80-column mode, then redraws the table. |
| `Fes` | End-of-game celebration. |

Things worth noticing in the code:

- **Colour detection** is done by printing a block character in colour 3 and reading the attribute back with `SCREEN(1, 1, 3)`; the answer decides between `WIDTH 40` and `WIDTH 80`.
- **Scores are kept as strings** in two arrays indexed by screen row (`a$(3)`, `a$(5)`, ... `a$(23)`), so the same number is both the row where a score is printed and its slot in the array. An empty string means "not written yet", which is how the game knows when both sheets are full.
- **The served-generala test** is written out as four `AND`ed comparisons. A second test a few lines above it uses the chained form `d(1) = d(2) = d(3) = d(4) = d(5)`, which in BASIC compares truth values rather than all five dice, so its "G E N E R A L A !!" banner does not fire reliably.
- The random generator is never seeded with `RANDOMIZE`, so the sequence of throws is the same on every run.

## Running it today

The source loads in QuickBASIC 4.5 under [DOSBox-X](https://dosbox-x.com/). The title screen file `SCREEN.BSV` (a 4 KB `BSAVE` dump of the text screen) is not part of this archive; without it, comment out the `BLOAD` line in `Present`.

## About this copy

The original source was saved in QuickBASIC's binary format. It was converted to plain text for this archive, and its character encoding changed from DOS code page 437 to UTF-8 so the box-drawing characters display correctly on GitHub. Nothing else was altered. The screenshots were captured from the original 1994 executable running in DOSBox-X.
