DECLARE SUB Porcent (Palabra$, PorcA%, PorcT%)
DECLARE SUB CLRALT ()
DECLARE SUB Estrellas ()
DECLARE SUB Recuadro (Col1%, Col2%, Row1%, Row2%, Letra%, Fondo%, Modo%)
DECLARE SUB Accion (Ac$)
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

CONST CONTRATOS = 1, RECIBOS = 2, LISTADOS = 3, OPCION = 4, BACKUPS = 5, Salir = 6, AYUDA = 7
CONST SI = -1, NO = 0, EXPLODE = 3
CONST UP = 1, DN = 2, ESC = 3
CONST LPT = 1, TXT = 2
CONST PRINC = 0

CONST APEPROP = 1, NOMPROP = 2, DIRPROP = 3, TELPROP = 4, CODPROP = 5, COMISION = 6, LOCPROP = 7, CARPETA = 8
CONST APEINQ = 9, NOMINQ = 10, DIRINQ = 11, TELINQ = 12, CODINQ = 13, LOCINQ = 14, DIRTRABINQ = 15, TELTRABINQ = 16, HORTRABINQ = 17
CONST APEGAR1 = 18, NOMGAR1 = 19, DIRGAR1 = 20, TELGAR1 = 21, CODGAR1 = 22, LOCGAR1 = 23, DIRPROPGAR1 = 24, LOCPROPGAR1 = 25
CONST APEGAR2 = 26, NOMGAR2 = 27, DIRGAR2 = 28, TELGAR2 = 29, CODGAR2 = 30, LOCGAR2 = 31, DIRPROPGAR2 = 32, LOCPROPGAR2 = 33
CONST INICIO = 34, Fin = 35, CANTIDAD = 36, DOLPES = 37


SUB BackupBajar
DIM Disco AS LONG

COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas
Accion "Bajando a diskette"
Rapida "Bajar a Diskette │ Ingrese la unidad de disco."
Recuadro 32, 47, 9, 14, 8, 7, SI
COLOR 0, 7: LOCATE 9, 36:  COLOR 4, 7: PRINT " Backup ";: COLOR 0, 7

Op = 1
DO
   Tec$ = INKEY$
   SELECT CASE Tec$
      CASE CHR$(0) + CHR$(80): Op = Op + 1
      CASE CHR$(0) + CHR$(72): Op = Op + 1
      CASE CHR$(27): GOSUB FinBackup
      CASE CHR$(13): EXIT DO
   END SELECT

   IF Op = 0 THEN Op = 2
   IF Op = 3 THEN Op = 1

   IF Op = 1 THEN COLOR 15, 1 ELSE COLOR 8, 7
      LOCATE 11, 38: PRINT " A: "
   IF Op = 2 THEN COLOR 15, 1 ELSE COLOR 8, 7
      LOCATE 12, 38: PRINT " B: "
LOOP
IF Op = 1 THEN
   Unidad$ = "A:": Baja$ = "360": Alta$ = "1.2"
ELSE
   Unidad$ = "B:": Baja$ = "720 ": Alta$ = "1.44"
END IF

Rapida "Bajar a Diskette │ Ingrese el tamaño del diskette."
Recuadro 32, 47, 9, 14, 8, 7, SI
COLOR 0, 7: LOCATE 9, 36: COLOR 4, 7: PRINT " Backup ";: COLOR 0, 7
Op = 1
DO
   Tec$ = INKEY$
   SELECT CASE Tec$
      CASE CHR$(0) + CHR$(80): Op = Op + 1
      CASE CHR$(0) + CHR$(72): Op = Op + 1
      CASE CHR$(27): GOSUB FinBackup
      CASE CHR$(13): EXIT DO
   END SELECT

   IF Op = 0 THEN Op = 2
   IF Op = 3 THEN Op = 1

   IF Op = 1 THEN COLOR 15, 1 ELSE COLOR 8, 7
      LOCATE 11, 37: PRINT " "; Baja$; " "
   IF Op = 2 THEN COLOR 15, 1 ELSE COLOR 8, 7
      LOCATE 12, 37: PRINT " "; Alta$; " "
LOOP

IF Unidad$ = "A:" AND Op = 1 THEN Disco = 360000
IF Unidad$ = "A:" AND Op = 2 THEN Disco = 1200000
IF Unidad$ = "B:" AND Op = 1 THEN Disco = 710000
IF Unidad$ = "B:" AND Op = 2 THEN Disco = 1430000

Estrellas
Rapida "Bajar a Diskette │ Ingrese el primer disco para hacer el backup"
LOCATE , , 0

OPEN "contrato.dat" FOR INPUT AS #1
   MaxVol = FIX((LOF(1) / Disco)) + 1
CLOSE

BytesLeidos& = 1
DIM Buf(0) AS STRING * 1000
OPEN "contrato.dat" FOR BINARY AS #1

FOR Num = 1 TO MaxVol
   SOUND 10000, 1: SOUND 5000, 1
   LeyoDisco& = 1
   UltimoB = NO
   Recuadro 10, 70, 9, 13, 8, 7, SI
   COLOR 8, 7: LOCATE 11, 18: PRINT "Inserte el disco #"; RIGHT$(STR$(Num), 1); " en "; Unidad$; " y presione ENTER"
   SLEEP
   Estrellas
   GOSUB Cuadrito
   OPEN Unidad$ + "MaxVol.adl" FOR OUTPUT AS #3
      WRITE #3, MaxVol, LOF(1), Num
   CLOSE #3
   IF Num = MaxVol THEN TotUlt& = (LOF(1) - BytesLeidos&)

   OPEN Unidad$ + "adl" + LTRIM$(RTRIM$(STR$(Num))) + ".bck" FOR OUTPUT AS #2
   CLOSE #2
  
   OPEN Unidad$ + "adl" + LTRIM$(RTRIM$(STR$(Num))) + ".bck" FOR BINARY AS #2
      WHILE NOT BytesLeidos& >= LOF(1) AND NOT LeyoDisco& + 1000 > Disco
         IF BytesLeidos& + 1000 > LOF(1) THEN
            Resto = LOF(1) - BytesLeidos&
            UltimoB = SI
            DIM UltimoBuf AS STRING
            UltimoBuf = STRING$(Resto + 1, " ")
         END IF
        
         IF Num = MaxVol THEN PorcA = LeyoDisco& * 100 / TotUlt& ELSE PorcA = LeyoDisco& * 100 / Disco
         PorcT = BytesLeidos& * 100 / LOF(1)
         Porcent "Bajando a", PorcA, PorcT
         Tec$ = INKEY$
         IF Tec$ = CHR$(27) THEN GOSUB SalirBB

         IF UltimoB = NO THEN
            GET #1, BytesLeidos&, Buf(0)
            PUT #2, LeyoDisco&, Buf(0)
            BytesLeidos& = BytesLeidos& + 1000
            LeyoDisco& = LeyoDisco& + 1000
         ELSE
            GET #1, BytesLeidos&, UltimoBuf
            PUT #2, LeyoDisco&, UltimoBuf
            BytesLeidos& = BytesLeidos& + Resto
            LeyoDisco& = LeyoDisco& + Resto
         END IF
      WEND
   CLOSE #2
NEXT Num

SOUND 10000, 1: SOUND 5000, 1
Recuadro 14, 67, 7, 17, 8, 7, SI
Recuadro 14, 67, 7, 9, 8, 7, SI
COLOR 8, 7
LOCATE 9, 14: PRINT "├"
LOCATE 9, 67: PRINT "┤"
LOCATE 8, 18:  PRINT "        Bajando Información a disquette        "
COLOR 15, 7
LOCATE 13, 31: PRINT "Procseso Terminado"
SLEEP 2

FinBackup:
   ERASE Buf
   CLOSE
   WHILE INKEY$ <> "": WEND
   Rapida "Clear"
   Accion "Clear"
   CLRALT
   Estrellas
   LOCATE , , 0
   EXIT SUB

Cuadrito:
Recuadro 14, 67, 7, 17, 8, 7, SI
Recuadro 14, 67, 7, 9, 8, 7, SI
COLOR 8, 7
LOCATE 9, 14: PRINT "├"
LOCATE 9, 67: PRINT "┤"

LOCATE 8, 18:  PRINT "        Bajando Información a disquette        "
LOCATE 10, 15: PRINT " Porcentaje Total:                             "
COLOR 1, 7
LOCATE 11, 16: PRINT "▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓"
LOCATE 12, 16: PRINT "▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓"
COLOR 8, 7
LOCATE 14, 15: PRINT " Porcentaje del disquette actual:              "
COLOR 1, 7
LOCATE 15, 16: PRINT "▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓"
LOCATE 16, 16: PRINT "▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓"
RETURN

SalirBB:
Recuadro 24, 57, 11, 15, 8, 7, SI
COLOR 4, 7
LOCATE 12, 26: PRINT "Desea seguir? Use "; CHR$(27); ""
Op = 1
DO
   Tec$ = INKEY$
   SELECT CASE Tec$
      CASE CHR$(0) + CHR$(77): IF Op <> 2 THEN Op = Op + 1
      CASE CHR$(0) + CHR$(75): IF Op <> 1 THEN Op = Op - 1
      CASE CHR$(13): EXIT DO
   END SELECT
   SELECT CASE Op
      CASE 1
         COLOR 0, 7: LOCATE 14, 25: PRINT "▐";: COLOR 15, 0: PRINT "  Abortar  ";: COLOR 0, 7: PRINT "▌"
         COLOR 1, 7: LOCATE 14, 42: PRINT "▐";: COLOR 7, 1: PRINT " Continuar ";: COLOR 1, 7: PRINT "▌"
      CASE 2
         COLOR 1, 7: LOCATE 14, 25: PRINT "▐";: COLOR 7, 1: PRINT "  Abortar  ";: COLOR 1, 7: PRINT "▌"
         COLOR 0, 7: LOCATE 14, 42: PRINT "▐";: COLOR 15, 0: PRINT " Continuar ";: COLOR 0, 7: PRINT "▌"
   END SELECT
LOOP

IF Op = 1 THEN
   CLOSE
   KILL Unidad$ + "\*.*"
   GOSUB FinBackup
ELSE
   COLOR 1, 7
   LOCATE 11, 16: PRINT "▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓"
   LOCATE 12, 16: PRINT "▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓"
   COLOR 8, 7
   LOCATE 13, 16: PRINT STRING$(50, " ")
   LOCATE 14, 15: PRINT " Porcentaje del disquette actual:              "
   COLOR 1, 7
   LOCATE 15, 16: PRINT "▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓"
   LOCATE 16, 16: PRINT "▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓"
   RETURN
END IF
END SUB

SUB BackupSubir
SA = BACKUPS

DIM Disco AS LONG

COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas
Accion "Subiendo de diskette"
Rapida "Subir de Diskette │ Ingrese la unidad de disco."
Recuadro 32, 47, 9, 14, 8, 7, SI
COLOR 0, 7: LOCATE 9, 36:  COLOR 4, 7: PRINT " Backup ";: COLOR 0, 7

Op = 1

DO
   Tec$ = INKEY$
   SELECT CASE Tec$
      CASE CHR$(0) + CHR$(80): Op = Op + 1
      CASE CHR$(0) + CHR$(72): Op = Op + 1
      CASE CHR$(27): ADLE = SI: GOSUB FinBackupSubir
      CASE CHR$(13): EXIT DO
   END SELECT

   IF Op = 0 THEN Op = 2
   IF Op = 3 THEN Op = 1

   IF Op = 1 THEN COLOR 15, 1 ELSE COLOR 8, 7
      LOCATE 11, 38: PRINT " A: "
   IF Op = 2 THEN COLOR 15, 1 ELSE COLOR 8, 7
      LOCATE 12, 38: PRINT " B: "
LOOP
IF Op = 1 THEN
   Unidad$ = "A:": Baja$ = "360": Alta$ = "1.2"
ELSE
   Unidad$ = "B:": Baja$ = "720 ": Alta$ = "1.44"
END IF

Rapida "Bajar a Diskette │ Ingrese el tamaño del diskette."
Recuadro 32, 47, 9, 14, 8, 7, SI
COLOR 0, 7: LOCATE 9, 36: COLOR 4, 7: PRINT " Backup ";: COLOR 0, 7
Op = 1
DO
   Tec$ = INKEY$
   SELECT CASE Tec$
      CASE CHR$(0) + CHR$(80): Op = Op + 1
      CASE CHR$(0) + CHR$(72): Op = Op + 1
      CASE CHR$(27): ADLE = SI: GOSUB FinBackupSubir
      CASE CHR$(13): EXIT DO
   END SELECT

   IF Op = 0 THEN Op = 2
   IF Op = 3 THEN Op = 1

   IF Op = 1 THEN COLOR 15, 1 ELSE COLOR 8, 7
      LOCATE 11, 37: PRINT " "; Baja$; " "
   IF Op = 2 THEN COLOR 15, 1 ELSE COLOR 8, 7
      LOCATE 12, 37: PRINT " "; Alta$; " "
LOOP

IF Unidad$ = "A:" AND Op = 1 THEN Disco = 360000
IF Unidad$ = "A:" AND Op = 2 THEN Disco = 1200000
IF Unidad$ = "B:" AND Op = 1 THEN Disco = 710000
IF Unidad$ = "B:" AND Op = 2 THEN Disco = 1430000
WHILE INKEY$ <> "": WEND

Estrellas
Rapida "Subir de Diskette │ Ingrese el primer disco para recuperar."
LOCATE , , 0
NAME "contrato.dat" AS "adl.tmp"
OPEN "contrato.dat" FOR BINARY AS #1

Num = 1
DIM Buf(0) AS STRING * 1000

SOUND 10000, 1: SOUND 5000, 1
Disco1:
LeyoDisco& = 1
UltimoB = NO
Recuadro 10, 70, 9, 13, 8, 7, SI
COLOR 8, 7: LOCATE 11, 18: PRINT "Inserte el disco #"; RIGHT$(STR$(Num), 1); " en "; Unidad$; " y presione ENTER"
SLEEP
OPEN Unidad$ + "MaxVol.adl" FOR INPUT AS #3
   INPUT #3,MaxVol, BytesTotal&, NumDisco
CLOSE #3

IF NumDisco <> 1 THEN SOUND 200, 2: GOSUB NoDisco: GOTO Disco1

FOR Num = 1 TO MaxVol
   BytesLeidos& = BytesLeidos& + 1
   IF Num > 1 THEN
   SOUND 10000, 1: SOUND 5000, 1
DiscoX:
      LeyoDisco& = 1
      UltimoB = NO
      Recuadro 10, 70, 9, 13, 8, 7, SI
      COLOR 8, 7: LOCATE 11, 18: PRINT "Inserte el disco #"; RIGHT$(STR$(Num), 1); " en "; Unidad$; " y presione ENTER"
      SLEEP
      OPEN Unidad$ + "MaxVol.adl" FOR INPUT AS #15
         INPUT #15,a, b&, NumDisco
         IF NumDisco <> Num THEN GOSUB NoDisco: GOTO DiscoX
      CLOSE #15
   END IF
   Estrellas
   GOSUB CuadritoS
  
   OPEN Unidad$ + "adl" + LTRIM$(RTRIM$(STR$(Num))) + ".bck" FOR BINARY AS #2
   IF Num = MaxVol THEN TotUlt& = LOF(2)
      WHILE NOT LeyoDisco& + 1000 > Disco
         IF LeyoDisco& + 1000 > LOF(2) THEN
            Resto = LOF(2) - LeyoDisco&
            UltimoB = SI
            DIM UltimoBuf AS STRING
            UltimoBuf = STRING$(Resto + 1, " ")
         END IF
       
         IF Num = MaxVol THEN PorcA = LeyoDisco& * 100 / TotUlt& ELSE PorcA = LeyoDisco& * 100 / Disco
         PorcT = BytesLeidos& * 100 / BytesTotal&
         Porcent "Bajando a", PorcA, PorcT
         Tec$ = INKEY$
         IF Tec$ = CHR$(27) THEN GOSUB SalirBS
        
         IF UltimoB = NO THEN
            GET #2, LeyoDisco&, Buf(0)
            PUT #1, BytesLeidos&, Buf(0)
            BytesLeidos& = BytesLeidos& + 1000
            LeyoDisco& = LeyoDisco& + 1000
         ELSE
            GET #2, LeyoDisco&, UltimoBuf
            PUT #1, BytesLeidos&, UltimoBuf
            BytesLeidos& = BytesLeidos& + Resto
            LeyoDisco& = LeyoDisco& + Resto
            GOTO FinWend
         END IF
        
      WEND
FinWend:
   CLOSE #2
NEXT Num
SOUND 10000, .3: SOUND 5000, .3
Recuadro 14, 67, 7, 17, 8, 7, SI
Recuadro 14, 67, 7, 9, 8, 7, SI
COLOR 8, 7
LOCATE 9, 14: PRINT "├"
LOCATE 9, 67: PRINT "┤"
LOCATE 8, 18:  PRINT "      Subiendo Información de disquette        "
COLOR 15, 7
LOCATE 13, 31: PRINT "Procseso Terminado"
SLEEP 2

FinBackupSubir:
   ERASE Buf
   WHILE INKEY$ <> "": WEND
   IF ADLE <> SI THEN KILL "adl.tmp"
   Rapida "Clear"
   Accion "Clear"
   CLRALT
   Estrellas
   LOCATE , , 0
   EXIT SUB

CuadritoS:
Recuadro 14, 67, 7, 17, 8, 7, SI
Recuadro 14, 67, 7, 9, 8, 7, SI
COLOR 8, 7
LOCATE 9, 14: PRINT "├"
LOCATE 9, 67: PRINT "┤"

LOCATE 8, 18:  PRINT "      Subiendo Información de disquette        "
LOCATE 10, 15: PRINT " Porcentaje Total:                             "
COLOR 1, 7
LOCATE 11, 16: PRINT "▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓"
LOCATE 12, 16: PRINT "▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓"
COLOR 8, 7
LOCATE 14, 15: PRINT " Porcentaje del disquette actual:              "
COLOR 1, 7
LOCATE 15, 16: PRINT "▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓"
LOCATE 16, 16: PRINT "▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓"
RETURN

SalirBS:
Recuadro 24, 57, 11, 15, 8, 7, SI
COLOR 4, 7
LOCATE 12, 26: PRINT "Desea seguir? Use "; CHR$(27); ""
Op = 1
DO
   Tec$ = INKEY$
   SELECT CASE Tec$
      CASE CHR$(0) + CHR$(77): IF Op <> 2 THEN Op = Op + 1
      CASE CHR$(0) + CHR$(75): IF Op <> 1 THEN Op = Op - 1
      CASE CHR$(13): EXIT DO
   END SELECT
   SELECT CASE Op
      CASE 1
         COLOR 0, 7: LOCATE 14, 25: PRINT "▐";: COLOR 15, 0: PRINT "  Abortar  ";: COLOR 0, 7: PRINT "▌"
         COLOR 1, 7: LOCATE 14, 42: PRINT "▐";: COLOR 7, 1: PRINT " Continuar ";: COLOR 1, 7: PRINT "▌"
      CASE 2
         COLOR 1, 7: LOCATE 14, 25: PRINT "▐";: COLOR 7, 1: PRINT "  Abortar  ";: COLOR 1, 7: PRINT "▌"
         COLOR 0, 7: LOCATE 14, 42: PRINT "▐";: COLOR 15, 0: PRINT " Continuar ";: COLOR 0, 7: PRINT "▌"
   END SELECT
LOOP

IF Op = 1 THEN
   CLOSE
   KILL "contrato.dat"
   NAME "adl.tmp" AS "contrato.dat"
   ADLE = SI
   GOTO FinBackupSubir
ELSE
   COLOR 1, 7
   LOCATE 11, 16: PRINT "▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓"
   LOCATE 12, 16: PRINT "▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓"
   COLOR 8, 7
   LOCATE 13, 16: PRINT STRING$(50, " ")
   LOCATE 14, 15: PRINT " Porcentaje del disquette actual:              "
   COLOR 1, 7
   LOCATE 15, 16: PRINT "▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓"
   LOCATE 16, 16: PRINT "▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓"
END IF
RETURN

NoDisco:
   WHILE INKEY$ <> "": WEND
   SOUND 200, 2
   Recuadro 10, 70, 9, 13, 8, 7, SI
   COLOR 8, 7: LOCATE 11, 18: PRINT "No es el disco indicado, por favor reemplácelo"
   SLEEP
   WHILE INKEY$ <> "": WEND
RETURN
END SUB

SUB Porcent (Palabra$, PorcA, PorcT)

PorcT = FIX(PorcT)
PorcA = FIX(PorcA)

COLOR 4, 7
LOCATE 10, 36: PRINT PorcT
LOCATE 14, 51: PRINT PorcA

'Porcentaje Total
ArribaT = PorcT / 2
AbajoT = PorcT / 2

'Porcentaje Actual
ArribaA = PorcA / 2
AbajoA = PorcA / 2

'11,16 = 1
'12,16 = 1 y 1/2
'15,16 - 16,16
'10,36 = Porcentaje Total
'14,51 = Porcentaje Actual

COLOR 1, 1
LOCATE 11, 16: PRINT STRING$(ArribaT, "█")
LOCATE 12, 16: PRINT STRING$(AbajoT, "█")

LOCATE 15, 16: PRINT STRING$(ArribaA, "█")
LOCATE 16, 16: PRINT STRING$(AbajoA, "█")
COLOR 8, 7
END SUB