DECLARE FUNCTION BienLoc% (Loc$)
DECLARE SUB Copiar ()
DECLARE SUB CalidadRec ()
DECLARE FUNCTION ColorChk! ()
DECLARE SUB IntroNum (TEXTO$, Tama%, Var$, Row%, Col%)
DECLARE SUB Intro (TEXTO$, Tam%, Col$, Var$)
DECLARE SUB Rapida (Tex$)
DECLARE SUB Accion (Ac$)
DECLARE SUB Recuadro (Col1%, Col2%, Row1%, Row2%, Letra%, Fondo%, Modo%)
DECLARE SUB Estrellas ()
DECLARE SUB MenuP ()
DECLARE SUB ActualizarPun ()
DECLARE SUB CambiarCols (Modo%)
DECLARE SUB DefMenus ()
DECLARE SUB Titulos ()
DECLARE SUB InstRapida ()
DECLARE SUB InstPersona ()
DECLARE SUB Barra (Modo%, Porc%)
DEFINT A-Z
CLS : SCREEN 0: WIDTH 80

REM $DYNAMIC
CLEAR , , 32767

DIM SHARED PosiF, Tiempo, Locacion$, Pasada, SubAct$, NoLoc, Inst, HuboE
CONST SI = -1, NO = 0

TIMER ON
KEY(3) ON
KEY(1) ON
ON TIMER(1) GOSUB TiempoTimer
ON ERROR GOTO Errores
ON KEY(3) GOSUB Fin
ON KEY(1) GOSUB Ayuda
SubAct$ = "ST"

MenuP
COLOR 1, 3
 LOCATE 6, 4: PRINT "Hola!, Bienvenido al instalador de Alquindex DeLuxe 1.0."
 LOCATE 7, 4: PRINT "Existen dos tipos de instalación. Una es la Fácil y Rápida, y la  otra  es"
 LOCATE 8, 4: PRINT "la Personalizada. En el primer caso, se trata de automatizar lo más  posi_"
 LOCATE 9, 4: PRINT "ble la instalación, y con la menor intervención del usuario. En el segundo"
LOCATE 10, 4: PRINT "caso, el instalador hará  más preguntas  sobre la  configuración. Se reco_"
LOCATE 11, 4: PRINT "mienda la instalación Personalizada, para más  control, pero si  usted  no"
LOCATE 12, 4: PRINT "tiene la experiencia que cree necesaria, el primer caso no es una  mala e_"
LOCATE 13, 4: PRINT "lección."
LOCATE 16, 4: PRINT " Tipee P para Personalizada, o <ε∩TεR> para Rápida."

DO
   Tec$ = INKEY$
   SELECT CASE Tec$
      CASE CHR$(13): Inst = 1: EXIT DO
      CASE "P", "p": Inst = 2: EXIT DO
      CASE CHR$(0) + CHR$(59): GOSUB Ayuda
      CASE CHR$(27): COLOR 7, 0: CLS : END
   END SELECT
LOOP

IF Inst = 1 THEN InstRapida ELSE InstPersona
MenuP
COLOR 15, 3: LOCATE 12, 22: PRINT "Alquindex DeLuxe fué instalado con éxito"
SOUND 10000, 1: SOUND 5000, 1
WHILE INKEY$ <> "": WEND
SLEEP 3
SHELL LEFT$(Locacion$, 2)
CHDIR Locacion$
SHELL "CD " + Locacion$
COLOR 7, 0: CLS
LOCATE 1, 1: PRINT "Tipee ";: COLOR 15, 0
PRINT "ADL";: COLOR 7, 0
PRINT " y presione <ε∩TεR> para usar Alquindex DeLuxe."
IF ColorChk THEN PALETTE
END

Ayuda:
   IF SubAct$ = "" THEN RETURN
   SCREEN , , 1, 1
   MenuP
   Recuadro 2, 79, 5, 19, 3, 3, SI
   COLOR 0, 3
   LOCATE 5, 3: PRINT STRING$(76, "─")
   COLOR 1, 3

   SELECT CASE SubAct$
      CASE "CambiarCols"
         LOCATE 6, 3:  PRINT "Esta opción sólo esta disponible para los  Monitores a  color. Seleccione la"
         LOCATE 7, 3:  PRINT "paleta de colores a usar  en ADL, usando los  cursores , y  presionando la"
         LOCATE 8, 3:  PRINT "tecla <ε∩TεR> cuando este posesionado sobre los colores elegidos."
         LOCATE 10, 3: PRINT "Esta opción puede ser modificada  luego, accediendo a  ítem CAMBIAR COLORES,"
         LOCATE 11, 3: PRINT "del menú OPCIONES."
      CASE "Titulos"
         LOCATE 6, 3:  PRINT "Aquí ingrese el nombre de su inmobiliaria como lo explica el recuadro  ante_"
         LOCATE 7, 3:  PRINT "rior. El 'Nombre Corto', sería de, por Ejemplo:"
         LOCATE 9, 3:  PRINT "                     ' MNB Propiedades '"
         LOCATE 11, 3: PRINT " Mientras que el largo con Aclaraciones podría ser:"
         LOCATE 13, 3: PRINT " 'MNB Propiedades. Av. Alquindex 1995, Teléfono: XXX-XXX, Código P.: XXXX'"
         LOCATE 15, 3: PRINT "Tenga en cuenta que este último saldrá al encabezamiento de los recibos."
      CASE "DefMenus"
         LOCATE 6, 3:  PRINT "Existen dos tipos de menú en Alquindex Deluxe. El Descolgable y el Fijo."
         LOCATE 8, 3:  PRINT "El Fijo, como su nombre lo indica, siempre está visible, y se accede a  este"
         LOCATE 9, 3:  PRINT "por medio de los cursores ."
         LOCATE 10, 3: PRINT "El Descolgable, presenta sólo una Barra en la parte superior de la pantalla."
         LOCATE 11, 3: PRINT "A este se accede pulsando la tecla ALT, y todos los cursores de dirección."
         LOCATE 13, 3: PRINT "Para obtener información detallada sobre el  uso de los  mismos, consulte el"
         LOCATE 14, 3: PRINT "capítulo: 'Introducción al Alquindex DeLuxe', una vez instalado el programa."
         LOCATE 15, 3: PRINT "Para acceder, presione CTRL + F1 simultaneamente, F1 al comienzo de ADL."
      CASE "CalidadRec"
         LOCATE 6, 3:  PRINT "Cada Recibo puede salir con una calidad diferente. Un recibo en  borrador es"
         LOCATE 7, 3:  PRINT "débil y rápido, mientras que uno de alta  calidad es  Fuerte y  presentable,"
         LOCATE 8, 3:  PRINT "pero más lento."
         LOCATE 10, 3:  PRINT "Los recibos para Inquilinos y Propietarios se imprimen en tira, mientras que"
         LOCATE 11, 3: PRINT "los Unitarios, se imprimer de a uno. Por  eso, seleccione de  acuerdo a  sus"
         LOCATE 12, 3: PRINT "capacidades de tiempo, y necesidad de  calidad. De todas  maneras la  opción"
         LOCATE 13, 3: PRINT "borrador no es tan mala como suena."
         LOCATE 15, 3: PRINT "Si no está seguro, luego de la instalación, imprima algunos recibos para de_"
         LOCATE 16, 3: PRINT "terminar cuál será su elección, y use el menú OPCIONES para modificarla."
      CASE "ST"
         LOCATE 6, 3:  PRINT "Como se explica  anteriormente, hay dos tipos de Instalación: La Rápida y la"
         LOCATE 7, 3:  PRINT "personalizada. Elija una de las dos pulsando:"
         LOCATE 9, 3:  PRINT "  La tecla <ε∩TεR> para la instalación Rápida"
         LOCATE 10, 3: PRINT "  La tecla <P>     para la instalación Personalizada"
      CASE "ActualizarPun"
         LOCATE 6, 3:  PRINT " En esta instancia usted debe ingresar el Punitorio Diario, teniendo en pre_"
         LOCATE 7, 3:  PRINT " sente que luego será usado para calcular un Punitorio si el Inquilino  paga"
         LOCATE 8, 3:  PRINT " con días de atraso."
         LOCATE 10, 3: PRINT " Sólo ingrese el número de Porcentaje. Por ejemplo:"
         LOCATE 12, 3: PRINT "      Para 1 Porciento ingrese sólo '1' y presione <ε∩TεR>"
         LOCATE 13, 3: PRINT "      Para 12 Porciento ingrese '12' y presione <ε∩TεR>"
      CASE "Loca"
         LOCATE 6, 3:  PRINT "Anteriormente se le pregunta en que Directorio de su disco rígido quiere que"
         LOCATE 7, 3:  PRINT "Alquindex DeLuxe sea instalado. Por ejemplo, el  programa sugiere  'C:\ADL',"
         LOCATE 8, 3:  PRINT "pero usted lo puede cambiar a gusto, al lugar que desea."
         LOCATE 9, 3:  PRINT "Si no conoce el término DIRECTORIO, consulte  al manual de su Sistema Opera_"
         LOCATE 10, 3: PRINT "tivo."
         LOCATE 12, 3: PRINT "Si por el momentor no  puede  contactarse, acepte la  sugerencia, oprimiendo"
         LOCATE 13, 3: PRINT "<ε∩TεR> luego."
      CASE "Correr"
         LOCATE 6, 3:  PRINT "La pregunta se refiere a si usted desea correr  el ADL ahora, o usarlo en o_"
         LOCATE 7, 3:  PRINT "tro momento. Para seleccionar su opción  use las teclas de cursor, o presio_"
         LOCATE 8, 3:  PRINT "ne la primera letra correspondiente a cada opción. Por ejemplo:"
         LOCATE 9, 3:  PRINT "Para correr ADL en otro momento:"
         LOCATE 11, 3: PRINT "          Presione la tecla 'N', o bien"
         LOCATE 12, 3: PRINT "          La tecla de cursor derecho, y pulse <ε∩TεR>"
   END SELECT
   LOCATE 18, 3: PRINT " Pulse cualquier tecla para continuar la instalación . . ."
  
   DO: LOOP UNTIL INKEY$ <> ""
   WHILE INKEY$ <> "": WEND
   SCREEN , , 0, 0
RETURN

TiempoTimer:
   Tiempo = Tiempo + 1
RETURN

Fin:
IF Locacion$ <> "" AND NoLoc = NO THEN
   CLOSE
   OPEN Locacion$ + "\comision.dat" FOR OUTPUT AS #1
   OPEN Locacion$ + "\contrato.dat" FOR OUTPUT AS #2
   OPEN Locacion$ + "\recibo.not" FOR OUTPUT AS #3
   OPEN Locacion$ + "\adl.exe" FOR OUTPUT AS #4
   OPEN Locacion$ + "\adl.cfg" FOR OUTPUT AS #5
   OPEN Locacion$ + "\punit.dia" FOR OUTPUT AS #6
   CLOSE
   KILL Locacion$ + "\comision.dat"
   KILL Locacion$ + "\contrato.dat"
   KILL Locacion$ + "\recibo.not"
   KILL Locacion$ + "\adl.exe"
   KILL Locacion$ + "\adl.cfg"
   KILL Locacion$ + "\punit.dia"
   RMDIR Locacion$
END IF
COLOR 7, 0
CLS : END

Errores:
IF ERR = 75 THEN HuboE = SI
RESUME NEXT

SUB Accion (Ac$)
LOCATE 2, 2: COLOR 0, 7: PRINT " "; Ac$; " "
IF Ac$ = "Clear" THEN COLOR 15, 0: LOCATE 2, 2: PRINT STRING$(20, "░")
Ac$ = ""
END SUB

SUB ActualizarPun
SubAct$ = "ActualizarPun"

COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas
Accion "Punitorios"
Recuadro 25, 55, 8, 12, 8, 7, SI
COLOR 0, 7: LOCATE 8, 34:  COLOR 4, 7: PRINT " Punitorio ";: COLOR 0, 7

COLOR 8, 7
DO
   IntroNum "Punitorio Diario : ", 2, Pun$, 10, 27
LOOP UNTIL Pun$ <> ""
PunDiario = VAL(Pun$)

OPEN Locacion$ + "\Punit.dia" FOR RANDOM AS #1
   PUT #1, 1, PunDiario
CLOSE

Estrellas
Accion "Clear"
LOCATE , , 0

END SUB

SUB Barra (Modo, Porc)
IF Modo = NO THEN
   COLOR 7, 1
   LOCATE 7, 16: PRINT STRING$(50, "▓")
   LOCATE 8, 16: PRINT STRING$(50, "▓")
   LOCATE 9, 16: PRINT STRING$(50, "▓")
ELSE
   COLOR 1, 1
   Bar = FIX(Porc / 2)
   LOCATE 7, 16: PRINT STRING$(Bar, "█")
   LOCATE 8, 16: PRINT STRING$(Bar, "█")
   LOCATE 9, 16: PRINT STRING$(Bar, "█")
END IF
COLOR 15, 1: LOCATE 8, 39: PRINT FIX(Porc)
PosiF = PosiF + 1
IF PosiF > 8 THEN PosiF = 1
SELECT CASE PosiF
   CASE 1: Char$ = "-"
   CASE 2: Char$ = "\"
   CASE 3: Char$ = "|"
   CASE 4: Char$ = "/"
   CASE 5: Char$ = "-"
   CASE 6: Char$ = "\"
   CASE 7: Char$ = "|"
   CASE 8: Char$ = "/"
END SELECT
COLOR 15, 1
LOCATE 8, 11: PRINT " "; Char$; " "
LOCATE 8, 68: PRINT " "; Char$; " "

COLOR 1, 3

Mins = Tiempo / 60
Segs = Tiempo MOD 60
Mins$ = (LTRIM$(RTRIM$(STR$(Mins))))
Segs$ = (LTRIM$(RTRIM$(STR$(Segs))))
IF Mins < 10 THEN
   IF Segs < 10 THEN Ad$ = "0"
   Tiem$ = "0" + Mins$ + ":" + Ad$ + Segs$
ELSE
   IF Segs < 10 THEN Ad$ = "0"
   Tiem$ = Mins$ + ":" + Ad$ + "Segs$"
END IF

LOCATE 13, 4: PRINT "Tiempo transurrido: ", Tiem$
LOCATE 14, 4: PRINT "Esc - Detiene Instalación"
LOCATE 15, 4: PRINT "F1 - Ayuda"
LOCATE 18, 4: PRINT "Copiand el archivo ADL.EXE"
END SUB

FUNCTION BienLoc (Loc$)
BienLoc = SI

IF MID$(Loc$, 2, 1) <> ":" THEN BienLoc = NO
IF LCASE$(LEFT$(Loc$, 1)) = "a" THEN BienLoc = NO
IF LCASE$(LEFT$(Loc$, 1)) = "b" THEN BienLoc = NO

END FUNCTION

SUB CalidadRec
SubAct$ = "CalidadRec"
COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")

Estrellas
Accion "Calidad recibos"

Recuadro 7, 38, 11, 15, 8, 7, SI

DIM Op(3) AS STRING
GOSUB PrintRecOp
Op(1) = "      Recibos Inquilinos      "
Op(2) = "     Recibos Propietarios     "
Op(3) = "      Recibos Unitratios      "
WHILE INKEY$ <> "": WEND

Pasada = Pasada + 1
Act = Pasada
GOSUB PrintRecOp

SeleCalidad:
COLOR 7, 0
LOCATE 5, 1: PRINT "Indique la calidad que desea dar a todos los "; RTRIM$(LTRIM$(Op(Pasada)));
IF Pasada = 1 OR Pasada = 2 THEN
   PRINT " en tira,"; TAB(80);
ELSE
   PRINT " pero"; TAB(80);
END IF
LOCATE 6, 1: PRINT "recuerde que, a MAYOR CALIDAD, MAYOR TARDANZA. Los tiempos estimados p/recibo:"
LOCATE 7, 1: PRINT "Alta Calidad: ";: COLOR 15, 0: PRINT "2:35";: COLOR 7, 0: PRINT "       Normal: ";: COLOR 15, 0: PRINT "1:20   ";: COLOR 7, 0: PRINT "      Borrador: ";: COLOR 15, 0: PRINT "0:55   ";: COLOR 7, 0: PRINT "    F1  Ayuda"

Op(1) = "         Alta calidad         "
Op(2) = "            Normal            "
Op(3) = "           Borrador           "
Recuadro 40, 71, 11, 15, 8, 7, SI

Cal = 2

WHILE INKEY$ <> "": WEND
DO
   Tec$ = INKEY$
   SELECT CASE Tec$
      CASE CHR$(0) + CHR$(72): Cal = Cal - 1
      CASE CHR$(0) + CHR$(80): Cal = Cal + 1
      CASE CHR$(13): GOTO GrabarCalidad
   END SELECT
   IF Cal > 3 THEN Cal = 3
   IF Cal < 1 THEN Cal = 1
   GOSUB PrintCalOp
LOOP

PrintRecOp:
   COLOR 0, 7
   IF Act <> 1 THEN LOCATE 12, 8: PRINT Op(1)
   IF Act <> 2 THEN LOCATE 13, 8: PRINT Op(2)
   IF Act <> 3 THEN LOCATE 14, 8: PRINT Op(3)
   COLOR 15, 0
   IF Act = 1 THEN LOCATE 12, 8: PRINT Op(1)
   IF Act = 2 THEN LOCATE 13, 8: PRINT Op(2)
   IF Act = 3 THEN LOCATE 14, 8: PRINT Op(3)
RETURN

PrintCalOp:
   COLOR 0, 7
   IF Cal <> 1 THEN LOCATE 12, 41: PRINT Op(1)
   IF Cal <> 2 THEN LOCATE 13, 41: PRINT Op(2)
   IF Cal <> 3 THEN LOCATE 14, 41: PRINT Op(3)
   COLOR 15, 0
   IF Cal = 1 THEN LOCATE 12, 41: PRINT Op(1)
   IF Cal = 2 THEN LOCATE 13, 41: PRINT Op(2)
   IF Cal = 3 THEN LOCATE 14, 41: PRINT Op(3)
RETURN

GrabarCalidad:
OPEN Locacion$ + "\adl.cfg" FOR RANDOM AS #1
   IF Act = 1 THEN Act = 6
   IF Act = 2 THEN Act = 7
   IF Act = 3 THEN Act = 4

   PUT #1, Act, Cal
CLOSE #1

ExitCalidad:
IF Pasada = 1 THEN CalidadRec
IF Pasada = 2 THEN CalidadRec
Estrellas
Accion "Clear"
ERASE Op
LOCATE , , 0
END SUB

SUB CambiarCols (Modo)
SubAct$ = "CambiarCols"

IF ColorChk = SI THEN
   Pal = 3

   IF Modo = SI THEN
      DIM Pale(10)
      COLOR 0, 0: LOCATE 5, 1, 0: PRINT STRING$(80, "█")
      Estrellas
      Recuadro 30, 50, 6, 17, 8, 7, SI
      Accion "Cambiando Colores"
      COLOR 0, 7: LOCATE 6, 33:  COLOR 4, 7: PRINT " Elegir Paleta ";: COLOR 0, 7
    
      Act = Pal
      GOSUB SetPal

      DO
         GOSUB Paletas
         Tec$ = INKEY$
         SELECT CASE Tec$
            CASE CHR$(13): GOTO SavePal
            CASE CHR$(0) + CHR$(80): Pal = Pal + 1: Act = Act + 1: GOSUB ModPal: GOSUB SetPal
            CASE CHR$(0) + CHR$(72): Pal = Pal - 1: Act = Act - 1: GOSUB ModPal: GOSUB SetPal
         END SELECT
      LOOP
   ELSE
      GOSUB SetPal
      Accion "Clear"
      EXIT SUB
   END IF
END IF
EXIT SUB

ModPal:
   IF Pal > 10 THEN Pal = 1: Act = 1
   IF Pal < 1 THEN Pal = 10: Act = 10
RETURN

Paletas:
Pale(Pal) = SI

IF Pale(1) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 7, 31: PRINT " Monocromo 1       "

IF Pale(2) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 8, 31:  PRINT " Monocromo 2      "

IF Pale(3) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 9, 31:  PRINT " Normal           "
                                  
IF Pale(4) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 10, 31: PRINT " Amarillos        "

IF Pale(5) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 11, 31: PRINT " Verdes           "

IF Pale(6) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 12, 31: PRINT " Rojos/Rosas      "

IF Pale(7) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 13, 31: PRINT " Azules/Celestes  "

IF Pale(8) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 14, 31: PRINT " Marrones         "

IF Pale(9) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 15, 31: PRINT " Violetas         "

IF Pale(10) = SI THEN COLOR 15, 0 ELSE COLOR 8, 7
LOCATE 16, 31: PRINT " Varios           "
FOR I = 1 TO 10: Pale(I) = 0: NEXT I
RETURN

SavePal:
OPEN Locacion$ + "\adl.cfg" FOR RANDOM AS #1
   PUT #1, 3, Pal
CLOSE #1
Estrellas
ERASE Pale
Accion "Clear"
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
   CASE 2
      PALETTE 15, 63
      PALETTE 7, 7
      PALETTE 1, 8
      PALETTE 4, 0
      PALETTE 5, 63
   CASE 3
      PALETTE 1, 1
      PALETTE 4, 4
      PALETTE 7, 7
      PALETTE 5, 63
      PALETTE 15, 63
   CASE 4
      PALETTE 4, 4
      PALETTE 7, 14
      PALETTE 15, 55
      PALETTE 1, 12
      PALETTE 5, 55
   CASE 5
      PALETTE 4, 4
      PALETTE 7, 10
      PALETTE 1, 12
      PALETTE 15, 23
      PALETTE 5, 23
   CASE 6
      PALETTE 4, 4
      PALETTE 1, 4
      PALETTE 15, 36
      PALETTE 5, 4
      PALETTE 7, 7
   CASE 7
      PALETTE 7, 7
      PALETTE 4, 8
      PALETTE 1, 8
      PALETTE 15, 11
      PALETTE 5, 1
   CASE 8
      PALETTE 4, 20
      PALETTE 1, 20
      PALETTE 5, 20
      PALETTE 15, 38
      PALETTE 7, 7
   CASE 9
      PALETTE 4, 12
      PALETTE 1, 8
      PALETTE 5, 8
      PALETTE 15, 13
      PALETTE 7, 7
   CASE 10
      PALETTE 4, 12
      PALETTE 15, 26
      PALETTE 5, 8
      PALETTE 1, 12
      PALETTE 7, 7
END SELECT
RETURN

END SUB

DEFSNG A-Z
FUNCTION ColorChk
DEF SEG = 0
Adaptador = PEEK(&H463)

IF Adaptador = &HB4 THEN
   ColorChk = NO  ' Mono
ELSE
   ColorChk = SI  ' Color
END IF
END FUNCTION

DEFINT A-Z
SUB Copiar
Recuadro 2, 79, 5, 11, 1, 3, SI
Recuadro 2, 39, 12, 16, 1, 3, SI
Recuadro 2, 39, 17, 19, 1, 3, SI
Recuadro 41, 79, 12, 19, 1, 3, SI
FOR Renglon = 12 TO 19
   COLOR 3, 3: LOCATE Renglon, 40: PRINT " "
NEXT
COLOR 0, 3
LOCATE 13, 43: PRINT "Alquindex DeLuxe se está instalando"
LOCATE 14, 43: PRINT "en su disco rígido en el Directorio"
LOCATE 15, 43: PRINT Locacion$
LOCATE 16, 43: PRINT "Para ejecutarlo una vez  instalado,"
LOCATE 17, 43: PRINT "tipee en el Cursor de su D.O.S:"
LOCATE 18, 43: PRINT "ADL <Y oprima ε∩TεR>"

MKDIR Locacion$

Barra NO, Nada
DIM Buf AS STRING * 10000
DIM BytesLeidos AS LONG
UltimoB$ = "NO"
BytesLeidos = 1
SubAct$ = ""

OPEN "alquindx.dat" FOR BINARY AS #1
OPEN Locacion$ + "\adl.exe" FOR BINARY AS #2
   WHILE NOT BytesLeidos >= LOF(1)
      IF BytesLeidos + 10000 > LOF(1) THEN
         Resto = LOF(1) - BytesLeidos
         UltimoB$ = "SI"
         DIM UltimoBuf AS STRING
         UltimoBuf = STRING$(Resto + 1, " ")
      END IF
    
      IF UltimoB$ = "NO" THEN
         GET #1, BytesLeidos, Buf
         PUT #2, BytesLeidos, Buf
         BytesLeidos = BytesLeidos + 10000
      ELSE
         GET #1, BytesLeidos, UltimoBuf
         PUT #2, BytesLeidos, UltimoBuf
         BytesLeidos = BytesLeidos + Resto
      END IF
      Porc = BytesLeidos * 100 / LOF(1)
      Barra SI, Porc
   WEND
CLOSE #1
CLOSE #2

DIM LeaBuf AS STRING * 6867
SubAct$ = ""

OPEN "leame.txt" FOR BINARY AS #1
OPEN Locacion$ + "\leame.txt" FOR BINARY AS #2
   GET #1, 1, LeaBuf
   PUT #2, 1, LeaBuf
CLOSE #1
CLOSE #2

Estrellas
Titulos
END SUB

SUB DefMenus
SubAct$ = "DefMenus"
COLOR 0, 0: LOCATE 5, 1, 0: PRINT STRING$(80, "█")
Estrellas
Accion "Definir Menúes"
Recuadro 29, 51, 9, 15, 8, 7, SI
COLOR 0, 7: LOCATE 9, 32: COLOR 4, 7: PRINT " Tipo de Menú  ? ";: COLOR 0, 7

LOCATE 11, 32: PRINT "( )  Descolgable"
LOCATE 12, 32: PRINT "( )  Fijo       "
LOCATE 13, 32: PRINT "( )  Los dos    "
MenuTipo = 3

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
      CASE CHR$(13): EXIT DO
   END SELECT

   IF MenuTipo > 3 THEN MenuTipo = 3
   IF MenuTipo < 1 THEN MenuTipo = 1
LOOP

OPEN Locacion$ + "\adl.cfg" FOR RANDOM AS #1
   PUT #1, 2, MenuTipo
CLOSE #1

EXIT SUB

Clr:
COLOR 0, 7
FOR Ren = 11 TO 13
   LOCATE Ren, 33: PRINT " "
NEXT Ren
RETURN

FlechaPrint:
   COLOR 0, 7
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

SUB Estrellas
COLOR 7, 0
VIEW PRINT 6 TO 19: CLS : VIEW PRINT 1 TO 25

FOR x = 1 TO 4
   IF x = 1 THEN COLOR 15, 0 ELSE COLOR 7, 0

   SELECT CASE x
      CASE 1: Char$ = "·": CASE 2: Char$ = "∙"
      CASE 3: Char$ = "·": CASE 4: Char$ = "∙"
   END SELECT

   FOR I = 1 TO 20
      Row = FIX(RND * 13 + 7)
      Col = FIX(RND * 79 + 1)
      LOCATE Row, Col: PRINT Char$
   NEXT I
NEXT x

END SUB

SUB InstPersona
OtraVez:
SubAct$ = "Loca"
Recuadro 2, 79, 5, 19, 1, 3, SI
COLOR 1, 3
 LOCATE 6, 4: PRINT "En que directorio se instalará Alquindex DeLuxe ?"
 LOCATE 8, 4: PRINT "'C:\ADL' es el sugerido, si quiere cambiarlo sólo  use la tecla  BackSpace"
 LOCATE 9, 4: PRINT "para borrar el directorio establecido, y tipee la nueva locación."
LOCATE 10, 4: PRINT "Nota: La instalación debe ser en el disco rígido para  un mejor  funciona_"
LOCATE 11, 4: PRINT "miento de ADL. Las unidades A: y B: no son aceptadas."
LOCATE 12, 4: PRINT "Las unidades de disquettes se pueden usar luego para hacer un resguardo de"
LOCATE 13, 4: PRINT "la información almacenada."

COLOR 4, 3
LOCATE 16, 17: PRINT "Locación ∙ "
COLOR 0, 0
LOCATE 16, 26: PRINT " "

Locacion$ = "C:\ADL"
NoLoc = SI
DO
   Intro "", 35, "040712001627", Locacion$
LOOP UNTIL BienLoc(Locacion$) = SI

MKDIR Locacion$
IF HuboE = SI THEN
   Recuadro 20, 60, 11, 13, 15, 7, NO
   COLOR 15, 7
   LOCATE 12, 22: PRINT "El Directorio ya existe. Reemplazelo."
   WHILE INKEY$ <> "": WEND
   DO: LOOP UNTIL INKEY$ <> ""
   HuboE = NO
   GOTO OtraVez
END IF
RMDIR Locacion$
NoLoc = NO
Copiar

IF ColorChk THEN CambiarCols SI

ActualizarPun
DefMenus
CalidadRec
OPEN Locacion$ + "\comision.dat" FOR OUTPUT AS #1
OPEN Locacion$ + "\contrato.dat" FOR OUTPUT AS #2
OPEN Locacion$ + "\recibo.not" FOR OUTPUT AS #3
CLOSE
END SUB

SUB InstRapida

Locacion$ = "C:\ADL": MKDIR Locacion$
IF HuboE = SI THEN Locacion$ = "C:\ADLUXE": MKDIR Locacion$
IF HuboE = SI THEN Locacion$ = "C:\AQUINDX": MKDIR Locacion$
IF HuboE = SI THEN Locacion$ = "C:\ADELUXE": MKDIR Locacion$
RMDIR Locacion$
Copiar

IF ColorChk THEN
   Pal = 10
ELSE
   Pal = 3
END IF

PD = 1
MT = 3
CA = 2

OPEN Locacion$ + "\adl.cfg" FOR RANDOM AS #1
OPEN Locacion$ + "\Punit.dia" FOR RANDOM AS #2
   PUT #1, 2, MT
   PUT #1, 6, CA
   PUT #1, 7, CA
   PUT #1, 4, CA
   PUT #1, 3, Pal
   PUT #2, 1, PD
CLOSE

OPEN Locacion$ + "\comision.dat" FOR OUTPUT AS #1
OPEN Locacion$ + "\contrato.dat" FOR OUTPUT AS #2
OPEN Locacion$ + "\recibo.not" FOR OUTPUT AS #3
CLOSE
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
      CASE ELSE: IF LEN(Var$) <= Tam - 1 THEN Var$ = Var$ + Char$
   END SELECT
LOOP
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
      CASE CHR$(8): IF LEN(Var$) <> 0 THEN Var$ = LEFT$(Var$, LEN(Var$) - 1): Tam = Tam - 1
      CASE ELSE
         IF LEN(Var$) <= Tama - 1 AND INSTR("0123456789", Char$) <> 0 AND Char$ <> "" THEN
            Var$ = Var$ + Char$
            Tam = Tam + 1
         END IF
   END SELECT
LOOP

END SUB

SUB MenuP
COLOR 15, 0
FOR I = 1 TO 3: LOCATE I, 1: PRINT STRING$(80, "░"): NEXT I
COLOR 8, 7: LOCATE 2, 22: PRINT "   INSTALANDO ÆLQUI∩DεX DεLUXε v1.0   "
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
FOR I = 21 TO 23: LOCATE I, 1: PRINT STRING$(80, "░"): NEXT I
COLOR 0, 7
Recuadro 2, 79, 5, 19, 1, 3, SI
LOCATE 22, 5: PRINT "   F1 - Ayuda    F3 - Salir sin Instalar  "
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

      FOR I = Co1 + 1 TO Co2 - 1
         LOCATE Ro1, I: PRINT "═"
         LOCATE Ro2, I: PRINT "═"
      NEXT I

      FOR I = Ro1 + 1 TO Ro2 - 1
         LOCATE I, Co1 - 1: PRINT "║"
         LOCATE I, Co2: PRINT "║"
      NEXT I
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
   FOR I = Col1 + 1 TO Col2 - 1
      LOCATE Row1, I: PRINT "═"
      LOCATE Row2, I: PRINT "═"
   NEXT I

   FOR I = Row1 + 1 TO Row2 - 1
      LOCATE I, Col1 - 1: COLOR 0, Fondo: PRINT "▌";: COLOR Letra, Fondo: PRINT "║"
      LOCATE I, Col2: PRINT "║";: COLOR 0, Fondo: PRINT "▐";
   NEXT I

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

   FOR I = Col1 + 1 TO Col2 - 1
      LOCATE Row1, I: PRINT "─"
      LOCATE Row2, I: PRINT "─"
   NEXT I

   FOR I = Row1 + 1 TO Row2 - 1
      LOCATE I, Col1 - 1: COLOR 0, Fondo: PRINT "▌";: COLOR Letra, Fondo: PRINT "│"
      LOCATE I, Col2: PRINT "│";: COLOR 0, Fondo: PRINT "▐";
   NEXT I
 
   IF Modo = SI THEN
      FOR Fill = Row1 + 1 TO Row2 - 1
         LOCATE Fill, Col1 + 1: PRINT STRING$(Col2 - Col1 - 1, " ")
      NEXT Fill
   END IF
   COLOR 7, 0
END IF
END SUB

SUB Titulos
SubAct$ = "Titulos"
COLOR 0, 0: LOCATE 5, 1, 0: PRINT STRING$(80, "█")
Recuadro 16, 64, 8, 15, 1, 3, SI

DO
   COLOR 1, 3
   LOCATE 9, 18: PRINT "Ingrese el nombre de la inmobiliaria, sin da_"
   LOCATE 10, 18: PRINT "tos adicionales. Ej: 'X Propiedades'."
   Intro "█", 25, "000712001327", NomCorto$
LOOP UNTIL NomCorto$ <> ""

Recuadro 2, 79, 8, 16, 1, 3, SI

DO
   COLOR 1, 3
   LOCATE 9, 4: PRINT "Tipee el nombre de la inmobiliaria, más datos adicionales, tales como"
   LOCATE 10, 4: PRINT "dirección, teléfono, etc. Tenga en cuenta que saldrá en el encabeza_"
   LOCATE 11, 4: PRINT "miento del recibo."
   Intro "█", 72, "000712001304", Eslogan$
LOOP UNTIL Eslogan$ <> ""

OPEN Locacion$ + "\adl.cfg" FOR RANDOM AS #1
   PUT #1, 1, Eslogan$
   PUT #1, 5, NomCorto$
CLOSE

END SUB