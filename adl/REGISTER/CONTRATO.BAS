DECLARE SUB Nada ()
DECLARE SUB Mensaje (Men$, Letra%, Fondo%, R%)
DECLARE SUB CrearContrato ()
DECLARE SUB IntroNum (Texto$, Tam%, Var$, Row%, Col%)
DECLARE SUB IntroTel (Texto$, Variable$, Row%, Col%)
DECLARE SUB IntroFecha (Texto$, Var$, Row%, Col%)
DECLARE SUB Rapida (Tex$)
DECLARE SUB Accion (Ac$)
DECLARE SUB Estrellas ()
DECLARE SUB Intro (Texto$, Tam%, Col$, Var$)
DECLARE SUB Recuadro (Col1%, Col2%, Row1%, Row2%, Letra%, Fondo%, Modo%)
DECLARE SUB CLRMNU ()
DECLARE SUB CLRALT ()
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

CONST CONTRATOS = 1, RECIBOS = 2, LISTADOS = 3, Opcion = 4, BACKUPS = 5, SALIR = 6, AYUDA = 7
CONST SI = -1, NO = 0, EXPLODE = 3
CONST UP = 1, DN = 2, ESC = 3
CONST LPT = 1, TXT = 2
CONST PRINC = 0

CONST APEPROP = 1, NOMPROP = 2, DIRPROP = 3, TELPROP = 4, CODPROP = 5, COMISION = 6, LOCPROP = 7, CARPETA = 8
CONST APEINQ = 9, NOMINQ = 10, DIRINQ = 11, TELINQ = 12, CODINQ = 13, LOCINQ = 14, DIRTRABINQ = 15, TELTRABINQ = 16, HORTRABINQ = 17
CONST APEGAR1 = 18, NOMGAR1 = 19, DIRGAR1 = 20, TELGAR1 = 21, CODGAR1 = 22, LOCGAR1 = 23, DIRPROPGAR1 = 24, LOCPROPGAR1 = 25
CONST APEGAR2 = 26, NOMGAR2 = 27, DIRGAR2 = 28, TELGAR2 = 29, CODGAR2 = 30, LOCGAR2 = 31, DIRPROPGAR2 = 32, LOCPROPGAR2 = 33
CONST INICIO = 34, FIN = 35, CANTIDAD = 36, DOLPES = 37


SUB BorrarContrato
SA = CONTRATOS

COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas
Accion "Eliminando Contrato"
Rapida "Borrar Contrato │ Ingrese los datos solicitados."
Recuadro 16, 64, 8, 15, 8, 7, EXPLODE
COLOR 0, 7: LOCATE 8, 31: COLOR 4, 7: PRINT " Dato del Contrato ";: COLOR 0, 7

WHILE INKEY$ <> "": WEND
COLOR 8, 7
LOCATE 9, 18: PRINT "Ingrese todo, o sólo una parte  del Apellido,"
LOCATE 10, 18: PRINT "Nombre,  Dirección, o   Nº  de  carpeta,  del"
LOCATE 11, 18: PRINT "Contrato a dar de baja."
Intro "█", 25, "000712001327", SeBusca$
Estrellas

OPEN "Contrato.dat" FOR INPUT AS #1
   WHILE NOT EOF(1)
      INPUT #1,Dato(1), Dato(2), Dato(3), Dato(4), Dato(5), Dato(6), Dato(7), Dato(8), Dato(9), Dato(10), Dato(11), Dato(12), Dato(13), Dato(14), Dato(15), Dato(16), Dato(17), Dato(18), Dato(19), Dato(20), Dato(21), Dato(22), Dato(23), Dato(24), Dato(25), Dato(26), Dato(27), Dato(28), Dato(29), Dato(30), Dato(31), Dato(32), Dato(33), Dato(34), Dato(35), Dato(36), Dato(37)
    
      IF INSTR(UCASE$(Dato(APEPROP)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(NOMPROP)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(DIRPROP)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(APEINQ)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(NOMINQ)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(DIRINQ)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(CARPETA)), UCASE$(SeBusca$)) <> 0 THEN
         GOSUB MuestraBorrar
         COLOR 8, 7: LOCATE 12, 74, 1
         DO
            Tec$ = UCASE$(INKEY$)
         LOOP UNTIL Tec$ = "S" OR Tec$ = "N"
         LOCATE , , 0
         PRINT Tec$;
         IF Tec$ = "S" THEN
            CLOSE
            Accion "Clear"
            GOSUB BorrarDato
            GOTO FinBorrar
         END IF
      END IF
   WEND


Estrellas
Recuadro 31, 51, 10, 14, 8, 7, SI
COLOR 15, 7
LOCATE 12, 33: PRINT "NO FUE ENCONTRADO"
SLEEP 3

FinBorrar:
Accion "Clear"
Rapida "Clear"
Estrellas
CLRALT
Nada
CLOSE
EXIT SUB

MuestraBorrar:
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


BorrarDato:
Estrellas
Recuadro 31, 51, 10, 14, 8, 7, SI
COLOR 15, 7
LOCATE 12, 33: PRINT "ESPERE POR FAVOR!"
Rapida "Borrar Contrato │ Borrando el Contrato seleccionado del disco..."
NumCarpeta$ = Dato(CARPETA)

OPEN "Contrato.dat" FOR INPUT AS #2
   WHILE NOT EOF(2)
      INPUT #2,A1$, A2$, A3$, A4$, A5$, A6$, A7$, CarpCon$, A9$, A10$, A11$, A12$, A13$, A14$, A15$, A16$, A17$, A18$, A19$, A20$, A21$, A22$, A23$, A24$, A25$, A26$, A27$, A28$, A29$, A30$, A31$, A32$, A33$, A34$, A35$, A36, A37$
     
      IF NumCarpeta$ <> CarpCon$ THEN
         FueHecho = SI
         OPEN "alq.tmp" FOR APPEND AS #3
            WRITE #3, A1$, A2$, A3$, A4$, A5$, A6$, A7$, CarpCon$, A9$, A10$, A11$, A12$, A13$, A14$, A15$, A16$, A17$, A18$, A19$, A20$, A21$, A22$, A23$, A24$, A25$, A26$, A27$, A28$, A29$, A30$, A31$, A32$, A33$, A34$, A35$, A36, A37$
         CLOSE #3
      END IF
  
   WEND
CLOSE #2
KILL "Contrato.dat"
IF FueHecho = SI THEN
   NAME "alq.tmp" AS "Contrato.dat"
ELSE
   OPEN "contrato.dat" FOR APPEND AS #5
   CLOSE #5
END IF
CLOSE
Rapida "Borrar Contrato │ El Contrato ha sido eliminado. Prosceso terminado."
RETURN
END SUB

SUB CrearContrato
SA = CONTRATOS
COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, "█")
NumCarpeta$ = Dato(CARPETA)
Estrellas

IF Dato(APEPROP) = "" THEN Modif = NO ELSE Modif = SI

CreacionDeContrato:

Estrellas
IF Modif = NO THEN Accion "Creando Contrato" ELSE Accion "Modificando Contrato"

Recuadro 10, 70, 9, 16, 8, 7, EXPLODE

COLOR 0, 7: LOCATE 9, 31: COLOR 4, 7: PRINT " Datos Propietario ";: COLOR 0, 7

WHILE INKEY$ <> "": WEND

'---------------------- DATOS DEL PROPIETARIO -----------------------------

ApePropietario:
Rapida "Datos Propietario │ Tipee el apellido del mismo."
   Intro "Apellido  ∙ ", 15, "050700071012", Dato(APEPROP)
      LOCATE 10, 24: COLOR 8, 7: PRINT Dato(APEPROP)
      IF Pulso = UP THEN Pulso = 0: GOTO ApePropietario

NomPropietario:
Rapida "Datos Propietario │ Tipee los nombres del mismo."
   Intro "Nombres   ∙ ", 25, "050700071112", Dato(NOMPROP)
      COLOR 8, 7: LOCATE 11, 24: PRINT Dato(NOMPROP)
      IF Pulso = UP THEN Pulso = 0: GOTO ApePropietario

DirPropietario:
Rapida "Datos Propietario │ Tipee la calle, altura, y piso y depto (Si los hubiere)"
   Intro "Direccion ∙ ", 25, "050700071212", Dato(DIRPROP)
      COLOR 8, 7: LOCATE 12, 24: PRINT Dato(DIRPROP)
      IF Pulso = UP THEN Pulso = 0: GOTO NomPropietario

TelPropietario:
Rapida "Datos Propietario │ El teléfono del propietario."
   IntroTel "Teléfono  ∙ ", Dato(TELPROP), 13, 12
      COLOR 8, 7: LOCATE 13, 24: PRINT Dato(TELPROP)
      IF Pulso = UP THEN Pulso = 0: GOTO DirPropietario

CodPropietario:
Rapida "Datos Propietario │ El código postal del mismo."
   IntroNum "Código P. ∙ ", 4, Dato(CODPROP), 14, 12
      COLOR 8, 7: LOCATE 14, 24: PRINT Dato(CODPROP)
      IF Pulso = UP THEN Pulso = 0: GOTO TelPropietario

LocPropietario:
Rapida "Datos Propietario │ La localidad"
   Intro "Localidad ∙ ", 20, "050700071512", Dato(LOCPROP)
      COLOR 8, 7: LOCATE 15, 24: PRINT Dato(LOCPROP)
      IF Pulso = UP THEN Pulso = 0: GOTO CodPropietario

                        
'--------------------DATOS DEL INQUILINO-------------------------
                                         

Estrellas
Recuadro 10, 70, 8, 18, 8, 7, EXPLODE
COLOR 0, 7: LOCATE 8, 31: COLOR 4, 7: PRINT " Datos Inquilino ";: COLOR 0, 7

ApeInquilino:
Rapida "Datos Inquilino │ Tipee el apellido del mismo."
   Intro "Apellido     ∙ ", 15, "050700070912", Dato(APEINQ)
      COLOR 8, 7: LOCATE 9, 27: PRINT Dato(APEINQ)
         IF Pulso = UP THEN Pulso = 0: GOTO VentanaProp

NomInquilino:
Rapida "Datos Inquilino │ Ingrese los nombre del señor " + Dato(APEINQ)
   Intro "Nombres      ∙ ", 25, "050700071012", Dato(NOMINQ)
      COLOR 8, 7: LOCATE 10, 27: PRINT Dato(NOMINQ)
      IF Pulso = UP THEN Pulso = 0: GOTO ApeInquilino

DirInquilino:
Rapida "Datos Inquilino │ Tipee la dirección del mismo."
   Intro "Direccion    ∙ ", 25, "050700071112", Dato(DIRINQ)
      COLOR 8, 7: LOCATE 11, 27: PRINT Dato(DIRINQ)
      IF Pulso = UP THEN Pulso = 0: GOTO NomInquilino

TelInquilino:
Rapida "Datos Inquilino │ Ingrese el teléfono del inquilino."
   IntroTel "Teléfono     ∙ ", Dato(TELINQ), 12, 12
      COLOR 8, 7: LOCATE 12, 27: PRINT Dato(TELINQ)
      IF Pulso = UP THEN Pulso = 0: GOTO DirInquilino

CodInquilino:
Rapida "Datos Inquilino │ El Código postal."
   IntroNum "Código P.    ∙ ", 4, Dato(CODINQ), 13, 12
      COLOR 8, 7: LOCATE 13, 27: PRINT Dato(CODINQ)
      IF Pulso = UP THEN Pulso = 0: GOTO TelInquilino

LocInquilino:
Rapida "Datos Inquilino │ Ingrese la localidad del inquilino del Contrato."
   Intro "Localidad    ∙ ", 20, "050700071412", Dato(LOCINQ)
      COLOR 8, 7: LOCATE 14, 27: PRINT Dato(LOCINQ)
      IF Pulso = UP THEN Pulso = 0: GOTO CodInquilino

DTInquilino:
Rapida "Datos Inquilino │ Tipee la dirección del trabajo, del inquilino."
   Intro "Dir. Trabajo ∙ ", 25, "050700071512", Dato(DIRTRABINQ)
      COLOR 8, 7: LOCATE 15, 27: PRINT Dato(DIRTRABINQ)
      IF Pulso = UP THEN Pulso = 0: GOTO LocInquilino

HTInquilino:
Rapida "Datos Inquilino │ El horario en que trabaja. (De X a X)."
   Intro "Hor. Trabajo ∙ ", 20, "050700071612", Dato(HORTRABINQ)
      COLOR 8, 7: LOCATE 16, 27: PRINT Dato(HORTRABINQ)
      IF Pulso = UP THEN Pulso = 0: GOTO DTInquilino

TTInquilino:
Rapida "Datos Inquilino │ El teléfono del trabajo del inquilino."
   IntroTel "Tel. Trabajo ∙ ", Dato(TELTRABINQ), 17, 12
      COLOR 8, 7: LOCATE 17, 27: PRINT Dato(TELTRABINQ)
      IF Pulso = UP THEN Pulso = 0: GOTO HTInquilino



'----------------------DATOS DEL PRIMER GARANTE------------------------------



Estrellas
Recuadro 10, 70, 8, 17, 8, 7, EXPLODE
COLOR 0, 7: LOCATE 8, 27: COLOR 4, 7: PRINT " Datos del primer garante ";: COLOR 0, 7

ApeGarante1:
Rapida "Datos Primer garante │ Tipee el apellido del mismo."
   Intro "Apellido               ∙ ", 15, "050700070912", Dato(APEGAR1)
      COLOR 8, 7: LOCATE 9, 37: PRINT Dato(APEGAR1)
      IF Pulso = UP THEN Pulso = 0: GOTO VentanaInq

NomGarante1:
Rapida "Datos Primer garante │ Tipee los nombres del primer garante del Contrato"
   Intro "Nombres                ∙ ", 25, "050700071012", Dato(NOMGAR1)
      COLOR 8, 7: LOCATE 10, 37: PRINT Dato(NOMGAR1)
      IF Pulso = UP THEN Pulso = 0: GOTO ApeGarante1

DirGarante1:
Rapida "Datos Primer garante │ Ingrese la dirección del garante 1"
   Intro "Dirección              ∙ ", 25, "050700071112", Dato(DIRGAR1)
      COLOR 8, 7: LOCATE 11, 37: PRINT Dato(DIRGAR1)
      IF Pulso = UP THEN Pulso = 0: GOTO NomGarante1

TelGarante1:
Rapida "Datos Primer garante │ El teléfono del garante 1"
   IntroTel "Telefono               ∙ ", Dato(TELGAR1), 12, 12
      COLOR 8, 7: LOCATE 12, 37: PRINT Dato(TELGAR1)
      IF Pulso = UP THEN Pulso = 0: GOTO DirGarante1

CodGarante1:
Rapida "Datos Primer garante │ Tipee el código postal."
   IntroNum "Código Postal          ∙ ", 4, Dato(CODGAR1), 13, 12
      COLOR 8, 7: LOCATE 13, 37: PRINT Dato(CODGAR1)
      IF Pulso = UP THEN Pulso = 0: GOTO TelGarante1

LocGarante1:
Rapida "Datos Primer garante │ La localidad en que vive " + Dato(APEGAR1)
   Intro "Localidad              ∙ ", 20, "050700071412", Dato(LOCGAR1)
      COLOR 8, 7: LOCATE 14, 37: PRINT Dato(LOCGAR1)
      IF Pulso = UP THEN Pulso = 0: GOTO CodGarante1

DPGarante1:
Rapida "Datos Primer garante │ Dirección propiedad en garantía."
   Intro "Dir. Prop. en Garantía ∙ ", 25, "050700071512", Dato(DIRPROPGAR1)
      COLOR 8, 7: LOCATE 15, 37: PRINT Dato(DIRPROPGAR1)
      IF Pulso = UP THEN Pulso = 0: GOTO LocGarante1

LPGarante1:
Rapida "Datos Primer garante │ Localidad propiedad en garantía."
   Intro "Loc. Prop. en Garantía ∙ ", 20, "050700071612", Dato(LOCPROPGAR1)
      COLOR 8, 7: LOCATE 16, 37: PRINT Dato(LOCPROPGAR1)
      IF Pulso = UP THEN Pulso = 0: GOTO DPGarante1



'--------------------------DATOS DEL SEGUNDO GARANTE-------------------------




Estrellas
Recuadro 10, 70, 8, 17, 8, 7, EXPLODE
COLOR 0, 7: LOCATE 8, 26: COLOR 4, 7: PRINT " Datos del segundo garante ";: COLOR 0, 7

ApeGarante2:
Rapida "Datos segundo garante │ Tipee el apellido del mismo."
   Intro "Apellido               ∙ ", 15, "050700070912", Dato(APEGAR2)
      COLOR 8, 7: LOCATE 9, 37: PRINT Dato(APEGAR2)
      IF Pulso = UP THEN Pulso = 0: GOTO VentanaGar1

NomGarante2:
Rapida "Datos segundo garante │ Tipee los nombres del segundo garante del Contrato"
   Intro "Nombres                ∙ ", 25, "050700071012", Dato(NOMGAR2)
      COLOR 8, 7: LOCATE 10, 37: PRINT Dato(NOMGAR2)
      IF Pulso = UP THEN Pulso = 0: GOTO ApeGarante2

DirGarante2:
Rapida "Datos segundo garante │ Ingrese la dirección del garante 2"
   Intro "Dirección              ∙ ", 25, "050700071112", Dato(DIRGAR2)
      COLOR 8, 7: LOCATE 11, 37: PRINT Dato(DIRGAR2)
      IF Pulso = UP THEN Pulso = 0: GOTO NomGarante2

TelGarante2:
Rapida "Datos segundo garante │ El teléfono del garante 2"
   IntroTel "Telefono               ∙ ", Dato(TELGAR2), 12, 12
      COLOR 8, 7: LOCATE 12, 37: PRINT Dato(TELGAR2)
      IF Pulso = UP THEN Pulso = 0: GOTO DirGarante2

CodGarante2:
Rapida "Datos segundo garante │ El código postal."
   IntroNum "Código Postal          ∙ ", 4, Dato(CODGAR2), 13, 12
      COLOR 8, 7: LOCATE 13, 37: PRINT Dato(CODGAR2)
      IF Pulso = UP THEN Pulso = 0: GOTO TelGarante2

LocGarante2:
Rapida "Datos segundo garante │ La localidad de " + Dato(APEGAR2)
   Intro "Localidad              ∙ ", 20, "050700071412", Dato(LOCGAR2)
      COLOR 8, 7: LOCATE 14, 37: PRINT Dato(LOCGAR2)
      IF Pulso = UP THEN Pulso = 0: GOTO CodGarante2

DPGarante2:
Rapida "Datos segundo garante │ Dirección propiedad en garantía."
   Intro "Dir. Prop. en Garantía ∙ ", 25, "050700071512", Dato(DIRPROPGAR2)
      COLOR 8, 7: LOCATE 15, 37: PRINT Dato(DIRPROPGAR2)
      IF Pulso = UP THEN Pulso = 0: GOTO LocGarante2

LPGarante2:
Rapida "Datos segundo garante │ Localidad propiedad en garantía."
   Intro "Loc. Prop. en Garantía ∙ ", 20, "050700071612", Dato(LOCPROPGAR2)
      COLOR 8, 7: LOCATE 16, 37: PRINT Dato(LOCPROPGAR2)
      IF Pulso = UP THEN Pulso = 0: GOTO DPGarante2



'---------------------------DATOS GENERALES--------------------------------




Estrellas
Recuadro 10, 70, 8, 15, 8, 7, EXPLODE
COLOR 0, 7: LOCATE 8, 31:  COLOR 4, 7: PRINT " Datos Generales ";: COLOR 0, 7

FechaI:
Rapida "Datos generales │ Ingrese fecha de inicio de Contrato."
   IntroFecha "Inicio       ∙ ", Dato(INICIO), 9, 12
      COLOR 8, 7: LOCATE 9, 27: PRINT Dato(INICIO)
      IF Pulso = UP THEN Pulso = 0: GOTO VentanaGar2

FechaV:
Rapida "Datos generales │ Ingrese fecha en que vence el Contrato."
   IntroFecha "Fin          ∙ ", Dato(FIN), 10, 12
      COLOR 8, 7: LOCATE 10, 27: PRINT Dato(FIN)
      IF Pulso = UP THEN Pulso = 0: GOTO FechaI

Canti:
Rapida "Datos generales │ Ingrese la cantidad acordada."
   IntroNum "Alquiler     ∙ ", 8, Dato(CANTIDAD), 11, 12
      COLOR 8, 7: LOCATE 11, 27: PRINT Dato(CANTIDAD)
      IF Pulso = UP THEN Pulso = 0: GOTO FechaV

IntroCar:
IF Modif <> SI THEN
   Repetida = NO
   Rapida "Datos generales │ Ingrese el número de carpeta del Contrato."
      IntroNum "Carpeta      ∙ ", 4, Dato(CARPETA), 12, 12
         GOSUB CheckCarpeta
        
         IF Repetida <> SI THEN
            COLOR 8, 7: LOCATE 12, 27: PRINT Dato(CARPETA)
            IF Pulso = UP THEN Pulso = 0: GOTO Canti
         END IF
     
         IF Repetida = SI THEN Mensaje "YA HAY OTRO Contrato CON ESE NUMERO DE CARPETA", 15, 7, 15: GOTO IntroCar
END IF

Comi:
Rapida "Datos generales │ Ingrese el porcentaje de comisión."
   IntroNum "Comisión     ∙ ", 2, Dato(COMISION), 13, 12
      COLOR 8, 7: LOCATE 13, 27: PRINT Dato(COMISION)
      IF Pulso = UP AND Modif = SI THEN
         Pulso = 0: GOTO Canti
      ELSEIF Modif <> SI AND Pulso = UP THEN
         Pulso = 0: GOTO IntroCar
      END IF

Rapida "Datos generales │ Ingrese si se paga en DOLARES o PESOS"
   DO
      IF Dato(DOLPES) = "PESOS" THEN Dato(DOLPES) = "P"
      IF Dato(DOLPES) = "DOLARES" THEN Dato(DOLPES) = "D"
      Intro "Moneda (D/P) ∙ ", 1, "050700071412", Dato(DOLPES)
   LOOP UNTIL (INSTR("DPdp", Dato(DOLPES)) <> 0 AND Dato(DOLPES) <> "") OR Pulso = UP
   COLOR 8, 7: LOCATE 14, 27
   IF Pulso = UP THEN Pulso = 0: GOTO Comi

'-----------------------------CONFIRMACION-------------------------------



Estrellas
Recuadro 10, 70, 9, 13, 8, 7, EXPLODE
IF Modif = NO THEN
   COLOR 0, 7: LOCATE 9, 32:  COLOR 4, 7: PRINT " Crear Contrato ";: COLOR 0, 7
ELSE
   COLOR 0, 7: LOCATE 9, 30:  COLOR 4, 7: PRINT "Modificar Contrato";: COLOR 0, 7
END IF

COLOR 8, 7
IF Modif = NO THEN
   LOCATE 10, 12: PRINT "Grabar el Contrato en disco ?"
ELSE
   LOCATE 10, 12: PRINT "Grabar Contrato modificado en disco ?"
END IF
A = 0
Op = 2
LOCATE , , 0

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

Estrellas

SELECT CASE Op
   CASE 1
   IF Modif = SI THEN GOSUB BorrarOld
   IF UCASE$(Dato(DOLPES)) = "P" THEN
      PRINT "PESOS"
      Dato(DOLPES) = "PESOS"
   ELSEIF UCASE$(Dato(DOLPES)) = "D" THEN
      PRINT "DOLARES"
      Dato(DOLPES) = "DOLARES"
   END IF
     
      OPEN "Contrato.dat" FOR APPEND AS #1
         WRITE #1, Dato(1), Dato(2), Dato(3), Dato(4), Dato(5), Dato(6), Dato(7), Dato(8), Dato(9), Dato(10), Dato(11), Dato(12), Dato(13), Dato(14), Dato(15), Dato(16), Dato(17), Dato(18), Dato(19), Dato(20), Dato(21), Dato(22), Dato(23), Dato(24), Dato(25), Dato(26), Dato(27), Dato(28), Dato(29), Dato(30), Dato(31), Dato(32), Dato(33), Dato(34), Dato(35), Dato(36), Dato(37)
      CLOSE
  
   CASE 2: GOTO CreacionDeContrato
END SELECT

Accion "Clear"
Rapida "Clear"
FOR NumDat = 1 TO 37
   Dato(NumDat) = ""
NEXT NumDat
CLRALT
Nada
LOCATE , , 0
EXIT SUB

BorrarOld:
   Estrellas
   Recuadro 31, 51, 10, 14, 8, 7, SI
   COLOR 15, 7
   LOCATE 12, 33: PRINT "ESPERE POR FAVOR!"
   Rapida "Modificando Contrato │ Modificando el Contrato seleccionado del disco..."

   OPEN "Contrato.dat" FOR INPUT AS #2
      WHILE NOT EOF(2)
         INPUT #2,A1$, A2$, A3$, A4$, A5$, A6$, A7$, CarpCon$, A9$, A10$, A11$, A12$, A13$, A14$, A15$, A16$, A17$, A18$, A19$, A20$, A21$, A22$, A23$, A24$, A25$, A26$, A27$, A28$, A29$, A30$, A31$, A32$, A33$, A34$, A35$, A36, A37$
       
         IF NumCarpeta$ <> CarpCon$ THEN
            OPEN "alq.tmp" FOR APPEND AS #3
               WRITE #3, A1$, A2$, A3$, A4$, A5$, A6$, A7$, CarpCon$, A9$, A10$, A11$, A12$, A13$, A14$, A15$, A16$, A17$, A18$, A19$, A20$, A21$, A22$, A23$, A24$, A25$, A26$, A27$, A28$, A29$, A30$, A31$, A32$, A33$, A34$, A35$, A36, A37$
            CLOSE #3
         END IF
    
      WEND
   CLOSE
   KILL "Contrato.dat"
   NAME "alq.tmp" AS "Contrato.dat"
   CLOSE
   Rapida "Modificar Contrato │ El Contrato ha sido modificado. Prosceso terminado."
   RETURN

VentanaProp:
   Estrellas
   Recuadro 10, 70, 9, 16, 8, 7, EXPLODE
   COLOR 0, 7: LOCATE 9, 30:  COLOR 4, 7: PRINT "Datos Propietario";: COLOR 0, 7
   LOCATE 10, 12: COLOR 5, 7: PRINT "Apellido  ∙ "
   LOCATE 10, 24: COLOR 8, 7: PRINT Dato(APEPROP)
   LOCATE 11, 12: COLOR 5, 7: PRINT "Nombres   ∙ "
   LOCATE 11, 24: COLOR 8, 7: PRINT Dato(NOMPROP)
   LOCATE 12, 12: COLOR 5, 7: PRINT "Dirección ∙ "
   LOCATE 12, 24: COLOR 8, 7: PRINT Dato(DIRPROP)
   LOCATE 13, 12: COLOR 5, 7: PRINT "Teléfono  ∙ "
   LOCATE 13, 24: COLOR 8, 7: PRINT Dato(TELPROP)
   LOCATE 14, 12: COLOR 5, 7: PRINT "Código P. ∙ "
   LOCATE 14, 24: COLOR 8, 7: PRINT Dato(CODPROP)
   GOTO LocPropietario

VentanaInq:
   Estrellas
   Recuadro 10, 70, 8, 18, 8, 7, EXPLODE
   COLOR 0, 7: LOCATE 8, 31:  COLOR 4, 7: PRINT "Datos Inquilino";: COLOR 0, 7
   COLOR 5, 7: LOCATE 9, 12: PRINT "Apellido     ∙ "
   COLOR 8, 7: LOCATE 9, 27: PRINT Dato(APEINQ)
   COLOR 5, 7: LOCATE 10, 12: PRINT "Nombreso     ∙ "
   COLOR 8, 7: LOCATE 10, 27: PRINT Dato(NOMINQ)
   COLOR 5, 7: LOCATE 11, 12: PRINT "Dirección    ∙ "
   COLOR 8, 7: LOCATE 11, 27: PRINT Dato(DIRINQ)
   COLOR 5, 7: LOCATE 12, 12: PRINT "Teléfono     ∙ "
   COLOR 8, 7: LOCATE 12, 27: PRINT Dato(TELINQ)
   COLOR 5, 7: LOCATE 13, 12: PRINT "Código P.    ∙ "
   COLOR 8, 7: LOCATE 13, 27: PRINT Dato(CODINQ)
   COLOR 5, 7: LOCATE 14, 12: PRINT "Localidad    ∙ "
   COLOR 8, 7: LOCATE 14, 27: PRINT Dato(LOCINQ)
   COLOR 5, 7: LOCATE 15, 12: PRINT "Dir. Trabajo ∙ "
   COLOR 8, 7: LOCATE 15, 27: PRINT Dato(DIRTRABINQ)
   COLOR 5, 7: LOCATE 16, 12: PRINT "Hor. Trabajo ∙ "
   COLOR 8, 7: LOCATE 16, 27: PRINT Dato(HORTRABINQ)
   COLOR 5, 7: LOCATE 17, 12: PRINT "Tel. Trabajo ∙ "
   COLOR 8, 7: LOCATE 17, 27: PRINT Dato(TELTRABINQ)
   GOTO TTInquilino

VentanaGar1:
   Estrellas
   Recuadro 10, 70, 8, 17, 8, 7, EXPLODE
   COLOR 0, 7: LOCATE 8, 27:  COLOR 4, 7: PRINT "Datos del primer garante";: COLOR 0, 7
   COLOR 5, 7: LOCATE 9, 12: PRINT "Apellido               ∙ ";
   COLOR 8, 7: PRINT Dato(APEGAR1)
   COLOR 5, 7: LOCATE 10, 12: PRINT "Nombres                ∙ ";
   COLOR 8, 7: PRINT Dato(NOMGAR1)
   COLOR 5, 7: LOCATE 11, 12: PRINT "Dirección              ∙ ";
   COLOR 8, 7: PRINT Dato(DIRGAR1)
   COLOR 5, 7: LOCATE 12, 12: PRINT "Teléfono               ∙ ";
   COLOR 8, 7: PRINT Dato(TELGAR1)
   COLOR 5, 7: LOCATE 13, 12: PRINT "Código Postal          ∙ ";
   COLOR 8, 7: PRINT Dato(CODGAR1)
   COLOR 5, 7: LOCATE 14, 12: PRINT "Localidad              ∙ ";
   COLOR 8, 7: PRINT Dato(LOCGAR1)
   COLOR 5, 7: LOCATE 15, 12: PRINT "Dir. Prop. en Garantía ∙ ";
   COLOR 8, 7: PRINT Dato(DIRPROPGAR1)
   COLOR 5, 7: LOCATE 16, 12: PRINT "Loc. Prop. en Garantía ∙ ";
   COLOR 8, 7: PRINT Dato(DIRPROPGAR1)
   GOTO LPGarante1

VentanaGar2:
   Estrellas
   Recuadro 10, 70, 8, 17, 8, 7, EXPLODE
   COLOR 0, 7: LOCATE 8, 26:  COLOR 4, 7: PRINT "Datos del segundo garante";: COLOR 0, 7
   COLOR 5, 7: LOCATE 9, 12: PRINT "Apellido               ∙ ";
   COLOR 8, 7: PRINT Dato(APEGAR2)
   COLOR 5, 7: LOCATE 10, 12: PRINT "Nombres                ∙ ";
   COLOR 8, 7: PRINT Dato(NOMGAR2)
   COLOR 5, 7: LOCATE 11, 12: PRINT "Dirección              ∙ ";
   COLOR 8, 7: PRINT Dato(DIRGAR2)
   COLOR 5, 7: LOCATE 12, 12: PRINT "Teléfono               ∙ ";
   COLOR 8, 7: PRINT Dato(TELGAR2)
   COLOR 5, 7: LOCATE 13, 12: PRINT "Código Postal          ∙ ";
   COLOR 8, 7: PRINT Dato(CODGAR2)
   COLOR 5, 7: LOCATE 14, 12: PRINT "Localidad              ∙ ";
   COLOR 8, 7: PRINT Dato(LOCGAR2)
   COLOR 5, 7: LOCATE 15, 12: PRINT "Dir. Prop. en Garantía ∙ ";
   COLOR 8, 7: PRINT Dato(DIRPROPGAR2)
   COLOR 5, 7: LOCATE 16, 12: PRINT "Loc. Prop. en Garantía ∙ ";
   COLOR 8, 7: PRINT Dato(DIRPROPGAR2)
   GOTO LPGarante2

CheckCarpeta:
CLOSE
OPEN "Contrato.dat" FOR INPUT AS #1
   WHILE NOT EOF(1)
      INPUT #1,A1$, A2$, A3$, A4$, A5$, A6$, A7$, CarpCon$, A9$, A10$, A11$, A12$, A13$, A14$, A15$, A16$, A17$, A18$, A19$, A20$, A21$, A22$, A23$, A24$, A25$, A26$, A27$, A28$, A29$, A30$, A31$, A32$, A33$, A34$, A35$, A36, A37$
      IF CarpCon$ = Dato(CARPETA) THEN Repetida = SI
   WEND
CLOSE
RETURN
END SUB

SUB ModificarContrato
SA = CONTRATOS

COLOR 0, 0: LOCATE 5, 1: PRINT STRING$(80, " ")
Estrellas
Accion "Modificando Contrato"
Rapida "Modificar Contrato │ Ingrese los datos solicitados."
Recuadro 16, 64, 8, 15, 8, 7, EXPLODE
COLOR 0, 7: LOCATE 8, 31:  COLOR 4, 7: PRINT " Dato del Contrato ";: COLOR 0, 7
WHILE INKEY$ <> "": WEND

COLOR 8, 7
LOCATE 9, 18: PRINT "Ingrese todo, o sólo una parte  del Apellido,"
LOCATE 10, 18: PRINT "Nombre, o  Dirección de propietario/inquilino"
LOCATE 11, 18: PRINT "o número de carpeta del Contrato buscado."
Intro "█", 25, "000712001327", SeBusca$
Estrellas

OPEN "Contrato.Dat" FOR INPUT AS #1
   WHILE NOT EOF(1)
      INPUT #1,Dato(1), Dato(2), Dato(3), Dato(4), Dato(5), Dato(6), Dato(7), Dato(8), Dato(9), Dato(10), Dato(11), Dato(12), Dato(13), Dato(14), Dato(15), Dato(16), Dato(17), Dato(18), Dato(19), Dato(20), Dato(21), Dato(22), Dato(23), Dato(24), Dato(25), Dato(26), Dato(27), Dato(28), Dato(29), Dato(30), Dato(31), Dato(32), Dato(33), Dato(34), Dato(35), Dato(36), Dato(37)
     
      IF INSTR(UCASE$(Dato(APEPROP)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(NOMPROP)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(DIRPROP)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(APEINQ)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(NOMINQ)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(DIRINQ)), UCASE$(SeBusca$)) <> 0 OR INSTR(UCASE$(Dato(CARPETA)), UCASE$(SeBusca$)) <> 0 THEN
         GOSUB MuestraDato
         COLOR 8, 7: LOCATE 12, 74, 1
         DO
            Tec$ = UCASE$(INKEY$)
         LOOP UNTIL Tec$ = "S" OR Tec$ = "N"
         LOCATE , , 0
         PRINT Tec$;
         IF Tec$ = "S" THEN
            Accion "Clear"
            CrearContrato
            GOTO FinMod
         END IF
      END IF
   WEND

Estrellas
Recuadro 31, 51, 10, 14, 8, 7, SI
COLOR 15, 7
LOCATE 12, 33: PRINT "NO FUE ENCONTRADO"
SLEEP 3

FinMod:
Accion "Clear"
Rapida "Clear"
Estrellas
CLRALT
Nada
CLOSE
EXIT SUB

MuestraDato:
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
END SUB