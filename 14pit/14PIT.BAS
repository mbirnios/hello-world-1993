DECLARE SUB TopTen ()
DECLARE SUB SelRec (Plata&, Plt1&, Plt2&, Plt3&, Nom1$, Nom2$, Nom3$, Rec1&, Rec2&, Rec3&, Per1$, Per2$, Per3$)
DECLARE SUB Mus (Premio!)
DECLARE SUB Cx (Col!, Text$)
DECLARE SUB Inputs2 (Nombre$)
DECLARE SUB playerlostgame ()
DECLARE SUB Rayado ()
DECLARE SUB SortNums ()
DECLARE SUB PltInput ()
DECLARE SUB Gnum (Text$, LocAba!, LocDer!, Col!)
DECLARE SUB Signos (Fruta$, LocAba!, LocDer!)
DECLARE SUB Pantalla ()
DECLARE SUB PlayTraga ()
DECLARE SUB Reglamento ()
DECLARE SUB Inputs (Nombre$, Monitor$, Sonido$)
DIM SHARED Paleta(15), Nombre$, Monitor$, Sonido$, apuesta&, Plata&, P(3), Pix$(3), Pozo&
RANDOMIZE TIMER
Inputs Nombre$, Monitor$, Sonido$
IF Monitor$ = "C" THEN SCREEN 9 ELSE SCREEN 3
GOSUB SetColores
PlayTraga
END
SetColores:
IF Monitor$ = "C" THEN RESTORE AColor ELSE RESTORE Hercules
FOR Clor = 1 TO 15
READ Paleta(Clor)
NEXT
RETURN
AColor:DATA 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15
Hercules:DATA 7,7,7,7,7,7,7,7,7,7,7,7,7,7,7

DEFSNG A-Z
SUB Cx (Col, Text$)
IF Col = 1 THEN
COLOR Paleta(7), 0: PRINT Text$;
COLOR 7, 0
ELSEIF Col = 2 THEN
COLOR Paleta(10), 0: PRINT Text$;
COLOR 7, 0
ELSEIF Col = 3 THEN
COLOR Paleta(12), 0: PRINT Text$;
COLOR 7, 0
ELSEIF Col = 4 THEN
COLOR Paleta(14), 0: PRINT Text$;
COLOR 7, 0
ELSEIF Col = 5 THEN
COLOR Paleta(4), 0: PRINT Text$;
COLOR 7, 0
ELSEIF Col = 6 THEN
COLOR Paleta(3), 0: PRINT Text$;
COLOR 7, 0
END IF
END SUB

SUB Gnum (Text$, LocAba, LocDer, Col)
PRESET Col, (LocAba, LocDer)
FOR x = 1 TO 10
IF MID$(Text$, x, 1) = "1" THEN GOSUB N1
IF MID$(Text$, x, 1) = "2" THEN GOSUB N2
IF MID$(Text$, x, 1) = "3" THEN GOSUB N3
IF MID$(Text$, x, 1) = "4" THEN GOSUB N4
IF MID$(Text$, x, 1) = "5" THEN GOSUB N5
IF MID$(Text$, x, 1) = "6" THEN GOSUB N6
IF MID$(Text$, x, 1) = "7" THEN GOSUB N7
IF MID$(Text$, x, 1) = "8" THEN GOSUB N8
IF MID$(Text$, x, 1) = "9" THEN GOSUB N9
IF MID$(Text$, x, 1) = "0" THEN GOSUB N0
LocAba = LocAba + 15
NEXT
GOTO Lis
N1:
PRESET Col, (LocAba + 7, LocDer)
DRAW "g5r1e5r1g5e5d22r1u22r1d22": RETURN
N2:
PRESET Col, (LocAba, LocDer)
DRAW "r10d1l10d1r8d8r1u8r1d8l10d1r10d1l10d8r1u8r1d8r8d1l10d1r10": RETURN
N3:
PRESET Col, (LocAba, LocDer)
DRAW "r10d1l10d1r8d20r1u20r1d20l10u1r10u1l10r10u11l10d1r10d1l10": RETURN
N4:
PRESET Col, (LocAba, LocDer)
DRAW "d10r1u10r1d10r8u1l8u1r8u8d22l1u22l1d22": RETURN
N5:
PRESET Col, (LocAba, LocDer)
DRAW "r10d1l10d1r10l10d8r1u8r1d8r8d1l10d1r8d10r1u10r1d10l10u1r10u1l10": RETURN
N6:
PRESET Col, (LocAba, LocDer)
DRAW "r10d1l10d1r10l10d20r1u20r1d20r8u1l8u1r8u9l1d9l1u9l8d1r8d1l8": RETURN
N7:
PRESET Col, (LocAba, LocDer)
DRAW "d5r1u5r1d5u5r8d1l8d1r6d8r1u8r1d8l4d1r2d1l2d10l1u10l1d10": RETURN
N8:
PRESET Col, (LocAba, LocDer)
DRAW "r10d1l10d1r8d20r1u20r1d20l10u1r10u1l10u20r1d20r1u20d10r8d1l8d1r8": RETURN
N9:
PRESET Col, (LocAba, LocDer)
DRAW "r10d1l10d1r8d10r1u10r1d10l10u1r10u1l10u10r1d10r1u10d10r6d12r1u12r1d12l10u1r10u1l10": RETURN
N0:
PRESET Col, (LocAba, LocDer)
DRAW "r10d1l10d1r8d20r1u20r1d20l10u1r10u1l10u20r1d20r1u20": RETURN
Lis:
END SUB

SUB Inputs (Nombre$, Monitor$, Sonido$)
SCREEN 0
Start:
CLS
LOCATE 5, 15: PRINT "Su Nombre (8 Letras máximo) ?         .-"
LOCATE 5, 45: INPUT "", Nombre$
Nombre1$ = UCASE$(MID$(Nombre$, 1, 1))
Nombre2$ = LCASE$(MID$(Nombre$, 2, 8))
Nombre$ = Nombre1$ + Nombre2$
IF Nombre$ = "" OR LEN(Nombre$) > 8 THEN GOTO Start
Start2:
DO
LOCATE 8, 15: PRINT "Su monitor es Blanco y Negro o Color (BN/C) ?       "
LOCATE 8, 61: INPUT "", Monitor$
Monitor$ = UCASE$(Monitor$)
LOOP UNTIL Monitor$ = "BN" OR Monitor$ = "C"
Start3:
DO
LOCATE 11, 15: PRINT "Sonido (S/N) ?      "
LOCATE 11, 30: INPUT "", Sonido$
Sonido$ = UCASE$(Sonido$)
LOOP UNTIL Sonido$ = "S" OR Sonido$ = "N"
DO
Null$ = CHR$(0)
Preg$ = INKEY$
LOCATE 14, 15: PRINT "F1 Manual De Instrucciones"
LOCATE 15, 15: PRINT "ESC Salir de la Casa De Juegos"
LOCATE 16, 15: PRINT "BARRA para Jugar"
SELECT CASE Preg$
CASE Null$ + CHR$(59)
Reglamento
CASE CHR$(27)
CLS : END
CASE CHR$(32)
GOTO Lista
CASE ELSE
END SELECT
LOOP
Lista:
END SUB

SUB Inputs2 (Nombre$)
SCREEN 0
Starttt:
COLOR 7, 0
CLS
LOCATE 5, 15: PRINT "Su Nombre (8 Letras máximo) ?         .-"
LOCATE 5, 45: INPUT "", Nombre$
Nombre1$ = UCASE$(MID$(Nombre$, 1, 1))
Nombre2$ = LCASE$(MID$(Nombre$, 2, 8))
Nombre$ = Nombre1$ + Nombre2$
IF Nombre$ = "" OR LEN(Nombre$) > 8 THEN GOTO Starttt
DO
Null$ = CHR$(0)
Preg$ = INKEY$
LOCATE 14, 15: PRINT "F1 Manual De Instrucciones"
LOCATE 15, 15: PRINT "ESC Salir de la Casa De Juegos"
LOCATE 16, 15: PRINT "BARRA para Jugar"
SELECT CASE Preg$
CASE Null$ + CHR$(59)
Reglamento
CASE CHR$(27)
CLS : END
CASE CHR$(32)
GOTO Li
CASE ELSE
END SELECT
LOOP
Li:
IF Monitor$ = "C" THEN SCREEN 9 ELSE SCREEN 3
PlayTraga
END SUB

SUB Mus (Premio)
IF Premio = 1 THEN GOSUB SingleMus
IF Premio = 2 THEN GOSUB LimonMus
IF Premio = 3 THEN GOSUB SirCorta
IF Premio = 4 THEN GOSUB PlayMus
IF Premio = 5 THEN GOSUB BestMus
IF Premio = 6 THEN GOSUB Mus50
IF Premio = 7 THEN GOSUB Sirena
GOTO Fg
SingleMus:FOR x = 1 TO 5: FOR x2 = 600 TO 800 STEP 30: SOUND x2, .3: NEXT: NEXT: RETURN
LimonMus:FOR x = 1 TO 4: FOR x2 = 300 TO 500 STEP 10: SOUND x2, .3: NEXT: NEXT: RETURN
SirCorta:FOR x = 1 TO 3: FOR x2 = 100 TO 1000 STEP 40: SOUND x2, .1: SOUND 32767, 1: NEXT: NEXT: RETURN
PlayMus:FOR x = 1 TO 4: FOR x2 = 1000 TO 2000 STEP 30: SOUND x2, .3: NEXT: NEXT: SOUND 32767, .3: SOUND 2000, 3: RETURN
BestMus:FOR x = 1 TO 16: FOR x2 = 37 TO 200 STEP 30: SOUND x2, .3: NEXT: NEXT: RETURN
Mus50:FOR x = 1 TO 4: FOR x2 = 3000 TO 5000 STEP 50: SOUND x2, .3: SOUND 32767, .3: NEXT: NEXT: RETURN
Sirena:: FOR x = 1 TO 3: FOR x2 = 10000 TO 1000 STEP -100: SOUND x2, .3: SOUND 32767, .3: NEXT: FOR x3 = 1000 TO 10000 STEP 100: SOUND x3, .3: SOUND 32767, .3: NEXT: NEXT: RETURN
Fg:
END SUB

SUB Pantalla
CLS
DRAW "p15,0BM1,100D248r435u248l439bm436,270r20u40l20r20d10r10u130l5u20r5u20l5u20r5u20l5u20r20d20l5d20r5d20l5d20r5d20l5d145l20bm520,1d348"
DRAW "bm10,1d99u100r410d99"
DRAW "bm540,5d60u60f20e20d60bm585,5d60u60r30d30l30r40d30l40bm570,45d35u35m600,80u35"
DRAW "bm543,90r10l10d10r10d10l10bm558,100d10bm563,100r5l5d5r5d5l5bm573,95l3r3u5d5r3l3d15r3u2bm580,100r5l5d5r5u5d5l5d5r5bm589,100d10u10f3e3d10bm599,100r5d10l5u5r5bm608,100r5l5d5r5d5l5bm520,120r110"
LINE (20, 10)-(90, 90), 7, B
LINE (180, 10)-(250, 90), 7, B
LINE (340, 10)-(410, 90), 7, B
Signos "Naran", 30, 130
Signos "Naran", 110, 160
Signos "Naran", 70, 200
Signos "Naran", 110, 200
Signos "Naran", 30, 240
Signos "Naran", 70, 240
Signos "Naran", 30, 280
Signos "Naran", 70, 280
Signos "Naran", 110, 280
Signos "Limon", 30, 320
Signos "Limon", 110, 320
FOR x = 250 TO 330 STEP 40
Signos "Man", x, 130
Signos "Cul", x, 170
Signos "Paz", x, 200
Signos "Sma", x, 240
NEXT
Signos "x", 244, 280
Signos "x", 289, 280
Signos "x", 335, 280
Signos "Pur", 245, 320:
Signos "Pur", 295, 320:
Signos "Pur", 345, 320:
Gnum "2", 165, 115, Paleta(12)
Gnum "2", 165, 148, Paleta(12)
Gnum "3", 165, 190, Paleta(12)
Gnum "3", 165, 227, Paleta(12)
Gnum "8", 165, 270, Paleta(12)
Gnum "10", 150, 310, Paleta(12)
Gnum "15", 390, 115, Paleta(12)
Gnum "20", 390, 150, Paleta(12)
Gnum "25", 390, 187, Paleta(12)
Gnum "30", 390, 224, Paleta(12)
Gnum "50", 390, 265, Paleta(12)
Gnum "100", 375, 305, Paleta(12)
END SUB

DEFINT A-Z
SUB playerlostgame
SCREEN 0
CLS
DO
COLOR 7, 0
LOCATE 17, 13: PRINT " █   █";: Cx 2, " █▀▀▀█": Cx 4, " █   █": Cx 3, "      █    ": Cx 5, " █▀▀▀█ ": Cx 6, "█▀▀▀▀": Cx 2, " █▀▀▀▀"
LOCATE 18, 13: PRINT " █   █";: Cx 2, " █   █": Cx 4, " █   █": Cx 3, "      █    ": Cx 5, " █   █ ": Cx 6, "█    ": Cx 2, " █"
LOCATE 19, 13: PRINT " ▀▀█▀▀";: Cx 2, " █   █": Cx 4, " █   █": Cx 3, "      █    ": Cx 5, " █   █ ": Cx 6, "▀▀▀▀█": Cx 2, " █▀▀    "
LOCATE 20, 13: PRINT "   █  ";: Cx 2, " █   █": Cx 4, " █   █": Cx 3, "      █    ": Cx 5, " █   █ ": Cx 6, "    █": Cx 2, " █"
LOCATE 21, 13: PRINT "   █  ";: Cx 2, " █▄▄▄█": Cx 4, " █▄▄▄█": Cx 3, "      █▄▄▄▄": Cx 5, " █▄▄▄█ ": Cx 6, "▄▄▄▄█": Cx 2, " █▄▄▄▄"
LOCATE 23, 25: PRINT "Presione X para continuar . . ."
LOCATE 5, 28: PRINT "█▀▀▀▀█      █▀▀▀▀█"
LOCATE 6, 28: PRINT "█ ██ █      █ ██ █"
LOCATE 7, 28: PRINT "█▄▄▄▄█      █▄▄▄▄█"
LOCATE 8, 26: PRINT "█▄                  ▄█"
LOCATE 9, 26: PRINT " ▀█▄▄            ▄▄█▀"
LOCATE 10, 26: PRINT "    ▀▀█▄▄▄▄▄▄▄▄█▀▀": IF Monitor$ = "C" THEN COLOR 7, 4
LOCATE 2, 13: PRINT "█▀█▀█▀█▀█"
LOCATE 3, 13: PRINT "█ █ █ █ █"
LOCATE 4, 13: PRINT "█ ▀ ▀ ▀ █"
LOCATE 5, 13: PRINT "▀█▄▄    ▀▀▀▀█"
LOCATE 6, 13: PRINT "  ▀▀▀▀▀▀▀▀▀▀▀"
GOSUB bt
LOCATE 2, 51: PRINT "█▀█▀█▀█▀█"
LOCATE 3, 51: PRINT "█ █ █ █ █"
LOCATE 4, 51: PRINT "█ ▀ ▀ ▀ █"
LOCATE 5, 47: PRINT "█▀▀▀▀    ▄▄█▀"
LOCATE 6, 47: PRINT "▀▀▀▀▀▀▀▀▀▀▀ "
GOSUB bt: SLEEP 1
COLOR 7, 0: LOCATE 2: PRINT STRING$(80, " "): IF Monitor$ = "C" THEN COLOR 7, 4
LOCATE 3, 13: PRINT "█▀█▀█▀█▀█"
LOCATE 4, 13: PRINT "█▄█▄█▄█▄█"
LOCATE 5, 13: PRINT "▀█▄▄    ▀▀▀▀█"
LOCATE 6, 13: PRINT "  ▀▀▀▀▀▀▀▀▀▀▀"
GOSUB bt
COLOR 7, 0: LOCATE 2: PRINT STRING$(80, " "): IF Monitor$ = "C" THEN COLOR 7, 4
LOCATE 3, 51: PRINT "█▀█▀█▀█▀█"
LOCATE 4, 51: PRINT "█▄█▄█▄█▄█"
LOCATE 5, 47: PRINT "█▀▀▀▀    ▄▄█▀"
LOCATE 6, 47: PRINT "▀▀▀▀▀▀▀▀▀▀▀ "
GOSUB bt: SLEEP 1
LOOP UNTIL INKEY$ = "X" OR INKEY$ = "x"
Inputs2 Nombre$
PlayTraga
bt:
COLOR 7, 0: LOCATE 5, 13: PRINT "▀"
LOCATE 6, 13: PRINT "  ▀▀▀▀▀▀▀▀▀▀▀"
LOCATE 6, 47: PRINT "▀▀▀▀▀▀▀▀▀▀▀ "
LOCATE 5, 59: PRINT "▀"
IF Monitor$ = "C" THEN COLOR 7, 4
RETURN
END SUB

DEFSNG A-Z
SUB PlayTraga
Pantalla
Plata& = 10000
PlayTir:
COLOR 7, 0: LOCATE 11, 68: PRINT Nombre$
LINE (530, 160)-(640, 190), 0, BF
Gnum STR$(Plata&), 520, 160, 7
OPEN "Top3.dat" FOR RANDOM AS #1 LEN = 15
GET #1, 4, High&
LOCATE 22, 68: PRINT "High Score"
Gnum STR$(High&), 520, 310, Paleta(12)
CLOSE #1
LOCATE 15, 68: PRINT "UD. Se juega "
LOCATE 16, 68: PRINT "bien a lo    "
LOCATE 17, 68: PRINT "machazo, unos"
LOCATE 18, 68: PRINT "             "
LOCATE 19, 68: PRINT "pesos . . .  "
LOCATE 20, 68: PRINT "             "
PltInput
IF apuesta& < Plata& / 8 THEN
LOCATE 15, 68: PRINT "A lo machazo "
LOCATE 16, 68: PRINT "menos! ¿ Que "
LOCATE 17, 68: PRINT "pasa, es fin "
LOCATE 18, 68: PRINT "de mes ?     "
LOCATE 19, 68: PRINT "             "
LOCATE 19, 67: PRINT apuesta&
END IF
Plata& = Plata& - apuesta&
LINE (530, 160)-(640, 190), 0, BF
Gnum STR$(Plata&), 520, 160, 7
LOCATE 20, 68: PRINT "La barra !!"
DO
Pregx$ = INKEY$
LOOP UNTIL Pregx$ = CHR$(32) OR Pregx$ = CHR$(27)
IF Pregx$ = CHR$(32) THEN
SortNums
GOTO PlayTir
ELSE
Inputs2 Nombre$
END IF
END SUB

SUB PltInput
IF Plata& = 0 THEN playerlostgame
IF Plata& >= 1000000 THEN TopTen
NI$ = ""
WHILE INKEY$ <> "": WEND
DO
LOCATE 18, 68: PRINT NI$; "_"; "     "
Kbd$ = INKEY$
SELECT CASE Kbd$
CASE "0" TO "9"
IF LEN(NI$) > 5 THEN : NI$ = ""
NI$ = NI$ + Kbd$
CASE CHR$(13)
IF VAL(NI$) <> 0 AND VAL(NI$) <= Plata& THEN
LOCATE 18, 68: PRINT NI$; " "
GOTO IFin
END IF
CASE CHR$(8)
IF LEN(NI$) > 0 THEN
NI$ = LEFT$(NI$, LEN(NI$) - 1)
END IF
CASE ELSE
END SELECT
LOOP
IFin:
apuesta& = VAL(NI$)
Pozo& = apuesta&
END SUB

SUB Rayado
LINE (22, 12)-(88, 88), 0, BF
LINE (182, 12)-(248, 88), 0, BF
LINE (342, 12)-(408, 88), 0, BF
FOR x2 = 40 TO 360 STEP 160
PRESET 7, (x2, 37)
DRAW "d25"
FOR x = 1 TO 7
DRAW "u3d6u3"
PRESET 7, STEP(2, 0)
DRAW "d4u9d5"
PRESET 7, STEP(2, 0)
NEXT
DRAW "d3u25"
FOR x = 1 TO 7
DRAW "d3u6d3"
PRESET 7, STEP(-2, 0)
DRAW "d4u9d5"
PRESET 7, STEP(-2, 0)
NEXT
NEXT
END SUB

DEFINT A-Z
SUB Reglamento
CLS : COLOR 15, 0
PRINT "                            Manual De Instrucciones": COLOR 7, 0
PRINT
PRINT "Acerca de 14 Pit Stop Traga Monedas 1.0"
PRINT "MNB Sistemas - Mariano Nicolas Birnios"
PRINT "Tel.: 942 - 5779"
PRINT
PRINT "El tan popular juegos de Traga Monedas, ahora en computadora."
PRINT "Usted, solo debe preocuparse por apostar,"
PRINT "y tirar de la palanca, (Con la BARRA ESPACIADORA)."
PRINT "Los 'valores' de las frutas y demás, están indicados en la misma traga."
PRINT "Por ejemplo si salen tres naranjas, su apuesta se multiplicará por 8."
PRINT "El mínimo de la apuesta es 1."
PRINT "Quedaran archivados en el TOP 3 aquellos que pasando el 1.000.000 de"
PRINT "dólares hagan mejor 'Score' que los ya archivados. Esto quiere decir"
PRINT "que, para lograr mejor 'Score', hay que aproximarse, al millón, y luego,"
PRINT "a criterio de cada uno hacer una apuesta considerable."
PRINT "Con ESC se comienza nuevamente el partido."
PRINT "En el TOP 3 quedaran archivados con el nombre escrito en la entrada."
PRINT "El TOP 3 no corre en discos protegidos con lengueta de seguridad."
PRINT
PRINT "                   MNB Sistemas"
PRINT "                                    30 / 10 / 93"
SLEEP: CLS
WHILE INKEY$ <> "": WEND
LOCATE 5, 53: PRINT ".-"
LOCATE 5, 15: PRINT "Su Nombre (8 Letras máximo) ∙ "; Nombre$;
END SUB

SUB SelRec (Plata&, Plt1&, Plt2&, Plt3&, Nom1$, Nom2$, Nom3$, Rec1&, Rec2&, Rec3&, Per1$, Per2$, Per3$)
IF Plt1& > Plt2& AND Plt1& > Plt3& THEN Rec1& = Plt1&: Per1$ = Nom1$
IF Plt2& > Plt1& AND Plt2& > Plt3& THEN Rec1& = Plt2&: Per1$ = Nom2$
IF Plt3& > Plt1& AND Plt3& > Plt2& THEN Rec1& = Plt3&: Per1$ = Nom3$
IF Rec1& = Plt1& THEN
IF Plt2& > Plt3& THEN
Rec2& = Plt2&: Rec3& = Plt3&: Per2$ = Nom2$: Per3$ = Nom3$
ELSE
Rec2& = Plt3&: Rec3& = Plt2&: Per2$ = Nom3$: Per3$ = Nom2$
END IF
END IF

IF Rec1& = Plt2& THEN
IF Plt1& > Plt3& THEN
Rec2& = Plt1&: Rec3& = Plt3&: Per2$ = Nom1$: Per3$ = Nom3$
ELSE
Rec2& = Plt3&: Rec3& = Plt1&: Per2$ = Nom3$: Per3$ = Nom1$
END IF
END IF

IF Rec1& = Plt3& THEN
IF Plt1& > Plt2& THEN
Rec2& = Plt1&: Rec3& = Plt2&: Per2$ = Nom1$: Per3$ = Nom2$
ELSE
Rec2& = Plt2&: Rec3& = Plt1&: Per2$ = Nom2$: Per3$ = Nom1$
END IF
END IF

IF Plata& > Plt1& AND Plata& > Plt2& AND Plata& > Plt3& THEN
Rec3& = Rec2&: Rec2& = Rec1&: Rec1& = Plata&: Per2$ = Nom1$: Per3$ = Nom2$: Per1$ = Nombre$
ELSE
IF Plata& > Plt2& AND Plata& > Plt3 THEN
Rec3& = Rec2&: Rec2& = Plata&: Per3$ = Nom2$: Per2$ = Nombre$
ELSE
IF Plata& > Plt3& THEN Rec3& = Plata&: Per3$ = Nombre$
END IF
END IF


END SUB

DEFSNG A-Z
SUB Signos (Fruta$, LocAba, LocDer)
IF Fruta$ = "Naran" THEN
COLOR Paleta(6): CIRCLE (LocAba, LocDer), 15
PAINT (LocAba, LocDer), Paleta(6)
PRESET Paleta(2), (LocAba, LocDer - 10)
DRAW "u1l1u1l1u2l2u1l3r2u1r1u1r1u1l1u1l1u1r2d1r2d1r1u1l1u2l1u2d1r1d1r1d1r1d1r1d1l1d1l1d1ld2l1d1u2r1u2r2u1r3u1r4u2r1u1l2d1l3d2l2d1l1"
END IF
IF Fruta$ = "Limon" THEN
CIRCLE (LocAba, LocDer), 15, Paleta(14)
CIRCLE (LocAba, LocDer), 12, Paleta(14), , , 3
PAINT (LocAba, LocDer), Paleta(14)
PAINT (LocAba - 6, LocDer), Paleta(14)
PAINT (LocAba + 7, LocDer), Paleta(14)
END IF
IF Fruta$ = "Man" THEN
CIRCLE (LocAba, LocDer), 15, Paleta(4)
PAINT (LocAba, LocDer), Paleta(4)
PRESET Paleta(2), (LocAba, LocDer - 10)
DRAW "u5r1d5u5e3l1g3l2u1r2"
END IF
IF Fruta$ = "Cul" THEN
PRESET Paleta(3), (LocAba - 14, LocDer - 7)
DRAW "e14f14g14h14"
PRESET Paleta(1), (LocAba - 13, LocDer - 7)
DRAW "e14f14g14h14"
PAINT (LocAba, LocDer), Paleta(1)
END IF
IF Fruta$ = "Paz" THEN
FOR x = 1 TO 4: CIRCLE (LocAba, LocDer), 17 + 1 - x, Paleta(5): NEXT
PRESET Paleta(5), (LocAba - 2, LocDer)
DRAW "u10r1d10r1u10r1d10"
PRESET Paleta(5), (LocAba - 2, LocDer)
DRAW "g8r1e8r1g8r1e8r1g8 "
PRESET Paleta(5), (LocAba - 2, LocDer)
DRAW "f8r1h8r1f8r1h8r1f8"
END IF
IF Fruta$ = "Sma" THEN
FOR x = 1 TO 3: CIRCLE (LocAba, LocDer - 9), 9 - x, Paleta(9), , , 1: NEXT
PRESET Paleta(9), (LocAba - 2, LocDer)
DRAW "d3r1u3r1d3r1u3d3r3l10d1r10l6d3r1u3r1d3r1u3"
END IF
IF Fruta$ = "Pur" THEN
CIRCLE (LocAba - 10, LocDer - 10), 9, Paleta(9)
CIRCLE (LocAba, LocDer - 10), 9, Paleta(7)
CIRCLE (LocAba + 10, LocDer - 10), 9, Paleta(12)
CIRCLE (LocAba - 5, LocDer), 9, Paleta(14)
CIRCLE (LocAba + 5, LocDer), 9, Paleta(10)
END IF
IF Fruta$ = "x" THEN
PRESET Paleta(9), (LocAba - 19, LocDer)
DRAW "e20f20l40"
PRESET Paleta(9), (LocAba - 19, LocDer - 15)
DRAW "r40g20h20"
END IF
END SUB

SUB SortNums
P(1) = INT(RND * 35 + 1)
P(2) = INT(RND * 35 + 1)
P(3) = INT(RND * 35 + 1)
FOR x = 1 TO 3
IF P(x) = 1 OR P(x) = 4 OR P(x) = 7 OR P(x) = 10 OR P(x) = 13 OR P(x) = 16 THEN Pix$(x) = "Naran"
IF P(x) = 19 OR P(x) = 29 OR P(x) = 30 OR P(x) = 31 OR P(x) = 32 OR P(x) = 33 OR P(x) = 34 OR P(x) = 35 THEN Pix$(x) = "Naran"
IF P(x) = 2 OR P(x) = 5 OR P(x) = 9 OR P(x) = 14 THEN Pix$(x) = "Limon"
IF P(x) = 3 OR P(x) = 6 OR P(x) = 21 THEN Pix$(x) = "Man"
IF P(x) = 8 OR P(x) = 11 OR P(x) = 22 THEN Pix$(x) = "Cul"
IF P(x) = 12 OR P(x) = 15 OR P(x) = 23 THEN Pix$(x) = "Paz"
IF P(x) = 18 OR P(x) = 17 OR P(x) = 20 THEN Pix$(x) = "Sma"
IF P(x) = 25 OR P(x) = 28 THEN Pix$(x) = "x"
IF P(x) = 26 OR P(x) = 27 OR P(x) = 24 THEN Pix$(x) = "Pur"
NEXT
Rayado
FOR x = 1 TO 60
SOUND 10746, 1
SOUND 32767, .1
IF x = 20 THEN
LINE (22, 12)-(88, 88), 0, BF
Signos Pix$(1), 55, 55
SOUND 2146, 3
END IF
IF x = 40 THEN
LINE (182, 12)-(248, 88), 0, BF
Signos Pix$(2), 215, 55
SOUND 2146, 3
END IF
IF x = 60 THEN
LINE (342, 12)-(408, 88), 0, BF
Signos Pix$(3), 375, 55
SOUND 2146, 3
END IF
NEXT
IF Pix$(1) = "Naran" AND Pix$(2) <> "Naran" THEN Pozo& = Pozo& * 2: Plata& = Plata& + Pozo&: Premio = 1
IF Pix$(1) <> "Naran" AND Pix$(2) <> "Naran" AND Pix$(3) = "Naran" THEN Pozo& = Pozo& * 2: Plata& = Plata& + Pozo&: Premio = 1
IF Pix$(1) <> "Naran" AND Pix$(2) = "Naran" AND Pix$(3) = "Naran" THEN Pozo& = Pozo& * 3: Plata& = Plata& + Pozo&: Premio = 1
IF Pix$(1) = "Naran" AND Pix$(2) = "Naran" AND Pix$(3) <> "Naran" THEN Pozo& = Pozo& * 3: Plata& = Plata& + Pozo&: Premio = 1
IF Pix$(1) = "Naran" AND Pix$(2) = "Naran" AND Pix$(3) = "Naran" THEN Pozo& = Pozo& * 8: Plata& = Plata& + Pozo&: Premio = 2
IF Pix$(1) = "Limon" AND Pix$(2) <> "Limon" AND Pix$(3) = "Limon" THEN Pozo& = Pozo& * 10: Plata& = Plata& + Pozo&: Premio = 3
IF Pix$(1) = "Man" AND Pix$(2) = "Man" AND Pix$(3) = "Man" THEN Pozo& = Pozo& * 15: Plata& = Plata& + Pozo&: Premio = 3
IF Pix$(1) = "Cul" AND Pix$(2) = "Cul" AND Pix$(3) = "Cul" THEN Pozo& = Pozo& * 20: Plata& = Plata& + Pozo&: Premio = 3
IF Pix$(1) = "Paz" AND Pix$(2) = "Paz" AND Pix$(3) = "Paz" THEN Pozo& = Pozo& * 25: Plata& = Plata& + Pozo&: Premio = 4
IF Pix$(1) = "Sma" AND Pix$(2) = "Sma" AND Pix$(3) = "Sma" THEN Pozo& = Pozo& * 30: Plata& = Plata& + Pozo&: Premio = 5
IF Pix$(1) = "x" AND Pix$(2) = "x" AND Pix$(3) = "x" THEN Pozo& = Pozo& * 50: Plata& = Plata& + Pozo&: Premio = 6
IF Pix$(1) = "Pur" AND Pix$(2) = "Pur" AND Pix$(3) = "Pur" THEN Pozo& = Pozo& * 100: Plata& = Plata& + Pozo&: Premio = 7
GOTO Finillela
Cler:
LINE (22, 12)-(88, 88), 0, BF
LINE (182, 12)-(248, 88), 0, BF
LINE (342, 12)-(408, 88), 0, BF
RETURN
Finillela:
Mus Premio
END SUB

SUB TopTen
CLS
OPEN "Top3.dat" FOR RANDOM AS #1 LEN = 15
GET #1, 1, Nom1$: GET #1, 4, Plt1&
GET #1, 2, Nom2$: GET #1, 5, Plt2&
GET #1, 3, Nom3$: GET #1, 6, Plt3&
SelRec Plata&, Plt1&, Plt2&, Plt3&, Nom1$, Nom2$, Nom3$, Rec1&, Rec2&, Rec3&, Per1$, Per2$, Per3$
CLS
COLOR 7, 0
LOCATE 1, 16: PRINT " ▀▀█▀▀ ";: Cx 2, " █▀▀▀█ ": Cx 4, " █▀▀▀█": Cx 3, "      ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀█"
LOCATE 2, 16: PRINT "   █   ";: Cx 2, " █   █ ": Cx 4, " █   █": Cx 3, "                         █"
LOCATE 3, 16: PRINT "   █   ";: Cx 2, " █   █ ": Cx 4, " █▀▀▀▀": Cx 3, "            ▀▀▀▀▀▀▀▀▀▀▀▀▀█"
LOCATE 4, 16: PRINT "   █   ";: Cx 2, " █   █ ": Cx 4, " █    ": Cx 3, "                         █"
LOCATE 5, 16: PRINT "   █   ";: Cx 2, " █▄▄▄█ ": Cx 4, " █    ": Cx 3, "      ▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄█"
LOCATE 8, 30: PRINT Per1$
LOCATE 9, 30: PRINT Per2$
LOCATE 10, 30: PRINT Per3$
LOCATE 8, 40: PRINT Rec1&
LOCATE 9, 40: PRINT Rec2&
LOCATE 10, 40: PRINT Rec3&
PUT #1, 1, Per1$: PUT #1, 4, Rec1&
PUT #1, 2, Per2$: PUT #1, 5, Rec2&
PUT #1, 3, Per3$: PUT #1, 6, Rec3&
SLEEP
CLS
CLOSE #1
Inputs2 Nombre$
END SUB