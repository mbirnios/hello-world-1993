DECLARE SUB DosMark (Vers$, Text$, Mode!, formato$)
DECLARE SUB Pmt (para!, P$, Ex$)
COMMON SHARED Mon$, Pl, Box, y, x, Lug$, Abajo$, Arriba$, Derecha$, Izquierda$, Ren$, CompletNom$, End$, Null$, LibroCom, LibroEnd, MonEstado, TurEst, PgDown$, PgUp$, Home$, Libro$
COMMON SHARED Num1, Num2, Num3, Num4, Num5, Num6, Num7, Cir1, Cir2, PanAba, PanDer, VariableTipo$, Tec$

'$DYNAMIC
DIM SHARED Pl(31), Box(7)

DEFSNG A-Z
SUB MxDos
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
END SUB

SUB xMsd
Msd1:
DosMark "  MSD   ", "Provee detallada información técnica sobre su computadora", 1, "MSD [/B] [/I] [/F[sendero] [/P[sendero] [/S[sendero]]"
Pmt 1, "sendero", "Especifica unidad, dir. y arch. donde se escribirá un informe."
Pmt 2, "  /B", "Ejecuta al MSD en blanco y negro."
Pmt 3, "  /I", "Especifica que MSD no detecte hardware inicialmente."
Pmt 4, "  /F", "Pide datos, y escribe un informe en el arch. especificado."
Pmt 5, "  /P", "Escribe un informe en un archivo, sin pedirle datos."
Pmt 6, "  /S", "Escribe un informe de resumen en el archivo indicado."
Pmt 8, "", "El MSD, es un sistema de dignósticos que se introdujo"
Pmt 9, "", "en las nuevas versiones del MS-DOS. Se pueden colocar"
Pmt 10, "", "parámetros, para ejecutar este programa, o de lo con-"
Pmt 11, "", "trario, escribir solamente MSD para entrar, y solici-"
Pmt 12, "", "tar los informes (Computer, TSR, Memory, Video, etc)."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinMsd
IF s$ = Arriba$ THEN GOTO FinMsd

FinMsd:
END SUB

SUB xPath
Pth1:
DosMark "  PATH  ", "  Muestra o establece ruta de búsqueda para arch. ejecutables", 1, "PATH [;] [[unidad:] ruta [;...]]"
Pmt 1, "unidad:", "Unidad de disco de la ruta de acceso a establecer."
Pmt 3, " ruta", "Ruta de acceso hacia los arch. ejecutables."
Pmt 5, "   ;", "Borra las rutas de acceso, y ordena buscar en el dir. actual."
Pmt 7, "", "Este comando le indica al sistema operativo, en qué di-"
Pmt 8, "", "rectorios debe buscar archivos ejecutables. Esto le po-"
Pmt 9, "", "sibilita ejecutar archivos (.COM .EXE .BAT), sin impor-"
Pmt 10, "", "tar el directorio en el que se encuentre. Si sólo tipea"
Pmt 11, "", "PATH se le mostrarán las rutas de búsqueda actuales. El"
Pmt 12, "", "comando, es ideal para colocarlo en el AUTOEXEC.BAT."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinPth
IF s$ = Arriba$ THEN GOTO FinPth

FinPth:
END SUB

SUB xPrint
Prt1:
DosMark " PRINT  ", "Imprime archivo de texto, mientras se usan otros comandos", 1, "PRINT [/D:disp] [/B:tam] [/U:] [/M:] [/S:] [/Q:num] [/T] [archivo] [/C] [/P]"
Pmt 1, " /D:disp", "Especifica un dispositivo de impresión."
Pmt 2, " /B:tam", "Establece tamaño de búfer interno (en bytes)."
Pmt 3, "   /U:", "Tiempo máximo de espera para la disponibilidad de la impresora."
Pmt 4, "   /M:", "Especifica el tiempo máximo que toma para imprimir un carácter."
Pmt 5, "   /S:", "Asigna un tiempo especificado para la impresión de fondo."
Pmt 6, " /Q:num", "Especifica un número máximo de archivos permitidos en cola."
Pmt 7, "   /T", "Retira a todos los archivos de la cola de impresión."
Pmt 8, " archivo", "Es el archivo a imprimir. Debe estar en el dir. corriente."
Pmt 9, "   /C", "Cancela impresión del archivo anterior y los posteriores."
Pmt 10, "   /P", "Agrega archivo anterior y posteriores, a la cola de impresión."
Pmt 12, "", "IMPORTANTE: Luego de los parámetros /U: /M: /S: debe colo-"
Pmt 13, "", "car un valor numérico, para ser interpretado por PRINT."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinPrt
IF s$ = Arriba$ THEN GOTO FinPrt

Prt2:
DosMark " PRINT  ", "Imprime archivo de texto, mientras se usan otros comandos", 2, ""
Pmt 0, "", "Al utilizar la opción /D de este comando externo, los"
Pmt 1, "", "dispositivos que puede especificar como puertos son:"
Pmt 2, "", "LPT1, LPT2, LPT3, COM1, COM2, COM3, y  COM4. El valor"
Pmt 3, "", "predeterminado es LPT1, también llamado PRN."
Pmt 5, "", "Los modificadores /Q /B /U /M /S /Q se pueden usar la"
Pmt 6, "", "primera vez que ejecute PRINT luego de haber iniciado"
Pmt 7, "", "el sistema."
Pmt 9, "", "Para instalar PRINT con los modificadores predetermi-"
Pmt 10, "", "nados, o presentar el contenido de: la cola de impre-"
Pmt 11, "", "sión sin afectar la cola, se debe escribir solamente:"
Pmt 12, "", "PRINT  ( sin ningún parámetro )."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinPrt
IF s$ = Arriba$ THEN GOTO Prt1

FinPrt:
END SUB

SUB xRd
Rd1:
DosMark "   RD   ", "Elimina un directorio", 1, "RD [unidad:] ruta"
Pmt 1, "unidad:", "Unidad de disco donde se encuentra el directorio."
Pmt 2, " ruta", "Ruta de acceso con el nombre del directorio."
Pmt 4, "", "Este comando interno, es también conocido como RMDIR. Antes"
Pmt 5, "", "de eliminar un directorio, se deben eliminar los archivos y"
Pmt 6, "", "subdirectorios que contenga: el dir. debe estar vacío (sal-"
Pmt 7, "", "vo los símbolos . y ..) Asegúrese que no haya arch. ocultos"
Pmt 8, "", "con dir/a. No se puede borrar el dir. actual con RD: se de-"
Pmt 9, "", "be pasar a un directorio diferente y ejecutar el comando."
Pmt 10, "", "Si usa la barra inversa (\), antes del primer directorio en"
Pmt 11, "", "la ruta, se considera a ese dir. como un sub-directorio del"
Pmt 12, "", "raiz, sin importar el directorio corriente."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinRd
IF s$ = Arriba$ THEN GOTO FinRd

FinRd:
END SUB

SUB xRename
Ren1:
DosMark " RENAME ", "Renombra archivos", 1, "RENAME [unidad:] [ruta] archivo1 archivo2"
Pmt 1, " unidad:", "Unidad de disco donde se encuentra el archivo."
Pmt 3, "  ruta", "Ruta de acceso hacia el archivo. "
Pmt 5, "archivo1", "Nombre del archivo a renombrar."
Pmt 7, "archivo2", "Nuevo nombre asignado al archivo."
Pmt 9, "", "El comando RENAME, es idéntico al comando REN. Obser-"
Pmt 10, "", "ve que no podrá especificar una nueva unidad ni ruta,"
Pmt 11, "", "para el archivo destino. Se pueden usar los comodines"
Pmt 12, "", "al renombrar archivos (Ej: RENAME  *.TXT  *.DOC)."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinRen
IF s$ = Arriba$ THEN GOTO FinRen

FinRen:
END SUB

SUB xTime
Tme1:
DosMark "  TIME  ", "Muestra o establece la hora", 1, "TIME [hh:[mm:[ss:[cc:]]] [A|P]]"
Pmt 1, "  hh:", "Tiempo expresado en horas."
Pmt 3, "  mm:", "Tiempo expresado en minutos."
Pmt 5, "  ss:", "Tiempo expresado en segundos."
Pmt 7, "  cc:", "Tiempo expresado en centésimas de segundo."
Pmt 9, " [A|P]", "Indica AM o PM, si la cantidad está entre 0 y 12."
Pmt 11, "", "Si escribe TIME sin parámetros, será consultado para"
Pmt 12, "", "cambiar la hora. Presione <ENTER> para conservarla."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinTme
IF s$ = Arriba$ THEN GOTO FinTme

FinTme:
END SUB

SUB xTree
Tre1:
DosMark "  TREE  ", "   Muestra estructura gráfica del directorio de unidad o ruta", 1, "TREE [unidad:] [ruta] [/F] [/A]"
Pmt 1, "unidad:", "Unidad de disco donde se ejecutará este comando."
Pmt 3, " ruta", "Ruta de acceso a listarse."
Pmt 5, "  /F", "Muestra los archivos de cada directorio."
Pmt 7, "  /A", "Usa ASCII en lugar de caracteres extendidos."
Pmt 9, "", "Este comando presenta una lista de los directorios, que"
Pmt 10, "", "puede incluir sus archivos (/F). La opción /A, es usada"
Pmt 11, "", "para reemplazar: conexiones gráficas, por caracteres de "
Pmt 12, "", "textos, y que puedan ser impresos en algunas PC."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinTre
IF s$ = Arriba$ THEN GOTO FinTre

FinTre:
END SUB

SUB xType
Typ1:
DosMark "  TYPE  ", "Muestra el contenido de un archivo texto", 1, "TYPE [unidad:] [ruta] archivo"
Pmt 1, "unidad:", "Unidad de disco donde se encuentra el archivo a mostrar."
Pmt 2, " ruta", "Ruta de acceso hacia el archivo a procesar."
Pmt 3, "archivo", "Nombre del archivo que será visualizado."
Pmt 5, "", "Este comando es usado para examinar un archivo de texto"
Pmt 6, "", "sin modificarlo. En realidad puede visualizar cualquier"
Pmt 7, "", "tipo de archivo, pero podrán aparecer caracteres raros."
Pmt 8, "", "Eso se debe, a que está visualizando un archivo binario"
Pmt 9, "", "o un arch. creado por un programa. Si el archivo a mos-"
Pmt 10, "", "trarse es demasiado extenso, use el comando MORE, junto"
Pmt 11, "", "con TYPE (Ej: TYPE bal-mar.doc | MORE). Para poder usar"
Pmt 12, "", "'|' deberá difinir la variable TEMP en el AUTOEXEC.BAT."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinTyp
IF s$ = Arriba$ THEN GOTO FinTyp

FinTyp:
END SUB

SUB xUndelete
Und1:
DosMark "UNDELETE", "Restablece archivos eliminados previamente con DEL", 1, "UNDELETE [/DT|/DS|/DOS] [/LIST|/ALL|/PURGE|/STATUS|/LOAD|/UNLOAD|/S|/T[-x]]"
Pmt 1, "  /DT", "Usa sólo los archivos Registro de eliminación."
Pmt 2, "  /DS", "Usa sólo los archivos Centinela de eliminación."
Pmt 3, "  /DOS", "Usa sólo el directorio del DOS."
Pmt 4, " /LIST", "Lista los archivos eliminados disponibles a recuperar."
Pmt 5, "  /ALL", "Restablece archivos especificados sin confirmación."
Pmt 6, "/PURGE", "Limpia el contenido del directorio centinela de eliminación."
Pmt 7, "/STATUS", "Muestra el estado de Restablecer."
Pmt 8, " /LOAD", "Carga al comando con las opciones de UNDELETE.INI."
Pmt 9, "/UNLOAD", "Se descarga el comando de la memoria."
Pmt 10, "   /S", "Activa Centinela de eliminación como método de protección."
Pmt 11, " /T[-x]", "Activa Registro de eliminación como método de protección."
Pmt 13, "", "Se puede agregar la ruta de acceso antes de los parámetros."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinUnd
IF s$ = Arriba$ THEN GOTO FinUnd

Und2:
DosMark "UNDELETE", "Restablece archivos eliminados previamente con DEL", 2, ""
Pmt 0, "", "Si escribe UNDELETE sin modificadores, se listará la"
Pmt 1, "", "cantidad de archivos que pueden ser recuperados, uno"
Pmt 2, "", "por uno. Si desea recuperar el archivo, deberá colo-"
Pmt 3, "", "car la primer letra del mismo."
Pmt 5, "", "No siempre se puede recuperar la información. Después"
Pmt 6, "", "de haber creado, borrado o modificado archivos, le va"
Pmt 7, "", "a resultar muy difícil usar con éxito este comando."
Pmt 9, "", "El comando externo UNDELETE no puede recuperar direc-"
Pmt 10, "", "torios borrados, ni archivos cuyo directorio ya había"
Pmt 11, "", "sido eliminado. Por eso antes de remover cada archivo"
Pmt 12, "", "asegúrese que sea el correcto, o no lo podrá salvar."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinUnd
IF s$ = Arriba$ THEN GOTO Und1

FinUnd:
END SUB

SUB xVer
Ver1:
DosMark "  VER   ", "Muestra el número de versión del MS-DOS", 1, "VER  (No posee parámetros)"
Pmt 4, "", "Este comando, simplemente muestra el número de versión"
Pmt 5, "", "del MS-DOS. Se presupone que cuanto mayor es dicho nú-"
Pmt 6, "", "mero, mas reciente será la versión: por eso la versión"
Pmt 7, "", "6.0 es más añeja que la 6.2 "

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinVer
IF s$ = Arriba$ THEN GOTO FinVer
FinVer:
END SUB

SUB xVol
Vol1:
DosMark "  VOL   ", "  Muestra el Nº de serie del disco, y la etiqueta de volumen", 1, "VOL [unidad:]"
Pmt 2, "unidad:", "Unidad donde está el disco cuya etiqueta y Nº de serie se verá."
Pmt 5, "", "Si ejecuta VOL sin parámetros, se presentará la eti-"
Pmt 6, "", "queta del volumen de disco en la unidad actual. Este"
Pmt 7, "", "comando permite visualizar el Nº de serie, de discos"
Pmt 8, "", "que tengan formato dado por FORMAT del DOS 4.0 o su- "
Pmt 9, "", "perior, y luego su etiqueta (si la posee)."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO FinVol
IF s$ = Arriba$ THEN GOTO FinVol
FinVol:
END SUB

SUB xXcopy
xxx1:
DosMark " XCOPY  ", "Copia archivos y árboles de directorios", 1, "XCOPY origen [destino] [/A | /M] [/D:fecha] [/P] [/S[/E]] [/V] [/W]"
Pmt 1, " origen", "Especifica los archivos a copiar."
Pmt 2, " destino", "Especifica el lugar y/o nombre de los archivos nuevos."
Pmt 3, "   /A", "Copia con el indicador lectura-escritura, sin afectarlo."
Pmt 4, "   /M", "Copia con el indicador lectura-escritura, y lo desactiva."
Pmt 5, "/D:fecha", "Copia arch. modificados después de la fecha especificada."
Pmt 6, "   /P", "Avisa antes de crear cada archivo destino."
Pmt 7, "   /S ", "Copia directorios y subdirectorios, excepto los vacíos."
Pmt 8, "   /E ", "Copia subdirectorios, aunque estén vacíos."
Pmt 9, "   /V", "Verifica cada archivo nuevo."
Pmt 10, "   /W", "Solicita que presione una tecla antes de iniciar el proceso."
Pmt 12, "", "Este comando, NO copia archivos ocultos ni de sistemas, a"
Pmt 13, "", "partir de la vesión 6.0 del MS-DOS."

DO
  s$ = INKEY$
LOOP UNTIL s$ = Arriba$ OR s$ = Abajo$ OR s$ = CHR$(27)
IF s$ = CHR$(27) THEN GOTO Finxxx
IF s$ = Arriba$ THEN GOTO Finxxx

Finxxx:
END SUB