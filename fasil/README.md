# FaSil Battle (1994)

Battleship ("batalla naval") for two players sharing one keyboard, written in QuickBASIC for MS-DOS. Each player hides a fleet on an 18 × 18 grid, then they take turns calling coordinates until one fleet is completely sunk. The loser, the game announces, has to set the table.

![A complete game of FaSil Battle](screenshots/fasil.gif)

*The animation is sped up and plays a short, scripted game: one player hits with every shot.*

| | |
|---|---|
| **Year** | 1994 (source and executable dated 17 August 1994; no date appears on screen) |
| **Platform** | MS-DOS, VGA 320×200 in 256 colors (`SCREEN 13`) |
| **Language** | Microsoft QuickBASIC |
| **Interface language** | Spanish (Argentine "vos" forms) |
| **Credited author** | None on screen or in the source. The title screen only carries a dedication, "Dedicado muy especialmente a Fabián y Silvia Birnios". The author's later EasyFile documentation lists "FaSil Battle" among the programs of MNB Sistemas (Mariano Nicolás Birnios). |
| **Status** | Complete; a full game was played through to the winner's screen. The `F1` help advertised while placing ships is not implemented. |

## How to play

1. The title screen scrolls the dedication and, if nobody presses a key, starts complaining and finally counts down to a "self-destruct". Press any key to go on.
2. Enter each player's name (up to 15 characters), sex (`M`/`F`) and age, then the number of squares each fleet will occupy (10 to 30).
3. **Placing the fleet.** Player one places ships on the red grid while the other looks away, then player two does the same on the blue grid.
   - Arrow keys move the cursor; Enter marks the square for the current ship.
   - `<` and `>` (or `,` and `.`) change the current ship number, 1 to 9.
   - After a ship's first square, each new square must touch one that already belongs to that ship; otherwise the game beeps.
   - Enter on a square that is already marked removes it.
   - The counter shows how many squares are left ("Quedan"). When it reaches zero the ships are hidden.
4. **The battle.** Players alternate. Type a coordinate as a column letter (`A` to `R`) and a row symbol, in either order, and press Enter. The rows are labelled `0` to `9` and then `.` `-` `[` `]` `;` `=` `*` `+`.
5. The answer is "AGUA..." (miss, marked `A`), "¡ Lo toqué !" (hit, marked `T`) or "¡¡¡ HUNDIDO !!!" (sunk, the whole ship turns to `H`). Each player's count of hits ("Aciertos") is shown next to their name.
6. When every ship of one player is sunk, the winner's name is splashed all over the screen and the result is announced. Then press `Esc` to quit or any other key to play again.

| Title | Placing the fleet | The battle | The verdict |
|---|---|---|---|
| ![Title screen with the scrolling dedication](screenshots/title.png) | ![Player one placing ships](screenshots/placing.png) | ![Mid-game: hits, sunk ships and misses](screenshots/battle.png) | ![Winner's screen](screenshots/win.png) |

## How it's built

One 833-line file, [`FASIL.BAS`](FASIL.BAS). The data lives in a few shared arrays: `Barco(player, 1..324)` holds each square's screen position, state and owning ship; `Hun(player, ship, n)` lists the squares of each ship; `Sele` and `Aciertos` count placed squares and hits.

| Routine | What it does |
|---|---|
| Main module | Sets up the two grids (screen coordinates of all 324 squares each) and loops: `CargarDatos`, `Pantalla`, `Jugar`. |
| `CargarDatos` | Title screen and the questions. Draws the two faces and the "FaSil BATTLE" lettering with long `DRAW` strings, scrolls the dedication as a marquee, and shows the impatient messages at fixed loop counts. |
| `Intro` | General-purpose input field (see below). |
| `Pantalla` | Draws both grids, one small bevelled square at a time, and the row and column labels. |
| `PonerBarcos` | Fleet placement for both players: cursor movement, ship selection, redraw when a player finishes. |
| `SelPixel` | Marks or unmarks one square, enforcing the "must touch the same ship" rule. |
| `PrintPix` | Restores a square after the cursor leaves it. |
| `Jugar` | The turn loop: asks for a coordinate, calls `Coordenada`, checks for a winner. |
| `Coordenada` | Converts the two typed characters to a square number and updates its state. |
| `ChkHun` | After a hit, checks whether every square of that ship has been hit and, if so, marks them all as sunk. |
| `DoCoor` | Prints the result of a shot and its mark on the grid, with a different `SOUND` for miss, hit and sunk. |
| `ChkWin` | Decides whether either fleet is completely sunk. |
| `Fes` | The winner's celebration and the play-again screen (a second version of the title with different jokes). |
| `PrintScore` | The "Aciertos" lines. |
| `VerBar` | A leftover debugging routine that lists a fleet; nothing calls it. |

Things worth noticing in the code:

- **A table-driven input routine.** `Intro` receives its layout as a packed string such as `"34--34--0801"` (text color, background, input color, input background, row, column, with `--` meaning "leave as is") and its allowed characters as a second string such as `"++++"` (uppercase, lowercase, symbols, digits) or a literal list. It handles Backspace, length limits and the cursor itself, reading keys with `INPUT$(1)`. The author's later Turbo Pascal programs have a unit built on the same idea.
- **The lowercase list is missing a letter.** The alphabet used for names is `"abcdefghijklmnoprstuvwxyz "`, without `q`.
- **Odd row labels.** With 18 rows and single-character coordinates, the rows after `9` are named with punctuation keys.
- **Ships are free-form.** A ship is any set of connected squares with the same number, so players agree on fleet shapes themselves; the program only fixes the total number of squares.
- **Questions that are not used.** Sex and age are asked and stored in shared variables, but nothing reads them afterwards. A `Frase` routine is declared at the top and never defined.
- **"Ayuda F1" is only a label.** The placement screen shows it, but the key loop in `PonerBarcos` has no case for `F1`.
- **Delays are busy loops** (`FOR i& = 1 TO 15000`, `FOR x! = 1 TO 50000&`), so the marquee speed and the pause after each shot depend on the speed of the machine.
- **The title and play-again screens are duplicated code**: the same `DRAW` strings appear in `CargarDatos` and in `Fes`.

## Running it today

The source loads and runs in QuickBASIC 4.5 under [DOSBox-X](https://dosbox-x.com/) (I did not test this; the captures here come from the original 1994 executable). It needs a VGA display for `SCREEN 13`.

Speed matters: at DOSBox-X's 3000 cycles the placement screen was too slow to keep up with typing, so the session above was recorded at 10000 cycles, with the PC speaker switched off.

## About this copy

The original source was saved in QuickBASIC's binary format. It was converted to plain text for this archive, and its character encoding changed from DOS code page 437 to UTF-8 so the accented letters display correctly on GitHub. Nothing else was altered.
