DECLARE SUB DoCulo (dado!)
DECLARE SUB Fes (NomGan$, NomPer$, NP1!, NP2!)
DECLARE SUB Anotar ()
DECLARE SUB Rand (Uno!, dos!, tres!, Cua!, Cin!)
DECLARE SUB Present ()
DECLARE SUB CambiarDados ()
DECLARE SUB Verif (Est1$, Est2$, Est3$, Est4$, Est5$)
DECLARE SUB Ayuda ()
DECLARE SUB Cursor ()
DECLARE SUB Tirada ()
DECLARE SUB Tablero ()

DIM SHARED Nom1$, Nom2$, Player$, Pl, d(5), EstadoA$, EstadoB$
DIM SHARED EstadoC$, EstadoD$, EstadoE$, EstadoF$, NumTir, Abajo$, Arriba$
DIM SHARED a$(23), b$(23), Cul, Culo$, ResCul$

CLS : SCREEN 0: COLOR 3
LOCATE 1, 1: PRINT "█"

IF SCREEN(1, 1, 3) = 3 THEN
  MT$ = "Col"
ELSE
  MT$ = "Neg"
END IF

Null$ = CHR$(0)
Abajo$ = Null$ + CHR$(80)
Arriba$ = Null$ + CHR$(72)
CLS
Present

Ini:
CLS
IF MT$ = "Col" THEN
  WIDTH 40
ELSE
  WIDTH 80
END IF

COLOR 1: LOCATE 1, 4: PRINT "───";:
COLOR 9: PRINT "──═══";:
COLOR 10: PRINT "G";
COLOR 9: PRINT "═";
COLOR 10: PRINT "E";
COLOR 9: PRINT "═";
COLOR 10: PRINT "N";
COLOR 9: PRINT "═";
COLOR 10: PRINT "E";
COLOR 9: PRINT "═";
COLOR 10: PRINT "R";
COLOR 9: PRINT "═";
COLOR 10: PRINT "A";
COLOR 9: PRINT "═";
COLOR 10: PRINT "L";
COLOR 9: PRINT "═";
COLOR 10: PRINT "A";
COLOR 9: PRINT "═══──";
COLOR 1: PRINT "───"
COLOR 7
LOCATE 22: PRINT "(C) Copyright 1994";: COLOR 3: PRINT " ┌┐ ";: COLOR 7: PRINT "Baltazar Birnios"
LOCATE 23: PRINT "Bal - Mar Software";: COLOR 3: PRINT " └┘";: COLOR 7: PRINT " Mariano Birnios."
LOCATE 4: PRINT "Nombre Jugador 1 (";: COLOR 13: PRINT "3";: COLOR 7: PRINT " Letras):    .-"
COLOR 3: LOCATE 4, 30: INPUT "", Nom1$

IF LEN(Nom1$) > 3 OR VAL(Nom1$) <> 0 OR Nom1$ = "" THEN GOTO Ini

Ini2:
COLOR 7
LOCATE 6: PRINT "Nombre Jugador 2 (";: COLOR 13: PRINT "3";: COLOR 7: PRINT " Letras):    .-      "
COLOR 3: LOCATE 6, 30: INPUT "", Nom2$

IF LEN(Nom2$) > 3 OR VAL(Nom2$) <> 0 OR Nom2$ = "" THEN GOTO Ini2

Nom1$ = UCASE$(Nom1$)
Nom2$ = UCASE$(Nom2$)
COLOR 7
LOCATE 8: PRINT "Querés jugar con Culo <S/N> ?";: COLOR 23: PRINT " _         "

DO
  s$ = INKEY$
  s$ = UCASE$(s$)
LOOP UNTIL s$ = "S" OR s$ = "N"

ResCul$ = s$
COLOR 3: LOCATE 8, 31: PRINT s$: SLEEP .6
CLS

FOR x = 1 TO 15
  COLOR 2
  LOCATE x: PRINT STRING$(19, "▓")
NEXT

Player$ = Nom1$
Pl = 1
CALL Tablero

LOCATE 2, 2: PRINT "┌───┐"
LOCATE 3, 2: PRINT "│";: COLOR 12: PRINT " A";: COLOR 7: PRINT " │"
LOCATE 4, 2: PRINT "└───┘"
LOCATE 2, 14: PRINT "┌───┐"
LOCATE 3, 14: PRINT "│";: COLOR 9: PRINT " B";: COLOR 7: PRINT " │"
LOCATE 4, 14: PRINT "└───┘"
LOCATE 7, 8: PRINT "┌───┐"
LOCATE 8, 8: PRINT "│";: COLOR 14: PRINT " C";: COLOR 7: PRINT " │"
LOCATE 9, 8: PRINT "└───┘"
LOCATE 12, 2: PRINT "┌───┐"
LOCATE 13, 2: PRINT "│";: COLOR 10: PRINT " D";: COLOR 7: PRINT " │"
LOCATE 14, 2: PRINT "└───┘"
LOCATE 12, 14: PRINT "┌───┐"
LOCATE 13, 14: PRINT "│";: COLOR 3: PRINT " E";: COLOR 7: PRINT " │"
LOCATE 14, 14: PRINT "└───┘"

CALL Cursor

DEFSNG A-Z
SUB Anotar
WHILE INKEY$ <> "": WEND
CLS
LOCATE 9, 26: PRINT "<BARRA> = Anota"
COLOR 2: LOCATE 9, 27: PRINT "BARRA": COLOR 7
LOCATE 10, 26: PRINT "<ESC> = Termina"
COLOR 2: LOCATE 10, 27: PRINT "ESC"
COLOR 7
Suma1 = VAL(a$(3)) + VAL(a$(5)) + VAL(a$(7)) + VAL(a$(9)) + VAL(a$(11)) + VAL(a$(13)) + VAL(a$(15)) + VAL(a$(17)) + VAL(a$(19)) + VAL(a$(21)) + VAL(a$(23))
Suma2 = VAL(b$(3)) + VAL(b$(5)) + VAL(b$(7)) + VAL(b$(9)) + VAL(b$(11)) + VAL(b$(13)) + VAL(b$(15)) + VAL(b$(17)) + VAL(b$(19)) + VAL(b$(21)) + VAL(b$(23))
LOCATE 12, 26: PRINT Nom1$;: COLOR 12: PRINT Suma1: COLOR 7
LOCATE 13, 26: PRINT Nom2$;: COLOR 12: PRINT Suma2
COLOR 7
LOCATE 1, 10: PRINT Nom1$
LOCATE 1, 20: PRINT Nom2$
COLOR 7: LOCATE 3, 3: PRINT "1  =   ";: COLOR 3: PRINT a$(3)
COLOR 7: LOCATE 5, 3: PRINT "2  =   ";: COLOR 3: PRINT a$(5)
COLOR 7: LOCATE 7, 3: PRINT "3  =   ";: COLOR 3: PRINT a$(7)
COLOR 7: LOCATE 9, 3: PRINT "4  =   ";: COLOR 3: PRINT a$(9)
COLOR 7: LOCATE 11, 3: PRINT "5  =   ";: COLOR 3: PRINT a$(11)
COLOR 7: LOCATE 13, 3: PRINT "6  =   ";: COLOR 3: PRINT a$(13)
COLOR 7: LOCATE 15, 3: PRINT "E  =   ";: COLOR 3: PRINT a$(15)
COLOR 7: LOCATE 17, 3: PRINT "F  =   ";: COLOR 3: PRINT a$(17)
COLOR 7: LOCATE 19, 3: PRINT "P  =   ";: COLOR 3: PRINT a$(19)
COLOR 7: LOCATE 21, 3: PRINT "G  =   ";: COLOR 3: PRINT a$(21)
COLOR 7: LOCATE 23, 3: PRINT "DG =   ";: COLOR 3: PRINT a$(23)
COLOR 3
LOCATE 3, 20: PRINT b$(3)
LOCATE 5, 20: PRINT b$(5)
LOCATE 7, 20: PRINT b$(7)
LOCATE 9, 20: PRINT b$(9)
LOCATE 11, 20: PRINT b$(11)
LOCATE 13, 20: PRINT b$(13)
LOCATE 15, 20: PRINT b$(15)
LOCATE 17, 20: PRINT b$(17)
LOCATE 19, 20: PRINT b$(19)
LOCATE 21, 20: PRINT b$(21)
LOCATE 23, 20: PRINT b$(23)
COLOR 7
w = 3

DO
  IF J$ = "S" THEN EXIT DO
     DO
       s$ = INKEY$
       LOCATE w, 16
       IF Pl = 1 THEN : PRINT "": Coll = 10
       IF Pl = 2 THEN : PRINT "": Coll = 20
     LOOP UNTIL s$ = Abajo$ OR s$ = Arriba$ OR s$ = CHR$(27) OR s$ = CHR$(32) OR s$ = CHR$(13)
 
     IF s$ = CHR$(27) THEN END

     IF s$ = Abajo$ THEN
       LOCATE w, 16: PRINT " "
       IF w = 23 THEN w = 3 ELSE w = w + 2
     END IF

     IF s$ = Arriba$ THEN
       LOCATE w, 16: PRINT " "
       IF w = 3 THEN w = 23 ELSE w = w - 2
     END IF

     IF s$ = CHR$(32) THEN
     Pun$ = ""
     LOCATE w, Coll: PRINT "    "

     DO
       LOCATE w, Coll
       PRINT Pun$;: COLOR 23: PRINT "_ ";: COLOR 7
       Q$ = INKEY$
       SELECT CASE Q$
         CASE "0" TO "9"
           Pun$ = Pun$ + Q$
           IF LEN(Pun$) > 3 THEN LOCATE w, Coll: PRINT "    ": Pun$ = ""
         CASE CHR$(8)
           IF LEN(Pun$) <> 0 THEN Pun$ = MID$(Pun$, 1, LEN(Pun$) - 1)
         CASE CHR$(13)
           LOCATE w, Coll: PRINT Pun$ + " "
           IF Pl = 1 THEN a$(w) = Pun$
           IF Pl = 2 THEN b$(w) = Pun$
           LOCATE 3, 26: PRINT "Anotó bien";: COLOR 12: PRINT " ?"
           COLOR 7: LOCATE 5, 26: PRINT "<";: COLOR 3: PRINT "N";: COLOR 7: PRINT "> Corregir"
           LOCATE 6, 26: PRINT "<";: COLOR 3: PRINT "S";: COLOR 7: PRINT "> Seguir"
           DO
             J$ = INKEY$
             J$ = UCASE$(J$)
           LOOP UNTIL J$ = "S" OR J$ = "N"
           IF J$ = "N" THEN
             IF Pl = 1 THEN a$(w) = ""
             IF Pl = 2 THEN b$(w) = ""
             LOCATE w, Coll: PRINT "   "
             LOCATE 3, 26: PRINT "               "
             LOCATE 5, 26: PRINT "               "
             LOCATE 6, 26: PRINT "               "
           END IF
           EXIT DO
       END SELECT
     LOOP
  END IF
LOOP

Suma1 = VAL(a$(3)) + VAL(a$(5)) + VAL(a$(7)) + VAL(a$(9)) + VAL(a$(11)) + VAL(a$(13)) + VAL(a$(15)) + VAL(a$(17)) + VAL(a$(19)) + VAL(a$(21)) + VAL(a$(23))
Suma2 = VAL(b$(3)) + VAL(b$(5)) + VAL(b$(7)) + VAL(b$(9)) + VAL(b$(11)) + VAL(b$(13)) + VAL(b$(15)) + VAL(b$(17)) + VAL(b$(19)) + VAL(b$(21)) + VAL(b$(23))
LOCATE 12, 26: PRINT Nom1$;: COLOR 12: PRINT Suma1: COLOR 7
LOCATE 13, 26: PRINT Nom2$;: COLOR 12: PRINT Suma2

FOR se = 3 TO 23 STEP 2
  IF LEN(a$(se)) = 0 THEN Ganador$ = "No"
  IF LEN(b$(se)) = 0 THEN Ganador$ = "No"
NEXT

IF Suma1 > Suma2 THEN NomGan$ = Nom1$: NomPer$ = Nom2$: Su1 = Suma1: Su2 = Suma2
IF Suma2 > Suma1 THEN NomGan$ = Nom2$: NomPer$ = Nom1$: Su1 = Suma2: Su2 = Suma1
IF Suma1 = Suma2 THEN NomGan$ = "Empate": Su1 = Suma1: Su2 = Suma2
IF Ganador$ <> "No" THEN Fes NomGan$, NomPer$, Su1, Su2
CLS

FOR x = 1 TO 15
  COLOR 2
  LOCATE x: PRINT STRING$(19, "▓")
NEXT

CALL Tablero

LOCATE 2, 2: PRINT "┌───┐"
LOCATE 3, 2: PRINT "│";: COLOR 12: PRINT " A";: COLOR 7: PRINT " │"
LOCATE 4, 2: PRINT "└───┘"
LOCATE 2, 14: PRINT "┌───┐"
LOCATE 3, 14: PRINT "│";: COLOR 9: PRINT " B";: COLOR 7: PRINT " │"
LOCATE 4, 14: PRINT "└───┘"
LOCATE 7, 8: PRINT "┌───┐"
LOCATE 8, 8: PRINT "│";: COLOR 14: PRINT " C";: COLOR 7: PRINT " │"
LOCATE 9, 8: PRINT "└───┘"
LOCATE 12, 2: PRINT "┌───┐"
LOCATE 13, 2: PRINT "│";: COLOR 10: PRINT " D";: COLOR 7: PRINT " │"
LOCATE 14, 2: PRINT "└───┘"
LOCATE 12, 14: PRINT "┌───┐"
LOCATE 13, 14: PRINT "│";: COLOR 3: PRINT " E";: COLOR 7: PRINT " │"
LOCATE 14, 14: PRINT "└───┘"
Pl = Pl + 1

FOR Cd = 1 TO 5
  d(Cd) = 0
NEXT

NumTir = 0
END SUB

SUB Ayuda
WIDTH 80
CLS
LOCATE 1, 36: COLOR 15: PRINT "GENERALA": COLOR 7
PRINT
PRINT
PRINT "Para empezar, se deben tener en cuenta los conceptos básicos de la generala."
PRINT "Se juega con 5 dados y un cubilete (o conmigo). Se hacen tres tiradas; en la"
PRINT "primera se tiran todos los dados, en la segunda y tercera, sólo se cambian los"
PRINT "dados que no sirven. La segunda y tercera tirada no es necesaria, si considera"
PRINT "que ya formó el juego que quería."
PRINT
PRINT
PRINT
PRINT "Un juego «servido» sale cuando se tiran o cambian todos los dados, y éstos"
PRINT "forman juego no numérico, es decir Escalera (E), Full (F), Poker (P), Generala"
PRINT "(G). Si sale la Generala servida, se gana el partido."
PRINT
PRINT
PRINT
PRINT "Se puede jugar con culo siempre que sea en la última tirada y se cambie 1 solo"
PRINT "dado. Si se elige CULO, el Nº del dado no será el visible sino el base. Por "
PRINT "ejemplo si cae un 6, el Nº vale 1, si sale 4, vale 3, y así susecivamente."
SLEEP
CLS
PRINT
PRINT
PRINT "En las casillas se deben anotar los juegos formados. Estos son: 1,2,3,4,5,6,E,"
PRINT "F,P,G,DG (DG significa Doble Generala)."
PRINT
PRINT
PRINT "Los números que quedan finalmente en los dados se asignan a estas casillas, por"
PRINT "ejemplo si salen dos '1'(1.1.X.X.X), se puede anotar '2 al As', es decir 2"
PRINT "puntos; si  salen tres '4' (4.4.4.X.X) se puede anotar '12 al 4'."
PRINT
PRINT "Se dice que 'se puede anotar', porque no es obligatorio hacer esa jugada,"
PRINT "ya que en vez de '12 al 4', se podría anotar '0 a la DobleGenerala'(DG)."
PRINT
PRINT
PRINT "La Escalera ∙ Se forma con los 5 dados consecutivos. Ejemplos: '1.2.3.4.5' o"
PRINT "'2.3.4.5.6'. También hay otra forma no consecutiva, '1.3.4.5.6'. Vale 20 puntos"
PRINT "normal, y 25 puntos servida."
PRINT
PRINT "El Full ∙ Se  forma  con  una  pareja de tres dados iguales, y otros dos"
PRINT "semejantes, por ejemplo '1.1.1.2.2' o '3.3.3.5.5', o 6.6.2.2.2' y todas las"
PRINT "formas restantes. Vale 30 puntos normal, y 35 'servido'."
SLEEP
CLS
PRINT
PRINT
PRINT
PRINT "El Poker ∙ Se forma con cuatro dados iguales, por ejemplo '5.5.5.5.3' o"
PRINT "'2.2.2.2.6' y  todas las formas restantes. Vale 40 puntos normal y 45 sevido."
PRINT
PRINT "La GENERALA ∙ Representa los 5 dados similares. Vale 60 puntos, y si sale"
PRINT "servida, se gana el partido."
PRINT
PRINT "Doble Generala ∙ Igual que la Generala, pero para obtenerla, se debe haber"
PRINT "sacado previamente la generala. Vale 120 pts."
PRINT
PRINT
PRINT "El juego termina cuando se completaron todas las casillas. Si en una no se"
PRINT "obtiene juego, se anota '0', por ejemplo, es muy difícil que salga la Doble"
PRINT "Generala, pero es muy útil. Con un mal juego de '1.2.3.4.6 ', en vez de anotar"
PRINT "'4 al 4' desperdiciando muchos puntos, se puede anotar '0 a la DobleGenerala."
PRINT "No se puede anotar dos veces en una misma casilla, ni tampoco corregir.; "; ""
SLEEP
CLS
LOCATE 1, 26: COLOR 15: PRINT "JUGANDO CON LA COMPUTADORA.": COLOR 7
PRINT
PRINT
PRINT
PRINT "Para seleccionar los dados a cambiar, pulsá las teclas 'ABCDE'."
PRINT "Si marcaste una tecla equivocada, usá la misma (ABCDE) para borrarla."
PRINT "Para tirar tocá la tecla ENTER."
PRINT "Para salir de la GENERALA presioná el punto."
PRINT "Para anotar usá la Barra Espaciadora."
PRINT "Dentro de anotar,  y Barra para moverse y escribir, y ENTER para terminar."
LOCATE 20
PRINT "      Muchísimisimas gracias por haber jugado nuestra GENERALA."
PRINT
PRINT "          Baltazar Benito Birnios ∙ Mariano Nicolás Birnios"
SLEEP
WIDTH 40
CLS

FOR x = 1 TO 15
  COLOR 2
  LOCATE x: PRINT STRING$(19, "▓")
NEXT

CALL Tablero
WHILE INKEY$ <> "": WEND

IF NumTir = 0 THEN
  LOCATE 2, 2: PRINT "┌───┐"
  LOCATE 3, 2: PRINT "│";: COLOR 12: PRINT " A";: COLOR 7: PRINT " │"
  LOCATE 4, 2: PRINT "└───┘"
  LOCATE 2, 14: PRINT "┌───┐"
  LOCATE 3, 14: PRINT "│";: COLOR 9: PRINT " B";: COLOR 7: PRINT " │"
  LOCATE 4, 14: PRINT "└───┘"
  LOCATE 7, 8: PRINT "┌───┐"
  LOCATE 8, 8: PRINT "│";: COLOR 14: PRINT " C";: COLOR 7: PRINT " │"
  LOCATE 9, 8: PRINT "└───┘"
  LOCATE 12, 2: PRINT "┌───┐"
  LOCATE 13, 2: PRINT "│";: COLOR 10: PRINT " D";: COLOR 7: PRINT " │"
  LOCATE 14, 2: PRINT "└───┘"
  LOCATE 12, 14: PRINT "┌───┐"
  LOCATE 13, 14: PRINT "│";: COLOR 3: PRINT " E";: COLOR 7: PRINT " │"
  LOCATE 14, 14: PRINT "└───┘"
ELSE
  LOCATE 2, 2: PRINT "┌───┐"
  LOCATE 3, 2: PRINT "│";: COLOR 12: PRINT d(1);: COLOR 7: PRINT "│"
  LOCATE 4, 2: PRINT "└───┘"
  LOCATE 2, 14: PRINT "┌───┐"
  LOCATE 3, 14: PRINT "│";: COLOR 9: PRINT d(2);: COLOR 7: PRINT "│"
  LOCATE 4, 14: PRINT "└───┘"
  LOCATE 7, 8: PRINT "┌───┐"
  LOCATE 8, 8: PRINT "│";: COLOR 14: PRINT d(3);: COLOR 7: PRINT "│"
  LOCATE 9, 8: PRINT "└───┘"
  LOCATE 12, 2: PRINT "┌───┐"
  LOCATE 13, 2: PRINT "│";: COLOR 10: PRINT d(4);: COLOR 7: PRINT "│"
  LOCATE 14, 2: PRINT "└───┘"
  LOCATE 12, 14: PRINT "┌───┐"
  LOCATE 13, 14: PRINT "│";: COLOR 3: PRINT d(5);: COLOR 7: PRINT "│"
  LOCATE 14, 14: PRINT "└───┘"
END IF
END SUB

SUB CambiarDados
IF NumTir = 3 THEN CALL Anotar

IF EstadoA$ = "Si" THEN
  Rand 1, 0, 0, 0, 0
END IF

IF EstadoB$ = "Si" THEN
  Rand 0, 1, 0, 0, 0
END IF

IF EstadoC$ = "Si" THEN
  Rand 0, 0, 1, 0, 0
END IF

IF EstadoD$ = "Si" THEN
  Rand 0, 0, 0, 1, 0
END IF

IF EstadoE$ = "Si" THEN
  Rand 0, 0, 0, 0, 1
END IF

EstadoA$ = "No"
EstadoB$ = "No"
EstadoC$ = "No"
EstadoD$ = "No"
EstadoE$ = "No"
NumTir = NumTir + 1
END SUB

SUB Cursor
WHILE INKEY$ <> "": WEND
F1$ = CHR$(0) + CHR$(59)
DO
  DO
    IF Pl = 1 THEN Gen$ = a$(21) ELSE Gen$ = b$(21)
    IF d(1) = d(2) = d(3) = d(4) = d(5) AND Gen$ = "" THEN
      LOCATE 22: COLOR 31: PRINT "G E N E R A L A !!"
      FOR i = 1 TO 5: FOR i2 = 600 TO 800 STEP 30: SOUND i2, .3: NEXT: NEXT
      FOR i = 1 TO 4: FOR i2 = 300 TO 500 STEP 10: SOUND i2, .3: NEXT: NEXT
      FOR i = 1 TO 4: FOR i2 = 1000 TO 2000 STEP 30: SOUND i2, .3: NEXT: NEXT
      SOUND 32767, .3: SOUND 2000, 3
      LOCATE 22: PRINT "                     "
    END IF

    IF d(1) = d(2) AND d(1) = d(3) AND d(1) = d(4) AND d(1) = d(5) AND NumTir = 1 THEN
      LOCATE 22: COLOR 31: PRINT "GANO "; Player$; " !!"
      FOR i = 1 TO 5: FOR i2 = 600 TO 800 STEP 30: SOUND i2, .3: NEXT: NEXT
      FOR i = 1 TO 4: FOR i2 = 300 TO 500 STEP 10: SOUND i2, .3: NEXT: NEXT
      FOR i = 1 TO 4: FOR i2 = 1000 TO 2000 STEP 30: SOUND i2, .3: NEXT: NEXT
      SOUND 32767, .3: SOUND 2000, 3
      IF Pl = 1 THEN
        NomGan$ = Nom1$
        NomPer$ = Nom2$
      ELSE
        NomGan$ = Nom2$
        NomPer$ = Nom1$
      END IF
      CALL Fes(NomGan$, NomPer$, Su1, Su2)
    END IF

    CALL Verif(EstadoA$, EstadoB$, EstadoC$, EstadoD$, EstadoE$)
    IF NumTir = 3 THEN
      LOCATE 22: COLOR 31: PRINT "Presione una Tecla"
      SLEEP
      COLOR 7
      CALL Anotar
    END IF

    IF Pl = 3 THEN Pl = 1
    IF Pl = 1 THEN Player$ = Nom1$
    IF Pl = 2 THEN Player$ = Nom2$
    COLOR 5: LOCATE 23: PRINT Player$: COLOR 7
    e$ = INKEY$
    e$ = UCASE$(e$)
  LOOP UNTIL e$ = "." OR e$ = CHR$(13) OR e$ = "A" OR e$ = "B" OR e$ = "C" OR e$ = "D" OR e$ = "E" OR e$ = F1$ OR e$ = " "


  IF e$ = " " THEN
    IF d(1) <> 0 THEN
      CALL Anotar
    ELSE
      SOUND 100, 6
    END IF
  END IF

  IF e$ = F1$ THEN CALL Ayuda
  IF e$ = "." THEN CLS : END
  IF e$ = CHR$(13) THEN
    IF EstadoA$ = "No" AND EstadoB$ = "No" AND EstadoC$ = "No" AND EstadoD$ = "No" AND EstadoE$ = "No" AND d(1) <> 0 THEN
      SOUND 100, 6
    ELSE
      Cul = 0
      IF EstadoA$ = "Si" THEN Cul = Cul + 1
      IF EstadoB$ = "Si" THEN Cul = Cul + 1
      IF EstadoC$ = "Si" THEN Cul = Cul + 1
      IF EstadoD$ = "Si" THEN Cul = Cul + 1
      IF EstadoE$ = "Si" THEN Cul = Cul + 1
      IF ResCul$ = "S" AND NumTir = 2 AND Cul = 1 THEN
        COLOR 15: LOCATE 22: PRINT "Culo <S/N> ? ";: COLOR 23: PRINT "_"
        COLOR 7
        DO
          Culo$ = INKEY$
          Culo$ = UCASE$(Culo$)
        LOOP UNTIL Culo$ = "S" OR Culo$ = "N"
        LOCATE 22: PRINT "                    "
      END IF
      IF d(1) = 0 THEN Tirada ELSE CambiarDados
    END IF
  END IF

  IF e$ = "A" OR e$ = "B" OR e$ = "C" OR e$ = "D" OR e$ = "E" THEN
    IF d(1) = 0 THEN
      SOUND 100, 6
    ELSE
      IF e$ = "A" THEN IF EstadoA$ = "Si" THEN EstadoA$ = "No" ELSE EstadoA$ = "Si"
      IF e$ = "B" THEN IF EstadoB$ = "Si" THEN EstadoB$ = "No" ELSE EstadoB$ = "Si"
      IF e$ = "C" THEN IF EstadoC$ = "Si" THEN EstadoC$ = "No" ELSE EstadoC$ = "Si"
      IF e$ = "D" THEN IF EstadoD$ = "Si" THEN EstadoD$ = "No" ELSE EstadoD$ = "Si"
      IF e$ = "E" THEN IF EstadoE$ = "Si" THEN EstadoE$ = "No" ELSE EstadoE$ = "Si"
      CALL Verif(EstadoA$, EstadoB$, EstadoC$, EstadoD$, EstadoE$)
    END IF
  END IF
LOOP
END SUB

SUB DoCulo (dado)
IF Culo$ = "S" THEN
   d(dado) = 7 - d(dado)
   SLEEP .6
  
   IF dado = 1 THEN
      LOCATE 2, 2: PRINT "┌───┐"
      LOCATE 3, 2: PRINT "│";: COLOR 12: PRINT d(1);: COLOR 7: PRINT "│"
      LOCATE 4, 2: PRINT "└───┘"
   END IF
  
   IF dado = 2 THEN
      LOCATE 2, 14: PRINT "┌───┐"
      LOCATE 3, 14: PRINT "│";: COLOR 9: PRINT d(2);: COLOR 7: PRINT "│"
      LOCATE 4, 14: PRINT "└───┘"
   END IF
  
   IF dado = 3 THEN
      LOCATE 7, 8: PRINT "┌───┐"
      LOCATE 8, 8: PRINT "│";: COLOR 14: PRINT d(3);: COLOR 7: PRINT "│"
      LOCATE 9, 8: PRINT "└───┘"
   END IF
  
   IF dado = 4 THEN
      LOCATE 12, 2: PRINT "┌───┐"
      LOCATE 13, 2: PRINT "│";: COLOR 10: PRINT d(4);: COLOR 7: PRINT "│"
      LOCATE 14, 2: PRINT "└───┘"
   END IF
  
   IF dado = 5 THEN
      LOCATE 12, 14: PRINT "┌───┐"
      LOCATE 13, 14: PRINT "│";: COLOR 3: PRINT d(5);: COLOR 7: PRINT "│"
      LOCATE 14, 14: PRINT "└───┘"
   END IF
END IF
Culo$ = "N"
END SUB

SUB Fes (NomGan$, NomPer$, NP1, NP2)
CLS
RRand = INT(RND * 22) + 1
CRand = INT(RND * 79) + 1

DO
  CLS
  FOR sp = 1 TO 150
    RRand = INT(RND * 23) + 1
    CRand = INT(RND * 39) + 1
    ColorRand = INT(RND * 31) + 1
    SoundRand = INT(RND * 15000) + 40
    COLOR ColorRand
    SOUND SoundRand, .1
    LOCATE RRand, CRand: PRINT "·"
  NEXT
LOOP WHILE INKEY$ = ""

IF NomGan$ = "Empate" THEN
  LOCATE 12, 8: PRINT "Empataron ";: COLOR 3: PRINT Nom1$;: COLOR 7: PRINT " y ";: COLOR 3: PRINT Nom2$;: COLOR 7: PRINT " en";: COLOR 9: PRINT NP2
  COLOR 7: LOCATE 13, 8: PRINT "<Cualquier Tecla> Seguir."
  LOCATE 14, 8: COLOR 12: PRINT "Esc";: COLOR 7: PRINT " para terminar y salir"
ELSE
  LOCATE 12, 8: PRINT "Ganó: ";: COLOR 3: PRINT NomGan$;: COLOR 7: PRINT " a ";: COLOR 3: PRINT NomPer$;: COLOR 9: PRINT NP1;: COLOR 7: PRINT "a";: COLOR 9: PRINT NP2
  COLOR 7: LOCATE 13, 8: PRINT "<Cualquier Tecla> Seguir."
  LOCATE 14, 8: COLOR 12: PRINT "Esc";: COLOR 7: PRINT " para terminar y salir"
END IF

Vel = 120
DO
  Velocidad$ = STR$(Vel)
  s$ = INKEY$
  PLAY "T" + Velocidad$ + "o3L12cfap11aacfap11aacfap11aagaL4>dL6co3P12b-L10ddP18b-L8aP30L11cL12cP12L12aL10gP12L12ggdfL8g"
  Vel = Vel + 30
  IF Vel > 255 THEN Vel = 255
LOOP WHILE INKEY$ = ""
END SUB

SUB Present
CLS
BLOAD "screen.bsv"
PLAY "mbo3l6ccc<gegl5>cp8l6ccc<a>l5cp3l6ccc<gegl5>cp8l6ddddl4c"
DO: LOOP UNTIL INKEY$ <> ""
END SUB

SUB Rand (Uno, dos, tres, Cua, Cin)

IF Uno = 1 THEN
  FOR x = 1 TO 6
    FOR x2 = 1 TO 6
      COLOR 12: LOCATE 3, 3: PRINT x2
      SOUND 37, .1
      SOUND 800, .1
    NEXT
  NEXT
  COLOR 7
  d(1) = INT(RND * 6) + 1
  LOCATE 2, 2: PRINT "┌───┐"
  LOCATE 3, 2: PRINT "│";: COLOR 12: PRINT d(1);: COLOR 7: PRINT "│"
  LOCATE 4, 2: PRINT "└───┘"
  dado = 1
  CALL DoCulo(dado)
END IF

IF dos = 1 THEN
  FOR x = 1 TO 6
    FOR x2 = 1 TO 6
      COLOR 9: LOCATE 3, 15: PRINT x2
      SOUND 37, .1
      SOUND 800, .1
    NEXT
  NEXT
  COLOR 7
  d(2) = INT(RND * 6) + 1
  LOCATE 2, 14: PRINT "┌───┐"
  LOCATE 3, 14: PRINT "│";: COLOR 9: PRINT d(2);: COLOR 7: PRINT "│"
  LOCATE 4, 14: PRINT "└───┘"
  dado = 2
  CALL DoCulo(dado)
END IF

IF tres = 1 THEN
  FOR x = 1 TO 6
    FOR x2 = 1 TO 6
      COLOR 14: LOCATE 8, 9: PRINT x2
      SOUND 37, .1
      SOUND 800, .1
    NEXT
  NEXT
  COLOR 7
  d(3) = INT(RND * 6) + 1
  LOCATE 7, 8: PRINT "┌───┐"
  LOCATE 8, 8: PRINT "│";: COLOR 14: PRINT d(3);: COLOR 7: PRINT "│"
  LOCATE 9, 8: PRINT "└───┘"
  dado = 3
  CALL DoCulo(dado)
END IF

IF Cua = 1 THEN
  FOR x = 1 TO 6
    FOR x2 = 1 TO 6
      COLOR 10: LOCATE 13, 3: PRINT x2
      SOUND 37, .1
      SOUND 800, .1
    NEXT
  NEXT
  COLOR 7
  d(4) = INT(RND * 6) + 1
  LOCATE 12, 2: PRINT "┌───┐"
  LOCATE 13, 2: PRINT "│";: COLOR 10: PRINT d(4);: COLOR 7: PRINT "│"
  LOCATE 14, 2: PRINT "└───┘"
  dado = 4
  CALL DoCulo(dado)
END IF

IF Cin = 1 THEN
  FOR x = 1 TO 6
    FOR x2 = 1 TO 6
      COLOR 3: LOCATE 13, 15: PRINT x2
      SOUND 37, .1
      SOUND 800, .1
    NEXT
  NEXT
  COLOR 7
  d(5) = INT(RND * 6) + 1
  LOCATE 12, 14: PRINT "┌───┐"
  LOCATE 13, 14: PRINT "│";: COLOR 3: PRINT d(5);: COLOR 7: PRINT "│"
  LOCATE 14, 14: PRINT "└───┘"
  dado = 5
  CALL DoCulo(dado)
END IF
COLOR 7
END SUB

SUB Tablero
COLOR 3: LOCATE 1, 29: PRINT Nom1$; "   "; Nom2$
COLOR 12
LOCATE 3, 22: PRINT "1  =   "; a$(3)
LOCATE 5, 22: PRINT "2  =   "; a$(5)
LOCATE 7, 22: PRINT "3  =   "; a$(7)
LOCATE 9, 22: PRINT "4  =   "; a$(9)
LOCATE 11, 22: PRINT "5  =   "; a$(11)
LOCATE 13, 22: PRINT "6  =   "; a$(13)
LOCATE 15, 22: PRINT "E  =   "; a$(15)
LOCATE 17, 22: PRINT "F  =   "; a$(17)
LOCATE 19, 22: PRINT "P  =   "; a$(19)
LOCATE 21, 22: PRINT "G  =   "; a$(21)
LOCATE 23, 22: PRINT "DG =   "; a$(23)
LOCATE 3, 35: PRINT b$(3)
LOCATE 5, 35: PRINT b$(5)
LOCATE 7, 35: PRINT b$(7)
LOCATE 9, 35: PRINT b$(9)
LOCATE 11, 35: PRINT b$(11)
LOCATE 13, 35: PRINT b$(13)
LOCATE 15, 35: PRINT b$(15)
LOCATE 17, 35: PRINT b$(17)
LOCATE 19, 35: PRINT b$(19)
LOCATE 21, 35: PRINT b$(21)
LOCATE 23, 35: PRINT b$(23)
COLOR 7
LOCATE 17: PRINT "<∙> = Salir"
LOCATE 18: PRINT "<F1> = Ayuda"
LOCATE 19: PRINT "<─┘> = Tirada"
LOCATE 21: PRINT "<ABCDE> = Cambiar"
LOCATE 20: PRINT "<BARRA> = Anotar"
COLOR 12
LOCATE 17, 2: PRINT "∙"
LOCATE 18, 2: PRINT "F1"
LOCATE 19, 2: PRINT "─┘"
LOCATE 20, 2: PRINT "BARRA"
COLOR 5: LOCATE 23: PRINT Player$: COLOR 7
END SUB

SUB Tirada
CALL Rand(1, 1, 1, 1, 1)

LOCATE 2, 2: PRINT "┌───┐"
LOCATE 3, 2: PRINT "│";: COLOR 12: PRINT d(1);: COLOR 7: PRINT "│"
LOCATE 4, 2: PRINT "└───┘"
LOCATE 2, 14: PRINT "┌───┐"
LOCATE 3, 14: PRINT "│";: COLOR 9: PRINT d(2);: COLOR 7: PRINT "│"
LOCATE 4, 14: PRINT "└───┘"
LOCATE 7, 8: PRINT "┌───┐"
LOCATE 8, 8: PRINT "│";: COLOR 14: PRINT d(3);: COLOR 7: PRINT "│"
LOCATE 9, 8: PRINT "└───┘"
LOCATE 12, 2: PRINT "┌───┐"
LOCATE 13, 2: PRINT "│";: COLOR 10: PRINT d(4);: COLOR 7: PRINT "│"
LOCATE 14, 2: PRINT "└───┘"
LOCATE 12, 14: PRINT "┌───┐"
LOCATE 13, 14: PRINT "│";: COLOR 3: PRINT d(5);: COLOR 7: PRINT "│"
LOCATE 14, 14: PRINT "└───┘"

IF NumTir = 3 THEN
  CALL Anotar
END IF

NumTir = NumTir + 1
EstadoA$ = "No"
EstadoB$ = "No"
EstadoC$ = "No"
EstadoD$ = "No"
EstadoE$ = "No"
END SUB

SUB Verif (Est1$, Est2$, Est3$, Est4$, Est5$)
IF Est1$ = "Si" THEN
  LOCATE 21, 2: COLOR 9: PRINT "A"
ELSE
  LOCATE 21, 2: COLOR 3: PRINT "A"
END IF

IF Est2$ = "Si" THEN
 LOCATE 21, 3: COLOR 9: PRINT "B"
ELSE
 LOCATE 21, 3: COLOR 3: PRINT "B"
END IF

IF Est3$ = "Si" THEN
  LOCATE 21, 4: COLOR 9: PRINT "C"
ELSE
  LOCATE 21, 4: COLOR 3: PRINT "C"
END IF

IF Est4$ = "Si" THEN
  LOCATE 21, 5: COLOR 9: PRINT "D"
ELSE
  LOCATE 21, 5: COLOR 3: PRINT "D"
END IF

IF Est5$ = "Si" THEN
  LOCATE 21, 6: COLOR 9: PRINT "E"
ELSE
  LOCATE 21, 6: COLOR 3: PRINT "E"
END IF
END SUB