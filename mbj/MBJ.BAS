DECLARE SUB NomInput2 (Nombre$)
DECLARE SUB SelRec (Plata&, Plt1&, Plt2&, Plt3&, Nom1$, Nom2$, Nom3$, Rec1&, Rec2&, Rec3&, Per1$, Per2$, Per3$)
DECLARE SUB playerwingame (Plata&)
DECLARE SUB TopTen (Plata&)
DECLARE SUB Verificador (N$, S%, Num0$, SE0%, Num31$, SE31%, Num1$, SE1%, Num2$, SE2%, Rep$, Numa$, SEa%, Numb$, SEb%, Numc$, SEc%, Numd$, SEd%, Nume$, SEe%, Numf$, SEf%, Numg$, SEgg%, Num$, SE%, Numh$, SEh%, Numi$, SEi%, Numj$, SEj%, Numk$, SEk%, Num3$, SE3%, Num4$, SE4%)
DECLARE SUB ComputerCars (Total%, SE1Val%, Se2Val%, SE4Val%, Num$, SE31%, Pozo&, Plata&, TotalM2%, SEa$, Num0$, SE0%, Num31$, Num1$, SE1%, Num2$, SE2%, Rep$, Numa$, SEa%, Numb$, SEb%, Numc$, SEc%, Numd$, SEd%, Nume$, SEe%, Numf$, SEf%, Numg$, SEgg%, SE%, Numh$, SEh%, Numi$, SEi%, Numj$, SEj%, Numk$, SEk%, Num3$, SE3%, Num4$, SE4%)
DECLARE SUB Cx (Col%, Text$)
DECLARE SUB Mesa ()
DECLARE SUB TapVuelt ()
DECLARE SUB EmpateWin (Pozo&, Plata&, SEa$)
DECLARE SUB CompPlanta (Total%, CTotal%, Pozo&, Plata&, TotalM2%, SEa$)
DECLARE SUB playerlostgame ()
DECLARE SUB HumanoWin (Pozo&, Plata&, SEa$)
DECLARE SUB ComputerWin ()
DECLARE SUB DefCar (Para$, Num$, SE%, Motion%, Total%, SEVal%)
DECLARE SUB DrawCarta (Motion%, Total%, Monitor$, CartaType$, Row%, Col%, Num$, SE%, Sonido$)
DECLARE SUB Pantalla (Monitor$, Nombre$, Plata&, Apuesta$)
DECLARE SUB PlayBlk ()
DECLARE SUB Reglamento ()
DECLARE SUB NomInput (Nombre$, Monitor$, Sonido$)
DEFINT A-Z
CLS
RANDOMIZE TIMER
DIM SHARED Paleta(28), CartaCols(9), CCols(3), WinCol(4), Monitor$, Nombre$, Sonido$
OPEN "Blk21.cfg" FOR RANDOM AS #1 LEN = 8
GET #1, 3, Md$
CLOSE #1
IF Md$ = "True" THEN
NomInput2 Nombre$
ELSE
NomInput Nombre$, Monitor$, Sonido$
END IF
GOSUB SetColores
GOSUB SetWinCols
GOSUB SetCols
GOSUB SetColsCars
PlayBlk

SetCols:
IF Monitor$ = "M" THEN
RESTORE ColsMono
ELSE
RESTORE ColsColor
END IF
FOR b = 1 TO 9
READ CartaCols(b)
NEXT b
RETURN
ColsMono:DATA  3,11,19,27,35,43,51,60,68
ColsColor:DATA 2,6,10,14,18,22,26,30,34

SetWinCols:
IF Monitor$ = "M" THEN
RESTORE WinMono
ELSE
RESTORE WinColor
END IF
FOR ttt = 1 TO 4
READ WinCol(ttt)
NEXT ttt
RETURN
WinMono:DATA 34,33,35,34
WinColor:DATA 12,11,13,12



SetColsCars:
IF Monitor$ = "M" THEN
RESTORE CartaColsMono
ELSE
RESTORE CartaColsColor
END IF
FOR CCC = 1 TO 3
READ CCols(CCC)
NEXT CCC
RETURN
CartaColsMono:   DATA 11,8,74
CartaColsColor:   DATA 6,4,35

SetColores:
IF Monitor$ = "M" OR Monitor$ = "m" THEN
RESTORE Monocromatico
ELSE
RESTORE Acolor
END IF

FOR a = 1 TO 27
READ Paleta(a)
NEXT a
RETURN
Monocromatico:DATA 7,15,0,8,7,15,0,8,7,7,7,7,7,7,7,7,7,7,7,7,7,7 ,7,7,7,7,7
Acolor:DATA 2,3,1,12,3,10,0,4,12,4,3,12,2,14,1,2,3,4,5,6,7,8,9,10,11,12,13
END

SUB CompPlanta (Total, CTotal, Pozo&, Plata&, TotalM2, SEa$)
IF Total > 21 OR CTotal <= 21 AND CTotal > Total THEN ComputerWin
IF CTotal > 21 OR Total <= 21 AND Total > CTotal THEN HumanoWin Pozo&, Plata&, SEa$
IF CTotal = Total AND CTotal <= 21 AND Total <= 21 THEN EmpateWin Pozo&, Plata&, SEa$

IF TotalM2 > 21 OR CTotal <= 21 AND CTotal > TotalM2 AND TotalM2 > 2 THEN ComputerWin
IF CTotal > 21 AND TotalM2 > 2 OR TotalM2 <= 21 AND TotalM2 > CTotal AND TotalM2 > 2 THEN HumanoWin Pozo&, Plata&, SEa$
IF CTotal = TotalM2 AND CTotal <= 21 AND TotalM2 <= 21 AND TotalM2 > 2 THEN EmpateWin Pozo&, Plata&, SEa$

END SUB

SUB ComputerCars (Total, SE1Val, Se2Val, SE4Val, Num$, SE31, Pozo&, Plata&, TotalM2, SEa$, Num0$, SE0, Num31$, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numf$, SEf, Numg$, SEgg, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4)
dd = 0
Cols = CartaCols(2)
COLOR 7, 0
CTotal = SE1Val + Se2Val
GOSUB SetCTotal
LET CantVez = 1
DrawCarta Motion, Total, Monitor$, "Desc", 2, CartaCols(2), Num$, SE31, Sonido$
a = Total - SE4Val
10 IF a + 10 >= CTotal THEN
IF CTotal <= 15 OR CTotal <= a OR CTotal <= a + 3 THEN
Cols = Cols + CCols(2)
dd = dd + 1

IF dd = 1 THEN
Der:
Rep$ = "No"
DefCar "Comp", Num$, SE, sMotion, CTotal, SEVal
Verificador Num$, SE, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numf$, SEf, Numg$, SEgg, Nasum$, asSE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4
IF Rep$ = "Si" THEN GOTO Der
DrawCarta Motion, Total, Monitor$, "Desc", 2, Cols, Num$, SE, Sonido$
GOSUB SetCTotal
END IF

IF dd = 2 THEN
Der1:
Rep$ = "No"
DefCar "Comp", Numh$, SEh, sMotion, CTotal, SEVal
Verificador Numh$, SEh, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numf$, SEf, Numg$, SEgg, Num$, SE, Nusdmh$, SsdEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4
IF Rep$ = "Si" THEN GOTO Der
DrawCarta Motion, Total, Monitor$, "Desc", 2, Cols, Numh$, SEh, Sonido$
GOSUB SetCTotal
END IF

IF dd = 3 THEN
Der2:
Rep$ = "No"
DefCar "Comp", Numi$, SEi, sMotion, CTotal, SEVal
Verificador Numi$, SEi, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numf$, SEf, Numg$, SEgg, Num$, SE, Numh$, SEh, Numdi$, SdEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4
IF Rep$ = "Si" THEN GOTO Der
DrawCarta Motion, Total, Monitor$, "Desc", 2, Cols, Numi$, SEi, Sonido$
GOSUB SetCTotal
END IF

IF dd = 4 THEN
Der3:
Rep$ = "No"
DefCar "Comp", Numj$, SEj, sMotion, CTotal, SEVal
Verificador Numj$, SEj, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numf$, SEf, Numg$, SEgg, Num$, SE, Numh$, SEh, Numi$, SEi, Nufmj$, SEfj, Numk$, SEk, Num3$, SE3, Num4$, SE4
IF Rep$ = "Si" THEN GOTO Der
DrawCarta Motion, Total, Monitor$, "Desc", 2, Cols, Numj$, SEj, Sonido$
GOSUB SetCTotal
END IF

END IF
END IF
IF CTotal = 19 OR CTotal = 20 OR CTotal = 21 THEN
CompPlanta Total, CTotal, Pozo&, Plata&, TotalM2, SEa$
GOTO Fin
END IF
IF CantVez = 10 THEN
CompPlanta Total, CTotal, Pozo&, Plata&, TotalM2, SEa$
GOTO Fin
END IF
CantVez = CantVez + 1: IF dd = 4 THEN dd = 0: GOTO 10
CompPlanta Total, CTotal, Pozo&, Plata&, TotalM2, SEa$
GOTO Fin

SetCTotal:
CTotal = CTotal + SEVal
COLOR 7, 0: LOCATE 23, 1: PRINT "Total ∙";: COLOR Paleta(6), 0: PRINT CTotal
RETURN
Fin:
END SUB

SUB ComputerWin
COLOR Paleta(8), 0
LOCATE 8, WinCol(1): PRINT "█▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀█"
LOCATE 9, WinCol(1): PRINT "█               █"
LOCATE 10, WinCol(1): PRINT "█▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄█"
COLOR 31, 0: LOCATE 9, WinCol(3): PRINT "    YO GANO    "
COLOR 7, 0: WHILE INKEY$ <> "": WEND: SLEEP
END SUB

SUB Cx (Col, Text$)
IF Col = 1 THEN
COLOR Paleta(9), 0: PRINT Text$;
COLOR 7, 0
ELSEIF Col = 2 THEN
COLOR Paleta(10), 0: PRINT Text$;
COLOR 7, 0
ELSEIF Col = 3 THEN
COLOR Paleta(11), 0: PRINT Text$;
COLOR 7, 0
ELSEIF Col = 4 THEN
COLOR Paleta(12), 0: PRINT Text$;
COLOR 7, 0
ELSEIF Col = 5 THEN
COLOR Paleta(13), 0: PRINT Text$;
COLOR 7, 0
ELSEIF Col = 6 THEN
COLOR Paleta(14), 0: PRINT Text$;
COLOR 7, 0
END IF
END SUB

SUB DefCar (Para$, Num$, SE, Motion, Total, SEVal)
SDC:
CE = INT(RND * 13 + 1)
SE = INT(RND * 4 + 1)
IF CE = 1 THEN Num$ = "A": LET Valo = 1
IF CE = 2 THEN Num$ = "2":  LET Valo = 2
IF CE = 3 THEN Num$ = "3":  LET Valo = 3
IF CE = 4 THEN Num$ = "4": LET Valo = 4
IF CE = 5 THEN Num$ = "5": LET Valo = 5
IF CE = 6 THEN Num$ = "6": LET Valo = 6
IF CE = 7 THEN Num$ = "7": LET Valo = 7
IF CE = 8 THEN Num$ = "8": LET Valo = 8
IF CE = 9 THEN Num$ = "9": LET Valo = 9
IF CE = 10 THEN Num$ = "10": LET Valo = 10
IF CE = 11 THEN Num$ = "J": LET Valo = 10
IF CE = 12 THEN Num$ = "Q": LET Valo = 10
IF CE = 13 THEN Num$ = "K": LET Valo = 10

IF Para$ = "Hum" THEN
Total = Total + Valo
IF CE = 1 THEN Motion = 10
IF Total + Motion = 21 THEN
Total = 21: Motion = 0
END IF
END IF
SEVal = Valo
END SUB

SUB DrawCarta (Motion, Total, Monitor$, CartaType$, Row, Col, Num$, SE, Sonido$)
IF SE = 1 THEN Sig$ = CHR$(3)
IF SE = 2 THEN Sig$ = CHR$(4)
IF SE = 3 THEN Sig$ = CHR$(5)
IF SE = 4 THEN Sig$ = CHR$(6)

IF Monitor$ = "M" THEN
IF CartaType$ = "Desc" THEN
COLOR 0, 7
LOCATE Row, Col: PRINT "█▀▀▀▀▀█"
LOCATE Row + 1, Col: PRINT "█ "; Sig$; "   █"
LOCATE Row + 2, Col: PRINT "█     █"
LOCATE Row + 3, Col: PRINT "█";: COLOR Paleta(3), Paleta(2)
IF Num$ = "10" THEN
PRINT " "; Num$; "  ";: COLOR 0, 7: PRINT "█"
ELSE
PRINT "  "; Num$; "  ";: COLOR 0, 7: PRINT "█"
END IF
LOCATE Row + 4, Col: PRINT "█     █"
LOCATE Row + 5, Col: PRINT "█   "; Sig$; " █"
LOCATE Row + 6, Col: PRINT "█▄▄▄▄▄█"
ELSE
LOCATE 2, 11: PRINT "█▀▀▀▀▀█"
LOCATE 3, 11: PRINT "█ ∙ ∙ █"
LOCATE 4, 11: PRINT "█  ∙  █"
LOCATE 5, 11: PRINT "█ ∙ ∙ █"
LOCATE 6, 11: PRINT "█  ∙  █"
LOCATE 7, 11: PRINT "█ ∙ ∙ █"
LOCATE 8, 11: PRINT "█▄▄▄▄▄█"
END IF
ELSE
IF Sig$ = CHR$(3) OR Sig$ = CHR$(4) THEN
LET S = 4: LET F = 7
ELSE
LET S = 0: LET F = 7
END IF
IF CartaType$ = "Desc" THEN
COLOR 0, 7
LOCATE Row, Col: PRINT "█▀▀▀█"
LOCATE Row + 1, Col: PRINT "█ ";: COLOR S, F: PRINT Sig$; " ";: COLOR 0, 7: PRINT "█"
LOCATE Row + 2, Col: PRINT "█   █"
LOCATE Row + 3, Col: PRINT "█";: COLOR Paleta(3), Paleta(2)
IF Num$ = "10" THEN
PRINT Num$; " ";: COLOR 0, 7: PRINT "█"
ELSE
PRINT " "; Num$; " ";: COLOR 0, 7: PRINT "█"
END IF
LOCATE Row + 4, Col: PRINT "█   █"
LOCATE Row + 5, Col: PRINT "█ ";: COLOR S, F: PRINT Sig$;: COLOR 0, 7: PRINT " █"
LOCATE Row + 6, Col: PRINT "█▄▄▄█"
ELSE
LOCATE 2, 6: PRINT "█▀▀▀█"
LOCATE 3, 6: PRINT "█∙ ∙█"
LOCATE 4, 6: PRINT "█ ∙ █"
LOCATE 5, 6: PRINT "█∙ ∙█"
LOCATE 6, 6: PRINT "█ ∙ █"
LOCATE 7, 6: PRINT "█∙ ∙█"
LOCATE 8, 6: PRINT "█▄▄▄█"
END IF
END IF
COLOR 7, 0
IF Total = CTotal THEN
IF Total + Motion = 21 THEN CTotal = 21
GOTO Segr
END IF

IF Total + Motion = 21 THEN Total = 21
LOCATE 21, 1: PRINT "Total ∙";: COLOR Paleta(6), 0: PRINT Total; "        "
IF Motion = 10 AND Total + Motion < 21 THEN
COLOR 7, 0: LOCATE 21, 12
PRINT "o";
COLOR Paleta(6), 0: PRINT Total + 10
END IF
Segr:
IF Sonido$ = "S" THEN
SOUND 130, 1: SOUND 0, 4
END IF
COLOR 0, 7
END SUB

SUB EmpateWin (Pozo&, Plata&, SEa$)
COLOR Paleta(8), 0
LOCATE 8, WinCol(1): PRINT "█▀▀▀▀▀▀▀▀▀▀▀▀▀▀█ "
LOCATE 9, WinCol(1): PRINT "█              █ "
LOCATE 10, WinCol(1): PRINT "█▄▄▄▄▄▄▄▄▄▄▄▄▄▄█ "
COLOR 31, 0: LOCATE 9, WinCol(3): PRINT "    EMPATE    "
COLOR Paleta(1)
LOCATE 8, WinCol(1) + 16: PRINT "▓"
LOCATE 9, WinCol(1) + 16: PRINT "▓"
LOCATE 10, WinCol(1) + 16: PRINT "▓"
COLOR 7, 0: WHILE INKEY$ <> "": WEND: SLEEP
Plata& = Plata& + Pozo& / 2
END SUB


SUB HumanoWin (Pozo&, Plata&, SEa$)
COLOR Paleta(8), 0
LOCATE 8, WinCol(1): PRINT "█▀▀▀▀▀▀▀▀▀▀▀▀▀▀█"
LOCATE 9, WinCol(1): PRINT "█              █"
LOCATE 10, WinCol(1): PRINT "█▄▄▄▄▄▄▄▄▄▄▄▄▄▄█"
COLOR 31, 0: LOCATE 9, WinCol(3): PRINT "  USTED GANA  "
COLOR Paleta(1)
LOCATE 8, WinCol(1) + 16: PRINT "▓"
LOCATE 9, WinCol(1) + 16: PRINT "▓"
LOCATE 10, WinCol(1) + 16: PRINT "▓"
COLOR 7, 0: WHILE INKEY$ <> "": WEND: SLEEP
Plata& = Plata& + Pozo&
END SUB

SUB Mesa
COLOR Paleta(1), 0
FOR aff = 10 TO 16: LOCATE aff: PRINT STRING$(80, "▓"): NEXT
COLOR 0, 7
LOCATE 14, CCols(3): PRINT "█▀▀▀█"
LOCATE 15, CCols(3): PRINT "█   █"
LOCATE 16, CCols(3): PRINT "█▄▄▄█"
END SUB

SUB NomInput (Nombre$, Monitor$, Sonido$)
Start0:
CLS
Start1:
LOCATE 5, 53: PRINT ".-"
LOCATE 5, 15: PRINT "Su Nombre (8 Letras máximo) ∙ "
LOCATE 5, 45: INPUT "", Nombre$
Nombre$ = UCASE$(Nombre$)
IF Nombre$ = "" THEN : GOTO Start1
IF LEN(Nombre$) > 8 THEN
SOUND 100, 6
CLS : GOTO Start1
END IF
DO
LOCATE 8, 59: PRINT "                                                 "
LOCATE 8, 15: PRINT "Su monitor es blanco y negro o a colores (BN/C) ?  "
LOCATE 8, 64: INPUT "", Monitor$
Monitor$ = UCASE$(Monitor$)
LOOP UNTIL Monitor$ = "BN" OR Monitor$ = "C"
IF Monitor$ = "BN" THEN Monitor$ = "M"
WHILE INKEY$ <> "": WEND

DO
LOCATE 11, 15: PRINT "Sonido (S/N) ? "
LOCATE 11, 30: INPUT "", Sonido$
Sonido$ = UCASE$(Sonido$)
LOOP UNTIL Sonido$ = "S" OR Sonido$ = "N"
WHILE INKEY$ <> "": WEND

DO
Null$ = CHR$(0)
Preg$ = INKEY$
LOCATE 15, 15: PRINT "F1 Manual De Instrucciones"
LOCATE 18, 15: PRINT "ESC para salir"
LOCATE 19, 15: PRINT "BARRA para jugar"
LOCATE 16, 15: PRINT "F2 Graba Configuración"
LOCATE 17, 15: PRINT "F3 Nueva Configuración"

SELECT CASE Preg$
CASE CHR$(27)
CLS : END
CASE CHR$(32)
GOTO Lista
CASE Null$ + CHR$(59)
Reglamento
WHILE INKEY$ <> "": WEND
CASE Null$ + CHR$(60)
Modo$ = "True"
OPEN "blk21.cfg" FOR RANDOM AS #1 LEN = 8
PUT #1, 1, Monitor$
PUT #1, 2, Sonido$
PUT #1, 3, Modo$
CLOSE #1
CASE Null$ + CHR$(61)
OPEN "blk21.cfg" FOR RANDOM AS #1 LEN = 8
CLOSE #1
KILL "blk21.cfg"
GOTO Start0
CASE ELSE
END SELECT
LOOP
Lista:
END SUB

SUB NomInput2 (Nombre$)
COLOR 7, 0: CLS : WIDTH 80
Starts:
LOCATE 5, 54: PRINT ".-"
LOCATE 5, 16: PRINT "Su Nombre (8 Letras máximo) ∙ "
LOCATE 5, 46: INPUT "", Nombre$
Nombre$ = UCASE$(Nombre$)
IF Nombre$ = "" THEN : GOTO Starts
IF LEN(Nombre$) > 8 THEN
SOUND 100, 6
CLS : GOTO Starts
END IF
DO
Null$ = CHR$(0)
Preg$ = INKEY$
LOCATE 16, 15: PRINT "F2 Graba Configuración"
LOCATE 17, 15: PRINT "F3 Nueva Configuración"
LOCATE 15, 15: PRINT "F1 Manual De Instrucciones"
LOCATE 18, 15: PRINT "ESC para salir"
LOCATE 19, 15: PRINT "BARRA para jugar"
SELECT CASE Preg$
CASE CHR$(27)
CLS : END
CASE CHR$(32)
GOTO Listas
CASE Null$ + CHR$(61)
OPEN "blk21.cfg" FOR RANDOM AS #1 LEN = 8
CLOSE #1
KILL "blk21.cfg"
NomInput Nombre$, Monitor$, Sonido$
GOTO Listas
CASE Null$ + CHR$(59)
Reglamento
WHILE INKEY$ <> "": WEND
CASE ELSE
END SELECT
LOOP
Listas:
END SUB

SUB Pantalla (Monitor$, Nombre$, Plata&, Apuesta$)
CLS
IF Monitor$ = "C" THEN
WIDTH 40
COLOR Paleta(1)
FOR s5 = 1 TO 17: LOCATE s5: PRINT STRING$(40, "▓"): NEXT
ELSE
FOR s6 = 1 TO 17: LOCATE s6: PRINT STRING$(80, "▓"): NEXT
END IF
PRINT: COLOR 7, 0
PRINT "Pozo ∙";: COLOR 15, 0: PRINT VAL(Apuesta$) * 2: COLOR 7, 0
PRINT Nombre$; " ∙";: COLOR Paleta(5): PRINT Plata&: COLOR 7, 0
LOCATE 19, 25: PRINT "ENTER - Carta"
LOCATE 20, 25: PRINT "BARRA - Basta"
END SUB

SUB PlayBlk
Plata& = 10000
PlayMano:
gg = 0: Rep$ = "No": d$ = "No": SEa$ = "False": Asegura$ = "False": Duplica$ = "False": SeAbre$ = "False"
IF Plata& = 0 THEN playerlostgame
IF Plata& >= 100000 THEN playerwingame Plata&
TotalM2 = 0: Total = 0: Motion = 0
COLOR 7, 0: WHILE INKEY$ <> "": WEND
Cols = CCols(1)
WIDTH 80: CLS
LOCATE 1, 18: PRINT "Señor "; Nombre$; ", usted tiene";: COLOR Paleta(9): PRINT Plata&;: COLOR 7: PRINT "dólares"
LOCATE 2, 18: PRINT "¿ Cuánto desea apostar (Mínimo 10) ?"
LOCATE 4, 32: INPUT "", Apuesta$
SELECT CASE Apuesta$
CASE CHR$(13)
CASE "1" TO "999999"
IF LEN(Apuesta$) > 6 OR VAL(Apuesta$) > Plata& OR VAL(Apuesta$) < 10 THEN
SOUND 100, 6: GOTO PlayMano
END IF
CASE ELSE
IF Sonido$ = "S" THEN SOUND 100, 6
GOTO PlayMano
END SELECT
Plata& = Plata& - VAL(Apuesta$)
Pozo& = VAL(Apuesta$) * 2
Pantalla Monitor$, Nombre$, Plata&, Apuesta$
DefiCar:
Rep$ = "No": Total = 0: Motion = 0: CTotal = 0
DefCar "Comp", Num0$, SE0, Motion, CTotal, SE1Val
DefCar "Comp", Num31$, SE31, Motion, CTotal, Se2Val
DefCar "Hum", Num1$, SE1, Motion, Total, SE3Val
DefCar "Hum", Num2$, SE2, Motion, Total, SE4Val
Verificador "Ver", h, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numf$, SEf, Numg$, SEgg, Num$, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4
IF Rep$ = "Si" THEN GOTO DefiCar
DrawCarta Motion, CTotal, Monitor$, "Desc", 2, CartaCols(1), Num0$, SE0, Sonido$
DrawCarta Motion, CTotal, Monitor$, "Tapada", 2, CartaCols(2), Num31$, SE31, Sonido$
DrawCarta Motion, Total, Monitor$, "Desc", 10, CartaCols(1), Num1$, SE1, Sonido$
DrawCarta Motion, Total, Monitor$, "Desc", 10, CartaCols(2), Num2$, SE2, Sonido$
IF SE3Val + SE4Val = 10 OR SE3Val + SE4Val = 11 THEN Duplica$ = "True"
IF Num1$ = Num2$ THEN SeAbre$ = "True"
IF SE1Val = 1 THEN Asegura$ = "True"
IF SE1Val = 1 AND Se2Val = 10 THEN
DrawCarta Motion, Total, Monitor$, "Desc", 2, CartaCols(2), Num31$, SE31, Sonido$
COLOR 7, 0: LOCATE 23, 1: PRINT "Total ∙";: COLOR Paleta(6), 0: PRINT "21"
ComputerWin
GOTO PlayMano
ELSE
IF SE1Val = 10 AND Se2Val = 1 THEN
DrawCarta Motion, Total, Monitor$, "Desc", 2, CartaCols(2), Num31$, SE31, Sonido$
COLOR 7, 0: LOCATE 23, 1: PRINT "Total ∙";: COLOR Paleta(6), 0: PRINT "21"
ComputerWin
GOTO PlayMano
ELSE
IF Total = 21 THEN
HumanoWin Pozo&, Plata&, SEa$
GOTO PlayMano
END IF
END IF
END IF
Vol:
COLOR 7, 0
IF Asegura$ = "True" THEN
LOCATE 21, 25: PRINT "F1    - Asegura"
END IF
IF Duplica$ = "True" THEN
LOCATE 22, 25: PRINT "F2    - Duplica"
END IF
IF SeAbre$ = "True" THEN
LOCATE 23, 25: PRINT "F3    - Se Abre"
END IF
DO
DO
Kbd$ = INKEY$
Null$ = CHR$(0)
LOOP UNTIL Kbd$ = CHR$(13) OR Kbd$ = CHR$(27) OR Kbd$ = CHR$(32) OR Kbd$ = Null$ + CHR$(59) OR Kbd$ = Null$ + CHR$(60) OR Kbd$ = Null$ + CHR$(61)
IF Kbd$ = CHR$(13) THEN
GOSUB Blank
gg = gg + 1
Cols = Cols + CCols(2)

IF gg = 1 THEN
DefiCar1:
Rep$ = "No"
DefCar "Hum", Numa$, SEa, Motion, Total, SEVal
Verificador Numa$, SEa, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numq$, SEq, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numf$, SEf, Numg$, SEgg, Num$, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4
IF Rep$ = "Si" THEN Total = Total - SEVal: GOTO DefiCar1
DrawCarta Motion, Total, Monitor$, "Desc", 10, Cols, Numa$, SEa, Sonido$
END IF
IF gg = 2 THEN
DefiCar2:
Rep$ = "No"
DefCar "Hum", Numb$, SEb, Motion, Total, SEVal
Verificador Numb$, SEb, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numq$, SEq, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numf$, SEf, Numg$, SEgg, Num$, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4
IF Rep$ = "Si" THEN Total = Total - SEVal: GOTO DefiCar2
DrawCarta Motion, Total, Monitor$, "Desc", 10, Cols, Numb$, SEb, Sonido$
END IF
IF gg = 3 THEN
DefiCar3:
Rep$ = "No"
DefCar "Hum", Numc$, SEc, Motion, Total, SEVal
Verificador Numc$, SEc, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numq$, SEq, Numd$, SEd, Nume$, SEe, Numf$, SEf, Numg$, SEgg, Num$, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4
IF Rep$ = "Si" THEN Total = Total - SEVal: GOTO DefiCar3
DrawCarta Motion, Total, Monitor$, "Desc", 10, Cols, Numc$, SEc, Sonido$
END IF
IF gg = 4 THEN
DefiCar4:
Rep$ = "No"
DefCar "Hum", Numd$, SEd, Motion, Total, SEVal
Verificador Numd$, SEd, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numq$, SEq, Nume$, SEe, Numf$, SEf, Numg$, SEgg, Num$, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4
IF Rep$ = "Si" THEN Total = Total - SEVal: GOTO DefiCar4
DrawCarta Motion, Total, Monitor$, "Desc", 10, Cols, Numd$, SEd, Sonido$
END IF
IF gg = 5 THEN
DefiCar5:
Rep$ = "No"
DefCar "Hum", Nume$, SEe, Motion, Total, SEVal
Verificador Nume$, SEe, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Numq$, SEq, Numf$, SEf, Numg$, SEgg, Num$, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4
IF Rep$ = "Si" THEN Total = Total - SEVal: GOTO DefiCar5
DrawCarta Motion, Total, Monitor$, "Desc", 10, Cols, Nume$, SEe, Sonido$
END IF
IF gg = 6 THEN
DefiCar6:
Rep$ = "No"
DefCar "Hum", Numf$, SEf, Motion, Total, SEVal
Verificador Numf$, SEf, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numq$, SEq, Numg$, SEgg, Num$, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4
IF Rep$ = "Si" THEN Total = Total - SEVal: GOTO DefiCar6
DrawCarta Motion, Total, Monitor$, "Desc", 10, Cols, Numf$, SEf, Sonido$
END IF
IF gg = 7 THEN
DefiCar7:
Rep$ = "No"
DefCar "Hum", Numg$, SEgg, Motion, Total, SEVal
Verificador Numg$, SEgg, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numq$, SEq, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numf$, SEf, Numg$, SEgg, Num$, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4
IF Rep$ = "Si" THEN Total = Total - SEVal: GOTO DefiCar7
DrawCarta Motion, Total, Monitor$, "Desc", 10, Cols, Numg$, SEgg, Sonido$
END IF

IF Total > 21 AND SEa$ = "True" THEN
d$ = "Si": GOSUB Denver
GOTO PlayMano
END IF
IF Total = 21 AND SEa$ = "True" THEN
GOTO Denver
GOTO PlayMano
END IF
IF Total > 21 THEN
ComputerWin
GOTO PlayMano
END IF
IF Total = 21 THEN
ComputerCars Total, SE1Val, Se2Val, SE4Val, Num31$, SE31, Pozo&, Plata&, TotalM2, SEa$, Num0$, SE0, Num31$, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numf$, SEf, Numg$, SEgg, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4
GOTO PlayMano
END IF
END IF
IF Kbd$ = CHR$(27) THEN NomInput2 Nombre$
IF Kbd$ = CHR$(32) THEN
IF SEa$ = "True" THEN
GOSUB Blank
GOSUB Denver
SEa$ = "False"
GOTO PlayMano
END IF
GOSUB Blank
IF Total + Motion <= 21 THEN Total = Total + Motion
ComputerCars Total, SE1Val, Se2Val, SE4Val, Num31$, SE31, Pozo&, Plata&, TotalM2, SEa$, Num0$, SE0, Num31$, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numf$, SEf, Numg$, SEgg, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4
GOTO PlayMano
END IF

IF Kbd$ = Null$ + CHR$(59) THEN
IF Asegura$ = "True" THEN
Asegura$ = "False"
GOSUB Blank
InpO:: COLOR 7, 0
LOCATE 23, 1: PRINT "(Hasta";: COLOR Paleta(6): PRINT INT(VAL(Apuesta$) / 2);: COLOR 7, 0: PRINT ") ";
INPUT "", PltAsegura$
IF VAL(PltAsegura$) > VAL(Apuesta$) / 2 OR PltAsegura$ = "" OR LEN(PltAsegura$) > 6 THEN
SOUND 100, 6: GOTO InpO
END IF
Plata& = Plata& + VAL(PltAsegura$)
Pozo& = Pozo& - VAL(PltAsegura$)
LOCATE 19, 1: PRINT "Pozo ∙ ";: COLOR 15, 0: PRINT Pozo&: COLOR 7, 0
LOCATE 20, 1: PRINT Nombre$; " ∙";: COLOR Paleta(5), 0: PRINT Plata&: COLOR 7, 0
GOSUB Blank
ELSE
SOUND 100, 6
END IF
END IF
IF Kbd$ = Null$ + CHR$(60) THEN
IF Duplica$ = "True" THEN
Duplica$ = "False"
GOSUB Blank
IF Plata& > Pozo& THEN
Cols = Cols + CCols(2)
Plata& = INT(Plata& - Pozo& / 2)
Pozo& = Pozo& + Pozo&
LOCATE 19, 1: PRINT "Pozo ∙";: COLOR 15, 0: PRINT Pozo&: COLOR 7, 0
LOCATE 20, 1: PRINT Nombre$; " ∙";: COLOR Paleta(5), 0: PRINT Plata&: COLOR 7, 0
depota:
Rep$ = "No"
DefCar "Hum", Num5$, SE5, Motion, Total, SEVal
Verificador Num5$, SE5, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numq$, SEq, Numg$, SEgg, Num$, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Neum4$, efSE4
IF Rep$ = "Si" THEN Total = Total - SEVal: GOTO depota
DrawCarta Motion, Total, Monitor$, "Desc", 10, Cols, Num5$, SE5, Sonido$
GOSUB Blank
ComputerCars Total, SE1Val, Se2Val, SE4Val, Num31$, SE31, Pozo&, Plata&, TotalM2, SEa$, Num0$, SE0, Num31$, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numf$, SEf, Numg$, SEgg, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4
GOTO PlayMano
ELSE
SOUND 100, 6
END IF
END IF
END IF

IF Kbd$ = Null$ + CHR$(61) THEN
IF SeAbre$ = "True" THEN
SeAbre$ = "False"
GOSUB Blank
Plata& = INT(Plata& - Pozo& / 2)
Pozo& = Pozo& + Pozo&
SEa$ = "True": COLOR 7, 0
LOCATE 19, 1: PRINT "Pozo ∙";: COLOR 15, 0: PRINT Pozo&: COLOR 7, 0
LOCATE 20, 1: PRINT Nombre$; " ∙";: COLOR 3, 0: PRINT Plata&: COLOR 7, 0
TotalM2 = Total / 2
Total = Total / 2
ss:
Rep$ = "No"
DefCar "Hum", Num3$, SE3, Motion, Total, SEVal
Verificador Num3$, SE3, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numq$, SEq, Numg$, SEgg, Num$, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Numd3$, SdE3, Num4$, SE4
IF Rep$ = "Si" THEN Total = Total - SEVal: GOTO ss
DrawCarta Motion, Total, Monitor$, "Desc", 10, CartaCols(2), Num3$, SE3, Sonido$
DrawCarta Motion, Total, Monitor$, "Desc", 10, CartaCols(6), Num2$, SE2, Sonido$
ss2:
Rep$ = "No"
DefCar "Hum", Num4$, SE4, Motion, TotalM2, SEVal
Verificador Num4$, SE4, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numq$, SEq, Numg$, SEgg, Num$, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Neum4$, efSE4
IF Rep$ = "Si" THEN Total = Total - SEVal: GOTO ss2
DrawCarta Motion, Total, Monitor$, "Desc", 10, CartaCols(7), Num4$, SE4, Sonido$
Mesa
DrawCarta Motion, Total, Monitor$, "Desc", 10, CartaCols(1), Num1$, SE1, Sonido$
DrawCarta Motion, Total, Monitor$, "Desc", 10, CartaCols(2), Num3$, SE3, Sonido$
COLOR 0, 7: LOCATE 15, CCols(3) + 1: PRINT TotalM2;: LOCATE 15, CCols(3) + 4: PRINT "█": COLOR 7, 0
LOCATE 21: PRINT "Total ∙";: COLOR Paleta(6), 0: PRINT Total; "        "
COLOR 7, 0: LOCATE 22: PRINT "Tot.M2 ∙";: COLOR Paleta(6): PRINT TotalM2
GOSUB Blank
END IF
END IF
LOOP


Blank:
COLOR 7, 0: LOCATE 21, 24: PRINT "                "
LOCATE 22, 24: PRINT "                "
LOCATE 23, 24: PRINT "                "
LOCATE 23, 1: PRINT "                         "
RETURN

Denver:
Cols = CartaCols(2)
Mesa
LOCATE 15, CCols(3) + 1
IF d$ = "Si" THEN
PRINT " -"
ELSE
LOCATE 15, CCols(3) + 1: PRINT Total: LOCATE 15, CCols(3) + 4: PRINT "█"
END IF
DrawCarta Motion, Total, Monitor$, "Desc", 10, CartaCols(1), Num1$, SE1, Sonido$
DrawCarta Motion, Total, Monitor$, "Desc", 10, CartaCols(2), Num4$, SE4, Sonido$
DO
DO
Kbd2$ = INKEY$
LOOP UNTIL Kbd2$ = CHR$(13) OR Kbd2$ = CHR$(27) OR Kbd2$ = CHR$(32)
IF Kbd2$ = CHR$(27) THEN END
IF Kbd2$ = CHR$(32) THEN
ComputerCars Total, SE1Val, Se2Val, SE4Val, Num31$, SE31, Pozo&, Plata&, TotalM2, SEa$, Num0$, SE0, Num31$, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numf$, SEf, Numg$, SEgg, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4
GOTO PlayMano
END IF

IF Kbd2$ = CHR$(13) THEN
Cols = Cols + CCols(2)
sdsd:
Rep$ = "No"
DefCar "Hum", Nuum$, SEuu, Motion, TotalM2, SeValors
Verificador Nuum$, SEuu, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numq$, SEq, Numg$, SEgg, Num$, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Neum4$, efSE4
IF Rep$ = "Si" THEN TotalM2 = TotalM2 - SEVal: GOTO sdsd
DrawCarta Motion, Total, Monitor$, "Desc", 10, Cols, Nuum$, SEuu, Sonido$

COLOR 7, 0: LOCATE 22: PRINT "Tot.M2 ∙";: COLOR Paleta(6): PRINT TotalM2
IF TotalM2 > 21 OR TotalM2 = 21 THEN
ComputerCars Total, SE1Val, Se2Val, SE4Val, Num31$, SE31, Pozo&, Plata&, TotalM2, SEa$, Num0$, SE0, Num31$, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numf$, SEf, Numg$, SEgg, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4
GOTO PlayMano
END IF
END IF
LOOP
RETURN
END SUB

SUB playerlostgame
WHILE INKEY$ <> "": WEND: CLS : WIDTH 80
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
NomInput2 Nombre$
PlayBlk
bt:
COLOR 7, 0: LOCATE 5, 13: PRINT "▀"
LOCATE 6, 13: PRINT "  ▀▀▀▀▀▀▀▀▀▀▀"
LOCATE 6, 47: PRINT "▀▀▀▀▀▀▀▀▀▀▀ "
LOCATE 5, 59: PRINT "▀"
IF Monitor$ = "C" THEN COLOR 7, 4
RETURN
END SUB

SUB playerwingame (Plata&)
CLS : WIDTH 80: WHILE INKEY$ <> "": WEND
Pal = Paleta(15)
DO
COLOR 7, 0
LOCATE 18, 13: PRINT " █   █";: Cx 2, " █▀▀▀█": Cx 4, " █   █": Cx 3, "      █   █": Cx 5, "   █   ": Cx 6, "█▄  █": Cx 2, "     ██"
LOCATE 19, 13: PRINT " █   █";: Cx 2, " █   █": Cx 4, " █   █": Cx 3, "      █   █": Cx 5, "   █   ": Cx 6, "█▐▌ █": Cx 2, "    ██"
LOCATE 20, 13: PRINT " ▀▀█▀▀";: Cx 2, " █   █": Cx 4, " █   █": Cx 3, "      █ ▄ █": Cx 5, "   █   ": Cx 6, "█ █ █": Cx 2, "   ██ "
LOCATE 21, 13: PRINT "   █  ";: Cx 2, " █   █": Cx 4, " █   █": Cx 3, "      █ █ █": Cx 5, "   █   ": Cx 6, "█ ▐▌█": Cx 2, "  ▀   "
LOCATE 22, 13: PRINT "   █  ";: Cx 2, " █▄▄▄█": Cx 4, " █▄▄▄█": Cx 3, "      █▄█▄█": Cx 5, "   █   ": Cx 6, "█  ▀█": Cx 2, " ██    "
COLOR Paleta(Pal), 0
LOCATE 2, 1: PRINT STRING$(80, "$")
LOCATE 15, 1: PRINT STRING$(79, "$")
LOCATE 8, 1: PRINT STRING$(79, "$")
FOR s1 = 1 TO 16: LOCATE s1, 39: PRINT "$$": NEXT
FOR s2 = 2 TO 8: LOCATE s2, 1: PRINT "$$": NEXT
FOR s3 = 8 TO 15: LOCATE s3, 79: PRINT "$$": NEXT
SLEEP 1: FOR s4 = 1 TO 16:  LOCATE s4: PRINT TAB(80); " ": LOCATE s4, 39: PRINT "$$": NEXT
SLEEP 1
Pal = Pal + 1
IF Pal = 28 THEN Pal = 15
LOOP UNTIL INKEY$ = " "
TopTen Plata&
NomInput2 Nombre$
PlayBlk
END SUB

SUB Reglamento
CLS
OPEN "manual.rgl" FOR INPUT AS #1
FOR sd1 = 1 TO 23
LINE INPUT #1, Li$
IF sd1 = 1 THEN COLOR 15, 0: PRINT Li$: COLOR 7, 0 ELSE PRINT Li$
NEXT
LOCATE 4: PRINT "MNB Sistemas - Mariano Nicolas Birnios"
LOCATE 5: PRINT "Tel.: 942 - 5779"
SLEEP: CLS
FOR sd1 = 1 TO 24
LINE INPUT #1, Li$
PRINT Li$
COLOR 15, 0: LOCATE 1, 1: PRINT CHR$(4): LOCATE 1, 11: PRINT CHR$(4)
COLOR 15, 0: LOCATE 12, 1: PRINT CHR$(4): LOCATE 12, 11: PRINT CHR$(4)
COLOR 15, 0: LOCATE 18, 1: PRINT CHR$(4): LOCATE 18, 11: PRINT CHR$(4)
LOCATE sd1: COLOR 7, 0
NEXT
SLEEP: CLS
FOR sds = 1 TO 23
LINE INPUT #1, Li$
PRINT Li$
LOCATE 11: COLOR 15, 0: PRINT CHR$(4)
LOCATE 12: PRINT CHR$(4)
LOCATE 15: PRINT CHR$(4)
LOCATE 16: PRINT CHR$(4)
LOCATE 19: PRINT CHR$(4)
COLOR 7, 0: LOCATE sds
NEXT
LOCATE 21, 20: PRINT "MNB Sistemas"
SLEEP: CLS
CLOSE #1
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
SUB TopTen (Plata&)
CLS

OPEN "Top3.dat" FOR RANDOM AS #1 LEN = 8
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
END SUB

DEFINT A-Z
SUB Verificador (N$, S, Num0$, SE0, Num31$, SE31, Num1$, SE1, Num2$, SE2, Rep$, Numa$, SEa, Numb$, SEb, Numc$, SEc, Numd$, SEd, Nume$, SEe, Numf$, SEf, Numg$, SEgg, Num$, SE, Numh$, SEh, Numi$, SEi, Numj$, SEj, Numk$, SEk, Num3$, SE3, Num4$, SE4)
IF N$ = "Ver" THEN
IF Num0$ = Num31$ AND SE0 = SE31 THEN Rep$ = "Si"
IF Num0$ = Num1$ AND SE0 = SE1 THEN Rep$ = "Si"
IF Num0$ = Num2$ AND SE0 = SE2 THEN Rep$ = "Si"
IF Num31$ = Num1$ AND SE31 = SE1 THEN Rep$ = "Si"
IF Num31$ = Num2$ AND SE31 = SE2 THEN Rep$ = "Si"
IF Num1$ = Num2$ AND SE1 = SE2 THEN Rep$ = "Si"
ELSE
IF N$ = Num0$ AND S = SE0 THEN Rep$ = "Si"
IF N$ = Num31$ AND S = SE31 THEN Rep$ = "Si"
IF N$ = Num1$ AND S = SE1 THEN Rep$ = "Si"
IF N$ = Num2$ AND S = SE2 THEN Rep$ = "Si"
IF N$ = Numa$ AND S = SEa THEN Rep$ = "Si"
IF N$ = Numb$ AND S = SEb THEN Rep$ = "Si"
IF N$ = Numc$ AND S = SEc THEN Rep$ = "Si"
IF N$ = Numd$ AND S = SEd THEN Rep$ = "Si"
IF N$ = Nume$ AND S = SEe THEN Rep$ = "Si"
IF N$ = Numf$ AND S = SEf THEN Rep$ = "Si"
IF N$ = Num$ AND S = SE THEN Rep$ = "Si"
IF N$ = Numh$ AND S = SEh THEN Rep$ = "Si"
IF N$ = Numi$ AND S = SEi THEN Rep$ = "Si"
IF N$ = Numj$ AND S = SEj THEN Rep$ = "Si"
IF N$ = Numk$ AND S = SEk THEN Rep$ = "Si"
IF N$ = Num4$ AND S = SE4 THEN Rep$ = "Si"
IF N$ = Num3$ AND S = SE3 THEN Rep$ = "Si"
END IF
END SUB