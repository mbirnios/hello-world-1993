# 14 Pit Stop Traga Monedas (1993)

A slot machine ("tragamonedas") for one player, written in QuickBASIC for MS-DOS. You start with 10,000, type a bet, pull the lever with the space bar and watch three reels stop one by one. Reaching 1,000,000 puts your name in the Top 3 file.

![A few spins of 14 Pit Stop](screenshots/14pit.gif)

| | |
|---|---|
| **Year** | 1993 (the instructions screen is dated 30/10/93; source and executable carry the same date) |
| **Platform** | MS-DOS, EGA 640×350 in 16 colors (`SCREEN 9`), or Hercules monochrome (`SCREEN 3`) |
| **Language** | Microsoft QuickBASIC |
| **Interface language** | Spanish |
| **Credited author** | "MNB Sistemas - Mariano Nicolas Birnios" (instructions screen) |
| **Status** | Complete. The Top 3 screen and the "you lose" screen were read in the source but not reached in the captured session. |

## How to play

1. Type your name (up to 8 letters), the monitor type (`C` for color, `BN` for monochrome) and whether you want sound (`S`/`N`). Each answer ends with Enter.
2. Press the space bar to play, `F1` for the instructions, or `Esc` to quit.
3. Type a bet (digits, Backspace to correct) and press Enter. The bet must be at least 1 and no more than your money. The machine comments on small bets.
4. Press the space bar to pull the lever. The reels show a striped "spinning" pattern and stop left to right.
5. Winning combinations multiply the bet, as printed on the machine itself:

| Combination | Pays |
|---|---|
| One orange on the left reel or on the right reel | ×2 |
| Two oranges side by side | ×3 |
| Three oranges | ×8 |
| Lemons on the left and right reels | ×10 |
| Three apples / diamonds / peace signs / female signs | ×15 / ×20 / ×25 / ×30 |
| Three six-pointed stars | ×50 |
| Three sets of rings | ×100 |

6. Pressing `Esc` instead of the space bar goes back to the name prompt and starts over with 10,000.
7. With no money left, a "YOU LOSE" screen with an animated face appears (press `X` to continue). With 1,000,000 or more, the Top 3 table is shown and saved.

| Start-up questions | The machine | After a spin |
|---|---|---|
| ![Start-up questions](screenshots/setup.png) | ![The machine waiting for a bet](screenshots/machine.png) | ![Reels stopped](screenshots/spin.png) |

## How it's built

Everything is in one 604-line file, [`14PIT.BAS`](14PIT.BAS). [`TOP3.DAT`](TOP3.DAT) is the high-score file as it was found with the program.

| Routine | What it does |
|---|---|
| `Inputs`, `Inputs2` | Start-up questions (first run and later runs). |
| `Pantalla` | Draws the whole cabinet: outline, lever, the "MNB Sistemas" logo and the pay table, using `DRAW` strings, `LINE` and the two routines below. |
| `Signos` | Draws one symbol (orange, lemon, apple, diamond, peace sign, female sign, star, rings) at a given position with `CIRCLE`, `PAINT` and `DRAW`. The same routine draws the pay table and the reels. |
| `Gnum` | Draws a number in large seven-segment-style digits, one `DRAW` string per digit. Used for the money, the high score and the multipliers. |
| `PltInput` | Reads the bet key by key with `INKEY$`, accepting only digits, Backspace and Enter. |
| `SortNums` | Picks three random numbers from 1 to 35, maps them to symbols (oranges take 14 of the 35 values, so they come up most often), animates the reels, and applies the pay table. |
| `Rayado` | The striped pattern shown while a reel is spinning. |
| `Mus` | Seven prize jingles made of `SOUND` sweeps, one per prize level. |
| `TopTen`, `SelRec` | Read `TOP3.DAT`, insert the new score among the three stored ones, show and save the table. |
| `playerlostgame` | The losing screen: block-letter "YOU LOSE" and a face with animated hands, drawn in text mode. |
| `Reglamento` | The instructions page. |
| `Cx` | Prints a string in one of six preset colors. |

Things worth noticing in the code:

- **Monochrome support through a palette table.** Every color goes through the `Paleta()` array, which is loaded from one of two `DATA` lines: the real colors 1 to 15, or all 7s for Hercules.
- **The reel timing is done with sound.** The spin loop runs 60 steps, each playing a short `SOUND` and a silent `SOUND 32767`; reels stop at steps 20, 40 and 60. Because `SOUND` waits on the timer, the spin lasts the same on any machine.
- **The sound question is asked but not used.** `Sonido$` is stored and never tested, so the machine always makes sound.
- **High-score file layout.** `TOP3.DAT` is opened as a random-access file with 15-byte records: records 1 to 3 hold the names and records 4 to 6 the scores. The largest score is also shown on the machine as "High Score".
- **A typo in the ranking.** One comparison in `SelRec` reads `Plata& > Plt3` instead of `Plt3&`, so it compares against an unrelated, never-assigned variable.
- **No return path.** `PlayTraga`, `Inputs2`, `playerlostgame` and `TopTen` call each other instead of returning, so each new game nests one level deeper.

## Running it today

The source loads and runs in QuickBASIC 4.5 under [DOSBox-X](https://dosbox-x.com/) (QBasic should also work; I did not test either, the captures here come from the original 1993 executable). Keep `TOP3.DAT` in the current directory; the manual notes that the Top 3 cannot be saved on a write-protected disk. The animation above was recorded at DOSBox-X's 3000 cycles.

## About this copy

The original source was saved in QuickBASIC's binary format. It was converted to plain text for this archive, and its character encoding changed from DOS code page 437 to UTF-8 so the accented letters and block characters display correctly on GitHub. Nothing else was altered.
