DECLARE SUB Nada ()
DECLARE FUNCTION ColorChk! ()
DECLARE SUB IntroNum (Texto$, Tama%, Var$, Row%, Col%)
DECLARE SUB Intro (Texto$, Tam%, Col$, Var$)
DECLARE SUB Rapida (Tex$)
DECLARE SUB CLRALT ()
DECLARE SUB Accion (Ac$)
DECLARE SUB Recuadro (Col1%, Col2%, Row1%, Row2%, Letra%, Fondo%, Modo%)
DECLARE SUB Estrellas ()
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

CONST APEPROP = 1, NOMPROP = 2, DIRPROP = 3, TELPROP = 4, CODPROP = 5, COMISION = 6, LOCPROP = 7, CARPETA = 8
CONST APEINQ = 9, NOMINQ = 10, DIRINQ = 11, TELINQ = 12, CODINQ = 13, LOCINQ = 14, DIRTRABINQ = 15, TELTRABINQ = 16, HORTRABINQ = 17
CONST APEGAR1 = 18, NOMGAR1 = 19, DIRGAR1 = 20, TELGAR1 = 21, CODGAR1 = 22, LOCGAR1 = 23, DIRPROPGAR1 = 24, LOCPROPGAR1 = 25
CONST APEGAR2 = 26, NOMGAR2 = 27, DIRGAR2 = 28, TELGAR2 = 29, CODGAR2 = 30, LOCGAR2 = 31, DIRPROPGAR2 = 32, LOCPROPGAR2 = 33
CONST INICIO = 34, FIN = 35, CANTIDAD = 36, DOLPES = 37


SUB ActualizarPun
SA = OPCION

OPEN "Punit.dia" FOR RANDOM AS #1
   GET #1, 1, PunDiar
CLOSE
Pun$ = MID$(STR$(PunDiar), 2)

COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas
Accion "Actualizando Punitorios"
Rapida "Actualizar Punitorios │ Ingrese el Punitorio diario."
Recuadro 25, 55, 8, 12, 8, 7, SI
COLOR 0, 7: LOCATE 8, 34:  COLOR 4, 7: PRINT " Punitorio ";: COLOR 0, 7

COLOR 8, 7
IntroNum "Punitorio Diario : ", 2, Pun$, 10, 27
PunDiario = VAL(Pun$)

OPEN "Punit.dia" FOR RANDOM AS #1
   PUT #1, 1, PunDiario
CLOSE

Estrellas
Accion "Clear"
Rapida "Clear"
CLRALT
LOCATE , , 0
Nada

END SUB

SUB CalidadRec
SA = OPCION

COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas
Accion "Calidad de recibos"
Rapida "Calidad de recibos │ Use los cursores  para seleccionar. F1 Ayuda."
COLOR 7, 0
LOCATE 5, 1: PRINT "Por favor, indique en cuál de los tipos de recibos desea cambiar la calidad,"
LOCATE 6, 1: PRINT "recuerde que, recibos Propietario e Inquilino se imprimen en cadena, y que"
LOCATE 7, 1: PRINT "Recibos Unitarios se refiere a un sólo recibo. F1 para Aydua."

Recuadro 25, 56, 10, 14, 8, 7, SI

DIM Op(3) AS STRING
GOSUB PrintRecOp
Op(1) = "      Recibos Inquilinos      "
Op(2) = "     Recibos Propietarios     "
Op(3) = "      Recibos Unitratios      "
WHILE INKEY$ <> "": WEND

DO
   Tec$ = INKEY$
   SELECT CASE Tec$
      CASE CHR$(0) + CHR$(72): Act = Act - 1
      CASE CHR$(0) + CHR$(80): Act = Act + 1
      CASE CHR$(27): GOTO ExitCalidad
      CASE CHR$(13): GOTO SeleCalidad
   END SELECT
   IF Act > 3 THEN Act = 3
   IF Act < 1 THEN Act = 1
   GOSUB PrintRecOp
LOOP

SeleCalidad:
COLOR 7, 0
LOCATE 5, 1: PRINT "Ahora, indique la calidad que desea dar a todos los "; RTRIM$(LTRIM$(Op(1))); ","; TAB(80);
LOCATE 6, 1: PRINT "recuerde que, a MAYOR CALIDAD, MAYOR TARDANZA. Los tiempos estimados p/recibo:"
LOCATE 7, 1: PRINT "Alta Calidad: ";: COLOR 15, 0: PRINT "2:35";: COLOR 7, 0: PRINT "       Normal: ";: COLOR 15, 0: PRINT "1:20   ";: COLOR 7, 0: PRINT "      Borrador: ";: COLOR 15, 0: PRINT "0:55   ";: COLOR 7, 0: PRINT "    F1  Ayuda"

Op(1) = "         Alta calidad         "
Op(2) = "            Normal            "
Op(3) = "           Borrador           "
Recuadro 40, 71, 13, 17, 8, 7, SI

OPEN "adl.cfg" FOR RANDOM AS #1
   IF Act = 1 THEN Aux = 6
   IF Act = 2 THEN Aux = 7
   IF Act = 3 THEN Aux = 4
   GET #1, Aux, Cal
CLOSE #1

WHILE INKEY$ <> "": WEND
DO
   Tec$ = INKEY$
   SELECT CASE Tec$
      CASE CHR$(0) + CHR$(72): Cal = Cal - 1
      CASE CHR$(0) + CHR$(80): Cal = Cal + 1
      CASE CHR$(27): GOTO ExitCalidad
      CASE CHR$(13): GOTO GrabarCalidad
   END SELECT
   IF Cal > 3 THEN Cal = 3
   IF Cal < 1 THEN Cal = 1
   GOSUB PrintCalOp
LOOP

PrintRecOp:
   COLOR 0, 7
   IF Act <> 1 THEN LOCATE 11, 26: PRINT Op(1)
   IF Act <> 2 THEN LOCATE 12, 26: PRINT Op(2)
   IF Act <> 3 THEN LOCATE 13, 26: PRINT Op(3)
   COLOR 15, 0
   IF Act = 1 THEN LOCATE 11, 26: PRINT Op(1)
   IF Act = 2 THEN LOCATE 12, 26: PRINT Op(2)
   IF Act = 3 THEN LOCATE 13, 26: PRINT Op(3)
RETURN

PrintCalOp:
   COLOR 0, 7
   IF Cal <> 1 THEN LOCATE 14, 41: PRINT Op(1)
   IF Cal <> 2 THEN LOCATE 15, 41: PRINT Op(2)
   IF Cal <> 3 THEN LOCATE 16, 41: PRINT Op(3)
   COLOR 15, 0
   IF Cal = 1 THEN LOCATE 14, 41: PRINT Op(1)
   IF Cal = 2 THEN LOCATE 15, 41: PRINT Op(2)
   IF Cal = 3 THEN LOCATE 16, 41: PRINT Op(3)
RETURN

GrabarCalidad:
OPEN "adl.cfg" FOR RANDOM AS #1
   IF Act = 1 THEN Act = 6
   IF Act = 2 THEN Act = 7
   IF Act = 3 THEN Act = 4

   PUT #1, Act, Cal
CLOSE #1

ExitCalidad:
Estrellas
Accion "Clear"
Rapida "Clear"
ERASE Op
CLRALT
Nada
LOCATE , , 0
END SUB

SUB CambiarCols (Modo)
SA = OPCION

IF ColorChk = SI THEN
   OPEN "adl.cfg" FOR RANDOM AS #1
      GET #1, 3, Pal
   CLOSE

   IF Modo = SI THEN
      DIM Pale(10)
      COLOR 0, 0: LOCATE 5, 1, 0: PRINT STRING$(80, "█")
      Estrellas
      Recuadro 30, 50, 6, 16, 8, 7, EXPLODE
      Accion "Cambiando Colores"
      COLOR 0, 7: LOCATE 6, 33:  COLOR 4, 7: PRINT " Elegir Paleta ";: COLOR 0, 7
     
      Act = Pal
      GOSUB SetPal

      DO
         GOSUB Paletas
         Tec$ = INKEY$
         SELECT CASE Tec$
            CASE CHR$(13): GOTO SavePal
            CASE CHR$(27): Pal = Act: GOSUB ModPal: GOSUB SetPal: GOTO SavePal
            CASE CHR$(0) + CHR$(80): Pal = Pal + 1: Act = Act + 1: GOSUB ModPal: GOSUB SetPal
            CASE CHR$(0) + CHR$(72): Pal = Pal - 1: Act = Act - 1: GOSUB ModPal: GOSUB SetPal
         END SELECT
      LOOP
   ELSE
      GOSUB SetPal
      EXIT SUB
   END IF
END IF
EXIT SUB

ModPal:
   IF Pal > 9 THEN Pal = 1: Act = 1
   IF Pal < 1 THEN Pal = 9: Act = 9
RETURN

Paletas:
Pale(Pal) = SI

IF Pale(1) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 7, 31: PRINT " Monocromo 1       "

IF Pale(2) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 8, 31:  PRINT " Monocromo 2       "

IF Pale(3) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 9, 31:  PRINT " Normal            "
                                   
IF Pale(4) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 10, 31: PRINT " Amarillos         "

IF Pale(5) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 11, 31: PRINT " Verdes            "

IF Pale(6) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 12, 31: PRINT " Rojos/Rosas       "

IF Pale(7) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 13, 31: PRINT " Azules/Celestes   "

IF Pale(8) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 14, 31: PRINT " Marrones          "

IF Pale(9) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 15, 31: PRINT " Varios            "
FOR i = 1 TO 9: Pale(i) = 0: NEXT i
RETURN

SavePal:
OPEN "adl.cfg" FOR RANDOM AS #1
   PUT #1, 3, Pal
CLOSE #1
Estrellas
CLRALT
ERASE Pale
Nada
EXIT SUB

SetPal:
PALETTE
SELECT CASE Pal
   CASE 1
      PALETTE 4, 63
      PALETTE 15, 63
      PALETTE 7, 7
      PALETTE 1, 0
      PALETTE 5, 63
      PALETTE 13, 63
   CASE 2
      PALETTE 15, 63
      PALETTE 7, 7
      PALETTE 1, 8
      PALETTE 4, 0
      PALETTE 5, 63
      PALETTE 13, 63
   CASE 3
      PALETTE 1, 1
      PALETTE 4, 4
      PALETTE 7, 7
      PALETTE 5, 63
      PALETTE 15, 63
      PALETTE 13, 63
   CASE 4
      PALETTE 4, 4
      PALETTE 7, 14
      PALETTE 15, 55
      PALETTE 1, 12
      PALETTE 5, 55
      PALETTE 13, 55
   CASE 5
      PALETTE 4, 4
      PALETTE 7, 10
      PALETTE 1, 12
      PALETTE 15, 23
      PALETTE 5, 23
      PALETTE 13, 23
   CASE 6
      PALETTE 4, 4
      PALETTE 1, 4
      PALETTE 15, 36
      PALETTE 5, 4
      PALETTE 7, 7
      PALETTE 13, 4
   CASE 7
      PALETTE 7, 7
      PALETTE 4, 8
      PALETTE 1, 8
      PALETTE 15, 11
      PALETTE 5, 1
      PALETTE 13, 9
   CASE 8
      PALETTE 4, 20
      PALETTE 1, 20
      PALETTE 5, 20
      PALETTE 15, 38
      PALETTE 7, 7
      PALETTE 13, 20
   CASE 9
      PALETTE 4, 12
      PALETTE 15, 26
      PALETTE 5, 8
      PALETTE 1, 12
      PALETTE 7, 7
      PALETTE 13, 26
END SELECT
RETURN

END SUB

SUB CargarDatos
SA = OPCION

Menu(CONTRATOS).Col1 = 3: Menu(CONTRATOS).Col2 = 38
Menu(CONTRATOS).MaxIt = 3
Item(CONTRATOS, 1) = " Altas de Contratos      CTRL + A "
Item(CONTRATOS, 2) = " Modificar Contratos     CTRL + M "
Item(CONTRATOS, 3) = " Bajas de Contrato       CTRL + B "
Sens(CONTRATOS, 1) = "A"
Sens(CONTRATOS, 2) = "M"
Sens(CONTRATOS, 3) = "B"

Menu(RECIBOS).Col1 = 15: Menu(RECIBOS).Col2 = 58
Menu(RECIBOS).MaxIt = 5
Item(RECIBOS, 1) = " Recibos Propietarios en Pesos   CTRL + P "
Item(RECIBOS, 2) = " Recibos Inquilinos en Pesos     CTRL + I "
Item(RECIBOS, 3) = " Recibos Propietarios Dólares             "
Item(RECIBOS, 4) = " Recibos Inquilinos Dólares               "
Item(RECIBOS, 5) = " Recibos Unitarios               CTRL + U "
Sens(RECIBOS, 1) = "P"
Sens(RECIBOS, 2) = "I"
Sens(RECIBOS, 3) = "R"
Sens(RECIBOS, 4) = "D"
Sens(RECIBOS, 5) = "U"

Menu(LISTADOS).Col1 = 25: Menu(LISTADOS).Col2 = 53
Menu(LISTADOS).MaxIt = 5
Item(LISTADOS, 1) = " Listado Propietarios   F2 "
Item(LISTADOS, 2) = " Listado Inquilinos     F3 "
Item(LISTADOS, 3) = " Listado Garantes       F4 "
Item(LISTADOS, 4) = " Listado de Comisiones  F5 "
Item(LISTADOS, 5) = " Contratos a Vencer     F6 "
Sens(LISTADOS, 1) = "P"
Sens(LISTADOS, 2) = "I"
Sens(LISTADOS, 3) = "G"
Sens(LISTADOS, 4) = "C"
Sens(LISTADOS, 5) = "V"

Menu(OPCION).Col1 = 36: Menu(OPCION).Col2 = 72
Menu(OPCION).MaxIt = 5
'Item(OPCION, 2) = " Títulos de Cabecera      CRTL + T "
Item(OPCION, 1) = " Notas para recibos       CTRL + N "
Item(OPCION, 2) = " Cambiar coLores          CTRL + X "
Item(OPCION, 3) = " Seleccionar Menú(s)      CTRL + R "
Item(OPCION, 4) = " Actualizar Punitorios     ALT + P "
Item(OPCION, 5) = " Calidad de Recibos       CTRL + C "
'Sens(OPCION, 2) = "C"
Sens(OPCION, 1) = "N"
Sens(OPCION, 2) = "L"
Sens(OPCION, 3) = "M"
Sens(OPCION, 4) = "P"
Sens(OPCION, 5) = "R"

Menu(BACKUPS).Col1 = 47: Menu(BACKUPS).Col2 = 72
Menu(BACKUPS).MaxIt = 2
Item(BACKUPS, 1) = " Bajar a Diskette    F7 "
Item(BACKUPS, 2) = " Subir de Diskette   F8 "
Sens(BACKUPS, 1) = "B"
Sens(BACKUPS, 2) = "S"

Menu(AYUDA).Col1 = 46: Menu(AYUDA).Col2 = 79
Menu(AYUDA).MaxIt = 2
Item(AYUDA, 1) = " Ayuda general               F1 "
Item(AYUDA, 2) = " AcErca de Alquindex DeLuxe...  "
Sens(AYUDA, 1) = "A"
Sens(AYUDA, 2) = "E"

Menu(SALIR).Col1 = 56

Des(PRINC, PRINC).MaxIt = 7
Des(CONTRATOS, PRINC).MaxIt = 3
Des(RECIBOS, PRINC).MaxIt = 5
Des(LISTADOS, PRINC).MaxIt = 5
Des(BACKUPS, PRINC).MaxIt = 2
Des(OPCION, PRINC).MaxIt = 5
Des(SALIR, PRINC).MaxIt = 2

Des(PRINC, CONTRATOS).MaxCol = 17
Des(PRINC, RECIBOS).MaxCol = 24
Des(PRINC, LISTADOS).MaxCol = 14
Des(PRINC, BACKUPS).MaxCol = 19
Des(PRINC, OPCION).MaxCol = 24
Des(PRINC, SALIR).MaxCol = 17
DesIt(PRINC, CONTRATOS) = " Altas/Bajas/Mods   "
DesIt(PRINC, RECIBOS) = " Recibos Prop/Inq   "
DesIt(PRINC, LISTADOS) = " Listados Varios    "
DesIt(PRINC, OPCION) = " Opciones           "
DesIt(PRINC, BACKUPS) = " Backup en diskette "
DesIt(PRINC, SALIR) = " Ayuda              "
DesIt(PRINC, AYUDA) = " Salir al Sistema   "

DesIt(CONTRATOS, 1) = " Altas Contratos  "
DesIt(CONTRATOS, 2) = " Modificaciones   "
DesIt(CONTRATOS, 3) = " Bajas Contrados  "

DesIt(RECIBOS, 1) = " Propietarios en Pesos   "
DesIt(RECIBOS, 2) = " Inquilinos en Pesos     "
DesIt(RECIBOS, 3) = " Propietarios en Dólares "
DesIt(RECIBOS, 4) = " Inquilinos en Dólares   "
DesIt(RECIBOS, 5) = " Unitarios               "

DesIt(LISTADOS, 1) = " Propietarios  "
DesIt(LISTADOS, 2) = " Inquilinos    "
DesIt(LISTADOS, 3) = " Garantes      "
DesIt(LISTADOS, 4) = " Comisiones    "
DesIt(LISTADOS, 5) = " Vencimientos  "

DesIt(BACKUPS, 1) = " Bajar a dikette    "
DesIt(BACKUPS, 2) = " Subir de diskette  "

'DesIt(OPCION, 2) = " Títulos de Cabecera     "
DesIt(OPCION, 1) = " Notas para Recibos      "
DesIt(OPCION, 2) = " Cambiar Colores         "
DesIt(OPCION, 3) = " Definir Menu(s)         "
DesIt(OPCION, 4) = " Actualizar Punitorios   "
DesIt(OPCION, 5) = " Calidad de recibos      "

DesIt(SALIR, 1) = " Ayuda general    "
DesIt(SALIR, 2) = " Acerca de ADL... "
END SUB

DEFSNG A-Z
FUNCTION ColorChk
SA = OPCION
DEF SEG = 0
Adaptador = PEEK(&H463)

IF Adaptador = &HB4 THEN
   ColorChk = NO  ' Mono
ELSE
   ColorChk = SI  ' Color
END IF
END FUNCTION

DEFINT A-Z
SUB DefMenus
SA = OPCION
COLOR 0, 0: LOCATE 5, 1, 0: PRINT STRING$(80, "█")
Estrellas
Accion "Definir Menúes"
Rapida "Definir Menúes │ Use los cursores  para elegir y ENTER para seleccionar"
Recuadro 29, 51, 9, 15, 8, 7, SI
COLOR 0, 7: LOCATE 9, 32: COLOR 4, 7: PRINT " Tipo de Menú  ? ";: COLOR 0, 7

LOCATE 11, 32: PRINT "( )  Descolgable"
LOCATE 12, 32: PRINT "( )  Fijo       "
LOCATE 13, 32: PRINT "( )  Los dos    "
Anterior = MenuTipo

DO
   SELECT CASE MenuTipo
      CASE 1: LOCATE 11, 33: PRINT "*": GOSUB FlechaPrint
      CASE 2: LOCATE 12, 33: PRINT "*": GOSUB FlechaPrint
      CASE 3: LOCATE 13, 33: PRINT "*": GOSUB FlechaPrint
   END SELECT
  
   Tec$ = INKEY$

   SELECT CASE Tec$
      CASE CHR$(0) + CHR$(72): MenuTipo = MenuTipo - 1: GOSUB Clr
      CASE CHR$(0) + CHR$(80): MenuTipo = MenuTipo + 1: GOSUB Clr
      CASE CHR$(27)
         MenuTipo = Anterior
         Accion "Clear": Rapida "Clear":
         Estrellas
         CLRALT
         Nada
         EXIT SUB
      CASE CHR$(13): EXIT DO
   END SELECT

   IF MenuTipo > 3 THEN MenuTipo = 3
   IF MenuTipo < 1 THEN MenuTipo = 1
LOOP

OPEN "adl.cfg" FOR RANDOM AS #1
   PUT #1, 2, MenuTipo
CLOSE #1

Estrellas
Recuadro 11, 71, 9, 14, 8, 7, SI
COLOR 15, 7
LOCATE 11, 14: PRINT "Para que los cambios se efectúen con exito, el programa"
LOCATE 12, 14: PRINT "debera correr  nuevamente. Pulse ε∩TεR para recomenzar."
WHILE INKEY$ <> "": WEND
SLEEP

PALETTE
COLOR 0, 0
CLS
RUN "alquindx.bas"
EXIT SUB

Clr:
FOR Ren = 11 TO 13
   LOCATE Ren, 33: PRINT " "
NEXT Ren
RETURN

FlechaPrint:
   SELECT CASE MenuTipo
      CASE 1
         LOCATE 11, 51: PRINT "┴"
         LOCATE 12, 51: PRINT ""
         LOCATE 13, 51: PRINT "┬"
         LOCATE 11, 29: PRINT "┴"
         LOCATE 12, 29: PRINT ""
         LOCATE 13, 29: PRINT "┬"
      CASE 2
         LOCATE 11, 51: PRINT "┴"
         LOCATE 12, 51: PRINT ""
         LOCATE 13, 51: PRINT "┬"
         LOCATE 11, 29: PRINT "┴"
         LOCATE 12, 29: PRINT ""
         LOCATE 13, 29: PRINT "┬"
      CASE 3
         LOCATE 11, 51: PRINT "┴"
         LOCATE 12, 51: PRINT ""
         LOCATE 13, 51: PRINT "┬"
         LOCATE 11, 29: PRINT "┴"
         LOCATE 12, 29: PRINT ""
         LOCATE 13, 29: PRINT "┬"
   END SELECT
RETURN
END SUB

SUB Notas
SA = OPCION
COLOR 0, 0: LOCATE 5, 1, 0: PRINT STRING$(80, "█")

Vuelta:
Estrellas
Recuadro 30, 50, 6, 14, 8, 7, SI
Accion "Notas para recibos"
Rapida "Tipee 4 Renglones de notas, para los recibos futuros."

COLOR 0, 7: LOCATE 6, 32: COLOR 4, 7: PRINT " Tipee las notas ";: COLOR 0, 7

OPEN "recibo.not" FOR RANDOM AS #1
   GET #1, 1, Not1$
   GET #1, 2, Not2$
   GET #1, 3, Not3$
   GET #1, 4, Not4$
   GET #1, 5, Not5$
CLOSE


Nota1:
   Intro "", 15, "050700070833", Not1$
      COLOR 8, 7: LOCATE 8, 33: PRINT Not1$
      IF Pulso = UP THEN Pulso = 0: GOTO Nota1

Nota2:
   Intro "", 15, "050700070933", Not2$
      COLOR 8, 7: LOCATE 9, 33: PRINT Not2$
      IF Pulso = UP THEN Pulso = 0: GOTO Nota1

Nota3:
   Intro "", 15, "050700071033", Not3$
      COLOR 8, 7: LOCATE 10, 33: PRINT Not3$
      IF Pulso = UP THEN Pulso = 0: GOTO Nota2

Nota4:
   Intro "", 15, "050700071133", Not4$
      COLOR 8, 7: LOCATE 11, 33: PRINT Not4$
      IF Pulso = UP THEN Pulso = 0: GOTO Nota3

Nota5:
   Intro "", 15, "050700071233", Not5$
      COLOR 8, 7: LOCATE 12, 33: PRINT Not5$
      IF Pulso = UP THEN Pulso = 0: GOTO Nota4

Estrellas

Recuadro 10, 70, 9, 13, 8, 7, EXPLODE
COLOR 8, 7
LOCATE 10, 12: PRINT "Confirma la grabación de las nuevas notas ?"

A = 0
Op = 2

DO
   Tec$ = INKEY$
 
   SELECT CASE Tec$
      CASE CHR$(9): Op = Op + 1
      CASE CHR$(0) + CHR$(77): Op = Op + 1
      CASE CHR$(0) + CHR$(75): Op = Op - 1
      CASE CHR$(13): EXIT DO
   END SELECT
 
   IF Op > 3 THEN Op = 1
   IF Op <= 0 THEN Op = 3
 
   IF A <> Op THEN
      SELECT CASE Op
         CASE 1
            LOCATE 12, 19: COLOR 7, 1: PRINT "▌   Si    ▐"; "███"; "▌ Cambiar ▐"; "███"; "▌ Cancelar ▐"
            LOCATE 12, 19: COLOR 0, 7: PRINT "▐";: COLOR 15, 0: PRINT "   Si    ";: COLOR 0, 7: PRINT "▌"
         CASE 2
            LOCATE 12, 19: COLOR 7, 1: PRINT "▌   Si    ▐"; "███"; "▌ Cambiar ▐"; "███"; "▌ Cancelar ▐"
            LOCATE 12, 35: COLOR 0, 7: PRINT "▐";: COLOR 15, 0: PRINT " Cambiar ";: COLOR 0, 7: PRINT "▌"
         CASE 3
            LOCATE 12, 19: COLOR 7, 1: PRINT "▌   Si    ▐"; "███"; "▌ Cambiar ▐"; "███"; "▌ Cancelar ▐"
            LOCATE 12, 51: COLOR 0, 7: PRINT "▐";: COLOR 15, 0: PRINT " Cancelar ";: COLOR 0, 7: PRINT "▌"
      END SELECT
   END IF
   A = Op
LOOP
SELECT CASE Op
   CASE 1
      OPEN "recibo.not" FOR RANDOM AS #1
         PUT #1, 1, Not1$
         PUT #1, 2, Not2$
         PUT #1, 3, Not3$
         PUT #1, 4, Not4$
         PUT #1, 5, Not5$
      CLOSE
      Recuadro 31, 51, 10, 14, 8, 7, SI
      COLOR 15, 7
      LOCATE 12, 33: PRINT "ESPERE POR FAVOR!"
   CASE 2: GOTO Vuelta
END SELECT

LOCATE , , 0
Accion "Clear"
Rapida "Clear"
Estrellas
CLRALT
Nada
CLOSE
EXIT SUB

END SUB

SUB Titulos
SA = OPCION

OPEN "adl.cfg" FOR RANDOM AS #1
   GET #1, 1, Eslogan$
   GET #1, 5, NomCorto$
CLOSE


COLOR 0, 0: LOCATE 5, 1, 0: PRINT STRING$(80, "█")
Estrellas
Accion "Títulos cabecera"
Rapida "Escriba sólo el nombre de la inmobiliaria."
Recuadro 16, 64, 8, 15, 8, 7, EXPLODE

DO
   COLOR 8, 7
   LOCATE 9, 18: PRINT "Ingrese el nombre de la inmobiliaria, sin da_"
   LOCATE 10, 18: PRINT "tos adicionales."
   Intro "█", 25, "000712001327", NomCorto$
LOOP UNTIL NomCorto$ <> ""

Estrellas
Rapida "Ahora sí, escriba el nombre, y otros datos de su inmobiliaria."
Recuadro 2, 79, 8, 15, 8, 7, EXPLODE

DO
   COLOR 8, 7
   LOCATE 9, 4: PRINT "Tipee el nombre de la inmobiliaria, más datos adicionales, tales como"
   LOCATE 10, 4: PRINT "la dirección, teléfono, 'eslogan', etc."
   Intro "█", 72, "000712001304", Eslogan$
LOOP UNTIL Eslogan$ <> ""

OPEN "adl.cfg" FOR RANDOM AS #1
   PUT #1, 1, Eslogan$
   PUT #1, 5, NomCorto$
CLOSE

Rapida "Clear"
Accion "Clear"
CLRALT
Estrellas
COLOR 0, 7
Eslogan$ = "   " + Eslogan$ + "   "
LOCATE 22, 40 - INT(LEN(Eslogan$) / 2): PRINT Eslogan$

END SUB