DECLARE SUB Libros (NomLib$)
DECLARE SUB Monit ()
DECLARE SUB Monitor ()
DECLARE SUB SelectMon ()
DECLARE SUB SelectCom (comando!)
DECLARE SUB Computer ()
DECLARE SUB Cursor ()
DECLARE SUB Lugar ()
DECLARE SUB Ayuda ()
DECLARE SUB Biblioteca ()
DECLARE SUB Pantalla2 (Mode!)
DECLARE SUB Adver ()
DECLARE SUB MonitorEstado ()
DECLARE SUB TurboEstado ()
DECLARE SUB ResetEj ()
DECLARE SUB MsDos ()
DECLARE SUB Cuadro ()
DECLARE SUB Teclado ()
DECLARE SUB CLR ()
DECLARE SUB LugTeclas (LugTec$)
DECLARE SUB EjemTec (TecEj$)
COMMON SHARED Mon$, Pl, Box, y, x, Lug$, Abajo$, Arriba$, Derecha$, Izquierda$, Ren$, CompletNom$, End$, Null$, LibroCom, LibroEnd, MonEstado, TurEst, PgDown$, PgUp$, Home$, Libro$
COMMON SHARED Num1, Num2, Num3, Num4, Num5, Num6, Num7, Cir1, Cir2, PanAba, PanDer, VariableTipo$, Tec$

'$DYNAMIC
DIM SHARED Pl(31), Box(7)

Null$ = CHR$(0)
Abajo$ = Null$ + CHR$(80)
Arriba$ = Null$ + CHR$(72)
Derecha$ = Null$ + CHR$(77)
Izquierda$ = Null$ + CHR$(75)
End$ = Null$ + CHR$(79)
Home$ = Null$ + CHR$(71)
MonEstado = 1
PgDown$ = Null$ + CHR$(81)
PgUp$ = Null$ + CHR$(73)

CLS
CALL SelectMon
IF Mon$ = "C" THEN SCREEN 9 ELSE SCREEN 3
GOSUB SetC
CALL Computer
IF Mon$ = "C" THEN Cursor ELSE Biblioteca
END

SetC:
IF Mon$ = "C" THEN
   PanDer = 346
   PanAba = 186
   Num1 = 575
   Num2 = 297
   Num3 = 402
   Num4 = 411
   Num5 = 407
   Num6 = 431
   Num7 = 456
   Cir1 = 31
   Cir2 = 559
   VariableTipo$ = "Regresar"
   FOR x = 0 TO 31
     Pl(x) = x
   NEXT
ELSE
   PanDer = 360
   PanAba = 186
   Num1 = 647
   Num2 = 336
   Num3 = 452
   Num4 = 461
   Num5 = 457
   Num6 = 481
   Num7 = 506
   Cir1 = 36
   Cir2 = 630
   VariableTipo$ = "Salir"
   FOR x = 1 TO 31
     Pl(x) = 7
   NEXT
   Pl(3) = 15
   FOR x = 9 TO 15
     Pl(x) = 15
   NEXT
END IF
RETURN

DEFSNG A-Z
SUB Adver
IF Mon$ = "C" THEN COLOR 7
CALL Pantalla2(2)
LOCATE 4, 4: PRINT "Le recomendamos que si usted no tiene "
LOCATE 5, 4: PRINT "ningun conocimiento sobre este rubro, "
LOCATE 6, 4: PRINT "lea los manuales en el mismo orden en "
LOCATE 7, 4: PRINT "que han sido presentados; de otra ma- "
LOCATE 8, 4: PRINT "nera, simplemente no entenderá.       "
LOCATE 10, 4: PRINT "                     Que lo disfrute! "
SLEEP
END SUB

SUB Ayuda
CALL Pantalla2(2)
LOCATE 2, 3: PRINT "DYNAMIC Help - Este es un programa de a-"
LOCATE 3, 3: PRINT "yuda para el usuario de computadoras in-"
LOCATE 4, 3: PRINT "experto o de nivel medio, ya que se pro-"
LOCATE 5, 3: PRINT "porciona información de variado estilo. "
LOCATE 7, 3: PRINT "El método de ayuda consiste en dar ejem-"
LOCATE 8, 3: PRINT "plos y explicaciones sobre datos de todo"
LOCATE 9, 3: PRINT "tipo en forma fácil."
LOCATE 13, 18: COLOR 3, 0: PRINT "Presione cualquier tecla.": COLOR 7, 0
SLEEP
LOCATE 2, 3: PRINT "Mueva el puntero con las teclas del cur- "
LOCATE 3, 3: PRINT "sor, y sitúese en el lugar anhelado. Lea "
LOCATE 4, 3: PRINT "la breve explicación, y pulse F10 si es- "
LOCATE 5, 3: PRINT "tá presente la opción. De este modo, ud. "
LOCATE 6, 3: PRINT "verá lo que sucedería en su computadora, "
LOCATE 7, 3: PRINT "si realiza esa función.                  "
LOCATE 8, 3: PRINT "                                         "
LOCATE 9, 3: PRINT "Si no desea ver lo que pasaría, y desea  "
LOCATE 10, 3: PRINT "buscar información textual, presione F5 "
LOCATE 11, 3: PRINT "para ir a la biblioteca.                "
LOCATE 12, 3: PRINT "                                        ": COLOR 3
LOCATE 13, 3: PRINT "                       Bal-Mar Software "
COLOR 7: SLEEP
CALL Pantalla2(2)
CALL Pantalla2(1)
END SUB

SUB Biblioteca
Noter:
Pantalla2 2
LOCATE 22, 49: PRINT "                               "
LOCATE 23, 49: PRINT "                               "
IF Mon$ = "C" THEN PUT (x, y), Box(1), OR
S = 6
LOCATE 2, 2: PRINT " Seleccione el tema que desee con las te-"
LOCATE 3, 2: PRINT " clas de cursor , y  presione < ENTER >"
LOCATE 4, 2: PRINT " cuando esté listo para empezar.         "
LOCATE 11, 3: PRINT "Presione Esc para "; VariableTipo$
DO
  DO
    IF Mon$ = "C" THEN
       COLOR 7
       IF S = 6 THEN
         COLOR 15, 0
         LOCATE 6, 5: PRINT " El DOS     "
       ELSE
         COLOR 7, 0
         LOCATE 6, 5: PRINT " El DOS     "
       END IF
       IF S = 7 THEN
         COLOR 15, 0
         LOCATE 7, 5: PRINT " El Teclado "
       ELSE
         COLOR 7, 0
         LOCATE 7, 5: PRINT " El Teclado "
       END IF
       IF S = 8 THEN
         COLOR 15, 0
         LOCATE 8, 5: PRINT " El Monitor "
       ELSE
         COLOR 7, 0
         LOCATE 8, 5: PRINT " El Monitor "
       END IF
    END IF

    IF Mon$ = "M" THEN
      LOCATE S, 3: PRINT ""
      LOCATE 6, 5: PRINT " El DOS     "
      LOCATE 7, 5: PRINT " El Teclado "
      LOCATE 8, 5: PRINT " El Monitor "
    END IF
    xcc$ = INKEY$
  LOOP UNTIL xcc$ = Abajo$ OR xcc$ = Arriba$ OR xcc$ = CHR$(27) OR xcc$ = CHR$(13)

  IF xcc$ = Abajo$ THEN
    IF Mon$ = "C" THEN
      IF S = 8 THEN S = 5
      S = S + 1
    END IF
    IF Mon$ = "M" THEN
      LOCATE S, 3: PRINT " "
      S = S + 1
      IF S = 8 THEN S = 6
      LOCATE S, 3: PRINT ""
    END IF
  END IF

  IF xcc$ = Arriba$ THEN
    IF Mon$ = "C" THEN
      IF S = 6 THEN S = 9
      S = S - 1
    ELSE
      LOCATE S, 3: PRINT " "
      S = S - 1
      IF S = 5 THEN S = 8
      LOCATE S, 3: PRINT ""
    END IF
  END IF

  IF xcc$ = CHR$(13) THEN
    IF S = 6 THEN
      CALL Adver
      CALL MsDos
      GOTO den
    END IF
    IF S = 7 THEN
      CALL Adver
      CALL Teclado
    END IF
    IF S = 8 THEN
      CALL Adver
      CALL Monit
    END IF
   
    WHILE INKEY$ <> "": WEND
    GOTO Noter
  END IF

  IF xcc$ = CHR$(27) THEN GOTO J

den:
LOOP

J:
IF Mon$ = "C" THEN COLOR 7, 0
IF Mon$ = "M" THEN SHELL "CLS": END
CALL Pantalla2(2)
CALL Pantalla2(1)
LINE (x, y)-(x + 5, y + 5), Pl(3), B
PAINT (x + 2, y + 2), Pl(1), Pl(3)
END SUB

SUB CLR
FOR Lo = 1 TO 11
  Tec$(Lo) = ""
NEXT
VIEW PRINT 12 TO 24
CLS
VIEW PRINT 1 TO 24
END SUB

SUB Computer
DIM Tecla(765)
IF Mon$ = "C" THEN COLOR Pl(7)
PRINT "┌──────────────────────────────────────────┐    ┌─────────────────────────────┐"
PRINT "│                                          │    │  ";: IF Mon$ = "C" THEN COLOR Pl(4)
PRINT " ▄";: IF Mon$ = "C" THEN COLOR Pl(7)
PRINT "      ┌──────┐   ▄▄▄▄▄   │";
PRINT "│                                          │    │ ─────────┼──────┼────────── │"
PRINT "│                                          │    │          └──────┘           │"
PRINT "│                                          │    ├─────────────────────────────┤"
PRINT "│                                          │    │                             │"
PRINT "│                                          │    │                             │"
PRINT "│                                          │    ├────────────────┬────────────┤"
PRINT "│                                          │    │ ────≡≡≡≡≡≡──── │ BAL - MAR. │"
PRINT "│                                          │    ├────────────────┤  Software  │"
PRINT "│                                          │    │ ────≡≡≡≡≡≡──── │            │"
PRINT "│                                          │    ├────────────────┼──        ──┤"
PRINT "│                                          │    │┌──────────────┐│            │"
PRINT "└──┬────────────────────────────────┬───┬──┘    ││         ┌──┐ ││       ≡≡≡≡≡│"
PRINT "   └───────────┬─────────┬──────────┴───┘       ││         │25│ ││       ≡≡≡≡≡│"
PRINT "  ┌────────────┴─────────┴───────────────┐      │└─────────┴──┴─┘│       ≡≡≡≡≡│"
PRINT "  └──────────────────────────────────────┘      │≡≡≡≡≡≡≡≡≡≡≡≡≡≡≡≡│       ≡≡≡≡≡│"
PRINT "                                                │≡≡≡≡≡≡≡≡≡≡≡≡≡≡≡≡│       ≡≡≡≡≡│"
PRINT "                                                │≡≡≡≡≡≡≡≡≡≡≡≡≡≡≡≡│       ≡≡≡≡≡│"
PRINT "                                                │≡≡≡≡≡≡≡≡≡≡≡≡≡≡≡≡│       ≡≡≡≡≡│"
PRINT "                                                └────────────────┴────────────┘"
PRINT "                                                                               "
PRINT "                                                                               "
CIRCLE (Num1, 160), 20, 7
CIRCLE (Num1, 163), Cir1, 7, .1, 3
PRESET Pl(10), (Num2, 193)
DRAW "d6r3u6l3r1d6r1u6"
PRESET Pl(7), (Num3, 195)
DRAW "d18r18u18l18r18c0r6c7d18r18u18l18r18c0r6c7d18r18u18l18r18c0r6"
CIRCLE (Num4, 204), 5
PRESET Pl(10), (Num5, 185): DRAW "r8d3l8u3"
PRESET Pl(14), (Num6, 185): DRAW "r8d3l8u3"
PRESET Pl(4), (Num7, 185): DRAW "r8d3l8u3"
PAINT (Num5 + 1, 186), Pl(10)
PAINT (Num6 + 1, 186), Pl(14)
PAINT (Num7 + 1, 186), Pl(4)
CIRCLE (Cir2, 21), 8
PAINT (Cir2 + 1, 17), 7
DRAW "bm50,260u4r1u4r12d4r1d4u4l1u4u2r1u2r1u2r2d1r2d2r2d2u2l2u2l2u1l2l12d2l1d2l1d2"
GET (50, 245)-(72, 260), Tecla(1)

FOR x = 50 TO 280 STEP 18
  PUT (x, 245), Tecla(1), OR
NEXT

FOR x = 70 TO 265 STEP 18
  PUT (x, 260), Tecla(1), OR
NEXT

FOR x = 75 TO 250 STEP 18
  PUT (x, 275), Tecla(1), OR
NEXT

DRAW "bm90,290r145d2l1d2l1d2l147u2r1u2r1u2r145r2d2r2d2r2l2u2l2u2d2l1d2l1d2d4r1d4u4l1u4l147d4l1d4"
DRAW "bm285,260u4r1u4r22d4r1d4u4l1u4u2r1u2r1u2r2d1r2d2r2d2u2l2u2l2u1l2l22d2l1d2l1d2"
DRAW "bm270,275u4r1u4r32d4r1d4u4l1u4u2r1u2r1u2r2d1r2d2r2d2u2l2u2l2u1l2l32d2l1d2l1d2"
DRAW "bm257,290u4r1u4r39d4r1d4u4l1u4u2r1u2r1u2r2d1r2d2r2d2u2l2u2l2u1l2l39d2l1d2l1d2"
DRAW "bm239,305u4r1u4r48d4r1d4u4l1u4u2r1u2r1u2r2d1r2d2r2d2u2l2u2l2u1l2l48d2l1d2l1d2"
DRAW "bm38,260u4r1u4r22d4r1d4u4l1u4u2r1u2r1u2r2d1r2d2r2d2u2l2u2l2u1l2l22d2l1d2l1d2"
DRAW "bm30,275u4r1u4r33d4r1d4u4l1u4u2r1u2r1u2r2d1r2d2r2d2u2l2u2l2u1l2l33d2l1d2l1d2"
DRAW "bm22,290u4r1u4r45d4r1d4u4l1u4u2r1u2r1u2r2d1r2d2r2d2u2l2u2l2u1l2l45d2l1d2l1d2"
DRAW "bm14,304u4r1u4r62d4r1d4u4l1u4u2r1u2r1u2r2d1r2d2r2d2u2l2u2l2u1l2l62d2l1d2l1d2"
DRAW "bm38,255l10d4l2d4l2d4l2d4l2d4l2d4l2d4l2d4l2d4l2d4l2d4l2d6r290u4r2u4r2u4r2u4r2u4r2u4r2u4r2u4r2u4r2u4r2u4r2u4r2u4r2u2l5r5d30g25d5l291u5d5r291e25u6"
ERASE Tecla
END SUB

SUB Cuadro
CLS
COLOR Pl(7)
LOCATE 1: PRINT STRING$(80, "─")
LOCATE 3: PRINT STRING$(80, "─")
LOCATE 1: PRINT "┌"
LOCATE 1, 80: PRINT "┐"
LOCATE 3: PRINT "└"
LOCATE 3, 80: PRINT "┘"
LOCATE 20: PRINT STRING$(80, "─")
LOCATE 2: PRINT "│"
LOCATE 2, 80: PRINT "│"
COLOR Pl(3): LOCATE 2, 40 - LEN(CompletNom$) / 2: PRINT CompletNom$
COLOR 7
VIEW PRINT 1 TO 25
LOCATE 2, 20: COLOR Pl(3): PRINT "Indíce Alfabético De Comandos De MS-DOS": COLOR Pl(7), 0
LOCATE 3: PRINT "├"; STRING$(78, "─"); "┤"

FOR Rew = 4 TO 19
  LOCATE Rew, 1: PRINT "│"
  LOCATE Rew, 80: PRINT "│"
NEXT

LOCATE 20: PRINT "└"
LOCATE 20, 80: PRINT "┘"
LOCATE 21: COLOR Pl(9): PRINT "  ";: COLOR Pl(7): PRINT "- Mover cursor": COLOR Pl(7)
LOCATE 22: COLOR Pl(9): PRINT "Enter ";: COLOR Pl(7): PRINT "- Acceder a la información del comando": COLOR Pl(7)
LOCATE 23: COLOR Pl(9): PRINT "Esc   ";: COLOR Pl(7): PRINT "- Regresar": COLOR Pl(7)
END SUB

SUB Cursor
IF Mon$ = "C" THEN
   x = 100
   y = 100
   CALL Pantalla2(1)
   GET (x, y)-(x + 5, y + 5), Box(1)
   LINE (x, y)-(x + 5, y + 5), Pl(3), B
   PAINT (x + 2, y + 2), Pl(1), Pl(3)
   WHILE INKEY$ <> "": WEND
   DO
     DO
       Null$ = CHR$(0)
       A$ = INKEY$
       CALL Lugar
     LOOP UNTIL A$ = Null$ + CHR$(80) OR A$ = Null$ + CHR$(77) OR A$ = Null$ + CHR$(75) OR A$ = Null$ + CHR$(72) OR A$ = Null$ + CHR$(68) OR A$ = Null$ + CHR$(59) OR A$ = Null$ + CHR$(63) OR A$ = CHR$(27)

     IF A$ = Abajo$ AND y <= 335 THEN
       PUT (x, y), Box(1), PSET
       y = y + 5
       GET (x, y)-(x + 5, y + 5), Box(1)
       LINE (x, y)-(x + 5, y + 5), Pl(3), B
       PAINT (x + 2, y + 2), Pl(1), Pl(3)
     END IF

     IF A$ = Arriba$ AND y > 5 THEN
       PUT (x, y), Box(1), PSET
       y = y - 5
       GET (x, y)-(x + 5, y + 5), Box(1)
       LINE (x, y)-(x + 5, y + 5), Pl(3), B
       PAINT (x + 2, y + 2), Pl(1), Pl(3)
     END IF

     IF A$ = Derecha$ AND x < 630 THEN
       PUT (x, y), Box(1), PSET
       x = x + 5
       GET (x, y)-(x + 5, y + 5), Box(1)
       LINE (x, y)-(x + 5, y + 5), Pl(3), B
       PAINT (x + 2, y + 2), Pl(1), Pl(3)
     END IF

     IF A$ = Izquierda$ AND x > 4 THEN
       PUT (x, y), Box(1), PSET
       x = x - 5
       GET (x, y)-(x + 5, y + 5), Box(1)
       LINE (x, y)-(x + 5, y + 5), Pl(3), B
       PAINT (x + 2, y + 2), Pl(1), Pl(3)
     END IF

     IF A$ = Null$ + CHR$(59) THEN Ayuda
     IF A$ = Null$ + CHR$(63) THEN Biblioteca
     IF A$ = Null$ + CHR$(68) THEN
       IF Lug$ = "BotMon" THEN MonitorEstado
       IF MonEstado = 1 THEN
         IF Lug$ = "Turbo" THEN TurboEstado
         IF Lug$ = "Reset" THEN ResetEj
         IF Lug$ = "BotApaga" THEN CLS : END
       ELSE
         LOCATE 5, 12: PRINT "Prenda el Monitor!"
       END IF
     END IF

     IF A$ = CHR$(27) THEN END
   LOOP
END IF
END SUB

SUB EjemTec (TecEj$)
Ap = 14
Mer$ = "elfd teecladOS"
COLOR 2
IF TecEj$ = "CapsLock" THEN GOSUB Caps
IF TecEj$ = "Shift" THEN GOSUB Shi
IF TecEj$ = "BackSpace" THEN GOSUB Back
GOTO FinalDeSub

Back:
Ap = Ap - 1
LOCATE 20, 10: PRINT Mer$ + "_" + "               "
DO
  M$ = INKEY$
LOOP UNTIL M$ = CHR$(8)
Mer$ = MID$(Mer$, 1, Ap)
IF LEN(Mer$) <> 0 THEN GOTO Back

Back2:
LOCATE 20, 10: PRINT STRING$(50, " ")
Entrada$ = ""
LOCATE 20, 10: INPUT "", Entrada$
IF Entrada$ <> "El Teclado" THEN
  LOCATE 22: PRINT STRING$(50, " ")
  LOCATE 22: PRINT "Asegúrese de tipear bien !"
  SOUND 37, 2
  GOTO Back2
ELSE
  LOCATE 22: PRINT STRING$(50, " ")
  LOCATE 22: PRINT "Así se hace !"
  GOTO FinalDeSub
END IF
RETURN

Caps:
LOCATE 20, 10: PRINT STRING$(50, " ")
Entrada$ = ""
LOCATE 20, 10: INPUT "", Entrada$
IF Entrada$ = "" THEN GOTO Caps
IF LEN(Entrada$) > 25 THEN GOTO Caps
IF VAL(Entrada$) <> 0 THEN GOTO Caps
IF Entrada$ <> UCASE$(Entrada$) THEN
  LOCATE 22: PRINT STRING$(50, " ")
  LOCATE 22: PRINT "Mayúsculas solamente !"
  SOUND 37, 2
  GOTO Caps
ELSE
  LOCATE 22: PRINT STRING$(50, " ")
  LOCATE 22: PRINT "Muy Bien !"
  GOTO FinalDeSub
END IF
RETURN

Shi:
LOCATE 20, 10: PRINT STRING$(50, " ")
Entrada$ = ""
LOCATE 20, 10: INPUT "", Entrada$
IF Entrada$ <> "Dynamic Help" THEN
  LOCATE 22: PRINT STRING$(50, " ")
  LOCATE 22: PRINT "Asegúrese de tipear bien !"
  SOUND 37, 2
  GOTO Shi
ELSE
  LOCATE 22: PRINT STRING$(50, " ")
  LOCATE 22: PRINT "Correcto !"
  GOTO FinalDeSub
END IF
RETURN

FinalDeSub:
COLOR 7
END SUB

SUB Lugar
IF Mon$ = "C" THEN
  IF x > 555 AND x < 595 AND y > 139 AND y < 175 THEN Lug$ = "BotApaga"
  IF x < 350 AND y < 230 THEN Lug$ = "Monitor"
  IF x > 395 AND x < 620 AND y > 25 AND y < 40 THEN Lug$ = "Disketera"
  IF x > 520 AND x < 625 AND y > 110 AND y < 140 THEN Lug$ = "B-M"
  IF x > 380 AND x < 520 AND y > 100 AND y < 160 THEN Lug$ = "FalseDisk"
  IF x > 395 AND x < 420 AND y > 190 AND y < 215 THEN Lug$ = "Lock"
  IF x > 420 AND x < 445 AND y > 190 AND y < 215 THEN Lug$ = "Turbo"
  IF x > 445 AND x < 470 AND y > 190 AND y < 215 THEN Lug$ = "Reset"
  IF x > 470 AND x < 500 AND y > 180 AND y < 215 THEN Lug$ = "Display"
  IF x > 30 AND x < 300 AND y > 240 AND y < 315 THEN Lug$ = "Teclado"
  IF x > 385 AND x < 520 AND y > 220 AND y < 275 THEN Lug$ = "Sonido"
  IF x > 575 AND x < 625 AND y > 180 AND y < 275 THEN Lug$ = "Sonido"
  IF x > 400 AND x < 411 AND y > 180 AND y < 186 THEN Lug$ = "LuzLock"
  IF x > 425 AND x < 436 AND y > 180 AND y < 186 THEN Lug$ = "TurboLuz"
  IF x > 450 AND x < 461 AND y > 180 AND y < 186 THEN Lug$ = "ResetLuz"
  IF x > 380 AND x < 630 AND y > 55 AND y < 105 THEN Lug$ = "DiskMore"
  IF x > 410 AND x < 425 AND y > 15 AND y < 30 THEN Lug$ = "DisketeraLuz"
  IF x > 290 AND x < 296 AND y > 187 AND y < 198 THEN Lug$ = "MonLuz"
  IF x > 296 AND x < 325 AND y > 187 AND y < 201 THEN Lug$ = "BotMon"
  IF x > 545 AND x < 600 AND y > 10 AND y < 30 THEN Lug$ = "Palanca"

  SELECT CASE Lug$
    CASE IS = "BotApaga"
      LOCATE 22, 49: PRINT " Botón de encendido y apagado. "
      LOCATE 23, 49: PRINT " F10 para ejecutar y salir.    "
    CASE IS = "Disketera"
      LOCATE 22, 49: PRINT "    Ranura de diskettes 5¼.    "
      LOCATE 23, 49: PRINT "                               "
    CASE IS = "FalseDisk"
      LOCATE 22, 49: PRINT " Espacio para disketera de 3½. "
      LOCATE 23, 49: PRINT "                               "
    CASE IS = "B-M"
      LOCATE 22, 49: PRINT "La empresa más solvente se en- "
      LOCATE 23, 49: PRINT "cuentra a su total disposición "
    CASE IS = "Display"
      LOCATE 22, 49: PRINT "Reloj de «Display». Muestra la "
      LOCATE 23, 49: PRINT "velocidad de la máquina en Mhz."
    CASE IS = "Reset"
      LOCATE 22, 49: PRINT "  Botón de Reset. Reinicia el  "
      LOCATE 23, 49: PRINT "  sistemas. F10 Ejecuta.       "
    CASE IS = "Turbo"
      LOCATE 22, 49: PRINT "Botón TURBO. Hace variar la ve-"
      LOCATE 23, 49: PRINT "locidad en Mhz. F10 Ejecuta.   "
    CASE IS = "Lock"
      LOCATE 22, 49: PRINT "Llave que cierra el acceso pa- "
      LOCATE 23, 49: PRINT "ra el ingreso de instrucciones "
    CASE IS = "LuzLock"
      LOCATE 22, 49: PRINT "Luz que indica el funcionamien-"
      LOCATE 23, 49: PRINT "to de la computadora.          "
    CASE IS = "TurboLuz"
      LOCATE 22, 49: PRINT " Luz indicadora del estado del "
      LOCATE 23, 49: PRINT " botón Turbo.                  "
    CASE IS = "ResetLuz"
      LOCATE 22, 49: PRINT "Luz del disco duro. Se enciende"
      LOCATE 23, 49: PRINT "cuando leen o escriben datos.  "
    CASE IS = "DisketeraLuz"
      LOCATE 22, 49: PRINT " Luz de disketera. Se enciende "
      LOCATE 23, 49: PRINT " cuando se leen o graban datos."
    CASE IS = "Monitor"
      LOCATE 22, 49: PRINT " Monitor. Ir a biblioteca para "
      LOCATE 23, 49: PRINT " más detalles (F5).            "
    CASE IS = "MonLuz"
      LOCATE 22, 49: PRINT " Indica el estado del monitor: "
      LOCATE 23, 49: PRINT " encendido o apagado.          "
    CASE IS = "BotMon"
      LOCATE 22, 49: PRINT "Botón de encendido/apagado del "
      LOCATE 23, 49: PRINT "monitor. F10 Ejecuta.          "
    CASE IS = "Sonido"
      LOCATE 22, 49: PRINT "Ranuras para salida de sonido. "
      LOCATE 23, 49: PRINT "También las hay en el monitor. "
    CASE IS = "Teclado"
      LOCATE 22, 49: PRINT "Teclado. Varían sus tipos y te-"
      LOCATE 23, 49: PRINT "clas. (US Internacional, etc). "
    CASE IS = "DiskMore"
      LOCATE 22, 49: PRINT " Espacio para disketera de 5¼. "
      LOCATE 23, 49: PRINT "                               "
    CASE IS = "Palanca"
      LOCATE 22, 49: PRINT " Palanca que activa la cabeza  "
      LOCATE 23, 49: PRINT " lecto-grabadora de la unidad. "
    CASE ELSE
      LOCATE 22, 49: PRINT "F5 para ir a la biblioteca.    "
      LOCATE 23, 49: PRINT "F1 para desplegar ayuda.       "
  END SELECT
END IF
END SUB

SUB LugTeclas (LugTec$)
COLOR 31
IF LugTec$ = "CapsLock" THEN GOSUB CapsLock
IF LugTec$ = "NumLock" THEN GOSUB NumLock
IF LugTec$ = "Funcion" THEN GOSUB Funcion
IF LugTec$ = "Shift" THEN GOSUB Shift
IF LugTec$ = "Alt" THEN GOSUB Alt
IF LugTec$ = "Ctrl" THEN GOSUB Ctrl
IF LugTec$ = "Tabul" THEN GOSUB Tabul
IF LugTec$ = "BackSpace" THEN GOSUB BackSpace
IF LugTec$ = "PrintScr" THEN GOSUB PrintScr
GOTO FiniSubi

CapsLock:
LOCATE 6, 3: PRINT "┌────┐"
LOCATE 7, 3: PRINT "└────┘"
RETURN

NumLock:
LOCATE 5, 62: PRINT "┌──┬──┬──┐"
LOCATE 6, 62: PRINT "├──┼──┼──┤"
LOCATE 7, 62: PRINT "├──┼──┼──┤"
LOCATE 8, 62: PRINT "├──┴──┼──┤"
LOCATE 9, 62: PRINT "└─────┴──┘"
RETURN

Funcion:
LOCATE 2, 10: PRINT " ┌─┐┌─┐┌─┐┌─┐  ┌─┐┌─┐┌─┐┌─┐  ┌─┐┌─┐┌─┐┌─┐"
LOCATE 3, 10: PRINT " └─┘└─┘└─┘└─┘  └─┘└─┘└─┘└─┘  └─┘└─┘└─┘└─┘"
RETURN

Shift:
LOCATE 7, 3: PRINT "┌────┐"
LOCATE 8, 3: PRINT "└────┘"
LOCATE 7, 45: PRINT "┌────┐"
LOCATE 8, 45: PRINT "└────┘"
RETURN

Alt:
LOCATE 8, 10: PRINT "┌───┐"
LOCATE 9, 10: PRINT "└───┘"
LOCATE 8, 39: PRINT "┌───┐"
LOCATE 9, 39: PRINT "└───┘"
RETURN

Ctrl:
LOCATE 8, 6: PRINT "┌───┐"
LOCATE 9, 6: PRINT "└───┘"
LOCATE 8, 43: PRINT "┌───┐"
LOCATE 9, 43: PRINT "└───┘"
RETURN

Tabul:
LOCATE 5, 3: PRINT "┌───┐"
LOCATE 6, 3: PRINT "└───┘"
RETURN

BackSpace:
LOCATE 4, 45: PRINT "┌────┐"
LOCATE 5, 45: PRINT "└────┘"
RETURN

PrintScr:
LOCATE 2, 52: PRINT "┌─┐"
LOCATE 3, 52: PRINT "└─┘"
RETURN

FiniSubi:
COLOR 7
END SUB

SUB MonitorEstado
IF MonEstado = 1 THEN
   MonEstado = 2
   PRESET Pl(2), (297, 193)
   DRAW "bm297,193d6r3u6l3r1d6r1u6"
ELSE
   MonEstado = 1
   PRESET Pl(10), (297, 193)
   DRAW "bm297,193d6r3u6l3r1d6r1u6"
END IF
CALL Pantalla2(MonEstado)
END SUB

SUB Pantalla2 (Mode)
IF Mode = 1 THEN
   LINE (10, 10)-(PanDer, PanAba), 0, BF
   LOCATE 2, 3: PRINT DATE$
   LOCATE 3, 3: PRINT TIME$
   LOCATE 4, 3: SHELL "chdir>Dir.tmp"
   OPEN "dir.tmp" FOR INPUT AS #1
   LINE INPUT #1, Ruta$
   LOCATE 4, 3: PRINT Ruta$
   LOCATE 4, 3 + LEN(Ruta$): PRINT ">_"
   CLOSE #1
ELSE
   LINE (10, 10)-(PanDer, PanAba), 0, BF
END IF
END SUB

SUB ResetEj
CALL Pantalla2(2)
LOCATE 2, 3: PRINT "AMIBIOS(C)1992 American gatrends Inc.,"

FOR e = 1 TO 1024 STEP 70
  LOCATE 4, 3: PRINT e
  SOUND 32767, .3
  SOUND 300, .2
NEXT

LOCATE 4, 3: PRINT "1024 KB OK"
LOCATE 13, 3: PRINT "American Megatrends Inc., (C)1992"
LOCATE 2, 53: COLOR Pl(12), 0: PRINT "▄";: SLEEP 1: COLOR Pl(4), 0: LOCATE 2, 53: PRINT "▄"
SOUND 900, 4
CALL Pantalla2(2)
COLOR Pl(7)
LOCATE 2, 3: PRINT "╔"; STRING$(38, "═"); "╗"
LOCATE 3, 3: PRINT "║ AMIBIOS (C) American Megatrends Inc.,║"
LOCATE 4, 3: PRINT "╠"; STRING$(19, "═"); "╤"; STRING$(18, "═"); "╣"
LOCATE 5, 3: PRINT "║ Main Ps: 80386DX  │Conv. Mem: 640 Kb ║"
LOCATE 6, 3: PRINT "║ Nums Ps: None     │Ext. Mem: 2972 Kb ║"
LOCATE 7, 3: PRINT "║ Floppy a: 1,2Mb 5¼│Hard C: type: 47  ║"
LOCATE 8, 3: PRINT "║ Floppy b: None    │Hard D: type: None║"
LOCATE 9, 3: PRINT "╚"; STRING$(19, "═"); "╧"; STRING$(18, "═"); "╝"
LOCATE 10, 3: PRINT "128 KB Cache memory"

FOR e = 1 TO 100
  PRESET 12, (456, 185): DRAW "bm456,185r8d3l8u3"
  PAINT (457, 186), 12
  PRESET 4, (456, 185): DRAW "bm456,185r8d3l8u3"
  PAINT (457, 186), 4
  SOUND 32767, .1
  SOUND 100, .1
  IF e = 120 THEN SOUND 32767, 6
NEXT

CALL Pantalla2(2)
CALL Pantalla2(1)
END SUB

SUB SelectMon
CLS
DO
  LOCATE 3
  PRINT "  ┌──\   ┬  \   ┬  ┌───┐  ┌\  /┐  ┬  ┌───\          ┬   ┬  ┌────  ┬      ┌───┐"
  PRINT "  │   │  │  │\  │  │   │  │ \/ │  │  │              │   │  │      │      │   │"
  PRINT "  │   │  │  │ \ │  ├───┤  │    │  │  │              ├───┤  ├───   │      ├───┘"
  PRINT "  │   │  │  │  \│  │   │  │    │  │  │              │   │  │      │      │    "
  PRINT "  └──/   ┴  ┴   \  ┴   ┴  ┴    ┴  ┴  └───/          ┴   ┴  └────  └────  ┴    "
  LOCATE 9
  PRINT "                  ┌─────────────────────────────────────────┐"
  PRINT "                  │                                         │"
  PRINT "                  │    R e s p o n d a   s e g ú n   l a    │"
  PRINT "                  │                                         │"
  PRINT "                  │    p l a c a   d e l   m o n i t o r    │"
  PRINT "                  │                                         │"
  PRINT "                  │    q u e  p o s e e :                   │"
  PRINT "                  │                                         │"
  PRINT "                  │                                         │"
  PRINT "                  │    < ";: COLOR 15: PRINT "C";: COLOR 7: PRINT "olor >       < ";: COLOR 15: PRINT "M";: COLOR 7: PRINT "onocromático >    │"
  PRINT "                  └─────────────────────────────────────────┘"
  PRINT
  PRINT
  PRINT "                 Copyright (C) 1994 by Bal-Mar Software Inc. "
  COLOR 7, 0
  Mon$ = INKEY$
  Mon$ = UCASE$(Mon$)
LOOP UNTIL Mon$ = "C" OR Mon$ = "M" OR Mon$ = CHR$(27)

IF Mon$ = CHR$(27) THEN CLS : END
OPEN "setup.dat" FOR RANDOM AS #1
PUT #1, 1, Mon$
CLOSE #1
CLS
END SUB

SUB Teclado
DIM Tec$(12)
WHILE INKEY$ <> "": WEND
SCREEN 0
BLOAD "Teclado.bsv"
Tec$(1) = "Mediante el@Teclado%se ingresan los comando, ya sea desde el promptuario del  "
Tec$(2) = "DOS o de cualquier otro lugar. Por eso se dice que el teclado es un perisfé-  "
Tec$(3) = "rico de entrada. Existen otros perisféricos de entrada, como ser el#Mouse%(o  "
Tec$(4) = "Ratón) que navega por la pantalla, o los «scanners».                          "
Tec$(6) = "Los teclados se distribuyen en zonas, por ejemplo:!El teclado numérico%, las  "
Tec$(7) = "#teclas de función,%etc. Posteriormente se estudiarán cada una de las zonas.  "
Tec$(11) = "Presione!ENTER%para seguir o ESC Salir.                                      "
GOSUB PrintTec


Actual$ = "Shift"
GOSUB Espera
Tec$(2) = "Empezaremos con la tecla$Shift:%Esta tecla es utilizada para escribir textos  "
Tec$(3) = "en@Mayúscula%; sólo se debe mantener presionada la tecla Shift, y tipear las  "
Tec$(4) = "teclas deseadas.                                                              "
Tec$(6) = "Si la tecla Shift es presionada cuando la tecla#Caps Lock% está activada, se  "
Tec$(7) = "escribirá texto en!Minúscula%.                                                "
Tec$(11) = "Presione!ENTER%para seguir o ESC Salir."
GOSUB PrintTec
GOSUB Espera
Tec$(1) = "En el teclado hay dos teclas!Shift% que pueden verse resaltadas en el gráfi-  "
Tec$(2) = "co del teclado.                                                               "
Tec$(4) = "Veamos un simple ejemplo del uso de esta tecla, para darla por comprendida:   "
Tec$(6) = "Tipee@Dynamic Help%"
Tec$(9) = "  ────"
GOSUB PrintTec
EjemTec "Shift"


Actual$ = "CapsLock"
GOSUB Espera
Tec$(1) = "La Tecla$Caps Lock:% Esta tecla es usada para escribir textos en mayúsculas.  "
Tec$(2) = "Sólo se debe presionar una vez la tecla#Caps Lock% y se encenderá una luz de  "
Tec$(3) = "color verde. Luego escriba las letras deseadas, y cuando quiera volver a es-  "
Tec$(4) = "cribir en minúsculas, presione Caps Lock y la luz desaparecerá.               "
Tec$(6) = "Si se presiona la tecla@SHIFT%, cuando Caps Lock está activada, se escribirá  "
Tec$(7) = "en^Minúsculas%.                                                               "
Tec$(11) = "Presione!ENTER%para seguir o ESC Salir.                                      "
GOSUB PrintTec
GOSUB Espera
Tec$(1) = "Si#Caps Lock%está encendida la luz lo indicará en el ángulo superior derecho  "
Tec$(2) = "del teclado, como lo muestra el ejemplo:                                      "
Tec$(3) = "                            ┌─────┬─────┬─────┐"
Tec$(4) = "                            │══▄══│══▄══│══▄══│"
Tec$(5) = "                            └─────┴─────┴─────┘"
Tec$(6) = "Ahora realicemos un pequeño ejemplo, para saber si lo explicado fue entendi-  "
Tec$(7) = "do. Escriba sólo con mayúsculas un nombre (el suyo, por ejemplo).             "
Tec$(9) = "  ───"
GOSUB PrintTec
LOCATE 15, 38: COLOR Pl(10): PRINT "▄";: COLOR 7
EjemTec "CapsLock"


Actual$ = "NumLock"
GOSUB Espera
Tec$(1) = "Seguiremos con la tecla$Num Lock:%Esta tecla sirve para activar la parte de-  "
Tec$(2) = "recha del teclado, o sea la zona del!Teclado numérico%:                       "
Tec$(4) = "  ┌───┬───┬───┐     @1% Fin"
Tec$(5) = "  │ 7 │ 8 │ 9 │     @2% Flecha Abajo"
Tec$(6) = "  ├───┼───┼───┤     @3% Página Abajo             0 Ins  Insertar"
Tec$(7) = "  │ 4 │ 5 │ 6 │     @4% Flecha Izquierda         . Del  Eliminar"
Tec$(8) = "  ├───┼───┼───┤     @5% Cinco"
Tec$(9) = "  │ 1 │ 2 │ 3 │     @6% Flecha Derecha"
Tec$(10) = "  ├───┴───┼───┤     @7% Principio"
Tec$(11) = "  │ 0 Ins │Del│     @8% Flecha Arriba"
Tec$(12) = "  └───────┴───┘     @9% Página Arriba"
GOSUB PrintTec


Actual$ = "BackSpace"
GOSUB Espera
Tec$(1) = "La tecla$Backspace:%Backspace significa Retroceso, por lo que le será senci-  "
Tec$(2) = "llo deducir el uso de esta tecla. Al ser presionada,!Backspace% retrocede un  "
Tec$(3) = "espacio, borrando el carácter que este a su paso.                             "
Tec$(5) = "Su uso no es nada complejo, pero aun así, un ejemplo no vendrá nada mal. Por  "
Tec$(6) = "favor, elimine los caracteres mal escritos, y usando la tecla!Shift%o la te-  "
Tec$(7) = "cla Caps Lock, escriba@El Teclado%, correctamente:                            "
Tec$(9) = "  ────                                                                       "
Tec$(11) = ""
Tec$(12) = ""
GOSUB PrintTec
EjemTec "BackSpace"


Actual$ = "Tabul"
GOSUB Espera
Tec$(1) = "La tecla$Tab:% Como su nombre lo indica, esta es la tecla «tabuladora», y su  "
Tec$(2) = "función es similar al Tabulador de las máquinas de escribir: La tecla se en-  "
Tec$(3) = "carga de avanzar espacios previamente configurados por el usuario. Ejemplo:   "
Tec$(5) = "Usted desea escribir una poesía, y que todos los versos empiecen en el espa-  "
Tec$(6) = "cio 25. Lo que debe hacer es asignarle a!Tab%25 espacios:                     "
Tec$(7) = "Tab@─────────────────────┐%                                                   "
Tec$(8) = "@%                       En el cielo las estrellas                           "
Tec$(9) = "Posición del cursor "
Tec$(10) = ""
Tec$(11) = "Tab (Se ubica aquí)@───%en el campo las espinas"
Tec$(12) = "                        ( y en el medio de mi pecho la^República Argentina%) "
GOSUB PrintTec


Actual$ = "Funcion"
GOSUB Espera
Tec$(1) = "Sigamos con otra sección: las$Teclas de función:% Están ubicadas en la parte  "
Tec$(2) = "superior del teclado y van de^F1 a F12%. Se utilizan para almacenar diferen-  "
Tec$(3) = "tes funciones en cada programa, es decir que el programador le asigna a cada  "
Tec$(4) = "tecla una función específica que resultará diferente a la función de la mis-  "
Tec$(5) = "ma tecla en otros programas."
Tec$(7) = "Sin embargo, en la mayoría de programas la tecla#F1%se usa para pedir ayuda,  "
Tec$(8) = "y aunque no existe ninguna norma sobre esto, es un estándar el uso de F1 pa-  "
Tec$(9) = "ra la obtención de información como ayuda adicional.                          "
Tec$(11) = "Presione!ENTER%para seguir o ESC Salir.                                      "
Tec$(12) = ""
GOSUB PrintTec


Actual$ = "Ctrl"
GOSUB Espera
Tec$(1) = "Las teclas$Control (Ctrl):%Están situadas en la parte inferior derecha e iz-  "
Tec$(2) = "quierda del teclado, y se usan para funciones especiales.                     "
Tec$(4) = "Estas teclas, al igual que las teclas de función, abarcan funciones especia-  "
Tec$(5) = "les en los programa, que pueden ser usadas mediante!convinaciones de teclas.% "
Tec$(6) = "Por ejemplo, supongamos que un programa usa la combinación^Ctrl + X%para sa-  "
Tec$(7) = "lir del mismo. En este caso se mantiene presionada la tecla Ctrl, y luego se  "
Tec$(8) = "pulsa la X.  Una de las combinaciones más usadas, fuera o dentro de los pro-  "
Tec$(9) = "gramas, es @Ctrl + Alt + Del%, que sirve para reiniciar el sistema.           "
Tec$(11) = "Presione!ENTER%para seguir o ESC Salir.                                      "
GOSUB PrintTec


Actual$ = "Alt"
GOSUB Espera
Tec$(1) = "La tecla$Alt:% Esta tecla ejecuta funciones al igual que la tecla Ctrl, pero  "
Tec$(2) = "presenta una función importantisíma: trabaja con caracteres extendidos ASCII  "
Tec$(3) = "¿ Qué es todo esto ?  Veamos:                                                 "
Tec$(4) = "Este es un caracter @c%                                                      "
Tec$(5) = "Este es un caracter extendido @▓%                                            "
Tec$(7) = "Todas las letras, números, y signos de puntuación, son!caracteres%. Según el  "
Tec$(8) = "el tipo de teclado que posea, tendrá 94 caracteres disponibles, y 34 no dis-  "
Tec$(9) = "ponibles a menos que se use@Alt.% Al conjunto de esos 128 caracteres, se los  "
Tec$(10) = "llama los#Caracteres Regulares%que presenta ASCII.                           "
Tec$(12) = "Pero aún hay más caracteres...    Presione!ENTER%                            "
GOSUB PrintTec
GOSUB Espera
Tec$(1) = " ... Son los#Caracteres Extendidos%de ASCII, los cuales únicamente se pueden  "
Tec$(2) = "graficar con la tecla$Alt.%Para usar estos caracteres, presione la tecla Alt  "
Tec$(3) = "más un número del TECLADO NUMERICO, que puede ser del 0 al 255. Del 0 al 127  "
Tec$(4) = "son los caracters Regulares, y del 128 al 255 son los caracteres Extendidos.  "
Tec$(6) = "Por ejemplo, para utilizar el caracter ▓, use^ALT + 178%.                     "
Tec$(7) = "Recuerde que debe mantener apretada la tecla Alt, mientras el Nº es escrito,  "
Tec$(8) = "y que la tecla@Num Lock%debe estar desactivada.                               "
Tec$(11) = "Presione!ENTER%para ver la lista de caracteres extendidos.                   "
Tec$(12) = ""
GOSUB PrintTec
GOSUB Espera
Tec$(1) = "128 Ç 139 ï 150 û 161 í  172 ¼  183 ╖  194 ┬  205 ═  216 ╪  227 π  238 ε 249 ò"
Tec$(2) = "129 ü 140 î 151 ù 162 ó  173 ¡  184 ╕  195 ├  206 ╬  217 ┘  228 Σ  239 ∩ 250 û"
Tec$(3) = "130 é 141 ì 152 ÿ 163 ú  174 «  185 ╣  196 ─  207 ╧  218 ┌  229 σ  240 ≡ 251 √"
Tec$(4) = "131 â 142 Ä 153 Ö 164 ñ  175 »  186 ║  197 ┼  208 ╨  219 █  230 µ  241 ± 252 ⁿ"
Tec$(5) = "132 ä 143 Å 154 Ü 165 Ñ  176 ░  187 ╗  198 ╞  209 ╤  220 ▄  231 τ  242 ≥ 253 ²"
Tec$(6) = "133 à 144 É 155 ¢ 166 ª  177 ▒  188 ╝  199 ╟  210 ╥  221 ▌  232 Φ  243 ≤ 254 ■"
Tec$(7) = "134 å 145 æ 156 £ 167 º  178 ▓  189 ╜  200 ╚  211 ╙  222 ▐  233 Θ  244 ⌠ 255"
Tec$(8) = "135 ç 146 Æ 157 ¥ 168 ¿  179 │  190 ╛  201 ╔  212 ╘  223 ▀  234 Ω  245 ⌡"
Tec$(9) = "136 ê 147 ô 158 ª 169 ⌐  180 ┤  191 ┐  202 ╩  213 ╒  224 α  235 δ  246 ÷"
Tec$(10) = "137 ë 148 ö 159 ƒ 170 ¬  181 ╡  192 └  203 ╦  214 ╓  225 ß  236 ∞  247 ≈"
Tec$(11) = "138 è 149 ò 160 á 171 ½  182 ╢  193 ┴  204 ╠  215 ╫  226 Γ  237 φ  248 °"
GOSUB PrintTec


Actual$ = "PrintScr"
GOSUB Espera
Tec$(1) = "Por último, el turno es para la tecla$Print Screen:%La función de esta tecla  "
Tec$(2) = "no es ni más ni menos que la de imprimir una pantalla con letras o gráficos.  "
Tec$(3) = "Para que se pueda imprimir una pantalla con gráficos, se debe usar el coman-  "
Tec$(4) = "do@GRAPHICS%del DOS.                                                          "
Tec$(6) = "Sin embargo, la tecla^Print Screen,%no puede imprimir cualquier tipo de pan-  "
Tec$(7) = "tallas. ¿ Cómo sabe ud. si una determinada pantalla puede ser impresa o no ?  "
Tec$(8) = "Sólo existe una manera: probándolo.  Si al pulsar la tecla se escucha un so-  "
Tec$(9) = "nido, usted no podrá imprimir la pantalla."
Tec$(11) = "Presione!ENTER%para seguir o ESC Salir."
GOSUB PrintTec
GOSUB Espera
GOTO FinTec


Espera:
DO
  DO
    Ask$ = INKEY$
  LOOP UNTIL Ask$ = CHR$(13) OR Ask$ = CHR$(27)

  IF Ask$ = CHR$(13) THEN
    BLOAD "Teclado.bsv"
    CLR
    LugTeclas Actual$
    RETURN
  END IF
  IF Ask$ = CHR$(27) THEN CLS : END
LOOP


PrintTec:
SOUND 37, 2
B = 11
FOR R = 1 TO UBOUND(Tec$)
  B = B + 1
  LOCATE B, 1
  IF INSTR(Tec$(R), "%") <> 0 THEN
     IF INSTR(Tec$(R), "!") <> 0 THEN SelCol = Pl(12): Cad$ = "!"
     IF INSTR(Tec$(R), "@") <> 0 THEN SelCol = Pl(3): Cad$ = "@"
     IF INSTR(Tec$(R), "#") <> 0 THEN SelCol = Pl(9): Cad$ = "#"
     IF INSTR(Tec$(R), "$") <> 0 THEN SelCol = Pl(15): Cad$ = "$"
     IF INSTR(Tec$(R), "^") <> 0 THEN SelCol = Pl(13): Cad$ = "^"
     ColCol = INSTR(Tec$(R), Cad$)
     DesCol = INSTR(Tec$(R), "%")
     Pri$ = MID$(Tec$(R), 1, ColCol - 1)
     Seg$ = MID$(Tec$(R), ColCol + 1, DesCol - ColCol - 1)
     Ter$ = MID$(Tec$(R), DesCol + 1)
     PRINT Pri$; " ";: COLOR SelCol
     IF INSTR(Tec$(R), Cad$) = 1 THEN
        LOCATE B, 1: PRINT Seg$; " ";
     ELSE
        PRINT Seg$; " ";
     END IF
     COLOR 7: PRINT Ter$
  ELSE
     PRINT Tec$(R)
     COLOR Pl(7)
  END IF
NEXT
RETURN


FinTec:
ERASE Tec$
COLOR 7
CLS
IF Mon$ = "C" THEN SCREEN 9 ELSE SCREEN 3
CALL Computer
LOCATE 2, 2: PRINT " Seleccione el tema que desee con las te_"
LOCATE 3, 2: PRINT " clas de cursor , y  presione  la tecla"
LOCATE 4, 2: PRINT " ENTER cuando esté listo.                "
COLOR 15, 0
LOCATE 6, 5: PRINT " El DOS     "
COLOR 7, 0
LOCATE 7, 5: PRINT " El Teclado "
LOCATE 8, 5: PRINT " El Monitor "
LOCATE 11, 3: PRINT "Presione Esc para "; VariableTipo$
END SUB

SUB TurboEstado
IF TurEst = 0 THEN
  PRESET Pl(6), (431, 185): DRAW "bm431,185r8d3l8u3"
  LOCATE 15, 61: PRINT "20"
  PAINT (432, 186), 6
  TurEst = 1
ELSE
  TurEst = 0
  PRESET Pl(14), (431, 185): DRAW "bm431,185r8d3l8u3"
  LOCATE 15, 61: PRINT "25"
  PAINT (432, 186), 14
END IF
END SUB