DECLARE SUB PPUnit (Pagar$, Debe$(), Haber$(), Det$(), Sal$(), SaldoAct$, n$(), FechaPago$, FechaVen$, Carp$, NN$, Apellido$, NApellido$, a$, a1$, a2$, a5$, Modo%)
DECLARE SUB PrintUnit (Pagar$, Debe$(), Haber$(), Det$(), Sal$(), SaldoAct$, n$(), FechaPago$, FechaVen$, Carp$, NN$, Apellido$, NApellido$, a$, a1$, a2$, a5$, Modo%)
DECLARE SUB Dife (f1$, f2$, Dif&)
DECLARE SUB ListadosComisiones ()
DECLARE SUB ListadosContratos ()
DECLARE SUB Titulos (Tit$, Tit2$)
DECLARE FUNCTION DOLAR$ (p$)
DECLARE FUNCTION MDATE$ (Fe$)
DECLARE SUB PRowCol (Col%, Tipo%, Texto$, Cad%)
DECLARE SUB AltasBajas ()
DECLARE SUB Actualizacion ()
DECLARE SUB ActPunitorios ()
DECLARE SUB MENU (Row1%, Row2%, Row3%, Row4%, Row5%, Row6%, Row7%, Row8%, Row9%, Col%, m1$, m2$, m3$, m4$, m5$, m6$, m7$, m8$, m9$, Opcion%)
DECLARE SUB Intronum (Texto$, Variable$, Row%, Col%)
DECLARE SUB FeMesAno (Texto$, Variavle$, Row%, Col%)
DECLARE SUB IntroFe (Texto$, Variable$, Row%, Col%)
DECLARE SUB Introtel (Texto$, Variable$, Row%, Col%)
DECLARE SUB PrintLis (n%)
DECLARE SUB Intro (Texto$, Tam%, Variable$, Row%, Col%, Tipo$)
DECLARE SUB Pantalla (MenuActual$)
DECLARE SUB RecibosInquilinos ()
DECLARE SUB Unitarios ()
DECLARE SUB Rehacer ()
DECLARE SUB RecibosPropietarios ()
DECLARE SUB ListadosPropietarios ()
DECLARE SUB ListadosInquilinos ()
DECLARE SUB ListadosGarantes ()
DECLARE SUB Notas ()
DECLARE SUB Index ()
DECLARE SUB Backup ()
DECLARE SUB Altas ()
DECLARE SUB Bajas ()
DECLARE SUB Modificar ()
DECLARE SUB CLR (Row1%, Col1%, Row2%, Col2%, Car$, Colorr%)
DECLARE SUB MenuAltasBajas ()
DECLARE SUB MenuRecibos ()
DECLARE SUB MenuListados ()
DECLARE SUB Recuadro (Row1%, Col1%, Row2%, Col2%, Caracter$, Modo$, ColorCua%)
DEFINT A-Z
DECLARE SUB RowCol (Row%, Col%, Texto%, Fondo%, Texto$)
DIM SHARED Row(9)  AS INTEGER, c(5)  AS INTEGER
COMMON SHARED Row    AS INTEGER, Actual, c    AS INTEGER, MenuActual$, Cor$

SUB ActPunitorios
Recuadro 3, 1, 21, 80, "║", "Tape", 7
OPEN "ptorios.dia" FOR INPUT AS #1
INPUT #1,e
CLOSE
pun$ = STR$(e)
Intronum "Introduzca Punitorio Diario (%): ", pun$, 7, 20
LOCATE 10, 20: PRINT "Punitorio Mensual (%): "; VAL(pun$) * 30
e = VAL(pun$)
SLEEP
OPEN "ptorios.dia" FOR OUTPUT AS #1
WRITE #1, e
CLOSE
END SUB

SUB Actualizacion
Actual = 1
DO
MenuActual$ = " Actualización de archivos"
Pantalla MenuActual$
m1$ = " ACTUALIZACION PUNITORIOS     "
m2$ = " INDEXACION DE ARCHIVOS       "
m3$ = " TITULOS DE CABECERAS         "
m4$ = " NOTAS PARA RECIBOS           "
m5$ = " REGRESAR A MENU PRINCIPAL    "

MENU 9, 11, 13, 15, 17, 0, 0, 0, 0, 25, m1$, m2$, m3$, m4$, m5$, "", "", "", "", Opcion
IF Opcion = 1 THEN ActPunitorios
IF Opcion = 2 THEN Index
IF Opcion = 3 THEN
OPEN "prop.cor" FOR INPUT AS #1
INPUT #1,Cor$
CLOSE
OPEN "negocio.nom" FOR INPUT AS #1
INPUT #1,Neg$
CLOSE
Titulos Neg$, Cor$
END IF
IF Opcion = 4 THEN Notas
IF Opcion = 5 THEN EXIT SUB
LOOP
END SUB

SUB ListadosPropietarios
CLS
LOCATE 2, 1: PRINT STRING$(80, "═")
COLOR 15: LOCATE 1, 1: PRINT "Apellido, Nombres"; TAB(39); "Direccion"; TAB(61); "Telefono"; TAB(72); "Carp"
RowCol 23, 0, 7, 0, "ENTER ver siguiente, I para Imprimir, y ESC para regresar"
LOCATE 4
OPEN "contrato.dat" FOR INPUT AS #1
WHILE NOT EOF(1)
INPUT #1,Apellido$, Noms$, Dir$, TEL$, D$, e$, f$, Carp$, NApellido$, a1$, a2$, a3$, a4$, a5$, a6$, a7$, a8$, a9$, a10$, a11$, a12$, a13$, a14$, a15$, a16$, a17$, a18$, a19$, a20$, a21$, a22$, a23$, a24$, a25$, a26$, a27$
IF CSRLIN = 20 THEN
DO
D$ = UCASE$(INPUT$(1))
LOOP UNTIL D$ = CHR$(13) OR D$ = CHR$(27) OR D$ = "I"
IF D$ = CHR$(27) THEN CLOSE: EXIT SUB
IF D$ = "I" THEN PrintLis 1
WHILE INKEY$ <> "": WEND
VIEW PRINT 4 TO 23
CLS
VIEW PRINT 1 TO 24
LOCATE 4
END IF
LOCATE CSRLIN, 1: PRINT Apellido$; " "; Noms$; TAB(39); Dir$; TAB(61); TEL$; TAB(73); Carp$
WEND
RowCol 23, 0, 7, 0, "ENTER ver siguiente, I para Imprimir, y ESC para regresar"
DO
D$ = UCASE$(INPUT$(1))
LOOP UNTIL D$ = CHR$(13) OR D$ = CHR$(27) OR D$ = "I"
IF D$ = CHR$(27) THEN CLOSE: EXIT SUB
IF D$ = "I" THEN PrintLis 1
WHILE INKEY$ <> "": WEND
CLOSE
END SUB

SUB MENU (Row1, Row2, Row3, Row4, Row5, Row6, Row7, Row8, Row9, Col, m1$, m2$, m3$, m4$, m5$, m6$, m7$, m8$, m9$, Opcion)

Row(1) = Row1: Row(2) = Row2: Row(3) = Row3: Row(4) = Row4: Row(5) = Row5: Row(6) = Row6
Row(7) = Row7: Row(8) = Row8: Row(9) = Row9
WHILE MaxRow = 0
NumRow = NumRow + 1
IF Row(10 - NumRow) <> 0 THEN MaxRow = 10 - NumRow
WEND

WHILE INKEY$ <> "": WEND
Enter$ = CHR$(13)
Abajo$ = CHR$(0) + CHR$(80)
Arriba$ = CHR$(0) + CHR$(72)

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

IF Row7 <> 0 THEN
IF Row(Actual) = Row(7) THEN COLOR 0, 7 ELSE COLOR 7, 0
LOCATE Row(7), Col: PRINT m7$
END IF

IF Row8 <> 0 THEN
IF Row(Actual) = Row(8) THEN COLOR 0, 7 ELSE COLOR 7, 0
LOCATE Row(8), Col: PRINT m8$
END IF

IF Row9 <> 0 THEN
IF Row(Actual) = Row(9) THEN COLOR 0, 7 ELSE COLOR 7, 0
LOCATE Row(9), Col: PRINT m9$
END IF

a$ = INKEY$
SELECT CASE a$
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
CASE CHR$(0) + CHR$(59)
IF c(1) = 4 THEN c(1) = 7 ELSE c(1) = 4
IF c(2) = 1 THEN c(2) = 0 ELSE c(2) = 1
IF c(3) = 1 THEN c(3) = 7 ELSE c(3) = 1
IF c(4) = 15 THEN c(4) = 0 ELSE c(4) = 15
IF c(5) = 7 THEN c(5) = 0 ELSE c(5) = 7
OPEN "color.alq" FOR OUTPUT AS #1
WRITE #1, c(1), c(2), c(3), c(4), c(5)
CLOSE
Pantalla MenuActual$
END SELECT
LOOP
END SUB

SUB PPUnit (Pagar$, Debe$(), Haber$(), Det$(), Sal$(), SaldoAct$, n$(), FechaPago$, FechaVen$, Carp$, NN$, Apellido$, NApellido$, a$, a1$, a2$, a5$, Modo)

Dup$ = "No"
IF Modo = 1 THEN
l2 = 24
l3 = 16
l4 = 14
l5 = 24
l6 = 116
ELSE
l2 = 16
l3 = 2
l4 = 2
l5 = 14
l6 = 64
END IF
PPUnit:
LPRINT CHR$(27); "!"; CHR$(l4); NN$
LPRINT CHR$(27); "!"; CHR$(2); STRING$(75, "─")
LPRINT CHR$(27); "!"; CHR$(2); TAB(75 - LEN(MDATE$(FechaPago$)) - 14); "BUENOS AIRES, "; MDATE$(FechaPago$); ""
LPRINT CHR$(27); "!"; CHR$(2); "RECIBI DE INMOBILIARIA "; CHR$(27); "!"; CHR$(14); Cor$; CHR$(27); "!"; CHR$(2); " LA CANTIDAD DE DOLARES"
LPRINT CHR$(27); "!"; CHR$(72); DOLAR$(Pagar$); " "; STRING$(75 - LEN(DOLAR$(Pagar$)), "*")
LPRINT CHR$(27); "!"; CHR$(2); "POR EL ALQUILER DE LA PROPIEDAD UBICADA EN "; CHR$(27); "!"; CHR$(14); a2$
LPRINT CHR$(27); "!"; CHR$(2); "DE LA LOCALIDAD "; a5$
LPRINT CHR$(27); "!"; CHR$(2); "CORRESPONDIENTE AL MES DE "; MID$(MDATE$(FechaPago$), 3); TAB(53); "CARPETA: "; CHR$(27); "!"; CHR$(l6); Carp$
IF Dup$ = "No" THEN
LPRINT CHR$(27); "!"; CHR$(2); "SON U$S "; CHR$(27); "!"; CHR$(24); Pagar$
ELSE
LPRINT CHR$(27); "!"; CHR$(2); "SON U$S "; CHR$(27); "!"; CHR$(24); Pagar$; CHR$(27); "!"; CHR$(64); TAB(54); "****DUPLICADO****"
END IF
LPRINT CHR$(27); "!"; CHR$(64)
LPRINT "┌────────────────────────┬──────────┬──────────┬──────────╖┌─────────────────╖"
LPRINT "│       DETALLE          │   DEBE   │  HABER   │  SALDO   ║│    N O T A S    ║"
LPRINT "├────────────────────────┼──────────┼──────────┼──────────╢├─────────────────╢"
LPRINT "│ ALQUILER"; TAB(26); "│ "; Debe$(1); TAB(37); "│ "; Haber$(1); TAB(48); "│ "; Sal$(1); TAB(59); "║│ "; n$(1); TAB(78); "║"
LPRINT "│ PUNITORIOS"; TAB(26); "│ "; Debe$(2); TAB(37); "│ "; Haber$(2); TAB(48); "│ "; Sal$(2); TAB(59); "║│ "; n$(2); TAB(78); "║"
LPRINT "│ HONORARIOS"; TAB(26); "│ "; Debe$(3); TAB(37); "│ "; Haber$(3); TAB(48); "│ "; Sal$(3); TAB(59); "║│ "; n$(3); TAB(78); "║"
LPRINT "│ "; Det$(4); TAB(26); "│ "; Debe$(4); TAB(37); "│ "; Haber$(4); TAB(48); "│ "; Sal$(4); TAB(59); "║│ "; n$(4); TAB(78); "║"
LPRINT "│ "; Det$(5); TAB(26); "│ "; Debe$(5); TAB(37); "│ "; Haber$(5); TAB(48); "│ "; Sal$(5); TAB(59); "║│ "; n$(5); TAB(78); "║"
LPRINT "│ "; Det$(6); TAB(26); "│ "; Debe$(6); TAB(37); "│ "; Haber$(6); TAB(48); "│ "; Sal$(6); TAB(59); "║│ "; n$(6); TAB(78); "║"
LPRINT "└────────────────────────┴──────────┴──────────┴──────────╜└─────────────────╜"
LPRINT TAB(45); "Neto "; CHR$(27); "!"; CHR$(88); Pagar$
LPRINT
LPRINT CHR$(27); "!"; CHR$(l2); "INQ. ENTREGO ∙ "; CHR$(27); "!"; CHR$(l3); "EXPENSAS_____ LUZ_____ GAS_____ TEL_____ A.A:_____ A.B.L_____"
LPRINT CHR$(27); "!"; CHR$(2)
LPRINT: LPRINT: LPRINT: LPRINT
LPRINT TAB(45); STRING$(34, "_")
LPRINT CHR$(27); "!"; CHR$(l4); TAB(45); " SEÑOR/A "; Apellido$;
IF Dup$ <> "sd" THEN
LPRINT
LPRINT
LPRINT
LPRINT
LPRINT
LPRINT
Dup$ = "sd": GOTO PPUnit
END IF
LPRINT CHR$(12);
END SUB

SUB PrintUnit (Pagar$, Debe$(), Haber$(), Det$(), Sal$(), SaldoAct$, n$(), FechaPago$, FechaVen$, Carp$, NN$, Apellido$, NApellido$, a$, a1$, a2$, a5$, Modo)

Dup$ = "No"
IF Modo = 1 THEN
l2 = 24
l3 = 16
l4 = 14
l5 = 24
l6 = 116
ELSE
l2 = 16
l3 = 2
l4 = 2
l5 = 14
l6 = 64
END IF
PUnit:
LPRINT CHR$(27); "!"; CHR$(l4); NN$
LPRINT CHR$(27); "!"; CHR$(2); STRING$(75, "─")
LPRINT CHR$(27); "!"; CHR$(2); TAB(75 - LEN(MDATE$(FechaPago$)) - 14); "BUENOS AIRES, "; MDATE$(FechaPago$); ""
LPRINT CHR$(27); "!"; CHR$(2); "POR CUENTA Y ORDEN DE "; CHR$(27); "!"; CHR$(l4); Apellido$; ", "; a$
LPRINT CHR$(27); "!"; CHR$(2); "RECIBI DEL SEÑOR/A "; CHR$(27); "!"; CHR$(l4); NApellido$; ", "; a1$; CHR$(27); "!"; CHR$(2); ", LA CANTIDAD DE DOLARES"
LPRINT CHR$(27); "!"; CHR$(72); DOLAR$(Pagar$); " "; STRING$(75 - LEN(DOLAR$(Pagar$)), "*")
LPRINT CHR$(27); "!"; CHR$(2); "POR EL ALQUILER DE LA PROPIEDAD UBICADA EN "; CHR$(27); "!"; CHR$(14); a2$
LPRINT CHR$(27); "!"; CHR$(2); "DE LA LOCALIDAD "; a5$
LPRINT CHR$(27); "!"; CHR$(2); "CORRESPONDIENTE AL MES DE "; MID$(MDATE$(FechaPago$), 3); TAB(53); "CARPETA: "; CHR$(27); "!"; CHR$(l6); Carp$
IF Dup$ = "No" THEN
LPRINT CHR$(27); "!"; CHR$(2); "SON U$S "; CHR$(27); "!"; CHR$(24); Pagar$
ELSE
LPRINT CHR$(27); "!"; CHR$(2); "SON U$S "; CHR$(27); "!"; CHR$(24); Pagar$; CHR$(27); "!"; CHR$(64); TAB(54); "****DUPLICADO****"
END IF
LPRINT CHR$(27); "!"; CHR$(64)
LPRINT "┌────────────────────────┬──────────┬──────────┬──────────╖┌─────────────────╖"
LPRINT "│       DETALLE          │   DEBE   │  HABER   │  SALDO   ║│    N O T A S    ║"
LPRINT "├────────────────────────┼──────────┼──────────┼──────────╢├─────────────────╢"
LPRINT "│ ALQUILER"; TAB(26); "│ "; Debe$(1); TAB(37); "│ "; Haber$(1); TAB(48); "│ "; Sal$(1); TAB(59); "║│ "; n$(1); TAB(78); "║"
LPRINT "│ PUNITORIOS"; TAB(26); "│ "; Debe$(2); TAB(37); "│ "; Haber$(2); TAB(48); "│ "; Sal$(2); TAB(59); "║│ "; n$(2); TAB(78); "║"
LPRINT "│ "; Det$(3); TAB(26); "│ "; Debe$(3); TAB(37); "│ "; Haber$(3); TAB(48); "│ "; Sal$(3); TAB(59); "║│ "; n$(3); TAB(78); "║"
LPRINT "│ "; Det$(4); TAB(26); "│ "; Debe$(4); TAB(37); "│ "; Haber$(4); TAB(48); "│ "; Sal$(4); TAB(59); "║│ "; n$(4); TAB(78); "║"
LPRINT "│ "; Det$(5); TAB(26); "│ "; Debe$(5); TAB(37); "│ "; Haber$(5); TAB(48); "│ "; Sal$(5); TAB(59); "║│ "; n$(5); TAB(78); "║"
LPRINT "│ "; Det$(6); TAB(26); "│ "; Debe$(6); TAB(37); "│ "; Haber$(6); TAB(48); "│ "; Sal$(6); TAB(59); "║│ "; n$(6); TAB(78); "║"
LPRINT "└────────────────────────┴──────────┴──────────┴──────────╜└─────────────────╜"
LPRINT TAB(45); "Neto "; CHR$(27); "!"; CHR$(88); Pagar$
LPRINT
LPRINT CHR$(27); "!"; CHR$(l2); "INQ. ENTREGO ∙ "; CHR$(27); "!"; CHR$(l3); "EXPENSAS_____ LUZ_____ GAS_____ TEL_____ A.A:_____ A.B.L_____"
LPRINT CHR$(27); "!"; CHR$(2)
LPRINT: LPRINT: LPRINT: LPRINT
LPRINT TAB(45); STRING$(34, "_")
LPRINT CHR$(27); "!"; CHR$(l4); TAB(45); " p/"; Cor$;
IF Dup$ <> "sd" THEN
LPRINT
LPRINT
LPRINT
LPRINT
LPRINT
LPRINT
Dup$ = "sd"
GOTO PUnit
END IF
LPRINT CHR$(12);
END SUB

SUB RecibosInquilinos
RecTipo$ = "Inquilino"

DIM Debe$(10), Haber$(10), Det$(10), Sal$(10), n$(10)
OPEN "negocio.nom" FOR INPUT AS #1
INPUT #1,NN$
CLOSE
OPEN "notas.rec" FOR INPUT AS #1
INPUT #1,n$(1), n$(2), n$(3), n$(4), n$(5), n$(6)
CLOSE
Recuadro 3, 1, 21, 80, "║", "Tape", 7
FeMesAno "Mes/Año:  ", Fecha$, 9, 20
FechaPago$ = "  /" + Fecha$
FechaVen$ = "  /" + Fecha$

OPEN "contrato.dat" FOR INPUT AS #1
DO WHILE NOT EOF(1)
INPUT #1,Apellido$, a$, b$, sc$, D$, e$, f$, Carp$, NApellido$, a1$, a2$, a3$, a4$, a5$, a6$, a7$, a8$, a9$, a10$, a11$, a12$, a13$, a14$, a15$, a16$, a17$, a18$, a19$, a20$, a21$, a22$, a23$, a24$, a25$, a26$, a27$
FOR i = 1 TO 6
Debe$(i) = "     .00"
Haber$(i) = "     .00"
Debe$(1) = a27$
Sal$(i) = a27$
NEXT
Debe$(1) = a27$
Pagar$ = Debe$(1)
PrintUnit Pagar$, Debe$(), Haber$(), Det$(), Sal$(), SaldoAct$, n$(), FechaPago$, FechaVen$, Carp$, NN$, Apellido$, NApellido$, a$, a1$, a2$, a5$, 2
LOOP
CLOSE
END SUB

SUB RecibosPropietarios
RecTipo$ = "Propietario"
DIM Debe$(10), Haber$(10), Det$(10), Sal$(10), n$(10)
OPEN "negocio.nom" FOR INPUT AS #1
INPUT #1,NN$
CLOSE
OPEN "notas.rec" FOR INPUT AS #1
INPUT #1,n$(1), n$(2), n$(3), n$(4), n$(5), n$(6)
CLOSE
Recuadro 3, 1, 21, 80, "║", "Tape", 7
FeMesAno "Mes/Año:  ", Fecha$, 9, 20
FechaPago$ = Fecha$

OPEN "contrato.dat" FOR INPUT AS #1
DO WHILE NOT EOF(1)
INPUT #1,Apellido$, a$, b$, sc$, D$, e$, f$, Carp$, NApellido$, a1$, a2$, a3$, a4$, a5$, a6$, a7$, a8$, a9$, a10$, a11$, a12$, a13$, a14$, a15$, a16$, a17$, a18$, a19$, a20$, a21$, a22$, a23$, a24$, a25$, a26$, a27$
FOR i = 1 TO 6
Debe$(i) = "     .00"
Haber$(i) = "     .00"
Debe$(1) = a27$
Sal$(i) = a27$
NEXT
Debe$(1) = a27$
Pagar$ = Debe$(1)
PPUnit Pagar$, Debe$(), Haber$(), Det$(), Sal$(), SaldoAct$, n$(), FechaPago$, FechaVen$, Carp$, NN$, Apellido$, NApellido$, a$, a1$, a2$, a5$, 2
Fe$ = MID$(FechaPago$, 4, 5)
Prop$ = Apellido$ + ", " + a$
Inq$ = NApellido$ + ", " + a1$
OPEN "comision.dat" FOR APPEND AS #1
WRITE #1, Fe$, Prop$, Inq$, Haber$(3)
CLOSE
LOOP
CLOSE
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

FOR i = Col1 + 1 TO Col2 - 1
LOCATE Row1, i: PRINT Car5$
LOCATE Row2, i: PRINT Car5$
NEXT i

FOR i = Row1 + 1 TO Row2 - 1
LOCATE i, Col1: PRINT Caracter$
LOCATE i, Col2: PRINT Caracter$
NEXT i

IF Modo$ = "Tape" THEN
CLR Row1 + 1, Col1 + 1, Row2 - 1, Col2, " ", 7
END IF
COLOR 7
END SUB

SUB Rehacer
END SUB

SUB RowCol (Row, Col, Texto, Fondo, Texto$)
IF Col = 0 THEN Columna = 40 - LEN(Texto$) / 2 ELSE Columna = Col
LOCATE Row, Columna
COLOR Texto, Fondo
PRINT Texto$
COLOR 7
END SUB

SUB Titulos (Tit$, Tit2$)
Recuadro 19, 1, 21, 80, "║", "Tape", 7
RowCol 19, 0, 7, 0, "╡ Ingrese un Título  de Cabecera ╞"
Intro "", 76, Tit$, 20, 3, ""
IF Tit$ <> "" THEN
OPEN "negocio.nom" FOR OUTPUT AS #1
WRITE #1, Tit$
CLOSE
END IF
FOR i = 18 TO 22
LOCATE i: COLOR c(1), c(2): PRINT STRING$(80, "▒")
NEXT i
COLOR 7, 0
Recuadro 19, 20, 21, 59, "║", "Tape", 7
RowCol 19, 0, 7, 0, "╡ Ingrese nombre de Inmobiliaria ╞"
Intro "", 34, Tit2$, 20, 23, ""
IF Tit$ <> "" THEN
OPEN "prop.cor" FOR OUTPUT AS #1
WRITE #1, Tit2$
CLOSE
END IF
LOCATE , , 0
END SUB

SUB Unitarios
RecTipo$ = "Unitario"
DIM Debe$(10), Haber$(10), Det$(10), Sal$(10), n$(10)
OPEN "negocio.nom" FOR INPUT AS #1
INPUT #1,NN$
CLOSE
OPEN "notas.rec" FOR INPUT AS #1
INPUT #1,n$(1), n$(2), n$(3), n$(4), n$(5), n$(6)
CLOSE
OPEN "ptorios.dia" FOR INPUT AS #1
INPUT #1,Diario
CLOSE
Recuadro 3, 1, 21, 80, "║", "Tape", 7
RowCol 8, 0, 7, 0, "Por favor, ingrese APELLIDO del"
RowCol 9, 0, 7, 0, "Propietario o Inquilino, "
RowCol 10, 0, 7, 0, "o NUMERO de carpeta del Contrato..."
Intro "", 15, Borrar$, 13, 32, ""
Borrar$ = LTRIM$(Borrar$)
Borrar$ = RTRIM$(Borrar$)
OPEN "contrato.dat" FOR INPUT AS #1

DO WHILE NOT EOF(1)
INPUT #1,Apellido$, a$, b$, sc$, D$, e$, f$, Carp$, NApellido$, a1$, a2$, a3$, a4$, a5$, a6$, a7$, a8$, a9$, a10$, a11$, a12$, a13$, a14$, a15$, a16$, a17$, a18$, a19$, a20$, a21$, a22$, a23$, a24$, a25$, a26$, a27$
IF Apellido$ = Borrar$ OR NApellido$ = Borrar$ OR Carp$ = Borrar$ THEN
DO
LOCATE 15, 3: PRINT "Propietario......... "; Apellido$; " "; a$
LOCATE 16, 3: PRINT "Inquilino........... "; NApellido$; " "; a1$
LOCATE 17, 3: PRINT "Número de Carpeta... "; Carp$
LOCATE 19, 3: PRINT "Es esta la persona que busca?"
LOCATE 20, 3: PRINT "Responda 'S' si está seguro, o N si no lo está.  ";: COLOR 23: PRINT "_"
WHILE INKEY$ <> "": WEND
COLOR 7
Rep$ = UCASE$(INPUT$(1))
LOOP UNTIL Rep$ = "S" OR Rep$ = "N"
LOCATE , , 0
EXIT DO
END IF
LOOP
CLOSE
IF Rep$ = "S" THEN
Recuadro 3, 1, 21, 80, "║", "Tape", 7
RowCol 4, 3, 15, 0, Apellido$ + ", " + a$ + " -- " + NApellido$ + ", " + a1$
FeMesAno "Fecha ", Fecha$, 5, 3
COLOR 7: LOCATE 6, 3: PRINT "1 Propietario, 2 Inquilino. ";: COLOR 23, 0: PRINT "_";: COLOR 7
DO
s$ = INPUT$(1)
LOOP UNTIL s$ = "1" OR s$ = "2" OR s$ = CHR$(27)
LOCATE , POS(0) - 1: PRINT s$
IF s$ = CHR$(27) THEN EXIT SUB

IF s$ = "2" THEN
IntroFe "Fecha de pago          ", FechaPago$, 7, 3
IntroFe "Fecha de vencimiento   ", FechaVen$, 8, 3
Debe$(1) = a27$
RowCol 10, 3, 7, 0, "┌────────────────────────────────┬─────────────┬─────────────┬─────────────┐"
RowCol 11, 3, 7, 0, "│           DETALLE              │    DEBE     │    HABER    │    SALDO    │"
RowCol 12, 3, 7, 0, "├────────────────────────────────┼─────────────┼─────────────┼─────────────┤"
RowCol 13, 3, 7, 0, "│ ALQUILER                       │             │             │             │"
RowCol 14, 3, 7, 0, "│ PUNITORIOS                     │             │             │             │"
RowCol 15, 3, 7, 0, "│                                │             │             │             │"
RowCol 16, 3, 7, 0, "│                                │             │             │             │"
RowCol 17, 3, 7, 0, "│                                │             │             │             │"
RowCol 18, 3, 7, 0, "│                                │             │             │             │"
RowCol 19, 3, 7, 0, "└────────────────────────────────┴─────────────┴─────────────┴─────────────┘"

SaldoAct$ = a27$
Intronum "", Debe$(1), 13, 38
LOCATE 13, 66: PRINT SaldoAct$
SaldoAct$ = Debe$(1)
Sal$(1) = SaldoAct$

Dife FechaPago$, FechaVen$, Dif&
Debe$(2) = STR$((Dif& * Diario) * VAL(Sal$(1)) / 100)
Debe$(2) = STR$(FIX(VAL(Debe$(2))))
IF VAL(Debe$(2)) <= 0 THEN Debe$(2) = ""
Intronum "", Debe$(2), 14, 38
SaldoAct$ = STR$(VAL(SaldoAct$) + VAL(Debe$(2)))
GOSUB SalNum
LOCATE 14, 66: PRINT SaldoAct$
Sal$(2) = SaldoAct$

Intro "", 21, Det$(3), 15, 5, ""
Intronum "", Debe$(3), 15, 38
Intronum "", Haber$(3), 15, 52
SaldoAct$ = STR$(VAL(SaldoAct$) + VAL(Debe$(3)) - VAL(Haber$(3)))
GOSUB SalNum
LOCATE 15, 66: PRINT SaldoAct$
Sal$(3) = SaldoAct$

Intro "", 21, Det$(4), 16, 5, ""
Intronum "", Debe$(4), 16, 38
Intronum "", Haber$(4), 16, 52
SaldoAct$ = STR$(VAL(SaldoAct$) + VAL(Debe$(4)) - VAL(Haber$(4)))
GOSUB SalNum
LOCATE 16, 66: PRINT SaldoAct$
Sal$(4) = SaldoAct$

Intro "", 21, Det$(5), 17, 5, ""
Intronum "", Debe$(5), 17, 38
Intronum "", Haber$(5), 17, 52
SaldoAct$ = STR$(VAL(SaldoAct$) + VAL(Debe$(5)) - VAL(Haber$(5)))
GOSUB SalNum
LOCATE 17, 66: PRINT SaldoAct$
Sal$(5) = SaldoAct$

Intro "", 21, Det$(6), 18, 5, ""
Intronum "", Debe$(6), 18, 38
Intronum "", Haber$(6), 18, 52
SaldoAct$ = STR$(VAL(SaldoAct$) + VAL(Debe$(6)) - VAL(Haber$(6)))
GOSUB SalNum
LOCATE 18, 66: PRINT SaldoAct$
Sal$(6) = SaldoAct$
LOCATE 20, 60: PRINT "Neto. "; SaldoAct$
LOCATE 20, 3: PRINT "Revise datos. Son todos correctos (S/N)? ";: COLOR 23, 0: PRINT "_";: COLOR 7
Pagar$ = SaldoAct$
DO
s$ = UCASE$(INPUT$(1))
LOOP UNTIL s$ = "S" OR s$ = "N"
IF s$ = "S" THEN
PrintUnit Pagar$, Debe$(), Haber$(), Det$(), Sal$(), SaldoAct$, n$(), FechaPago$, FechaVen$, Carp$, NN$, Apellido$, NApellido$, a$, a1$, a2$, a5$, 1
END IF
END IF

IF s$ = "1" THEN
IntroFe "Fecha de pago          ", FechaPago$, 7, 3
IntroFe "Fecha de vencimiento   ", FechaVen$, 8, 3
Debe$(1) = a27$
RowCol 10, 3, 7, 0, "┌────────────────────────────────┬─────────────┬─────────────┬─────────────┐"
RowCol 11, 3, 7, 0, "│           DETALLE              │    DEBE     │    HABER    │    SALDO    │"
RowCol 12, 3, 7, 0, "├────────────────────────────────┼─────────────┼─────────────┼─────────────┤"
RowCol 13, 3, 7, 0, "│ ALQUILER                       │             │             │             │"
RowCol 14, 3, 7, 0, "│ PUNITORIOS                     │             │             │             │"
RowCol 15, 3, 7, 0, "│ HONORARIOS                     │             │             │             │"
RowCol 16, 3, 7, 0, "│                                │             │             │             │"
RowCol 17, 3, 7, 0, "│                                │             │             │             │"
RowCol 18, 3, 7, 0, "│                                │             │             │             │"
RowCol 19, 3, 7, 0, "└────────────────────────────────┴─────────────┴─────────────┴─────────────┘"

SaldoAct$ = a27$
Intronum "", Debe$(1), 13, 38
LOCATE 13, 66: PRINT SaldoAct$
SaldoAct$ = Debe$(1)
Sal$(1) = SaldoAct$

Dife FechaPago$, FechaVen$, Dif&
Debe$(2) = STR$((Dif& * Diario) * VAL(Sal$(1)) / 100)
Debe$(2) = STR$(FIX(VAL(Debe$(2))))
IF VAL(Debe$(2)) <= 0 THEN Debe$(2) = ""
Intronum "", Debe$(2), 14, 38
SaldoAct$ = STR$(VAL(SaldoAct$) + VAL(Debe$(2)))
GOSUB SalNum
LOCATE 14, 66: PRINT SaldoAct$
Sal$(2) = SaldoAct$

Haber$(3) = STR$(VAL(SaldoAct$) * VAL(e$) / 100)
Intronum "", Haber$(3), 15, 52
SaldoAct$ = STR$(VAL(SaldoAct$) - VAL(Haber$(3)))
GOSUB SalNum
LOCATE 15, 66: PRINT SaldoAct$
Sal$(3) = SaldoAct$

Intro "", 21, Det$(4), 16, 5, ""
Intronum "", Debe$(4), 16, 38
Intronum "", Haber$(4), 16, 52
SaldoAct$ = STR$(VAL(SaldoAct$) + VAL(Debe$(4)) - VAL(Haber$(4)))
GOSUB SalNum
LOCATE 16, 66: PRINT SaldoAct$
Sal$(4) = SaldoAct$

Intro "", 21, Det$(5), 17, 5, ""
Intronum "", Debe$(5), 17, 38
Intronum "", Haber$(5), 17, 52
SaldoAct$ = STR$(VAL(SaldoAct$) + VAL(Debe$(5)) - VAL(Haber$(5)))
GOSUB SalNum
LOCATE 17, 66: PRINT SaldoAct$
Sal$(5) = SaldoAct$

Intro "", 21, Det$(6), 18, 5, ""
Intronum "", Debe$(6), 18, 38
Intronum "", Haber$(6), 18, 52
SaldoAct$ = STR$(VAL(SaldoAct$) + VAL(Debe$(6)) - VAL(Haber$(6)))
GOSUB SalNum
LOCATE 18, 66: PRINT SaldoAct$
Sal$(6) = SaldoAct$
LOCATE 20, 60: PRINT "Neto. "; SaldoAct$
LOCATE 20, 3: PRINT "Revise datos. Son todos correctos (S/N)? ";: COLOR 23, 0: PRINT "_";: COLOR 7
Pagar$ = SaldoAct$
DO
s$ = UCASE$(INPUT$(1))
LOOP UNTIL s$ = "S" OR s$ = "N"
IF s$ = "S" THEN
PPUnit Pagar$, Debe$(), Haber$(), Det$(), Sal$(), SaldoAct$, n$(), FechaPago$, FechaVen$, Carp$, NN$, Apellido$, NApellido$, a$, a1$, a2$, a5$, 1
Fe$ = MID$(FechaPago$, 4, 5)
Prop$ = Apellido$ + ", " + a$
Inq$ = NApellido$ + ", " + a1$
OPEN "comision.dat" FOR APPEND AS #1
WRITE #1, Fe$, Prop$, Inq$, Haber$(3)
CLOSE
END IF
END IF
END IF
EXIT SUB

SalNum:
V2$ = MID$(SaldoAct$, 6, 2)
IF V2$ = "" THEN
V1$ = LEFT$(SaldoAct$, 5)
SaldoAct$ = SPACE$(5 - LEN(V1$)) + V1$ + "." + "00"
ELSE
V1$ = LEFT$(SaldoAct$, 5)
SaldoAct$ = SPACE$(5 - LEN(V1$)) + V1$ + "." + RIGHT$(SaldoAct$, 2)
END IF
RETURN
END SUB