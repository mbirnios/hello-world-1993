DECLARE SUB DrawMon ()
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
COMMON SHARED Mon$, Pl, Box, y, x, Lug$, Abajo$, Arriba$, Derecha$, Izquierda$, Ren$, CompletNom$, End$, Null$, LibroCom, LibroEnd, MonEstado, TurEst, PgDown$, PgUp$, Home$, Libro$
COMMON SHARED Num1, Num2, Num3, Num4, Num5, Num6, Num7, Cir1, Cir2, PanAba, PanDer, VariableTipo$, Tec$

'$DYNAMIC
DIM SHARED Pl(31), Box(7)

DEFSNG A-Z
SUB Monit
DIM Tec$(19)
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
SCREEN 0
BLOAD "Monitor.bsv"
Tec$(1) = "                            !El Monitor%"
Tec$(3) = "  A la hora de comprar una computadora se le da importancia a muchas cosas   "
Tec$(4) = "  pero no se le da al@Monitor%la importancia que se le debería dar, ya que   "
Tec$(5) = "  es muy difícil trabajar cuando el monitor^Parpadea% porque produce dolo-   "
Tec$(6) = "  res de cabeza. Para saber que monitor debe comprar, primero debe conocer   "
Tec$(7) = "  varios aspectos sobre los monitores:                                       "
Tec$(9) = "  Todo lo que el monitor muestra, está formado por pequeños puntos. Si nos   "
Tec$(10) = "  acercamos mucho a la pantalla apenas se podrían distinguir. Los gráficos  "
Tec$(11) = "  y los caracteres están formados por una sucesión determinada de puntos.   "
Tec$(13) = "  Estos pequeños puntos se llaman!Pixeles%. Un pixel, es el punto más chi-  "
Tec$(14) = "  co que un monitor puede dibujar (es la unidad más chica con la que puede  "
Tec$(15) = "  trabajar). Cuantos más@Pixeles%haya en una pantalla más nítidas se verán  "
Tec$(16) = "  las imágenes."
Tec$(19) = "  Presione!ENTER%para seguir o Esc para Salir."
GOSUB PrintTec
GOSUB Espera
Tec$(2) = "  Un Monitor, puede llegar a graficar un máximo de#Pixeles%, (Los horizon-   "
Tec$(3) = "  tales por los verticales). La #Resolución% es la cantidad de pixeles ho-   "
Tec$(4) = "  rizontales por verticales; por ejemplo: un monitor con una resolución de   "
Tec$(5) = " $640x480%es un monitor que puede gráficar 640 pixeles horizontales, y 480   "
Tec$(6) = "  pixeles verticales.                                                        "
Tec$(8) = "  Cuanto más alta sea la resolución mejor se verán las imágenes que el mo-   "
Tec$(9) = "  nitor represente. Se debe tener en cuenta que, para una resolución dema-   "
Tec$(10) = "  siada elevada (@1024x768%), se necesita un monitor más grande. Estas son  "
Tec$(11) = "  las equivalencias de los tamaños de los monitores según la resolución:    "
Tec$(13) = "  !Resolución               Tamaño del Monitor (Pulgadas)%                  "
Tec$(15) = "    640x480                            14" + CHR$(34)
Tec$(16) = "    800x600                            17" + CHR$(34)
Tec$(17) = "    1024x768                           21" + CHR$(34)
Tec$(19) = "  Presione!ENTER%para seguir o Esc para Salir."
GOSUB PrintTec
GOSUB Espera
Tec$(2) = " $La Razón de Refresco:%El monitor crea las imagénes al apuntar un rayo de   "
Tec$(3) = "  electrones a la superficie interna de un «tubo de cristal», cubierto por   "
Tec$(4) = "  sustancias químicas fosfóricas (O sea al interior de la pantalla). Estas   "
Tec$(5) = "  sustancias forsfóricas brillan cuando los#Electrones%chocan contra ellas   "
Tec$(6) = "  formando la imágen. El cañon que lanza los electrones comienza en la es-   "
Tec$(7) = "  quina superior izquierda, y termina en la inferior derecha, luego de ha-   "
Tec$(8) = "  ber dibujado la pantalla entera.                                           "
Tec$(10) = "  La@Razón de Refresco%es la cantidad de veces en que se dibuja una panta-  "
Tec$(11) = "  lla entera en un segundo.                                                 "
Tec$(13) = "  Dicha razón se mide en!Hertzios (Hz)%, por ejemplo un monitor debe tener  "
Tec$(14) = "  por lo menos$70 Hz%de Razón de Refresco ( La Razón de Refresco puede va-  "
Tec$(15) = "  riar según la resolución del monitor ) para no parpadear.                 "
Tec$(19) = "  Presione!ENTER%para seguir o Esc para Salir.                              "
GOSUB PrintTec
GOSUB Espera
Tec$(2) = "  Esto significa que los monitores parpadean, cuando tiene la Razón de Re-   "
Tec$(3) = "  fresco baja;porque cuando el cañon pasa de la esquina inferior derecha a   "
Tec$(4) = "  la superior izquierda para comenzar a dibujar nuevamente la imágenes, la   "
Tec$(5) = "  que acababa de dibujar ya se desvaneció.@Cuanto mayor resulte ser la Ra-%  "
Tec$(6) = " @zón de Refresco, mejor será el monitor.%                                   "
Tec$(8) = " $Los gráficos Granulados - El Dot Pitch:%Como vimos antes, la porción más   "
Tec$(9) = "  chica que un monitor puede dibujar se llama pixel, y la resolución es el   "
Tec$(10) = "  número de!pixeles horizontales por verticales.%En una resolución más al-   "
Tec$(11) = "  ta, existen más pixeles que deben entrar en una porción del monitor, por  "
Tec$(12) = "  lo tanto, esos pixeles deben estar más juntos (más apretujados entre sí)  "
Tec$(13) = "  Entre pixel y pixel existe una pequeña distancia, la cual ni siquiera se  "
Tec$(14) = "  puede ver. Esta distancia se llama:^Dot Pitch o Distancia entre puntos.%  "
Tec$(15) = "  Por lo tanto, si un Monitor posee mucha distancia entre puntos, los grá-  "
Tec$(16) = "  ficos se verán#Granulados%y la imágen no sera nítida.                     "
Tec$(19) = "  Presione!ENTER%para seguir o Esc para Salir.                              "
GOSUB PrintTec
GOSUB Espera
Tec$(2) = " $La Memoria de Video:%Al igual que las computadoras necesitan memoria, el   "
Tec$(3) = "  monitor también. Las imágenes se expresan en el monitor en Bytes digita-   "
Tec$(4) = "  les, que forman los gráficos. Estos Bytes estás compuestos por un número   "
Tec$(5) = "  de@Bits digitales%que forman el Byte.                                      "
Tec$(7) = "  Los gráficos muy extensos, que posean varios colores, alta resolulución,   "
Tec$(8) = "  y ocupen muchos Bytes, requieren mucha memoria para ser visualizados.      "
Tec$(9) = "  Por ejemplo, un Monitor con color de 24 Bits, resolución de 1600x1200, y   "
Tec$(10) = "  unos 16 millones de colores, necesita#6 MegaBytes de memoria (6MB).%       "
Tec$(12) = "  En la página siguiente, hay un esquema que indica la!Cantidad de Memoria% "
Tec$(13) = "  mínima que se nesecita para cada Resolución, cantidad de Bits y de colo-  "
Tec$(14) = "  res disponibles como máximo.                                              "
Tec$(19) = "  Presione!ENTER%para seguir o Esc para Salir.                              "
GOSUB PrintTec
GOSUB Espera
Tec$(1) = "^ Resolución    Cantidad de Bits     Cantidad de colores    Memoria mínima  %"
Tec$(2) = "^                                                            en MegaBytes   %"
Tec$(3) = "!  640x480             4                     16                  0. 25      %"
Tec$(4) = "!  640x480             8                     256                 0. 50      %"
Tec$(5) = "!  640x480             16                   65.536               1. 00      %"
Tec$(6) = "!  640x480             24                 16.777.216             1. 00      %"
Tec$(7) = "!  800x600             4                     16                  0. 25      %"
Tec$(8) = "!  800x600             8                     256                 0. 50      %"
Tec$(9) = "!  800x600             16                   65.536               1. 00      %"
Tec$(10) = "!  800x600             24                 16.777.216             1. 50     %"
Tec$(11) = "!  1024x768            4                     16                  0. 50     %"
Tec$(12) = "!  1024x768            8                     256                 1. 00     %"
Tec$(13) = "!  1024x768            16                   65.536               1. 50     %"
Tec$(14) = "!  1024x768            24                 16.777.216             2. 50     %"
Tec$(15) = "!  1280x1024           4                     16                  1. 00     %"
Tec$(16) = "!  1280x1024           8                     256                 1. 50     %"
Tec$(17) = "!  1280x1024           16                   65.536               2. 50     %"
Tec$(19) = "   Presione!ENTER%para seguir o Esc para Salir.                             "
GOSUB PrintTec
GOSUB Espera
Tec$(1) = " ^Resolución    Cantidad de Bits     Cantidad de colores    Memoria mínima  %"
Tec$(2) = " ^                                                           en MegaBytes   %"
Tec$(3) = " !1280x1024            24                 16.777.216             4. 00      %"
Tec$(4) = " !1600x1200            4                     16                  1. 00      %"
Tec$(5) = " !1600x1200            8                     256                 2. 00      %"
Tec$(6) = " !1600x1200            16                   65.536               4. 00      %"
Tec$(7) = " !1600x1200            24                 16.777.216             6. 00      %"
Tec$(11) = " $NOTA:%La resolución, el Dot Pitch, la cantidad de colores y Bits, el mí-  "
Tec$(12) = "  nimo de memoria disponible, y el resto de datos de su monitor, los puede  "
Tec$(13) = "  encontrar en la documentación que viene junto con la caja del monitor; o  "
Tec$(14) = "  sino, puede ejecutar programas de testeos y estadísticas, para enterarse  "
Tec$(15) = "  de dichos conceptos.                                                      "
Tec$(19) = "  Presione!ENTER%para seguir o Esc para Salir."
GOSUB PrintTec
GOSUB Espera
GOTO FinMon


Espera:
WHILE INKEY$ <> "": WEND
DO
  DO
    Ask$ = INKEY$
  LOOP UNTIL Ask$ = CHR$(13) OR Ask$ = CHR$(27)

  IF Ask$ = CHR$(13) THEN
    FOR Numsd = 1 TO 19
      Tec$(Numsd) = ""
    NEXT
    CLS
    BLOAD "Monitor.bsv"
    RETURN
  END IF
  IF Ask$ = CHR$(27) THEN CLS : END
LOOP


PrintTec:
COLOR 7, 0
SOUND 37, 2
b = 1: FOR R = 1 TO UBOUND(Tec$): b = b + 1: LOCATE b, 3
IF INSTR(Tec$(R), "%") <> 0 THEN
  IF INSTR(Tec$(R), "!") <> 0 THEN SelCol = Pl(12): Cad$ = "!"
  IF INSTR(Tec$(R), "@") <> 0 THEN SelCol = Pl(3): Cad$ = "@"
  IF INSTR(Tec$(R), "#") <> 0 THEN SelCol = Pl(9): Cad$ = "#"
  IF INSTR(Tec$(R), "$") <> 0 THEN SelCol = Pl(15): Cad$ = "$"
  IF INSTR(Tec$(R), "^") <> 0 THEN SelCol = Pl(13): Cad$ = "^"
  ColCol = INSTR(Tec$(R), Cad$): DesCol = INSTR(Tec$(R), "%")
  Pri$ = MID$(Tec$(R), 1, ColCol - 1)
  Seg$ = MID$(Tec$(R), ColCol + 1, DesCol - ColCol - 1)
  Ter$ = MID$(Tec$(R), DesCol + 1)
  PRINT Pri$; " ";: COLOR SelCol
  IF INSTR(Tec$(R), Cad$) = 1 THEN
    LOCATE b, 3: PRINT Seg$; " ";
  ELSE
    PRINT Seg$; " ";
  END IF
  COLOR Pl(7): PRINT Ter$;
ELSE
  PRINT Tec$(R): COLOR 7
END IF

NEXT
RETURN


FinMon:
ERASE Tec$
CLS
OPEN "setup.dat" FOR RANDOM AS #1
GET #1, 1, Mon$
IF Mon$ = "C" THEN SCREEN 9 ELSE SCREEN 3
CLOSE #1
CALL Computer
LOCATE 2, 2: PRINT " Seleccione el tema que desee con las te_"
LOCATE 3, 2: PRINT " clas de cursor , y  presione  la tecla"
LOCATE 4, 2: PRINT " ENTER cuando esté listo."
COLOR 15, 0
LOCATE 6, 5: PRINT " El DOS     "
COLOR 7, 0
LOCATE 7, 5: PRINT " El Teclado "
LOCATE 8, 5: PRINT " El Monitor "
LOCATE 11, 3: PRINT "Presione Esc para "; VariableTipo$
END SUB