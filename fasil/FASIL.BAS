DECLARE SUB Fes (Jug%)
DECLARE SUB ChkWin ()
DECLARE SUB VerBar ()
DECLARE SUB Coordenada (Cor$)
DECLARE SUB DoCoor ()
DECLARE SUB ChkHun (Cor%)
DECLARE SUB PrintScore ()
DECLARE SUB SelPixel (Est%, Bar%, Per%)
DECLARE SUB PrintPix (Vert%, Hori%, Posi%)
DECLARE SUB CargarDatos ()
DECLARE SUB Intro (Texto$, Tam%, Col$, Let$, Var$)
DECLARE SUB Pantalla ()
DECLARE SUB Frase (Row%, Col%, Num%)
DECLARE SUB Jugar ()
DECLARE SUB PonerBarcos ()
DEFINT A-Z

TYPE Reg
Hor AS INTEGER
Ver AS INTEGER
Est AS INTEGER
Per AS INTEGER
END TYPE

TYPE BUsa
Tot AS INTEGER
Num AS INTEGER
END TYPE

DIM SHARED Box(28), Box2(28), Barco(2, 330) AS Reg, Sele(2, 9) AS INTEGER
DIM SHARED Cua, Sex1$, Sex2$, Nom1$, Nom2$, Edad1, Edad2, Tiempo
DIM SHARED Sels, BarAct, Act, Player, Cor, Pla, Ganador
DIM SHARED AB$, AR$, DE$, IZ$
DIM SHARED Aciertos(2) AS INTEGER, Hun(2, 9, 30)AS BUsa

RANDOMIZE TIMER

CONST SI = 1, NO = 2
CONST AGUA = 1, TOCADO = 2, HUNDIDO = 3, NADA = 4, USADO = 5

AB$ = CHR$(0) + CHR$(80)
AR$ = CHR$(0) + CHR$(72)
DE$ = CHR$(0) + CHR$(77)
IZ$ = CHR$(0) + CHR$(75)

DO
   CLS
   SCREEN 13

   FOR H = 1 TO 18
   FOR V = 1 TO 18
      Barco(1, H + (V - 1) * 18).Hor = 8 + (H - 1) * 8
      Barco(1, H + (V - 1) * 18).Ver = 8 + (V - 1) * 8
      Barco(1, H + (V - 1) * 18).Est = NADA
     
      Barco(2, H + (V - 1) * 18).Hor = 168 + (H - 1) * 8
      Barco(2, H + (V - 1) * 18).Ver = 48 + (V - 1) * 8
      Barco(2, H + (V - 1) * 18).Est = NADA
   NEXT V
   NEXT H

   CargarDatos
   CLS
   Pantalla
   Jugar

LOOP
END

SUB CargarDatos
Tiempo = 1

LINE (1, 1)-(31, 30), 24, BF
LINE (2, 0)-(30, 31), 24, BF
DRAW "bm06,13c64d4rd3rd2rdrdrdrdr7ururururu2ru3ru4c0ru3ld3u6lulul3dl9ur9l9dr3dr2ur3ul10dldldld2d3lu4r3u3r15d3ru2d2u3l5dl7r2dr3ud2c64l4ul2uld3lu3d3ld5lu5d6rd3rd2r13dl12dr10dl9u15ld14lu14r3d16ru16rd16ru16rd16ru16rd16ru16rd14ru14rd14u14u2l2dllr4d11ru9rd11"
DRAW "bm12,11c15dc0dc15dc64ruuc15rc64u2l3d2c15lc64d5r9u6c15dc0dc15dc64ruuc15rc64u2l3d2c15lc64d"
DRAW "bm13,17rc4r2lu3rd3rc38"
DRAW "bm14,21c4r3egl3hu"

LINE (280, 1)-(311, 31), 24, BF
LINE (282, 0)-(310, 32), 24, BF
DRAW "bm286,13c64d4rd3rd2rdrdrdrdr7ururururu2ru3ru4rc111d5ld3ld2ldldr2urdduurdururrdu5lu4lu4ru3hl4ul4ul7dl4dl4gd3rd3ld4ld5rrddurduurrddurrh2u2lu2lu4u3r7ur8dr7ldlc64l6ul7dl6rrdc24ddp64,64u4c111uc24up111,111l3d12c24dp111,111u13r21d13c24up111,111"
DRAW "bm292,11c15dc0dc15dc64ruuc15rc64u2l3d2c15lc64d5r9u6c15dc0dc15dc64ruuc15rc64u2l3d2c15lc64d"
DRAW "bm293,17rc4r2lu3rd3rc38"
DRAW "bm294,21c4r3egl3hu"

DRAW "c40bm60,10d5ld5ld5ld5ru5ru5ru5ru5r5ur5dl5dl5d5r3ur2dl2dl3"
DRAW "c4bm75,16r5dr4dl4ul5r5dr4d6ru6d6l4ul4dr4dr4d4lu4d4rrdduulll5ul3dr3dr5l5ul3u4rd4"
DRAW "c12bm95,10r5ur2ddlul2dl4d5lu5d5r2d3ru3d3r3ur3dl3dl3r3ur3ld3rd3ru3lu3d3rd3ld3lu3d4l4ur4l4l3ur3l3ur"
DRAW "c60bm110,20d5ld5ru5ru5"
DRAW "c81bm117,20d5ld5ru5ru5d5ld5r3dr2dl2ul3"
DRAW "c38bm147,10d5ld5ld5ld5ru5ru5ru5ru5r4dr3dl3ul4r4dr3d5ru5d5l4dl4dr4ur6dl2r2d5rd5lu5lu5d5rd5l4dl4dr4ur4l4dl4l4ur4"
DRAW "c65bm167,10d5ld5ld5ld5ru5ru5ru5ru5r4dr3dl3ul4r4dr3d5ru5d5l4dl4dr4ur6dl2r2d5rd5lu5lu5"
DRAW "c89bm190,10l4dl4dr4ur4r4dr4uur2dllddl4ul4d5rd5ld5ru5lu5lu5"
DRAW "c48bm213,10ta350l4dl4dr4ur4r4dr4uur2dllddl4ul4d5rd5ld5ru5lu5lu5ta360"
DRAW "c94bm227,10d5ld5ld5ld3ru3ru5ru5ru5d5ld5ld5ld3r3dr4urrdlldl4ul3r3dr4ur4dl2"
DRAW "ta12c34bm238,11d5ld5ld5ld3ru3ru5ru5ru5r5ur5dl5dl5d3ld3r3dr3urd3luul3l3r3l4d5ld5r3ur4dl4dl3r3ur4r3dl3ta0"
Col = 1

DO
   COLOR 64
   Cont = Cont + 1
   IF 40 - Col < 24 THEN
      LOCATE 13, 1: PRINT RIGHT$(" Fabián y Silvia Birnios.", 1 + 24 - (40 - Col))
   END IF
  
   LOCATE 13, Col: PRINT LEFT$(" Fabián y Silvia Birnios.", 40 - Col)
   LOCATE 10, 10: PRINT "     Dedicado      "
   LOCATE 11, 10: PRINT "muy especialmente a"

   Col = Col + 1: IF Col = 40 THEN Col = 1
   FOR i& = 1 TO 15000: NEXT i&
  
   SELECT CASE Cont
      CASE 40
         COLOR 27
         LOCATE 17, 6: PRINT "Dale che, que me  canso  de"
         LOCATE 18, 6: PRINT "hacer siempre la misma cosa."
      CASE 70
         FOR i = 16 TO 19: LOCATE i: PRINT STRING$(80, " ");: NEXT i
      CASE 95
         COLOR 27
         LOCATE 17, 8: PRINT "Ohhhfff... ¿ A quién se lo"
         LOCATE 18, 8: PRINT "quieren mostrar ?"
      CASE 125
         FOR i = 16 TO 19: LOCATE i: PRINT STRING$(80, " ");: NEXT i
      CASE 135
         COLOR 27
         LOCATE 17, 6: PRINT "Bueno, está bien, basta de chu_"
         LOCATE 18, 6: PRINT "cherías, ¡ QUIERO JUGAR !      "
      CASE 165
         FOR i = 16 TO 19: LOCATE i: PRINT STRING$(80, " ");: NEXT i
      CASE 195
         COLOR 27
         LOCATE 17, 6: PRINT "Si no tocás algo ahora, me voy "
         LOCATE 18, 6: PRINT "a auto-destruir."
      CASE 225
         FOR i = 16 TO 19: LOCATE i: PRINT STRING$(80, " ");: NEXT i
      CASE 255
         COLOR 27
         LOCATE 17, 6: PRINT "Que no ?!?, ya vas a ver..."
      CASE 285
         FOR i = 16 TO 19: LOCATE i: PRINT STRING$(80, " ");: NEXT i
      CASE 305
         COLOR 27
         SOUND 300, 2
         LOCATE 17, 20: PRINT "5"
      CASE 320
         COLOR 27
         SOUND 500, 2
         LOCATE 17, 20: PRINT "4"
      CASE 335
         COLOR 27
         SOUND 700, 2
         LOCATE 17, 20: PRINT "3"
      CASE 350
         COLOR 27
         SOUND 900, 2
         LOCATE 17, 20: PRINT "2"
      CASE 365
         COLOR 27
         SOUND 1100, 2
         LOCATE 17, 20: PRINT "1"
      CASE 380
         COLOR 27
         SOUND 1400, 2
         LOCATE 17, 20: PRINT "0"
      CASE 400
         COLOR 27
         LOCATE 17, 13: PRINT "BOOOOOMMMM !!!!"
         SOUND 37, 25
         EXIT DO
   END SELECT

LOOP UNTIL INKEY$ <> ""

IF Cont > 310 AND Cont < 399 THEN
   COLOR 27: LOCATE 17, 7
   PRINT "AaHh, no te jugaaaaste, hé!"
   WHILE INKEY$ <> "": WEND
   SLEEP 2
   FOR i = 16 TO 19: LOCATE i: PRINT STRING$(80, " ");: NEXT i
END IF

FOR i = 5 TO 23: LOCATE i, 1: PRINT STRING$(40, " "): NEXT i

'---------------------------- JUGADOR NUMERO 1 -----------------------------

DO
   Intro "Nombre de uno:  ", 15, "34--34--0801", "++++", Nom1$
LOOP UNTIL Nom1$ <> ""

DO
   Intro "Sexo de uno (M/F):  ", 1, "71--71--0901", "MFmf", Sex1$
LOOP UNTIL Sex1$ <> ""

DO
   Intro "Edad de uno:  ", 3, "80--80--1001", "---+", Edad1$
LOOP UNTIL Edad1$ <> ""

Edad1 = VAL(Edad1$)

'---------------------------- JUGADOR NUMERO 2 -----------------------------
DO
   Intro "Nombre del otro:  ", 15, "34--34--1201", "++++", Nom2$
LOOP UNTIL Nom2$ <> ""

DO
   Intro "Sexo del otro (M/F):  ", 1, "71--71--1301", "MFmf", Sex2$
LOOP UNTIL Sex2$ <> ""

DO
   Intro "Edad del otro:  ", 3, "80--80--1401", "---+", Edad2$
LOOP UNTIL Edad2$ <> ""

Edad2 = VAL(Edad2$)

DO
Intro "Número de cuadraditos (10-30):  ", 2, "38--38--1601", "---+", Cuad$
Cua = VAL(Cuad$)
LOOP UNTIL Cua > 9 AND Cua < 31

END SUB

SUB ChkHun (Cor)
Pert = Barco(Pla, Cor).Per

FOR Bars = 1 TO Hun(Pla, Pert, 0).Tot
   IF Barco(Pla, Hun(Pla, Pert, Bars).Num).Est <> TOCADO THEN Hundi = NO
NEXT Bars

IF Hundi <> NO THEN
   FOR Bars = 1 TO Hun(Pla, Pert, 0).Tot
     
      Barco(Pla, Hun(Pla, Pert, Bars).Num).Est = HUNDIDO
      LOCATE Barco(Player, Hun(Pla, Pert, Bars).Num).Ver / 8 + 1, Barco(Player, Hun(Pla, Pert, Bars).Num).Hor / 8 + 1: COLOR 80: PRINT "H";
  
   NEXT Bars
END IF

END SUB

SUB ChkWin

Pl = 1
FOR NBar = 1 TO 9
   FOR BarA = 1 TO Hun(Pl, NBar, 0).Tot
      IF Barco(Pl, Hun(Pl, NBar, BarA).Num).Est <> HUNDIDO THEN Win = NO
   NEXT BarA
NEXT NBar

IF Win <> NO THEN Fes 2
Win = 0

Pl = 2
FOR NBar = 1 TO 9
   FOR BarA = 1 TO Hun(Pl, NBar, 0).Tot
      IF Barco(Pl, Hun(Pl, NBar, BarA).Num).Est <> HUNDIDO THEN Win = NO
   NEXT BarA
NEXT NBar

IF Win <> NO THEN Fes 1

END SUB

SUB Coordenada (Cor$)
IF INSTR("ABCDEFGHIJKLMNOPQR", LEFT$(Cor$, 1)) <> 0 THEN
   Let$ = LEFT$(Cor$, 1)
   Num$ = RIGHT$(Cor$, 1)
ELSE
   Let$ = RIGHT$(Cor$, 1)
   Num$ = LEFT$(Cor$, 1)
END IF

SELECT CASE Num$
   CASE "0": Ver = 1
   CASE "1": Ver = 2
   CASE "2": Ver = 3
   CASE "3": Ver = 4
   CASE "4": Ver = 5
   CASE "5": Ver = 6
   CASE "6": Ver = 7
   CASE "7": Ver = 8
   CASE "8": Ver = 9
   CASE "9": Ver = 10
   CASE ".": Ver = 11
   CASE "-": Ver = 12
   CASE "[": Ver = 13
   CASE "]": Ver = 14
   CASE ";": Ver = 15
   CASE "=": Ver = 16
   CASE "*": Ver = 17
   CASE "+": Ver = 18
END SELECT

Hori = ASC(Let$) - 64
Cor = Ver * 18 - (18 - Hori)

Pla = Player + 1: IF Pla > 2 THEN Pla = 1

IF Barco(Pla, Cor).Est = USADO THEN
   Aciertos(Player) = Aciertos(Player) + 1
   Barco(Pla, Cor).Est = TOCADO
   ChkHun Cor
END IF

DoCoor

Cor$ = ""
END SUB

SUB DoCoor
COLOR 63

IF Player = 1 THEN
   LOCATE 22, 1
   SELECT CASE Barco(2, Cor).Est
      CASE NADA
         SOUND 70, 5
         PRINT "AGUA..."; TAB(20);
         COLOR 14: LOCATE Barco(1, Cor).Ver / 8 + 1, Barco(1, Cor).Hor / 8 + 1: PRINT "A";
      CASE TOCADO
         SOUND 300, 5
         PRINT "¡ Lo toqué !"; TAB(20);
         COLOR 70: LOCATE Barco(1, Cor).Ver / 8 + 1, Barco(1, Cor).Hor / 8 + 1: PRINT "T";
      CASE HUNDIDO
         SOUND 1000, 5
         PRINT "¡¡¡ HUNDIDO !!!"; TAB(20);
         COLOR 80: LOCATE Barco(1, Cor).Ver / 8 + 1, Barco(1, Cor).Hor / 8 + 1: PRINT "H";
   END SELECT
ELSE
   LOCATE 2, 21
   SELECT CASE Barco(1, Cor).Est
      CASE NADA
         SOUND 70, 5
         PRINT "AGUA..."; TAB(40);
         COLOR 38: LOCATE Barco(2, Cor).Ver / 8 + 1, Barco(2, Cor).Hor / 8 + 1: PRINT "A";
      CASE TOCADO
         SOUND 300, 5
         PRINT "¡ Lo toqué !"; TAB(40);
         COLOR 65: LOCATE Barco(2, Cor).Ver / 8 + 1, Barco(2, Cor).Hor / 8 + 1: PRINT "T";
      CASE HUNDIDO
         SOUND 1000, 5
         PRINT "¡¡¡ HUNDIDO !!!"; TAB(40);
         COLOR 80: LOCATE Barco(2, Cor).Ver / 8 + 1, Barco(2, Cor).Hor / 8 + 1: PRINT "H";
   END SELECT
END IF
FOR x! = 1 TO 50000&: NEXT x!

END SUB

SUB Fes (Jug)
CLS
IF Jug = 1 THEN
   CLS
   DO
      Cont = Cont + 1
      COLOR FIX(RND * 100 + 1)
      LOCATE FIX(RND * 22 + 1), FIX(RND * 24 + 1): PRINT Nom1$
      SOUND Cont + 100, .3
   LOOP UNTIL Cont = 500
   SLEEP 1
   Cont = 1

   DO
      Cont = Cont + 1
      COLOR FIX(RND * 100 + 1)
      LOCATE FIX(RND * 22 + 1), FIX(RND * 24 + 1): PRINT STRING$(LEN(Nom1$), " ")
      SOUND 600 - Cont, .3
   LOOP UNTIL Cont = 500

   CLS
   COLOR 64
   LOCATE 10, 6: PRINT "A ganado "; Nom1$; ","
   LOCATE 11, 6: PRINT "por lo tanto ahora"
   LOCATE 12, 6: PRINT Nom2$; " pone la mesa, y"
   LOCATE 13, 6: PRINT Nom1$; " descansa"
   LOCATE 14, 6: PRINT "para toda la eternidad !!"
   LOCATE 16, 6: PRINT "¡¡¡ Ja Ja Ja Ja Ja !!!"
   LOCATE 17, 6: PRINT "Aaaahhh Ja Ja Ja Ja !!"
   SLEEP
   Ganador = 1
ELSE
   CLS
   DO
      Cont = Cont + 1
      COLOR FIX(RND * 100 + 1)
      LOCATE FIX(RND * 22 + 1), FIX(RND * 24 + 1): PRINT Nom2$
      SOUND Cont + 100, .3
   LOOP UNTIL Cont = 500
   SLEEP 1
   Cont = 1

   DO
      Cont = Cont + 1
      COLOR FIX(RND * 100 + 1)
      LOCATE FIX(RND * 22 + 1), FIX(RND * 24 + 1): PRINT STRING$(LEN(Nom2$), " ")
      SOUND 600 - Cont, .3
   LOOP UNTIL Cont = 500
  
   CLS
   COLOR 64
   LOCATE 10, 6: PRINT "A ganado "; Nom2$; ","
   LOCATE 11, 6: PRINT "por lo tanto ahora"
   LOCATE 12, 6: PRINT Nom1$; " pone la mesa, y"
   LOCATE 13, 6: PRINT Nom2$; " descansa"
   LOCATE 14, 6: PRINT "para toda la eternidad !!"
   LOCATE 16, 6: PRINT "¡¡¡ Ja Ja Ja Ja Ja !!!"
   LOCATE 17, 6: PRINT "Aaaahhh Ja Ja Ja Ja !!"
   SLEEP
   Ganador = 2
END IF
CLS
WHILE INKEY$ <> "": WEND

LINE (1, 1)-(31, 30), 24, BF
LINE (2, 0)-(30, 31), 24, BF
DRAW "bm06,13c64d4rd3rd2rdrdrdrdr7ururururu2ru3ru4c0ru3ld3u6lulul3dl9ur9l9dr3dr2ur3ul10dldldld2d3lu4r3u3r15d3ru2d2u3l5dl7r2dr3ud2c64l4ul2uld3lu3d3ld5lu5d6rd3rd2r13dl12dr10dl9u15ld14lu14r3d16ru16rd16ru16rd16ru16rd16ru16rd14ru14rd14u14u2l2dllr4d11ru9rd11"
DRAW "bm12,11c15dc0dc15dc64ruuc15rc64u2l3d2c15lc64d5r9u6c15dc0dc15dc64ruuc15rc64u2l3d2c15lc64d"
DRAW "bm13,17rc4r2lu3rd3rc38"
DRAW "bm14,21c4r3egl3hu"

LINE (280, 1)-(311, 31), 24, BF
LINE (282, 0)-(310, 32), 24, BF
DRAW "bm286,13c64d4rd3rd2rdrdrdrdr7ururururu2ru3ru4rc111d5ld3ld2ldldr2urdduurdururrdu5lu4lu4ru3hl4ul4ul7dl4dl4gd3rd3ld4ld5rrddurduurrddurrh2u2lu2lu4u3r7ur8dr7ldlc64l6ul7dl6rrdc24ddp64,64u4c111uc24up111,111l3d12c24dp111,111u13r21d13c24up111,111"
DRAW "bm292,11c15dc0dc15dc64ruuc15rc64u2l3d2c15lc64d5r9u6c15dc0dc15dc64ruuc15rc64u2l3d2c15lc64d"
DRAW "bm293,17rc4r2lu3rd3rc38"
DRAW "bm294,21c4r3egl3hu"

DRAW "c40bm60,10d5ld5ld5ld5ru5ru5ru5ru5r5ur5dl5dl5d5r3ur2dl2dl3"
DRAW "c4bm75,16r5dr4dl4ul5r5dr4d6ru6d6l4ul4dr4dr4d4lu4d4rrdduulll5ul3dr3dr5l5ul3u4rd4"
DRAW "c12bm95,10r5ur2ddlul2dl4d5lu5d5r2d3ru3d3r3ur3dl3dl3r3ur3ld3rd3ru3lu3d3rd3ld3lu3d4l4ur4l4l3ur3l3ur"
DRAW "c60bm110,20d5ld5ru5ru5"
DRAW "c81bm117,20d5ld5ru5ru5d5ld5r3dr2dl2ul3"
DRAW "c38bm147,10d5ld5ld5ld5ru5ru5ru5ru5r4dr3dl3ul4r4dr3d5ru5d5l4dl4dr4ur6dl2r2d5rd5lu5lu5d5rd5l4dl4dr4ur4l4dl4l4ur4"
DRAW "c65bm167,10d5ld5ld5ld5ru5ru5ru5ru5r4dr3dl3ul4r4dr3d5ru5d5l4dl4dr4ur6dl2r2d5rd5lu5lu5"
DRAW "c89bm190,10l4dl4dr4ur4r4dr4uur2dllddl4ul4d5rd5ld5ru5lu5lu5"
DRAW "c48bm213,10ta350l4dl4dr4ur4r4dr4uur2dllddl4ul4d5rd5ld5ru5lu5lu5ta360"
DRAW "c94bm227,10d5ld5ld5ld3ru3ru5ru5ru5d5ld5ld5ld3r3dr4urrdlldl4ul3r3dr4ur4dl2"
DRAW "ta12c34bm238,11d5ld5ld5ld3ru3ru5ru5ru5r5ur5dl5dl5d3ld3r3dr3urd3luul3l3r3l4d5ld5r3ur4dl4dl3r3ur4r3dl3ta0"
Col = 1

COLOR 65
LOCATE 17, 7: PRINT "Pulsá ESC para salir u otra"
LOCATE 18, 7: PRINT "tecla para volver a jugar."
SLEEP 1
FOR i = 16 TO 19: LOCATE i: PRINT STRING$(80, " ");: NEXT i

DO
   Tec$ = INKEY$
   COLOR 64
   Cont = Cont + 1
   IF 40 - Col < 24 THEN
      LOCATE 13, 1: PRINT RIGHT$(" Fabián y Silvia Birnios.", 1 + 24 - (40 - Col))
   END IF
 
   LOCATE 13, Col: PRINT LEFT$(" Fabián y Silvia Birnios.", 40 - Col)
   LOCATE 10, 10: PRINT "   Fué dedicado    "
   LOCATE 11, 10: PRINT "muy especialmente a"

   Col = Col + 1: IF Col = 40 THEN Col = 1
   FOR i& = 1 TO 15000: NEXT i&
 
   SELECT CASE Cont
      CASE 40
         COLOR 27
         LOCATE 17, 6: PRINT "¿ Empezamos otra vez ?"
         LOCATE 18, 6: PRINT "Ni lo sueñes."
      CASE 70
         FOR i = 16 TO 19: LOCATE i: PRINT STRING$(80, " ");: NEXT i
      CASE 95
         COLOR 27
         LOCATE 17, 8: PRINT "Ahora no me voy a aburrir."
         LOCATE 18, 8: PRINT "Me voy a auto-destruir en serio."
      CASE 125
         FOR i = 16 TO 19: LOCATE i: PRINT STRING$(80, " ");: NEXT i
      CASE 135
         COLOR 27
         LOCATE 17, 6: PRINT "Bueno, está bien, vos ganás,"
         LOCATE 18, 6: PRINT "pero basta de chucherías,"
         LOCATE 19, 6: PRINT "¡ QUIERO VOLVER A JUGAR !"
      CASE 165
         FOR i = 16 TO 19: LOCATE i: PRINT STRING$(80, " ");: NEXT i
      CASE 195
         COLOR 27
         LOCATE 17, 6: PRINT "Por favor... ¿ Siii ?"
         LOCATE 18, 6: PRINT "Aunque no lo creas, mis pobres"
         LOCATE 19, 6: PRINT "musculitos estan trabajando duro."
      CASE 225
         FOR i = 16 TO 19: LOCATE i: PRINT STRING$(80, " ");: NEXT i
      CASE 255
         COLOR 27
         LOCATE 17, 6: PRINT "Se acabó, si no puedo dominar yo,"
         LOCATE 18, 6: PRINT "tampoco dominarás vos."
         LOCATE 19, 6: PRINT "¿ Qué no ? Espera un momento."
      CASE 285
         FOR i = 16 TO 19: LOCATE i: PRINT STRING$(80, " ");: NEXT i
      CASE 305
         COLOR 27
         SOUND 300, 2
         LOCATE 17, 20: PRINT "5"
      CASE 320
         COLOR 27
         SOUND 500, 2
         LOCATE 17, 20: PRINT "4"
      CASE 335
         COLOR 27
         SOUND 700, 2
         LOCATE 17, 20: PRINT "3"
      CASE 350
         COLOR 27
         SOUND 900, 2
         LOCATE 17, 20: PRINT "2"
      CASE 365
         COLOR 27
         SOUND 1100, 2
         LOCATE 17, 20: PRINT "1"
      CASE 380
         COLOR 27
         SOUND 1400, 2
         LOCATE 17, 20: PRINT "0"
      CASE 400
         COLOR 27
         LOCATE 17, 13: PRINT "BOOOOOMMMM !!!!"
         SOUND 37, 30
         FOR i! = 1 TO 70000: NEXT i!
         Tec$ = CHR$(27)
         EXIT DO
   END SELECT

LOOP UNTIL Tec$ <> ""
IF Tec$ = CHR$(27) THEN CLS : END
END SUB

SUB Intro (Texto$, Tam, Col$, Let$, Var$)
Texto = VAL(LEFT$(Col$, 2))
Fondo = VAL(MID$(Col$, 3, 2))
ITexto = VAL(MID$(Col$, 5, 2))
IFondo = VAL(MID$(Col$, 7, 2))
Row = VAL(MID$(Col$, 9, 2))
Colu = VAL(RIGHT$(Col$, 2))
Tcol = Colu + LEN(Texto$)
May$ = LEFT$(Let$, 1)
Min$ = MID$(Let$, 2, 1)
Esp$ = MID$(Let$, 3, 1)
Num$ = RIGHT$(Let$, 1)

IF May$ = "+" THEN Let$ = "ABCDEFGHIJKLMNOPQRSTUVWXYZ "
IF Min$ = "+" THEN Let$ = Let$ + "abcdefghijklmnoprstuvwxyz "
IF Esp$ = "+" THEN Let$ = Let$ + "-=~!@#$%^&*()_+{}:<>?,./;'[]\| "
IF Num$ = "+" THEN Let$ = Let$ + "1234567890 "


IF MID$(Col$, 3, 2) = "--" THEN COLOR Texto ELSE COLOR Texto, Fondo
LOCATE Row, Colu: PRINT Texto$
LOCATE Row, Tcol, 1
IF MID$(Col$, 7, 2) = "--" THEN COLOR ITexto ELSE COLOR ITexto, IFondo

DO
   LOCATE Row, Tcol + LEN(Var$): COLOR Texto: PRINT TAB(Tcol + Tam);: COLOR ITexto
   LOCATE Row, Tcol: PRINT Var$; "_ ";
   Char$ = INPUT$(1)
   SELECT CASE Char$
      CASE CHR$(13): COLOR 7: LOCATE , , 0: : LOCATE CSRLIN, POS(0) - 2: PRINT "  ": EXIT SUB
      CASE CHR$(8): IF LEN(Var$) <> 0 THEN Var$ = LEFT$(Var$, LEN(Var$) - 1)
      CASE ELSE: IF LEN(Var$) <= Tam - 1 AND INSTR(Let$, Char$) <> 0 THEN Var$ = Var$ + Char$
   END SELECT
LOOP
END SUB

SUB Jugar

PonerBarcos
Player = 0
Ganador = 0
Pla = 0


DO
   GOSUB Clean
   PrintScore
   GOSUB Gana
   Player = Player + 1: IF Player > 2 THEN Player = 1
  
   IF Player = 1 THEN
      DO
         Intro "Coordenada: ", 2, "80--34--2301", "abcdefghijklmnopqrABCDEFGHIJKLMNOPQR1234567890.-][*+=;", Cord$
         Cord$ = UCASE$(Cord$)
      LOOP UNTIL LEN(Cord$) = 2
   ELSE
      DO
         Intro "Coordenada: ", 2, "80--34--0321", "abcdefghijklmnopqrABCDEFGHIJKLMNOPQR1234567890.-][*+=;", Cord$
         Cord$ = UCASE$(Cord$)
      LOOP UNTIL LEN(Cord$) = 2
   END IF
   Coordenada Cord$
LOOP

Clean:
FOR x = 21 TO 24: LOCATE x, 1: PRINT STRING$(19, " ");: NEXT x
FOR x = 1 TO 4: LOCATE x, 21: PRINT STRING$(19, " "): NEXT x
RETURN

Gana:
ChkWin
IF Ganador <> 0 THEN EXIT SUB
RETURN
END SUB

SUB Pantalla

FOR x = 1 TO 324
   Hor$ = RIGHT$(STR$(Barco(1, x).Hor), LEN(STR$(Barco(1, x).Hor)) - 1)
   Ver$ = RIGHT$(STR$(Barco(1, x).Ver), LEN(STR$(Barco(1, x).Ver)) - 1)
   Cad$ = "bm" + Hor$ + "," + Ver$ + "c12dc4d5c12rc4r5c12uc4u5c12lc4l4dc12d4r4u4l3dc40d2r2u2l1dc40dc40l"
   DRAW Cad$
  
   Hor$ = RIGHT$(STR$(Barco(2, x).Hor), LEN(STR$(Barco(2, x).Hor)) - 1)
   Ver$ = RIGHT$(STR$(Barco(2, x).Ver), LEN(STR$(Barco(2, x).Ver)) - 1)
   Cad$ = "bm" + Hor$ + "," + Ver$ + "c9dc1d5c9rc1r5c9uc1u5c9lc1l4dc9d4r4u4l3dc34d2r2u2l1dc34dc34l"
   DRAW Cad$
NEXT x

COLOR 27
LOCATE 1: PRINT " ABCDEFGHIJKLMNOPQR"
FOR i = 0 TO 9
PRINT MID$(STR$(i), 2, 1)
NEXT
PRINT "."
PRINT "-"
PRINT "["
PRINT "]"
PRINT ";"
PRINT "="
PRINT "*"
PRINT "+"

LOCATE 6, 22: PRINT "ABCDEFGHIJKLMNOPQR"
FOR i = 0 TO 9
LOCATE 7 + i, 21: PRINT MID$(STR$(i), 2, 1)
NEXT
LOCATE 17, 21: PRINT "."
LOCATE 18, 21: PRINT "-"
LOCATE 19, 21: PRINT "["
LOCATE 20, 21: PRINT "]"
LOCATE 21, 21: PRINT ";"
LOCATE 22, 21: PRINT "="
LOCATE 23, 21: PRINT "*"
LOCATE 24, 21: PRINT "+";
END SUB

SUB PonerBarcos

FOR Player = 1 TO 2
   Sels = 0
   Act = 1
   BarAct = 1
   FOR x = 21 TO 24: LOCATE x, 1: PRINT STRING$(19, " ");: NEXT x
   FOR x = 1 TO 4: LOCATE x, 21: PRINT STRING$(19, " "): NEXT x
   GOSUB Dibu
   GOSUB Text

   DO
      IF Sels = Cua THEN EXIT DO
      tecla$ = INKEY$
      IF Player = 1 THEN
         COLOR 65: LOCATE 21, 1: PRINT "Quedan";: COLOR 80: PRINT Cua - Sels;: COLOR 65: PRINT TAB(11); "│ ";: COLOR 80: PRINT "ENTER"
         COLOR 65: LOCATE 22, 1: PRINT "Barco ";: COLOR 13: PRINT BarAct;: COLOR 65: PRINT TAB(11); "│ ";: COLOR 13: PRINT "<";: COLOR 65: PRINT " o";: COLOR 13: PRINT " >"
         COLOR 65: LOCATE 23, 1: COLOR 38: PRINT "    Ayuda ";: COLOR 65: PRINT "│";: COLOR 38: PRINT TAB(13); "F1"
      ELSE
         COLOR 65: LOCATE 1, 21: PRINT "Quedan";: COLOR 80: PRINT Cua - Sels;: COLOR 65: PRINT TAB(31); "│ ";: COLOR 80: PRINT "ENTER"
         COLOR 65: LOCATE 2, 21: PRINT "Barco ";: COLOR 13: PRINT BarAct;: COLOR 65: PRINT TAB(31); "│ ";: COLOR 13: PRINT "<";: COLOR 65: PRINT " o";: COLOR 13: PRINT " >"
         COLOR 65: LOCATE 3, 21: COLOR 38: PRINT "    Ayuda ";: COLOR 65: PRINT "│";: COLOR 38: PRINT TAB(33); "F1"
      END IF
      SELECT CASE tecla$
         CASE AB$
            IF Act < 307 THEN
               GOSUB Rastro
               Act = Act + 18
               GOSUB Dibu
            END IF
         CASE AR$
            IF Act > 18 THEN
               GOSUB Rastro
               Act = Act - 18
               GOSUB Dibu
            END IF
         CASE DE$
            IF Act MOD 18 <> 0 THEN
               GOSUB Rastro
               Act = Act + 1
               GOSUB Dibu
            END IF
         CASE IZ$
            IF Act MOD 18 - 1 <> 0 THEN
               GOSUB Rastro
               Act = Act - 1
               GOSUB Dibu
            END IF
         CASE ">": IF BarAct <> 9 THEN BarAct = BarAct + 1
         CASE ".": IF BarAct <> 9 THEN BarAct = BarAct + 1
         CASE "<": IF BarAct <> 1 THEN BarAct = BarAct - 1
         CASE ",": IF BarAct <> 1 THEN BarAct = BarAct - 1
         CASE CHR$(13): SelPixel USADO, Act, BarAct
      END SELECT
   LOOP

FOR x = 1 TO 324
   Hor$ = RIGHT$(STR$(Barco(1, x).Hor), LEN(STR$(Barco(1, x).Hor)) - 1)
   Ver$ = RIGHT$(STR$(Barco(1, x).Ver), LEN(STR$(Barco(1, x).Ver)) - 1)
   Cad$ = "bm" + Hor$ + "," + Ver$ + "c12dc4d5c12rc4r5c12uc4u5c12lc4l4dc12d4r4u4l3dc40d2r2u2l1dc40dc40l"
   DRAW Cad$
 
   Hor$ = RIGHT$(STR$(Barco(2, x).Hor), LEN(STR$(Barco(2, x).Hor)) - 1)
   Ver$ = RIGHT$(STR$(Barco(2, x).Ver), LEN(STR$(Barco(2, x).Ver)) - 1)
   Cad$ = "bm" + Hor$ + "," + Ver$ + "c9dc1d5c9rc1r5c9uc1u5c9lc1l4dc9d4r4u4l3dc34d2r2u2l1dc34dc34l"
   DRAW Cad$
NEXT x
NEXT Player
EXIT SUB

Rastro:
PrintPix Barco(Player, Act).Ver, Barco(Player, Act).Hor, Act
RETURN

Dibu:
Hor$ = RIGHT$(STR$(Barco(Player, Act).Hor), LEN(STR$(Barco(Player, Act).Hor)) - 1)
Ver$ = RIGHT$(STR$(Barco(Player, Act).Ver), LEN(STR$(Barco(Player, Act).Ver)) - 1)
Cad$ = "bm" + Hor$ + "," + Ver$ + "c69d6r6u6l6"
DRAW Cad$
RETURN

Text:
IF Player = 1 THEN
   COLOR 65
   LOCATE 1, 21: PRINT Nom1$
   LOCATE 2, 21: PRINT "Ubicá tu flota"
   LOCATE 3, 21: PRINT "sin que mire"
   LOCATE 4, 21: PRINT Nom2$
ELSE
   COLOR 65
   LOCATE 21, 1: PRINT Nom2$
   LOCATE 22, 1: PRINT "Ubicá tu flota"
   LOCATE 23, 1: PRINT "sin que mire"
   LOCATE 24, 1: PRINT Nom1$;
END IF
RETURN

END SUB

SUB PrintPix (Vert, Hori, Posi)

SELECT CASE Barco(Player, Posi).Est
   CASE NADA
      IF Player = 1 THEN
         Hor$ = RIGHT$(STR$(Hori), LEN(STR$(Hori)) - 1)
         Ver$ = RIGHT$(STR$(Vert), LEN(STR$(Vert)) - 1)
         Cad$ = "bm" + Hor$ + "," + Ver$ + "c12dc4d5c12rc4r5c12uc4u5c12lc4l4dc12d4r4u4l3dc40d2r2u2l1dc40dc40l"
         DRAW Cad$
      ELSE
         Hor$ = RIGHT$(STR$(Hori), LEN(STR$(Hori)) - 1)
         Ver$ = RIGHT$(STR$(Vert), LEN(STR$(Vert)) - 1)
         Cad$ = "bm" + Hor$ + "," + Ver$ + "c9dc1d5c9rc1r5c9uc1u5c9lc1l4dc9d4r4u4l3dc34d2r2u2l1dc34dc34l"
         DRAW Cad$
      END IF
   CASE USADO
      LOCATE Vert / 8 + 1, Hori / 8 + 1: PRINT MID$(STR$(Barco(Player, Posi).Per), 2, 1);
END SELECT
END SUB

SUB PrintScore
COLOR 38
LOCATE 1, 21: PRINT Nom2$
LOCATE 2, 21: PRINT "Aciertos:"; Aciertos(2); "de"; Cua; TAB(40);
LOCATE 21, 1: PRINT Nom1$
LOCATE 22, 1: PRINT "Aciertos:"; Aciertos(1); "de"; Cua; TAB(20);
END SUB

SUB SelPixel (Est, Bar, Pert)
IF Sele(Player, BarAct) < 0 THEN Sele(Player, BarAct) = 0

IF Barco(Player, Bar).Est = USADO THEN
  
   Hun(Player, BarAct, 0).Tot = Hun(Player, BarAct, 0).Tot - 1
   Hun(Player, BarAct, Hun(Player, BarAct, 0).Tot).Num = Bar
  
   Sele(Player, BarAct) = Sele(Player, BarAct) - 1
   Barco(Player, Bar).Per = 0
   Sels = Sels - 1
   Barco(Player, Bar).Est = NADA
   Hor$ = RIGHT$(STR$(Barco(Player, Act).Hor), LEN(STR$(Barco(Player, Act).Hor)) - 1)
   Ver$ = RIGHT$(STR$(Barco(Player, Act).Ver), LEN(STR$(Barco(Player, Act).Ver)) - 1)
  
   IF Player = 1 THEN
      Cad$ = "bm" + Hor$ + "," + Ver$ + "c12dc4d5c12rc4r5c12uc4u5c12lc4l4dc12d4r4u4l3dc40d2r2u2l1dc40dc40l"
   ELSE
      Cad$ = "bm" + Hor$ + "," + Ver$ + "c9dc1d5c9rc1r5c9uc1u5c9lc1l4dc9d4r4u4l3dc34d2r2u2l1dc34dc34l"
   END IF

   DRAW Cad$
ELSE
   IF Act - 1 < 1 THEN Cua2 = Act ELSE Cua1 = Act - 1
   IF Act + 1 > 324 THEN Cua2 = Act ELSE Cua2 = Act + 1
   IF Act - 18 < 1 THEN Cua3 = Act ELSE Cua3 = Act - 18
   IF Act + 18 > 324 THEN Cua4 = Act ELSE Cua4 = Act + 18

   IF Barco(Player, Cua1).Per = Pert OR Barco(Player, Cua2).Per = Pert OR Barco(Player, Cua3).Per = Pert OR Barco(Player, Cua4).Per = Pert OR Sele(Player, BarAct) = 0 THEN
     
      Hun(Player, BarAct, 0).Tot = Hun(Player, BarAct, 0).Tot + 1
      Hun(Player, BarAct, Hun(Player, BarAct, 0).Tot).Num = Bar
      Barco(Player, Bar).Est = Est
      Barco(Player, Bar).Per = Pert
      LOCATE Barco(Player, Bar).Ver / 8 + 1, Barco(Player, Bar).Hor / 8 + 1: PRINT MID$(STR$(Pert), 2, 1);
      Sels = Sels + 1
      Hecho = SI
      Sele(Player, BarAct) = Sele(Player, BarAct) + 1
   END IF
   IF Hecho <> SI THEN SOUND 200, 2

END IF
END SUB

SUB VerBar

FOR Bar = 1 TO 9
  
   FOR x = 1 TO Hun(1, Bar, 0).Tot
      PRINT Hun(1, Bar, x).Num
   NEXT x

NEXT Bar

END SUB