# MASTER Black Jack 1.0 (1993)

A text-mode blackjack game for one player against the computer, written in QuickBASIC for MS-DOS. You start with 10,000 dollars, bet on each hand, and try to reach 100,000 to enter the "Top 3" table; reaching zero ends the game.

![A few hands of MASTER Black Jack](screenshots/mbj.gif)

| | |
|---|---|
| **Year** | 1993 (manual dated 19/10/93; executable dated 30 October 1993) |
| **Platform** | MS-DOS, text mode: 40 columns in colour, or 80 columns for monochrome monitors |
| **Language** | Microsoft QuickBASIC |
| **Interface language** | Spanish |
| **Credited author** | "MNB Sistemas - Mariano Nicolas Birnios" (as shown in the manual screen) |
| **Status** | Runs. Recorded: setup screen, manual, and several hands. Not reached in the recording: insurance, doubling, splitting, the end-of-game screens and the Top 3 table (described below from the source only). |

## How to play

1. Type your name (up to 8 letters), answer `C` (colour) or `BN` (black and white) for the monitor, and `S`/`N` for sound.
2. On the setup screen: `F1` shows the manual ([`MANUAL.RGL`](MANUAL.RGL)), `F2` saves the monitor/sound configuration to `BLK21.CFG` so it is not asked again, `F3` discards the saved configuration, `Space` starts the game, `Esc` quits.
3. Type your bet (minimum 10) and press Enter. The pot is twice the bet. The dealer gets one card face up and one face down; you get two cards.
4. `Enter` asks for another card, `Space` stands. When you stand, the dealer draws and the totals are compared. A box announces `USTED GANA` (you win), `YO GANO` (I win) or `EMPATE` (tie); press any key for the next hand.
5. Optional moves appear on screen when available:
   - `F1` *Asegura* (insurance): offered when the dealer's face-up card is an ace; you take back up to half of your bet.
   - `F2` *Duplica* (double): offered when your first two cards add up to 10 or 11; the bet is doubled and you receive exactly one more card.
   - `F3` *Se Abre* (split): offered when your first two cards have the same rank; the bet is doubled and the two hands are played one after the other. A small box at the lower right shows the total of the hand that is not being played.
6. `Esc` during a hand returns to the name/setup screen.

Aces count 1 or 11 (the screen shows both totals, e.g. `4 o 14`), face cards count 10.

| Setup | A hand in progress | Dealer wins | Blackjack |
|---|---|---|---|
| ![Setup screen](screenshots/setup.png) | ![Hand in progress with the F2 option](screenshots/hand.png) | ![Dealer wins](screenshots/dealer-wins.png) | ![Player wins with 21](screenshots/blackjack.png) |

## How it's built

Everything is in one file, [`MBJ.BAS`](MBJ.BAS) (987 lines), plus the manual text [`MANUAL.RGL`](MANUAL.RGL), which the program reads and pages on screen.

| Routine | What it does |
|---|---|
| Main module | Reads `BLK21.CFG`, asks for the player data, and loads four small tables from `DATA` lines: colour palette, card columns and message-box position, each in a colour and a monochrome variant. |
| `NomInput`, `NomInput2` | Name/monitor/sound prompts and the F1/F2/F3 setup menu (`NomInput2` is the short version used when a configuration is saved). |
| `PlayBlk` | The whole hand: bet, deal, the key loop (Enter / Space / F1 / F2 / F3 / Esc), and the split-hand logic. |
| `DefCar` | Draws a random card (rank 1-13, suit 1-4) and adds its value to a total; an ace sets a "soft" bonus of 10. |
| `Verificador` | Makes sure a newly drawn card is not already on the table. There is no deck array: every card in play is a separate pair of variables, and this routine receives all of them (38 parameters) and compares one by one. If the card repeats, the caller draws again. |
| `DrawCarta` | Draws a card with block characters and the CP437 suit symbols (`CHR$(3)`-`CHR$(6)`), in a 5-column version for the 40-column colour screen and a 7-column version for monochrome. |
| `ComputerCars`, `CompPlanta` | The dealer's turn and the comparison of totals. The dealer always draws at 15 or less, may also draw depending on how its total compares with the player's total minus one card, and stands on 19, 20 or 21. |
| `HumanoWin`, `ComputerWin`, `EmpateWin` | Result boxes (blinking text) and the payout. |
| `playerlostgame`, `playerwingame` | End screens: an animated "YOU LOSE" face when the money runs out, and a "YOU WIN" screen with cycling colours at 100,000. |
| `TopTen`, `SelRec` | The Top 3 table, kept in `TOP3.DAT` as a random-access file (three names and three `LONG` scores). |
| `Reglamento` | Pages `MANUAL.RGL` on screen in three parts. |

Things worth noticing:

- **Two screen layouts.** In colour mode the table is drawn with `WIDTH 40` (large characters); between hands the program switches back to `WIDTH 80` for the bet prompt.
- **State in strings.** Flags such as `Asegura$`, `Duplica$` and `SeAbre$` hold `"True"`/`"False"` text rather than numbers.
- **Configuration file trick.** `BLK21.CFG` is a random-access file with 8-byte records; record 3 holds the word `True` when a configuration has been saved.

## Running it today

The source loads in QuickBASIC 4.5 under [DOSBox-X](https://dosbox-x.com/) and needs `MANUAL.RGL` in the same directory (in its original DOS encoding, see below). `BLK21.CFG` and `TOP3.DAT` are created by the program when missing.

## About this copy

The original source was saved in QuickBASIC's binary format. It was converted to plain text for this archive, and its character encoding (and that of `MANUAL.RGL`) changed from DOS code page 437 to UTF-8 so the accented letters and box-drawing characters display correctly on GitHub. To use `MANUAL.RGL` with the program under DOS, convert it back to code page 437. Nothing else was altered.
