DECLARE FUNCTION CheckFLis% (F$, Modo%)
DECLARE FUNCTION EntreHasta% (Entre$, Hasta$, fecha$)
DECLARE SUB IntroFecha (TEXTO$, Var$, Row%, Col%)
DECLARE SUB Barra (Ren$(), MinRen%, MaxRen%, StartCol%, EndCol%, Extra$())
DECLARE SUB Estrellas ()
DECLARE SUB Recuadro (Col1%, Col2%, Row1%, Row2%, Letra%, Fondo%, Modo%)
DECLARE SUB CLRALT ()
DECLARE SUB Accion (Ac$)
DECLARE SUB Intro (TEXTO$, Tam%, Col$, Var$)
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
   DIM SHARED Saldo(5) AS STRING, Nota(5) AS STRING, Fechas(3) AS STRING, Pagos(6) AS STRING
   DIM Entrega(6) AS STRING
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

CONST APEPROP = 1, NOMPROP = 2, DIRPROP = 3, TELPROP = 4, CODPROP = 5, Comision = 6, LOCPROP = 7, CARPETA = 8
CONST APEINQ = 9, NOMINQ = 10, DIRINQ = 11, TELINQ = 12, CODINQ = 13, LOCINQ = 14, DIRTRABINQ = 15, TELTRABINQ = 16, HORTRABINQ = 17
CONST APEGAR1 = 18, NOMGAR1 = 19, DIRGAR1 = 20, TELGAR1 = 21, CODGAR1 = 22, LOCGAR1 = 23, DIRPROPGAR1 = 24, LOCPROPGAR1 = 25
CONST APEGAR2 = 26, NOMGAR2 = 27, DIRGAR2 = 28, TELGAR2 = 29, CODGAR2 = 30, LOCGAR2 = 31, DIRPROPGAR2 = 32, LOCPROPGAR2 = 33
CONST INICIO = 34, FIN = 35, CANTIDAD = 36, DOLPES = 37


FUNCTION CheckFLis (F$, Modo)
SA = LISTADOS
CheckFLis = SI

IF Modo = NO THEN
   MM = VAL(LEFT$(F$, 2))
   AA = VAL(RIGHT$(F$, 2))
   IF MM > 12 THEN CheckFLis = NO
   IF AA < 80 OR AA > 99 THEN CheckFLis = NO
   IF MM = 0 OR AA = 0 THEN CheckFLis = NO
ELSE
   DD = VAL(LEFT$(F$, 2))
   MM = VAL(MID$(F$, 3, 4))
   AA = VAL(RIGHT$(F$, 2))
   IF DD > 31 THEN CheckFLis = NO
   IF MM > 12 THEN CheckFLis = NO
   IF AA < 80 OR AA > 99 THEN CheckFLis = NO
   IF MM = 0 OR AA = 0 OR DD = 0 THEN CheckFLis = NO
END IF
END FUNCTION

FUNCTION EntreHasta (Entre$, Hasta$, fecha$)
SA = LISTADOS
DD = VAL(LEFT$(Entre$, 2))
MM = VAL(MID$(Entre$, 4, 5))
AA = VAL(MID$(Entre$, 8))
GOSUB CalcularEA
F1 = F

DD = VAL(LEFT$(Hasta$, 2))
MM = VAL(MID$(Hasta$, 4, 5))
AA = VAL(MID$(Hasta$, 8))
GOSUB CalcularEA
F2 = F

DD = VAL(LEFT$(fecha$, 2))
MM = VAL(MID$(fecha$, 4, 5))
AA = VAL(MID$(fecha$, 8))
GOSUB CalcularEA
F3 = F

IF F3 > F1 AND F3 < F2 THEN EntreHasta = SI
EXIT FUNCTION

CalcularEA:
   IF MM < 3 THEN GOTO CalcEA2
      F = 365 * (AA) + DD + 31 * (MM - 1) - INT(.4 * MM + 2.3) + INT(AA / 4) - INT(.75 * (INT(AA / 100) + 1))
   RETURN
CalcEA2:
      F = 365 * (AA) + DD + 31 * (MM - 1) + INT((AA - 1) / 4) - INT(.75 * (INT(((AA - 1) / 100) + 1)))
   RETURN

END FUNCTION

SUB ListadoComisiones
SA = LISTADOS

COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas
Accion "Listando Comisiones"

OPEN "Comision.dat" FOR INPUT AS #1
   WHILE NOT EOF(1)
      INPUT #1,Todo$
      Array = Array + 1
   WEND
CLOSE

IF Array = 0 THEN
   Estrellas
   Recuadro 31, 51, 10, 14, 8, 7, SI
   COLOR 15, 7
   LOCATE 12, 33: PRINT "NO FUE ENCONTRADO"
   SLEEP 3
   GOTO FinLisCom
END IF

DIM Reng(Array) AS STRING
DIM Extras(Array, 1 TO 6)  AS STRING

OPEN "Comision.dat" FOR INPUT AS #1
   WHILE NOT EOF(1)
      Pasada = Pasada + 1
      Extras(Pasada, 1) = "VEN"
      Extras(Pasada, 2) = "VEN"
      Extras(Pasada, 3) = DirP$
      Extras(Pasada, 4) = TelP$
      Extras(Pasada, 5) = DirI$
      Extras(Pasada, 6) = TelI$
      INPUT #1,Reng(Pasada)
   WEND
   GOTO LisCom
CLOSE

FinLisCom:
   Accion "Clear"
   Rapida "Clear"
   Estrellas
   CLRALT
   CLOSE
   ERASE Reng
   ERASE Extras
   EXIT SUB

LisCom:
   Estrellas
   Rapida "<ESC> Regresar,  Desplazar, <ENTER> Ver detalles"
   LOCATE 6, 1: COLOR 15, 0
   PRINT "───────────────";
   COLOR 7: PRINT "───────────────";: COLOR 8
   PRINT "──────────────────";: COLOR 7: PRINT "─────────────────";: COLOR 15
   PRINT "───────────────"
   LOCATE 5, 1: PRINT " Propietario        Inquilino          Moneda     Mes/Año             Comision"
'                      12345678901234567890123456789012345678901234567890123456789012345678901234567890
   Barra Reng(), 7, 19, 1, 80, Extras()
   GOTO FinLisCom
END SUB

SUB ListadoGarantes
SA = LISTADOS

COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas
Accion "Listando Garantes"
Rapida "Listado Garantes │ Ingrese los datos solicitados."
Recuadro 16, 64, 8, 15, 8, 7, EXPLODE
COLOR 0, 7: LOCATE 8, 30:  COLOR 4, 7: PRINT " Dato del Contrato ";: COLOR 0, 7
WHILE INKEY$ <> "": WEND

COLOR 8, 7
LOCATE 9, 18: PRINT "Ingrese todo, o sólo una parte  del Apellido,"
LOCATE 10, 18: PRINT "Nombre, o  Dirección  del  garante  que desea"
LOCATE 11, 18: PRINT "buscar. ENTER para todos."
Intro "█", 25, "000712001327", SeBusca$
Estrellas

OPEN "Contrato.dat" FOR INPUT AS #1
   WHILE NOT EOF(1)
      INPUT #1,Dato(1), Dato(2), Dato(3), Dato(4), Dato(5), Dato(6), Dato(7), Dato(8), Dato(9), Dato(10), Dato(11), Dato(12), Dato(13), Dato(14), Dato(15), Dato(16), Dato(17), Dato(18), Dato(19), Dato(20), Dato(21), Dato(22), Dato(23), Dato(24), Dato(25), Dato(26), Dato(27), Dato(28), Dato(29), Dato(30), Dato(31), Dato(32), Dato(33), Dato(34), Dato(35), Dato(36), Dato(37)
         IF INSTR(UCASE$(Dato(APEGAR1)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(NOMGAR1)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(DIRGAR1)), UCASE$(SeBusca$)) <> 0 THEN Array = Array + 1
         IF INSTR(UCASE$(Dato(APEGAR2)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(NOMGAR2)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(DIRGAR2)), UCASE$(SeBusca$)) <> 0 THEN Array = Array + 1
   WEND
CLOSE

DIM Reng(Array) AS STRING
DIM Extras(Array, 1 TO 6) AS STRING

OPEN "Contrato.Dat" FOR INPUT AS #1
   WHILE NOT EOF(1)
      INPUT #1,Dato(1), Dato(2), Dato(3), Dato(4), Dato(5), Dato(6), Dato(7), Dato(8), Dato(9), Dato(10), Dato(11), Dato(12), Dato(13), Dato(14), Dato(15), Dato(16), Dato(17), Dato(18), Dato(19), Dato(20), Dato(21), Dato(22), Dato(23), Dato(24), Dato(25), Dato(26), Dato(27), Dato(28), Dato(29), Dato(30), Dato(31), Dato(32), Dato(33), Dato(34), Dato(35), Dato(36), Dato(37)
      IF INSTR(UCASE$(Dato(APEGAR1)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(NOMGAR1)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(DIRGAR1)), UCASE$(SeBusca$)) <> 0 THEN
         Pasada = Pasada + 1
         Extras(Pasada, 1) = "GARA"
         Extras(Pasada, 2) = Dato(DIRPROPGAR1)
         Extras(Pasada, 3) = Dato(DIRPROPGAR1)
         Extras(Pasada, 4) = Dato(CODGAR1)
         Extras(Pasada, 5) = Dato(LOCGAR1)
         Extras(Pasada, 6) = Dato(CARPETA)
       
         Reng(Pasada) = STRING$(77, " ")
         Nombres$ = Dato(APEGAR1) + ", " + Dato(NOMGAR1)
         Direccion$ = Dato(DIRGAR1)
         Telefono$ = Dato(TELGAR1)
       
         MID$(Reng(Pasada), 1) = Nombres$
         MID$(Reng(Pasada), 44) = Direccion$
         MID$(Reng(Pasada), 70) = Telefono$
         Encontrado = SI
      END IF
      IF INSTR(UCASE$(Dato(APEGAR2)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(NOMGAR2)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(DIRGAR2)), UCASE$(SeBusca$)) <> 0 THEN
         Pasada = Pasada + 1
         Extras(Pasada, 1) = "GARA"
         Extras(Pasada, 2) = Dato(DIRPROPGAR2)
         Extras(Pasada, 3) = Dato(LOCPROPGAR2)
         Extras(Pasada, 4) = Dato(CODGAR2)
         Extras(Pasada, 5) = Dato(LOCGAR2)
         Extras(Pasada, 6) = Dato(CARPETA)
      
         Reng(Pasada) = STRING$(77, " ")
         Nombres$ = Dato(APEGAR2) + ", " + Dato(NOMGAR2)
         Direccion$ = Dato(DIRGAR2)
         Telefono$ = Dato(TELGAR2)
      
         MID$(Reng(Pasada), 1) = Nombres$
         MID$(Reng(Pasada), 44) = Direccion$
         MID$(Reng(Pasada), 70) = Telefono$
         Encontrado = SI
      END IF
   WEND

IF Encontrado = SI THEN GOTO LisGar

Estrellas
Recuadro 31, 51, 10, 14, 8, 7, SI
COLOR 15, 7
LOCATE 12, 33: PRINT "NO FUE ENCONTRADO"
SLEEP 3

FinLisGar:
   Accion "Clear"
   Rapida "Clear"
   Estrellas
   CLRALT
   CLOSE
   ERASE Reng
   ERASE Extras
   EXIT SUB

LisGar:
   Rapida "<ESC> Regresar,  Desplazar, <ENTER> Ver detalles"
   LOCATE 6, 1: COLOR 15, 0
   PRINT "───────────────";
   COLOR 7: PRINT "───────────────";: COLOR 8
   PRINT "──────────────────";: COLOR 7: PRINT "─────────────────";: COLOR 15
   PRINT "───────────────"
   LOCATE 5, 1: PRINT " Apellido y Nombres                         Dirección                 Teléfono"
  
   Barra Reng(), 7, 19, 1, 80, Extras()
   GOTO FinLisGar

END SUB

SUB ListadoInquilinos
SA = LISTADOS

COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas
Accion "Listando Inquilinos"
Rapida "Listado Inquilinos │ Ingrese los datos solicitados."
Recuadro 16, 64, 8, 15, 8, 7, EXPLODE
COLOR 0, 7: LOCATE 8, 30:  COLOR 4, 7: PRINT " Dato del Contrato ";: COLOR 0, 7
WHILE INKEY$ <> "": WEND

COLOR 8, 7
LOCATE 9, 18: PRINT "Ingrese todo, o sólo una parte  del Apellido,"
LOCATE 10, 18: PRINT "Nombre, o  Dirección  de inquilino  que desea"
LOCATE 11, 18: PRINT "buscar. ENTER para todos."
Intro "█", 25, "000712001327", SeBusca$
Estrellas

OPEN "Contrato.dat" FOR INPUT AS #1
   WHILE NOT EOF(1)
      INPUT #1,Dato(1), Dato(2), Dato(3), Dato(4), Dato(5), Dato(6), Dato(7), Dato(8), Dato(9), Dato(10), Dato(11), Dato(12), Dato(13), Dato(14), Dato(15), Dato(16), Dato(17), Dato(18), Dato(19), Dato(20), Dato(21), Dato(22), Dato(23), Dato(24), Dato(25), Dato(26), Dato(27), Dato(28), Dato(29), Dato(30), Dato(31), Dato(32), Dato(33), Dato(34), Dato(35), Dato(36), Dato(37)
      IF INSTR(UCASE$(Dato(APEINQ)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(NOMINQ)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(DIRINQ)), UCASE$(SeBusca$)) <> 0 THEN Array = Array + 1
   WEND
CLOSE

DIM Reng(Array) AS STRING
DIM Extras(Array, 1 TO 6) AS STRING

OPEN "Contrato.Dat" FOR INPUT AS #1
   WHILE NOT EOF(1)
      INPUT #1,Dato(1), Dato(2), Dato(3), Dato(4), Dato(5), Dato(6), Dato(7), Dato(8), Dato(9), Dato(10), Dato(11), Dato(12), Dato(13), Dato(14), Dato(15), Dato(16), Dato(17), Dato(18), Dato(19), Dato(20), Dato(21), Dato(22), Dato(23), Dato(24), Dato(25), Dato(26), Dato(27), Dato(28), Dato(29), Dato(30), Dato(31), Dato(32), Dato(33), Dato(34), Dato(35), Dato(36), Dato(37)
      IF INSTR(UCASE$(Dato(APEINQ)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(NOMINQ)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(DIRINQ)), UCASE$(SeBusca$)) <> 0 THEN
         Pasada = Pasada + 1
         Extras(Pasada, 1) = Dato(HORTRABINQ)
         Extras(Pasada, 2) = Dato(DIRTRABINQ)
         Extras(Pasada, 3) = Dato(TELTRABINQ)
         Extras(Pasada, 4) = Dato(CODINQ)
         Extras(Pasada, 5) = Dato(LOCINQ)
         Extras(Pasada, 6) = Dato(CARPETA)
        
         Reng(Pasada) = STRING$(77, " ")
         Nombres$ = Dato(APEINQ) + ", " + Dato(NOMINQ)
         Direccion$ = Dato(DIRINQ)
         Telefono$ = Dato(TELINQ)
        
         MID$(Reng(Pasada), 1) = Nombres$
         MID$(Reng(Pasada), 44) = Direccion$
         MID$(Reng(Pasada), 70) = Telefono$
         Encontrado = SI
      END IF
   WEND

IF Encontrado = SI THEN GOTO LisInq

Estrellas
Recuadro 31, 51, 10, 14, 8, 7, SI
COLOR 15, 7
LOCATE 12, 33: PRINT "NO FUE ENCONTRADO"
SLEEP 3

FinLisInq:
   Accion "Clear"
   Rapida "Clear"
   Estrellas
   CLRALT
   CLOSE
   ERASE Reng
   ERASE Extras
   EXIT SUB

LisInq:
   Rapida "<ESC> Regresar,  Desplazar, <ENTER> Ver detalles"
   LOCATE 6, 1: COLOR 15, 0
   PRINT "───────────────";
   COLOR 7: PRINT "───────────────";: COLOR 8
   PRINT "──────────────────";: COLOR 7: PRINT "─────────────────";: COLOR 15
   PRINT "───────────────"
   LOCATE 5, 1: PRINT " Apellido y Nombres                         Dirección                 Teléfono"

   Barra Reng(), 7, 19, 1, 80, Extras()
   GOTO FinLisInq
END SUB

DEFSNG S-Z
SUB ListadoPropietarios
SA = LISTADOS

COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas
Accion "Listando Propietarios"
Rapida "Listado Propietarios │ Ingrese los datos solicitados."
Recuadro 16, 64, 8, 15, 8, 7, EXPLODE
COLOR 0, 7: LOCATE 8, 30:  COLOR 4, 7: PRINT " Dato del Contrato ";: COLOR 0, 7
WHILE INKEY$ <> "": WEND

COLOR 8, 7
LOCATE 9, 18: PRINT "Ingrese todo, o sólo una parte  del Apellido,"
LOCATE 10, 18: PRINT "Nombre, o Dirección  de propietario que desea"
LOCATE 11, 18: PRINT "buscar. ENTER para todos."
Intro "█", 25, "000712001327", SeBusca$
Estrellas

OPEN "Contrato.dat" FOR INPUT AS #1
   WHILE NOT EOF(1)
      INPUT #1,Dato(1), Dato(2), Dato(3), Dato(4), Dato(5), Dato(6), Dato(7), Dato(8), Dato(9), Dato(10), Dato(11), Dato(12), Dato(13), Dato(14), Dato(15), Dato(16), Dato(17), Dato(18), Dato(19), Dato(20), Dato(21), Dato(22), Dato(23), Dato(24), Dato(25), Dato(26), Dato(27), Dato(28), Dato(29), Dato(30), Dato(31), Dato(32), Dato(33), Dato(34), Dato(35), Dato(36), Dato(37)
      IF INSTR(UCASE$(Dato(APEPROP)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(NOMPROP)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(DIRPROP)), UCASE$(SeBusca$)) <> 0 THEN Array = Array + 1
   WEND
CLOSE

DIM Reng(Array) AS STRING
DIM Extras(Array, 1 TO 6) AS STRING

OPEN "Contrato.Dat" FOR INPUT AS #1
   WHILE NOT EOF(1)
      INPUT #1,Dato(1), Dato(2), Dato(3), Dato(4), Dato(5), Dato(6), Dato(7), Dato(8), Dato(9), Dato(10), Dato(11), Dato(12), Dato(13), Dato(14), Dato(15), Dato(16), Dato(17), Dato(18), Dato(19), Dato(20), Dato(21), Dato(22), Dato(23), Dato(24), Dato(25), Dato(26), Dato(27), Dato(28), Dato(29), Dato(30), Dato(31), Dato(32), Dato(33), Dato(34), Dato(35), Dato(36), Dato(37)
      IF INSTR(UCASE$(Dato(APEPROP)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(NOMPROP)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(DIRPROP)), UCASE$(SeBusca$)) <> 0 THEN
         Pasada = Pasada + 1
         Extras(Pasada, 1) = "PROP"
         Extras(Pasada, 2) = "PROP"
         Extras(Pasada, 3) = "PROP"
         Extras(Pasada, 4) = Dato(CODPROP)
         Extras(Pasada, 5) = Dato(LOCPROP)
         Extras(Pasada, 6) = Dato(CARPETA)
       
         Reng(Pasada) = STRING$(77, " ")
         Nombres$ = Dato(APEPROP) + ", " + Dato(NOMPROP)
         Direccion$ = Dato(DIRPROP)
         Telefono$ = Dato(TELPROP)
       
         MID$(Reng(Pasada), 1) = Nombres$
         MID$(Reng(Pasada), 44) = Direccion$
         MID$(Reng(Pasada), 70) = Telefono$
         Encontrado = SI
      END IF
   WEND

IF Encontrado = SI THEN GOTO LisProp

Estrellas
Recuadro 31, 51, 10, 14, 8, 7, SI
COLOR 15, 7
LOCATE 12, 33: PRINT "NO FUE ENCONTRADO"
SLEEP 3

FinLisProp:
   Accion "Clear"
   Rapida "Clear"
   Estrellas
   CLRALT
   CLOSE
   ERASE Reng
   ERASE Extras
   EXIT SUB

LisProp:
   Rapida "<ESC> Regresar,  Desplazar, <ENTER> Ver detalles"
   LOCATE 6, 1: COLOR 15, 0
   PRINT "───────────────";
   COLOR 7: PRINT "───────────────";: COLOR 8
   PRINT "──────────────────";: COLOR 7: PRINT "─────────────────";: COLOR 15
   PRINT "───────────────"
   LOCATE 5, 1: PRINT " Apellido y Nombres                         Dirección                 Teléfono"
  
   Barra Reng(), 7, 19, 1, 80, Extras()
   GOTO FinLisProp

END SUB

DEFINT S-Z
SUB ListadoVence
SA = LISTADOS
COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas
Accion "List. Ven. de Contratos"
Recuadro 16, 64, 8, 13, 8, 7, EXPLODE
COLOR 0, 7: LOCATE 8, 33:  COLOR 4, 7: PRINT " Entre/Hasta ";: COLOR 0, 7
WHILE INKEY$ <> "": WEND

Entre:
      DO
         Rapida "Listado Vencimiento de Contratos │ Ingrese la primer fecha. Día/Mes/Año."
         IntroFecha "Venvimientos entre la fecha ∙ ", Entre$, 10, 22
            IF NOT CheckFLis(Entre$, NO) AND Pulso <> UP AND Pulso <> DN THEN GOSUB MalaFecha
               COLOR 8, 7: LOCATE 10, 52: PRINT Entre$
      LOOP UNTIL CheckFLis(Entre$, NO)

Hasta:
      DO
         Rapida "Listado Vencimiento de Contratos │ Ingrese la segunda fecha. Día/Mes/Año."
         IntroFecha "Hasta la fecha              ∙ ", Hasta$, 11, 22
            IF NOT CheckFLis(Hasta$, NO) AND Pulso <> UP AND Pulso <> DN THEN GOSUB MalaFecha
               COLOR 8, 7: LOCATE 11, 52: PRINT Hasta$
               IF Pulso = UP THEN Pulso = 0: GOTO Entre
      LOOP UNTIL CheckFLis(Hasta$, NO)

OPEN "Contrato.dat" FOR INPUT AS #1
   WHILE NOT EOF(1)
      INPUT #1,Dato(1), Dato(2), Dato(3), Dato(4), Dato(5), Dato(6), Dato(7), Dato(8), Dato(9), Dato(10), Dato(11), Dato(12), Dato(13), Dato(14), Dato(15), Dato(16), Dato(17), Dato(18), Dato(19), Dato(20), Dato(21), Dato(22), Dato(23), Dato(24), Dato(25), Dato(26), Dato(27), Dato(28), Dato(29), Dato(30), Dato(31), Dato(32), Dato(33), Dato(34), Dato(35), Dato(36), Dato(37)
      IF EntreHasta(Entre$, Hasta$, Dato(FIN)) THEN Array = Array + 1
   WEND
CLOSE

DIM Reng(Array) AS STRING
DIM Extras(Array, 1 TO 6) AS STRING

OPEN "Contrato.Dat" FOR INPUT AS #1
   WHILE NOT EOF(1)
      INPUT #1,Dato(1), Dato(2), Dato(3), Dato(4), Dato(5), Dato(6), Dato(7), Dato(8), Dato(9), Dato(10), Dato(11), Dato(12), Dato(13), Dato(14), Dato(15), Dato(16), Dato(17), Dato(18), Dato(19), Dato(20), Dato(21), Dato(22), Dato(23), Dato(24), Dato(25), Dato(26), Dato(27), Dato(28), Dato(29), Dato(30), Dato(31), Dato(32), Dato(33), Dato(34), Dato(35), Dato(36), Dato(37)
      IF EntreHasta(Entre$, Hasta$, Dato(FIN)) THEN
         Pasada = Pasada + 1
         Extras(Pasada, 1) = "VEN"
         Extras(Pasada, 2) = "VEN"
         Extras(Pasada, 3) = Dato(DIRPROP)
         Extras(Pasada, 4) = Dato(TELPROP)
         Extras(Pasada, 5) = Dato(DIRINQ)
         Extras(Pasada, 6) = Dato(TELINQ)
     
         Reng(Pasada) = STRING$(77, " ")
         ApellidoP$ = Dato(APEPROP)
         ApellidoI$ = Dato(APEINQ)
         Vencimiento$ = Dato(FIN)
     
         MID$(Reng(Pasada), 1) = ApellidoP$
         MID$(Reng(Pasada), 37) = ApellidoI$
         MID$(Reng(Pasada), 70) = Vencimiento$
         Encontrado = SI
      END IF
   WEND

IF Encontrado = SI THEN GOTO LisVen

Estrellas
Recuadro 31, 51, 10, 14, 8, 7, SI
COLOR 15, 7
LOCATE 12, 33: PRINT "NO FUE ENCONTRADO"
SLEEP 3

FinLisVen:
   Accion "Clear"
   Rapida "Clear"
   Estrellas
   CLRALT
   CLOSE
   ERASE Reng
   ERASE Extras
   EXIT SUB

LisVen:
   Estrellas
   Rapida "<ESC> Regresar,  Desplazar, <ENTER> Ver detalles"
   LOCATE 6, 1: COLOR 15, 0
   PRINT "───────────────";
   COLOR 7: PRINT "───────────────";: COLOR 8
   PRINT "──────────────────";: COLOR 7: PRINT "─────────────────";: COLOR 15
   PRINT "───────────────"
   LOCATE 5, 1: PRINT " Apellido Propietario             Apellido Inquilino               Vencimiento"

   Barra Reng(), 7, 19, 1, 80, Extras()
   GOTO FinLisVen

MalaFecha:
   Recuadro 23, 56, 16, 18, 8, 7, SI
   COLOR 20, 7
   LOCATE 17, 25: PRINT "La fecha ingresada es inválida"
   SOUND 200, 2
   SLEEP 2
   WHILE INKEY$ <> "": WEND
   Recuadro 23, 65, 16, 18, 0, 0, SI
   RETURN
END SUB