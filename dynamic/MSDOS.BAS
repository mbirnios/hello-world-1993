DECLARE SUB MxDos ()
DECLARE SUB xFormat ()
DECLARE SUB xCd ()
DECLARE SUB xChkdsk ()
DECLARE SUB xCls ()
DECLARE SUB xDate ()
DECLARE SUB xDefrag ()
DECLARE SUB xDel ()
DECLARE SUB xDeltree ()
DECLARE SUB xDir ()
DECLARE SUB xDiskcomp ()
DECLARE SUB xDiskcopy ()
DECLARE SUB xDosshell ()
DECLARE SUB xFind ()
DECLARE SUB xLabel ()
DECLARE SUB xMd ()
DECLARE SUB xMem ()
DECLARE SUB xMemmaker ()
DECLARE SUB xMove ()
DECLARE SUB xMsd ()
DECLARE SUB xPath ()
DECLARE SUB xPrint ()
DECLARE SUB xRd ()
DECLARE SUB xRename ()
DECLARE SUB xTime ()
DECLARE SUB xTree ()
DECLARE SUB xType ()
DECLARE SUB xUndelete ()
DECLARE SUB xVer ()
DECLARE SUB xVol ()
DECLARE SUB xXcopy ()
DECLARE SUB xAttrib ()
DECLARE SUB Pmt (para!, P$, Ex$)
DECLARE SUB DosMark (Vers$, Text$, Mode!, formato$)
DECLARE SUB Asigna ()
DECLARE SUB PriDos ()
DECLARE SUB Asign ()
DECLARE SUB ComAppend ()
DECLARE SUB Attrib ()
DECLARE SUB Backup ()
DECLARE SUB Bacth ()
DECLARE SUB Break ()
DECLARE SUB ComCall ()
DECLARE SUB Cd ()
DECLARE SUB Chkdsk ()
DECLARE SUB Choice ()
DECLARE SUB ComCls ()
DECLARE SUB Config ()
DECLARE SUB Copy ()
DECLARE SUB Ctty ()
DECLARE SUB Del ()
DECLARE SUB DelTree ()
DECLARE SUB DiskComp ()
DECLARE SUB DiskCopy ()
DECLARE SUB Emm386 ()
DECLARE SUB Fdisk ()
DECLARE SUB find ()
DECLARE SUB Himem ()
DECLARE SUB Label ()
DECLARE SUB ComMkDir ()
DECLARE SUB Mem ()
DECLARE SUB MemMaker ()
DECLARE SUB More ()
DECLARE SUB Move ()
DECLARE SUB ComPrint ()
DECLARE SUB Prompt ()
DECLARE SUB ComRmDir ()
DECLARE SUB ComRem ()
DECLARE SUB Rename ()
DECLARE SUB Replace ()
DECLARE SUB ComRes ()
DECLARE SUB SetVer ()
DECLARE SUB Time ()
DECLARE SUB Tree ()
DECLARE SUB ComType ()
DECLARE SUB UnDelete ()
DECLARE SUB UnFormat ()
DECLARE SUB Vol ()
DECLARE SUB xCopy ()
DECLARE SUB Ver ()
DECLARE SUB Monitor ()
DECLARE SUB SelectMon ()
DECLARE SUB SelectCom (comando!)
DECLARE SUB Computer ()
DECLARE SUB Cursor ()
DECLARE SUB Lugar ()
DECLARE SUB Ayuda ()
DECLARE SUB Biblioteca ()
DECLARE SUB Pantalla2 (Mode!)
DECLARE SUB Adver ()
DECLARE SUB MonitorEstado ()
DECLARE SUB TurboEstado ()
DECLARE SUB ResetEj ()
DECLARE SUB MsDos ()
DECLARE SUB Cuadro ()
DECLARE SUB Teclado ()
DECLARE SUB CLR ()
DECLARE SUB LugTeclas (LugTec$)
DECLARE SUB EjemTec (TecEj$)
COMMON SHARED Mon$, Pl, Box, y, x, Lug$, Abajo$, Arriba$, Derecha$, Izquierda$, Ren$, CompletNom$, End$, Null$, LibroCom, LibroEnd, MonEstado, TurEst, PgDown$, PgUp$, Home$, Libro$
COMMON SHARED Num1, Num2, Num3, Num4, Num5, Num6, Num7, Cir1, Cir2, PanAba, PanDer, VariableTipo$, Tec$

'$DYNAMIC
DIM SHARED Pl(31), Box(7)

DEFSNG A-Z
SUB DosMark (Vers$, Text$, Mode, formato$)
CLS
IF Mode = 1 THEN
  LOCATE 5: PRINT "├"; STRING$(78, "─"); "┤"
ELSE
END IF

VIEW PRINT 1 TO 24
COLOR Pl(7): LOCATE 1: PRINT "┌"; STRING$(78, "─"); "┐"
LOCATE 23: PRINT "└"; STRING$(78, "─"); "┘"

FOR Rows = 2 TO 22
  LOCATE Rows, 1: PRINT "│"
  LOCATE Rows, 80: PRINT "│"
NEXT

COLOR Pl(12): LOCATE 4, 3: PRINT formato$
COLOR Pl(7)
LOCATE 3: PRINT "├"; STRING$(78, "─"); "┤"
LOCATE 1, 15: PRINT "┬"
LOCATE 2, 15: PRINT "│"
LOCATE 3, 15: PRINT "┴"
LOCATE 2, 4: COLOR Pl(2): PRINT MID$(Vers$, 1, 8)
LOCATE 2, 46 - LEN(Text$) / 2: COLOR Pl(3): PRINT Text$: COLOR 7
LOCATE 21, 2: PRINT STRING$(78, "─")
COLOR Pl(9): LOCATE 22, 3: PRINT "": LOCATE 22, 36: PRINT "": LOCATE 22, 67: PRINT "Esc"
COLOR 7
LOCATE 22, 5: PRINT "Pantalla adelante"
LOCATE 22, 38: PRINT "Pantalla atrás"
LOCATE 22, 71: PRINT "Regresar"
END SUB

SUB MsDos
DIM Ren$(17)

Null$ = CHR$(0)
Abajo$ = Null$ + CHR$(80)
Arriba$ = Null$ + CHR$(72)
Derecha$ = Null$ + CHR$(77)
Izquierda$ = Null$ + CHR$(75)
End$ = Null$ + CHR$(79)
Home$ = Null$ + CHR$(71)
MonEstado = 1
PgDown$ = Null$ + CHR$(81)
PgUp$ = Null$ + CHR$(73)

OPEN "setup.dat" FOR RANDOM AS #1
GET #1, 1, Mon$
CLOSE #1

IF Mon$ = "C" THEN
   PanDer = 346
   PanAba = 186
   Num1 = 575
   Num2 = 297
   Num3 = 402
   Num4 = 411
   Num5 = 407
   Num6 = 431
   Num7 = 456
   Cir1 = 31
   Cir2 = 559
   VariableTipo$ = "Regresar"
   FOR x = 0 TO 31
     Pl(x) = x
   NEXT
ELSE
   PanDer = 360
   PanAba = 186
   Num1 = 647
   Num2 = 336
   Num3 = 452
   Num4 = 461
   Num5 = 457
   Num6 = 481
   Num7 = 506
   Cir1 = 36
   Cir2 = 630
   VariableTipo$ = "Salir"
   FOR x = 1 TO 31
     Pl(x) = 7
   NEXT
   Pl(3) = 15
   FOR x = 9 TO 15
     Pl(x) = 15
   NEXT
END IF

CLS
comando = 1
Act = 4
Panel = 1
Comienzo = 1
Final = 16
SCREEN 0
VIEW PRINT 1 TO 25
CALL Cuadro

Ren$(1) = "Attrib..... Cambia/Muestra atributos    Md......... Crea un directorio      "
Ren$(2) = "Cd......... Se dirige a directorios     Mem........ Informa sobre la memoria"
Ren$(3) = "Chkdsk..... Informa sobre discos        Memmaker... Optimiza la memoria     "
Ren$(4) = "Cls........ Despeja la pantalla         Move....... Mueve archivos          "
Ren$(5) = "Copy....... Copia o anexa archivos      Msd........ Informa sobre su PC     "
Ren$(6) = "Date....... Cambia o muestra fechas     Path....... Define rutas de accesos "
Ren$(7) = "Defrag..... Reorganiza arch. en disco   Print...... Imprime archivos        "
Ren$(8) = "Del........ Elimina archivos            Rd......... Elimina un directorio   "
Ren$(9) = "Deltree.... Borra directorios enteros   Rename..... Cambia nombre de archivo"
Ren$(10) = "Dir........ Muestra lista de arch.      Time....... Cambia/Muestra la hora "
Ren$(11) = "Diskcomp... Compara diskettes           Tree....... Muestra árbol de dir.  "
Ren$(12) = "Diskcopy... Copia dos diskettes         Type....... Muestra arch. de textos"
Ren$(13) = "Dosshell... Inicia el MS-DOS Shell      Undelete... Recupera arch. borrados"
Ren$(14) = "Find....... Busca textos en archivos    Ver........ Informa versión del DOS"
Ren$(15) = "Format..... Da formato a un disco       Vol........ Muestra volúmen y serie"
Ren$(16) = "Label...... Cambia etiqueta de disco    Xcopy...... Copia árboles de dir.  "
B = 3

FOR R = Comienzo TO Final
  B = B + 1
  LOCATE B, 3: PRINT Ren$(R)
NEXT
WHILE INKEY$ <> "": WEND

DO
  DO
    IF Panel = 2 THEN PanCol = 42 ELSE PanCol = 2
    LOCATE Act, PanCol: COLOR Pl(9): PRINT "": COLOR Pl(7)
    IF GG$ <> "" THEN
      B = 3
      FOR R = Comienzo TO Final
        B = B + 1
        LOCATE B, 3: PRINT Ren$(R)
      NEXT
    END IF
    GG$ = INKEY$
  LOOP UNTIL GG$ = Abajo$ OR GG$ = Arriba$ OR GG$ = CHR$(27) OR GG$ = Derecha$ OR GG$ = Izquierda$ OR GG$ = CHR$(13)

  IF GG$ = CHR$(13) THEN SelectCom comando
  IF GG$ = CHR$(27) THEN GOTO FinPreg
  IF GG$ = Derecha$ AND Panel <> 2 THEN
    comando = comando + 16
    LOCATE Act, PanCol: PRINT " "
    Panel = Panel + 1
  END IF

  IF GG$ = Izquierda$ AND Panel <> 1 THEN
    comando = comando - 16
    LOCATE Act, PanCol: PRINT " "
    Panel = Panel - 1
  END IF

  IF GG$ = Abajo$ AND Act <> 19 THEN
    IF Act <> 19 THEN comando = comando + 1
    LOCATE Act, PanCol: PRINT " "
    Act = Act + 1
  END IF

  IF GG$ = Arriba$ AND Act <> 4 THEN
    IF Act <> 2 THEN comando = comando - 1
    LOCATE Act, PanCol: PRINT " "
    Act = Act - 1
  END IF
LOOP


FinPreg:
ERASE Ren$
IF Mon$ = "C" THEN SCREEN 9 ELSE SCREEN 3
CALL Computer
LOCATE 2, 2: PRINT " Seleccione el tema que desee con las te_"
LOCATE 3, 2: PRINT " clas de cursor , y  presione  la tecla"
LOCATE 4, 2: PRINT " ENTER cuando esté listo.     "
COLOR 15, 0
LOCATE 6, 5: PRINT " El DOS     "
COLOR 7, 0
LOCATE 7, 5: PRINT " El Teclado "
LOCATE 8, 5: PRINT " El Monitor "
LOCATE 11, 3: PRINT "Presione Esc para "; VariableTipo$
END SUB

SUB Pmt (para, P$, Ex$)
IF para = -1 THEN LOCATE 5, 5
IF para = 0 THEN LOCATE 6, 5
IF para = 1 THEN LOCATE 7, 5
IF para = 2 THEN LOCATE 8, 5
IF para = 3 THEN LOCATE 9, 5
IF para = 4 THEN LOCATE 10, 5
IF para = 5 THEN LOCATE 11, 5
IF para = 6 THEN LOCATE 12, 5
IF para = 7 THEN LOCATE 13, 5
IF para = 8 THEN LOCATE 14, 5
IF para = 9 THEN LOCATE 15, 5
IF para = 10 THEN LOCATE 16, 5
IF para = 11 THEN LOCATE 17, 5
IF para = 12 THEN LOCATE 18, 5
IF para = 13 THEN LOCATE 19, 5
IF para = 14 THEN LOCATE 20, 5
COLOR Pl(13)
PRINT P$; STRING$(11 - LEN(P$), " ");: COLOR Pl(7): PRINT Ex$
END SUB

SUB SelectCom (comando)
IF comando = 1 THEN xAttrib
IF comando = 2 THEN xCd
IF comando = 3 THEN xChkdsk
IF comando = 4 THEN xCls
IF comando = 5 THEN xCopy
IF comando = 6 THEN xDate
IF comando = 7 THEN xDefrag
IF comando = 8 THEN xDel
IF comando = 9 THEN xDeltree
IF comando = 10 THEN xDir
IF comando = 11 THEN xDiskcomp
IF comando = 12 THEN xDiskcopy
IF comando = 13 THEN xDosshell
IF comando = 14 THEN xFind
IF comando = 15 THEN xFormat
IF comando = 16 THEN xLabel
IF comando = 17 THEN xMd
IF comando = 18 THEN xMem
IF comando = 19 THEN xMemmaker
IF comando = 20 THEN xMove
IF comando = 21 THEN CALL MxDos: CALL xMsd
IF comando = 22 THEN CALL MxDos: CALL xPath
IF comando = 23 THEN CALL MxDos: CALL xPrint
IF comando = 24 THEN CALL MxDos: CALL xRd
IF comando = 25 THEN CALL MxDos: CALL xRename
IF comando = 26 THEN CALL MxDos: CALL xTime
IF comando = 27 THEN CALL MxDos: CALL xTree
IF comando = 28 THEN CALL MxDos: CALL xType
IF comando = 29 THEN CALL MxDos: CALL xUndelete
IF comando = 30 THEN CALL MxDos: CALL xVer
IF comando = 31 THEN CALL MxDos: CALL xVol
IF comando = 32 THEN CALL MxDos: CALL xXcopy
CALL Cuadro
B = 3

FOR R = Comienzo TO Final
  B = B + 1
  LOCATE B, 3: PRINT Ren$(R)
NEXT
END SUB

SUB xAttrib
Attr1:
DosMark " ATTRIB ", "Muestra o cambia los atributos de los archivos", 1, "ATTRIB [+R | -R] [+A | -A] [+S | -S] [+H | -H] [[unidad:][ruta]archivo] [/S]"
Pmt 1, "   +", "Establece un atributo."
Pmt 2, "   -", "Borra un atributo."
Pmt 3, "   R", "Atributo de archivo de sólo-lectura."
Pmt 4, "   A", "Atributo de archivo de lectura/escritura."
Pmt 5, "   S", "Atributo de archivo de sistema"
Pmt 6, "   H", "Atributo de archivo oculto."
Pmt 8, "[unidad:]", "Unidad de disco donde se encuentra el archivo."
Pmt 9, " [ruta]", "Ruta de acceso para posecionarse en el archivo."
Pmt 10, " archivo", "Nombre del archivo a procesar."
Pmt 12, "   /S", "Procesa archivos en todos los directorios de una ruta."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinAttr
IF s$ = Arriba$ THEN GOTO FinAttr

Attr2:
DosMark " ATTRIB ", "Muestra o cambia los atributos de los archivos", 2, ""
Pmt 1, "", "Este comando, permite mostrar los atributos de un ar-"
Pmt 2, "", "chivo, simplemente escribiento: ATTRIB nombrearchivo."
Pmt 3, "", "Además de asignarle atributos a los archivos, se pue-"
Pmt 4, "", "de hacer lo mismo con los directorios. Si quisieramos"
Pmt 5, "", "ocultar un directorio que contiene información impor-"
Pmt 6, "", "tante, bastaría escribir: ATTRIB +H  C:\DIROCULT"
Pmt 8, "", "El parámetro /S, sirve para procesar todos los archi-"
Pmt 9, "", "vos del directorio corriente, con sus sub-directorios"
Pmt 10, "", "si los tuviese."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinAttr
IF s$ = Arriba$ THEN GOTO Attr1

FinAttr:
END SUB

SUB xCd
Cd1:
DosMark "   CD   ", "Muestra o se dirige al directorio especificado", 1, "CD [..] [unidad:][ruta]"
Pmt 1, "[unidad:]", "Es la unidad donde se encuentra el directorio."
Pmt 3, " [ruta]", "Ruta de acceso para situarse en el directorio."
Pmt 5, "   [..]", "Se dirige al directorio padre (directorio anterior)."
Pmt 7, "   [\] ", "Se dirige al directorio raiz (C:\)."
Pmt 9, "", "Al comando CD, también se lo conoce por el nombre de:"
Pmt 10, "", "CHDIR. Es un comando interno debido a que no está al-"
Pmt 11, "", "macenado en ningún archivo.  Si se ejecuta el comando"
Pmt 12, "", "CD sin parámetros se mostrará la unidad de disco y el"
Pmt 13, "", "directorio actual (directorio corriente)."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinCd
IF s$ = Arriba$ THEN GOTO FinCd

FinCd:
END SUB

SUB xChkdsk
Chk1:
DosMark " CHKDSK ", "Verifica el estado del disco y presenta un informe", 1, "CHKDSK [unidad:] [[ruta]archivo] [/F] [/V]"
Pmt 1, "[unidad:]", "Especifica la unidad de disco."
Pmt 3, " [ruta]  ", "Especifica el directorio a verificar."
Pmt 5, " archivo ", "Especifica archivo(s) para verificar su fragmentación."
Pmt 7, "  [/F]   ", "Corrige errores en el disco."
Pmt 9, "  [/V]   ", "Muestra nombre y ruta completa de cada arch. en el disco."
Pmt 11, "", "Al establecer el nombre de los archivos a verificar,"
Pmt 12, "", "ud. puede usar comodines (*, ?). Si ejecuta la orden"
Pmt 13, "", "CHKDSK sin parámetros, ud. verá el siguiente listado:"

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinChk
IF s$ = Arriba$ THEN GOTO FinChk

Chk2:
DosMark " CHKDSK ", "Verifica el estado del disco y presenta un informe", 2, ""
Pmt -1, "", "El volumen SA 26-02-94 se creó el 03/03/1994 a las 11:05"
Pmt 0, "", "Número de serie de volumen es 1CB3-13EB"
Pmt 2, "", "270204928 bytes de espacio total en disco"
Pmt 3, "", "  8470528 bytes en 6 archivo(s) oculto(s)"
Pmt 4, "", "   999424 bytes en 122 directorio(s)"
Pmt 5, "", "144932864 bytes en 2955 archivo(s) de usuario"
Pmt 6, "", "115802112 bytes disponibles en disco"
Pmt 8, "", "     8192 bytes en cada unidad de asignación"
Pmt 9, "", "    32984 total de unidades de asignación en el disco"
Pmt 10, "", "    14136 unidades de asignación disponibles en disco"
Pmt 12, "", "   655360 bytes de memoria total"
Pmt 13, "", "   611808 bytes libres"

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinChk
IF s$ = Arriba$ THEN GOTO Chk1

FinChk:
END SUB

SUB xCls
Csl1:
DosMark "  CLS   ", "Despeja la pantalla", 1, "CLS  (No posee parámetros)"
Pmt 4, "", "Este comando interno del MS-DOS, tiene por única fun-"
Pmt 5, "", "ción, despejar la pantalla, de los caracteres que ha-"
Pmt 6, "", "ya impresos.  Luego de haber realizado su tarea, este"
Pmt 7, "", "pequeño pero eficaz comando,  le habrá dejado la pan-"
Pmt 8, "", "talla despejada, con la unidad y directorio corriente"
Pmt 9, "", "en la parte superior."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinCsl
IF s$ = Arriba$ THEN GOTO FinCsl

FinCsl:
END SUB

SUB xCopy
Cpy1:
DosMark "  COPY  ", "Copia o anexa uno o más archivos", 1, "COPY [/A | /B] origen [/A | /B] [+...]] [destino [/A | /B]] [/V]"
Pmt 1, "origen", "Especifica el archivo, o los archivos a copiar."
Pmt 3, "  /A", "Indica un archivo de texto ASCII."
Pmt 5, "  /B", "Indica un archivo binario."
Pmt 7, "destino", "Especifica el directorio a donde se va a copiar un archivo."
Pmt 9, "  /V", "Verifica la escritura correcta de los nuevos archivos."
Pmt 11, "[+...]", "Para anexar archivos, especifique un solo archivo como"
Pmt 12, "", "mo destino, pero varios como origen ( usando comodines"
Pmt 13, "", "o el formato archivo1 + archivo2 + archivo3 )."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinCpy
IF s$ = Arriba$ THEN GOTO FinCpy

Cpy2:
DosMark "  COPY  ", "Copia o anexa uno o más archivos", 2, ""
Pmt 0, "", "Cuando el modificador /A precede a un archivo, le se-"
Pmt 1, "", "rá aplicado a los archivos cuyos nombres estén situa-"
Pmt 2, "", "dos después del modificador, hasta encontrar un /B."
Pmt 4, "", "Cuando /A esté situado después de un arch. se aplica-"
Pmt 5, "", "rá a los archivos que preceden a /A, y a los archivos"
Pmt 6, "", "que le sigan, hasta que COPY encuentre un /B."
Pmt 8, "", "Lo mismo ocurrirá cuando se use el modificador /B, en"
Pmt 9, "", "los ejemplos anteriores, y COPY buscará /A."
Pmt 11, "", "También, se puede suprimir el origen o destino, y ser"
Pmt 12, "", "reemplazado por un dispositivo: COM1, COM2, LPT1,etc."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinCpy
IF s$ = Arriba$ THEN GOTO Cpy1

FinCpy:
END SUB

SUB xDate
Dte1:
DosMark "  DATE  ", "Muestra o cambia la fecha", 1, "DATE (dd - mm - aa)"
Pmt 2, "dd-mm-aa", "Establece la fecha en: día-mes-año."
Pmt 5, "", "Si se escribe DATE sin parámetros, se consulta o se"
Pmt 6, "", "cambia la fecha actual. Si allí presionamos <ENTER>"
Pmt 7, "", "conservaremos la fecha que estaba almacenada."
Pmt 9, "", "Al ingresar los parámetros, podemos utilizar 3 sig-"
Pmt 10, "", "nos: - . /  pero siempre se presentará la fecha con"
Pmt 11, "", "la barra de división (/). La fecha máxima que pode-"
Pmt 12, "", "mos introducir es: 31/12/2099."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinDte
IF s$ = Arriba$ THEN GOTO FinDte

FinDte:
END SUB

SUB xDefrag
Dfg1:
DosMark " DEFRAG ", "Reorganiza los archivos para un rendimiento ideal", 1, "DEFRAG [unidad:] [/F] [/U] [/Sorden] [/B] [/SKIPHIGH] [/LCD | /BW | /G0] [/H]"
Pmt 1, "[unidad]", "Es la letra de la unidad de disco a optimizar."
Pmt 2, "   /F", "Optimización completa del disco especificado."
Pmt 3, "   /U", "Defragmenta archivos, dejando espacio entre ellos."
Pmt 4, "   /S", "Procesa archivos, en un orden especificado."
Pmt 5, "  orden", "N  Nombre (alfabético)          E  Extención (alfabética)"
Pmt 6, "", "D  Fecha y hora (más reciente)  S  Tamaño (más pequeño)"
Pmt 7, "", "-  Invierte el orden habitual."
Pmt 8, "   /B", "Reinicia el sistema luego de la optimización."
Pmt 9, "/SKIPHIGH", "Carga Defrag en memoria convencional."
Pmt 10, "  /LCD", "Usa la pantalla con juego de colores LCD."
Pmt 11, "  /BW", "Usa la pantalla con colores monocromos."
Pmt 12, "  /G0", "Inactiva Mouse y juego de caracteres gráficos."
Pmt 13, "   /H", "Optimiza archivos ocultos."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinDfg
IF s$ = Arriba$ THEN GOTO FinDfg

FinDfg:
END SUB

SUB xDel
Del1:
DosMark "  DEL   ", "Elimina uno o varios archivos", 1, "DEL [unidad:] [ruta] archivo [/P]"
Pmt 1, "[unidad]", "Es la unidad de disco donde está el archivo."
Pmt 3, " [ruta] ", "Establece la ruta de acceso hacia un archivo."
Pmt 5, "archivo", "Es el nombre del archivo a borrar."
Pmt 7, "  /P ", "Pide una confirmación antes de borrar cada archivo."
Pmt 9, "", "El comando interno DEL, es idéntico al comando ERASE,"
Pmt 10, "", "por lo tanto puede utilizar en esta misma sintaxis el"
Pmt 11, "", "segundo nombre. Recuerde que cuando escribe el nombre"
Pmt 12, "", "del archivo a eliminar, puede usar «comodines»: * . ?"
Pmt 13, "", "*.*  todos los arch.    ??com  los terminados en com."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinDel
IF s$ = Arriba$ THEN GOTO FinDel

FinDel:
END SUB

SUB xDeltree
Dlt1:
DosMark "DELTREE ", "Elimina directorios y subdirectorios", 1, "DELTREE [/Y] [unidad:] ruta"
Pmt 1, "[unidad]", "Es la unidad de disco donde están los directorios."
Pmt 3, "  ruta  ", "Establece el nombre de los directorios a borrar."
Pmt 5, "  /Y", "Suprime la solicitud de confirmación."
Pmt 8, "", "Usted debe tener mucho cuidado al usar este comando."
Pmt 9, "", "Recuede que al borrar un directorio con DELTREE, au-"
Pmt 10, "", "tomáticamente se borrarán: todos los archivos y sub-"
Pmt 11, "", "directorios que contenga la ruta que especificó."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinDlt
IF s$ = Arriba$ THEN GOTO FinDlt

FinDlt:
END SUB

SUB xDir
Dir1:
DosMark "  DIR   ", "Muestra una lista de archivos y directorios", 1, "DIR [sendero] [/P] [/W] [/A[indicador]] [/O[orden]] [/S] [/B] [/L] [/C[H]]"
Pmt 1, "[sendero]", "Especifica la unidad, dir. y archivos a listar."
Pmt 2, "   /P", "Realiza una pausa luego de cada pantalla del listado."
Pmt 3, "   /W", "Realiza el listado en formato ancho."
Pmt 4, "   /A", "Muestra los archivos con indicadores especificados."
Pmt 5, "indicador", "Representa los atributos a listar. *"
Pmt 6, "   /O", "Lista los archivos en el orden indicado."
Pmt 7, "  orden", "Representa un orden para listar los archivos. *"
Pmt 8, "   /S", "Muestra todos los archivos y subdirectorios, de un directorio."
Pmt 9, "   /B", "Realiza el listado en formato simple (sin títulos)."
Pmt 10, "   /L", "Utiliza minúsculas."
Pmt 11, " /C[H]", "Muestra la razón de compresión. /CH usa tamaño del anfitrión."
Pmt 13, "", "* Parámetros explicados con mayor detalle en la siguiente pág."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinDir
IF s$ = Arriba$ THEN GOTO FinDir

dir2:
DosMark "  DIR   ", "Muestra una lista de archivos y directorios", 2, ""
Pmt -1, "", "indicador    D  Directorio."
Pmt 0, "", "             R  Archivo sólo lectura."
Pmt 1, "", "             H  Archivo oculto."
Pmt 2, "", "             S  Archivo sistema."
Pmt 3, "", "             A  Archivo lectura/escritura."
Pmt 4, "", "             -  Prefijo negativo."
Pmt 7, "", "  orden      N  Nombre (alfabético)."
Pmt 8, "", "             S  Tamaño (1ro el más corto)."
Pmt 9, "", "             E  Extensión (alfabética)."
Pmt 10, "", "             D  Fecha y hora (1ro la más reciente)."
Pmt 11, "", "             G  1ro directorios de grupo."
Pmt 12, "", "             -  Prefijo para invertir el orden."
Pmt 13, "", "             C  Por razón de compresión (1ro la más corta)."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinDir
IF s$ = Arriba$ THEN GOTO Dir1

FinDir:
END SUB

SUB xDiskcomp
Dcm1:
DosMark "DISKCOMP", "Compara el contenido de dos disquetes", 1, "DISKCOMP [unidad1: [unidad2:]] [/1] [/8]"
Pmt 1, "unidad1:", "La unidad del diskette ORIGEN."
Pmt 3, "unidad2:", "La unidad del diskette DESTINO."
Pmt 5, "  /1", "Compara la primera cara de los diskettes."
Pmt 7, "  /8", "Compara los primeros ocho sectores de cada pista."
Pmt 9, "", "El comando externo DISKCOMP, es ideal para comparar el"
Pmt 10, "", "contenido de dos diskettes, luego de haberse utilizado"
Pmt 11, "", "el comando DISKCOPY. De esta manera se verifica que la"
Pmt 12, "", "copia fue exitosa, y que los contenido son iguales."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinDcm
IF s$ = Arriba$ THEN GOTO FinDcm

FinDcm:
END SUB

SUB xDiskcopy
Dcp1:
DosMark "DISKCOPY", "Copia el contenido de un disquete en otro", 1, "DISKCOPY [unidad1: [unidad2:]] [/1] [/V]"
Pmt 1, "unidad1:", "La unidad del diskette ORIGEN."
Pmt 3, "unidad2:", "La unidad del diskette DESTINO."
Pmt 5, "  /1", "Copia solamente la primera cara del diskette."
Pmt 7, "  /V", "Verifica que la información se haya copiado correctamente."
Pmt 9, "", "Al usar DISKCOPY puede especificar la misma unidad"
Pmt 10, "", "de disco para unidad1 y unidad2. IMPORTANTE: Los 2"
Pmt 11, "", "diskettes a copiar deben ser del mismo tipo; o sea"
Pmt 12, "", "que podrá copiar dos discos de 5¼ o dos de 3½."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinDcp
IF s$ = Arriba$ THEN GOTO FinDcp

FinDcp:
END SUB

SUB xDosshell
Dss1:
DosMark "DOSSHELL", "Inicia el MS-DOS Shell", 1, "DOSSHELL [ /T | /G ] [:res[n]] [/B]"
Pmt 1, "   /T", "Inicia MS-DOS Shell en modo de texto."
Pmt 3, "   /G", "Inicia MS-DOS Shell en modo gráfico."
Pmt 5, " :res[n]", "Una letra (L, M, H) y número indicando resolución de pantalla."
Pmt 7, "   /B", "Inicia MS-DOS Shell usando los colores blanco y negro."
Pmt 10, "", "El comando DOSSHELL sirve para entrar al MS-DOS Shell"
Pmt 11, "", "de Microsoft. Este programa viene junto con este sis-"
Pmt 12, "", "tema operativo que estamos explicando (MS-DOS v.6.0)."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinDss
IF s$ = Arriba$ THEN GOTO FinDss

FinDss:
END SUB

SUB xFind
Fnd1:
DosMark "  FIND  ", "Busca una cadena de texto en archivos", 1, "FIND [/V] [/C] [/N] [/I] 'cadena' [[unidad:][ruta]archivo[ ...]]"
Pmt 1, "   /V", "Muestra las líneas que NO contienen la cadena especificada."
Pmt 2, "   /C", "Muestra el total de líneas que contiene la cadena."
Pmt 3, "   /N", "Muestra las líneas de texto con sus números correspondientes."
Pmt 4, "   /I", "Omite mayúsculas/minúsculas cuando busca la cadena de texto."
Pmt 5, " cadena", "Representa la cadena de texto a buscar."
Pmt 6, " unidad:", "Es la unidad de disco que contiene al archivo."
Pmt 7, "  ruta", "Es el sendero, o ruta de acceso hacia el archivo."
Pmt 8, " archivo", "Son los archivos a procesar."
Pmt 10, "", "Si al usar FIND, no especifica ninguna ruta de acceso,"
Pmt 11, "", "se buscara el texto escrito en la línea de comandos o"
Pmt 12, "", "canalizado desde otro comando."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinFnd
IF s$ = Arriba$ THEN GOTO FinFnd

FinFnd:
END SUB

SUB xFormat
Fmt1:
DosMark " FORMAT ", "Prepara el formato de un disco para poder usarlo", 1, "FORMAT u: [/V[:etiq]] [/Q] [/U] [/F:t] [/T:p /N:s] [/B | /S] [/1] [/4] [/8]"
Pmt 1, "    u:", "Es la unidad de disco, del diskette a dar formato."
Pmt 2, "/V[:etiq]", "Agrega o modifica la etiqueta del volumen."
Pmt 3, "   /Q", "Realiza un formato rápido."
Pmt 4, "   /U", "Realiza un formato incondicional."
Pmt 5, "  /F:t", "Especifica el tamaño del diskette al que se le dará formato."
Pmt 6, "  /T:p", "Especifica el número de pistas por cara."
Pmt 7, "  /N:s", "Especifica el número de sectores por pista."
Pmt 8, "   /B", "Asigna espacio en el disco con formato para archivos de sistema."
Pmt 9, "   /S", "Copia los archivos de sistema en el diskette con formato."
Pmt 10, "   /1", "Da formato a una cara de un diskette."
Pmt 11, "   /4", "Da formato a diskette 5¼ (360Kb) en unidad de alta densidad."
Pmt 12, "   /8", "Da formato a ocho sectores por pista."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinFmt
IF s$ = Arriba$ THEN GOTO FinFmt

Fmt2:
DosMark " FORMAT ", "Prepara el formato de un disco para poder usarlo", 2, ""
Pmt 0, "", "Cuando se compran los diskettes, algunos no vienen lis-"
Pmt 1, "", "tos para ser utilizados y se les debe dar un 'formato'."
Pmt 2, "", "Esta operación consiste en poner marcas electrónicas en"
Pmt 3, "", "los discos para que puedan ser leídos o grabados por el"
Pmt 4, "", "sistema operativo."
Pmt 6, "", "Es muy importante saber que al ejecutarse este comando,"
Pmt 7, "", "se pierde la información que contiene el disco, por en-"
Pmt 8, "", "de, tenga mucho cuidado al usar FORMAT. Sin embargo, e-"
Pmt 9, "", "xisten algunos medios para recuperar los datos perdidos"
Pmt 10, "", "por este comando,pero no tienen un alto grado de efica-"
Pmt 11, "", "cia. Si usa inadebidamente a FORMAT, podría destruir el"
Pmt 12, "", "disco rígido. Si es cuidadoso, no tiene que asustarse."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinFmt
IF s$ = Arriba$ THEN GOTO Fmt1

FinFmt:
END SUB

SUB xLabel
Lbl1:
DosMark " LABEL  ", " Crea, cambia, o borra la etiqueta del volumen del disco", 1, "LABEL [unidad:] [etiqueta]"
Pmt 1, " unidad:", "Es la unidad de disco a «etiquetar»."
Pmt 3, "etiqueta", "Es el nuevo nombre de la etiqueta del volumen de disco."
Pmt 6, "", "La etiqueta que se crea con LABEL, es mostrada cuando"
Pmt 7, "", "se listan los directorios (DIR), o se usa el comando:"
Pmt 8, "", "VOL. El máximo número de caracteres que puede abarcar"
Pmt 9, "", "una etiqueta es 11. Los siguientes signos, no son vá-"
Pmt 10, "", "lidos: * ? / \ | . , ; : ^ & [ ] ( ) < > + =  Se pue-"
Pmt 11, "", "de omitir el nombre de una etiqueta, pulsando <ENTER>"
Pmt 12, "", "al invocar este comando."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinLbl
IF s$ = Arriba$ THEN GOTO FinLbl

FinLbl:
END SUB

SUB xMd
Md1:
DosMark "   MD   ", "Crea directorios", 1, "MD [unidad:] ruta"
Pmt 1, "unidad:", "Indica la unidad de disco donde se creará el directorio."
Pmt 3, " ruta", "Es la ruta de acceso, con el nombre del nuevo directorio."
Pmt 6, "", "El comando interno MD, también es llamado MKDIR, y sir-"
Pmt 7, "", "ve para crear directorios y sub-directorios. Los subdi-"
Pmt 8, "", "rectorios son directorios dentro de otros dir. Se puede"
Pmt 9, "", "decir que todos los directorios, son subdirectorios del"
Pmt 10, "", "directorio raiz C:\>  Los dir. se crearon para clasifi-"
Pmt 11, "", "car a los programas con un nombre: imagínese sino a to-"
Pmt 12, "", "dos los arch. de sus programas en un solo directorio."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinMd
IF s$ = Arriba$ THEN GOTO FinMd

FinMd:
END SUB

SUB xMem
Mem1:
DosMark "  MEM   ", "Muestra la cantidad de memoria libre y usada", 1, "MEM [/CLASSIFY | /DEBUG | /FREE | /M:módulo] [/PAGE]"
Pmt 1, "/CLASSIFY", "Clasifica a los programas por el uso de memoria."
Pmt 3, "  /DEBUG", "Muestra el estado de programas, y unidades internas."
Pmt 5, "  /FREE", "Informa la cantidad de memoria libre (convencional y superior)."
Pmt 7, "/M:módulo", "Muestra la memoria usada por el módulo especificado."
Pmt 9, "  /PAGE", "Despliega la información, pantalla por pantalla."
Pmt 11, "", "Si al ejecutar un programa, se le avisa de: falta de"
Pmt 12, "", "memoria, arranque el sistema presionando F5 o F8. No"
Pmt 13, "", "trate de solucionar sus problemas con este comando."
               
DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinMem
IF s$ = Arriba$ THEN GOTO FinMem

FinMem:
END SUB

SUB xMemmaker
Mmm1:
DosMark "MEMMAKER", "Ejecuta Memmaker (programa de optimización de memoria)", 1, "MEMMAKER [/B] [/BATCH] [/SESSION] [/SWAP:u] [/T] [/UNDO] [/W:t1,t2]"
Pmt 1, "  /B", "Presenta el Memmaker en monocromático."
Pmt 2, "/BATCH", "Ejecuta Memmaker en modo de proceso por lotes."
Pmt 3, "/BATCH2", "Ejecuta Memmaker en modo de proceso por lotes y salida."
Pmt 4, "/SESSION", "Usado por Memmaker durante la optimización."
Pmt 5, "/SWAP:u", "Señala la unidad, si el intercambio de unidades está activo."
Pmt 6, "  /T", "Desactiva la detección de redes IBM token-ring."
Pmt 7, " /UNDO", "Deshace los cambios hechos por Memmaker, en archivos de inicio."
Pmt 8, "/W:t1,t2", "Especifica la memoria superior, como reserva para los búferes."
Pmt 10, "", "Para poder utilizar Memmaker, debe poseer memoria exten-"
Pmt 11, "", "dida, y un procesador 80386 o 80486. No use este progra-"
Pmt 12, "", "ma bajo Windows, y sea muy cuidadoso con este comando."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinMmm
IF s$ = Arriba$ THEN GOTO FinMmm

FinMmm:
END SUB

SUB xMove
Mov1:
DosMark "  MOVE  ", "Mueve y renombra archivos y directorios", 1, "MOVE [/Y] [unidad:] [ruta] [archivo1 [,...] destino] [dir1 dir2]"
Pmt 1, "unidad:", "Unidad de disco deseada."
Pmt 2, " ruta", "Ruta para acceder a un archivo o directorio."
Pmt 3, "  /Y", "Suprime la solicitud de confirmación, al crear un directorio."
Pmt 4, "destino", "Representa la nueva ubicación del archivo."
Pmt 5, "archivo1", "Es el nombre del o los archivos a mover."
Pmt 6, "  dir1", "Especifica el directorio que desea renombrar."
Pmt 7, "  dir2", "Especifica el nuevo nombre del directorio."
Pmt 9, "", "Al mover la información, MOVE copia los archivos en un"
Pmt 10, "", "nuevo directorio y borra los archivos del dir. que se-"
Pmt 11, "", "leccionó. Esto resulta útil, porque además de la velo-"
Pmt 12, "", "cidad de transferencia, se renombrar archivos y dir."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinMov
IF s$ = Arriba$ THEN GOTO FinMov

FinMov:
END SUB