# MeMo Plus Eagle Test (1993)

A memory (pairs) game for two players, written in QuickBASIC for MS-DOS. Forty face-down tiles hide twenty pairs of small drawings; players take turns flipping two tiles and keep the pairs they find.

![Start-up, title and a few turns of MeMo Plus Eagle Test](screenshots/mpet.gif)

| | |
|---|---|
| **Year** | 1993 (the manual page is dated 27/11/93 and carries a 1993 copyright line; source and executable have the same date) |
| **Platform** | MS-DOS, VGA 320×200 in 256 colors (`SCREEN 13`) |
| **Language** | Microsoft QuickBASIC |
| **Interface language** | Spanish |
| **Credited author** | "M. N. B. Sistemas Computarizados - Mariano Nicolás Birnios" (manual page) |
| **Status** | Runs and plays. The end-of-game celebration was read in the source but not reached in the captured session (see the note under "How it's built"). |

## How to play

1. Type the two players' names (up to 8 characters each) and the monitor type (`C` for color, `BN` for black and white), each followed by Enter.
2. Press the space bar to play, `F1` to read the manual first, or `Esc` to quit.
3. Press a key at the title screen. The board of 8 × 5 tiles appears.
4. Move the cursor frame with the arrow keys and press Enter to flip a tile. Flip a second one.
5. If the two drawings match, both tiles are removed, the player scores a point and plays again. If not, they are turned face down and the turn passes.
6. The player whose turn it is has their name and score shown in red at the bottom.
7. `Esc` quits at any time. When every tile is gone, the player with more points is announced as the winner.

| Title | A pair found | A tile flipped |
|---|---|---|
| ![Title screen](screenshots/title.png) | ![Board after the first pair](screenshots/board.png) | ![One tile face up](screenshots/card.png) |

## How it's built

The game is a single 617-line file, [`MPET.BAS`](MPET.BAS).

| Routine | What it does |
|---|---|
| `Inputs`, `Inputs2` | Start-up questions (first run, and again after a finished game). |
| `Sorteo` | Shuffles the tiles: fills `P(1..40)` with the numbers 1 to 40 in random order, redrawing any number already used. |
| `Present` | Title screen. Every letter of "MEMO PLUS EAGLE TEST" is an outline traced with a `DRAW` string, each in a different color. |
| `Scr`, `Ficha`, `FichaNeg` | Draw the board, one face-down tile (a grey box with three concentric circles) and an empty slot. |
| `Cursor` | The main loop: moves the selection frame, handles Enter, keeps the scores and switches players. |
| `DarVuelta` | Turns a tile face up: maps the tile's number to a picture name and decides whether it matches the previous one. |
| `Signos` | Draws the picture for a given name with `CIRCLE`, `PAINT`, `LINE` and `DRAW`. |
| `Festejos` | End of game: prints the winner's name at random positions and colors on the text screen while playing `SOUND` sweeps. |
| `Reglamento` | Two-page manual: a credits page with a block-character "MNB" logo, then the rules. |

Things worth noticing in the code:

- **How pairs are encoded.** Numbers `n` and `n + 20` are the same picture. When the first tile of a turn is flipped, `DarVuelta` remembers `Pixel + 20` and `Pixel - 20`; the second tile is a match if it equals either.
- **Twenty hand-drawn pictures.** `Signos` draws one picture per name. The names used in the source are `Naranja`, `Limon`, `Manzana`, `Cristal`, `Olimpic`, `Mate`, `Israel`, `Pipa`, `Computer`, `Caracol`, `TalBlanco`, `Elic`, `Click`, `Wall` (an octagon with the letters S-T-O-P), `Mnb` (the author's logo), `Beisbol`, `Diablo`, `x1`, `x2` and `x3`. The orange, apple, diamond, rings and star are close relatives of the symbols in the author's slot machine game from a month earlier.
- **Black-and-white mode through a lookup table.** Colors go through the `Pl()` array. In color mode it is the identity (with a few entries redirected); in `BN` mode every entry is grey, with a handful set to black or white so the pictures stay readable.
- **End-of-game detection by checksum.** Removed tiles are set to zero in `P()`. The loop adds up the indexes of all removed tiles and ends the game when the sum is 820, which is 1 + 2 + ... + 40.
- **Ties go to player two.** The winner is chosen with `IF Score(1) > Score(2) THEN ... ELSE ...`.
- **Delays are busy loops** (`FOR u = 1 TO 3000`), so how long a non-matching pair stays visible depends on the speed of the machine.
- **A loose end in `Festejos`.** After the celebration it calls `Inputs2` to ask for names again, and when that returns execution runs straight into the `Nam:` subroutine, which ends in `RETURN`. I did not play a full game to see what the compiled program does at that point.

## Running it today

The source loads and runs in QuickBASIC 4.5 under [DOSBox-X](https://dosbox-x.com/) (I did not test this; the captures here come from the original 1993 executable). It needs a VGA display for `SCREEN 13`. The animation above was recorded at DOSBox-X's 3000 cycles.

## About this copy

The original source was saved in QuickBASIC's binary format. It was converted to plain text for this archive, and its character encoding changed from DOS code page 437 to UTF-8 so the accented letters and box-drawing characters display correctly on GitHub. Nothing else was altered.
