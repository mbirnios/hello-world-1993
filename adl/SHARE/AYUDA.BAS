DECLARE SUB Listado (Ren$(), MinRen%, MaxRen%, StartCol%, EndCol%, Modo%)
DECLARE SUB Barra (Ren$(), MinRen%, MaxRen%, StartCol%, EndCol%, Extra$())
DECLARE SUB CLRALT ()
DECLARE SUB Accion (Ac$)
DECLARE SUB Rapida (Tex$)
DECLARE SUB Estrellas ()
DECLARE SUB Recuadro (Col1%, Col2%, Row1%, Row2%, Letra%, Fondo%, Modo%)
DECLARE SUB Logo ()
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


SUB Acerca
COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas
OPEN "adl.cfg" FOR RANDOM AS #1
   GET #1, 5, Inmo$
CLOSE
Inmo$ = " " + Inmo$ + STRING$(46 - LEN(Inmo$), " ")

Recuadro 15, 65, 5, 19, 8, 7, SI
COLOR 8, 7
LOCATE 6, 17:  PRINT "             ÆLQUI∩DεX DεLUXε 1.0               "
LOCATE 7, 17:  PRINT "                                                "
LOCATE 8, 17:  PRINT " ┌──┐            M∩ß SiSτεMÆS.                  "
LOCATE 9, 17:  PRINT " │──│ ┌\         MÆRiÆ∩O ∩icólÆS ßir∩ios        "
LOCATE 10, 17: PRINT " ⌡  └ │ ) ┬      Este Soƒt ha sido creado en    "
LOCATE 11, 17: PRINT "      └/  │      la República Argentina.        "
LOCATE 12, 17: PRINT "          └─┤    Todos los derechos reservados. "
LOCATE 13, 17: PRINT "                                                "
LOCATE 14, 17: PRINT "Instalado para uso exclusivo en:                "
LOCATE 15, 17: COLOR 12, 0: PRINT Inmo$;: COLOR 8, 7
LOCATE 16, 17: PRINT "                                                "
LOCATE 17, 17: PRINT "Este Soƒt ∙ ES SHAREWARE ∙, por lo tanto  puede "
LOCATE 18, 17: PRINT "distribuirlo libremente en donde quiera.        "
SLEEP 12
Recuadro 15, 65, 5, 19, 0, 0, SI
Estrellas

Rapida "Clear"
Accion "Clear"
CLRALT
Estrellas
LOCATE , , 0
END SUB

SUB AyudaGral
SA = AYUDA
ComienzoAyuda:
Recuadro 2, 79, 5, 19, 8, 7, SI
Recuadro 2, 79, 5, 7, 8, 7, SI
COLOR 8, 7
LOCATE 7, 2: PRINT "├"
LOCATE 7, 79: PRINT "┤"
LOCATE 6, 4: PRINT "Ayuda general, índice temático sobre Alquindex DeLuxe."
REDIM Reng(75) AS STRING

Reng(0) = "08071500"
Reng(1) = " Introucción al Alquindex DeLuxe"
Reng(2) = " Como usar apropiadamente esta Ayuda"
Reng(3) = " Almacenado, eliminando y modificando datos"
Reng(4) = " Imprimiendo los recibos mensuales para Propietarios e Inquilinos"
Reng(5) = " Listando y visualizando los datos incorporados"
Reng(6) = " Ajustando el sistema a sus comodidades"
Reng(7) = " Haciendo un resguardo de la información almacenada"
Reng(8) = " Saliendo del Alquindex DeLuxe debidamente"
Reng(9) = " Posibles problemas y soluciones"
Reng(10) = " Los requerimientos y limitaciones de Alquindex"
Listado Reng(), 8, 18, 3, 79, SI
IF Reng(1) = "Esc" THEN GOTO FinAyuda
Comando$ = LEFT$(Reng(1), 4)

GOSUB Vent
ERASE Reng
DIM Reng(75) AS STRING

SELECT CASE Comando$
   CASE " Int": GOSUB Ayuda1
   CASE " Com": GOSUB Ayuda2
   CASE " Alm": GOSUB Ayuda3
   CASE " Imp": GOSUB Ayuda4
   CASE " Lis": GOSUB Ayuda5
   CASE " Aju": GOSUB Ayuda6
   CASE " Hac": GOSUB Ayuda7
   CASE " Sal": GOSUB Ayuda8
   CASE " Pos": GOSUB Ayuda9
   CASE " Los": GOSUB Ayuda0
END SELECT

Ayuda1:
   Reng(0) = "08071500"
   Reng(1) = " @PRIMEROS CONTACTOS # Para empezar no se asuste, el Alquindex DeLuxe o ADL, "
   Reng(2) = " es más fácil de lo que lo imagina. Si es la primera vez que usa un  compu_"
   Reng(3) = " tador personal, es muy  natural que le resulte  dificultoso, pero  no sólo"
   Reng(4) = " con el ADL, sino con todas las aplicaciones del  mismo. Si ya tiene  expe_"
   Reng(5) = " riencia, le resultará aún más fácil el uso  de este Soƒtware (Este término"
   Reng(6) = " significa la aplicación, el programa en sí).                              "
   Reng(7) = " Además, no se olvide que la experiencia la da el tiempo.                  "
   Reng(8) = "                                                                           "
   Reng(9) = " Alquindex, fué creado para ayudar. Con él, olvídese de los  recibos a mano"
  Reng(10) = " y todos los papeles de sobra. ADL, lleva un control de Comisiones,  Venci_"
  Reng(11) = " mientos de Contratos, Recibos mensuales, Punitorios, Propietarios e Inqui_"
  Reng(12) = " linos, y muchas facilidades más.                                          "
  Reng(13) = "                                                                           "
  Reng(14) = " @COMENZANDO A USAR ADL # Vuelvo a repetir, es  muy  fácil. Es por medio  de"
  Reng(15) = " menúes. Para recorrer los menúes se usan las teclas de  cursor, " + CHR$(27) + ", y se"
  Reng(16) = " oprime <ε∩TεR> en el ítem seleccionado. El ítem en el que se está posesio_"
  Reng(17) = " nado se distingue porque tiene colores inversos a los demás.              "
  Reng(18) = " En la parte superior derecha de algunos menúes  aparece  la 'Flechita' que"
  Reng(19) = " se puede tocar en ese momento. Por ejemplo aquí arriba.                   "
  Reng(20) = "                                                                           "
  Reng(21) = " @USANDO LOS MENUES # Hay dos tipos de menúes. El Fijo y el Descolgable.    "
  Reng(22) = " Menú fijo  Es el más sencillo de los dos, para seleccionar un ítem  se u_"
  Reng(23) = " san los cursores  para posesionarse sobre el y el <ε∩TεR> para confirmar"
  Reng(24) = " la opción. Desde el menú pricipal se  accede a los  sub-menúes  correspon_"
  Reng(25) = " dientes, visualizando opciones más detalladas del ítem anterior.          "
  Reng(26) = " Este menú está situado en el medio de la pantalla si está activo.         "
  Reng(27) = "                                                                           "
  Reng(28) = " Menú descolgable  Es fácil, pero un poco más complicado que el  anterior,"
  Reng(29) = " ya que posee múltiples formas de acceder a un ítem. Este, está  ubicado en"
  Reng(30) = " una barra, arriba de las estrellitas cuando está activo (Un menú se  puede"
  Reng(31) = " activar o desactivar en la instalación de ADL, o en el  menú de  opciones,"
  Reng(32) = " con el ítem DEFINIR MENUES). A este  menú se accede  presionando  la tecla"
  Reng(33) = " <ALT> sola, o simultaneamente con la primera letra del menú a  elegir. Por"
  Reng(34) = " ejemplo <ALT> + C, para ir al menú de Contratos. Una vez en el menú elegi_"
  Reng(35) = " do, se pueden usar los cursores  o las letras resaltadas para  elegir un"
  Reng(36) = " ítem, o los cursores " + CHR$(27) + " para cambiar el menú.                             "
  Reng(37) = " Cuando este menú esta activo, se pueden acceder a las diferentes  opciones"
  Reng(38) = " de cada menu usando también, las  'Teclas sensibles'  de cada  Item.  Esto"
  Reng(39) = " significa que la mayoría de ítems, tiene asignada una  combinación de  dos"
  Reng(40) = " teclas, para acceder rápidamente a él. Por ejemplo, para crear un Contrato"
  Reng(41) = " en vez de ir al Menú, y presionar <ε∩TεR>, se presionan CTRL + A, en forma"
  Reng(42) = " simultanea. La combinación de teclas para cada ítem se  encuentra al  lado"
  Reng(43) = " derecho del mismo.                                                        "
  Reng(44) = " Si le resulta difícil este sistema, comience usando el otro  sistema hasta"
  Reng(45) = " que este más 'ducho'.                                                     "
  
   Listado Reng(), 8, 18, 3, 79, NO
GOTO ComienzoAyuda

Ayuda2:
   Reng(0) = "08071500"
   Reng(1) = " @ITEMS & TEXTOS # Para sacarle el jugo a  esta ayuda, debe aprender a usar_"
   Reng(2) = " la debidamente. El menú de  ayuda consta de  3 Items: Ayuda General, Ayuda"
   Reng(3) = " al Instante y Acerca De ADL. A continuación la  explicación de cada uno.  "
   Reng(4) = " Para recorrer los textos se usan los cursores, , y en la parte  superior"
   Reng(5) = " derecha aparece cuál se puede usar en ese momento.                        "
   Reng(6) = " @AYUDA GENERAL # Es la ayuda  en la que  está  ahora.  Una  vez que  accede"
   Reng(7) = " por medio del Menú, o con la  combinación CTRL + F1, aparecen los  temas a"
   Reng(8) = " leer. Para un mejor entendimiento, es recomendable ir  en el orden en  que"
   Reng(9) = " se presentan.                                                             "
  Reng(10) = " @AYUDA AL INSTANTE # ¿ Qué pasaría si se  encontrase en medio  de  la crea_"
  Reng(11) = " ción de un contrato, y no supiera como grabarlo luego ? Podría  pulsar F1,"
  Reng(12) = " y aparecería 'Al Instante', la ayuda sobre el tema  en que  estaba  traba_"
  Reng(13) = " jando en ese mmento (Sobre los contratos en el caso  anterior, por ejemplo"
  Reng(14) = " @ACERCA DE ADL # Este, presisamente no  es un ítem  de  ayuda, sino que son"
  Reng(15) = " datos acerca de Alquindex. Por ejemplo mi nombre, (El del autor),  Mariano"
  Reng(16) = " Nicólas Birnios.                                                          "
  
   Listado Reng(), 8, 18, 3, 79, NO
GOTO ComienzoAyuda

Ayuda3:
   Reng(0) = "08071500"
   Reng(1) = " @CARGANDO LOS DATOS EN ADL # Básicamente  lo que  un Soƒtware hace, es pro_"
   Reng(2) = " cesar los datos que el usuario introduce para obtener los resultados.     "
   Reng(3) = " Por eso, lo primero que debe aprenderse es a  introducir datos en él. Para"
   Reng(4) = " introducir  los datos de un  Contrato  en el ADL, se  debe acceder al ítem"
   Reng(5) = " 'Altas de Contratos' del menú de 'Altas/Bajas/Mods'(Siempre en el caso del"
   Reng(6) = " menú fijo en pantalla). Una vez dentro, deberá tipear los datos  solicita_"
   Reng(7) = " dos, por ejemplo la primera  pregunta  es: 'Apellido Propietario'. Mire la"
   Reng(8) = " parte superior de la ventana y verá a que persona se refiere.             "
   Reng(9) = " Huy!! Me equivoqué! Era Z en vez de S! No importa, ud. puede usar los cur_"
  Reng(10) = " sores  para navegar por los datos ingresados, y corregirlos si es  nece_"
  Reng(11) = " sario usando la tecla BackSpace.                                          "
  Reng(12) = " Una vez ingresados los datos, la pregunta del millón:                     "
  Reng(13) = " 'Grabar contrato en disco ?'. Para  responder, use los cursores " + CHR$(27) + ", y pre_"
  Reng(14) = " sione <ε∩TεR> para confirmar. Si responde 'Si', el contrato  quedará alma_"
  Reng(15) = " cenado en su disco rígido, y luego podrá imprimir Recibos del mismo, o ha_"
  Reng(16) = " cer lo que desee. Si respondiese  que 'Cambiar', podría  volver a ver  los"
  Reng(17) = " datos (Y corregirlos si fuese necesario), de la misma manera que  antes. Y"
  Reng(18) = " si responde 'Cancelar', no se habrá efectuado ninguna operación.          "
  Reng(19) = "                                                                           "
  Reng(20) = " @ELIMINANDO DATOS ALMACENADOS # Una vez  vencido un  Contrato, se puede op_"
  Reng(21) = " tar por eliminarlo de su disco rígido, por dos razones:                   "
  Reng(22) = "                                                                           "
  Reng(23) = " ∙ Una, ahorrará espacio libre de almacenamiento en su disco duro          "
  Reng(24) = " ∙ Y la otra, se le facilitara la busqueda de otros Contratos.             "
  Reng(25) = "                                                                           "
  Reng(26) = " Es muy fácil, seleccione el ítem 'Bajas de Contratos' del  menú 'Altas/Ba_"
  Reng(27) = " jas/Mods'. El sistema esperará para que introduzca un dato del  Contrato a"
  Reng(28) = " eliminar. Por ejemplo, el apellido  del inquilino (O  una parte): Si  este"
  Reng(29) = " fuese 'Birnios', bastaría con ingresar 'Bir'. Si hubiese más de un Contra_"
  Reng(30) = " to que contenga la cadena 'Bir', se presentará la opción de elegir cuál de"
  Reng(31) = " ellos desea borrar.                                                       "
  Reng(33) = "                                                                           "
  Reng(34) = " @MODIFICANDO DATOS ALMACENADOS # Una  vez  almacenado un  Contrato, éste se"
  Reng(35) = " puede modificar con el ítem 'Modificar Contrato' del menú (Siempre hablan_"
  Reng(36) = " do del menú fijo en pantalla) 'Altas/Bajas/Mods'. Una vez que accede, será"
  Reng(37) = " igual que si lo estuviese creando, sólo que con los  datos ya ingresados y"
  Reng(38) = " listos para modificarlos. El único dato que no se puede cambiar  es el nú_"
  Reng(39) = " mero de carpeta (Léase la nota abajo).                                    "
  Reng(40) = "                                                                           "
  Reng(41) = " @Nota # El número de carpeta identifica al contrato. Para  una  buena orga_"
  Reng(42) = " nización, este no puede ser cambiado en una modificación al contrato.     "
  Reng(43) = " Si al crear un contrato es ingresado un número ya existente, se le notifi_"
  Reng(44) = " cara para su posterir cambio.                                             "
   Listado Reng(), 8, 18, 3, 79, NO
GOTO ComienzoAyuda

Ayuda4:
   Reng(0) = "08071500"
   Reng(1) = " @IMPRIMIENDO RECIBOS # Como se explica  en el  anteriormente, una vez  car_"
   Reng(2) = " gados los datos, hay que obtener los resultados. Por eso, una vez  que ud."
   Reng(3) = " ha cargado los datos, debe aprender a sacar el jugo a lo que  la PC  puede"
   Reng(4) = " hacer con ellos.                                                          "
   Reng(5) = " Hay (Basicamente) 3 tipos de recibos: Unitarios, Recibos Inquilinos y  Re_"
   Reng(6) = " cibos Propietarios. A continuación, se detalla a cada uno.                "
   Reng(7) = "                                                                           "
   Reng(8) = " @RECIBOS UNITARIOS # Como el mismo nombre lo  indica, estos  recibos  serán"
   Reng(9) = " impresos de a uno por vez, es decir, esperar que termine de  imprimir uno,"
  Reng(10) = " para empezar a preparar el otro.                                          "
  Reng(11) = " La ventaja de imprimir los recibos de esta forma, es que se pueden  intro_"
  Reng(12) = " ducir todos los datos en la pantalla, como por  ejemplo: Día  de Pago, Día"
  Reng(13) = " de vencimiento, Expensas, Luz, Gas, Teléfono, etc. Pero la gran  desventa_"
  Reng(14) = " ja es que hay que preparar a todos los recibos, e imprimirlos de a uno por"
  Reng(15) = " vez.                                                                      "
  Reng(16) = " De todas maneras, cuando sólo se necesita imprimir un recibo, es  la única"
  Reng(17) = " manera de hacerlo.                                                        "
  Reng(18) = " Los datos le serán presentados de forma fácil, usted  sólo deberá  comple_"
  Reng(19) = " tarlos a medida que se le presentan. Si se equivoca puede volver atrás con"
  Reng(20) = " el cursor .                                                              "
  Reng(21) = " Si por error ingresa una fecha inválida, el programa le advertira para  su"
  Reng(22) = " posterior reingreso. Una vez cargados todos los  datos, podrá  imprimir el"
  Reng(23) = " recibo, cancelar la operación, o bien reingresar los datos. Si  decide re_"
  Reng(24) = " ingresar los datos, ya sea para cambiarlos o para controlar que todos fue_"
  Reng(25) = " ron ingresados correctamente, aparecerán los datos ya ingresados, y  usted"
  Reng(26) = " podrá corregirlos si quiere.                                              "
  Reng(27) = "                                                                           "
  Reng(28) = " @RECIBOS INQUILINOS y PROPIETARIOS # Obviamente los recibos  Unitarios tam_"
  Reng(29) = " bién imprimir recibos para P/I. La diferencia está en  la forma  en que se"
  Reng(30) = " imprime cada uno. Recibos Propietarios/Inquilinos (Ya sean en Pesos o  Dó_"
  Reng(31) = " lares) se imprimen en tiras. Esto quiere decir que no hace  falta ingresar"
  Reng(32) = " todos los datos para imprimirlos. Sólo se necesita el mes para el  cual se"
  Reng(33) = " van a hacer. Pero todo tiene sus  ventajas y  desventajas. Usted  ahorrará"
  Reng(34) = " mucho tiempo, pero luego tendrá que  ingresar el Día en la parte  superior"
  Reng(35) = " del recibo, y además, esta opción no se puede hacer con recibos que tienen"
  Reng(36) = " punitorios, ya que el día de pago no es ingresado al igual  que el  día de"
  Reng(37) = " vencimiento, y por lo tanto el punitorio será de 0.                       "
  Reng(38) = " Una buena forma de aprovechar estas  opciones sería  imprimir primero  los"
  Reng(39) = " recibos en tiras, desacerse de los  que no  sirven por diversas razones, e"
  Reng(40) = " imprimir luego los recibos unitarios de los mismos.                       "
   Listado Reng(), 8, 18, 3, 79, NO
GOTO ComienzoAyuda

Ayuda5:
   Reng(0) = "08071500"
   Reng(1) = " @LISTANDO LOS DATOS # Una vez que los datos fueron incorporados, aparte  de"
   Reng(2) = " imprimir recibos, también se pueden hacer listados. Esto le da la pauta de"
   Reng(3) = " que ADL sirve tanto para imprimir recibos como para usarlo  como si  fuese"
   Reng(4) = " su agenda de clientes.                                                    "
   Reng(5) = " Hay  5  listados posibles: Propietarios, Inquilinos, Garantes, Contratos a"
   Reng(6) = " vencer, y Comisiones. Cada uno presentará datos respectivamente.          "
   Reng(7) = " Una vez seleccionada la opción, tendrá que ingresar una  cadena a  buscar,"
   Reng(8) = " (o sea que sólo serán listados aquellos datos que tengan esa cadena en al_"
   Reng(9) = " guna parte), o presionar <ε∩TεR> para ver la lista completa.              "
  Reng(10) = "                                                                           "
  Reng(11) = " Use los cursores  para desplasarce por los datos.                       "
  Reng(12) = " Si quiere ver detalles de algúno de los registros presione <ε∩TεR>, y  se_"
  Reng(13) = " rán mostrados los datos más significativos.                               "
  Reng(14) = "                                                                           "
  Reng(15) = " Listado de Comisiones no admite parametros. Usted lo selecciona y aparecen"
  Reng(16) = " todas las comisiones cobradas, detallando Mes/Año, etc.                   "
  Reng(17) = "                                                                           "
  Reng(18) = " Listados de Contratos a Vencer es un caso aparte. Al entrar, deberá ingre_"
  Reng(19) = " esar dos  fechas. Serán  listados los contratos que vensen entre  esas fe_"
  Reng(20) = " chas.                                                                     "
   Listado Reng(), 8, 18, 3, 79, NO
GOTO ComienzoAyuda
                                                                         
Ayuda6:
   Reng(0) = "08071500"
   Reng(1) = " @LAS OPCIONES QUE ADL OFRECE # Un buen sistema  debe poder  ser  configura_"
   Reng(2) = " do. Alquindex DeLuxe ofrece muchas posibilidades. Como por ejemplo:       "
   Reng(3) = "                                                                           "
   Reng(4) = " ∙ Cambiar los Colores (Sólo Monitores Colores)                            "
   Reng(5) = " ∙ Definir el tipo de Menús                                                "
   Reng(6) = " ∙ Seleccionar la calidad de los Recibos.                                  "
   Reng(7) = " ∙ Actualizar los Punitorios                                               "
   Reng(8) = " ∙ Fijar las Notas para los recibos.                                       "
   Reng(9) = "                                                                           "
  Reng(10) = " A continuación se explica cada una.                                       "
  Reng(11) = "                                                                           "
  Reng(12) = " @Cambiar los Colores # Se selecciona el ítem de menú opciones, y se le pre_"
  Reng(13) = " sentarán las posibilidades. Use los  cursores  para  desplasarce, y pre_"
  Reng(14) = " sione <ε∩TεR> para seleccionar o <εSC> para abortar. A medida que se mueva"
  Reng(15) = " irán cambiando los colores, y así podrá elegir a gusto.                   "
  Reng(16) = "                                                                           "
  Reng(17) = " @Definir el tipo de Menús # Hay dos tipos  de menús  como se  explica en la"
  Reng(18) = " introducción al ADL. Usted puede optar  por uno, o usar  los dos al  mismo"
  Reng(19) = " tiempo. Use los cursores  para desplasarce y presione <ε∩TεR> para  con_"
  Reng(20) = " firmar  o <εSC> para abortar. Una vez confirmado, ADL deberá correr nueva_"
  Reng(21) = " mente para que los cambios se realicen. Esta tarea es automática.         "
  Reng(22) = "                                                                           "
  Reng(23) = " @Seleccionar la calidad de los Recibos # Los recibos pueden  salir  con 3"
  Reng(24) = " calidades diferentes: Alta, Normal y Baja. La calidad Baja no quiere decir"
  Reng(25) = " que sea mala, sólo que es muy debil cuando se ve en el papel.             "
  Reng(26) = " Debe tenere en cuenta  que a Mayor  Calidad, Mayor Tardanza. Por lo  tanto"
  Reng(27) = " en la parte superior se detallan los tiempos respectivos a cada calidad.  "
  Reng(28) = " Seleccione el tipo de Recibo al cual desea cambiarle la  calidad, y  luego"
  Reng(29) = " elija la calidad según sus necesidades.                                   "
  Reng(30) = "                                                                           "
  Reng(31) = " @Actualizar Punitorios # Existe un  porcentaje de  Punitorios  Diarios. Por"
  Reng(32) = " ejemplo el más común, 1%. Esto quiere decir que por cada día de  atraso en"
  Reng(33) = " el pago, se le sumará a su cuenta, el 1% del alquiler.                    "
  Reng(34) = " Seleccione el ítem Actualizar Punitorios del menú Opciones.               "
  Reng(35) = "                                                                           "
  Reng(36) = " @Fijar las notas para los recibos # Los recibos tienen una parte de  notas,"
  Reng(37) = " o sea observaciones. Estas pueden ser  fijadas 'de ante mano' usando  esta"
  Reng(38) = " opción, pero de todas maneras, en cada recibo podrá modificarla al  momen_"
  Reng(39) = " to.                                                                       "
   Listado Reng(), 8, 18, 3, 79, NO
GOTO ComienzoAyuda
                                                                         
Ayuda7:
   Reng(0) = "08071500"
   Reng(1) = " @RESGUARDANDO LOS DATOS # Nunca se sabe que puede pasar. Un Virus, un acci_"
   Reng(2) = " dente, u otra cosa, podría echar a perderlo todo. Por eso siempre conviene"
   Reng(3) = " tener en algún disquette una copia de seguridad. No del  programa, sino de"
   Reng(4) = " los datos que hay en él (Por que se supone que si  usted  tiene una  copia"
   Reng(5) = " legal de la versión registrada, el sistema ya viene con un disquette).    "
   Reng(6) = " Son dos las opciones:                                                     "
   Reng(7) = "                                                                           "
   Reng(8) = " ∙ Bajar a disquette  (Para hacer un resguardo de la información)          "
   Reng(9) = " ∙ Subir de disquette (Para restaurar datos que fueron Bajados previamente)"
  Reng(10) = "                                                                           "
  Reng(11) = " @Bajar a disquette # Una vez seleccionado el ítem, deberá definir  que tipo"
  Reng(12) = " de disquettes va a usar, como que Disquetera va a usar. Sólo se permiten: "
  Reng(13) = " A:, B:, Doble y Alta densidad.                                            "
  Reng(14) = " Luego, a medida que el proseso  avance, deberá  introducir más  discos, en"
  Reng(15) = " lación a los contratos que tenga en disco (Por lo general nunca se usa más"
  Reng(16) = " de un disquette).                                                         "
  Reng(17) = " El disquette a usar debe estar @V A C I O#. De otra  manera se  producirá un"
  Reng(18) = " error y no se podrá hacer la copia de seguridad.                          "
  Reng(19) = "                                                                           "
  Reng(20) = " @Subir de disquette # Funciona igual que el anterior. Pero Ojo!,  cuando se"
  Reng(21) = " restaura información, se sobre-escribe la ya existente. Esto quiere  decir"
  Reng(22) = " que si usted usa 'Subir de Disquette', al terminar la  operación, quedarán"
  Reng(23) = " los contratos del disquette, y no los del disco rígido.                   "
  Reng(24) = " El/Los disquette/s que introducirá serán los mismos con los que se hizo la"
  Reng(25) = " copia anteriormente. Por eso conviene ser ordenado, y  etiquetar los  dis_"
  Reng(26) = " cos que fueron usados.                                                    "
   Listado Reng(), 8, 18, 3, 79, NO
GOTO ComienzoAyuda
                                                                         
Ayuda8:
   Reng(0) = "08071500"
   Reng(1) = " @ATENCION !!# Siempre hay que salir adecuadamente de un programa. Parece muy"
   Reng(2) = " tonto pero es así! Por darle un ejemplo, si usted 'Resetea' (O sea apretar"
   Reng(3) = " el botón Reset, o las teclas CTRL + ALT + DEL), mientras se estaba hacien_"
   Reng(4) = " do una operación, pueden aparecer archivos temporarios en el disco rígido,"
   Reng(5) = " archivos de contratos a medias, copias de seguridad a medias, y  muchas o_"
   Reng(6) = " tras cosas.                                                               "
   Reng(7) = " Ahora bien, puede ser un accidente, como corte de  luz, por eso  es conve_"
   Reng(8) = " niente tener una copia de seguridad.                                      "
   Listado Reng(), 8, 18, 3, 79, NO
GOTO ComienzoAyuda
                                                                         
Ayuda9:
   Reng(0) = "08071500"
   Reng(1) = " @# Si ocurre un corte de luz mientras se hacía una operación y luego ADL no"
   Reng(2) = " funciona correctamente:                                                   "
   Reng(3) = "  En lo posible, instale ADL nuevamente, y recupere sus datos usando la co_"
   Reng(4) = "  pia de seguridad. Si la copia no fue hecha, los datos no podrán ser recu_"
   Reng(5) = "  perados en su totalidad (Cuestion de suerte). Si no puede instalar ADL o_"
   Reng(6) = "  tra vez, borre todos los archivos con la extension .TMP.                 "
   Reng(7) = "  Si persiten los errores, para volver todo a 'Cero', deberá crear los  si_"
   Reng(8) = "  guientes archivos:                                                       "
   Reng(9) = "                                                                           "
  Reng(10) = "  Contratos.Dat (0 Bytes)                                                  "
  Reng(11) = "  Punit.Dia     (0 Bytes)                                                  "
  Reng(12) = "  Recibo.Not    (0 Bytes)                                                  "
  Reng(13) = "  Comision.Dat  (0 Bytes)                                                  "
  Reng(14) = "                                                                           "
  Reng(15) = "  Puede que algún archivo no se haya dañado, para  saberlo, pruebe de a uno"
  Reng(16) = "  por vez, y chequee si hay errores (En el ambito del archivo, por ej:     "
  Reng(17) = "  Recibo.Not, pruebe si pasa algo con las notas para recibos).             "
  Reng(18) = "                                                                           "
  Reng(19) = " @# A veces cuando entro al  programa, me dice: 'Not enough memory', o  algo"
  Reng(20) = " de que no hay suficiente memoria.                                         "
  Reng(21) = "  Deberá sacar todos los residentes posibles, y estar usando la  menor can_"
  Reng(22) = "  tidad de Aplicaciones posibles, por ejemplo si esta usando un administra_"
  Reng(23) = "  dor de archivos, pruebe ejecutando ADL fuera del mismo.                  "
  Reng(24) = "                                                                           "
  Reng(25) = " @# Otro tipo de errores.                                                   "
  Reng(26) = "  Vuelva a correr ADL, y trate de hacer todo de la mejor forma posible.    "
   Listado Reng(), 8, 18, 3, 79, NO
GOTO ComienzoAyuda
                                                                         
Ayuda0:
   Reng(0) = "08071500"
   Reng(1) = " Alquindex DeLuxe fué hecho en una máquina:                                "
   Reng(2) = " ∙ PC AT 486 DX 33 Mhz                                                     "
   Reng(3) = " ∙ Monitor color VGA                                                       "
   Reng(4) = " ∙ DOS 6.0                                                                 "
   Reng(5) = "                                                                           "
   Reng(6) = " Pero es transortable y puede correr en otras máquinas también.            "
   Reng(7) = " Los requerimientos mínimos serían:                                        "
   Reng(8) = "                                                                           "
   Reng(9) = " ∙ PC XT                                                                   "
  Reng(10) = " . Monitor Hércules                                                        "
  Reng(11) = " ∙ DOS 3.0 o superior                                                      "
  Reng(12) = " ∙ Disco Rígido                                                            "
  Reng(13) = "                                                                           "
  Reng(14) = " Si posee una configuración inferior, pruébelo de todas maneras.           "
  Reng(15) = "                                                                           "
  Reng(16) = " Esta es versión SHAREWARE. Por lo tanto, como es una versión  para que  el"
  Reng(17) = " usuario evalue el programa y luego decida, no tiene algunas funciones  es_"
  Reng(18) = " peciales, que la versión registrada si posee. De todas maneras, el progra_"
  Reng(19) = " funciona perfectamente, y las cosas que no están en esta versión no  difi_"
  Reng(20) = " cultan el uso del  programa en sí. En una  palabra, a  esta  versión no le"
  Reng(21) = " faltan cosas, sino que la versión registrada tiene más funciones.         "
  Reng(22) = " Las ventajas de la versión registrada son:                                "
  Reng(23) = "                                                                           "
  Reng(24) = " ∙ Sistema de backup ∙ Es practicamente indispensable para la  seguridad de"
  Reng(25) = "   los datos, pero no para el uso del programa. PERO, que pasaría si un vi_"
  Reng(26) = "   rus (Cada vez hay más), atacara su computadora y los datos se perdieran,"
  Reng(27) = "   tendría que ingresarlos TODOS  nuevamente. A MENOS, que haya  hecho  una"
  Reng(28) = "   copia de ellos con este sistema de Backup.                              "
  Reng(29) = "   Por muchas razones más, es una buena opción  tener un  resguardo de  los"
  Reng(30) = "   datos, en otro medio que no sea su disco rígido, como ser un disquette. "
  Reng(31) = "                                                                           "
  Reng(32) = " ∙ Menús descolgables ∙ Una de las mejores opciones para el  fácil uso  del"
  Reng(33) = "   programa. Ya que tiene rápido acceso, y todos los  ítems  tienen 'Teclas"
  Reng(34) = "   Sensibles'. Por ejemplo, para un rapidísimo  acceso a 'Altas Contratos',"
  Reng(35) = "   basta con apretar simultaneamente las teclas CTRL + A.                  "
  Reng(36) = "                                                                           "
  Reng(37) = " ∙ Teclas sensible ∙ Como se explica anteriormente, esta opción  viene  in_"
  Reng(38) = "   cluida con los menús descogables, y es de gran utilidad.                "
  Reng(39) = "                                                                           "
  Reng(40) = " ∙ Calidad de Recibos ∙ Para que un recibo pueda salir  impreso con más ca_"
  Reng(41) = "   lidad, o menos si lo desea. Esta opción puede acelerar  mucho su  traba_"
  Reng(42) = "   jo, ya que un recibo de menor calidad, acelera  muchísimo  la  impresión"
  Reng(43) = "   del mismo.                                                              "
  Reng(44) = "                                                                           "
  Reng(45) = "  ∙ Listados Comisiones ∙ Muchas veces, es necesario ver un  listado de las"
  Reng(46) = "    comisiones cobradas, para tener un mejor  control de los  ingresos. Por"
  Reng(47) = "    eso esta opción es de gran ayuda, ya  que  detalla  Mes/Año,  Contrato,"
  Reng(48) = "    Cantidad Cobrada, etc.                                                 "
  Reng(49) = "                                                                           "
  Reng(50) = "  ∙ Listados Contratos a Vencer ∙ Esta opción, muestra  un  listado de  los"
  Reng(51) = "    contratos que vencen entre las fechas que usted  ingresó. Por  ejemplo,"
  Reng(52) = "    saber los contratos que vencen entre el 11/01/95 y el 11/01/97.        "
  Reng(53) = "                                                                           "
  Reng(54) = "  ∙ Detalles en los Listados ∙ Con esto, usted podrá apretar  <ε∩TεR> sobre"
  Reng(55) = "    uno de los datos del listado, y aparecerá un recuadro con muchos  deta_"
  Reng(56) = "    lles más sobre esa Persona/Dato. Una opción para facilitar la  búsqueda"
  Reng(57) = "    de datos menos comunes.                                                "
  Reng(58) = "                                                                           "
  Reng(59) = " Por todo esto, conviene como se habrá dado cuenta la versión registrada.  "
  Reng(60) = " Y recuerde también que el SHAREWARE es una cuestión de ética, o sea que si"
  Reng(61) = " usted decide seguir usando el  programa  después de 30 días, deberá  pagar"
  Reng(62) = " SOLO 45 Pesos, y tendrá todos los beneficios anteriores.                  "
  Reng(63) = "                                                                           "
  Reng(64) = " Sólo PIENSELO.                                                            "
   Listado Reng(), 8, 18, 3, 79, NO
GOTO ComienzoAyuda
                                                                         
Vent:
   Recuadro 2, 79, 5, 19, 8, 7, SI
   Recuadro 2, 79, 5, 7, 8, 7, SI
   COLOR 8, 7
   LOCATE 7, 2: PRINT "├"
   LOCATE 7, 79: PRINT "┤"
   LOCATE 6, 4: PRINT Reng(1)
RETURN

FinAyuda:
Recuadro 2, 79, 5, 19, 0, 0, SI
CLRALT
Estrellas
LOCATE , , 0
EXIT SUB

'  Reng(2) = "                                                                          "
END SUB

SUB Listado (Ren$(), MinRen, MaxRen, StartCol, EndCol, Modo)

Col1 = VAL(LEFT$(Ren$(0), 2))
Col2 = VAL(MID$(Ren$(0), 3, 2))
Col3 = VAL(MID$(Ren$(0), 5, 2))
Col4 = VAL(RIGHT$(Ren$(0), 2))

IF Modo = SI THEN Actual = 1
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
      COLOR Col1, Col2
      Cont = MinRen
      GOSUB PrintFlechita

      FOR i = Primero TO Ultimo
         IF Modo = SI THEN
            IF i <> Actual THEN LOCATE Cont, StartCol: PRINT " "; Ren$(i); TAB(EndCol);
         ELSE
            LOCATE Cont, StartCol
            IF INSTR(Ren$(i), "@") <> 0 THEN
               Parte1$ = LEFT$(Ren$(i), INSTR(Ren$(i), "@") - 1)
               Parte2$ = MID$(Ren$(i), INSTR(Ren$(i), "@") + 1, INSTR(Ren$(i), "#") - INSTR(Ren$(i), "@") - 1)
               Parte3$ = RIGHT$(Ren$(i), LEN(Ren$(i)) - INSTR(Ren$(i), "#"))
               COLOR Col1, Col2: PRINT Parte1$;
               COLOR 4, 7: PRINT Parte2$;
               COLOR Col1, Col2: PRINT Parte3$
            ELSE
               PRINT Ren$(i)
            END IF
         END IF
         Cont = Cont + 1
      NEXT i
      IF Modo = SI THEN COLOR Col3, Col4: LOCATE Ren, StartCol, 0: PRINT " "; Ren$(Actual); TAB(EndCol);
 
   LOOP UNTIL Tec$ = Abajo$ OR Tec$ = Arriba$ OR Tec$ = CHR$(27) OR Tec$ = CHR$(13) OR Tec$ = Home$ OR Tec$ = End$

   IF Modo = SI THEN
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
         CASE CHR$(27): COLOR Col1, Col2: WHILE INKEY$ <> "": WEND: Ren$(1) = "Esc": EXIT SUB
         CASE CHR$(13): IF Modo = SI THEN Ren$(1) = Ren$(Actual): EXIT SUB
      END SELECT
   ELSE
      SELECT CASE Tec$
         CASE Abajo$
            IF Ultimo <> Total THEN
               Primero = Primero + 1: Ultimo = Ultimo + 1: Ren = Ren + 1
               Actual = Actual + 1
            END IF
         CASE Arriba$
            IF Primero <> 1 THEN
               Primero = Primero - 1: Ultimo = Ultimo - 1: Ren = Ren - 1
               Actual = Actual - 1
            END IF
         CASE CHR$(27): COLOR Col1, Col2: WHILE INKEY$ <> "": WEND: Ren$(1) = "Esc": EXIT SUB
         CASE CHR$(13): IF Modo = SI THEN Ren$(1) = Ren$(Actual): EXIT SUB
      END SELECT
   END IF
LOOP
EXIT SUB

PrintFlechita:
   LOCATE 5, 75: PRINT "┬"
   LOCATE 6, 75: PRINT "│"
   LOCATE 7, 75: PRINT "┴"
   LOCATE 6, 77
   IF Modo = SI THEN
      IF Actual = 1 THEN PRINT ""
      IF Actual > 1 AND Actual < Total THEN PRINT ""
      IF Actual = Total THEN PRINT ""
   ELSE
      IF Primero = 1 THEN PRINT ""
      IF Primero > 1 AND Ultimo < Total THEN PRINT ""
      IF Ultimo = Total THEN PRINT ""
   END IF
RETURN
END SUB

SUB Rapida (Tex$)
LOCATE 24, 1: COLOR 0, 7: PRINT STRING$(80, " ");
LOCATE 24, 1: PRINT " "; Tex$;
IF Tex$ = "Clear" THEN COLOR 0, 0: LOCATE 24, 1: PRINT STRING$(80, " ");
END SUB