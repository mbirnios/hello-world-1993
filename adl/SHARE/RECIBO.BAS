DECLARE SUB RecInq (Fecha$, FechaV$, FechaP$, Atraso%)
DECLARE SUB RecProp (Fecha$, FechaV$, FechaP$, Atraso%)
DECLARE SUB ImprimeInq (Det$(), Debe$(), Haber$(), Saldo$(), Nota$(), Fs$(), Alquiler$, Pagos$())
DECLARE FUNCTION FechaEscrita$ (Fecha$, Modo%)
DECLARE SUB ImprimeProp (Det$(), Debe$(), Haber$(), Saldo$(), Nota$(), Fs$(), Alquiler$, Pagos$())
DECLARE SUB ImprimeUnitInq (Det$(), Debe$(), Haber$(), Saldo$(), Nota$(), Fs$(), Alquiler$, Pagos$())
DECLARE FUNCTION CheckF% (F$, Modo%)
DECLARE SUB ImprimeUnitProp (Det$(), Debe$(), Haber$(), Saldo$(), Nota$(), Fs$(), Alquiler$, Pagos$())
DECLARE SUB CLRMNU ()
DECLARE FUNCTION DifFecha% (Fecha1$, Fecha2$)
DECLARE SUB CheckFecha (F$)
DECLARE FUNCTION Menos% (COL%, Tex$)
DECLARE FUNCTION Dolar$ (Num$)
DECLARE SUB MenuP ()
DECLARE SUB PutRecibo ()
DECLARE SUB IntroFecha (Texto$, Var$, Row%, COL%)
DECLARE SUB Estrellas ()
DECLARE SUB Recuadro (Col1%, Col2%, Row1%, Row2%, Letra%, Fondo%, Modo%)
DECLARE SUB CLRALT ()
DECLARE SUB Accion (Ac$)
DECLARE SUB Intro (Texto$, Tam%, COL$, Var$)
DECLARE SUB IntroNum (Texto$, Tama%, Var$, Row%, COL%)
DECLARE SUB IntroTel (Texto$, Var$, Row%, COL%)
DECLARE SUB Rapida (Tex$)
DEFINT A-Z

TYPE Mnu
MaxIt AS INTEGER
Col1 AS INTEGER
Col2 AS INTEGER
END TYPE

TYPE desple
MaxIt AS INTEGER
MaxCol AS INTEGER
END TYPE

'Recibos
   DIM SHARED Det(5) AS STRING, Debe(5) AS STRING, Haber(5) AS STRING
   DIM SHARED Saldo(5) AS STRING, Nota(5) AS STRING, Fechas(3) AS STRING
   DIM Entrega(6) AS STRING, Pagos(6) AS STRING
   COMMON SHARED Det   AS STRING, Debe   AS STRING, Haber   AS STRING
   COMMON SHARED Saldo   AS STRING, Nota   AS STRING, Fechas   AS STRING
   COMMON SHARED Entrega   AS STRING, FVence$, FPago$, DAnt, Pagos   AS STRING

'Generales

   DIM SHARED Menu(10) AS Mnu, Item(10, 10) AS STRING, Sens(10, 10) AS STRING
   DIM SHARED Dato(40) AS STRING, DesIt(7, 8) AS STRING
   DIM SHARED Des(7, 7) AS desple, Partes$(32)
   COMMON SHARED Des   AS desple, DesIt   AS STRING, Menu   AS Mnu, Item   AS STRING, Sens   AS STRING, Dato   AS STRING, Partes$
   COMMON SHARED Mnu, MenuEst, MenuIt, MenuAlt, SubAct, SubMIt, Pulso, MenuTipo, Moneda$, HuboError

RANDOMIZE TIMER

'Alquindex DeLuxe por Mariano Nicolás Birnios

CONST CONTRATOS = 1, RECIBOS = 2, LISTADOS = 3, OPCION = 4, BACKUPS = 5, SALIR = 6, AYUDA = 7
CONST SI = -1, NO = 0, EXPLODE = 3
CONST UP = 1, DN = 2, ESC = 3
CONST LPT = 1, TXT = 2
CONST PRINC = 0

CONST APEPROP = 1, NOMPROP = 2, DIRPROP = 3, TELPROP = 4, CODPROP = 5, COMISION = 6, LOCPROP = 7, CARPETA = 8
CONST APEINQ = 9, NOMINQ = 10, DIRINQ = 11, TELINQ = 12, CODINQ = 13, LOCINQ = 14, DIRTRABINQ = 15, TELTRABINQ = 16, HORTRABINQ = 17
CONST APEGAR1 = 18, NOMGAR1 = 19, DIRGAR1 = 20, TELGAR1 = 21, CODGAR1 = 22, LOCGAR1 = 23, DIRPROPGAR1 = 24, LOCPROPGAR1 = 25
CONST APEGAR2 = 26, NOMGAR2 = 27, DIRGAR2 = 28, TELGAR2 = 29, CODGAR2 = 30, LOCGAR2 = 31, DIRPROPGAR2 = 32, LOCPROPGAR2 = 33
CONST INICIO = 34, FIN = 35, CANTIDAD = 36, DOLPES = 37


FUNCTION CheckF (F$, Modo)
CheckF = SI

IF Modo = NO THEN
   MM = VAL(LEFT$(F$, 2))
   AA = VAL(RIGHT$(F$, 2))
   IF MM > 12 THEN CheckF = NO
   IF AA < 80 OR AA > 99 THEN CheckF = NO
   IF MM = 0 OR AA = 0 THEN CheckF = NO
ELSE
   DD = VAL(LEFT$(F$, 2))
   MM = VAL(MID$(F$, 3, 4))
   AA = VAL(RIGHT$(F$, 2))
   IF DD > 31 THEN CheckF = NO
   IF MM > 12 THEN CheckF = NO
   IF AA < 80 OR AA > 99 THEN CheckF = NO
   IF MM = 0 OR AA = 0 OR DD = 0 THEN CheckF = NO
END IF
END FUNCTION

FUNCTION DifFecha (Fecha1$, Fecha2$)

DD = VAL(LEFT$(Fecha1$, 2))
MM = VAL(MID$(Fecha1$, 4, 5))
AA = VAL(MID$(Fecha1$, 8))

GOSUB Calcular
F1 = F

DD = VAL(LEFT$(Fecha2$, 2))
MM = VAL(MID$(Fecha2$, 4, 5))
AA = VAL(MID$(Fecha2$, 8))
GOSUB Calcular

F2 = F
Dif = F2 - F1
IF Dif < 0 THEN Dif = 0

DifFecha = Dif
EXIT FUNCTION

Calcular:
   IF MM < 3 THEN GOTO Calc2
      F = 365 * (AA) + DD + 31 * (MM - 1) - INT(.4 * MM + 2.3) + INT(AA / 4) - INT(.75 * (INT(AA / 100) + 1))
   RETURN
Calc2:
      F = 365 * (AA) + DD + 31 * (MM - 1) + INT((AA - 1) / 4) - INT(.75 * (INT(((AA - 1) / 100) + 1)))
   RETURN
END FUNCTION

FUNCTION Dolar$ (Numer$)

DIM Nro AS SINGLE
Nro = VAL(Numer$)
Letras$ = ""

Dec = Nro - INT(Nro)
Nro = INT(Nro)
FOR i = 1 TO 3
   P# = INT(1000 ^ (3 - i))
   v# = INT(Nro \ P#)
   Aux$ = ""
   Nro = Nro - (v# * P#)
   IF v# <> 0 THEN
      IF i = 1 AND v# = 1 THEN
         z$ = "UN MILLON "
      ELSE
         IF v# > 199 THEN
            Aux$ = Partes$(v# \ 100 + 1) + "IENTOS "
         ELSE
            IF v# > 100 THEN
               Aux$ = "ciento "
            END IF
         END IF
         v# = INT((v# / 100 - INT(v# / 100)) * 100 + .5)
         IF v# <> 0 THEN
            SELECT CASE v#
            CASE 30 TO 99
               Aux$ = Aux$ + Partes$(v# \ 10 + 8) + "NTA Y "
            CASE 20
               Aux$ = Aux$ + "VEINTE   "
            CASE 21 TO 29
               Aux$ = Aux$ + "VEINTI"
            CASE 16 TO 19
               Aux$ = Aux$ + "DIECI"
            CASE 10 TO 15
               Aux$ = Aux$ + Partes$(v# + 8)
            END SELECT
            IF v# > 15 OR v# < 10 THEN
               v# = INT((v# / 10 - INT(v# / 10)) * 10 + .5)
               IF v# = 0 THEN
                  Aux$ = LEFT$(Aux$, LEN(Aux$) - 3)
               ELSE
                  Aux$ = Aux$ + Partes$(v# + 23)
               END IF
             END IF
         END IF
         Letras$ = Letras$ + Aux$
         IF i < 3 THEN
            IF v# = 1 THEN
               Letras$ = LEFT$(Letras$, LEN(Letras$) - 1)
            END IF
            Letras$ = Letras$ + " " + Partes$(i) + " "
         END IF
         END IF
      END IF
   NEXT i
  
   IF Dec > 0 THEN
      Letras$ = Letras$ + " con" + STR$(Dec * 100) + " CENTAVOS"
   END IF
  
   Dolar$ = UCASE$(CHR$(ASC(Letras$) - 32) + RIGHT$(Letras$, LEN(Letras$) - 1))
END FUNCTION

FUNCTION FechaEscrita$ (Fecha$, Modo)

IF Modo = SI THEN
   MM = VAL(MID$(Fecha$, 4, 5))
ELSE
   MM = VAL(MID$(Fecha$, 1, 2))
END IF
Res$ = LEFT$(Fecha$, 2) + " DE "

SELECT CASE MM
   CASE 1:  Aux$ = "ENERO"
   CASE 2:  Aux$ = "FEBRERO"
   CASE 3:  Aux$ = "MARZO"
   CASE 4:  Aux$ = "ABRIL"
   CASE 5:  Aux$ = "MAYO"
   CASE 6:  Aux$ = "JUNIO"
   CASE 7:  Aux$ = "JULIO"
   CASE 8:  Aux$ = "AGOSTO"
   CASE 9:  Aux$ = "SEPTIEMBRE"
   CASE 10: Aux$ = "OCTUBRE"
   CASE 11: Aux$ = "NOVIEMBRE"
   CASE 12: Aux$ = "DICIEMBRE"
END SELECT

Res$ = Res$ + Aux$ + " DE 19" + RIGHT$(Fecha$, 2)

IF Modo = NO THEN
   FechaEscrita$ = MID$(Res$, 7)
ELSE
   FechaEscrita$ = Res$
END IF
END FUNCTION

SUB ImprimeInq (Det$(), Debe$(), Haber$(), Saldo$(), Nota$(), Fs$(), Alquiler$, Pagos$())

OPEN "adl.cfg" FOR RANDOM AS #3
   GET #3, 6, Calidad
CLOSE #3
SELECT CASE Calidad
   CASE 1: Fuerte = 24: Debil = 16: Otro = 16
   CASE 2: Fuerte = 16: Debil = 2: Otro = 16
   CASE 3: Fuerte = 2: Debil = 2: Otro = 2
END SELECT

Correspondiente$ = FechaEscrita$(Fs$(1), NO)
LugFecha$ = "Buenos Aires,    DE " + FechaEscrita$(Fs$(1), NO)
LugFecha$ = STRING$(78 - LEN(LugFecha$), " ") + LugFecha$
ItN$ = CHR$(27) + "!" + CHR$(Debil)
ItO$ = CHR$(27) + "!" + CHR$(Fuerte)
Otr$ = CHR$(27) + "!" + CHR$(Otro)

APagar$ = Saldo$(5)
APagar2$ = Otr$ + APagar$ + ItN$

Dato(APEPROP) = ItO$ + Dato(APEPROP) + ItN$
Dato(APEINQ) = ItO$ + Dato(APEINQ) + ItN$
Dato(NOMPROP) = ItO$ + Dato(NOMPROP) + ItN$
Dato(NOMINQ) = ItO$ + Dato(NOMINQ) + ItN$
Correspondiente$ = Otr$ + Correspondiente$ + ItN$

FOR x = 1 TO 6
   IF Pagos$(x) = "" THEN Pagos(x) = "__/__"
NEXT x
FOR P = 1 TO 6
   Pagos$(P) = ItO$ + Pagos$(P) + ItN$
NEXT P

OPEN "adl.cfg" FOR RANDOM AS #3
   GET #3, 5, Inmo$
CLOSE #3

OPEN "ADL.CFG" FOR RANDOM AS #3
   GET #3, 1, Eslogan$
CLOSE #3

LPRINT ItN$;

FOR DUPLICADO = 1 TO 2
   LPRINT Eslogan$
   LPRINT STRING$(78, "─")
   LPRINT LugFecha$
   LPRINT "POR CUENTA Y ORDEN DE "; Dato(APEPROP); ", "; Dato(NOMPROP); ""
   LPRINT "RECIBI DEL SEÑOR/A "; Dato(APEINQ); ", "; Dato(NOMINQ); ", LA CANTIDAD DE "; Dato(37)
   LPRINT Dolar$(APagar$); " "; STRING$(77 - LEN(Dolar$(APagar$)), "*")
   LPRINT "POR EL ALQUILER DE LA PROPIEDAD UBICADA EN "; Dato(DIRINQ)
   LPRINT "DE LA LOCALIDAD "; Dato(LOCINQ); "."
   LPRINT "CORRESPONDIENE AL MES DE "; Correspondiente$; TAB(65); "Carpeta: "; Dato(CARPETA)
   LPRINT "SON U$S "; Otr$; LTRIM$(APagar$); ItN$;
 
   IF DUPLICADO = 2 THEN LPRINT TAB(65); "*∙DUPLICADO∙*"
   LPRINT "┌────────────────────────┬──────────┬──────────┬──────────┐┌─────────────────┐"
   LPRINT "│ Detalle                │ Debe     │ Haber    │ Saldo    ││  N  O  T  A  S  │"
   LPRINT "╞════════════════════════╪══════════╪══════════╪══════════╡╞═════════════════╡"
   LPRINT "│ ALQUILER               │ "; Debe$(1); " │ "; Haber$(1); " │"; TAB(49); Saldo$(1); TAB(59); "││ "; Nota$(1); TAB(78); "│"
   LPRINT "│ PUNITORIOS             │ "; Debe$(2); " │ "; Haber$(2); " │"; TAB(49); Saldo$(2); TAB(59); "││ "; Nota$(2); TAB(78); "│"
   LPRINT "│ "; Det$(3); TAB(26); "│ "; Debe$(3); " │ "; Haber$(3); " │"; TAB(49); Saldo$(3); TAB(59); "││ "; Nota$(3); TAB(78); "│"
   LPRINT "│ "; Det$(4); TAB(26); "│ "; Debe$(4); " │ "; Haber$(4); " │"; TAB(49); Saldo$(4); TAB(59); "││ "; Nota$(4); TAB(78); "│"
   LPRINT "│ "; Det$(5); TAB(26); "│ "; Debe$(5); " │ "; Haber$(5); " │"; TAB(49); Saldo$(5); TAB(59); "││ "; Nota$(5); TAB(78); "│"
   LPRINT "└────────────────────────┴──────────┴──────────┴──────────┘└─────────────────┘"
   LPRINT "                                          Neto  "; APagar2$
   LPRINT
   LPRINT
   LPRINT "Inq. Entregó:    Exp: "; Pagos$(4); "      Luz: "; Pagos$(1); "      Gas: "; Pagos$(2)
   LPRINT
   LPRINT "                 Tel: "; Pagos$(3); "      A.A: "; Pagos$(6); "      ABL: "; Pagos$(5);
   LPRINT
   LPRINT
   LPRINT
   IF Dato(37) = "DOLARES" THEN
      IF LEN(Dato(APEINQ)) + LEN(Dato(NOMINQ)) < 37 AND DUPLICADO = 1 THEN LPRINT
   ELSEIF Dato(37) = "PESOS" THEN
      IF LEN(Dato(APEINQ)) + LEN(Dato(NOMINQ)) < 39 AND DUPLICADO = 1 THEN LPRINT
   END IF
   LPRINT
   IF DUPLICADO <> 2 AND Paso = SI THEN LPRINT
   LPRINT
   LPRINT "                                       ----------------------------------"
   LPRINT "                                       p/"; Inmo$
   IF DUPLICADO <> 2 THEN LPRINT
   IF DUPLICADO <> 2 THEN LPRINT ELSE LPRINT CHR$(12);
NEXT
END SUB

SUB ImprimeProp (Det$(), Debe$(), Haber$(), Saldo$(), Nota$(), Fs$(), Alquiler$, Pagos$())
OPEN "adl.cfg" FOR RANDOM AS #3
   GET #3, 7, Calidad
CLOSE #3
SELECT CASE Calidad
   CASE 1: Fuerte = 24: Debil = 14: Otro = 14
   CASE 2: Fuerte = 24: Debil = 16: Otro = 16
   CASE 3: Fuerte = 2: Debil = 2: Otro = 2
END SELECT

Correspondiente$ = FechaEscrita$(Fs$(1), NO)
LugFecha$ = "Buenos Aires,    DE " + FechaEscrita$(Fs$(1), NO)
LugFecha$ = STRING$(78 - LEN(LugFecha$), " ") + LugFecha$
ItN$ = CHR$(27) + "!" + CHR$(Debil)
ItO$ = CHR$(27) + "!" + CHR$(Fuerte)
Otr$ = CHR$(27) + "!" + CHR$(Otro)

APagar$ = Saldo$(5)
APagar2$ = Otr$ + APagar$ + ItN$

Correspondiente$ = Otr$ + Correspondiente$ + ItN$

FOR x = 1 TO 6
   IF Pagos$(x) = "" THEN Pagos(x) = "__/__"
NEXT x
FOR P = 1 TO 6
   Pagos$(P) = ItO$ + Pagos$(P) + ItN$
NEXT P

OPEN "adl.cfg" FOR RANDOM AS #3
   GET #3, 5, Inmo$
CLOSE #3

OPEN "ADL.CFG" FOR RANDOM AS #3
   GET #3, 1, Eslogan$
CLOSE #3
Inmo$ = ItO$ + Inmo$ + ItN$

LPRINT ItN$;

FOR DUPLICADO = 1 TO 2
   LPRINT Eslogan$
   LPRINT STRING$(78, "─")
   LPRINT LugFecha$
   LPRINT "RECIBI DE INMOBILIARIA "; Inmo$; " LA CANTIDAD DE " + Moneda$
   LPRINT Dolar$(APagar$); " "; STRING$(77 - LEN(Dolar$(APagar$)), "*")
   LPRINT "POR EL ALQUILER DE LA PROPIEDAD UBICADA EN "; Dato(DIRINQ)
   LPRINT "DE LA LOCALIDAD "; Dato(LOCINQ); "."
   LPRINT "CORRESPONDIENE AL MES DE "; Correspondiente$; TAB(65); "Carpeta: "; Dato(CARPETA)
   LPRINT "SON U$S "; Otr$; LTRIM$(APagar$); ItN$;

   IF DUPLICADO = 2 THEN LPRINT TAB(65); "*∙DUPLICADO∙*"
   LPRINT "┌────────────────────────┬──────────┬──────────┬──────────┐┌─────────────────┐"
   LPRINT "│ Detalle                │ Debe     │ Haber    │ Saldo    ││  N  O  T  A  S  │"
   LPRINT "╞════════════════════════╪══════════╪══════════╪══════════╡╞═════════════════╡"
   LPRINT "│ ALQUILER               │ "; Debe$(1); " │ "; Haber$(1); " │"; TAB(49); Saldo$(1); TAB(59); "││ "; Nota$(1); TAB(78); "│"
   LPRINT "│ PUNITORIOS             │ "; Debe$(2); " │ "; Haber$(2); " │"; TAB(49); Saldo$(2); TAB(59); "││ "; Nota$(2); TAB(78); "│"
   LPRINT "│ HONORARIOS             │ "; Debe$(3); " │ "; Haber$(3); " │"; TAB(49); Saldo$(3); TAB(59); "││ "; Nota$(3); TAB(78); "│"
   LPRINT "│ "; Det$(4); TAB(26); "│ "; Debe$(4); " │ "; Haber$(4); " │"; TAB(49); Saldo$(4); TAB(59); "││ "; Nota$(4); TAB(78); "│"
   LPRINT "│ "; Det$(5); TAB(26); "│ "; Debe$(5); " │ "; Haber$(5); " │"; TAB(49); Saldo$(5); TAB(59); "││ "; Nota$(5); TAB(78); "│"
   LPRINT "└────────────────────────┴──────────┴──────────┴──────────┘└─────────────────┘"
   LPRINT "                                          Neto  "; APagar2$
   LPRINT
   LPRINT
   LPRINT "Inq. Entregó:    Exp: "; Pagos$(4); "      Luz: "; Pagos$(1); "      Gas: "; Pagos$(2)
   LPRINT
   LPRINT "                 Tel: "; Pagos$(3); "      A.A: "; Pagos$(6); "      ABL: "; Pagos$(5);
   LPRINT
   LPRINT
   LPRINT
   LPRINT
   LPRINT
   LPRINT
   LPRINT
   LPRINT "                                       ----------------------------------"
   LPRINT "                                       SEÑOR/A "; Dato(APEPROP)
   IF DUPLICADO <> 2 THEN LPRINT: LPRINT
   IF DUPLICADO <> 2 THEN LPRINT ELSE LPRINT CHR$(12);
NEXT

END SUB

SUB ImprimeUnitInq (Det$(), Debe$(), Haber$(), Saldo$(), Nota$(), Fs$(), Alquiler$, Pagos$())

OPEN "adl.cfg" FOR RANDOM AS #3
   GET #3, 4, Calidad
CLOSE #3
SELECT CASE Calidad
   CASE 1: Fuerte = 24: Debil = 16: Otro = 16
   CASE 2: Fuerte = 16: Debil = 2: Otro = 16
   CASE 3: Fuerte = 2: Debil = 2: Otro = 2
END SELECT

Correspondiente$ = FechaEscrita$(Fs$(1), NO)
LugFecha$ = "Buenos Aires, " + FechaEscrita$(Fs$(2), SI)
LugFecha$ = STRING$(78 - LEN(LugFecha$), " ") + LugFecha$
ItN$ = CHR$(27) + "!" + CHR$(Debil)
ItO$ = CHR$(27) + "!" + CHR$(Fuerte)
Otr$ = CHR$(27) + "!" + CHR$(Otro)

APagar$ = Saldo$(5)
APagar2$ = Otr$ + APagar$ + ItN$

Dato(APEPROP) = ItO$ + Dato(APEPROP) + ItN$
Dato(APEINQ) = ItO$ + Dato(APEINQ) + ItN$
Dato(NOMPROP) = ItO$ + Dato(NOMPROP) + ItN$
Dato(NOMINQ) = ItO$ + Dato(NOMINQ) + ItN$
Correspondiente$ = Otr$ + Correspondiente$ + ItN$

FOR x = 1 TO 6
   IF Pagos$(x) = "" THEN Pagos(x) = "__/__"
NEXT x
FOR P = 1 TO 6
   Pagos$(P) = ItO$ + Pagos$(P) + ItN$
NEXT P

OPEN "adl.cfg" FOR RANDOM AS #3
   GET #3, 5, Inmo$
CLOSE #3

OPEN "ADL.CFG" FOR RANDOM AS #3
   GET #3, 1, Eslogan$
CLOSE #3

LPRINT ItN$;
CantDP$ = "LA CANTIDAD DE " + Dato(37)

FOR DUPLICADO = 1 TO 2
   LPRINT Eslogan$
   LPRINT STRING$(78, "─")
   LPRINT LugFecha$
   LPRINT "POR CUENTA Y ORDEN DE "; Dato(APEPROP); " "; Dato(NOMPROP); ","
   LPRINT "RECIBI DEL SEÑOR/A "; Dato(APEINQ); " "; Dato(NOMINQ); ", "; CantDP$
   LPRINT Dolar$(APagar$); " "; STRING$(77 - LEN(Dolar$(APagar$)), "*")
   LPRINT "POR EL ALQUILER DE LA PROPIEDAD UBICADA EN "; Dato(DIRINQ)
   LPRINT "DE LA LOCALIDAD "; Dato(LOCINQ); "."
   LPRINT "CORRESPONDIENE AL MES DE "; Correspondiente$; TAB(65); "Carpeta: "; Dato(CARPETA)
   LPRINT "SON U$S "; Otr$; LTRIM$(APagar$); ItN$;
  
   IF DUPLICADO = 2 THEN LPRINT TAB(65); "*∙DUPLICADO∙*"
   LPRINT "┌────────────────────────┬──────────┬──────────┬──────────┐┌─────────────────┐"
   LPRINT "│ Detalle                │ Debe     │ Haber    │ Saldo    ││  N  O  T  A  S  │"
   LPRINT "╞════════════════════════╪══════════╪══════════╪══════════╡╞═════════════════╡"
   LPRINT "│ ALQUILER               │ "; Debe$(1); " │ "; Haber$(1); " │"; TAB(49); Saldo$(1); TAB(59); "││ "; Nota$(1); TAB(78); "│"
   LPRINT "│ PUNITORIOS             │ "; Debe$(2); " │ "; Haber$(2); " │"; TAB(49); Saldo$(2); TAB(59); "││ "; Nota$(2); TAB(78); "│"
   LPRINT "│ "; Det$(3); TAB(26); "│ "; Debe$(3); " │ "; Haber$(3); " │"; TAB(49); Saldo$(3); TAB(59); "││ "; Nota$(3); TAB(78); "│"
   LPRINT "│ "; Det$(4); TAB(26); "│ "; Debe$(4); " │ "; Haber$(4); " │"; TAB(49); Saldo$(4); TAB(59); "││ "; Nota$(4); TAB(78); "│"
   LPRINT "│ "; Det$(5); TAB(26); "│ "; Debe$(5); " │ "; Haber$(5); " │"; TAB(49); Saldo$(5); TAB(59); "││ "; Nota$(5); TAB(78); "│"
   LPRINT "└────────────────────────┴──────────┴──────────┴──────────┘└─────────────────┘"
   LPRINT "                                          Neto  "; APagar2$
   LPRINT
   LPRINT
   LPRINT "Inq. Entregó:    Exp: "; Pagos$(4); "      Luz: "; Pagos$(1); "      Gas: "; Pagos$(2)
   LPRINT
   LPRINT "                 Tel: "; Pagos$(3); "      A.A: "; Pagos$(6); "      ABL: "; Pagos$(5);
   LPRINT
   LPRINT
   LPRINT
   IF Dato(37) = "DOLARES" THEN
      IF LEN(Dato(APEINQ)) + LEN(Dato(NOMINQ)) < 37 AND DUPLICADO = 1 THEN LPRINT
   ELSEIF Dato(37) = "PESOS" THEN
      IF LEN(Dato(APEINQ)) + LEN(Dato(NOMINQ)) < 39 AND DUPLICADO = 1 THEN LPRINT
   END IF
   LPRINT
   LPRINT
   LPRINT
   LPRINT "                                       ----------------------------------"
   LPRINT "                                       p/"; Inmo$
   IF DUPLICADO <> 2 THEN LPRINT: LPRINT
NEXT
LPRINT CHR$(12);
END SUB

SUB ImprimeUnitProp (Det$(), Debe$(), Haber$(), Saldo$(), Nota$(), Fs$(), Alquiler$, Pagos$())
OPEN "adl.cfg" FOR RANDOM AS #3
   GET #3, 4, Calidad
CLOSE #3
SELECT CASE Calidad
   CASE 1: Fuerte = 24: Debil = 14: Otro = 14
   CASE 2: Fuerte = 24: Debil = 16: Otro = 16
   CASE 3: Fuerte = 2: Debil = 2: Otro = 2
END SELECT

Correspondiente$ = FechaEscrita$(Fs$(1), NO)
LugFecha$ = "Buenos Aires,    DE " + FechaEscrita$(Fs$(1), NO)
LugFecha$ = STRING$(78 - LEN(LugFecha$), " ") + LugFecha$
ItN$ = CHR$(27) + "!" + CHR$(Debil)
ItO$ = CHR$(27) + "!" + CHR$(Fuerte)
Otr$ = CHR$(27) + "!" + CHR$(Otro)

APagar$ = Saldo$(5)
APagar2$ = Otr$ + APagar$ + ItN$

Correspondiente$ = Otr$ + Correspondiente$ + ItN$

FOR x = 1 TO 6
   IF Pagos$(x) = "" THEN Pagos(x) = "__/__"
NEXT x
FOR P = 1 TO 6
   Pagos$(P) = ItO$ + Pagos$(P) + ItN$
NEXT P

OPEN "adl.cfg" FOR RANDOM AS #3
   GET #3, 5, Inmo$
CLOSE #3

OPEN "ADL.CFG" FOR RANDOM AS #3
   GET #3, 1, Eslogan$
CLOSE #3
Inmo$ = ItO$ + Inmo$ + ItN$

LPRINT ItN$;

FOR DUPLICADO = 1 TO 2
   LPRINT Eslogan$
   LPRINT STRING$(78, "─")
   LPRINT LugFecha$
   LPRINT "RECIBI DE INMOBILIARIA "; Inmo$; " LA CANTIDAD DE " + Dato(37)
   LPRINT Dolar$(APagar$); " "; STRING$(77 - LEN(Dolar$(APagar$)), "*")
   LPRINT "POR EL ALQUILER DE LA PROPIEDAD UBICADA EN "; Dato(DIRINQ)
   LPRINT "DE LA LOCALIDAD "; Dato(LOCINQ); "."
   LPRINT "CORRESPONDIENE AL MES DE "; Correspondiente$; TAB(65); "Carpeta: "; Dato(CARPETA)
   LPRINT "SON U$S "; Otr$; LTRIM$(APagar$); ItN$;

   IF DUPLICADO = 2 THEN LPRINT TAB(65); "*∙DUPLICADO∙*"
   LPRINT "┌────────────────────────┬──────────┬──────────┬──────────┐┌─────────────────┐"
   LPRINT "│ Detalle                │ Debe     │ Haber    │ Saldo    ││  N  O  T  A  S  │"
   LPRINT "╞════════════════════════╪══════════╪══════════╪══════════╡╞═════════════════╡"
   LPRINT "│ ALQUILER               │ "; Debe$(1); " │ "; Haber$(1); " │"; TAB(49); Saldo$(1); TAB(59); "││ "; Nota$(1); TAB(78); "│"
   LPRINT "│ PUNITORIOS             │ "; Debe$(2); " │ "; Haber$(2); " │"; TAB(49); Saldo$(2); TAB(59); "││ "; Nota$(2); TAB(78); "│"
   LPRINT "│ HONORARIOS             │ "; Debe$(3); " │ "; Haber$(3); " │"; TAB(49); Saldo$(3); TAB(59); "││ "; Nota$(3); TAB(78); "│"
   LPRINT "│ "; Det$(4); TAB(26); "│ "; Debe$(4); " │ "; Haber$(4); " │"; TAB(49); Saldo$(4); TAB(59); "││ "; Nota$(4); TAB(78); "│"
   LPRINT "│ "; Det$(5); TAB(26); "│ "; Debe$(5); " │ "; Haber$(5); " │"; TAB(49); Saldo$(5); TAB(59); "││ "; Nota$(5); TAB(78); "│"
   LPRINT "└────────────────────────┴──────────┴──────────┴──────────┘└─────────────────┘"
   LPRINT "                                          Neto  "; APagar2$
   LPRINT
   LPRINT
   LPRINT "Inq. Entregó:    Exp: "; Pagos$(4); "      Luz: "; Pagos$(1); "      Gas: "; Pagos$(2)
   LPRINT
   LPRINT "                 Tel: "; Pagos$(3); "      A.A: "; Pagos$(6); "      ABL: "; Pagos$(5);
   LPRINT
   LPRINT
   LPRINT
   LPRINT
   LPRINT
   LPRINT
   LPRINT
   LPRINT "                                       ----------------------------------"
   LPRINT "                                       SEÑOR/A "; Dato(APEPROP)
   IF DUPLICADO <> 2 THEN LPRINT: LPRINT: LPRINT
NEXT
LPRINT CHR$(12);

END SUB

SUB PutRecibo
FOR Ren = 21 TO 24
   COLOR 0, 0: LOCATE Ren, 1: PRINT STRING$(80, " ");
NEXT Ren

COLOR 8, 7
LOCATE 11, 2: PRINT "▌┌────────────────────────┬──────────┬──────────┬──────────┐┌─────────────────┐▐"
LOCATE 12, 2: PRINT "▌│ Detalle                │ Debe     │ Haber    │ Saldo    ││  N  O  T  A  S  │▐"
LOCATE 13, 2: PRINT "▌╞════════════════════════╪══════════╪══════════╪══════════╡╞═════════════════╡▐"
LOCATE 14, 2: PRINT "▌│ ALQUILER               │          │          │          ││                 │▐"
LOCATE 15, 2: PRINT "▌│ PUNITORIOS             │          │          │          ││                 │▐"
LOCATE 16, 2: PRINT "▌│                        │          │          │          ││                 │▐"
LOCATE 17, 2: PRINT "▌│                        │          │          │          ││                 │▐"
LOCATE 18, 2: PRINT "▌│                        │          │          │          ││                 │▐"
LOCATE 19, 2: PRINT "▌└────────────────────────┴──────────┴──────────┴──────────┘└─────────────────┘▐"
END SUB

SUB RecibosInquilinos

COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas
Accion "Recibos Inquilinos"
Rapida "Recibos Inquilinos en " + Moneda$ + " │ Ingrese la fecha con el formato (Mes/Año)."
Recuadro 25, 55, 8, 12, 8, 7, SI
COLOR 0, 7: LOCATE 8, 30:  COLOR 4, 7: PRINT " Recibos Inquilinos ";: COLOR 0, 7

COLOR 8, 7

IFecha:
   IntroFecha "Fecha de los recibos: |", Fec$, 10, 27
IF CheckF(Fec$, NO) = NO AND Pulso <> ESC THEN GOSUB NoFecha: GOTO IFecha
IF Pulso = ESC THEN GOTO OutThis

OPEN "recibo.not" FOR RANDOM AS #1
   GET #1, 1, Nota(1)
   GET #1, 2, Nota(2)
   GET #1, 3, Nota(3)
   GET #1, 4, Nota(4)
   GET #1, 5, Nota(5)
CLOSE

OPEN "Contrato.Dat" FOR INPUT AS #2
   WHILE NOT EOF(2)
      INPUT #2,Dato(1), Dato(2), Dato(3), Dato(4), Dato(5), Dato(6), Dato(7), Dato(8), Dato(9), Dato(10), Dato(11), Dato(12), Dato(13), Dato(14), Dato(15), Dato(16), Dato(17), Dato(18), Dato(19), Dato(20), Dato(21), Dato(22), Dato(23), Dato(24), Dato(25), Dato(26), Dato(27), Dato(28), Dato(29), Dato(30), Dato(31), Dato(32), Dato(33), Dato(34), Dato(35), Dato(36), Dato(37)
         Debe(1) = STRING$(8 - LEN(Dato(CANTIDAD)), " ") + Dato(CANTIDAD)
         FOR Sals = 1 TO 5
            IF Sals <> 1 THEN Debe(Sals) = "       0"
            Haber(Sals) = "       0"
            Saldo(Sals) = STRING$(9 - LEN(Dato(CANTIDAD)), " ") + Dato(CANTIDAD)
         NEXT Sals
         Fechas(1) = Fec$
      IF Dato(37) = Moneda$ THEN ImprimeInq Det(), Debe(), Haber(), Saldo(), Nota(), Fechas(), Alquiler$, Pagos()
   WEND
CLOSE #2

OutThis:
Moneda$ = ""
Estrellas
Accion "Clear"
Rapida "Clear"
CLRALT
LOCATE , , 0
EXIT SUB

NoFecha:
   Recuadro 23, 56, 14, 16, 8, 7, SI
   COLOR 20, 7
   LOCATE 15, 25: PRINT "La fecha ingresada es inválida"
   SOUND 200, 2
   SLEEP 2
   WHILE INKEY$ <> "": WEND
   Recuadro 23, 65, 14, 16, 0, 0, SI
RETURN

END SUB

SUB RecibosPropietarios
COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas
Accion "Recibos propietarios"
Rapida "Recibos propietarios en " + Moneda$ + " │ Ingrese la fecha con el formato (Mes/Año)."
Recuadro 25, 55, 8, 12, 8, 7, SI
COLOR 0, 7: LOCATE 8, 29:  COLOR 4, 7: PRINT " Recibos propietarios ";: COLOR 0, 7

COLOR 8, 7

IFechaProp:
   IntroFecha "Fecha de los recibos: |", Fec$, 10, 27
IF CheckF(Fec$, NO) = NO AND Pulso <> ESC THEN GOSUB NoFechaProp: GOTO IFechaProp
IF Pulso = ESC THEN GOTO OutThisProp

OPEN "recibo.not" FOR RANDOM AS #1
   GET #1, 1, Nota(1)
   GET #1, 2, Nota(2)
   GET #1, 3, Nota(3)
   GET #1, 4, Nota(4)
   GET #1, 5, Nota(5)
CLOSE

OPEN "Contrato.Dat" FOR INPUT AS #2
   WHILE NOT EOF(2)
      INPUT #2,Dato(1), Dato(2), Dato(3), Dato(4), Dato(5), Dato(6), Dato(7), Dato(8), Dato(9), Dato(10), Dato(11), Dato(12), Dato(13), Dato(14), Dato(15), Dato(16), Dato(17), Dato(18), Dato(19), Dato(20), Dato(21), Dato(22), Dato(23), Dato(24), Dato(25), Dato(26), Dato(27), Dato(28), Dato(29), Dato(30), Dato(31), Dato(32), Dato(33), Dato(34), Dato(35), Dato(36), Dato(37)
         Debe(1) = STRING$(8 - LEN(Dato(CANTIDAD)), " ") + Dato(CANTIDAD)
         FOR Sals = 1 TO 5
            IF Sals <> 1 THEN Debe(Sals) = "       0"
            Haber(Sals) = "       0"
            Saldo(Sals) = STRING$(9 - LEN(Dato(CANTIDAD)), " ") + Dato(CANTIDAD)
         NEXT Sals
         Fechas(1) = Fec$
      IF Dato(37) = Moneda$ THEN ImprimeProp Det(), Debe(), Haber(), Saldo(), Nota(), Fechas(), Alquiler$, Pagos()
   WEND
CLOSE #2

OutThisProp:
Moneda$ = ""
Estrellas
Accion "Clear"
Rapida "Clear"
CLRALT
LOCATE , , 0
EXIT SUB

NoFechaProp:
   Recuadro 23, 56, 14, 16, 8, 7, SI
   COLOR 20, 7
   LOCATE 15, 25: PRINT "La fecha ingresada es inválida"
   SOUND 200, 2
   SLEEP 2
   WHILE INKEY$ <> "": WEND
   Recuadro 23, 65, 14, 16, 0, 0, SI
RETURN
END SUB

SUB RecibosUnitarios

COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas
Accion "Recibos Unitarios"
Rapida "Recibos Unitarios │ Ingrese los datos solicitados."
Recuadro 16, 64, 8, 15, 8, 7, EXPLODE
COLOR 0, 7: LOCATE 8, 31:  COLOR 4, 7: PRINT " Dato del Contrato ";: COLOR 0, 7
WHILE INKEY$ <> "": WEND

COLOR 8, 7
LOCATE 9, 18: PRINT "Ingrese todo, o sólo una parte  del Apellido,"
LOCATE 10, 18: PRINT "Nombre,  Dirección, o   Nº  de  carpeta,  del"
LOCATE 11, 18: PRINT "Contrato, para hacer el recibo."
Intro "█", 25, "000712001327", SeBusca$
Estrellas

OPEN "Contrato.dat" FOR INPUT AS #1
   WHILE NOT EOF(1)
      INPUT #1,Dato(1), Dato(2), Dato(3), Dato(4), Dato(5), Dato(6), Dato(7), Dato(8), Dato(9), Dato(10), Dato(11), Dato(12), Dato(13), Dato(14), Dato(15), Dato(16), Dato(17), Dato(18), Dato(19), Dato(20), Dato(21), Dato(22), Dato(23), Dato(24), Dato(25), Dato(26), Dato(27), Dato(28), Dato(29), Dato(30), Dato(31), Dato(32), Dato(33), Dato(34), Dato(35), Dato(36), Dato(37)
   
      IF INSTR(UCASE$(Dato(APEPROP)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(NOMPROP)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(DIRPROP)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(APEINQ)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(NOMINQ)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(DIRINQ)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(CARPETA)), UCASE$(SeBusca$)) <> 0 THEN
         GOSUB MuestraRecibo
         COLOR 8, 7: LOCATE 12, 74, 1
         DO
            Tec$ = UCASE$(INKEY$)
         LOOP UNTIL Tec$ = "S" OR Tec$ = "N"
         LOCATE , , 0
         PRINT Tec$;
         IF Tec$ = "S" THEN
            CLOSE
            Accion "Clear"
            GOSUB HacerRecibo
            GOTO FinReciboU
         END IF
      END IF
   WEND


Estrellas
Recuadro 31, 51, 10, 14, 8, 7, SI
COLOR 15, 7
LOCATE 12, 33: PRINT "NO FUE ENCONTRADO"
SLEEP 3

FinReciboU:
Accion "Clear"
Rapida "Clear"
Estrellas
CLRALT
CLOSE
EXIT SUB

MuestraRecibo:
Recuadro 5, 45, 6, 17, 8, 7, SI
COLOR 15, 7: LOCATE 7, 7: PRINT "Inicio: ";: COLOR 8, 7: PRINT Dato(INICIO)
COLOR 15, 7: LOCATE 8, 7: PRINT "   Fin: ";: COLOR 8, 7: PRINT Dato(FIN)

COLOR 1, 7
LOCATE 9, 6: PRINT "∙·Propietario·∙·∙·∙·∙·∙·∙·∙·∙·∙·∙·∙·∙·∙"
COLOR 8, 7
LOCATE 10, 7: PRINT Dato(APEPROP)
LOCATE 11, 7: PRINT Dato(NOMPROP)
LOCATE 12, 7: PRINT Dato(DIRPROP)

COLOR 1, 7
LOCATE 13, 6: PRINT "∙·Inquilino·∙·∙·∙·∙·∙·∙·∙·∙·∙·∙·∙·∙·∙·∙"
COLOR 8, 7
LOCATE 14, 7: PRINT Dato(APEINQ)
LOCATE 15, 7: PRINT Dato(NOMINQ)
LOCATE 16, 7: PRINT Dato(DIRINQ)

Recuadro 55, 75, 10, 13, 8, 7, SI
COLOR 8, 7
LOCATE 11, 56: PRINT "Este es el Contrato"
LOCATE 12, 56: PRINT "que busca (S/N) ?  "

RETURN


HacerRecibo:

Accion "Recibos Unitarios"
Estrellas
Recuadro 2, 79, 5, 11, 8, 7, SI
COLOR 1, 7
LOCATE 6, 3:  PRINT " Recibo para Propoietario o Inquilino (P/I)? ∙"
LOCATE 7, 3:  PRINT " Fecha de emision del recibo (mm/aa)         ∙"
LOCATE 8, 3:  PRINT " Fecha de vencimiento (dd/mm/aa)             ∙"
LOCATE 9, 3:  PRINT " Fecha de pago (dd/mm/aa)                    ∙"

WHILE INKEY$ <> "": WEND
Rapida "Recibos Unitarios │ Ingrese si el recibo es para propietario o inquilino."

LOCATE 6, 50, 1
DO
   Tec$ = UCASE$(INKEY$)
   IF Tec$ = CHR$(27) THEN
      COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
      Estrellas
      Accion "Clear"
      Rapida "Clear"
      CLRALT
      CLRMNU
      EXIT SUB
   END IF
LOOP UNTIL Tec$ = "I" OR Tec$ = "P"
Tipo$ = Tec$
LOCATE 6, 50, 0
IF Tipo$ = "I" THEN PRINT "Inquilino" ELSE PRINT "Propietario"

Fecha:
      DO
         Rapida "Recibos Unitarios │ Ingrese la fecha para el recibo con el formato (mm/aa)"
         IntroFecha "|", Fecha$, 7, 50
            Antes$ = Fecha$
            IF NOT CheckF(Fecha$, NO) AND Pulso <> UP THEN Pulso = 0: GOSUB MalaFecha
               COLOR 8, 7: LOCATE 7, 50: PRINT Fecha$
               IF Pulso = UP THEN Pulso = 0: GOTO Fecha
      LOOP UNTIL CheckF(Fecha$, NO)

FechaVen:
      DO
         Rapida "Recibos Unitarios │ Ingrese la fecha de vencimiento."
         IntroFecha "", FechaV$, 8, 50
            IF NOT CheckF(FechaV$, NO) AND Pulso <> UP THEN Pulso = 0: GOSUB MalaFecha
               COLOR 8, 7: LOCATE 8, 50: PRINT FechaV$
               IF Pulso = UP THEN Pulso = 0: GOTO Fecha
      LOOP UNTIL CheckF(FechaV$, NO)

FechaPag:
      DO
         Rapida "Recibos Unitarios │ Ingrese la fecha de pago del inquilino."
         IntroFecha "", FechaP$, 9, 50
            IF NOT CheckF(FechaP$, NO) AND Pulso <> UP THEN Pulso = 0: GOSUB MalaFecha
               COLOR 8, 7: LOCATE 9, 50: PRINT FechaP$
               IF Pulso = UP THEN Pulso = 0: GOTO FechaVen
      LOOP UNTIL CheckF(FechaP$, NO)

Atraso = DifFecha(FechaV$, FechaP$)

LOCATE 10, 3: PRINT " Días de atraso: "; Atraso; TAB(40); "Moneda: ";: COLOR 4, 7: PRINT "∙ ";: COLOR 8, 7: PRINT Dato(37)

IF Tipo$ = "I" THEN RecInq Fecha$, FechaV$, FechaP$, Atraso ELSE RecProp Fecha$, FechaV$, FechaP$, Atraso

IF Fecha$ = "-" THEN
   Fecha$ = Antes$
   GOTO HacerRecibo
END IF
EXIT SUB

MalaFecha:
Recuadro 23, 56, 13, 15, 8, 7, SI
COLOR 20, 7
LOCATE 14, 25: PRINT "La fecha ingresada es inválida"
SOUND 200, 2
SLEEP 2
WHILE INKEY$ <> "": WEND
Recuadro 23, 65, 13, 15, 0, 0, SI
RETURN

END SUB

SUB RecInq (Fecha$, FechaV$, FechaP$, Atraso)
'----------------------------------------------------------------------------
'****************************************************************************
'-------------------------------RECIBOS INQUILINO----------------------------
'****************************************************************************
'----------------------------------------------------------------------------
OPEN "punit.dia" FOR RANDOM AS #1
   GET #1, 1, PunDiar
CLOSE #1

Alquiler$ = Dato(CANTIDAD)
PutRecibo

FOR Numero = 1 TO 5

Detalle:
   IF Numero <= 0 THEN Numero = 1
   IF Numero > 2 THEN
      Rapida "Recibo Inquilino │ Detalle número" + STR$(Numero) + "."
         Var$ = "00071507" + RIGHT$(STR$(14 + Numero), 2) + "04"
         Intro "", 22, Var$, Det(Numero)
            COLOR 8, 7: LOCATE 14 + Numero, 4: PRINT Det(Numero)
            IF Pulso = UP THEN Pulso = 0: Numero = Numero - 1: GOTO Haber
   ELSE
      GOTO Debe
   END IF
Debe:
   Debe(Numero) = LTRIM$(RTRIM$(Debe(Numero)))
   IF Numero <= 0 THEN Numero = 1
   COLOR 8, 7: LOCATE 14 + Numero, 29: PRINT SPACE$(8)
   Rapida "Recibo Inquilino │ Debe número" + STR$(Numero) + "."
      IF Numero = 1 THEN Debe(1) = Dato(CANTIDAD)
      IF Numero = 2 THEN Debe(Numero) = STR$(INT(((PunDiar * Atraso) * VAL(Alquiler$)) / 100))
     
      IntroNum "", 8000, Debe(Numero), 14 + Numero, 29
         IF Debe(Numero) = "" THEN Debe(Numero) = "0"
         Debe(Numero) = STRING$(8 - LEN(Debe(Numero)), " ") + Debe(Numero)
         COLOR 8, 7: LOCATE 14 + Numero, 29: PRINT Debe(Numero)
         IF Pulso = UP THEN Pulso = 0: IF Numero <= 2 THEN Numero = Numero - 1: GOTO Debe:   ELSE GOTO Detalle
Haber:
   Haber(Numero) = LTRIM$(RTRIM$(Haber(Numero)))
   IF Numero <= 0 THEN Numero = 1
   COLOR 8, 7: LOCATE 14 + Numero, 40: PRINT SPACE$(8)
   Rapida "Recibo Inquilino │ Haber número" + STR$(Numero) + "."
      IntroNum "", 8000, Haber(Numero), 14 + Numero, 40
         IF Haber(Numero) = "" THEN Haber(Numero) = "0"
         Haber(Numero) = STRING$(8 - LEN(Haber(Numero)), " ") + Haber(Numero)
         COLOR 8, 7: LOCATE 14 + Numero, 40: PRINT Haber(Numero)
         IF Pulso = UP THEN Pulso = 0: GOTO Debe

   Saldo(Numero) = STR$(VAL(Saldo(Numero - 1)) + VAL(Debe(Numero)) - VAL(Haber(Numero)))
   Saldo(Numero) = STRING$(9 - LEN(Saldo(Numero)), " ") + Saldo(Numero)
   LOCATE 14 + Numero, 50: PRINT Saldo(Numero)
  
NEXT Numero
 
   Rapida "Recibo Inquilino │ Escriba las notas para el recibo."
  
   FOR Numero = 1 TO 5
EscribirNotas:
      IF Numero <= 0 THEN Numero = 5: GOTO Haber
      Var$ = "00071507" + RIGHT$(STR$(14 + Numero), 2) + "63"
         Intro "", 15, Var$, Nota(Numero)
            COLOR 8, 7: LOCATE 14 + Numero, 63: PRINT Nota(Numero)
            IF Pulso = UP THEN Pulso = 0: Numero = Numero - 1: GOTO EscribirNotas
   NEXT Numero

   LOCATE 20, 1: PRINT "▌├────────────────────────┴──────────┴──────────┼──────────┤"
   LOCATE 21, 1: PRINT "▌│                      Total de dinero a pagar │"; Saldo(5); " │▐"
   LOCATE 22, 1: PRINT "▌└──────────────────────────────────────────────┴──────────┘▐";: COLOR 31, 0: PRINT "     < ε∩TεR >     "
   WHILE INKEY$ <> "": WEND
   SLEEP
   WHILE INKEY$ <> "": WEND
   LOCATE 22, 65: PRINT TAB(80);
   Rapida "Clear"

   Recuadro 2, 79, 5, 12, 8, 7, SI
   COLOR 8, 7
   LOCATE 5, 43: PRINT "┬"
   FOR Ren = 6 TO 11
      LOCATE Ren, 43: PRINT "│"
   NEXT Ren
   LOCATE 11, 2: PRINT "▌├────────────────────────┬──────────┬────┴─────┬──────────┬┬─────────────────┤▐"
  
   COLOR 0, 7
   LOCATE 6, 45:  PRINT "Aquí debera responder con la  fe_"
   LOCATE 7, 45:  PRINT "cha en la que el inquilino entre_"
   LOCATE 8, 45:  PRINT "gó el recibo correspondiente."
   LOCATE 9, 45:  PRINT "Pulse <ε∩TεR> si desea ingresarlo"
   LOCATE 10, 45: PRINT "a mano en el recibo ya impreso."
   LOCATE 11, 45: PRINT "Formato: Mes o Bimestre/Año."
  
   COLOR 4, 7
   LOCATE 6, 4:  PRINT "EdeSur/EdeNor      ∙"
   LOCATE 7, 4:  PRINT "MetroGas           ∙"
   LOCATE 8, 4:  PRINT "Telecom/Telefónica ∙"
   LOCATE 9, 4:  PRINT "Expensas           ∙"
   LOCATE 10, 4: PRINT "A. B. L.           ∙"
   LOCATE 11, 4: PRINT "Aguas Argentinas   ∙"

   FOR NumPag = 1 TO 6
      Pagos(NumPag) = ""
   NEXT NumPag

E1:
      IntroFecha "|", Pagos(1), 6, 25
      F$ = Pagos(1)
      MM = VAL(LEFT$(F$, 2))
      AA = VAL(RIGHT$(F$, 2))
      IF MM > 12 THEN GOSUB MalaF
      IF (AA < 80 OR AA > 99) AND AA <> 0 THEN GOSUB MalaF: GOTO E1
E2:
      IntroFecha "|", Pagos(2), 7, 25
      F$ = Pagos(2)
      MM = VAL(LEFT$(F$, 2))
      AA = VAL(RIGHT$(F$, 2))
      IF MM > 12 THEN GOSUB MalaF
      IF (AA < 80 OR AA > 99) AND AA <> 0 THEN GOSUB MalaF: GOTO E2
E3:
      IntroFecha "|", Pagos(3), 8, 25
      F$ = Pagos(3)
      MM = VAL(LEFT$(F$, 2))
      AA = VAL(RIGHT$(F$, 2))
      IF MM > 12 THEN GOSUB MalaF
      IF (AA < 80 OR AA > 99) AND AA <> 0 THEN GOSUB MalaF: GOTO E3
E4:
      IntroFecha "|", Pagos(4), 9, 25
      F$ = Pagos(4)
      MM = VAL(LEFT$(F$, 2))
      AA = VAL(RIGHT$(F$, 2))
      IF MM > 12 THEN GOSUB MalaF
      IF (AA < 80 OR AA > 99) AND AA <> 0 THEN GOSUB MalaF: GOTO E4
E5:
      IntroFecha "|", Pagos(5), 10, 25
      F$ = Pagos(5)
      MM = VAL(LEFT$(F$, 2))
      AA = VAL(RIGHT$(F$, 2))
      IF MM > 12 THEN GOSUB MalaF
      IF (AA < 80 OR AA > 99) AND AA <> 0 THEN GOSUB MalaF: GOTO E5
E6:
      IntroFecha "|", Pagos(6), 11, 25
      F$ = Pagos(6)
      MM = VAL(LEFT$(F$, 2))
      AA = VAL(RIGHT$(F$, 2))
      IF MM > 12 THEN GOSUB MalaF
      IF (AA < 80 OR AA > 99) AND AA <> 0 THEN GOSUB MalaF: GOTO E6

   WHILE INKEY$ <> "": WEND
   Recuadro 2, 79, 1, 3, 0, 7, SI
   LOCATE 2, 4: COLOR 20, 7: PRINT "  I ";: COLOR 8, 7: PRINT " Imprime          ";: COLOR 20: PRINT "  R ";: COLOR 8: PRINT " Reginresa Datos          ";: COLOR 20: PRINT "  ESC ";: COLOR 8: PRINT " Cancelar"
    
   DO
      Tec$ = UCASE$(INKEY$)
      SELECT CASE Tec$
         CASE "I"
            Fechas(1) = Fecha$
            Fechas(2) = FechaV$
            Fechas(3) = FechaP$
            ImprimeUnitInq Det(), Debe(), Haber(), Saldo(), Nota(), Fechas(), Alquiler$, Pagos()
            GOTO EndPrint
         CASE "R": Fecha$ = "-": GOSUB ParteDeAbajo: GOSUB ParteDeArriba: EXIT SUB
         CASE CHR$(27): GOTO EndPrint
      END SELECT
   LOOP

EndPrint:
   MenuP
   GOSUB ParteDeAbajo
   GOSUB ParteDeArriba
   Accion "Clear"
   Rapida "Clear"
   Estrellas
   CLRALT
   EXIT SUB

ParteDeAbajo:
   COLOR 15, 0
   LOCATE 20, 1
   PRINT "───────────────";
   COLOR 7: PRINT "───────────────";: COLOR 8
   PRINT "──────────────────";: COLOR 7: PRINT "─────────────────";: COLOR 15
   PRINT "───────────────"
   FOR i = 21 TO 23: LOCATE i, 1: PRINT STRING$(80, "░"): NEXT i
   LOCATE 24, 1: PRINT TAB(80); " ";
   OPEN "ADL.CFG" FOR RANDOM AS #1
      GET #1, 1, Eslogan$
   CLOSE #1
   COLOR 0, 7
   Eslogan$ = "   " + Eslogan$ + "   "
   LOCATE 22, 41 - INT(LEN(Eslogan$) / 2): PRINT Eslogan$
RETURN

ParteDeArriba:
   COLOR 15, 0
   FOR i = 1 TO 3: LOCATE i, 1: PRINT STRING$(80, "░"): NEXT i
   COLOR 8, 7: LOCATE 2, 29: PRINT "   ÆLQUI∩DεX DεLUXε   "
   LOCATE 4: COLOR 15, 0
   PRINT "───────────────";
   COLOR 7: PRINT "───────────────";: COLOR 8
   PRINT "──────────────────";: COLOR 7: PRINT "─────────────────";: COLOR 15
   PRINT "───────────────"
RETURN

MalaF:
      COLOR 0, 7
      LOCATE 6, 45:  PRINT "                                 "
      LOCATE 7, 45:  PRINT "                                 "
      LOCATE 8, 45:  PRINT "La Fecha ingresada es inválida.  "
      LOCATE 9, 45:  PRINT "Pulse <ε∩TεR> para reingresarlo. "
      LOCATE 10, 45: PRINT "                                 "
      LOCATE 11, 45: PRINT "                                 "
    
      SOUND 200, 2
      SLEEP
      WHILE INKEY$ <> "": WEND

      LOCATE 6, 45:  PRINT "Aquí debera responder con la  fe_"
      LOCATE 7, 45:  PRINT "cha en la que el inquilino entre_"
      LOCATE 8, 45:  PRINT "gó el recibo correspondiente."
      LOCATE 9, 45:  PRINT "Pulse <ε∩TεR> si desea ingresarlo"
      LOCATE 10, 45: PRINT "a mano en el recibo ya impreso."
      LOCATE 11, 45: PRINT "Formato: Mes o Bimestre/Año."
      WHILE INKEY$ <> "": WEND

RETURN
END SUB

SUB RecProp (Fecha$, FechaV$, FechaP$, Atraso)
'----------------------------------------------------------------------------
'****************************************************************************
'-------------------------------RECIBOS PROPIETARIO--------------------------
'****************************************************************************
'----------------------------------------------------------------------------
OPEN "punit.dia" FOR RANDOM AS #1
   GET #1, 1, PunDiar
CLOSE #1

Alquiler$ = Dato(CANTIDAD)
Comis = VAL(Dato(COMISION))
PutRecibo
LOCATE 17, 4: PRINT "HONORARIOS"

FOR Numero = 1 TO 5

DetalleProp:
   IF Numero <= 0 THEN Numero = 1
   IF Numero > 3 THEN
      Rapida "Recibo Propietario │ Detalle número" + STR$(Numero) + "."
         Var$ = "00071507" + RIGHT$(STR$(14 + Numero), 2) + "04"
         Intro "", 22, Var$, Det(Numero)
            COLOR 8, 7: LOCATE 14 + Numero, 4: PRINT Det(Numero)
            IF Pulso = UP THEN Pulso = 0: Numero = Numero - 1: GOTO HaberProp
   ELSE
      GOTO DebeProp
   END IF
DebeProp:
   Debe(Numero) = LTRIM$(RTRIM$(Debe(Numero)))
   IF Numero <= 0 THEN Numero = 1
   COLOR 8, 7: LOCATE 14 + Numero, 29: PRINT SPACE$(8)
   Rapida "Recibo Propietario │ Debe número" + STR$(Numero) + "."
   IF Numero = 1 THEN Debe(1) = Dato(CANTIDAD)
   IF Numero = 2 THEN Debe(2) = STR$(INT(((PunDiar * Atraso) * VAL(Alquiler$)) / 100))
    
      IntroNum "", 8000, Debe(Numero), 14 + Numero, 29
         IF Debe(Numero) = "" THEN Debe(Numero) = "0"
         Debe(Numero) = STRING$(8 - LEN(Debe(Numero)), " ") + Debe(Numero)
         COLOR 8, 7: LOCATE 14 + Numero, 29: PRINT Debe(Numero)
         COLOR 8, 7: LOCATE 14 + Numero, 4: PRINT Det(Numero)
         IF Pulso = UP THEN Pulso = 0: IF Numero <= 3 THEN Numero = Numero - 1: GOTO HaberProp ELSE GOTO DetalleProp
HaberProp:
   Haber(Numero) = LTRIM$(RTRIM$(Haber(Numero)))
   IF Numero <= 0 THEN Numero = 1
   COLOR 8, 7: LOCATE 14 + Numero, 40: PRINT SPACE$(8)
   IF Numero = 3 THEN Haber(Numero) = STR$(INT((Comis * VAL(Alquiler$)) / 100))
   Rapida "Recibo Propietario │ Haber número" + STR$(Numero) + "."
      IntroNum "", 8000, Haber(Numero), 14 + Numero, 40
         IF Haber(Numero) = "" THEN Haber(Numero) = "0"
         Haber(Numero) = STRING$(8 - LEN(Haber(Numero)), " ") + Haber(Numero)
         COLOR 8, 7: LOCATE 14 + Numero, 40: PRINT Haber(Numero)
         IF Pulso = UP THEN Pulso = 0: GOTO DebeProp

   Saldo(Numero) = STR$(VAL(Saldo(Numero - 1)) + VAL(Debe(Numero)) - VAL(Haber(Numero)))
   Saldo(Numero) = STRING$(9 - LEN(Saldo(Numero)), " ") + Saldo(Numero)
   LOCATE 14 + Numero, 50: PRINT Saldo(Numero)
 
NEXT Numero

   Rapida "Recibo Propietario │ Escriba las notas para el recibo."
 
   FOR Numero = 1 TO 5
EscribirNotasProp:
      IF Numero <= 0 THEN Numero = 5: GOTO HaberProp
      Var$ = "00071507" + RIGHT$(STR$(14 + Numero), 2) + "63"
         Intro "", 15, Var$, Nota(Numero)
            COLOR 8, 7: LOCATE 14 + Numero, 63: PRINT Nota(Numero)
            IF Pulso = UP THEN Pulso = 0: Numero = Numero - 1: GOTO EscribirNotasProp
   NEXT Numero

   LOCATE 20, 1: PRINT "▌├────────────────────────┴──────────┴──────────┼──────────┤"
   LOCATE 21, 1: PRINT "▌│                      Total de dinero a pagar │"; Saldo(5); " │▐"
   LOCATE 22, 1: PRINT "▌└──────────────────────────────────────────────┴──────────┘▐";: COLOR 31, 0: PRINT "     < ε∩TεR >     "
   WHILE INKEY$ <> "": WEND
   SLEEP
   WHILE INKEY$ <> "": WEND
   LOCATE 22, 65: PRINT TAB(80);
   Rapida "Clear"

   Recuadro 2, 79, 5, 12, 8, 7, SI
   COLOR 8, 7
   LOCATE 5, 43: PRINT "┬"
   FOR Ren = 6 TO 11
      LOCATE Ren, 43: PRINT "│"
   NEXT Ren
   LOCATE 11, 2: PRINT "▌├────────────────────────┬──────────┬────┴─────┬──────────┬┬─────────────────┤▐"
 
   COLOR 0, 7
   LOCATE 6, 45:  PRINT "Aquí debera responder con la  fe_"
   LOCATE 7, 45:  PRINT "cha en la que el inquilino entre_"
   LOCATE 8, 45:  PRINT "gó el recibo correspondiente."
   LOCATE 9, 45:  PRINT "Pulse <ε∩TεR> si desea ingresarlo"
   LOCATE 10, 45: PRINT "a mano en el recibo ya impreso."
   LOCATE 11, 45: PRINT "Formato: Mes o Bimestre/Año."
 
   COLOR 4, 7
   LOCATE 6, 4:  PRINT "EdeSur/EdeNor      ∙"
   LOCATE 7, 4:  PRINT "MetroGas           ∙"
   LOCATE 8, 4:  PRINT "Telecom/Telefónica ∙"
   LOCATE 9, 4:  PRINT "Expensas           ∙"
   LOCATE 10, 4: PRINT "A. B. L.           ∙"
   LOCATE 11, 4: PRINT "Aguas Argentinas   ∙"

   FOR NumPag = 1 TO 6
      Pagos(NumPag) = ""
   NEXT NumPag

E1Prop:
      IntroFecha "|", Pagos(1), 6, 25
      F$ = Pagos(1)
      MM = VAL(LEFT$(F$, 2))
      AA = VAL(RIGHT$(F$, 2))
      IF MM > 12 THEN GOSUB MalaFProp
      IF (AA < 80 OR AA > 99) AND AA <> 0 THEN GOSUB MalaFProp: GOTO E1Prop
E2Prop:
      IntroFecha "|", Pagos(2), 7, 25
      F$ = Pagos(2)
      MM = VAL(LEFT$(F$, 2))
      AA = VAL(RIGHT$(F$, 2))
      IF MM > 12 THEN GOSUB MalaFProp
      IF (AA < 80 OR AA > 99) AND AA <> 0 THEN GOSUB MalaFProp: GOTO E2Prop
E3Prop:
      IntroFecha "|", Pagos(3), 8, 25
      F$ = Pagos(3)
      MM = VAL(LEFT$(F$, 2))
      AA = VAL(RIGHT$(F$, 2))
      IF MM > 12 THEN GOSUB MalaFProp
      IF (AA < 80 OR AA > 99) AND AA <> 0 THEN GOSUB MalaFProp: GOTO E3Prop
E4Prop:
      IntroFecha "|", Pagos(4), 9, 25
      F$ = Pagos(4)
      MM = VAL(LEFT$(F$, 2))
      AA = VAL(RIGHT$(F$, 2))
      IF MM > 12 THEN GOSUB MalaFProp
      IF (AA < 80 OR AA > 99) AND AA <> 0 THEN GOSUB MalaFProp: GOTO E4Prop
E5Prop:
      IntroFecha "|", Pagos(5), 10, 25
      F$ = Pagos(5)
      MM = VAL(LEFT$(F$, 2))
      AA = VAL(RIGHT$(F$, 2))
      IF MM > 12 THEN GOSUB MalaFProp
      IF (AA < 80 OR AA > 99) AND AA <> 0 THEN GOSUB MalaFProp: GOTO E5Prop
E6Prop:
      IntroFecha "|", Pagos(6), 11, 25
      F$ = Pagos(6)
      MM = VAL(LEFT$(F$, 2))
      AA = VAL(RIGHT$(F$, 2))
      IF MM > 12 THEN GOSUB MalaFProp
      IF (AA < 80 OR AA > 99) AND AA <> 0 THEN GOSUB MalaFProp: GOTO E6Prop


   WHILE INKEY$ <> "": WEND
   Recuadro 2, 79, 1, 3, 0, 7, SI
   LOCATE 2, 4: COLOR 20, 7: PRINT "  I ";: COLOR 8, 7: PRINT " Imprime          ";: COLOR 20: PRINT "  R ";: COLOR 8: PRINT " Reginresa Datos          ";: COLOR 20: PRINT "  ESC ";: COLOR 8: PRINT " Cancelar"
   
   DO
      Tec$ = UCASE$(INKEY$)
      SELECT CASE Tec$
         CASE "I"
            Fechas(1) = Fecha$
            Fechas(2) = FechaV$
            Fechas(3) = FechaP$
            ImprimeUnitProp Det(), Debe(), Haber(), Saldo(), Nota(), Fechas(), Alquiler$, Pagos()
            OPEN "comision.dat" FOR APPEND AS #1
               Cad$ = STRING$(77, " ")
               MID$(Cad$, 1) = Dato(APEPROP)
               MID$(Cad$, 20) = Dato(APEINQ)
               MID$(Cad$, 39) = Dato(37)
               MA$ = FechaEscrita(Fecha$, NO)
               Anio$ = RIGHT$(MA$, 4)
               MID$(MA$, INSTR(MA$, "1") - 4) = "        "
               MID$(MA$, INSTR(MA$, " ")) = "/"
               MID$(MA$, INSTR(MA$, "/") + 1) = Anio$
               MID$(Cad$, 50) = MA$
               MID$(Cad$, 70) = Haber(3)
               WRITE #1, Cad$
            CLOSE
            GOTO EndPrintProp
         CASE "R": Fecha$ = "-": GOSUB ParteDeAbajoProp: GOSUB ParteDeArribaProp: EXIT SUB
         CASE CHR$(27): GOTO EndPrintProp
      END SELECT
   LOOP

EndPrintProp:
   MenuP
   GOSUB ParteDeAbajoProp
   GOSUB ParteDeArribaProp
   Accion "Clear"
   Rapida "Clear"
   Estrellas
   CLRALT
   EXIT SUB

ParteDeAbajoProp:
   COLOR 15, 0
   LOCATE 20, 1
   PRINT "───────────────";
   COLOR 7: PRINT "───────────────";: COLOR 8
   PRINT "──────────────────";: COLOR 7: PRINT "─────────────────";: COLOR 15
   PRINT "───────────────"
   FOR i = 21 TO 23: LOCATE i, 1: PRINT STRING$(80, "░"): NEXT i
   LOCATE 24, 1: PRINT TAB(80); " ";
   OPEN "ADL.CFG" FOR RANDOM AS #1
      GET #1, 1, Eslogan$
   CLOSE #1
   COLOR 0, 7
   Eslogan$ = "   " + Eslogan$ + "   "
   LOCATE 22, 41 - INT(LEN(Eslogan$) / 2): PRINT Eslogan$
RETURN

ParteDeArribaProp:
   COLOR 15, 0
   FOR i = 1 TO 3: LOCATE i, 1: PRINT STRING$(80, "░"): NEXT i
   COLOR 8, 7: LOCATE 2, 29: PRINT "   ÆLQUI∩DεX DεLUXε   "
   LOCATE 4: COLOR 15, 0
   PRINT "───────────────";
   COLOR 7: PRINT "───────────────";: COLOR 8
   PRINT "──────────────────";: COLOR 7: PRINT "─────────────────";: COLOR 15
   PRINT "───────────────"
RETURN

MalaFProp:
      COLOR 0, 7
      LOCATE 6, 45:  PRINT "                                 "
      LOCATE 7, 45:  PRINT "                                 "
      LOCATE 8, 45:  PRINT "La Fecha ingresada es inválida.  "
      LOCATE 9, 45:  PRINT "Pulse <ε∩TεR> para reingresarlo. "
      LOCATE 10, 45: PRINT "                                 "
      LOCATE 11, 45: PRINT "                                 "
   
      SOUND 200, 2
      SLEEP
      WHILE INKEY$ <> "": WEND

      LOCATE 6, 45:  PRINT "Aquí debera responder con la  fe_"
      LOCATE 7, 45:  PRINT "cha en la que el inquilino entre_"
      LOCATE 8, 45:  PRINT "gó el recibo correspondiente."
      LOCATE 9, 45:  PRINT "Pulse <ε∩TεR> si desea ingresarlo"
      LOCATE 10, 45: PRINT "a mano en el recibo ya impreso."
      LOCATE 11, 45: PRINT "Formato: Mes o Bimestre/Año."
      WHILE INKEY$ <> "": WEND

RETURN

END SUB