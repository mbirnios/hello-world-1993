DECLARE SUB Present ()
DECLARE SUB Dife (f1$, f2$, Dif&)
DECLARE SUB ListadosComisiones ()
DECLARE SUB ListadosContratos ()
DECLARE SUB Titulos (Tit$, Tit2$)
DECLARE FUNCTION DOLAR$ (p$)
DECLARE FUNCTION MDATE$ (Fe$)
DECLARE SUB PRowCol (Col%, Tipo%, Texto$, cad%)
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
COMMON SHARED Row    AS INTEGER, Actual, c    AS INTEGER, MenuActual$, Cor$, Pagar$, NN$
OPEN "color.alq" FOR INPUT AS #1
INPUT #1,c(1), c(2), c(3), c(4), c(5)
CLOSE
CLS
Present
KEY(10) ON
ON KEY(10) GOSUB f10
ON ERROR GOTO SelErr
OPEN "prop.cor" FOR INPUT AS #1
INPUT #1,Cor$
CLOSE
OPEN "negocio.nom" FOR INPUT AS #1
INPUT #1,Neg$
CLOSE
DO
IF Cor$ = "" OR Neg$ = "" THEN
Titulos Neg$, Cor$
END IF
LOOP UNTIL Cor$ <> "" AND Neg$ <> ""
Actual = 1

DO
MenuActual$ = "Menu Principal"
Pantalla MenuActual$
m1$ = " OPERACIONES CONTRATOS        "
m2$ = " ACTUALIZACIONES ARCHIVOS     "
m3$ = " RECIBOS PROPIETARIO/INQULINO "
m4$ = " COPIAS BACKUP DE SEGURIDAD   "
m5$ = " LISTADOS DE DATOS VARIOS     "
m6$ = " SALIR & TERMINAR PROGRAMA    "

MENU 8, 10, 12, 14, 16, 18, 0, 0, 0, 25, m1$, m2$, m3$, m4$, m5$, m6$, m7$, m8$, m9$, Opcion
IF Opcion = 1 THEN AltasBajas
IF Opcion = 2 THEN Actualizacion
IF Opcion = 3 THEN MenuRecibos
IF Opcion = 4 THEN Backup
IF Opcion = 5 THEN MenuListados
IF Opcion = 6 THEN CLS : END
LOOP

f10:
CLS
END

SelErr:
SELECT CASE ERR
CASE 25
LOCATE 23, 1: PRINT STRING$(80, " ")
RowCol 23, 0, 31, 0, "La Impresora no está preparada"
a$ = INPUT$(1)
IF a$ = CHR$(27) THEN CLS : END
RowCol 23, 0, 7, 0, "ENTER ver siguiente, I para Imprimir, y ESC para regresar"
CASE 71
RowCol 11, 0, 31, 0, "    Disco no preparado    "
a$ = INPUT$(1)
IF a$ = CHR$(27) THEN CLS : END
CASE ELSE
RESUME NEXT
END SELECT
RESUME
RETURN

SUB Altas
Recuadro 3, 1, 21, 80, "║", "Tape", 7
Intro " Apellido Propietario: ", 15, a$, 4, 3, ""
Intro "  Nombres Propietario: ", 20, b$, 5, 3, ""
Intro "Dirección Propietario: ", 25, CC$, 6, 3, ""
Introtel " Telefono Propietario: ", d$, 4, 48
Intro "Codigo P. Propietario: ", 4, e$, 5, 48, ""
Intronum "Comision Pactada: ", f$, 6, 53
Intro "Localidad Propietario: ", 15, G$, 7, 3, ""
Intro "    Número de carpeta: ", 4, H$, 7, 48, ""

Intro " Apellido Inquilino: ", 15, I$, 9, 3, ""
Intro "  Nombres Inquilino: ", 20, J$, 10, 3, ""
Intro "Dirección Inquilino: ", 25, k$, 11, 3, ""
Introtel " Telefono Inquilino: ", l$, 9, 48
Intro "Codigo P. Inquilino: ", 4, M$, 10, 48, ""
Intro "Localidad Inquilino: ", 15, n$, 12, 3, ""
Intro "  Direccion Trabajo: ", 25, O$, 13, 3, ""
Introtel "Telefono Trabajo: ", p$, 11, 51
Intro " Horario de trabajo: ", 10, q$, 12, 48, ""
Recuadro 3, 1, 21, 80, "║", "Tape", 7

Intro " Apellido Garante 1: ", 15, R$, 4, 3, ""
Intro "  Nombres Garante 1: ", 20, s$, 5, 3, ""
Intro "Dirección Garante 1: ", 25, T$, 6, 3, ""
Introtel " Telefono Garante 1: ", U$, 4, 48
Intro "Codigo P. Garante 1: ", 4, V$, 5, 48, ""
Intro "Localidad Garante 1: ", 15, w$, 7, 3, ""
Intro "Dir. Prop. en Garantía: ", 20, X$, 8, 3, ""
Intro "Loc. Prop. en Garantía: ", 20, Y$, 9, 3, ""


Intro " Apellido Garante 2: ", 15, z$, 11, 3, ""
Intro "  Nombres Garante 2: ", 20, a1$, 12, 3, ""
Intro "Dirección Garante 2: ", 25, a2$, 13, 3, ""
Introtel " Telefono Garante 2: ", a3$, 11, 48
Intro "Codigo P. Garante 2: ", 4, a4$, 12, 48, ""
Intro "Localidad Garante 2: ", 15, a5$, 14, 3, ""
Intro "Dir. Prop. en Garantía: ", 20, a6$, 15, 3, ""
Intro "Loc. Prop. en Garantía: ", 20, a7$, 16, 3, ""

IntroFe "Fecha inicio del Contrato: ", a8$, 18, 3
IntroFe "Fecha de fin del Contrato: ", a9$, 19, 3
Intronum "                 Cantidad: ", a10$, 18, 42
LOCATE 20, 3: COLOR 7: PRINT "Está seguro de grabar Contrato en Disco (S/N) ? ";: COLOR 23: PRINT "_"
COLOR 7
DO
resp$ = UCASE$(INPUT$(1))
LOOP UNTIL resp$ = "S" OR resp$ = "N"
IF resp$ = "N" THEN EXIT SUB
OPEN "contrato.dat" FOR APPEND AS #1
WRITE #1, a$, b$, CC$, d$, e$, f$, G$, H$, I$, J$, k$, l$, M$, n$, O$, p$, q$, R$, s$, T$, U$, V$, w$, X$, Y$, z$, a1$, a2$, a3$, a4$, a5$, a6$, a7$, a8$, a9$, a10$
CLOSE
LOCATE , , 0
END SUB

SUB AltasBajas
Actual = 1
DO
MenuActual$ = "Operaciones Contratos"
Pantalla MenuActual$
m1$ = " AGREGAR CONTRATO NUEVO       "
m2$ = " ELIMINAR CONTRATO EXISTENTE  "
m3$ = " MODIFICAR DATOS DE CONTRATO  "
m4$ = " REGRESAR A MENU PRINCIPAL    "

MENU 9, 11, 13, 15, 0, 0, 0, 0, 0, 25, m1$, m2$, m3$, m4$, "", "", "", "", "", Opcion
IF Opcion = 1 THEN Altas
IF Opcion = 2 THEN Bajas
IF Opcion = 3 THEN Modificar
IF Opcion = 4 THEN EXIT SUB
LOOP

END SUB

SUB Backup
Actual = 1
DO
MenuActual$ = "Backup en diskette"
Pantalla MenuActual$
m1$ = " BAJAR INFORMACION A DISKETTE "
m2$ = " SUBIR DATOS DE DISKETTE      "
m3$ = " REGRESAR A MENU PRINCIPAL    "

MENU 9, 11, 13, 0, 0, 0, 0, 0, 0, 25, m1$, m2$, m3$, "", "", "", "", "", "", Opcion
IF Opcion = 1 THEN
CLR 8, 25, 16, 56, " ", 7
LOCATE 11, 27: PRINT "Bajar en A: o B: (A/B)? ";: COLOR 23, 0: PRINT "_"
DO
X$ = UCASE$(INPUT$(1))
LOOP UNTIL X$ = CHR$(27) OR X$ = "A" OR X$ = "B"
IF X$ = CHR$(27) THEN EXIT SUB
Disk$ = X$ + ":"
OPEN Disk$ FOR INPUT AS #1
CLOSE
SHELL "copy contrato.dat " + Disk$ + ">Nul"
ELSEIF Opcion = 2 THEN
CLR 8, 25, 16, 56, " ", 7
LOCATE 11, 27: PRINT "Subir de A: o B: (A/B)? ";: COLOR 23, 0: PRINT "_"
DO
X$ = UCASE$(INPUT$(1))
LOOP UNTIL X$ = CHR$(27) OR X$ = "A" OR X$ = "B"
IF X$ = CHR$(27) THEN EXIT SUB
Disk$ = X$ + ":"
OPEN Disk$ FOR INPUT AS #1
CLOSE
SHELL "copy " + Disk$ + "contrato.dat" + ">Nul"
ELSEIF Opcion = 3 THEN
EXIT SUB
END IF
Pantalla MenuActual$
LOOP
END SUB

SUB Bajas
Recuadro 3, 1, 21, 80, "║", "Tape", 7
RowCol 8, 0, 7, 0, "Por favor, ingrese APELLIDO del"
RowCol 9, 0, 7, 0, "Propietario o Inquilino, "
RowCol 10, 0, 7, 0, "o NUMERO de carpeta del Contrato..."
Intro "", 15, Borrar$, 13, 32, ""
Borrar$ = LTRIM$(Borrar$)
Borrar$ = RTRIM$(Borrar$)
OPEN "contrato.dat" FOR INPUT AS #1
WHILE NOT EOF(1)
INPUT #1,Apellido$, a$, b$, sc$, d$, e$, f$, Carp$, NApellido$, a1$, a2$, a3$, a4$, a5$, a6$, a7$, a8$, a9$, a10$, a11$, a12$, a13$, a14$, a15$, a16$, a17$, a18$, a19$, a20$, a21$, a22$, a23$, a24$, a25$, a26$, a27$
IF Apellido$ = Borrar$ OR NApellido$ = Borrar$ OR Carp$ = Borrar$ THEN
DO
LOCATE 15, 3: PRINT "Propietario......... "; Apellido$; " "; a$
LOCATE 16, 3: PRINT "Inquilino........... "; NApellido$; " "; a1$
LOCATE 17, 3: PRINT "Número de Carpeta... "; Carp$
LOCATE 19, 3: PRINT "Borrar este contrato?"
LOCATE 20, 3: PRINT "Responda 'S' si está seguro, o N si no lo está.  ";: COLOR 23: PRINT "_"
WHILE INKEY$ <> "": WEND
COLOR 7
Rep$ = UCASE$(INPUT$(1))
LOOP UNTIL Rep$ = "S" OR Rep$ = "N"
Ape$ = Apellido$
NApe$ = NApellido$
Ca$ = Carp$
END IF
WEND
CLOSE
IF Rep$ = "S" THEN
OPEN "contrato.dat" FOR INPUT AS #1
WHILE NOT EOF(1)
INPUT #1,Apellido$, a$, b$, sc$, d$, e$, f$, Carp$, NApellido$, a1$, a2$, a3$, a4$, a5$, a6$, a7$, a8$, a9$, a10$, a11$, a12$, a13$, a14$, a15$, a16$, a17$, a18$, a19$, a20$, a21$, a22$, a23$, a24$, a25$, a26$, a27$
IF Apellido$ <> Ape$ OR NApellido$ <> NApe$ OR Ca$ <> Carp$ THEN
OPEN "null" FOR APPEND AS #2
WRITE #2, Apellido$, a$, b$, sc$, d$, e$, f$, Carp$, NApellido$, a1$, a2$, a3$, a4$, a5$, a6$, a7$, a8$, a9$, a10$, a11$, a12$, a13$, a14$, a15$, a16$, a17$, a18$, a19$, a20$, a21$, a22$, a23$, a24$, a25$, a26$, a27$
CLOSE #2
END IF
WEND
CLOSE #1
KILL "contrato.dat"
NAME "null" AS "contrato.dat"
END IF
END SUB

SUB CLR (Row1, Col1, Row2, Col2, Car$, Colorr)
COLOR Colorr, 0
FOR I = Row1 TO Row2
LOCATE I, Col1
PRINT STRING$(Col2 - Col1, Car$)
NEXT
END SUB

DEFLNG A-Z
SUB Dife (f1$, f2$, Dif)
a1 = VAL(LEFT$(f1$, 2))
a2 = VAL(MID$(f1$, 4, 2))
a3 = VAL(RIGHT$(f1$, 2))
b1 = VAL(LEFT$(f2$, 2))
b2 = VAL(MID$(f2$, 4, 2))
b3 = VAL(RIGHT$(f2$, 2))
IF a2 = b2 AND a3 = b3 THEN Dif = a1 - b1
IF (a2 <> b2) AND a3 = b3 THEN Dif = (30 - b1) + a1 + ((a2 - b2 - 1) * 30)
IF (a3 <> b3) THEN Dif = (30 - b1) + a1 + (((11 - b2) + a2) * 30) + ((a3 - b3) - 1)
END SUB

DEFSNG A-Z
FUNCTION DOLAR$ (a$)
a$ = LTRIM$(a$)

Cif = LEN(a$)

Cents$ = MID$(a$, LEN(a$) - 1, 1)
IF VAL(MID$(a$, LEN(a$) - 1, 2)) <> 0 THEN LET$ = LET$ + "CON "

SELECT CASE Cents$
CASE "0"
CASE "1"
IF MID$(a$, LEN(a$), 1) = "0" THEN LET$ = LET$ + "DIEZ"
IF MID$(a$, LEN(a$), 1) = "1" THEN LET$ = LET$ + "ONCE"
IF MID$(a$, LEN(a$), 1) = "2" THEN LET$ = LET$ + "DOCE"
IF MID$(a$, LEN(a$), 1) = "3" THEN LET$ = LET$ + "TRECE"
IF MID$(a$, LEN(a$), 1) = "4" THEN LET$ = LET$ + "CATORCE"
IF MID$(a$, LEN(a$), 1) = "5" THEN LET$ = LET$ + "QUINCE"
IF MID$(a$, LEN(a$), 1) = "6" THEN LET$ = LET$ + "DIECISEIS"
IF MID$(a$, LEN(a$), 1) = "7" THEN LET$ = LET$ + "DIECISIETE"
IF MID$(a$, LEN(a$), 1) = "8" THEN LET$ = LET$ + "DIECIOCHO"
IF MID$(a$, LEN(a$), 1) = "9" THEN LET$ = LET$ + "DIECINUEVE"
CASE "2"
IF MID$(a$, LEN(a$), 1) = "0" THEN
LET$ = LET$ + "VEINTE"
ELSE
LET$ = LET$ + "VEINTI"
END IF
CASE "3"
IF MID$(a$, LEN(a$), 1) = "0" THEN
LET$ = LET$ + "TREINTA"
ELSE
LET$ = LET$ + "TREINTA Y "
END IF
CASE "4"
IF MID$(a$, LEN(a$), 1) = "0" THEN
LET$ = LET$ + "CUARENTA"
ELSE
LET$ = LET$ + "CUARENTA Y "
END IF
CASE "5"
IF MID$(a$, LEN(a$), 1) = "0" THEN
LET$ = LET$ + "CINCUENTA"
ELSE
LET$ = LET$ + "CINCUENTA Y "
END IF
CASE "6"
IF MID$(a$, LEN(a$), 1) = "0" THEN
LET$ = LET$ + "SESENTA"
ELSE
LET$ = LET$ + "SESENTA Y "
END IF
CASE "7"
IF MID$(a$, LEN(a$), 1) = "0" THEN
LET$ = LET$ + "SETENTA"
ELSE
LET$ = LET$ + "SETENTA Y "
END IF
CASE "8"
IF MID$(a$, LEN(a$), 1) = "0" THEN
LET$ = LET$ + "OCHENTA"
ELSE
LET$ = LET$ + "OCHENTA Y "
END IF
CASE "9"
IF MID$(a$, LEN(a$), 1) = "0" THEN
LET$ = LET$ + "NOVENTA"
ELSE
LET$ = LET$ + "NOVENTA Y "
END IF
END SELECT
SELECT CASE MID$(a$, LEN(a$), 1)
CASE "0"
CASE "1"
X$ = "UNO"
CASE "2"
X$ = "DOS"
CASE "3"
X$ = "TRES"
CASE "4"
X$ = "CUATRO"
CASE "5"
X$ = "CINCO"
CASE "6"
X$ = "SEIS"
CASE "7"
X$ = "SIETE"
CASE "8"
X$ = "OCHO"
CASE "9"
X$ = "NUEVE"
END SELECT

Centavos$ = LET$ + X$
IF Cif > 4 THEN
ENTERO$ = Centavos$
p$ = MID$(a$, LEN(a$) - 4, 1)
SELECT CASE p$
CASE "0"
CASE "1"
IF MID$(a$, LEN(a$) - 3, 1) = "0" THEN U2$ = U2$ + "DIEZ"
IF MID$(a$, LEN(a$) - 3, 1) = "1" THEN U2$ = U2$ + "ONCE"
IF MID$(a$, LEN(a$) - 3, 1) = "2" THEN U2$ = U2$ + "DOCE"
IF MID$(a$, LEN(a$) - 3, 1) = "3" THEN U2$ = U2$ + "TRECE"
IF MID$(a$, LEN(a$) - 3, 1) = "4" THEN U2$ = U2$ + "CATORCE"
IF MID$(a$, LEN(a$) - 3, 1) = "5" THEN U2$ = U2$ + "QUINCE"
IF MID$(a$, LEN(a$) - 3, 1) = "6" THEN U2$ = U2$ + "DIECISEIS"
IF MID$(a$, LEN(a$) - 3, 1) = "7" THEN U2$ = U2$ + "DIECISIETE"
IF MID$(a$, LEN(a$) - 3, 1) = "8" THEN U2$ = U2$ + "DIECIOCHO"
IF MID$(a$, LEN(a$) - 3, 1) = "9" THEN U2$ = U2$ + "DIECINUEVE"
CASE "2"
IF MID$(a$, LEN(a$) - 3, 1) = "0" THEN
U2$ = U2$ + "VEINTE "
ELSE
U2$ = U2$ + "VEINTI"
END IF
CASE "3"
IF MID$(a$, LEN(a$) - 3, 1) = "0" THEN
U2$ = U2$ + "TREINTA"
ELSE
U2$ = U2$ + "TREINTA Y "
END IF
CASE "4"
IF MID$(a$, LEN(a$) - 3, 1) = "0" THEN
U2$ = U2$ + "CUARENTA"
ELSE
U2$ = U2$ + "CUARENTA Y "
END IF
CASE "5"
IF MID$(a$, LEN(a$) - 3, 1) = "0" THEN
U2$ = U2$ + "CINCUENTA"
ELSE
U2$ = U2$ + "CINCUENTA Y "
END IF
CASE "6"
IF MID$(a$, LEN(a$) - 3, 1) = "0" THEN
U2$ = U2$ + "SESENTA"
ELSE
U2$ = U2$ + "SESENTA Y "
END IF
CASE "7"
IF MID$(a$, LEN(a$) - 3, 1) = "0" THEN
U2$ = U2$ + "SETENTA"
ELSE
U2$ = U2$ + "SETENTA Y "
END IF
CASE "8"
IF MID$(a$, LEN(a$) - 3, 1) = "0" THEN
U2$ = U2$ + "OCHENTA"
ELSE
U2$ = U2$ + "OCHENTA Y "
END IF
CASE "9"
IF MID$(a$, LEN(a$) - 3, 1) = "0" THEN
U2$ = U2$ + "NOVENTA"
ELSE
U2$ = U2$ + "NOVENTA Y "
END IF
END SELECT

SELECT CASE MID$(a$, LEN(a$) - 3, 1)
CASE "0"
CASE "1"
X$ = "UNO"
CASE "2"
X$ = "DOS"
CASE "3"
X$ = "TRES"
CASE "4"
X$ = "CUATRO"
CASE "5"
X$ = "CINCO"
CASE "6"
X$ = "SEIS"
CASE "7"
X$ = "SIETE"
CASE "8"
X$ = "OCHO"
CASE "9"
X$ = "NUEVE"
END SELECT
IF MID$(a$, LEN(a$) - 4, 1) <> "1" THEN
IF MID$(a$, LEN(a$) - 3, 1) <> "0" THEN U2$ = U2$ + X$
ENTERO$ = U2$ + " " + Centavos$
END IF
END IF

IF Cif > 5 THEN
n$ = MID$(a$, LEN(a$) - 5, 1)
SELECT CASE n$
CASE "0"
CASE "1"
d$ = "CIENTO "
CASE "2"
d$ = "DOSCIENTOS "
CASE "3"
d$ = "TRESCIENTOS "
CASE "4"
d$ = "CUATROCIENTOS "
CASE "5"
d$ = "QUINIENTOS "
CASE "6"
d$ = "SEISCIENTOS "
CASE "7"
d$ = "SETECIENTOS "
CASE "8"
d$ = "OCHOCIENTOS "
CASE "9"
d$ = "NOVECIENTOS "
END SELECT
ENTERO$ = d$ + U2$ + " " + Centavos$
END IF

IF Cif > 6 THEN
IF Cif = 7 THEN a$ = "0" + a$
Mil$ = LEFT$(a$, 1)
SELECT CASE Mil$
CASE "0"
CASE "1"
IF MID$(a$, 2, 1) = "0" THEN LETb$ = LETb$ + "DIEZ"
IF MID$(a$, 2, 1) = "1" THEN LETb$ = LETb$ + "ONCE"
IF MID$(a$, 2, 1) = "2" THEN LETb$ = LETb$ + "DOCE"
IF MID$(a$, 2, 1) = "3" THEN LETb$ = LETb$ + "TRECE"
IF MID$(a$, 2, 1) = "4" THEN LETb$ = LETb$ + "CATORCE"
IF MID$(a$, 2, 1) = "5" THEN LETb$ = LETb$ + "QUINCE"
IF MID$(a$, 2, 1) = "6" THEN LETb$ = LETb$ + "DIECISEIS"
IF MID$(a$, 2, 1) = "7" THEN LETb$ = LETb$ + "DIECISIETE"
IF MID$(a$, 2, 1) = "8" THEN LETb$ = LETb$ + "DIECIOCHO"
IF MID$(a$, 2, 1) = "9" THEN LETb$ = LETb$ + "DIECINUEVE"
CASE "2"
IF MID$(a$, 2, 1) = "0" THEN
LETb$ = LETb$ + "VEINTE "
ELSE
LETb$ = LETb$ + "VEINTI"
END IF
CASE "3"
IF MID$(a$, 2, 1) = "0" THEN
LETb$ = LETb$ + "TREINTA"
ELSE
LETb$ = LETb$ + "TREINTA Y "
END IF
CASE "4"
IF MID$(a$, 2, 1) = "0" THEN
LETb$ = LETb$ + "CUARENTA"
ELSE
LETb$ = LETb$ + "CUARENTA Y "
END IF
CASE "5"
IF MID$(a$, 2, 1) = "0" THEN
LETb$ = LETb$ + "CINCUENTA"
ELSE
LETb$ = LETb$ + "CINCUENTA Y "
END IF
CASE "6"
IF MID$(a$, 2, 1) = "0" THEN
LETb$ = LETb$ + "SESENTA"
ELSE
LETb$ = LETb$ + "SESENTA Y "
END IF
CASE "7"
IF MID$(a$, 2, 1) = "0" THEN
LETb$ = LETb$ + "SETENTA"
ELSE
LETb$ = LETb$ + "SETENTA Y "
END IF
CASE "8"
IF MID$(a$, 2, 1) = "0" THEN
LETb$ = LETb$ + "OCHENTA"
ELSE
LETb$ = LETb$ + "OCHENTA Y "
END IF
CASE "9"
IF MID$(a$, 2, 1) = "0" THEN
LETb$ = LETb$ + "NOVENTA"
ELSE
LETb$ = LETb$ + "NOVENTA Y "
END IF
END SELECT
SELECT CASE MID$(a$, 2, 1)
CASE "0"
CASE "1"
X$ = "UN"
CASE "2"
X$ = "DOS"
CASE "3"
X$ = "TRES"
CASE "4"
X$ = "CUATRO"
CASE "5"
X$ = "CINCO"
CASE "6"
X$ = "SEIS"
CASE "7"
X$ = "SIETE"
CASE "8"
X$ = "OCHO"
CASE "9"
X$ = "NUEVE"
END SELECT
IF LEFT$(a$, 1) <> "1" THEN
Mil$ = LETb$ + X$ + " " + "MIL "
ENTERO$ = Mil$ + ENTERO$
END IF
END IF
DOLAR$ = ENTERO$
END FUNCTION

DEFINT A-Z
SUB FeMesAno (Texto$, Variable$, Row, Col)
LOCATE Row, Col, 1: PRINT Texto$
WHILE s$ <> CHR$(13)
7 LOCATE Row, Col + LEN(Texto$): PRINT Variable$;
LOCATE Row, Col + LEN(Texto$) + 2: PRINT "/"
LOCATE Row, Col + LEN(Texto$) + LEN(Variable$)
IF Col + LEN(Texto$) + LEN(Variable$) = Col + LEN(Texto$) + 2 THEN Variable$ = Variable$ + "/": GOTO 7
s$ = UCASE$(INPUT$(1))
IF LEN(Variable$) > 8 THEN Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
IF s$ = CHR$(8) AND LEN(Variable$) <> 0 THEN
Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
IF Col + LEN(Texto$) + LEN(Variable$) = Col + LEN(Texto$) + 2 THEN Variable$ = LEFT$(Variable$, LEN(Variable$) - 1): GOTO 7
ELSE
IF LEN(Variable$) <> 5 THEN Variable$ = Variable$ + s$
END IF
WEND
IF RIGHT$(Variable$, 1) = CHR$(13) THEN Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
LOCATE , , 0
END SUB

SUB Index
OPEN "contrato.dat" FOR INPUT AS #1
DO UNTIL EOF(1): q = q + 1
LINE INPUT #1, p$
LOOP
CLOSE
IF q > 200 THEN
RowCol 10, 0, 31, 0, "No se pueden Indear"
RowCol 11, 0, 31, 0, "tantos Contratos"
SLEEP
EXIT SUB
END IF
DIM z(q, 35) AS STRING

OPEN "contrato.dat" FOR INPUT AS #1
WHILE NOT EOF(1)
w = w + 1
INPUT #1,z(w, 0), z(w, 1), z(w, 2), z(w, 3), z(w, 4), z(w, 5), z(w, 6), z(w, 7), z(w, 8), z(w, 9), z(w, 10), z(w, 11), z(w, 12), z(w, 13), z(w, 14), z(w, 15), z(w, 16), z(w, 17), z(w, 18), z(w, 19), z(w, 20), z(w, 21), z(w, 22), z(w, 23), z(w, 24), z(w, 25), z(w, 26), z(w, 27), z(w, 28), z(w, 29), z(w, 30), z(w, 31), z(w, 32), z(w, 33), z(w, 34), z(w, 35)
WEND
CLOSE

k = w
X = 1
WHILE X = 1 AND k >= 1
X = 0
FOR I = 2 TO q
IF z(I - 1, 7) > z(I, 7) THEN
SWAP z(I - 1, 0), z(I, 0)
SWAP z(I - 1, 1), z(I, 1)
SWAP z(I - 1, 2), z(I, 2)
SWAP z(I - 1, 3), z(I, 3)
SWAP z(I - 1, 4), z(I, 4)
SWAP z(I - 1, 5), z(I, 5)
SWAP z(I - 1, 6), z(I, 6)
SWAP z(I - 1, 7), z(I, 7)
SWAP z(I - 1, 8), z(I, 8)
SWAP z(I - 1, 9), z(I, 9)
SWAP z(I - 1, 10), z(I, 10)
SWAP z(I - 1, 11), z(I, 11)
SWAP z(I - 1, 12), z(I, 12)
SWAP z(I - 1, 13), z(I, 13)
SWAP z(I - 1, 14), z(I, 14)
SWAP z(I - 1, 15), z(I, 15)
SWAP z(I - 1, 16), z(I, 16)
SWAP z(I - 1, 17), z(I, 17)
SWAP z(I - 1, 18), z(I, 18)
SWAP z(I - 1, 19), z(I, 19)
SWAP z(I - 1, 20), z(I, 20)
SWAP z(I - 1, 21), z(I, 21)
SWAP z(I - 1, 22), z(I, 22)
SWAP z(I - 1, 23), z(I, 23)
SWAP z(I - 1, 24), z(I, 24)
SWAP z(I - 1, 25), z(I, 25)
SWAP z(I - 1, 26), z(I, 26)
SWAP z(I - 1, 27), z(I, 27)
SWAP z(I - 1, 28), z(I, 28)
SWAP z(I - 1, 29), z(I, 29)
SWAP z(I - 1, 30), z(I, 30)
SWAP z(I - 1, 31), z(I, 31)
SWAP z(I - 1, 32), z(I, 32)
SWAP z(I - 1, 33), z(I, 33)
SWAP z(I - 1, 34), z(I, 34)
SWAP z(I - 1, 35), z(I, 35)
X = 1
END IF
NEXT I
k = k - 1
WEND

CLOSE
OPEN "contrato.dat" FOR OUTPUT AS #1
FOR w = 1 TO q
WRITE #1, z(w, 0), z(w, 1), z(w, 2), z(w, 3), z(w, 4), z(w, 5), z(w, 6), z(w, 7), z(w, 8), z(w, 9), z(w, 10), z(w, 11), z(w, 12), z(w, 13), z(w, 14), z(w, 15), z(w, 16), z(w, 17), z(w, 18), z(w, 19), z(w, 20), z(w, 21), z(w, 22), z(w, 23), z(w, 24), z(w, 25), z(w, 26), z(w, 27), z(w, 28), z(w, 29), z(w, 30), z(w, 31), z(w, 32), z(w, 33), z(w, 34), z(w, 35)
NEXT w
CLOSE #1
ERASE z
END SUB

SUB Intro (Texto$, Tam, Variable$, Row, Col, Tipo$)
Cols = Col
COLOR 7
LOCATE Row, Col, 1: PRINT Texto$
Col = Col + LEN(Texto$)
WHILE s$ <> CHR$(13)
LOCATE Row, Col: PRINT Variable$;
LOCATE Row, Col + LEN(Variable$)
s$ = UCASE$(INPUT$(1))
IF s$ = CHR$(27) THEN EXIT SUB
IF LEN(Variable$) > Tam THEN Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
IF s$ = CHR$(8) AND LEN(Variable$) <> 0 THEN
LOCATE , POS(0) - 1: PRINT " "
Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
ELSE
IF LEN(Variable$) <> Tam THEN Variable$ = Variable$ + s$
IF LEFT$(Variable$, 1) = CHR$(8) THEN Variable$ = ""
END IF
WEND
LOCATE , , 0
IF RIGHT$(Variable$, 1) = CHR$(13) THEN Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
END SUB

SUB IntroFe (Texto$, Variable$, Row, Col)
LOCATE Row, Col, 1: PRINT Texto$
WHILE s$ <> CHR$(13)
12 LOCATE Row, Col + LEN(Texto$): PRINT Variable$;
LOCATE Row, Col + LEN(Texto$) + 2: PRINT "/"
LOCATE Row, Col + LEN(Texto$) + 5: PRINT "/"
LOCATE Row, Col + LEN(Texto$) + LEN(Variable$)
IF Col + LEN(Texto$) + LEN(Variable$) = Col + LEN(Texto$) + 2 OR Col + LEN(Texto$) + LEN(Variable$) = Col + LEN(Texto$) + 5 THEN Variable$ = Variable$ + "/": GOTO 12
s$ = UCASE$(INPUT$(1))
IF LEN(Variable$) > 8 THEN Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
IF s$ = CHR$(8) AND LEN(Variable$) <> 0 THEN
Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
IF Col + LEN(Texto$) + LEN(Variable$) = Col + LEN(Texto$) + 2 OR Col + LEN(Texto$) + LEN(Variable$) = Col + LEN(Texto$) + 5 THEN Variable$ = LEFT$(Variable$, LEN(Variable$) - 1): GOTO 12
ELSE
IF LEN(Variable$) <> 8 THEN Variable$ = Variable$ + s$
IF LEFT$(Variable$, 1) = CHR$(8) THEN Variable$ = ""
END IF
WEND
IF RIGHT$(Variable$, 1) = CHR$(13) THEN Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
LOCATE , , 0
END SUB


SUB Intronum (Texto$, Variable$, Row, Col)
LOCATE Row, Col, 1: PRINT Texto$
WHILE s$ <> CHR$(13)
5 LOCATE Row, Col + LEN(Texto$): PRINT Variable$;
LOCATE Row, Col + LEN(Texto$) + 5: PRINT "."
LOCATE Row, Col + LEN(Texto$) + LEN(Variable$)
IF Col + LEN(Texto$) + LEN(Variable$) = Col + LEN(Texto$) + 5 THEN Variable$ = Variable$ + ".": GOTO 5
s$ = UCASE$(INPUT$(1))
IF LEN(Variable$) > 8 THEN Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
IF s$ = CHR$(8) AND LEN(Variable$) <> 0 THEN
Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
IF Col + LEN(Texto$) + LEN(Variable$) = Col + LEN(Texto$) + 5 THEN Variable$ = LEFT$(Variable$, LEN(Variable$) - 1): GOTO 5
ELSE
IF LEN(Variable$) <> 8 THEN Variable$ = Variable$ + s$
IF LEFT$(Variable$, 1) = CHR$(8) THEN Variable$ = ""
END IF
WEND
IF RIGHT$(Variable$, 1) = CHR$(13) THEN Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
LOCATE , , 0
V2$ = MID$(Variable$, 6, 2)
IF V2$ = "" THEN
V1$ = LEFT$(Variable$, 5)
Variable$ = SPACE$(5 - LEN(V1$)) + V1$ + "." + "00"
ELSE
V1$ = LEFT$(Variable$, 5)
Variable$ = SPACE$(5 - LEN(V1$)) + V1$ + "." + RIGHT$(Variable$, 2)
END IF
LOCATE Row, Col + LEN(Texto$): PRINT Variable$
END SUB

SUB Introtel (Texto$, Variable$, Row, Col)
LOCATE Row, Col, 1: PRINT Texto$
WHILE s$ <> CHR$(13)
10 LOCATE Row, Col + LEN(Texto$): PRINT Variable$;
LOCATE Row, Col + LEN(Texto$) + 3: PRINT "-"
LOCATE Row, Col + LEN(Texto$) + LEN(Variable$)
IF Col + LEN(Texto$) + LEN(Variable$) = Col + LEN(Texto$) + 3 THEN Variable$ = Variable$ + "-": GOTO 10
s$ = UCASE$(INPUT$(1))
IF LEN(Variable$) > 8 THEN Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
IF s$ = CHR$(8) AND LEN(Variable$) <> 0 THEN
Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
IF Col + LEN(Texto$) + LEN(Variable$) = Col + LEN(Texto$) + 3 THEN Variable$ = LEFT$(Variable$, LEN(Variable$) - 1): GOTO 10
ELSE
IF LEN(Variable$) <> 8 THEN Variable$ = Variable$ + s$
IF LEFT$(Variable$, 1) = CHR$(8) THEN Variable$ = ""
END IF
WEND
IF RIGHT$(Variable$, 1) = CHR$(13) THEN Variable$ = LEFT$(Variable$, LEN(Variable$) - 1)
LOCATE , , 0
END SUB

SUB ListadosComisiones
Ren = 3
Recuadro 3, 1, 21, 80, "║", "Tape", 7
FeMesAno "Mes y Año (MM/AA): ", Fe$, 12, 25
CLS
LOCATE 1, 1
COLOR 15
PRINT "Propietario"; TAB(35); "Inquilino"; TAB(72); "Comision"
COLOR 7
PRINT STRING$(80, "═")
LOCATE 3

OPEN "comision.dat" FOR INPUT AS #1
WHILE NOT EOF(1)
INPUT #1,Fecha$, Prop$, Inq$, Com$
IF Fecha$ = Fe$ THEN
Ren = Ren + 1
IF Ren = 21 THEN
CLR 4, 1, 21, 80, " ", 7
Ren = 3
END IF
LOCATE Ren, 1
PRINT Prop$; TAB(35); Inq$; TAB(72); Com$
SLEEP
END IF
WEND
CLOSE
END SUB

SUB ListadosContratos
Ren = 3
Recuadro 3, 1, 21, 80, "║", "Tape", 7
IntroFe "Desde (DD/MM/AA): ", De$, 12, 25
IntroFe "Hasta (DD/MM/AA): ", Ha$, 13, 25
CLS
LOCATE 1, 1
COLOR 15
PRINT "Propietario"; TAB(35); "Inquilino"; TAB(72); "Vence"
COLOR 7
PRINT STRING$(80, "═")
LOCATE 3

OPEN "contrato.dat" FOR INPUT AS #1
WHILE NOT EOF(1)
INPUT #1,Apellido$, Noms$, Dir$, TEL$, d$, e$, f$, Carp$, NApellido$, a1$, a2$, a3$, a4$, a5$, a6$, a7$, a8$, a9$, a10$, a11$, a12$, a13$, a14$, a15$, a16$, a17$, a18$, a19$, a20$, a21$, a22$, a23$, a24$, a25$, a26$, a27$
Prop$ = Apellido$ + ", " + Noms$
Inq$ = NApellido$ + ", " + a1$
ven$ = a26$

a1$ = LEFT$(ven$, 2)
a2$ = MID$(ven$, 4, 2)
a3$ = RIGHT$(ven$, 2)
b1$ = LEFT$(De$, 2)
b2$ = MID$(De$, 4, 2)
b3$ = RIGHT$(De$, 2)
c1$ = LEFT$(Ha$, 2)
c2$ = MID$(Ha$, 4, 2)
c3$ = RIGHT$(Ha$, 2)
Venc$ = a3$ + a2$ + a1$
Desd$ = b3$ + b2$ + b1$
Hast$ = c3$ + c2$ + c1$
Venci& = VAL(Venc$)
Desde& = VAL(Desd$)
Hasta& = VAL(Hast$)
IF Venci& > Desde& AND Venci& < Hasta& THEN d = 1
IF d = 1 THEN
d = 0
Ren = Ren + 1
IF Ren = 21 THEN
CLR 4, 1, 21, 80, " ", 7
Ren = 3
END IF
LOCATE Ren, 1
PRINT Prop$; TAB(35); Inq$; TAB(72); ven$
SLEEP
END IF
WEND
CLOSE
END SUB

SUB ListadosGarantes
CLS
LOCATE 2, 1: PRINT STRING$(80, "═")
COLOR 15: LOCATE 1, 1: PRINT "Apellido, Nombres"; TAB(39); "Direccion"; TAB(65); "Telefono"; TAB(76); "Carp"
RowCol 23, 0, 7, 0, "ENTER ver siguiente, I para Imprimir, y ESC para regresar"
LOCATE 4
OPEN "contrato.dat" FOR INPUT AS #1
WHILE NOT EOF(1)
INPUT #1,Apellido$, Noms$, Dir$, TEL$, d$, e$, f$, Carp$, NApellido$, a1$, a2$, a3$, a4$, a5$, a6$, a7$, a8$, a9$, a10$, a11$, a12$, a13$, a14$, a15$, a16$, a17$, a18$, a19$, a20$, a21$, a22$, a23$, a24$, a25$, a26$, a27$
IF CSRLIN = 20 THEN
DO
d$ = UCASE$(INPUT$(1))
LOOP UNTIL d$ = CHR$(13) OR d$ = CHR$(27) OR d$ = "I"
IF d$ = CHR$(27) THEN CLOSE: EXIT SUB
IF d$ = "I" THEN PrintLis 3
WHILE INKEY$ <> "": WEND
VIEW PRINT 4 TO 23
CLS
VIEW PRINT 1 TO 24
LOCATE 4
END IF
LOCATE CSRLIN, 1: PRINT a9$; " "; a10$; TAB(39); a11$; TAB(65); a12$; TAB(76); Carp$
LOCATE CSRLIN, 1: PRINT a17$; " "; a18$; TAB(39); a19$; TAB(65); a20$; TAB(76); Carp$
WEND
RowCol 23, 0, 7, 0, "ENTER ver siguiente, I para Imprimir, y ESC para regresar"
DO
d$ = UCASE$(INPUT$(1))
LOOP UNTIL d$ = CHR$(13) OR d$ = CHR$(27) OR d$ = "I"
IF d$ = CHR$(27) THEN CLOSE: EXIT SUB
IF d$ = "I" THEN PrintLis 1
WHILE INKEY$ <> "": WEND
CLOSE
END SUB

SUB ListadosInquilinos
CLS
LOCATE 2, 1: PRINT STRING$(80, "═")
COLOR 15: LOCATE 1, 1: PRINT "Apellido, Nombres"; TAB(39); "Direccion"; TAB(65); "Telefono"; TAB(76); "Carp"
RowCol 23, 0, 7, 0, "ENTER ver siguiente, I para Imprimir, y ESC para regresar"
LOCATE 4
OPEN "contrato.dat" FOR INPUT AS #1
WHILE NOT EOF(1)
INPUT #1,Apellido$, Noms$, Dir$, TEL$, d$, e$, f$, Carp$, NApellido$, a1$, a2$, a3$, a4$, a5$, a6$, a7$, a8$, a9$, a10$, a11$, a12$, a13$, a14$, a15$, a16$, a17$, a18$, a19$, a20$, a21$, a22$, a23$, a24$, a25$, a26$, a27$
IF CSRLIN = 20 THEN
DO
d$ = UCASE$(INPUT$(1))
LOOP UNTIL d$ = CHR$(13) OR d$ = CHR$(27) OR d$ = "I"
IF d$ = CHR$(27) THEN CLOSE: EXIT SUB
IF d$ = "I" THEN PrintLis 1
WHILE INKEY$ <> "": WEND
VIEW PRINT 4 TO 23
CLS
VIEW PRINT 1 TO 24
LOCATE 4
END IF
LOCATE CSRLIN, 1: PRINT NApellido$; " "; a1$; TAB(39); a2$; TAB(65); a3$; TAB(76); Carp$
WEND
RowCol 23, 0, 7, 0, "ENTER ver siguiente, I para Imprimir, y ESC para regresar"
DO
d$ = UCASE$(INPUT$(1))
LOOP UNTIL d$ = CHR$(13) OR d$ = CHR$(27) OR d$ = "I"
IF d$ = CHR$(27) THEN CLOSE: EXIT SUB
IF d$ = "I" THEN PrintLis 2
WHILE INKEY$ <> "": WEND
CLOSE
END SUB

FUNCTION MDATE$ (Fe$)
a$ = MID$(Fe$, 4, 2)
IF a$ = "01" THEN MATE$ = "ENERO"
IF a$ = "02" THEN MATE$ = "FEBRERO"
IF a$ = "03" THEN MATE$ = "MARZO"
IF a$ = "04" THEN MATE$ = "ABRIL"
IF a$ = "05" THEN MATE$ = "MAYO"
IF a$ = "06" THEN MATE$ = "JUNIO"
IF a$ = "07" THEN MATE$ = "JULIO"
IF a$ = "08" THEN MATE$ = "AGOSTO"
IF a$ = "09" THEN MATE$ = "SETIEMBRE"
IF a$ = "10" THEN MATE$ = "OCTUBRE"
IF a$ = "11" THEN MATE$ = "NOVIEMBRE"
IF a$ = "12" THEN MATE$ = "DICIEMBRE"
MDATE$ = LEFT$(Fe$, 2) + " DE " + MATE$ + " DE 19" + RIGHT$(Fe$, 2)
END FUNCTION

SUB MenuListados
Actual = 1
DO
MenuActual$ = "Listados Varios"
Pantalla MenuActual$
m1$ = " LISTADO DE PROPIETARIOS      "
m2$ = " LISTADO DE INQUILINOS        "
m3$ = " LISTAR GARANTES              "
m4$ = " LISTADO DE COMISIONES        "
m5$ = " LIST. DE CONTRATOS A VENCER  "
m6$ = " REGRESAR A MENU PRINCIPAL    "

MENU 8, 10, 12, 14, 16, 18, 0, 0, 0, 25, m1$, m2$, m3$, m4$, m5$, m6$, "", "", "", Opcion
IF Opcion = 1 THEN ListadosPropietarios
IF Opcion = 2 THEN ListadosInquilinos
IF Opcion = 3 THEN ListadosGarantes
IF Opcion = 4 THEN ListadosComisiones
IF Opcion = 5 THEN ListadosContratos
IF Opcion = 6 THEN EXIT SUB
Pantalla MenuActual$
LOOP
END SUB

SUB MenuRecibos
Actual = 1
DO
MenuActual$ = "Recibos Prop/Inq"
Pantalla MenuActual$
m1$ = " RECIBOS PARA PROPIETARIOS    "
m2$ = " RECIBOS PARA INQUILINOS      "
m3$ = " RECIBOS UNITARIOS            "
m4$ = " VOLVER AL MENU PRINCIPAL     "
MENU 9, 11, 13, 15, 0, 0, 0, 0, 0, 25, m1$, m2$, m3$, m4$, "", "", "", "", "", Opcion
IF Opcion = 1 THEN RecibosPropietarios
IF Opcion = 2 THEN RecibosInquilinos
IF Opcion = 3 THEN Unitarios
IF Opcion = 4 THEN EXIT SUB
Pantalla MenuActual$
LOOP

END SUB

SUB Modificar
Recuadro 3, 1, 21, 80, "║", "Tape", 7
RowCol 8, 0, 7, 0, "Por favor, ingrese APELLIDO del"
RowCol 9, 0, 7, 0, "Propietario o Inquilino, "
RowCol 10, 0, 7, 0, "o NUMERO de carpeta del Contrato..."
Intro "", 15, Borrar$, 13, 32, ""
Borrar$ = LTRIM$(Borrar$)
Borrar$ = RTRIM$(Borrar$)
OPEN "contrato.dat" FOR INPUT AS #1
WHILE NOT EOF(1)
INPUT #1,Apellido$, a$, b$, sc$, d$, e$, f$, Carp$, NApellido$, a1$, a2$, a3$, a4$, a5$, a6$, a7$, a8$, a9$, a10$, a11$, a12$, a13$, a14$, a15$, a16$, a17$, a18$, a19$, a20$, a21$, a22$, a23$, a24$, a25$, a26$, a27$
IF Apellido$ = Borrar$ OR NApellido$ = Borrar$ OR Carp$ = Borrar$ THEN
DO
LOCATE 15, 3: PRINT "Propietario......... "; Apellido$; " "; a$
LOCATE 16, 3: PRINT "Inquilino........... "; NApellido$; " "; a1$
LOCATE 17, 3: PRINT "Número de Carpeta... "; Carp$
LOCATE 19, 3: PRINT "Este es el contrato que busca?"
LOCATE 20, 3: PRINT "Responda 'S' si está seguro, o N si no lo está.  ";: COLOR 23: PRINT "_"
WHILE INKEY$ <> "": WEND
COLOR 7
Rep$ = UCASE$(INPUT$(1))
LOOP UNTIL Rep$ = "S" OR Rep$ = "N"
x0$ = Apellido$
x1$ = a$
x2$ = b$
x3$ = sc$
x4$ = d$
x5$ = e$
x6$ = f$
x7$ = Carp$
x8$ = NApellido$
x9$ = a1$
x10$ = a2$
x11$ = a3$
x12$ = a4$
x13$ = a5$
x14$ = a6$
x15$ = a7$
x16$ = a8$
x17$ = a9$
x18$ = a10$
x19$ = a11$
x20$ = a12$
x21$ = a13$
x22$ = a14$
x23$ = a15$
x24$ = a16$
x25$ = a17$
x26$ = a18$
x27$ = a19$
x28$ = a20$
x29$ = a21$
x30$ = a22$
x31$ = a23$
x32$ = a24$
x33$ = a25$
x34$ = a26$
x35$ = a27$
Ape$ = Apellido$
NApe$ = NApellido$
Ca$ = Carp$
END IF
WEND
CLOSE
IF Rep$ = "S" THEN
OPEN "contrato.dat" FOR INPUT AS #1
WHILE NOT EOF(1)
INPUT #1,Apellido$, a$, b$, sc$, d$, e$, f$, Carp$, NApellido$, a1$, a2$, a3$, a4$, a5$, a6$, a7$, a8$, a9$, a10$, a11$, a12$, a13$, a14$, a15$, a16$, a17$, a18$, a19$, a20$, a21$, a22$, a23$, a24$, a25$, a26$, a27$
IF Apellido$ <> Ape$ OR NApe$ <> NApellido$ OR Ca$ <> Carp$ THEN
OPEN "null" FOR APPEND AS #2
WRITE #2, Apellido$, a$, b$, sc$, d$, e$, f$, Carp$, NApellido$, a1$, a2$, a3$, a4$, a5$, a6$, a7$, a8$, a9$, a10$, a11$, a12$, a13$, a14$, a15$, a16$, a17$, a18$, a19$, a20$, a21$, a22$, a23$, a24$, a25$, a26$, a27$
CLOSE #2
END IF
WEND
CLOSE #1
KILL "contrato.dat"
NAME "null" AS "contrato.dat"

Otra:
Recuadro 3, 1, 21, 80, "║", "Tape", 7
Intro " Apellido Propietario: ", 15, x0$, 4, 3, ""
Intro "  Nombres Propietario: ", 20, x1$, 5, 3, ""
Intro "Dirección Propietario: ", 25, x2$, 6, 3, ""
Introtel " Telefono Propietario: ", x3$, 4, 48
Intro "Codigo P. Propietario: ", 4, x4$, 5, 48, ""
Intronum "Comision Pactada: ", x5$, 6, 53
Intro "Localidad Propietario: ", 15, x6$, 7, 3, ""
Intro "    Número de carpeta: ", 4, x7$, 7, 48, ""

Intro " Apellido Inquilino: ", 15, x8$, 9, 3, ""
Intro "  Nombres Inquilino: ", 20, x9$, 10, 3, ""
Intro "Dirección Inquilino: ", 25, x10$, 11, 3, ""
Introtel " Telefono Inquilino: ", x11$, 9, 48
Intro "Codigo P. Inquilino: ", 4, x12$, 10, 48, ""
Intro "Localidad Inquilino: ", 15, x13$, 12, 3, ""
Intro "  Direccion Trabajo: ", 25, x14$, 13, 3, ""
Introtel "Telefono Trabajo: ", x15$, 11, 51
Intro " Horario de trabajo: ", 10, x16$, 12, 48, ""
Recuadro 3, 1, 21, 80, "║", "Tape", 7

Intro " Apellido Garante 1: ", 15, x17$, 4, 3, ""
Intro "  Nombres Garante 1: ", 20, x18$, 5, 3, ""
Intro "Dirección Garante 1: ", 25, x19$, 6, 3, ""
Introtel " Telefono Garante 1: ", x20$, 4, 48
Intro "Codigo P. Garante 1: ", 4, x21$, 5, 48, ""
Intro "Localidad Garante 1: ", 15, x22$, 7, 3, ""
Intro "Dir. Prop. en Garantía: ", 20, x23$, 8, 3, ""
Intro "Loc. Prop. en Garantía: ", 20, x24$, 9, 3, ""


Intro " Apellido Garante 2: ", 15, x25$, 11, 3, ""
Intro "  Nombres Garante 2: ", 20, x26$, 12, 3, ""
Intro "Dirección Garante 2: ", 25, x27$, 13, 3, ""
Introtel " Telefono Garante 2: ", x28$, 11, 48
Intro "Codigo P. Garante 2: ", 4, x29$, 12, 48, ""
Intro "Localidad Garante 2: ", 15, x30$, 14, 3, ""
Intro "Dir. Prop. en Garantía: ", 20, x31$, 15, 3, ""
Intro "Loc. Prop. en Garantía: ", 20, x32$, 16, 3, ""

IntroFe "Fecha inicio del Contrato: ", x33$, 18, 3
IntroFe "Fecha de fin del Contrato: ", x34$, 19, 3
Intro "                 Cantidad: ", 8, x35$, 18, 42, ""
LOCATE 20, 3: COLOR 7: PRINT "Está seguro de grabar Contrato en Disco (S/N) ? ";: COLOR 23: PRINT "_"
COLOR 7
DO
resp$ = UCASE$(INPUT$(1))
LOOP UNTIL resp$ = "S" OR resp$ = "N"
IF resp$ = "N" THEN GOTO Otra
OPEN "contrato.dat" FOR APPEND AS #1
WRITE #1, x0$, x1$, x2$, x3$, x4$, x5$, x6$, x7$, x8$, x9$, x10$, x11$, x12$, x13$, x14$, x15$, x16$, x17$, x18$, x19$, x20$, x21$, x22$, x23$, x24$, x25$, x26$, x27$, x28$, x29$, x30$, x31$, x32$, x33$, x34$, x35$
CLOSE
LOCATE , , 0
END IF
END SUB

SUB Notas
CLR 8, 25, 18, 56, " ", 7
Intro "", 15, N1$, 9, 32, ""
Intro "", 15, N2$, 10, 32, ""
Intro "", 15, N3$, 11, 32, ""
Intro "", 15, N4$, 12, 32, ""
Intro "", 15, N5$, 13, 32, ""
Intro "", 15, N6$, 14, 32, ""
OPEN "Notas.rec" FOR OUTPUT AS #1
WRITE #1, N1$, N2$, N3$, N4$, N5$, N6$
CLOSE
END SUB

SUB Pantalla (MenuActual$)
a = CSRLIN
b = POS(0)
FOR I = 1 TO 23
LOCATE I: COLOR c(1), c(2): PRINT STRING$(80, "▒")
NEXT I
CLR 1, 1, 2, 81, "█", c(3)
CLR 22, 1, 23, 81, "█", c(3)
OPEN "negocio.nom" FOR INPUT AS #1
INPUT #1,NN$
CLOSE
RowCol 1, 0, c(4), c(3), NN$
RowCol 2, 0, c(5), c(3), "MNB Sistemas Computarizados. Todos los derechos Reservados."
COLOR 7, 0
Recuadro 5, 23, 19, 56, "│", "Tape", 7
Recuadro 5, 23, 7, 56, "║", "Tape", 7
RowCol 6, 40 - LEN(MenuActual$) / 2 - 1, 23, 0, MenuActual$
RowCol 22, 0, c(4), c(3), "Seleccione la opción deseada con "
RowCol 23, 0, c(4), c(3), "Presione F1 para Cambirar Color, F10 para Terminar & Salir"
LOCATE a, b
END SUB

SUB Present
IF c(3) = 1 THEN
COLOR 15, 1
LOCATE 5, 8: PRINT "  MNB Sistemas.- Mariano Nicolás Birnios Sistemas Computarizados  ";: COLOR 7, 0
COLOR 1, 3
LOCATE 6, 8:  PRINT "▌                                                                ▐"
LOCATE 7, 8:  PRINT "▌                   █▀▀█▄▄▄  █▄    █  █▀▀▀█                      ▐"
LOCATE 8, 8:  PRINT "▌                   █  █  █  █ ▀▄  █  █▀▀▀▀█                     ▐"
LOCATE 9, 8:  PRINT "▌                   █     █  █   ▀▄█  █▄▄▄▄█                     ▐"
LOCATE 10, 8: PRINT "▌                                                                ▐"
LOCATE 11, 8: PRINT "▌ █▀▀▀▀█ █     █▀▀▀▀█ █    █ ▀█▀ █     █▀▀▀▀ █▀▀▀▀█ █▀▀▀▀ █▀▀▀▀▀ ▐"
LOCATE 12, 8: PRINT "▌ █▄▄▄▄█ █     █    █ █    █  █  █     █▄▄   █▄▄▄▄█ █▄▄   █▄▄▄▄▄ ▐"
LOCATE 13, 8: PRINT "▌ █    █ █     █  ▄ █ █    █  █  █     █     █  █   █          █ ▐"
LOCATE 14, 8: PRINT "▌ ▀    ▀ ▀▀▀▀▀ ▀▀▀▀█▀ ▀▀▀▀▀▀ ▀▀▀ ▀▀▀▀▀ ▀▀▀▀▀ ▀  ▀▀  ▀▀▀▀▀ ▀▀▀▀▀▀ ▐"
LOCATE 15, 8: PRINT "▌                                                                ▐"
LOCATE 16, 8: PRINT "▌                                                                ▐"
LOCATE 17, 8: PRINT "▌         Administre su inmobiliaria con MNB Alquileres          ▐"
LOCATE 18, 8: PRINT "▌                                                                ▐"
COLOR 31, 1: LOCATE 19, 8: PRINT "                Presione una tecla para continuar                 "
ELSE
COLOR 0, 7
LOCATE 5, 8: PRINT "  MNB Sistemas.- Mariano Nicolás Birnios Sistemas Computarizados  ";: COLOR 7, 0
COLOR 7, 0
LOCATE 6, 8:  PRINT "▌                                                                ▐"
LOCATE 7, 8:  PRINT "▌                   █▀▀█▄▄▄  █▄    █  █▀▀▀█                      ▐"
LOCATE 8, 8:  PRINT "▌                   █  █  █  █ ▀▄  █  █▀▀▀▀█                     ▐"
LOCATE 9, 8:  PRINT "▌                   █     █  █   ▀▄█  █▄▄▄▄█                     ▐"
LOCATE 10, 8: PRINT "▌                                                                ▐"
LOCATE 11, 8: PRINT "▌ █▀▀▀▀█ █     █▀▀▀▀█ █    █ ▀█▀ █     █▀▀▀▀ █▀▀▀▀█ █▀▀▀▀ █▀▀▀▀▀ ▐"
LOCATE 12, 8: PRINT "▌ █▄▄▄▄█ █     █    █ █    █  █  █     █▄▄   █▄▄▄▄█ █▄▄   █▄▄▄▄▄ ▐"
LOCATE 13, 8: PRINT "▌ █    █ █     █  ▄ █ █    █  █  █     █     █  █   █          █ ▐"
LOCATE 14, 8: PRINT "▌ ▀    ▀ ▀▀▀▀▀ ▀▀▀▀█▀ ▀▀▀▀▀▀ ▀▀▀ ▀▀▀▀▀ ▀▀▀▀▀ ▀  ▀▀  ▀▀▀▀▀ ▀▀▀▀▀▀ ▐"
LOCATE 15, 8: PRINT "▌                                                                ▐"
LOCATE 16, 8: PRINT "▌                                                                ▐"
LOCATE 17, 8: PRINT "▌         Administre su inmobiliaria con MNB Alquileres          ▐"
LOCATE 18, 8: PRINT "▌                                                                ▐"
COLOR 16, 7: LOCATE 19, 8: PRINT "                Presione una tecla para continuar                 "
END IF
SLEEP
END SUB

SUB PrintLis (n)
LPRINT CHR$(27); "A"; CHR$(3)
LPRINT CHR$(27); "!"; CHR$(24); "Apellido, Nombres"; TAB(39); "Direccion"; TAB(61); "Telefono"; TAB(72); "Carp"
LPRINT CHR$(27); "!"; CHR$(2); STRING$(80, "═")
LPRINT CHR$(27); "A"; CHR$(12)
OPEN "contrato.dat" FOR INPUT AS #3
WHILE NOT EOF(3)
INPUT #3,Apellido$, Noms$, Dir$, TEL$, d$, e$, f$, Carp$, NApellido$, a1$, a2$, a3$, a4$, a5$, a6$, a7$, a8$, a9$, a10$, a11$, a12$, a13$, a14$, a15$, a16$, a17$, a18$, a19$, a20$, a21$, a22$, a23$, a24$, a25$, a26$, a27$
IF n = 1 THEN
LPRINT CHR$(27); "!"; CHR$(16); Apellido$; " "; Noms$; TAB(39); Dir$; TAB(61); TEL$; TAB(73); Carp$
ELSEIF n = 2 THEN
LPRINT CHR$(27); "!"; CHR$(16); NApellido$; " "; a1$; TAB(39); a2$; TAB(61); a3$; TAB(73); Carp$
ELSEIF n = 3 THEN
LPRINT CHR$(27); "!"; CHR$(16); a9$; " "; a10$; TAB(39); a11$; TAB(61); a12$; TAB(73); Carp$
LPRINT CHR$(27); "!"; CHR$(16); a17$; " "; a18$; TAB(39); a19$; TAB(61); a20$; TAB(73); Carp$
END IF
WEND
CLOSE #3
END SUB