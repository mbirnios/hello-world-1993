DECLARE SUB Inputs2 (Nombre1$, Nombre2$)
DECLARE SUB Festejos (Name$)
DECLARE SUB FichaNeg (LD!, LA!)
DECLARE SUB DarVuelta (Pixel!)
DECLARE SUB Sorteo ()
DECLARE SUB Inputs (Nombre1$, Nombre2$, Mon$)
DECLARE SUB Reglamento ()
DECLARE SUB Present ()
DECLARE SUB Cursor ()
DECLARE SUB Scr ()
DECLARE SUB Ficha (LD!, LA!)
DECLARE SUB Signos (Fruta$, LocAba!, LocDer!)
RANDOMIZE TIMER
DIM SHARED Pl(255), Nombre1$, Nombre2$, Mon$, x, y, Num, P(40), LocAab, LocDer, Fruta$
DIM SHARED Coin$, VezPasada, PMas, PMenos, xAnt, yAnt, Player, Score(2)
Inputs Nombre1$, Nombre2$, Mon$
Sorteo
GOSUB SetCols
Present
Scr
Cursor
END

SetCols:
IF Mon$ = "C" THEN
FOR x = 0 TO 255
Pl(x) = x
NEXT
Pl(200) = 43
Pl(25) = 25
Pl(201) = 25
Pl(202) = Pl(25)
SCREEN 13
END IF
IF Mon$ = "BN" THEN
FOR x = 0 TO 255
Pl(x) = 7
NEXT
Pl(25) = 0
Pl(3) = 15
Pl(43) = 0
Pl(201) = 7
Pl(200) = 7
Pl(202) = 15
SCREEN 13
END IF
RETURN

DEFSNG A-Z
SUB Cursor
Null$ = CHR$(0)
Abajo$ = Null$ + CHR$(80)
Arriba$ = Null$ + CHR$(72)
Derecha$ = Null$ + CHR$(77)
Izquierda$ = Null$ + CHR$(75)
Player = 1
Num = 1
x = 0
y = 0
DO
DO
IF Player = 1 THEN
IF Mon$ = "C" THEN COLOR Pl(12)
LOCATE 23, 6: PRINT Nombre1$; STRING$(8 - LEN(Nombre1$) + 3, "."); Score(1)
IF Mon$ = "C" THEN COLOR 7
LOCATE 23, 20: PRINT Score(2); STRING$(8 - LEN(Nombre2$) + 3, "."); Nombre2$
END IF
IF Player = 2 THEN
IF Mon$ = "C" THEN COLOR Pl(12)
LOCATE 23, 20: PRINT Score(2); STRING$(8 - LEN(Nombre2$) + 3, "."); Nombre2$
IF Mon$ = "C" THEN COLOR 7
LOCATE 23, 6: PRINT Nombre1$; STRING$(8 - LEN(Nombre1$) + 3, "."); Score(1)
END IF
IF VezPasada = 2 THEN
IF Coin$ = "True" THEN
P(NumAnt) = Vacio
P(Num) = Vacio
Score(Player) = Score(Player) + 1
FOR u = 1 TO 3000
NEXT u
FichaNeg xAnt, yAnt
FichaNeg x, y
END IF
IF Coin$ <> "True" THEN
FOR u = 1 TO 3000
NEXT
Ficha xAnt, yAnt
Ficha x, y
END IF
Coin$ = "False"
VezPasada = 0
NumAnt = 1000
END IF
LINE (x, y)-(x + 39, y + 30), Pl(3), B
SumVacios = 0
FOR HJ = 1 TO 40
IF P(HJ) = Vacio THEN SumVacios = SumVacios + HJ
NEXT
IF SumVacios = 820 THEN
IF Score(1) > Score(2) THEN Name$ = Nombre1$ ELSE Name$ = Nombre2$
Festejos Name$
END IF
a$ = INKEY$
LOOP UNTIL a$ = Null$ + CHR$(80) OR a$ = Null$ + CHR$(77) OR a$ = Null$ + CHR$(72) OR a$ = Null$ + CHR$(75) OR a$ = CHR$(13) OR a$ = CHR$(27)
IF a$ = Abajo$ THEN
IF y + 30 <> 150 THEN
LINE (x, y)-(x + 39, y + 30), Pl(23), B
Num = Num + 8
y = y + 30
LINE (x, y)-(x + 39, y + 30), Pl(3), B
END IF
END IF
IF a$ = Arriba$ THEN
IF y <> 0 THEN
LINE (x, y)-(x + 39, y + 30), Pl(23), B
Num = Num - 8
y = y - 30
LINE (x, y)-(x + 39, y + 30), Pl(3), B
END IF
END IF
IF a$ = Derecha$ THEN
IF x + 39 <> 312 THEN
LINE (x, y)-(x + 39, y + 30), Pl(23), B
Num = Num + 1
x = x + 39
LINE (x, y)-(x + 39, y + 30), Pl(3), B
END IF
END IF
IF a$ = Izquierda$ THEN
IF x <> 0 THEN
LINE (x, y)-(x + 39, y + 30), Pl(23), B
Num = Num - 1
x = x - 39
LINE (x, y)-(x + 39, y + 30), Pl(3), B
END IF
END IF
IF a$ = CHR$(27) THEN END
IF a$ = CHR$(13) AND P(Num) <> Vacio AND Num <> NumAnt THEN
VezPasada = VezPasada + 1
IF VezPasada = 1 THEN
NumAnt = Num
xAnt = x
yAnt = y
ELSE
END IF
IF VezPasada = 1 THEN
END IF
DarVuelta P(Num)
IF Coin$ <> "True" AND VezPasada = 2 THEN
Player = Player + 1
IF Player = 3 THEN Player = 1
END IF
END IF
LOOP
END SUB

SUB DarVuelta (Pixel)
IF Pixel = 1 OR Pixel = 21 THEN Fruta$ = "Naranja"
IF Pixel = 2 OR Pixel = 22 THEN Fruta$ = "Limon"
IF Pixel = 3 OR Pixel = 23 THEN Fruta$ = "Manzana"
IF Pixel = 4 OR Pixel = 24 THEN Fruta$ = "Cristal"
IF Pixel = 5 OR Pixel = 25 THEN Fruta$ = "Olimpic"
IF Pixel = 6 OR Pixel = 26 THEN Fruta$ = "Mate"
IF Pixel = 7 OR Pixel = 27 THEN Fruta$ = "Israel"
IF Pixel = 8 OR Pixel = 28 THEN Fruta$ = "Pipa"
IF Pixel = 9 OR Pixel = 29 THEN Fruta$ = "Computer"
IF Pixel = 10 OR Pixel = 30 THEN Fruta$ = "Caracol"
IF Pixel = 11 OR Pixel = 31 THEN Fruta$ = "TalBlanco"
IF Pixel = 12 OR Pixel = 32 THEN Fruta$ = "Elic"
IF Pixel = 13 OR Pixel = 33 THEN Fruta$ = "Click"
IF Pixel = 14 OR Pixel = 34 THEN Fruta$ = "Wall"
IF Pixel = 15 OR Pixel = 35 THEN Fruta$ = "Mnb"
IF Pixel = 16 OR Pixel = 36 THEN Fruta$ = "Beisbol"
IF Pixel = 17 OR Pixel = 37 THEN Fruta$ = "Diablo"
IF Pixel = 18 OR Pixel = 38 THEN Fruta$ = "x1"
IF Pixel = 19 OR Pixel = 39 THEN Fruta$ = "x2"
IF Pixel = 20 OR Pixel = 40 THEN Fruta$ = "x3"
IF VezPasada = 1 THEN
PMas = Pixel + 20
PMenos = Pixel - 20
END IF
IF Pixel = PMas OR Pixel = PMenos THEN Coin$ = "True"
LINE (x + 1, y + 1)-(x + 38, y + 29), 0, BF
Signos Fruta$, x + 18, y + 18
END SUB

SUB Festejos (Name$)
CLS
SCREEN 0
WIDTH 80
SingleMus:FOR x = 1 TO 5: FOR x2 = 600 TO 800 STEP 30: SOUND x2, .3: GOSUB Nam: : NEXT: NEXT
LimonMus:FOR x = 1 TO 4: FOR x2 = 300 TO 500 STEP 10: SOUND x2, .3: GOSUB Nam: : NEXT: NEXT
SirCorta:FOR x = 1 TO 2: FOR x2 = 100 TO 1000 STEP 40: SOUND x2, .1: GOSUB Nam: : NEXT: NEXT
PlayMus:FOR x = 1 TO 4: FOR x2 = 1000 TO 2000 STEP 30: SOUND x2, .3: GOSUB Nam: : NEXT: NEXT: SOUND 32767, .3: SOUND 2000, 3
BestMus:FOR x = 1 TO 16: FOR x2 = 37 TO 200 STEP 30: SOUND x2, .3: GOSUB Nam: : NEXT: NEXT
Mus50:FOR x = 1 TO 2: FOR x2 = 3000 TO 5000 STEP 50: SOUND x2, .3: SOUND 32767, .3: GOSUB Nam: : NEXT: NEXT
Sirena:: FOR x = 1 TO 1: FOR x2 = 10000 TO 1000 STEP -100: SOUND x2, .3: SOUND 32767, .3: GOSUB Nam: : NEXT: FOR x3 = 1000 TO 10000 STEP 100: SOUND x3, .3: SOUND 32767, .3: GOSUB Nam: : NEXT: NEXT
Inputs2 Nombre1$, Nombre2$
Nam:
LOCATE RND * 22 + 1, RND * 71 + 1: COLOR RND * 14 + 1: PRINT Name$
RETURN
END SUB

SUB Ficha (LD, LA)
LINE (LD, LA)-(LD + 39, LA + 30), Pl(25), BF
LINE (LD, LA)-(LD + 39, LA + 30), Pl(23), B
FOR d = 5 TO 13 STEP 3
CIRCLE (LD + 20, LA + 15), d, Pl(22)
NEXT
END SUB

SUB FichaNeg (LD, LA)
LINE (LD + 1, LA + 1)-(LD + 37, LA + 28), 0, BF
END SUB

SUB Inputs (Nombre1$, Nombre2$, Mon$)
SCREEN 0
Start0:
CLS
LOCATE 5, 15: PRINT "Nombre Jugador 1 (8 Máximo) ?         .-"
LOCATE 5, 45: INPUT "", Nombre1$
Nombre1$ = UCASE$(Nombre1$)
IF Nombre1$ = "" OR LEN(Nombre1$) > 8 THEN GOTO Start0
Start:
LOCATE 8, 15: PRINT "Nombre Jugador 2 (8 máximo) ?         .-"
LOCATE 8, 45: INPUT "", Nombre2$
Nombre2$ = UCASE$(Nombre2$)
IF Nombre2$ = "" OR LEN(Nombre2$) > 8 THEN GOTO Start
Start2:
DO
LOCATE 11, 15: PRINT "Su monitor es Blanco y Negro o Color (BN/C) ?       "
LOCATE 11, 61: INPUT "", Mon$
Mon$ = UCASE$(Mon$)
LOOP UNTIL Mon$ = "BN" OR Mon$ = "C"
DO
Null$ = CHR$(0)
Preg$ = INKEY$
LOCATE 14, 15: PRINT "F1 Manual De Instrucciones"
LOCATE 15, 15: PRINT "ESC Salir de Memo Plus Eagle Test"
LOCATE 16, 15: PRINT "BARRA para Jugar"
SELECT CASE Preg$
CASE Null$ + CHR$(59)
Reglamento
GOTO Lista
CASE CHR$(27)
CLS : END
CASE CHR$(32)
GOTO Lista
CASE ELSE
END SELECT
LOOP
Lista:
END SUB

SUB Inputs2 (Nombre1$, Nombre2$)
COLOR 7, 0
S0:
CLS
LOCATE 5, 15: PRINT "Nombre Jugador 1 (8 Máximo) ?         .-"
LOCATE 5, 45: INPUT "", Nombre1$
Nombre1$ = UCASE$(Nombre1$)
IF Nombre1$ = "" OR LEN(Nombre1$) > 8 THEN GOTO S0
St:
LOCATE 8, 15: PRINT "Nombre Jugador 2 (8 máximo) ?         .-"
LOCATE 8, 45: INPUT "", Nombre2$
Nombre2$ = UCASE$(Nombre2$)
IF Nombre2$ = "" OR LEN(Nombre2$) > 8 THEN GOTO St
DO
Null$ = CHR$(0)
Preg$ = INKEY$
LOCATE 14, 15: PRINT "F1 Manual De Instrucciones"
LOCATE 15, 15: PRINT "ESC Salir de Memo Plus Eagle Test"
LOCATE 16, 15: PRINT "BARRA para Jugar"
SELECT CASE Preg$
CASE Null$ + CHR$(59)
Reglamento
GOTO Lsta
CASE CHR$(27)
CLS : END
CASE CHR$(32)
GOTO Lsta
CASE ELSE
END SELECT
LOOP
Lsta:
END SUB

SUB Present
PRESET Pl(12), (40, 40)
DRAW "d10l1d10r3u1r1u10r1u5r3d1r1d4r1d1r2u3l1u3r5d10r1d10r2d1r2u5l1u7r1u12l1u1l8d1l2u1l8"
PRESET Pl(79), (70, 40)
DRAW "d10l1d10r1d3r1d1r11u1r4u5l3d1l4d1l5u6r7d1r2u6l3d2l4u1l3u6r11d1r2u4l2u1l5l8c0l1d5u5r1"
PRESET Pl(79), STEP(0, 0)
DRAW "d3l1d2"
PRESET Pl(2), (95, 40)
DRAW "d10l1d10r3u1r1u10r1u5r3d1r1d4r1d1r2u3l1u3r5d10r1d10r2d1r2u5l1u7r1u12l1u1l8d1l2u1l8": PRESET Pl(37), (125, 40)
DRAW "d3l1d10r1d8r1d3r1d1r7d1r5u3r1u10r1u10l1u4l8u1l5d1l1d1": PRESET Pl(37), (129, 44)
DRAW "d1l1d8r1d6r1d1r1d1r1d1r3u1r1u8r1u8l1u2l7d1"
PRESET Pl(56), (170, 40): DRAW "d10r1d7l1d8l1d2r6u2l2u8r1u4r8d1r3u5l1u6r1u3l5d1l6u1l3"
PRESET Pl(56), (174, 44): DRAW "d6r7u6l6"
PRESET Pl(65), (190, 40)
DRAW "d4r1d18l1d1l1d2r10d1r8u5l2d1l10u20r1u3l6"
PRESET Pl(40), (213, 40)
DRAW "d3r1d7r1d15r1d3r13u3r1u15r1u7r1u4l6d4r1d15l1d6l7u5l1u16r1u3l5"
PRESET Pl(87), (240, 40)
DRAW "r10u1r3d6l1u1l9d9r9d3r1d8l1d4l9d1l3u6r2d1r6u2r1u4l1u1l8u3l1u8r1u6"
PRESET Pl(79), (30, 80)
DRAW "d10l1d10r1d3r1d1r11u1r4u5l3d1l4d1l5u6r7d1r2u6l3d2l4u1l3u6r11d1r2u4l2u1l5l8c0l1d5u5r1"
PRESET Pl(79), STEP(0, 0)
DRAW "d3l1d2"
PRESET Pl(26), (55, 80)
DRAW "bm55,80d4l1d10l1d7l1d2r7u2l2u7r1u2r9d1r2d9l1d3r6u3l1u8l1u13l9u1l7"
PRESET Pl(26), (59, 84)
DRAW "c26bm59,84d5r9u5l9"
PRESET Pl(5), (80, 80)
DRAW "d5l1d13r1d7r12u1r7u13l1u2l8d1l2d3r2d1r5d3l1d2l6d1l3u5l1u8l1u3r7d1r7r2u6l2d2l4u1l13"
PRESET Pl(65), (105, 80)
DRAW "d4r1d18l1d1l1d2r10d1r8u5l2d1l10u20r1u3l6"
PRESET Pl(79), (128, 80)
DRAW "d10l1d10r1d3r1d1r11u1r4u5l3d1l4d1l5u6r7d1r2u6l3d2l4u1l3u6r11d1r2u4l2u1l5l8c0l1d5u5r1"
PRESET Pl(79), STEP(0, 0)
DRAW "d3l1d2"
PRESET Pl(64), (162, 83)
DRAW "d2r3u1r6d1r2d9r1d9l2d3r8u3l2u8l1u9r1u2r6d1r4u5l7d1l8u1l8u1l3d3"
PRESET Pl(79), (192, 80)
DRAW "d10l1d10r1d3r1d1r11u1r4u5l3d1l4d1l5u6r7d1r2u6l3d2l4u1l3u6r11d1r2u4l2u1l5l8c0l1d5u5r1"
PRESET Pl(79), STEP(0, 0)
DRAW "d3l1d2"
PRESET Pl(87), (217, 80)
DRAW "r10u1r3d6l1u1l9d9r9d3r1d8l1d4l9d1l3u6r2d1r6u2r1u4l1u1l8u3l1u8r1u6"
PRESET Pl(64), (237, 83)
DRAW "d2r3u1r6d1r2d9r1d9l2d3r8u3l2u8l1u9r1u2r6d1r4u5l7d1l8u1l8u1l3d3"
SLEEP
END SUB

SUB Reglamento
CLS
FOR x = 1 TO 14
LOCATE x: PRINT STRING$(80, "▓")
NEXT
LOCATE 1: PRINT "┌"; STRING$(78, "─"); "┐"
LOCATE 23: PRINT "└"; STRING$(78, "─"); "┘"
FOR x = 2 TO 22
LOCATE x, 1: PRINT "│"
LOCATE x, 80: PRINT "│"
NEXT
COLOR 1
LOCATE 3, 3: PRINT "░░░░░░░░░░░░░░░░░░░░░░░"
LOCATE 4, 3: PRINT "░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░"
LOCATE 5, 3: PRINT "░░▒▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▒▒░░"
LOCATE 6, 3: PRINT "░░▒▒▓▓█▀▀▀▀▀▀▀▀▀█▓▓▒▒░░"
COLOR 9
LOCATE 7, 3: PRINT "░░▒▒▓▓█ █▀▀█▀▀█ █▓▓▒▒░░"
LOCATE 8, 3: PRINT "░░▒▒▓▓█ █  ▀  █ █▓▓▒▒░░"
LOCATE 9, 3: PRINT "░░▒▒▓▓█ █     █ █▓▓▒▒░░"
COLOR 1
LOCATE 10, 3: PRINT "░░▒▒▓▓█▄▄▄▄▄▄▄▄▄█▓▓▒▒░░"
LOCATE 11, 3: PRINT "░░▒▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▒▒░░"
LOCATE 12, 3: PRINT "░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░"
LOCATE 13, 3: PRINT "░░░░░░░░░░░░░░░░░░░░░░░"
COLOR 6
LOCATE 3, 29: PRINT "░░░░░░░░░░░░░░░░░░░░░░░"
LOCATE 4, 29: PRINT "░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░"
LOCATE 5, 29: PRINT "░░▒▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▒▒░░"
LOCATE 6, 29: PRINT "░░▒▒▓▓█▀▀▀▀▀▀▀▀▀█▓▓▒▒░░"
COLOR 14
LOCATE 7, 29: PRINT "░░▒▒▓▓█ █▀█▄  █ █▓▓▒▒░░"
LOCATE 8, 29: PRINT "░░▒▒▓▓█ █  █▄ █ █▓▓▒▒░░"
LOCATE 9, 29: PRINT "░░▒▒▓▓█ █   █▄█ █▓▓▒▒░░"
COLOR 6
LOCATE 10, 29: PRINT "░░▒▒▓▓█▄▄▄▄▄▄▄▄▄█▓▓▒▒░░"
LOCATE 11, 29: PRINT "░░▒▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▒▒░░"
LOCATE 12, 29: PRINT "░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░"
LOCATE 13, 29: PRINT "░░░░░░░░░░░░░░░░░░░░░░░"
COLOR 2
LOCATE 3, 55: PRINT "░░░░░░░░░░░░░░░░░░░░░░░"
LOCATE 4, 55: PRINT "░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░"
LOCATE 5, 55: PRINT "░░▒▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▒▒░░"
LOCATE 6, 55: PRINT "░░▒▒▓▓█▀▀▀▀▀▀▀▀▀█▓▓▒▒░░"
COLOR 10
LOCATE 7, 55: PRINT "░░▒▒▓▓█ █▀▀▀█   █▓▓▒▒░░"
LOCATE 8, 55: PRINT "░░▒▒▓▓█ █▀▀▀▀▀█ █▓▓▒▒░░"
LOCATE 9, 55: PRINT "░░▒▒▓▓█ █▄▄▄▄▄█ █▓▓▒▒░░"
COLOR 2
LOCATE 10, 55: PRINT "░░▒▒▓▓█▄▄▄▄▄▄▄▄▄█▓▓▒▒░░"
LOCATE 11, 55: PRINT "░░▒▒▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▒▒░░"
LOCATE 12, 55: PRINT "░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░"
LOCATE 13, 55: PRINT "░░░░░░░░░░░░░░░░░░░░░░░"
LOCATE 16, 3: COLOR 15, 0
PRINT "M. N. B. Sistemas Computarizados ";
COLOR 7: PRINT " - Mariano Nicolás Birnios"
LOCATE 17, 3: PRINT "Tel.: 942 - 5779"
LOCATE 18, 3: PRINT "San Juan 2190 Piso 6 Departamento 'A'"
LOCATE 20, 3: PRINT "Comuníquese por cualquier duda a nuestras oficinas."
LOCATE 22, 3: PRINT "    Presione una tecla para seguir . . ."
LOCATE 17, 57: PRINT "┌────────────────────┐"
LOCATE 18, 57: PRINT "│ (C) Copyrigth 1993 │"
LOCATE 19, 57: PRINT "│ M. N. B. Sistemas. │"
LOCATE 20, 57: PRINT "│ TODOS LOS DERECHOS │"
LOCATE 21, 57: PRINT "│ RESERVADOS . . .   │"
LOCATE 22, 57: PRINT "└────────────────────┘"
SLEEP
CLS
FOR x = 1 TO 23
LOCATE x: PRINT STRING$(80, " ")
NEXT
LOCATE 1: PRINT "┌"; STRING$(78, "─"); "┐"
LOCATE 23: PRINT "└"; STRING$(78, "─"); "┘"
FOR x = 2 TO 22
LOCATE x, 1: PRINT "│"
LOCATE x, 80: PRINT "│"
NEXT
COLOR 15: LOCATE 2, 29: PRINT "Manual de Instrucciones"
LOCATE 3, 29: PRINT ".MeMo Plus  Eagle Test."
COLOR 7: LOCATE 5, 3: PRINT "El MeMo Plus Eagle Test es muy fácil."
LOCATE 6, 3: PRINT "Consiste en levantar las fichas del tablero (con "; CHR$(17); "─┘), y"
LOCATE 7, 3: PRINT "retenerlas en la memoria."
LOCATE 8, 3: PRINT "Pueden participar 2 jugadores."
LOCATE 9, 3: PRINT "El juego se compone de 40 fichas con figuras, de las cuales 20 son pares."
LOCATE 10, 3: PRINT "Comienza un participante (El resaltado en rojo) dando vuelta una ficha, y"
LOCATE 11, 3: PRINT "luego otra, tratando de que sean iguales, si lo consigue, gana un punto."
COLOR 15, 0: LOCATE 15, 3
PRINT "Nota: ";: COLOR 7, 0: PRINT "El interés del juego reside en observar detenidamente las fichas"
LOCATE 16, 3: PRINT "que se dan vuelta, y retener en memoria el lugar que ocupaban para"
LOCATE 17, 3: PRINT "poder levantarlas luego, cuando se las necesite."
LOCATE 19, 30: PRINT "MNB Sistemas"
LOCATE 21, 40: PRINT "27/11/93"
SLEEP
CLS
END SUB

SUB Scr
IF Mon$ = "C" THEN x = 25 ELSE x = 0
LINE (0, 0)-(312, 149), x, BF
FOR x = 0 TO 320 STEP 39
FOR x2 = 0 TO 150 STEP 30
Ficha x, x2
NEXT
NEXT
LINE (0, 151)-(320, 200), 0, BF
LINE (313, 0)-(320, 200), 0, BF
END SUB

SUB Signos (Fruta$, LocAba, LocDer)
IF Fruta$ = "Naranja" THEN
CIRCLE (LocAba, LocDer + 1), 9, Pl(6)
PAINT (LocAba, LocDer), Pl(6)
PRESET Pl(2), (LocAba + 1, LocDer - 6)
DRAW "l1l1u2l2u1l3r2u1r1r1u1l1u1l1u1r2d1r2d1l1u2l1u2d1r1d1r1d1r1d1r1d1l1d1ld2l1d1u2r1u2r2u1r3u1r4u2r1u1l2d1l3d2l2d1l1"
END IF
IF Fruta$ = "Limon" THEN
CIRCLE (LocAba + 1, LocDer - 3), 9, Pl(23)
PAINT (LocAba + 1, LocDer - 3), Pl(23)
CIRCLE (LocAba + 1, LocDer - 3), 17, Pl(7), , , .2
PRESET Pl(23), (LocAba - 8, LocDer)
DRAW "r18"
END IF
IF Fruta$ = "Manzana" THEN
CIRCLE (LocAba, LocDer), 9, Pl(4)
PAINT (LocAba, LocDer), Pl(4)
PRESET Pl(2), (LocAba, LocDer - 7)
DRAW "u3r1d3u3e3l1g3l2u1r2"
END IF
IF Fruta$ = "Cristal" THEN
PRESET Pl(3), (LocAba - 9, LocDer - 3)
DRAW "e10f10g10h10"
PRESET Pl(1), (LocAba - 8, LocDer - 2)
DRAW "e10f10g10h10"
END IF
IF Fruta$ = "Olimpic" THEN
CIRCLE (LocAba - 8, LocDer - 8), 7, Pl(9)
CIRCLE (LocAba, LocDer - 8), 7, Pl(7)
CIRCLE (LocAba + 10, LocDer - 8), 7, Pl(12)
CIRCLE (LocAba - 4, LocDer - 1), 7, Pl(14)
CIRCLE (LocAba + 6, LocDer - 1), 7, Pl(2)
END IF
IF Fruta$ = "Israel" THEN
PRESET Pl(9), (LocAba - 14, LocDer + 1)
DRAW "e15f15l30"
PRESET Pl(9), (LocAba - 14, LocDer - 9)
DRAW "r30g15h15"
END IF
IF Fruta$ = "Mate" THEN
PRESET Pl(201), (LocAba, LocDer + 7)
DRAW "l6u1l1u2l1u3r1u3r1u3r1d1r3d1r4u1r3u1r1d3r1d3r1d3l1d2l1d1l8"
PAINT (LocAba, LocDer), Pl(4), Pl(201)
PRESET Pl(201), (LocAba - 5, LocDer - 5)
DRAW "u1r3u1r4d1r3d1r1"
PRESET Pl(79), (LocAba + 3, LocDer - 5)
DRAW "e7l1g7"
END IF
IF Fruta$ = "Pipa" THEN
PRESET Pl(202), (LocAba + 2, LocDer + 4)
DRAW "d1l1d1l3d1l5u1l2u1l1u2l1u3l1u4l1u2r1d1r2d1r3d1r4u1r2u1r1u2l2u1l3u1l4d1l2d1l2"
PRESET Pl(202), (LocAba + 2, LocDer + 4)
DRAW "r1u1r1u2r1u3r1u4r1u2r1u1r2u1r3u1l1u1l1u1l2g4d1l1d3l1d2l1d2l3u2r1u3"
PAINT (LocAba, LocDer), Pl(4), Pl(202)
END IF
IF Fruta$ = "Computer" THEN
PRESET Pl(24), (LocAba - 13, LocDer - 15)
DRAW "r15d1r1d10l1d1l15u1l1u10r1u1"
PRESET Pl(24), (LocAba + 7, LocDer - 15)
DRAW "r8d1r1d15l10u15r1u1": PAINT (LocAba + 11, LocDer - 8), Pl(26), Pl(24)
PRESET Pl(24), (LocAba + 7, LocDer - 15): DRAW "r8d1r1d5l10"
PRESET Pl(24), (LocAba - 13, LocDer)
DRAW "d1l1d2l1d3l1d2r1d1r20u1r1u2l1u3l1u2l1u1l15"
PAINT (LocAba - 10, LocDer + 3), Pl(22), Pl(24)
END IF
IF Fruta$ = "Caracol" THEN
PRESET Pl(200), (LocAba - 12, LocDer + 8)
DRAW "l1u1l1u3r1u1r2u1r1u3l1u1l2u1l1u4r1u3r2u1r5d1r2d4l1d2l1d2d3l1d2r1d1r5d1r10u1r5u1r1u2r1u1r3l1d3l1d2l1d2l4d1l10d1l6u1l7"
PAINT (LocAba - 7, LocDer + 6), Pl(200)
PRESET Pl(15), (LocAba - 11, LocDer - 9)
DRAW "d3c0u1c15r1d1u3l2d1c-d2r1u2d2c15l1"
PRESET 0, STEP(-2, 3)
DRAW "r4u1r1u1"
PRESET Pl(6), (LocAba - 3, LocDer + 3)
DRAW "r1u1r1u2r1u5r1u3r1u1r2u1r6d1r3d1r1d2r1d3r1d3l1d2l1d1l2d1l12u1l2"
PAINT (LocAba + 1, LocDer - 1), Pl(6)
PRESET Pl(6), (LocAba - 10, LocDer - 12): DRAW "u4l1"
PRESET Pl(6), (LocAba - 7, LocDer - 12): DRAW "u4r1"
END IF
IF Fruta$ = "TalBlanco" THEN
CIRCLE (LocAba, LocDer - 3), 2, Pl(14)
CIRCLE (LocAba, LocDer - 3), 5, Pl(6)
CIRCLE (LocAba, LocDer - 3), 8, Pl(64)
CIRCLE (LocAba, LocDer - 3), 11, Pl(40)
CIRCLE (LocAba, LocDer - 3), 14, Pl(5)
END IF
IF Fruta$ = "Elic" THEN
PRESET Pl(120), (LocAba - 13, LocDer)
DRAW "d2l2u6r2d2r3u1r7u6r1u1r13d1r1d14l1d1l13u1l1u4l7u1l3"
PAINT (LocAba, LocDer), Pl(120)
LINE (LocAba + 4, LocDer)-(LocAba + 11, LocDer - 8), Pl(43), BF
LINE (LocAba + 8, LocDer + 2)-(LocAba + 11, LocDer + 4), Pl(43), BF
PRESET Pl(3), (LocAba + 3, LocDer - 11)
DRAW "u2l10r22l10d2"
PRESET Pl(23), (LocAba + 2, LocDer + 7)
DRAW "d2l4r14l4u2"
END IF
IF Fruta$ = "Click" THEN
PRESET Pl(40), (LocAba + 1, LocDer - 8)
DRAW "e4h4r12d12h4g4h4"
PRESET Pl(1), (LocAba, LocDer - 8)
DRAW "h4e4l12d12e4f4e4"
PRESET Pl(200), (LocAba, LocDer + 1)
DRAW "g4f4l12u12f4e4f4"
PRESET Pl(2), (LocAba + 1, LocDer + 1)
DRAW "f4g4r12u12g4h4g4"
PAINT (LocAba + 3, LocDer - 8), Pl(40)
PAINT (LocAba - 3, LocDer - 8), Pl(1)
PAINT (LocAba + 3, LocDer), Pl(2)
PAINT (LocAba - 3, LocDer), Pl(200)
END IF
IF Fruta$ = "Wall" THEN
PRESET Pl(22), (LocAba - 15, LocDer - 9)
DRAW "e7r17f7d10g7l17h7u10"
PAINT (LocAba - 10, LocDer - 7), Pl(4), Pl(22)
PRESET Pl(25), (LocAba - 12, LocDer - 9)
DRAW "r4l4d5r4d5l4r4u5l4u5r4"
PRESET Pl(25), STEP(3, 0)
DRAW "r4l2d10u10r2"
PRESET Pl(25), STEP(3, 0)
DRAW "d10r4u10l4r4"
PRESET Pl(25), STEP(3, 0)
DRAW "d10u5r4u5l4"
END IF
IF Fruta$ = "Mnb" THEN
PRESET 7, (LocAba - 10, LocDer - 12)
DRAW "d12u12f5e5d12u6l1c0l1"
PRESET Pl(24), STEP(0, 0)
DRAW "d12u12d2r2d2r1d2r2d2r1d2r2d2u12r1c0r1l1u6l3c7d12u12r6d6l6r8d6l6"
END IF
IF Fruta$ = "Beisbol" THEN
PRESET Pl(2), (LocAba - 14, LocDer + 1)
DRAW "e15f15l30"
PRESET Pl(2), (LocAba - 14, LocDer - 9)
DRAW "r30g15h15"
PRESET Pl(2), (LocAba - 8, LocDer + 4)
DRAW "u16r18d16l18"
PAINT (LocAba - 6, LocDer - 2), Pl(4), Pl(2)
END IF
IF Fruta$ = "Diablo" THEN
PRESET Pl(40), (LocAba - 12, LocDer + 8)
DRAW "f2h2e8h6e8h2r6d6h2g6f4e3h2r6d6h2g3f4e6h2r6d6h2g8h6g8"
PAINT (LocAba - 10, LocDer + 9), Pl(40)
END IF
IF Fruta$ = "x1" THEN
CIRCLE (LocAba, LocDer - 2), 12, Pl(6)
PRESET Pl(6), (LocAba, LocDer - 2)
DRAW "r15l30r15u13d26u13e10g10f10h10g10e10h10f10"
END IF
IF Fruta$ = "x2" THEN
CIRCLE (LocAba, LocDer - 4), 12, Pl(1)
PRESET Pl(3), (LocAba, LocDer - 4)
DRAW "r11l22r11u9d18u9e7g7f7h7g7e7h7f7"
CIRCLE (LocAba, LocDer - 4), 15, Pl(1)
PAINT (LocAba - 13, LocDer - 4), Pl(1)
END IF
IF Fruta$ = "x3" THEN
FOR ss = 12 TO 15
CIRCLE (LocAba, LocDer - 2), ss, Pl(5)
NEXT
PRESET Pl(5), STEP(-2, -12)
DRAW "d9r1u9r1d9r1u9d9f10l1h10l1f10l1h10d15r1u15r1d15r1u15g10l1e10l1g10l1e10"
END IF
END SUB

SUB Sorteo
FOR x = 1 TO 40
Rep:
P(x) = INT(RND * 40 + 1)
FOR d = 1 TO x - 1
IF P(d) = P(x) THEN GOTO Rep
NEXT
NEXT
END SUB