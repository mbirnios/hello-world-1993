'Alquindex DeLuxe por Mariano Nicolás Birnios
DECLARE SUB Acerca ()
DECLARE SUB CalidadRec ()
DECLARE FUNCTION ColorChk! ()
DECLARE SUB LosDos ()
DECLARE SUB HacerMenu ()
DECLARE SUB Estrellas ()
DECLARE SUB DoMenu ()
DECLARE SUB Recuadro (Col1%, Col2%, Row1%, Row2%, Letra%, Fondo%, Modo%)
DECLARE SUB CLRALT ()
DECLARE SUB Nada ()
DECLARE SUB CLRMNU ()
DECLARE SUB MenuP ()
DECLARE SUB Ejecuta ()
DECLARE SUB Logo ()
DECLARE SUB AyudaGral ()
DECLARE SUB AlInstante ()
DECLARE SUB BackupBajar ()
DECLARE SUB BackupSubir ()
DECLARE SUB ListadoInquilinos ()
DECLARE SUB ListadoGarantes ()
DECLARE SUB ListadoComisiones ()
DECLARE SUB ListadoVence ()
DECLARE SUB ListadoPropietarios ()
DECLARE SUB BorrarContrato ()
DECLARE SUB ModificarContrato ()
DECLARE SUB CrearContrato ()
DECLARE SUB RecibosPropietarios ()
DECLARE SUB RecibosInquilinos ()
DECLARE SUB RecibosUnitarios ()
DECLARE SUB ActualizarPun ()
DECLARE SUB CambiarCols (Modo%)
DECLARE SUB DefMenus ()
DECLARE SUB Titulos ()
DECLARE SUB Notas ()
DECLARE SUB Indexacion ()
DECLARE SUB CargarDatos ()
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
   COMMON SHARED Mnu, MenuEst, MenuIt, MenuAlt, SubAct, SubMIt, Pulso, MenuTipo, Moneda$, HuboError, Ant

RANDOMIZE TIMER
ON ERROR GOTO Errores

VIEW PRINT 1 TO 25
                                                                                            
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

RESTORE
DATA "millones", "mil"
DATA "dosc", "tresc", "cuatroc", "quin"
DATA "seisc","setec", "ochoc", "novec"
DATA "trei", "cuare", "cincue", "sese"
DATA "sete", "oche", "nove", "diez"
DATA "once", "doce", "trece", "catorce"
DATA "quince", "uno", "dos", "tres"
DATA "cuatro", "cinco", "seis", "siete"
DATA "ocho", "nueve"

FOR i = 1 TO 32
   READ Partes$(i)
NEXT i

SCREEN 0: COLOR 7: WIDTH 80: CLS
'$DYNAMIC

LOCATE , , , 6, 7
CambiarCols NO
CargarDatos
MenuP

Recuadro 15, 65, 7, 17, 8, 7, SI
COLOR 8, 7
LOCATE 8, 17:  PRINT "MNB Sistemas ha creado el ALQUINDEX DELUXE para"
LOCATE 9, 17:  PRINT "el manejo de los alquileres mensualmente en los"
LOCATE 10, 17: PRINT "los negocios inmobiliarios. "
LOCATE 11, 17: PRINT "ALQUINDEX automatiza la ardua tarea de facturar"
LOCATE 12, 17: PRINT "los recibos, y llevar un buen  control de  pro-"
LOCATE 13, 17: PRINT "pietarios e inquilinos."
LOCATE 14, 17: PRINT "Si necesita ayuda, presione < F1 > en cualquier"
LOCATE 15, 17: PRINT "momento y lugar, y  obtendra  una completa guia"
LOCATE 16, 17: PRINT "explicativa acerca del uso de ALQUINDEX DELUXE."
SLEEP 6
Recuadro 15, 65, 7, 17, 0, 0, SI
Estrellas

Recuadro 2, 79, 5, 19, 8, 7, SI
COLOR 8, 7
LOCATE 6, 4:  PRINT "Esta es una versión SHAREWARE del programa. El 'Shareware' es una forma de"
LOCATE 7, 4:  PRINT "distribuir programas, por la cual el interesado obtiene esta  versión  por"
LOCATE 8, 4:  PRINT "un módico precio, y evalúa si el programa le sirve o no. Pasado un período"
LOCATE 9, 4:  PRINT "de evaluación, si el usuario quiere seguir usando el programa, deberá  pa_"
LOCATE 10, 4: PRINT "gar su registración. Esta versión puede ser copiada y  distribuída  libre_"
LOCATE 11, 4: PRINT "mente, no así la registrada.                                              "
LOCATE 12, 4: PRINT "Que este sistema funcione es también una cuestion de ética  por parte  del"
LOCATE 13, 4: PRINT "usuario, ya que el programador deja toda su confianza en él.              "
LOCATE 14, 4: PRINT "La versión registrada de Alquindex DeLuxe cuesta  sólo ";: COLOR 31, 0: PRINT "45";: COLOR 8, 7: PRINT " pesos. Si  desea"
LOCATE 15, 4: PRINT "llenar los datos y registrarse, lea los datos del archivo REGISTRO.TXT.   "
LOCATE 16, 4: PRINT "Cabe aclarar que la versión registrada tiene muchas ventajas con  respecto"
LOCATE 17, 4: PRINT "a esta versión, como por ejemplo que esta espera y mensaje no aparezcan.  "
LOCATE 16, 4: PRINT "Espere un momento por favor...                                            "

DO
   IF Segun < 10 THEN S$ = "0"
   S$ = S$ + MID$(STR$(Segun), 2, 2)

   LOCATE 22, 4: PRINT " │";: COLOR 31, 0
   PRINT " REGISTRESE YA! ";: COLOR 8, 7
   PRINT "│ Espere "; S$; " segundos por favor...    │";: COLOR 31, 0
   PRINT " REGISTRESE YA! ";: COLOR 8, 7: PRINT "│ "
   S$ = ""

   Cont = Cont + 1
   Segun = 15 - INT(Cont / 460)
   Tec$ = INKEY$
   IF Tec$ = "m" THEN Cad$ = Cad$ + "1"
   IF Tec$ = "n" THEN Cad$ = Cad$ + "2"
   IF Tec$ = "b" THEN Cad$ = Cad$ + "3"
   IF Tec$ = "1" THEN Cad$ = Cad$ + "4"
   IF Tec$ = "4" THEN Cad$ = Cad$ + "5"
   IF Tec$ = "1" THEN Cad$ = Cad$ + "6"
   IF Tec$ = "5" THEN Cad$ = Cad$ + "7"
   IF Tec$ = "b" THEN Cad$ = Cad$ + "8"
   IF Tec$ = "b" THEN Cad$ = Cad$ + "9"
   IF Tec$ = "b" THEN Cad$ = Cad$ + "0"
   IF Cad$ = "123890465467389038903890" THEN EXIT DO
LOOP UNTIL Segun = 0
COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas

MenuIt = 1
Mnu = 1
MenuAlt = NO
  
OPEN "recibo.not" FOR RANDOM AS #1
   FOR NroNot = 1 TO 5
      GET #1, 1, Nota(NroNot)
   NEXT NroNot
CLOSE
OPEN "ADL.CFG" FOR RANDOM AS #1
   GET #1, 1, Eslogan$
   GET #1, 2, MenuTipo
   GET #1, 3, Pal
CLOSE #1
COLOR 0, 7
Eslogan$ = "   " + Eslogan$ + "   "
LOCATE 22, 41 - INT(LEN(Eslogan$) / 2): PRINT Eslogan$
MenuTipo = 2
HacerMenu
END

Errores:
SELECT CASE ERR
   CASE 7, 14
      LOCATE 13, 16: PRINT "Memoria agotada, vuelva a correr  Alquindex DeLuxe"
      LOCATE 14, 16: PRINT "dejando la mayor cantidad de memoria libre como le"
      LOCATE 15, 16: PRINT "sea posible. Presione <ε∩TεR> para regresar a DOS."
      SLEEP: CLS : END
   CASE 53
      LOCATE 13, 16: PRINT "Falta archivo!! Un fichero de Alquindex DeLuxe  no"
      LOCATE 14, 16: PRINT "encuentra. Si accidentalmente el archivo  fué eli_"
      LOCATE 15, 16: PRINT "minado copielo del disquete original."
      SLEEP: CLS : END
   CASE 61
      LOCATE 13, 16: PRINT "Atención!! Esta unidad de disco esta llena, por lo"
      LOCATE 14, 16: PRINT "tanto Alquindex DeLuxe no puede trabajar más en en"
      LOCATE 15, 16: PRINT "la ella. Instale nuevamente Alquindex otra unidad."
      SLEEP: CLS : END
   CASE 25
      COLOR 25, 0: LOCATE 25, 1: PRINT "La Impresora no esta lista! Presione <ε∩TεR>";
      SLEEP: LOCATE 25, 1: PRINT STRING$(70, " ");
      GOSUB Partes
      RESUME
   CASE ELSE
      LOCATE 13, 16: PRINT "Atención!! Hubo un error desconocido. Alquindex no"
      LOCATE 14, 16: PRINT "podrá seguir trabajando. Presione <ε∩TεR> para re_"
      LOCATE 15, 16: PRINT "gresar al DOS, y luego corra nuevamente Alqundex."
      SLEEP: CLS : END
END SELECT

PRINC33:
IF MenuAlt = NO THEN
   COLOR 0, 7
   FOR It = 1 TO 7
      LOCATE 9 + It, 11: PRINT DesIt(PRINC, It)
   NEXT It
END IF
GOSUB FlechaPRINC3
RETURN

SubM33:
IF MenuAlt = NO THEN
   COLOR 0, 7
   FOR It = 1 TO Des(SubAct, PRINC).MaxIt
      LOCATE 10 + It, 41: PRINT DesIt(SubAct, It)
   NEXT It
END IF
GOSUB FlechaSUB3
RETURN

MenusBajos:
   IF MenuAlt <> SI AND MenuEst <> SI THEN
      Recuadro 10, 31, 8, 17, 0, 7, SI
      Desplega = DAnt
      GOSUB FlechaPRINC3
      GOSUB PRINC33
      LOCATE 9 + Desplega, 11
      COLOR 15, 0
      PRINT DesIt(PRINC, Desplega)
      IF SubAct <> 0 THEN
         Recuadro 40, 42 + Des(PRINC, SubAct).MaxCol, 10, 10 + Des(SubAct, PRINC).MaxIt + 1, 0, 7, SI
         GOSUB FlechaSUB3
         GOSUB SubM33
      END IF
   ELSE
      Nada
   END IF
   FOR x = 1 TO 37
      Dato(x) = ""
   NEXT x
RETURN

FlechaPRINC3:
   COLOR 0, 7
   LOCATE 8, 11: PRINT "┤";: COLOR 4, 7: PRINT "  MENU PRICIPAL "; TAB(28);: COLOR 0, 7
   LOCATE 7, 10: PRINT "▀┌────────────────┬─┐▀"
   LOCATE 9, 11: PRINT "└────────────────┴─┘"
   LOCATE 8, 28: PRINT "│";
   IF Desplega = 1 THEN
      PRINT "";
   ELSEIF Desplega > 1 AND Desplega < Des(PRINC, PRINC).MaxIt THEN
      PRINT "";
   ELSEIF Desplega = Des(PRINC, PRINC).MaxIt THEN
      PRINT "";
   END IF
   PRINT "├"
RETURN

FlechaSUB3:
   COLOR 0, 7
   LOCATE 10, 42 + Des(PRINC, SubAct).MaxCol - 3: PRINT "┤";
   IF SubMIt = 1 THEN
      PRINT "";
   ELSEIF SubMIt > 1 AND SubMIt < Des(SubAct, PRINC).MaxIt THEN
      PRINT "";
   ELSEIF SubMIt = Des(SubAct, PRINC).MaxIt THEN
      PRINT "";
   END IF
   PRINT "├"
RETURN

Partes:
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
   COLOR 15, 0
   FOR i = 1 TO 3: LOCATE i, 1: PRINT STRING$(80, "░"): NEXT i
   COLOR 8, 7: LOCATE 2, 29: PRINT "   ÆLQUI∩DεX DεLUXε   "
   LOCATE 4: COLOR 15, 0
   PRINT "───────────────";
   COLOR 7: PRINT "───────────────";: COLOR 8
   PRINT "──────────────────";: COLOR 7: PRINT "─────────────────";: COLOR 15
   PRINT "───────────────"
RETURN


SUB Accion (Ac$)
LOCATE 2, 2: COLOR 0, 7: PRINT " "; Ac$; " "
IF Ac$ = "Clear" THEN COLOR 15, 0: LOCATE 2, 2: PRINT STRING$(25, "░")
END SUB

SUB Barra (Ren$(), MinRen, MaxRen, StartCol, EndCol, Extra$())

Max = UBOUND(Ren$)
Cambio = SI
WHILE Cambio = SI AND Max >= 1
   Cambio = NO
   FOR Contrato = 2 TO Max
      IF Ren$(Contrato - 1) > Ren$(Contrato) THEN
         SWAP Ren$(Contrato - 1), Ren$(Contrato)
         FOR ExtraNumero = 1 TO 6
            SWAP Extra$(Contrato - 1, ExtraNumero), Extra$(Contrato, ExtraNumero)
         NEXT ExtraNumero
         Cambio = SI
      END IF
   NEXT Contrato
   Max = Max - 1
WEND

Actual = 1
Ren = MinRen
Primero = 1
Ultimo = MaxRen - MinRen + 1
IF Ultimo > UBOUND(Ren$) THEN Ultimo = UBOUND(Ren$)

Arriba$ = CHR$(0) + CHR$(72)
Abajo$ = CHR$(0) + CHR$(80)
Home$ = CHR$(0) + CHR$(71)
End$ = CHR$(0) + CHR$(79)
F1$ = CHR$(0) + CHR$(59)
F10$ = CHR$(0) + CHR$(68)

FOR i = UBOUND(Ren$) TO LBOUND(Ren$) STEP -1
   IF Ren$(i) <> "" THEN EXIT FOR
NEXT

Total = i

DO
   DO
      Tec$ = INKEY$
      COLOR 7, 0
      Cont = MinRen
     
      FOR i = Primero TO Ultimo
         IF i <> Actual THEN LOCATE Cont, StartCol: PRINT " "; Ren$(i); TAB(EndCol);
         Cont = Cont + 1
      NEXT i
      COLOR 0, 7: LOCATE Ren, StartCol, 0: PRINT " "; Ren$(Actual); TAB(EndCol);
  
   LOOP UNTIL Tec$ = Abajo$ OR Tec$ = Arriba$ OR Tec$ = CHR$(27) OR Tec$ = CHR$(13) OR Tec$ = Home$ OR Tec$ = End$

   SELECT CASE Tec$
      CASE Abajo$
         IF Actual <> Total THEN
            IF Ren = MaxRen THEN Primero = Primero + 1: Ultimo = Ultimo + 1: Ren = Ren - 1
            Actual = Actual + 1
            Ren = Ren + 1
         END IF
      CASE Arriba$
         IF Actual <> 1 THEN
            IF Ren = MinRen THEN Primero = Primero - 1: Ultimo = Ultimo - 1: Ren = Ren + 1
            Actual = Actual - 1
            Ren = Ren - 1
         END IF
      CASE CHR$(27): COLOR 7, 0: WHILE INKEY$ <> "": WEND: EXIT SUB
      CASE CHR$(13): IF Extra$(1, 1) <> "NOENTER" THEN GOSUB Amplia
   END SELECT
LOOP

Amplia:
   Nombre$ = LEFT$(Ren$(Actual), 42)
   Direc$ = MID$(Ren$(Actual), 44, 25)
   Telef$ = RIGHT$(Ren$(Actual), 8)
   SELECT CASE Extra$(Actual, 1)
      CASE "PROP"
         Recuadro 16, 64, 9, 17, 15, 0, EXPLODE
         LOCATE 10, 18:  PRINT Nombre$
         COLOR 15, 0: LOCATE 11, 16: PRINT "╟───────────────────────────────────────────────╢": COLOR 7
         LOCATE 12, 18: PRINT "Dirección       : "; Direc$
         LOCATE 13, 18: PRINT "Teléfono        : "; Telef$
         LOCATE 14, 18: PRINT "Código Postal   : "; Extra$(Actual, 4)
         LOCATE 15, 18: PRINT "Localidad       : "; Extra$(Actual, 5)
         LOCATE 16, 18: PRINT "Número Carpeta  : "; Extra$(Actual, 6)
      CASE "GARA"
         Recuadro 16, 64, 8, 18, 15, 0, EXPLODE
         LOCATE 9, 18:   PRINT Nombre$
         COLOR 15, 0: LOCATE 10, 16: PRINT "╟───────────────────────────────────────────────╢": COLOR 7
         LOCATE 11, 18: PRINT "Dirección       : "; Direc$
         LOCATE 12, 18: PRINT "Teléfono        : "; Telef$
         LOCATE 13, 18: PRINT "Código Postal   : "; Extra$(Actual, 4)
         LOCATE 14, 18: PRINT "Localidad       : "; Extra$(Actual, 5)
         LOCATE 15, 18: PRINT "Dir. Prop. Gar. : "; Extra$(Actual, 2)
         LOCATE 16, 18: PRINT "Loc. Prop. Gar. : "; Extra$(Actual, 3)
         LOCATE 17, 18: PRINT "Número Carpeta  : "; Extra$(Actual, 6)
      CASE "VEN"
         Recuadro 16, 64, 7, 19, 15, 0, EXPLODE
         LOCATE 8, 18:  PRINT "  Propietario "
         COLOR 15, 0: LOCATE 9, 16: PRINT "╟───────────────────────────────────────────────╢": COLOR 7
         LOCATE 10, 18: PRINT "Nombre          : "; LEFT$(Nombre$, 16);
         LOCATE 11, 18: PRINT "Dirección       : "; Extra$(Actual, 3)
         LOCATE 12, 18: PRINT "Teléfono        : "; Extra$(Actual, 4)
         COLOR 15, 0: LOCATE 13, 16: PRINT "╟───────────────────────────────────────────────╢": COLOR 7
         LOCATE 14, 18: PRINT "   Inquilino   "
         COLOR 15, 0: LOCATE 15, 16: PRINT "╟───────────────────────────────────────────────╢": COLOR 7
         LOCATE 16, 18: PRINT "Nombre          : "; RIGHT$(Nombre$, 6) + LEFT$(Direc$, 10)
         LOCATE 17, 18: PRINT "Dirección       : "; Extra$(Actual, 5)
         LOCATE 18, 18: PRINT "Teléfono        : "; Extra$(Actual, 6)
      CASE ELSE
         Recuadro 16, 64, 7, 18, 15, 0, EXPLODE
         LOCATE 8, 18:   PRINT Nombre$
         COLOR 15, 0: LOCATE 9, 16: PRINT "╟───────────────────────────────────────────────╢": COLOR 7
         LOCATE 10, 18: PRINT "Dirección       : "; Direc$
         LOCATE 11, 18: PRINT "Teléfono        : "; Telef$
         LOCATE 12, 18: PRINT "Código Postal   : "; Extra$(Actual, 4)
         LOCATE 13, 18: PRINT "Localidad       : "; Extra$(Actual, 5)
         LOCATE 14, 18: PRINT "Hor. de Trabajo : "; Extra$(Actual, 1)
         LOCATE 15, 18: PRINT "Dir. del Trabajo: "; Extra$(Actual, 2)
         LOCATE 16, 18: PRINT "Tel. del Trabajo: "; Extra$(Actual, 3)
         LOCATE 17, 18: PRINT "Número Carpeta  : "; Extra$(Actual, 6)
      END SELECT
   SLEEP
  
   WHILE INKEY$ <> "": WEND
  
   IF MaxRen - MinRen > Total THEN
      FOR RenLimpiar = MinRen + Ultimo TO 19
         LOCATE RenLimpiar, 1: PRINT STRING$(80, " ")
      NEXT RenLimpiar
   END IF
RETURN

AYUDA:
END SUB

SUB CLRALT
IF MenuTipo = 1 OR MenuTipo = 3 THEN
   COLOR 8, 7
   LOCATE 5, 1
   PRINT "   ontratos    ecibos    istados    pciones    ackups    alir             yuda  "
   COLOR 0, 7
   LOCATE 5, 3: PRINT "C"
   LOCATE 5, 15: PRINT "R"
   LOCATE 5, 25: PRINT "L"
   LOCATE 5, 36: PRINT "O"
   LOCATE 5, 47: PRINT "B"
   LOCATE 5, 57: PRINT "S"
   LOCATE 5, 74: PRINT "A"
END IF
END SUB

SUB CLRMNU
COLOR 0, 0
IF Mnu <> SALIR THEN
   FOR i = 1 TO Menu(Mnu).MaxIt + 2
       LOCATE 5 + i, Menu(Mnu).Col1 - 1: PRINT STRING$(Menu(Mnu).Col2 - Menu(Mnu).Col1 + 3, " ")
   NEXT i
END IF
END SUB

SUB Ejecuta
IF (Mnu = CONTRATOS AND MenuIt = 1 AND MenuEst = SI) OR (SubAct = CONTRATOS AND SubMIt = 1) THEN CrearContrato
IF (Mnu = CONTRATOS AND MenuIt = 2 AND MenuEst = SI) OR (SubAct = CONTRATOS AND SubMIt = 2) THEN ModificarContrato
IF (Mnu = CONTRATOS AND MenuIt = 3 AND MenuEst = SI) OR (SubAct = CONTRATOS AND SubMIt = 3) THEN BorrarContrato

'IF (Mnu = OPCION AND MenuIt = 2 AND MenuEst = SI) OR (SubAct = OPCION AND SubMIt = 2) THEN Titulos
IF (Mnu = OPCION AND MenuIt = 1 AND MenuEst = SI) OR (SubAct = OPCION AND SubMIt = 1) THEN Notas
IF (Mnu = OPCION AND MenuIt = 2 AND MenuEst = SI) OR (SubAct = OPCION AND SubMIt = 2) THEN CambiarCols SI
IF (Mnu = OPCION AND MenuIt = 3 AND MenuEst = SI) OR (SubAct = OPCION AND SubMIt = 3) THEN GOSUB Register
IF (Mnu = OPCION AND MenuIt = 4 AND MenuEst = SI) OR (SubAct = OPCION AND SubMIt = 4) THEN ActualizarPun
IF (Mnu = OPCION AND MenuIt = 5 AND MenuEst = SI) OR (SubAct = OPCION AND SubMIt = 5) THEN GOSUB Register

IF (Mnu = LISTADOS AND MenuIt = 1 AND MenuEst = SI) OR (SubAct = LISTADOS AND SubMIt = 1) THEN ListadoPropietarios
IF (Mnu = LISTADOS AND MenuIt = 2 AND MenuEst = SI) OR (SubAct = LISTADOS AND SubMIt = 2) THEN ListadoInquilinos
IF (Mnu = LISTADOS AND MenuIt = 3 AND MenuEst = SI) OR (SubAct = LISTADOS AND SubMIt = 3) THEN ListadoGarantes
IF (Mnu = LISTADOS AND MenuIt = 4 AND MenuEst = SI) OR (SubAct = LISTADOS AND SubMIt = 4) THEN GOSUB Register
IF (Mnu = LISTADOS AND MenuIt = 5 AND MenuEst = SI) OR (SubAct = LISTADOS AND SubMIt = 5) THEN GOSUB Register

IF (Mnu = RECIBOS AND MenuIt = 1 AND MenuEst = SI) OR (SubAct = RECIBOS AND SubMIt = 1) THEN Moneda$ = "PESOS": RecibosPropietarios
IF (Mnu = RECIBOS AND MenuIt = 2 AND MenuEst = SI) OR (SubAct = RECIBOS AND SubMIt = 2) THEN Moneda$ = "PESOS": RecibosInquilinos
IF (Mnu = RECIBOS AND MenuIt = 3 AND MenuEst = SI) OR (SubAct = RECIBOS AND SubMIt = 3) THEN Moneda$ = "DOLARES": RecibosPropietarios
IF (Mnu = RECIBOS AND MenuIt = 4 AND MenuEst = SI) OR (SubAct = RECIBOS AND SubMIt = 4) THEN Moneda$ = "DOLARES": RecibosInquilinos
IF (Mnu = RECIBOS AND MenuIt = 5 AND MenuEst = SI) OR (SubAct = RECIBOS AND SubMIt = 5) THEN RecibosUnitarios

IF (Mnu = BACKUPS AND MenuIt = 1 AND MenuEst = SI) OR (SubAct = BACKUPS AND SubMIt = 1) THEN GOSUB Register
IF (Mnu = BACKUPS AND MenuIt = 2 AND MenuEst = SI) OR (SubAct = BACKUPS AND SubMIt = 2) THEN GOSUB Register

IF (Mnu = AYUDA AND MenuIt = 1 AND MenuEst = SI) OR (SubAct = SALIR AND SubMIt = 1) THEN AyudaGral
IF (Mnu = AYUDA AND MenuIt = 2 AND MenuEst = SI) OR (SubAct = SALIR AND SubMIt = 2) THEN Acerca

EXIT SUB

Register:
Recuadro 9, 71, 12, 16, 8, 7, SI
COLOR 31, 0
LOCATE 13, 11: PRINT "   REGISTRESE YA   -   REGISTRESE YA   -   REGISTRESE YA   ": COLOR 4, 7
LOCATE 14, 11: PRINT "Esta opción esta disponible sólo para versiones Registradas": COLOR 31, 0
LOCATE 15, 11: PRINT "   REGISTRESE YA   -   REGISTRESE YA   -   REGISTRESE YA   "
SOUND 200, 2
SLEEP
WHILE INKEY$ <> "": WEND
Recuadro 23, 65, 13, 15, 0, 0, SI
Estrellas
RETURN
END SUB

SUB Estrellas
COLOR 7, 0
VIEW PRINT 6 TO 19: CLS : VIEW PRINT 1 TO 25

FOR x = 1 TO 4
   IF x = 1 THEN COLOR 15, 0 ELSE COLOR 7, 0
 
   SELECT CASE x
      CASE 1: Char$ = "·": CASE 2: Char$ = "∙"
      CASE 3: Char$ = "·": CASE 4: Char$ = "∙"
   END SELECT
 
   FOR i = 1 TO 20
      Row = FIX(RND * 13 + 7)
      Col = FIX(RND * 79 + 1)
      LOCATE Row, Col: PRINT Char$
   NEXT i
NEXT x
END SUB

SUB HacerMenu
Recuadro 10, 31, 7, 16, 0, 7, SI
COLOR 0, 7
FOR It = 1 TO 7
   LOCATE 8 + It, 11: PRINT DesIt(PRINC, It)
NEXT It

WHILE INKEY$ <> "": WEND
SubMIt = 1
SubAct = 0
Desplega = 1
GOSUB FlechaPRINC1

DO
   Es$ = UCASE$(INKEY$)
  
   SELECT CASE Es$
      CASE CHR$(13)
            IF SubAct = 0 THEN
               SubAct = Desplega
               IF SubAct <> 7 THEN Recuadro 40, 42 + Des(PRINC, SubAct).MaxCol, 10, 10 + Des(SubAct, PRINC).MaxIt + 1, 0, 7, SI
               GOSUB SubM2
               DAnt = Desplega
            ELSE
               Ejecuta
               GOSUB PrintDos1
               END IF
     
      CASE CHR$(27)
         IF SubAct <> PRINC THEN
            Desplega = DAnt
            Recuadro 40, 42 + Des(PRINC, SubAct).MaxCol, 10, 10 + Des(SubAct, PRINC).MaxIt + 1, 0, 0, SI
            SubAct = PRINC: SubMIt = 1
         END IF
      CASE CHR$(0) + CHR$(72)
         IF SubAct = 0 AND Desplega <> 1 THEN
            Desplega = Desplega - 1
            Cambio = SI
         ELSEIF SubAct <> 0 AND SubMIt <> 1 THEN
            SubMIt = SubMIt - 1
            Cambio = SI
         END IF
     
      CASE CHR$(0) + CHR$(80)
         IF SubAct = 0 AND Desplega <> Des(SubAct, PRINC).MaxIt THEN
            Desplega = Desplega + 1
            Cambio = SI
         ELSEIF SubAct <> 0 AND SubMIt <> Des(SubAct, PRINC).MaxIt THEN
            SubMIt = SubMIt + 1
            Cambio = SI
         END IF
   END SELECT

   IF Cambio = SI THEN Cambio = NO: IF SubAct = 0 THEN GOSUB PRINC2 ELSE GOSUB SubM2
 
   IF SubAct = 0 THEN
      LOCATE 8 + Desplega, 11
      COLOR 15, 0
      PRINT DesIt(PRINC, Desplega)
   ELSE
      LOCATE 10 + SubMIt, 41
      COLOR 15, 0
      PRINT DesIt(SubAct, SubMIt)
      IF SubMIt > Des(SubAct, PRINC).MaxIt THEN SubMIt = Des(SubAct, PRINC).MaxIt
      IF SubMIt = 0 THEN SubMIt = 1
   END IF
 
   IF SubAct = 7 THEN COLOR 7, 0: CLS : END

LOOP

PRINC2:
COLOR 0, 7
FOR It = 1 TO 7
   LOCATE 8 + It, 11: PRINT DesIt(PRINC, It)
NEXT It
GOSUB FlechaPRINC1
RETURN

SubM2:
COLOR 0, 7
FOR It = 1 TO Des(SubAct, PRINC).MaxIt
   LOCATE 10 + It, 41: PRINT DesIt(SubAct, It)
NEXT It
GOSUB FlechaSUB1
RETURN

PrintDos1:
   Recuadro 10, 31, 7, 16, 0, 7, SI
   Recuadro 40, 42 + Des(PRINC, SubAct).MaxCol, 10, 10 + Des(SubAct, PRINC).MaxIt + 1, 0, 7, SI
   Desplega = DAnt
   GOSUB PRINC2
   GOSUB SubM2
   LOCATE 8 + Desplega, 11
   COLOR 15, 0
   PRINT DesIt(PRINC, Desplega)

RETURN

FlechaPRINC1:
   LOCATE 7, 11: PRINT "┤";: COLOR 4: PRINT "  MENU PRICIPAL "; TAB(28);: COLOR 0, 7
   LOCATE 6, 10: PRINT "▀┌────────────────┬─┐▀"
   LOCATE 8, 11: PRINT "└────────────────┴─┘"
   LOCATE 7, 28: PRINT "│";
   IF Desplega = 1 THEN
      PRINT "";
   ELSEIF Desplega > 1 AND Desplega < Des(PRINC, PRINC).MaxIt THEN
      PRINT "";
   ELSEIF Desplega = Des(PRINC, PRINC).MaxIt THEN
      PRINT "";
   END IF
   PRINT "├"
RETURN

FlechaSUB1:
   LOCATE 10, 42 + Des(PRINC, SubAct).MaxCol - 3: PRINT "┤";
   IF SubMIt = 1 THEN
      PRINT "";
   ELSEIF SubMIt > 1 AND SubMIt < Des(SubAct, PRINC).MaxIt THEN
      PRINT "";
   ELSEIF SubMIt = Des(SubAct, PRINC).MaxIt THEN
      PRINT "";
   END IF
   PRINT "├"
RETURN
END SUB

SUB Intro (TEXTO$, Tam, Col$, Var$)
TEXTO = VAL(LEFT$(Col$, 2))
Fondo = VAL(MID$(Col$, 3, 2))
ITexto = VAL(MID$(Col$, 5, 2))
IFondo = VAL(MID$(Col$, 7, 2))
Row = VAL(MID$(Col$, 9, 2))
Colu = VAL(RIGHT$(Col$, 2))
Tcol = Colu + LEN(TEXTO$)

COLOR TEXTO, Fondo
LOCATE Row, Colu: PRINT TEXTO$;
LOCATE Row, Tcol, 1
COLOR ITexto, IFondo

DO
   LOCATE Row, Tcol + LEN(Var$): COLOR ITexto, IFondo: PRINT TAB(Tcol + Tam + 1);: COLOR ITexto, IFondo
   LOCATE Row, Tcol: PRINT Var$;
   DO
      Char$ = INKEY$
   LOOP UNTIL Char$ <> ""
   SELECT CASE Char$
      CASE CHR$(13): COLOR 7, IFondo: LOCATE , , 0: EXIT SUB
      CASE CHR$(8), CHR$(0) + CHR$(75): IF LEN(Var$) <> 0 THEN Var$ = LEFT$(Var$, LEN(Var$) - 1)
      CASE CHR$(0) + CHR$(80): Pulso = DN: LOCATE , , 0: EXIT SUB
      CASE CHR$(0) + CHR$(72): Pulso = UP: LOCATE , , 0: EXIT SUB
      CASE CHR$(27): Pulso = ESC: EXIT SUB
      CASE ELSE: IF LEN(Var$) <= Tam - 1 THEN Var$ = Var$ + Char$
   END SELECT
LOOP
END SUB

SUB IntroFecha (TEXTO$, Var$, Row, Col)

IF RIGHT$(TEXTO$, 1) <> "|" THEN
   COLOR 5, 7
   LOCATE Row, Col, 1: PRINT TEXTO$
   LenTex = Col + LEN(TEXTO$)
   TamAnt = -1
   Tam = 0
   COLOR 8, 7
   LOCATE Row, LenTex + 2: PRINT "/"
   LOCATE Row, LenTex + 5: PRINT "/"

   DO
      IF TamAnt <> Tam THEN COLOR 0, 7: LOCATE Row, LenTex: PRINT Var$; " ";: LOCATE Row, LenTex + LEN(Var$)
      TamAnt = Tam

      IF LEN(Var$) = 2 THEN Var$ = Var$ + "/": Tam = Tam + 1
      IF LEN(Var$) = 5 THEN Var$ = Var$ + "/": Tam = Tam + 1
     
      LOCATE Row, LenTex + LEN(Var$)

      Char$ = INKEY$
      SELECT CASE Char$
         CASE CHR$(27): Pulso = ESC: LOCATE , , 0: EXIT SUB
         CASE CHR$(13): LOCATE , , 0: EXIT SUB
         CASE CHR$(0) + CHR$(80): LOCATE , , 0: Pulso = DN: EXIT SUB
         CASE CHR$(0) + CHR$(72): LOCATE , , 0: Pulso = UP: EXIT SUB
         CASE CHR$(8)
            IF RIGHT$(Var$, 1) <> "/" THEN
               IF LEN(Var$) <> 0 THEN Var$ = LEFT$(Var$, LEN(Var$) - 1): Tam = Tam + 1
            ELSE
               IF LEN(Var$) <> 0 THEN Var$ = LEFT$(Var$, LEN(Var$) - 2): Tam = Tam + 1
            END IF
         CASE ELSE: IF LEN(Var$) <= 7 AND INSTR("0123456789", Char$) <> 0 AND Char$ <> "" THEN Var$ = Var$ + Char$: Tam = Tam + 1
      END SELECT
   LOOP

ELSE
   TEXTO$ = LEFT$(TEXTO$, LEN(TEXTO$) - 1)
   COLOR 5, 7
   LOCATE Row, Col, 1: PRINT TEXTO$
   LenTex = Col + LEN(TEXTO$)
   TamAnt = -1
   Tam = 0
   COLOR 8, 7
   LOCATE Row, LenTex + 2: PRINT "/"

   DO
      IF TamAnt <> Tam THEN COLOR 0, 7: LOCATE Row, LenTex: PRINT Var$; " ";: LOCATE Row, LenTex + LEN(Var$)
      TamAnt = Tam

      IF LEN(Var$) = 2 THEN Var$ = Var$ + "/": Tam = Tam + 1
    
      LOCATE Row, LenTex + LEN(Var$)

      Char$ = INKEY$
      SELECT CASE Char$
         CASE CHR$(13): LOCATE , , 0: EXIT SUB
         CASE CHR$(0) + CHR$(80): Pulso = DN: EXIT SUB
         CASE CHR$(0) + CHR$(72): Pulso = UP: EXIT SUB
         CASE CHR$(27): Pulso = ESC: LOCATE , , 0: EXIT SUB
         CASE CHR$(8)
            IF RIGHT$(Var$, 1) <> "/" THEN
               IF LEN(Var$) <> 0 THEN Var$ = LEFT$(Var$, LEN(Var$) - 1): Tam = Tam + 1
            ELSE
               IF LEN(Var$) <> 0 THEN Var$ = LEFT$(Var$, LEN(Var$) - 2): Tam = Tam + 1
            END IF
         CASE ELSE: IF LEN(Var$) <= 4 AND INSTR("0123456789", Char$) <> 0 AND Char$ <> "" THEN Var$ = Var$ + Char$: Tam = Tam + 1
      END SELECT
   LOOP
END IF
END SUB

SUB IntroNum (TEXTO$, Tama, Var$, Row, Col)

COLOR 5, 7
IF Tama > 1000 THEN Letra = 15 ELSE Letra = 0

LOCATE Row, Col, 1: PRINT TEXTO$
IF Tama > 1000 THEN Tama = Tama / 1000
LenTex = Col + LEN(TEXTO$)
TamAnt = -1
Tam = 0

DO
   IF LEFT$(TEXTO$, 8) = "Comisión" OR LEFT$(TEXTO$, 3) = "Pun" THEN
      IF TamAnt <> Tam THEN COLOR Letra, 7: LOCATE Row, LenTex: PRINT Var$; "% ";: LOCATE Row, LenTex + LEN(Var$)
   ELSE
      IF TamAnt <> Tam THEN COLOR Letra, 7: LOCATE Row, LenTex: PRINT Var$; " ";: LOCATE Row, LenTex + LEN(Var$)
   END IF
   TamAnt = Tam
 
   Char$ = INKEY$
   SELECT CASE Char$
      CASE CHR$(13): LOCATE , , 0: EXIT SUB
      CASE CHR$(0) + CHR$(80): LOCATE , , 0: Pulso = DN: EXIT SUB
      CASE CHR$(0) + CHR$(72): LOCATE , , 0: Pulso = UP: EXIT SUB
      CASE CHR$(27): Pulso = ESC: EXIT SUB
      CASE CHR$(8): IF LEN(Var$) <> 0 THEN Var$ = LEFT$(Var$, LEN(Var$) - 1): Tam = Tam - 1
      CASE ELSE
         IF LEN(Var$) <= Tama - 1 AND INSTR("0123456789", Char$) <> 0 AND Char$ <> "" THEN
            Var$ = Var$ + Char$
            Tam = Tam + 1
         END IF
   END SELECT
LOOP

END SUB

SUB IntroTel (TEXTO$, Var$, Row, Col)

COLOR 5, 7
LOCATE Row, Col, 1: PRINT TEXTO$
LenTex = Col + LEN(TEXTO$)
COLOR 0, 7: LOCATE Row, LenTex + 3: PRINT "-"
TamAnt = -1
Tam = 0


DO
   IF TamAnt <> Tam THEN COLOR 0, 7: LOCATE Row, LenTex: PRINT Var$; " ";: LOCATE Row, LenTex + LEN(Var$)
   TamAnt = Tam
   IF LEN(Var$) = 3 THEN Var$ = Var$ + "-": Tam = Tam + 1
  
   Char$ = INKEY$
   SELECT CASE Char$
      CASE CHR$(13): LOCATE , , 0: EXIT SUB
      CASE CHR$(0) + CHR$(80): LOCATE , , 0: Pulso = DN: EXIT SUB
      CASE CHR$(0) + CHR$(72): LOCATE , , 0: Pulso = UP: EXIT SUB
      CASE CHR$(27): Pulso = ESC: EXIT SUB
      CASE CHR$(8)
         IF RIGHT$(Var$, 1) <> "-" THEN
            IF LEN(Var$) <> 0 THEN Var$ = LEFT$(Var$, LEN(Var$) - 1): Tam = Tam - 1
         ELSE
            IF LEN(Var$) <> 0 THEN Var$ = LEFT$(Var$, LEN(Var$) - 2): Tam = Tam - 2
         END IF
      CASE ELSE
         IF LEN(Var$) <= 7 AND INSTR("0123456789", Char$) <> 0 AND Char$ <> "" THEN
            Var$ = Var$ + Char$
            Tam = Tam + 1
         END IF
   END SELECT
LOOP


END SUB

SUB Mensaje (Men$, Letra, Fondo, R)
Largo = LEN(Men$) + 6
DIM Char(3 * Largo)
DIM Colo(3 * Largo)

StartCol = 40 - Largo / 2

FOR Posi = 1 TO 3 * Largo
   IF Posi < Largo * 2 THEN RowAdic = 1
   IF Posi > Largo AND Posi < Largo * 2 THEN RowAdic = 2
   IF Posi > Largo * 2 THEN RowAdic = 3
   ColAdic = Posi - ((RowAdic - 1) * Largo)
   Colo(Posi) = SCREEN(R + RowAdic, StartCol + ColAdic, 1)
   Char(Posi) = SCREEN(R + RowAdic, StartCol + ColAdic)
NEXT Posi

SOUND 200, 3
Recuadro StartCol + 2, 40 + Largo / 2 - 1, R + 1, R + 3, Letra, Fondo, SI
COLOR Letra, Fondo
LOCATE R + 2, StartCol + 4: PRINT Men$
SLEEP 2
RowAdic = 0
ColAdic = 0

FOR Posi = 1 TO 3 * Largo
   IF Posi < Largo * 2 THEN RowAdic = 1
   IF Posi > Largo AND Posi < Largo * 2 THEN RowAdic = 2
   IF Posi > Largo * 2 THEN RowAdic = 3
   ColAdic = Posi - ((RowAdic - 1) * Largo)
   Letra = Colo(Posi) MOD 16
   Fondo = (Colo(Posi) - Letra) / 16
   COLOR Letra, Fondo
   LOCATE R + RowAdic, StartCol + ColAdic: PRINT CHR$(Char(Posi))
NEXT Posi
ERASE Colo
ERASE Char
WHILE INKEY$ <> "": WEND
END SUB

SUB MenuP
COLOR 15, 0
FOR i = 1 TO 3: PRINT STRING$(80, "░"): NEXT i
COLOR 8, 7: LOCATE 2, 29: PRINT "   ÆLQUI∩DεX DεLUXε   "
LOCATE 4: COLOR 15, 0
PRINT "───────────────";
COLOR 7: PRINT "───────────────";: COLOR 8
PRINT "──────────────────";: COLOR 7: PRINT "─────────────────";: COLOR 15
PRINT "───────────────"
COLOR 15, 0
LOCATE 20
PRINT "───────────────";
COLOR 7: PRINT "───────────────";: COLOR 8
PRINT "──────────────────";: COLOR 7: PRINT "─────────────────";: COLOR 15
PRINT "───────────────"
FOR i = 21 TO 23: PRINT STRING$(80, "░"): NEXT i
COLOR 0, 7
Estrellas
END SUB

SUB Nada
CLRALT
IF MenuTipo <> 2 THEN
   COLOR 7, 0
   SELECT CASE Mnu
      CASE CONTRATOS: LOCATE 5, Menu(Mnu).Col1 + 1: PRINT "ontratos ": COLOR 15: LOCATE 5, Menu(Mnu).Col1 - 1: PRINT " C": COLOR 7, 0
      CASE RECIBOS: LOCATE 5, Menu(Mnu).Col1 + 1: PRINT "ecibos ": COLOR 15: LOCATE 5, Menu(Mnu).Col1 - 1: PRINT " R": COLOR 7, 0
      CASE LISTADOS: LOCATE 5, Menu(Mnu).Col1 + 1: PRINT "istados ": COLOR 15: LOCATE 5, Menu(Mnu).Col1 - 1: PRINT " L": COLOR 7, 0
      CASE OPCION: LOCATE 5, Menu(Mnu).Col1 + 1: PRINT "pciones ": COLOR 15: LOCATE 5, Menu(Mnu).Col1 - 1: PRINT " O": COLOR 7, 0
      CASE BACKUPS: LOCATE 5, Menu(Mnu).Col1 + 1: PRINT "ackups ": COLOR 15: LOCATE 5, Menu(Mnu).Col1 - 1: PRINT " B": COLOR 7, 0
      CASE SALIR: LOCATE 5, Menu(Mnu).Col1 + 2: PRINT "alir ": COLOR 15: LOCATE 5, Menu(Mnu).Col1: PRINT " S": COLOR 7, 0
      CASE AYUDA: LOCATE 5, 75: PRINT "yuda ": COLOR 15: LOCATE 5, 73: PRINT " A": COLOR 7, 0
   END SELECT
END IF
END SUB

SUB Recuadro (Col1, Col2, Row1, Row2, Letra, Fondo, Modo)
COLOR Letra, Fondo
Ro1 = Row1 + (Row2 - Row1) / 2
Ro2 = Row2 - (Row2 - Row1) / 2
Co1 = Col1 + (Col2 - Col1) / 2
Co2 = Col2 - (Col2 - Col1) / 2

IF Modo = EXPLODE THEN
   WHILE Co2 <= Col2 - 6 AND Ro2 <> Row2 AND Ro1 <> Row1
      FOR Esp# = 1 TO 500: NEXT Esp#
      Ro1 = Ro1 - 1
      Ro2 = Ro2 + 1
      Co1 = Co1 - 5
      Co2 = Co2 + 5
      LOCATE Ro1, Co1: PRINT "╔";
      LOCATE Ro1, Co2: PRINT "╗";
      LOCATE Ro2, Co1: PRINT "╚";
      LOCATE Ro2, Co2: PRINT "╝";

      FOR i = Co1 + 1 TO Co2 - 1
         LOCATE Ro1, i: PRINT "═"
         LOCATE Ro2, i: PRINT "═"
      NEXT i

      FOR i = Ro1 + 1 TO Ro2 - 1
         LOCATE i, Co1 - 1: PRINT "║"
         LOCATE i, Co2: PRINT "║"
      NEXT i
      FOR Fill = Ro1 + 1 TO Ro2 - 1
         LOCATE Fill, Co1 + 1: PRINT STRING$(Co2 - Co1 - 1, " ")
      NEXT Fill
   WEND
  
   LOCATE Row1, Col1 - 1:
   COLOR 0, Fondo: PRINT "▌";: COLOR Letra, Fondo: PRINT "╔";
   LOCATE Row1, Col2
   PRINT "╗";: COLOR 0, Fondo: PRINT "▐"
   LOCATE Row2, Col1 - 1
   COLOR 0, Fondo: PRINT "▌";: COLOR Letra, Fondo: PRINT "╚";
   LOCATE Row2, Col2
   PRINT "╝";: COLOR 0, Fondo: PRINT "▐"

   COLOR Letra, Fondo
   FOR i = Col1 + 1 TO Col2 - 1
      LOCATE Row1, i: PRINT "═"
      LOCATE Row2, i: PRINT "═"
   NEXT i

   FOR i = Row1 + 1 TO Row2 - 1
      LOCATE i, Col1 - 1: COLOR 0, Fondo: PRINT "▌";: COLOR Letra, Fondo: PRINT "║"
      LOCATE i, Col2: PRINT "║";: COLOR 0, Fondo: PRINT "▐";
   NEXT i

   COLOR Letra, Fondo
   FOR Fill = Row1 + 1 TO Row2 - 1
      LOCATE Fill, Col1 + 1: PRINT STRING$(Col2 - Col1 - 1, " ")
   NEXT Fill
   COLOR 7, 0

ELSEIF Modo = SI OR Modo = NO THEN
  
   LOCATE Row1, Col1 - 1:
   COLOR 0, Fondo: PRINT "▌";: COLOR Letra, Fondo: PRINT "┌";
   LOCATE Row1, Col2
   PRINT "┐";: COLOR 0, Fondo: PRINT "▐"
   LOCATE Row2, Col1 - 1
   COLOR 0, Fondo: PRINT "▌";: COLOR Letra, Fondo: PRINT "└";
   LOCATE Row2, Col2
   PRINT "┘";: COLOR 0, Fondo: PRINT "▐"

   FOR i = Col1 + 1 TO Col2 - 1
      LOCATE Row1, i: PRINT "─"
      LOCATE Row2, i: PRINT "─"
   NEXT i

   FOR i = Row1 + 1 TO Row2 - 1
      LOCATE i, Col1 - 1: COLOR 0, Fondo: PRINT "▌";: COLOR Letra, Fondo: PRINT "│"
      LOCATE i, Col2: PRINT "│";: COLOR 0, Fondo: PRINT "▐";
   NEXT i
  
   IF Modo = SI THEN
      FOR Fill = Row1 + 1 TO Row2 - 1
         LOCATE Fill, Col1 + 1: PRINT STRING$(Col2 - Col1 - 1, " ")
      NEXT Fill
   END IF
   COLOR 7, 0
END IF
END SUB