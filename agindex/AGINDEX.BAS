DECLARE SUB LisListado ()
DECLARE SUB LisRegxReg ()
DECLARE SUB BusListado ()
DECLARE SUB BusRegxReg ()
DECLARE SUB MenuBuscar ()
DECLARE SUB MenuListar ()
DECLARE SUB Borrar.Modificar ()
DECLARE SUB Modificar ()
DECLARE SUB Index ()
DECLARE SUB Intro (Texto$, Tam%, Variable$, Row%, Col%)
DECLARE SUB Ampliar ()
DECLARE SUB Eliminar ()
DECLARE SUB Buscar ()
DECLARE SUB Listar ()
DECLARE SUB Menu (Row1%, Row2%, Row3%, Row4%, Row5%, Row6%, Col%, m1$, m2$, m3$, m4$, m5$, m6$, Opcion%)
DECLARE SUB CLR (Row1%, Col1%, Row2%, Col2%, Car$, Colorr%)
DECLARE SUB RowCol (Row%, Col%, Texto%, Fondo%, Texto$)
DECLARE SUB Recuadro (Row1%, Col1%, Row2%, Col2%, Caracter$, Modo$, ColorCua%)
DEFINT A-Z
ON ERROR GOTO Errores
'Agenda por Mariano Nicolás Birnios
CLS
SCREEN 0: WIDTH 80
CLS
OPTION BASE 1
DIM SHARED Row(8), Enter$, Persona$(1 TO 300, 5), MaxDim, Per$(1 TO 300, 5)
DIM SHARED Nombre$(300), Direccion$(300), Tel$(300), CP$(300), Localidad$(300)
DO
CLR 1, 1, 23, 80, "▓", 7
CLR 2, 3, 22, 78, "▒", 7
CLR 3, 5, 21, 76, "▓", 8
CLR 5, 7, 20, 74, " ", 0

Recuadro 4, 7, 20, 73, "║", "Box", 7
Recuadro 4, 7, 6, 22, "│", "Box", 7
Recuadro 4, 58, 6, 73, "│", "Box", 7
RowCol 18, 0, 7, 0, "Seleccione la opción deseada con "
RowCol 5, 9, 23, 0, "MNB Sistemas"
RowCol 5, 60, 23, 0, "Agindex 1.00"

m1$ = " ESCRIBIR/AMPLIAR "
m2$ = " BUSCAR  REGISTRO "
m3$ = " MODIFICAR/BORRAR "
m4$ = " LISTAR POR LETRA "
m5$ = " TERMINAR & SALIR "
Menu 6, 8, 10, 12, 14, 0, 32, m1$, m2$, m3$, m4$, m5$, "", Opcion
IF Opcion = 1 THEN Ampliar
IF Opcion = 2 THEN MenuBuscar
IF Opcion = 3 THEN Borrar.Modificar
IF Opcion = 4 THEN MenuListar
IF Opcion = 5 THEN CLS : END
LOOP
END
Errores:
RESUME NEXT

SUB Ampliar
Empezar:
Recuadro 4, 7, 20, 73, "║", "Tape", 7
Recuadro 4, 7, 6, 73, "│", "Tape", 7
RowCol 5, 0, 23, 0, "Introduzca los datos por favor ..."

Intro "Apellido/Nombre : ", 31, Nombre$, 8, 11
Intro "Direccion : ", 31, Direccion$, 10, 17
Intro "Telefono : ", 16, Tel$, 12, 18
Intro "Código Postal : ", 5, CP$, 14, 13
Intro "Localidad : ", 20, Localidad$, 16, 17

LOCATE 18, 11: PRINT "Grabar registro en disco (S/N/X) ?";: COLOR 23: PRINT "_";: COLOR 7
LOCATE 19, 11: PRINT "S para grabar, N para no grabar, y X para abandonar s/grabar."
DO
A$ = INPUT$(1)
A$ = UCASE$(A$)
LOOP UNTIL A$ = "S" OR A$ = "N" OR A$ = "X"

IF A$ = "S" THEN
CLOSE
OPEN "agenda.dat" FOR APPEND AS #1
WRITE #1, Nombre$, Direccion$, Tel$, CP$, Localidad$
CLOSE
Nombre$ = ""
Direccion$ = ""
Tel$ = ""
CP$ = ""
Localidad$ = ""
END IF
IF A$ = "X" THEN
Index
EXIT SUB
END IF
Nombre$ = ""
Direccion$ = ""
Tel$ = ""
CP$ = ""
Localidad$ = ""
GOTO Empezar

END SUB

SUB Borrar.Modificar
DO
Recuadro 4, 7, 20, 73, "║", "Tape", 7
Recuadro 4, 7, 6, 22, "│", "Box", 7
Recuadro 4, 58, 6, 73, "│", "Box", 7
RowCol 18, 0, 7, 0, "Seleccione la opción deseada con "
RowCol 5, 9, 23, 0, "MNB Sistemas"
RowCol 5, 60, 23, 0, "Agindex 1.00"
m1$ = " ELIMINAR  DATO(s) "
m2$ = " MODIFICAR DATO(s) "
m3$ = " MENU PRINCIPAL    "
Menu 8, 10, 12, 0, 0, 0, 32, m1$, m2$, m3$, "", "", "", Opcion
IF Opcion = 1 THEN Eliminar
IF Opcion = 2 THEN Modificar
IF Opcion = 3 THEN EXIT SUB
LOOP
END SUB


SUB BusListado
CLOSE
OPEN "agenda.dat" FOR INPUT AS #1
DO
I = I + 1
INPUT #1,Persona$(I, 1), Persona$(I, 2), Persona$(I, 3), Persona$(I, 4), Persona$(I, 5)
LOOP UNTIL EOF(1)
I = 0
CLOSE #1
DO
I = I + 1
MaxDim = I
LOOP UNTIL Persona$(I + 1, 1) = ""
Recuadro 4, 7, 20, 73, "║", "Tape", 7
Recuadro 4, 7, 6, 73, "│", "Tape", 7
RowCol 5, 0, 23, 0, "Introduzca los datos a buscar, por favor..."
RowCol 12, 11, 7, 0, "Escriba hasta 10 letras del Nombre de la persona buscada, o"
RowCol 13, 11, 7, 0, "ENTER para ver lista completa."
Intro "Introduzca parte Nombre del dato a buscar: ", 10, Cadena$, 8, 11
CLS
COLOR 15
LOCATE 1, 1: PRINT "Nombre"
LOCATE 1, 32: PRINT "Direccion"
LOCATE 1, 64: PRINT "Telefono"
COLOR 7
LOCATE 2: PRINT STRING$(80, "═")
CLOSE
OPEN "agenda.dat" FOR INPUT AS #10
DO
INPUT #10,Nombre$, Direccion$, Tel$, CP$, Localidad$
IF INSTR(UCASE$(Nombre$), UCASE$(Cadena$)) <> 0 THEN GOSUB ListFicha: n = n + 1
LOOP UNTIL EOF(10)
CLOSE
IF n = 0 THEN
Recuadro 4, 7, 20, 73, "║", "Tape", 7
IF n = 0 THEN RowCol 11, 0, 31, 0, "NO HAY DATOS CON ESA REFERENCIA": SLEEP
END IF
EXIT SUB

ListFicha:
LOCATE CSRLIN, 1: PRINT Nombre$;
LOCATE CSRLIN, 32: PRINT Direccion$;
LOCATE CSRLIN, 64: PRINT Tel$
Ren = CSRLIN
RowCol 23, 0, 7, 0, "ENTER para ver siguiente, I para Imprimir, ESC para Regresar."
LOCATE Ren
DO
A$ = UCASE$(INPUT$(1))
LOOP UNTIL A$ = CHR$(13) OR A$ = CHR$(27) OR A$ = "I"
IF A$ = CHR$(27) THEN EXIT SUB
IF A$ = "I" THEN
LPRINT CHR$(27); "!"; CHR$(28);
LPRINT CHR$(27); "A"; CHR$(3);
LPRINT "Nombre"; TAB(34); "Direccion"; TAB(66); "Telefono"
LPRINT CHR$(27); "!"; CHR$(2); STRING$(78, "═")
LPRINT CHR$(27); "A"; CHR$(12);
LPRINT CHR$(27); "!"; CHR$(14)
I = 1
LPRINT Persona$(I, 1); TAB(32); Persona$(I, 2); TAB(64); Persona$(I, 3)
FOR I = 2 TO MaxDim
LPRINT Persona$(I, 1); TAB(32); Persona$(I, 2); TAB(64); Persona$(I, 3)
NEXT
END IF
IF CSRLIN = 20 THEN
VIEW PRINT 3 TO 21
CLS
VIEW PRINT
LOCATE 3
END IF
RETURN
END SUB

SUB BusRegxReg
Recuadro 4, 7, 20, 73, "║", "Tape", 7
Recuadro 4, 7, 6, 73, "│", "Tape", 7
RowCol 5, 0, 23, 0, "Introduzca los datos a buscar, por favor..."
RowCol 12, 11, 7, 0, "Escriba hasta 10 letras del Nombre de la persona buscada, o"
RowCol 13, 11, 7, 0, "ENTER para ver lista completa."
Intro "Introduzca parte Nombre del dato a buscar: ", 10, Cadena$, 8, 11
Recuadro 4, 7, 6, 73, "│", "Tape", 7
RowCol 5, 0, 23, 0, "Leyendo los datos solicitados ..."
CLR 7, 8, 19, 72, " ", 7
CLOSE
OPEN "agenda.dat" FOR INPUT AS #1
DO
INPUT #1,Nombre$, Direccion$, Tel$, CP$, Localidad$
IF INSTR(UCASE$(Nombre$), UCASE$(Cadena$)) <> 0 THEN GOSUB Ficha: n = n + 1
LOOP UNTIL EOF(1)
CLOSE
Recuadro 4, 7, 20, 73, "║", "Tape", 7
IF n = 0 THEN RowCol 11, 0, 31, 0, "NO HAY DATOS CON ESA REFERENCIA": SLEEP
EXIT SUB

Ficha:
LOCATE 8, 11: PRINT "Apellido/Nombre : "; Nombre$; TAB(72);
LOCATE 10, 17: PRINT "Direccion : " + Direccion$; TAB(72);
LOCATE 12, 18: PRINT "Telefono : " + Tel$; TAB(72);
LOCATE 14, 13: PRINT "Código Postal : " + CP$; TAB(72);
LOCATE 16, 17: PRINT "Localidad : " + Localidad$; TAB(72);
LOCATE 18, 11: PRINT "ENTER para ver siguiente, ESC para Regresar."

DO
A$ = UCASE$(INPUT$(1))
LOOP UNTIL A$ = CHR$(13) OR A$ = CHR$(27)
IF A$ = CHR$(27) THEN EXIT SUB
RETURN
END SUB

SUB CLR (Row1, Col1, Row2, Col2, Car$, Colorr)
COLOR Colorr, 0
FOR I = Row1 TO Row2
LOCATE I, Col1
PRINT STRING$(Col2 - Col1, Car$)
NEXT
END SUB

SUB Eliminar
Recuadro 4, 7, 20, 73, "║", "Tape", 7
Recuadro 4, 7, 6, 73, "│", "Tape", 7
RowCol 5, 0, 23, 0, "Introduzca los datos a borrar, por favor ..."
RowCol 12, 11, 7, 0, "Escriba hasta 10 letras del Nombre de la persona buscada, o"
RowCol 13, 11, 7, 0, "ENTER para ver lista completa."
Intro "Introduzca parte Nombre del dato a borrar: ", 10, Cadena$, 8, 11
Recuadro 4, 7, 6, 73, "│", "Tape", 7
RowCol 5, 0, 23, 0, "Mostrando los datos solicitados ..."
CLR 7, 8, 19, 72, " ", 7

CLOSE
OPEN "agenda.dat" FOR INPUT AS #1
DO
I = I + 1
INPUT #1,Persona$(I, 1), Persona$(I, 2), Persona$(I, 3), Persona$(I, 4), Persona$(I, 5)
LOOP UNTIL EOF(1)
I = 0
CLOSE
OPEN "agenda.dat" FOR INPUT AS #1
DO
E = E + 1
INPUT #1,Nombre$(E), Direccion$(E), Tel$(E), CP$(E), Localidad$(E)
LOOP UNTIL EOF(1)
DO
O = O + 1
IF INSTR(UCASE$(Nombre$(O)), UCASE$(Cadena$)) <> 0 THEN GOSUB Eliminar: n = n + 1
LOOP UNTIL O = E
O = 0
Recuadro 4, 7, 20, 73, "║", "Tape", 7
IF n = 0 THEN RowCol 11, 0, 31, 0, "NO HAY DATOS CON ESA REFERENCIA": SLEEP
EXIT SUB

Eliminar:
LOCATE 8, 11: PRINT "Apellido/Nombre (30): "; Nombre$(O); TAB(72);
LOCATE 10, 11: PRINT "Direccion (40): " + Direccion$(O); TAB(72);
LOCATE 12, 11: PRINT "Telefono (7): " + Tel$(O); TAB(72);
LOCATE 14, 11: PRINT "Código Postal (4): " + CP$(O); TAB(72);
LOCATE 16, 11: PRINT "Localidad (20): " + Localidad$(O); TAB(72);
LOCATE 18, 11: PRINT "'B' Borrar, ENTER para ver siguiente, ESC para Regresar."

DO
A$ = UCASE$(INPUT$(1))
LOOP UNTIL A$ = CHR$(13) OR A$ = CHR$(27) OR A$ = "B"
SELECT CASE A$
CASE CHR$(27)
EXIT SUB
CASE "B"
LOCATE 19, 11: PRINT "Borrar a "; Persona$(O, 1); " (S/N) ? ";: COLOR 23: PRINT "_": COLOR 7
DO
s$ = UCASE$(INPUT$(1))
LOOP UNTIL s$ = "S" OR s$ = "N"
LOCATE 19, 11: PRINT TAB(72);
IF s$ = "S" THEN
CLOSE #1
KILL "agenda.dat"
DO
I = I + 1
MaxDim = I
LOOP UNTIL Persona$(I + 1, 1) = ""
CLOSE
OPEN "agenda.dat" FOR APPEND AS #1
FOR I = 1 TO MaxDim
IF Persona$(I, 1) <> Nombre$(O) AND Persona$(I, 1) <> "" THEN
WRITE #1, Persona$(I, 1), Persona$(I, 2), Persona$(I, 3), Persona$(I, 4), Persona$(I, 5)
END IF
NEXT
CLOSE #1
EXIT SUB
END IF
END SELECT
RETURN
END SUB

SUB Index
FOR O = 1 TO 300
Persona$(O, 1) = ""
Persona$(O, 2) = ""
Persona$(O, 3) = ""
Persona$(O, 4) = ""
Persona$(O, 5) = ""
NEXT
CLOSE
OPEN "agenda.dat" FOR INPUT AS #1
DO
I = I + 1
INPUT #1,Persona$(I, 1), Persona$(I, 2), Persona$(I, 3), Persona$(I, 4), Persona$(I, 5)
LOOP UNTIL EOF(1)
I = 0
CLOSE

DO
I = I + 1
MaxDim = I
LOOP UNTIL Persona$(I + 1, 1) = ""

x = 1: k = MaxDim
WHILE x = 1 AND k >= 1
x = 0
FOR I = 2 TO MaxDim
IF UCASE$(Persona$(I - 1, 1)) > UCASE$(Persona$(I, 1)) THEN
SWAP Persona$(I - 1, 1), Persona$(I, 1)
SWAP Persona$(I - 1, 2), Persona$(I, 2)
SWAP Persona$(I - 1, 3), Persona$(I, 3)
SWAP Persona$(I - 1, 4), Persona$(I, 4)
SWAP Persona$(I - 1, 5), Persona$(I, 5)
x = 1
END IF
NEXT I
k = k - 1
WEND

CLOSE
OPEN "agenda.dat" FOR OUTPUT AS #1
FOR I = 1 TO MaxDim
WRITE #1, Persona$(I, 1), Persona$(I, 2), Persona$(I, 3), Persona$(I, 4), Persona$(I, 5)
NEXT I
CLOSE #1
END SUB

SUB Intro (Texto$, Tam, Variable$, Row, Col)
COLOR 7
LOCATE Row, Col: PRINT Texto$
Col = Col + LEN(Texto$)
WHILE s$ <> Enter$
LOCATE Row, Col + Tam: PRINT " "
LOCATE Row, Col: PRINT Variable$;: COLOR 23: PRINT "_"; " ";: COLOR 7
s$ = UCASE$(INPUT$(1))
IF LEN(Variable$) = Tam THEN Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
IF s$ = CHR$(13) THEN LOCATE CSRLIN, POS(0) - 2: PRINT " "
IF s$ = CHR$(8) AND LEN(Variable$) <> 0 THEN
Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
ELSE
Variable$ = Variable$ + s$
END IF
WEND
Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
END SUB

SUB LisListado
Recuadro 4, 7, 20, 73, "║", "Tape", 7
Recuadro 4, 7, 6, 73, "│", "Tape", 7
RowCol 5, 0, 23, 0, "Introduzca la primera letra del dato a buscar, por favor ..."
RowCol 12, 11, 7, 0, "Escriba la primera letra del Nombre de la persona buscada"
RowCol 13, 11, 7, 0, "o presione ENTER para ver lista completa."
LOCATE 8, 11: PRINT "Introduzca parte Nombre del dato a buscar: ";: COLOR 23: PRINT "_"
COLOR 7
Cadena$ = INPUT$(1)
Recuadro 4, 7, 6, 73, "│", "Tape", 7
RowCol 5, 0, 23, 0, "Leyendo los datos solicitados ..."

CLS
COLOR 15
LOCATE 1, 1: PRINT "Nombre"
LOCATE 1, 32: PRINT "Direccion"
LOCATE 1, 64: PRINT "Telefono"
COLOR 7
LOCATE 2: PRINT STRING$(80, "═")
CLOSE
OPEN "agenda.dat" FOR INPUT AS #10
DO
INPUT #10,Nombre$, Direccion$, Tel$, CP$, Localidad$
IF INSTR(UCASE$(Nombre$), UCASE$(Cadena$)) = 1 THEN GOSUB ListListado: n = n + 1
LOOP UNTIL EOF(10)
CLOSE
IF n = 0 THEN
Recuadro 4, 7, 20, 73, "║", "Tape", 7
IF n = 0 THEN RowCol 11, 0, 31, 0, "NO HAY DATOS CON ESA REFERENCIA": SLEEP
END IF
EXIT SUB

ListListado:
LOCATE CSRLIN, 1: PRINT Nombre$;
LOCATE CSRLIN, 32: PRINT Direccion$;
LOCATE CSRLIN, 64: PRINT Tel$
Ren = CSRLIN
RowCol 23, 0, 7, 0, "ENTER para ver siguiente, I para Imprimir, ESC para Regresar."
LOCATE Ren
DO
A$ = UCASE$(INPUT$(1))
LOOP UNTIL A$ = CHR$(13) OR A$ = CHR$(27) OR A$ = "I"
IF A$ = CHR$(27) THEN EXIT SUB
IF A$ = "I" THEN
LPRINT CHR$(27); "!"; CHR$(28);
LPRINT CHR$(27); "A"; CHR$(3);
LPRINT "Nombre"; TAB(34); "Direccion"; TAB(66); "Telefono"
LPRINT CHR$(27); "!"; CHR$(2); STRING$(78, "═")
LPRINT CHR$(27); "A"; CHR$(12);
LPRINT CHR$(27); "!"; CHR$(14)
I = 1
LPRINT Persona$(I, 1); TAB(32); Persona$(I, 2); TAB(64); Persona$(I, 3)
FOR I = 2 TO MaxDim
LPRINT Persona$(I, 1); TAB(32); Persona$(I, 2); TAB(64); Persona$(I, 3)
NEXT
END IF
IF CSRLIN = 20 THEN
VIEW PRINT 3 TO 21
CLS
VIEW PRINT
LOCATE 3
END IF
RETURN
END SUB

SUB LisRegxReg
Recuadro 4, 7, 20, 73, "║", "Tape", 7
Recuadro 4, 7, 6, 73, "│", "Tape", 7
RowCol 5, 0, 23, 0, "Introduzca la primera letra del dato a buscar, por favor ..."
RowCol 12, 11, 7, 0, "Escriba la primera letra del Nombre de la persona buscada"
RowCol 13, 11, 7, 0, "o presione ENTER para ver lista completa."
LOCATE 8, 11: PRINT "Introduzca parte Nombre del dato a buscar: ";: COLOR 23: PRINT "_"
COLOR 7
Cadena$ = INPUT$(1)
Recuadro 4, 7, 6, 73, "│", "Tape", 7
RowCol 5, 0, 23, 0, "Leyendo los datos solicitados ..."
CLR 7, 8, 19, 72, " ", 7
CLOSE
OPEN "agenda.dat" FOR INPUT AS #1
DO
INPUT #1,Nombre$, Direccion$, Tel$, CP$, Localidad$
IF INSTR(UCASE$(Nombre$), UCASE$(Cadena$)) = 1 THEN GOSUB ListaFicha: n = n + 1
LOOP UNTIL EOF(1)
CLOSE
Recuadro 4, 7, 20, 73, "║", "Tape", 7
IF n = 0 THEN RowCol 11, 0, 31, 0, "NO HAY DATOS CON ESA REFERENCIA": SLEEP
EXIT SUB

ListaFicha:
LOCATE 8, 11: PRINT "Apellido/Nombre (30): "; Nombre$; TAB(72);
LOCATE 10, 17: PRINT "Direccion (40): " + Direccion$; TAB(72);
LOCATE 12, 19: PRINT "Telefono (7): " + Tel$; TAB(72);
LOCATE 14, 14: PRINT "Código Postal (4): " + CP$; TAB(72);
LOCATE 16, 17: PRINT "Localidad (20): " + Localidad$; TAB(72);

LOCATE 18, 11: PRINT "ENTER para ver siguiente, ESC para Regresar."

DO
A$ = UCASE$(INPUT$(1))
LOOP UNTIL A$ = CHR$(13) OR A$ = CHR$(27)
IF A$ = CHR$(27) THEN EXIT SUB
RETURN

END SUB

SUB Menu (Row1, Row2, Row3, Row4, Row5, Row6, Col, m1$, m2$, m3$, m4$, m5$, m6$, Opcion)

Row(1) = Row1: Row(2) = Row2: Row(3) = Row3: Row(4) = Row4: Row(5) = Row5: Row(6) = Row6

WHILE MaxRow = 0
NumRow = NumRow + 1
IF Row(7 - NumRow) <> 0 THEN MaxRow = 7 - NumRow
WEND

WHILE INKEY$ <> "": WEND
Enter$ = CHR$(13)
Abajo$ = CHR$(0) + CHR$(80)
Arriba$ = CHR$(0) + CHR$(72)
Actual = 1

DO
IF Row1 <> 0 THEN
IF Row(Actual) = Row(1) THEN COLOR 0, 7 ELSE COLOR 7, 0
LOCATE Row(1), Col: PRINT m1$
END IF

IF Row2 <> 0 THEN
IF Row(Actual) = Row(2) THEN COLOR 0, 7 ELSE COLOR 7, 0
LOCATE Row(2), Col: PRINT m2$
END IF

IF Row3 <> 0 THEN
IF Row(Actual) = Row(3) THEN COLOR 0, 7 ELSE COLOR 7, 0
LOCATE Row(3), Col: PRINT m3$
END IF

IF Row4 <> 0 THEN
IF Row(Actual) = Row(4) THEN COLOR 0, 7 ELSE COLOR 7, 0
LOCATE Row(4), Col: PRINT m4$
END IF

IF Row5 <> 0 THEN
IF Row(Actual) = Row(5) THEN COLOR 0, 7 ELSE COLOR 7, 0
LOCATE Row(5), Col: PRINT m5$
END IF


IF Row6 <> 0 THEN
IF Row(Actual) = Row(6) THEN COLOR 0, 7 ELSE COLOR 7, 0
LOCATE Row(6), Col: PRINT m6$
END IF

A$ = INKEY$
SELECT CASE A$
CASE Abajo$
Actual = Actual + 1
IF Actual = MaxRow + 1 THEN Actual = 1
CASE Arriba$
Actual = Actual - 1
IF Actual = 0 THEN Actual = MaxRow
CASE Enter$
Opcion = Actual
COLOR 7, 0
EXIT SUB
CASE ELSE
IF A$ <> "" THEN
FOR DE = 1 TO 500
RowCol 16, 0, 7, 0, "MNB Sistemas Computarizados, Av San Juan 2190 6'A', 942-5779"
NEXT
LOCATE 16, 8: PRINT TAB(72);
WHILE INKEY$ <> "": WEND
END IF
END SELECT
LOOP
END SUB

SUB MenuBuscar
DO
CLR 1, 1, 23, 81, " ", 0
CLR 1, 1, 23, 80, "▓", 7
CLR 2, 3, 22, 78, "▒", 7
CLR 3, 5, 21, 76, "▓", 8
CLR 5, 7, 20, 74, " ", 0
Recuadro 4, 7, 20, 73, "║", "Tape", 7
Recuadro 4, 7, 6, 22, "│", "Box", 7
Recuadro 4, 58, 6, 73, "│", "Box", 7
RowCol 18, 0, 7, 0, "Seleccione la opción deseada con "
RowCol 5, 9, 23, 0, "MNB Sistemas"
RowCol 5, 60, 23, 0, "Agindex 1.00"
m1$ = " LISTADO DE REGISTROS "
m2$ = " REGISTRO A REGISTRO  "
m3$ = " MENU PRINCIPAL       "
Menu 8, 10, 12, 0, 0, 0, 32, m1$, m2$, m3$, "", "", "", Opcion
IF Opcion = 1 THEN BusListado
IF Opcion = 2 THEN BusRegxReg
IF Opcion = 3 THEN EXIT SUB
LOOP

END SUB

SUB MenuListar
DO
CLR 1, 1, 23, 81, " ", 0
CLR 1, 1, 23, 80, "▓", 7
CLR 2, 3, 22, 78, "▒", 7
CLR 3, 5, 21, 76, "▓", 8
CLR 5, 7, 20, 74, " ", 0
Recuadro 4, 7, 20, 73, "║", "Tape", 7
Recuadro 4, 7, 6, 22, "│", "Box", 7
Recuadro 4, 58, 6, 73, "│", "Box", 7
RowCol 18, 0, 7, 0, "Seleccione la opción deseada con "
RowCol 5, 9, 23, 0, "MNB Sistemas"
RowCol 5, 60, 23, 0, "Agindex 1.00"
m1$ = " LISTADO  DE REGISTROS "
m2$ = " REGISTRO A REGISTRO   "
m3$ = " MENU PRINCIPAL        "
Menu 8, 10, 12, 0, 0, 0, 32, m1$, m2$, m3$, "", "", "", Opcion
IF Opcion = 1 THEN LisListado
IF Opcion = 2 THEN LisRegxReg
IF Opcion = 3 THEN EXIT SUB
LOOP
END SUB

SUB Modificar
Recuadro 4, 7, 20, 73, "║", "Tape", 7
Recuadro 4, 7, 6, 73, "│", "Tape", 7
RowCol 5, 0, 23, 0, "Introduzca los datos a modificar, por favor ..."
RowCol 12, 11, 7, 0, "Escriba hasta 10 letras del Nombre de la persona buscada, o"
RowCol 13, 11, 7, 0, "ENTER para ver lista completa."
Intro "Introduzca parte Nombre del dato a modificar: ", 11, Cadena$, 8, 11
Recuadro 4, 7, 6, 73, "│", "Tape", 7
RowCol 5, 0, 23, 0, "Mostrando los datos solicitados ..."

CLOSE
OPEN "agenda.dat" FOR INPUT AS #1
DO
I = I + 1
INPUT #1,Persona$(I, 1), Persona$(I, 2), Persona$(I, 3), Persona$(I, 4), Persona$(I, 5)
LOOP UNTIL EOF(1)
I = 0
CLOSE
CLR 7, 8, 19, 72, " ", 7
OPEN "agenda.dat" FOR INPUT AS #1
DO
E = E + 1
INPUT #1,Nombre$(E), Direccion$(E), Tel$(E), CP$(E), Localidad$(E)
LOOP UNTIL EOF(1)
DO
O = O + 1
IF INSTR(UCASE$(Nombre$(O)), UCASE$(Cadena$)) <> 0 THEN GOSUB ModFicha: n = n + 1
LOOP UNTIL O = E
O = 0
Recuadro 4, 7, 20, 73, "║", "Tape", 7
IF n = 0 THEN RowCol 11, 0, 31, 0, "NO HAY DATOS CON ESA REFERENCIA": SLEEP
EXIT SUB

ModFicha:
LOCATE 8, 11: PRINT "Apellido/Nombre : "; Nombre$(O); TAB(72);
LOCATE 10, 17: PRINT "Direccion : " + Direccion$(O); TAB(72);
LOCATE 12, 18: PRINT "Telefono : " + Tel$(O); TAB(72);
LOCATE 14, 13: PRINT "Código Postal : " + CP$(O); TAB(72);
LOCATE 16, 17: PRINT "Localidad : " + Localidad$(O); TAB(72);

LOCATE 18, 11: PRINT "'M' Modificar, ENTER para ver siguiente, ESC para Regresar."

DO
A$ = UCASE$(INPUT$(1))
LOOP UNTIL A$ = CHR$(13) OR A$ = CHR$(27) OR A$ = "M"
IF A$ = CHR$(27) THEN EXIT SUB
IF A$ = "M" THEN
CLOSE
KILL "agenda.dat"
DO
I = I + 1
MaxDim = I
LOOP UNTIL Persona$(I + 1, 1) = ""
CLOSE
OPEN "agenda.dat" FOR APPEND AS #1
FOR I = 1 TO MaxDim
IF Persona$(I, 1) <> Nombre$(O) AND Persona$(I, 1) <> "" THEN
WRITE #1, Persona$(I, 1), Persona$(I, 2), Persona$(I, 3), Persona$(I, 4), Persona$(I, 5)
END IF
NEXT
CLOSE
Intro "Apellido/Nombre : ", 31, Nombre$, 8, 11
Intro "Direccion : ", 31, Direccion$, 10, 17
Intro "Telefono : ", 16, Tel$, 12, 18
Intro "Código Postal : ", 5, CP$, 14, 13
Intro "Localidad : ", 20, Localidad$, 16, 17

LOCATE 18, 11: PRINT "Esta seguro ? (S/N) ? ";: COLOR 23: PRINT "_"; TAB(72);: COLOR 7
LOCATE 19, 11: PRINT "S para grabar, N para no grabar."; TAB(72);
DO
A$ = INPUT$(1)
A$ = UCASE$(A$)
LOOP UNTIL A$ = "S" OR A$ = "N"

IF A$ = "S" THEN
CLOSE
OPEN "agenda.dat" FOR APPEND AS #1
WRITE #1, Nombre$, Direccion$, Tel$, CP$, Localidad$
CLOSE
Nombre$ = ""
Direccion$ = ""
Tel$ = ""
CP$ = ""
Localidad$ = ""
Index
END IF
IF A$ = "N" THEN GOTO ModFicha
CLOSE #2
EXIT SUB
END IF
RETURN
END SUB

SUB Recuadro (Row1, Col1, Row2, Col2, Caracter$, Modo$, ColorCua)
COLOR ColorCua
IF Caracter$ = "║" THEN
Car1$ = "╔"
Car2$ = "╗"
Car3$ = "╚"
Car4$ = "╝"
Car5$ = "═"
ELSE
Car1$ = "┌"
Car2$ = "┐"
Car3$ = "└"
Car4$ = "┘"
Car5$ = "─"
END IF

LOCATE Row1, Col1: PRINT Car1$
LOCATE Row1, Col2: PRINT Car2$
LOCATE Row2, Col1: PRINT Car3$
LOCATE Row2, Col2: PRINT Car4$

FOR I = Col1 + 1 TO Col2 - 1
LOCATE Row1, I: PRINT Car5$
LOCATE Row2, I: PRINT Car5$
NEXT I

FOR I = Row1 + 1 TO Row2 - 1
LOCATE I, Col1: PRINT Caracter$
LOCATE I, Col2: PRINT Caracter$
NEXT I

IF Modo$ = "Tape" THEN
FOR I = Row1 + 1 TO Row2 - 1
LOCATE I, Col1 + 1
PRINT SPACE$(Col2 - Co1 - 8)
NEXT I
END IF

COLOR 7
END SUB

SUB RowCol (Row, Col, Texto, Fondo, Texto$)
IF Col = 0 THEN Columna = 40 - LEN(Texto$) / 2 ELSE Columna = Col
LOCATE Row, Columna
COLOR Texto, Fondo
PRINT Texto$
COLOR 7
END SUB