{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌──────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░ Unit      : UNIDAD                                               ░▓▓▓}
{▓▓▓░ Contenido : Procedimientos y funciones principales de EF.        ░▓▓▓}
{▓▓▓░                                                                  ░▓▓▓}
{▓▓▓░ Indice de Proc. y Funcs:                                         ░▓▓▓}
{▓▓▓░                                                                  ░▓▓▓}
{▓▓▓░ -1-- Directorios                 -B-- Mover                      ░▓▓▓}
{▓▓▓░ -2-- Paneles                                                     ░▓▓▓}
{▓▓▓░ -3-- Variables                                                   ░▓▓▓}
{▓▓▓░ -4-- Hora                                                        ░▓▓▓}
{▓▓▓░ -5-- Copiar, Mover                                               ░▓▓▓}
{▓▓▓░ -6-- Borrar                                                      ░▓▓▓}
{▓▓▓░ -7-- Atributos                                                   ░▓▓▓}
{▓▓▓░ -8-- Linea de Comandos                                           ░▓▓▓}
{▓▓▓░ -9-- Tecla insert                                                ░▓▓▓}
{▓▓▓░ -0-- Ordenamiento.                                               ░▓▓▓}
{▓▓▓░ -A-- Menues                                                      ░▓▓▓}
{▓▓▓└──────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Unit Unidad;

{$I-}

Interface

Uses Dos, Crt, Procedim, IntroPas, Globales, Teclado, Tree, Bits, EF_PP;

Type TipoArcVec = Record
	Nomb : String[12];
   Ruta : PathStr;
   Dat  : String [57];
End;

Type Vector = Array [1..MaxArchs] of String[12];
Type IVec   = Array [1..MaxArchs, 1..4] of String[12];
Type AIVec  = Array [1..MaxArchs] of Boolean;
Type ArcVec = Array [1..250] Of TipoArcVec;    { Cambiar a 400 }

{▓▓--1--▓▓ Directorios ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ }
Procedure VaARaiz;
Procedure Editar (Archivo : String);
Procedure Editor;
Procedure Comparar (Arch : String);
Procedure CambiarDrive (Panel : Byte);
Procedure CambiarRuta;
Procedure BuscarArchivos;
Procedure MuestraArchivos;
Procedure MuestraDir (Path : PathStr);
Procedure MuestraEnPantalla (P, U, A : Integer);
Procedure GuardaEnVector (Archivo : PathStr);
Procedure Filtrar;
Procedure ModDir       (Actual : Integer);
Function  VerOldPosi   (OldCad : String; Pan : Byte) : Integer;
Procedure PosiDir      (OldPosi : Integer);
Procedure TomarDatos   (Pan : Byte);
Procedure ReNombrar    (Archivo : PathStr);
Procedure CrearDir;

{▓▓--2--▓▓ Paneles ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ }
Procedure RotacionPanel (Var P : Byte);
Procedure HaceTab (Actual : Integer);
Procedure VerPantallaDOS;
Function  DPos_Principal (Cadena : String) : Integer;
Procedure Alt_Principal (Var Especial : Boolean; Var Tec : Char);
Procedure ClrTab  (Pan : Byte; Actual : Integer);
Procedure Imprime (Pan : Byte; Actual, Pri, Ult : Integer);
Procedure CambiarNumPaneles;
Procedure Barra (Actual, Total : Integer; P : Byte);
Procedure LBarra;
Procedure CargaPaneles   (P1, P2 : Byte);
Procedure LimpiaPanel    (P1, P2 : Byte);
Procedure TodosListados  (P1, P2 : Byte; Limpiar : Boolean);
Procedure MuestraPaneles (P1, P2 : Byte);

{▓▓--3--▓▓ Variables ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ }
Procedure TDatos       (Var Ren, MinR, MaxR, Actual, Pri, Ult, Total : Integer);
Procedure SaveVars     (Ren : Byte; Actual, Pri, Ult : Integer);
Procedure Inicializa   (Pan : Byte);
Procedure CargarDatosV (Pan : Byte);
Procedure LeeConfig;
Procedure GrabaConfig (Nombre : String);
Procedure CargarDatos;
Procedure CargaDeArchivos;
Procedure CargaArPanDOS;

{▓▓--4--▓▓ Hora ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ }
Procedure Hora;
Procedure CambiarFecha;
Procedure MuestraHora;
Procedure ActualizaPPTimer;

{▓▓--5--▓▓ Copiar ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ }
Procedure CopiarEnDir     (Archivo : PathStr);
Function  EntraDir        (Archivo : PathStr) : Boolean;
Function  CadenaCopiar    (PathCopiar, Archivo : String) : String;
Function  Cancelar        (TotInsertados : Integer; Var Copiados : Integer; ArCopiado : Vector; PanAC : Byte) : Byte;
Procedure Copia           (O : String);
Procedure Copiar          (Archivo : String; TotInsertados : Integer);
Function  DosEnUno        (Archivo : String) : Boolean;
Procedure MensajeCopiar   (Numero : Byte);
Procedure PantallaCopiar;
Procedure Porcentaje      (R, C, L : Byte; Archivo : String; Copiados, Total : Integer; PasHechas, TotalPas : Integer);
Procedure SaleCopia       (Modo : Boolean; PanAC : Byte);
Function  SobreEscribe    (Arch : String) : Byte;

{▓▓--6--▓▓ Borrar ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ }
Procedure SaleBorrar (Modo : ShortInt; Borrados : Integer);
Procedure MensajeBorrar (Numero : Byte);
Procedure Info (Archivo : String; Borrados, Total : Integer);
Procedure PantallaBorrar;
Procedure BorrarFile (Archivo : String; Total : Integer);
Procedure BorraDirs (Archivo : PathStr);
Procedure MiErase  (Archivo : PathStr);

{▓▓--7--▓▓ Atributos ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ }
Procedure CambiarAtributos (Actual, Total : Integer);
Procedure CambiaAttrInsertados;
Procedure CambiaAttr (Arch : String);
Function  FileAttr (Arch : String) : Word;

{▓▓--8--▓▓ Linea de Comandos ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ }
Procedure Enter (Actual : Integer);
Procedure LCom;
Procedure LocateLC;
Procedure MuestraLineaComandos;
Procedure AgregaAComandosDOS (CharNuevo : Char);
Procedure AgregaLC (Archivo : String);

{▓▓--9--▓▓ Tecla Insert ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ }
Function SigueInsert : Boolean;
Procedure ActualizaIns;
Procedure SalvaIns;
Procedure RecuperaIns;
Procedure Invertir (Var Bool : Boolean);
Procedure Ruta_Insert  (Pan : Byte);
Procedure Insertar (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Function  Insertados (Pan : Byte) : Integer;
Procedure Invierte (Total : Integer);
Procedure HacerSeleccion (Sel : String; Modo : Boolean; Total : Integer);
Procedure Selecciona (Total : Integer);
Procedure DeSelecciona (Total : Integer);
Procedure CargaTotI;

{▓▓--0--▓▓ Ordenamiento ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ }
Procedure CambiarOrden;
Procedure Ordena (Pan : Byte);
Procedure OrdenaNombre (Pan : Byte);
Procedure OrdenaExtension (Pan : Byte);
Procedure OrdenaTamanio   (Pan : Byte);
Procedure OrdenaFecha     (Pan : Byte);

{▓▓--A--▓▓ Menues ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ }
Procedure EjecutaMenu (MenuIt, MenuAct : Byte);
Procedure ClrAltMenu;
Procedure EnAlt (MenuAct : Byte);
Function  Menu (Var TecM : Char) : Boolean;
Procedure CargarDatosMenu;

{▓▓--B--▓▓ Mover ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ }
Procedure MoverEnDir      (Archivo : PathStr);
Function  CadenaMover     (PathMover, Archivo : String) : String;
Procedure Mueve           (O : String);
Procedure Mover           (Archivo : String; TotInsertados : Integer);
Procedure MensajeMover    (Numero : Byte);
Procedure SaleMover       (Modo : Boolean; PanAM : Byte);
Procedure InfoMueve       (Movidos, Total : Integer);

Implementation

Var
   PanAC      : Byte;       { Numero de panel a copiar }
   Copiados   : Integer;    { Numero de archivos YA copiados }
   Origen     : String;     { Ruta y archivo de origen }
   O          : String;
   D          : String;     { Ruta y archivo de destino }
   ArCopiado  : Vector;     { Array que guarda los nom de archs copiados }
   Ruta       : String;     { Ruta a donde se copiara }
   Copiando   : Byte;
   Arch       : String;
   TotI       : Array [1..4] Of Integer;
   RutaPos    : Byte;
   RutaVieja  : String;
   RutaAC     : String;

   SE         : Byte;
   Contador   : Byte;
   ArVec      : ^ArcVec;
   ArchsEnc   : ^Integer;

   AntInsVec  : AIVec;      { Array que guarda los archs ins por Deshacer }
   InsVec     : IVec;

   MnuI   : Array [1..6, 1..13] Of String[31];
   Mnu    : Array [1..6] Of MnuRec;
   Res    : Byte;
   Esp    : Boolean;
   Tec    : Char;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .SaveVars.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SaveVars (Ren : Byte; Actual, Pri, Ult : Integer);
Begin
   Pa[Pact].Posi    := Actual;
   Pa[Pact].Ren     := Ren;
   Pa[Pact].Primero := Pri;
   Pa[Pact].Ultimo  := Ult;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Barra.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Barra (Actual, Total : Integer; P : Byte);
Var
   RengCont : Byte;
   Arriba   : Byte;
   Abajo    : Byte;
   Medio    : Byte;
   Col      : Byte;
   Max      : Byte;
Begin
    IF Total = 0 Then Total := 1;

    IF P = 0 THen
       Begin
          Arriba := Vent^[VentCont].U + 4;
          Abajo  := Vent^[VentCont].D - 3;

		    RengCont := Actual * (Abajo - Arriba) DIV Total;
          Medio    := Arriba + RengCont;
          Col      := Vent^[VentCont].R - 3;

	       RowCol (Arriba - 1, Col, 11, 7, '');
	       RowCol (Abajo  + 1, Col, 11, 7, '');

	       FOR RengCont := Arriba TO Medio - 1 DO
	          RowCol (RengCont, Col, 7, 0, '░');

	       FOR RengCont := Medio + 1 TO Abajo DO
	          RowCol (RengCont, Col, 7, 0, '░');

	       RowCol (Medio, Col, 10, 2, '░');
          Exit;
       End;

    Max    := BDat[P, NumPaneles].M;
    Col    := BDat[P, NumPaneles].C;
    Arriba := BDat[P, NumPaneles].R;
    Abajo  := Arriba + Max;

    IF P <= NumPaneles THEN          {Si Panel no es mayor que el NumPan }
    Begin
       { Posicion de archivo actual * El numero maximo de posiciones para }
       { el indicador / el total de archivo }
       { Total   =   BDat [Panel, Numero de paneles].Maximo de posiciones }
       { Actual  =   X }

		 BPos[P] := Actual * Max DIV Total;
       IF Actual  = 1 THEN BPos[P] := 0;
       Medio   := Arriba + BPos [P];

       { Imprime la barra sin el indicador }

       RowCol (Arriba - 1, Col, 9, 7, '');
       RowCol (Abajo  + 1, Col, 9, 7, '');

       FOR RengCont := Arriba TO Medio - 1 DO
          RowCol (RengCont, Col, 7, 0, '░');

       FOR RengCont := Medio + 1 TO Abajo DO
          RowCol (RengCont, Col, 7, 0, '░');


       { Imprime el indicador en la posicion que se calculo }

       RowCol (Medio, Col, 10, 2, '░')
    End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .LBarra.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LBarra;
Var
   RengCont : Byte;
   L, F     : Byte;
   Arriba   : Byte;
   Abajo    : Byte;
   Col      : Byte;
Begin
   L := 7;          { Poner en 7, 0 los valores de las variables de }
   F := 0;          { Color }

   Col    := BDat[Pact, NumPaneles].C;
   Arriba := BDat[Pact, NumPaneles].R;
   Abajo  := Arriba + BDat[Pact, NumPaneles].M;

   RowCol (Arriba - 1, Col, L, F, '╢');
   RowCol (Abajo +  1, Col, L, F, '╢');

   FOR RengCont := Arriba TO Abajo DO
      RowCol (RengCont, Col, L, F, '║');
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .ClrTab.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ClrTab (Pan : Byte; Actual : Integer);
VAR
   Ren   : Byte;
   N     : String[15];
   T     : String[13];
   F, A  : String[11];
   H     : String[8];
   Nom   : String;
   Fecha : String[10];
   Hora  : String[5];
   SC, EC : Integer;

BEGIN
   IF Actual < 1 Then Exit;
   SC := Pa[Pan].InsSCol;
   EC := Pa[Pan].InsFin - Pa[Pan].InsSCol + 1;

	Hora  := FormatoHora  (Ar^[Actual, Pan].FH);
	Fecha := FormatoFecha (Ar^[Actual, Pan].FH);

   Ren := Pa[Pan].Ren;
   Nom := GetNom (Ar^[Actual, Pan].A, Ar^[Actual, Pan].N);
   N := '              ';
   T := '            │';
   F := '          │';
   H := '       │';
   A := '         │';
   Insert( HidSysNom (Nom, Ar^[Actual, Pan].A), N, 2); Insert( '│', N, 15);
   Insert( Tama(Ar^[Actual, PAn].A, Ar^[Actual, PAn].T), T, 1); Insert( '│', T, 13);
   Insert( Fecha, F, 2); Insert( '│', F, 11);
   Insert( Hora, H, 2); Insert( '│', H, 8);
   Insert( AttrStr(Ar^[Actual, Pan].A), A, 4);

   IF Ar^[Actual, PAn].I = FALSE THEN RowCol(Ren, SC,  7, 0, Copy(N + T + F + H + A, 1, EC));
   IF Ar^[Actual, PAn].I = TRUE  THEN RowCol(Ren, SC,  7, 0, Copy(N + T + F + H + A, 1, EC));
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Imprime.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Imprime (Pan : Byte; Actual, Pri, Ult : Integer);
VAR
   I    : Integer;
   N    : String[15];
   T    : String[13];
   F, A : String[11];
   H    : String[8];
   Reng : Byte;
   Nom  : String;
   Fecha : String[10];
   Hora  : String[5];
   SC, EC : Integer;

BEGIN
   IF Pa[Pan].Vacio Then Exit;

   SC := Pa[Pan].InsSCol;
   EC := Pa[Pan].InsFin - Pa[Pan].InsSCol + 1;

   Reng := Pa[Pan].MinRen;
   For i := Pri TO Ult DO
      Begin
         IF i <= Pa[PAn].Total THEN
            Begin
            Hora  := FormatoHora  (Ar^[I, Pan].FH);
				Fecha := FormatoFecha (Ar^[I, Pan].FH);

            Nom := GetNom(Ar^[I, Pan].A, Ar^[I, Pan].N);

            N := '              ';
            T := '            │';
            F := '          │';
            H := '       │';
            A := '         │';
            Insert (HidSysNom (Nom, Ar^[i, Pan].A), N, 2); Insert( '│', N, 15);
            Insert (Tama (Ar^[i, PAn].A, Ar^[i, PAn].T), T, 1); Insert( '│', T, 13);
            Insert (Fecha, F, 2); Insert( '│', F, 11);
            Insert (Hora, H, 2); Insert( '│', H, 8);
            Insert (AttrStr(Ar^[i, Pan].A), A, 4);

            IF (i <> Actual) AND (Ar^[i, PAn].I = FALSE) THEN RowCol(Reng, SC, 7,  0, Copy (N + T + F + H + A, 1, EC));
            IF (i <> Actual) AND (Ar^[i, PAn].I = TRUE)  THEN RowCol(Reng, SC, 12, 0, Copy (N + T + F + H + A, 1, EC));

            IF (i =  Actual) AND (Ar^[i, PAn].I = FALSE) THEN RowCol(Reng, SC + 1,  0, 7, Copy (N + T + F + H + A, 2,EC - 2));
            IF (i =  Actual) AND (Ar^[i, PAn].I = TRUE)  THEN RowCol(Reng, SC + 1, 11, 7, Copy (N + T + F + H + A, 2,EC - 2));

            IF (i =  Actual) THEN RowCol (Reng, SC + EC - 1, 7, 0, '▌');
            IF (i =  Actual) THEN RowCol (Reng, SC, 7, 0, '▐');
            Inc(Reng);
            End;
      End;
      Color (7, 0);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .CargarDatosV.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CargarDatosV (Pan : Byte);
Begin
   Case NumPaneles Of
      1: Begin; Pa[Pan].Ultimo := 16; Pa[Pan].Ren := 5; End;
      2: Begin; Pa[Pan].Ultimo := 16; Pa[Pan].Ren := 5; End;
      3: Begin;
           IF Pan = 1 THEN Begin; Pa[1].Ultimo := 16; Pa[1].Ren := 5;  End;
           IF Pan = 2 THEN Begin; Pa[2].Ultimo := 5;  Pa[2].Ren := 5;  End;
           IF Pan = 3 THEN Begin; Pa[3].Ultimo := 5;  Pa[3].Ren := 16; End;
         End;
      4: Begin;
           Pa[Pan].Ultimo := 5;
           IF Pan = 1 THEN Pa[1].Ren := 5;
           IF Pan = 2 THEN Pa[2].Ren := 5;
           IF Pan = 3 THEN Pa[3].Ren := 16;
           IF Pan = 4 THEN Pa[4].Ren := 16;
         End;
   End;
   IF Pa[Pan].Ultimo > Pa[Pan].Total Then Pa[Pan].Ultimo := Pa[Pan].Total;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .CargarDatos.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CargarDatos;
BEGIN;
   BDat[1, 1].R := 5;
   BDat[1, 1].C := 60;
   BDat[1, 1].M := 15;

   BDat[1, 2].R := 5;
   BDat[1, 2].C := 40;
   BDat[1, 2].M := 15;
   BDat[2, 2].R := 5;
   BDat[2, 2].C := 80;
   BDat[2, 2].M := 15;

   BDat[1, 3].R := 5;
   BDat[1, 3].C := 40;
   BDat[1, 3].M := 15;
   BDat[2, 3].R := 5;
   BDat[2, 3].C := 80;
   BDat[2, 3].M := 4;
   BDat[3, 3].R := 16;
   BDat[3, 3].C := 80;
   BDat[3, 3].M := 4;

   BDat[1, 4].R := 5;
   BDat[1, 4].C := 40;
   BDat[1, 4].M := 4;
   BDat[2, 4].R := 5;
   BDat[2, 4].C := 80;
   BDat[2, 4].M := 4;
   BDat[3, 4].R := 16;
   BDat[3, 4].C := 40;
   BDat[3, 4].M := 4;
   BDat[4, 4].R := 16;
   BDat[4, 4].C := 80;
   BDat[4, 4].M := 4;

      Case NumPaneles Of
          1:
          BEGIN;
             Pa[1].MinRen := 5;  Pa[1].MaxRen  := 20;
             Pa[1].InsCol := 31; Pa[1].InsSCol := 2;
             Pa[1].InsFin := 59;
          END;
          2:
          BEGIN;
             Pa[1].MinRen := 5;  Pa[1].MaxRen  := 20;
             Pa[1].InsCol := 21; Pa[1].InsSCol := 2;
             Pa[1].InsFin := 39;
             Pa[2].MinRen := 5;  Pa[2].MaxRen  := 20;
             Pa[2].InsCol := 61; Pa[2].InsSCol := 42;
             Pa[2].InsFin := 79;
         END;
          3:
          BEGIN;
             Pa[1].MinRen := 5;  Pa[1].MaxRen  := 20;
             Pa[1].InsCol := 21; Pa[1].InsSCol := 2;
             Pa[1].InsFin := 39;
             Pa[2].MinRen := 5;  Pa[2].MaxRen  := 9;
             Pa[2].InsCol := 61; Pa[2].InsSCol := 42;
             Pa[2].InsFin := 79;
             Pa[3].MinRen := 16; Pa[3].MaxRen  := 20;
             Pa[3].InsCol := 61; Pa[3].InsSCol := 42;
             Pa[3].InsFin := 79;
          END;
          4:
          BEGIN;
             Pa[1].MinRen := 5;  Pa[1].MaxRen  := 9;
             Pa[1].InsCol := 21; Pa[1].InsSCol := 2;
             Pa[1].InsFin := 39;
             Pa[2].MinRen := 5;  Pa[2].MaxRen  := 9;
             Pa[2].InsCol := 61; Pa[2].InsSCol := 42;
             Pa[2].InsFin := 79;
             Pa[3].MinRen := 16; Pa[3].MaxRen  := 20;
             Pa[3].InsCol := 21; Pa[3].InsSCol := 2;
             Pa[3].InsFin := 39;
             Pa[4].MinRen := 16; Pa[4].MaxRen  := 20;
             Pa[4].InsCol := 61; Pa[4].InsSCol := 42;
             Pa[4].InsFin := 79;
          END;
   END;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .CargaPaneles.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CargaPaneles (P1, P2 : Byte);
Var
   Cont : Byte;

{ NOTA: Es P1 TO P2, para acrtualizar los paneles necesarios solamente }
{ como es el caso de una copia o borrar un archivo, pero no el caso de }
{ cambiar el numero de paneles, ya que si este se incrementa, solo es  }
{ necesario cargar valores de los paneles nuevos                       }

Begin
   For Cont := P1 TO P2 DO
      BPos[Cont] := 1;

   Color (7, 0); Window (1, 2, 80, 23); Cls; Window (1, 1, 80, 25);

   Paneles (0, NO, Pa[1].Filter, Pa[2].Filter, Pa[3].Filter, Pa[4].Filter);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .LimpiaPanel.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LimpiaPanel (P1, P2 : Byte);
Var
   Contador : Byte;
   P        : Array[1..4] Of Boolean;
Begin
   FOR Contador := 1 TO NumPaneles DO
      P[Contador] := FALSE;

   FOR Contador := P1 TO P2 Do
      P[Contador] := TRUE;

   Case Numpaneles Of
      1:
		Begin
         IF P[1] = True Then
            Begin
				   Contador := 4;
      		   Repeat
            		Contador := Contador + 1;
		            RowCol(Contador, 2, 7, 0, '              │            │          │       │           ');
      		   Until Contador = 20;
            End;
      End;
      2:
      Begin
         IF P[1] = True Then
            Begin
		   		Contador := 4;
			    	Repeat
		     		   Contador := Contador + 1;
			  		   RowCol(Contador, 2, 7, 0, '              │            │          ');
	     			Until Contador = 20;
            End;

         IF P[2] = True Then
            Begin
		   		Contador := 4;
			    	Repeat
		     		   Contador := Contador + 1;
			  		   RowCol(Contador, 42, 7, 0, '              │            │          ');
	     			Until Contador = 20;
            End;

  	   End;
      3:
      Begin
			IF P[1] = TRUE Then
			   Begin
				   Contador := 4;
			      Repeat
			         Contador := Contador + 1;
			         RowCol(Contador, 2, 7, 0, '              │            │          ');
			      Until Contador = 20;
            End;

			IF P[2] = TRUE Then
			   Begin
               Contador := 4;
			      Repeat
			         Contador := Contador + 1;
			         RowCol(Contador, 42, 7, 0, '              │            │          ');
			      Until Contador = 9;
            End;

			IF P[3] = TRUE Then
			   Begin

			      Contador := 15;
			      Repeat
 			         Contador := Contador + 1;
 			         RowCol(Contador, 42, 7, 0, '              │            │          ');
   			   Until Contador = 20;
            End;
      End;
      4:
      Begin
			IF P[1] = TRUE Then
			   Begin
	   	      Contador := 4;
			      Repeat
			         Contador := Contador + 1;
	   		      RowCol(Contador, 2, 7, 0, '              │            │          ');
			      Until Contador = 9;
            End;

			IF P[2] = TRUE Then
			   Begin

			      Contador := 4;
			      Repeat
				      Contador := Contador + 1;
				      RowCol(Contador, 42, 7, 0, '              │            │          ');
			   	Until Contador = 9;
            End;

			IF P[3] = TRUE Then
			   Begin
				   Contador := 15;
				   Repeat
				      Contador := Contador + 1;
			   	   RowCol(Contador, 2, 7, 0, '              │            │          ');
				   Until Contador = 20;
            End;

			IF P[4] = TRUE Then
			   Begin
				   Contador := 15;
				   Repeat
				      Contador := Contador + 1;
				      RowCol(Contador, 42, 7, 0, '              │            │          ');
			   	Until Contador = 20;
            End;
      End;
   End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .TodosListados.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TodosListados (P1, P2 : Byte; Limpiar : Boolean);
Var
   Dif : Array [1..4] Of Byte;

Begin
   FOR Cont := P1 TO P2 DO
      Begin
		   TomarDatos  (Cont);
         Ruta_Insert (Cont);
      End;

   For Cont := P1 TO P2 DO
       Begin
		    Dif[Cont] := Pa[Cont].MaxRen - Pa[Cont].MinRen + 1;
          IF Pa[Cont].Total <= Dif[Cont] Then
			    Pa[Cont].Ultimo := Pa[Cont].Total
			 else
			    Pa[Cont].Ultimo := Pa[Cont].Primero + Dif[Cont] - 1;
       End;

   IF Limpiar Then LimpiaPanel (P1, P2);

   For Cont := P1 TO P2 do
     	If PanActPri <> Cont Then Imprime (Cont, 0, Pa[Cont].Primero, Pa[Cont].Ultimo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .MuestraPaneles.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure MuestraPaneles (P1, P2 : Byte);
Var
   Cont : Byte;

Begin
   For Cont := P1 TO P2 DO
  	   Begin
		   Ruta_Insert (Cont);
         IF PanActPri <> Cont Then Imprime (Cont, 0, Pa[Cont].Primero, Pa[Cont].Ultimo);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Ordena.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Ordena (Pan : Byte);
Var
   Modo   : Byte;

Begin
   Modo := Pa[Pan].Orden;

   Case Modo Of
      Nombre      : OrdenaNombre (Pan);
      Extension   : OrdenaExtension (Pan);
      Tamanio     : OrdenaTamanio (Pan);
      Fecha       : OrdenaFecha (Pan);
      Desordenado : TomarDatos (Pan);
   End;
   Cambio := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .OrdenaNombre.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure OrdenaNombre (Pan : Byte);
Var
   Cont     : Integer;       { Contador para el bucle de ordenacion }
   Total    : Integer;       { Total de archivos en el panel }
   I        : Integer;       { Contador para el bucle de ordenacion }
   X1, X2   : String[12];    { Varibles para determinar si es > o < }
   X1A, X2A : Word;          { Varibles para determinar si es > o < }
   Encontro : Boolean;       { Si se hizo un cambio en el ultimo proceso }
   Mover    : Boolean;       { Si se deben mover de lugar }
   Auxiliar : TipoAr;

Begin
   Total := Pa[Pan].Total;

   Cont     := Total;
   Encontro := TRUE;

   While (Encontro = TRUE) AND (Cont >= 1) DO
      Begin
         Encontro := FALSE;
         FOR I := 2 TO Total DO
            Begin
               X1  := Ar^[I - 1, Pan].N;
               X2  := Ar^[I, Pan].N;
               X1A := Ar^[I - 1, Pan].A;
               X2A := Ar^[I, Pan].A;

               { Son del mismo tipo }
               IF ((HidSys(X1A) = TRUE) AND (HidSys(X2A) = TRUE)) OR
                  ((Dir  (X1A) = TRUE) AND (Dir  (X2A) = TRUE)) OR
                  ((Arc  (X1A) = TRUE) AND (Arc  (X2A) = TRUE)) THEN
                     IF X2 < X1 THEN Mover := TRUE;

               { Abajo directorio arriba No directorio }
               IF (HidSysDir(X2A) = TRUE) AND (Arc(X1A) = TRUE) THEN
                  Mover := TRUE;

               { Abajo SysHid y Arriba Normal }
               IF (HidSys(X2A) = TRUE) AND (Arc(X1A) = TRUE) THEN
                  Mover := TRUE;

               { Arriba no Dir abajo dir mover = si }
               IF (Dir(X1A) = FALSE) AND (Dir(X2A) = TRUE) THEN
                  Mover := TRUE;

               { Arriba no Dir abajo dir mover = si }
               IF (Dir(X1A) = FALSE) AND (Dir(X2A) = TRUE) THEN
                  Mover := TRUE;

               IF (Pos('..', X1) > 0) OR (Pos('..', X2) > 0) THEN Mover := FALSE;

               IF Mover = TRUE THEN
                  Begin
                     Auxiliar        := Ar^[I, Pan];
                     Ar^[I, Pan]     := Ar^[I - 1, Pan];
                     Ar^[I - 1, Pan] := Auxiliar;
                     Encontro := TRUE;
                     Mover := FALSE;
                  End;
            End;
         Dec(Cont);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .OrdenaExtension.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure OrdenaExtension (Pan : Byte);
Var
   Cont     : Integer;       { Contador para el bucle de ordenacion }
   Total    : Integer;       { Total de archivos en el panel }
   I        : Integer;       { Contador para el bucle de ordenacion }
   X1, X2   : String[12];    { Varibles para determinar si es > o < }
   X1A, X2A : Word;          { Varibles para determinar si es > o < }
   Encontro : Boolean;       { Si se hizo un cambio en el ultimo proceso }
   Mover    : Boolean;       { Si se deben mover de lugar }
   Auxiliar : TipoAr;

Begin
   Total := Pa[Pan].Total;

   Cont     := Total;
   Encontro := TRUE;

   While (Encontro = TRUE) AND (Cont >= 1) DO
      Begin
         Encontro := FALSE;
         FOR I := 2 TO Total DO
            Begin
               X1  := Copy (Ar^[I - 1, Pan].N,    Pos('.', Ar^[I - 1, Pan].N) + 1, 3) +
					       Copy (Ar^[I - 1, Pan].N, 1, Pos('.', Ar^[I - 1, Pan].N) - 1);
               X2  := Copy (Ar^[I, Pan].N,    Pos('.', Ar^[I, Pan].N) + 1, 3) +
					       Copy (Ar^[I, Pan].N, 1, Pos('.', Ar^[I, Pan].N) - 1);
               X1A := Ar^[I - 1, Pan].A;
               X2A := Ar^[I, Pan].A;

               { Son del mismo tipo }
               IF ((HidSys(X1A) = TRUE) AND (HidSys(X2A) = TRUE)) OR
                  ((Dir  (X1A) = TRUE) AND (Dir  (X2A) = TRUE)) OR
                  ((Arc  (X1A) = TRUE) AND (Arc  (X2A) = TRUE)) THEN
                     IF X2 < X1 THEN Mover := TRUE;

               { Abajo directorio arriba No directorio }
               IF (HidSysDir(X2A) = TRUE) AND (Arc(X1A) = TRUE) THEN
                  Mover := TRUE;

               { Abajo SysHid y Arriba Normal }
               IF (HidSys(X2A) = TRUE) AND (Arc(X1A) = TRUE) THEN
                  Mover := TRUE;

               { Arriba no Dir abajo dir mover = si }
               IF (Dir(X1A) = FALSE) AND (Dir(X2A) = TRUE) THEN
                  Mover := TRUE;

               { Arriba no Dir abajo dir mover = si }
               IF (Dir(X1A) = FALSE) AND (Dir(X2A) = TRUE) THEN
                  Mover := TRUE;

               IF (Dir(X1A) = TRUE) AND (Dir(X2A) = TRUE) THEN Mover := FALSE;

               IF (Pos('..', X1) > 0) OR (Pos('..', X2) > 0) THEN Mover := FALSE;

               IF Mover = TRUE THEN
                  Begin
                     Auxiliar        := Ar^[I, Pan];
                     Ar^[I, Pan]     := Ar^[I - 1, Pan];
                     Ar^[I - 1, Pan] := Auxiliar;
                     Encontro := TRUE;
                     Mover    := FALSE;
                  End;
            End;
         Dec(Cont);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .OrdenaTamanio.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure OrdenaTamanio (Pan : Byte);
Var
   Cont     : Integer;       { Contador para el bucle de ordenacion }
   Total    : Integer;       { Total de archivos en el panel }
   I        : Integer;       { Contador para el bucle de ordenacion }
   X1, X2   : LongInt;       { Varibles para determinar si es > o < }
   X1A, X2A : Word;          { Varibles para determinar si es > o < }
   Encontro : Boolean;       { Si se hizo un cambio en el ultimo proceso }
   Mover    : Boolean;       { Si se deben mover de lugar }
   Auxiliar : TipoAr;

Begin
   Total := Pa[Pan].Total;

   Cont     := Total;
   Encontro := TRUE;

   While (Encontro = TRUE) AND (Cont >= 1) DO
      Begin
         Encontro := FALSE;
         FOR I := 2 TO Total DO
            Begin
               X1  := Ar^[I - 1, Pan].T;
               X2  := Ar^[I, Pan].T;
               X1A := Ar^[I - 1, Pan].A;
               X2A := Ar^[I, Pan].A;

               { Son del mismo tipo }
               IF ((HidSys(X1A) = TRUE) AND (HidSys(X2A) = TRUE)) OR
                  ((Dir  (X1A) = TRUE) AND (Dir  (X2A) = TRUE)) OR
                  ((Arc  (X1A) = TRUE) AND (Arc  (X2A) = TRUE)) THEN
                     IF X2 < X1 THEN Mover := TRUE;

               { Abajo directorio arriba No directorio }
               IF (HidSysDir(X2A) = TRUE) AND (Arc(X1A) = TRUE) THEN
                  Mover := TRUE;

               { Abajo SysHid y Arriba Normal }
               IF (HidSys(X2A) = TRUE) AND (Arc(X1A) = TRUE) THEN
                  Mover := TRUE;

               { Arriba no Dir abajo dir mover = si }
               IF (Dir(X1A) = FALSE) AND (Dir(X2A) = TRUE) THEN
                  Mover := TRUE;

               { Arriba no Dir abajo dir mover = si }
               IF (Dir(X1A) = FALSE) AND (Dir(X2A) = TRUE) THEN
                  Mover := TRUE;

               IF Mover = TRUE THEN
                  Begin
                     Auxiliar        := Ar^[I, Pan];
                     Ar^[I, Pan]     := Ar^[I - 1, Pan];
                     Ar^[I - 1, Pan] := Auxiliar;
                     Encontro := TRUE;
                     Mover := FALSE;
                  End;
            End;
         Dec(Cont);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .OrdenaFecha.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure OrdenaFecha (Pan : Byte);
Var
   Cont     : Integer;       { Contador para el bucle de ordenacion }
   Total    : Integer;       { Total de archivos en el panel }
   I        : Integer;       { Contador para el bucle de ordenacion }
   X1, X2   : LongInt;       { Varibles para determinar si es > o < }
   X1A, X2A : Word;          { Varibles para determinar si es > o < }
   Encontro : Boolean;       { Si se hizo un cambio en el ultimo proceso }
   Mover    : Boolean;       { Si se deben mover de lugar }
   Auxiliar : TipoAr;

Begin
   Total := Pa[Pan].Total;

   Cont     := Total;
   Encontro := TRUE;

   While (Encontro = TRUE) AND (Cont >= 1) DO
      Begin
         Encontro := FALSE;
         FOR I := 2 TO Total DO
            Begin
               X1  := Ar^[I - 1, Pan].FH;
               X2  := Ar^[I, Pan].FH;
               X1A := Ar^[I - 1, Pan].A;
               X2A := Ar^[I, Pan].A;

               { Son del mismo tipo }
               IF ((HidSys(X1A) = TRUE) AND (HidSys(X2A) = TRUE)) OR
                  ((Dir  (X1A) = TRUE) AND (Dir  (X2A) = TRUE)) OR
                  ((Arc  (X1A) = TRUE) AND (Arc  (X2A) = TRUE)) THEN
                     IF X2 < X1 THEN Mover := TRUE;

               { Abajo directorio arriba No directorio }
               IF (HidSysDir(X2A) = TRUE) AND (Arc(X1A) = TRUE) THEN
                  Mover := TRUE;

               { Abajo SysHid y Arriba Normal }
               IF (HidSys(X2A) = TRUE) AND (Arc(X1A) = TRUE) THEN
                  Mover := TRUE;

               { Arriba no Dir abajo dir mover = si }
               IF (Dir(X1A) = FALSE) AND (Dir(X2A) = TRUE) THEN
                  Mover := TRUE;

               { Arriba no Dir abajo dir mover = si }
               IF (Dir(X1A) = FALSE) AND (Dir(X2A) = TRUE) THEN
                  Mover := TRUE;

               IF Mover = TRUE THEN
                  Begin
                     Auxiliar        := Ar^[I, Pan];
                     Ar^[I, Pan]     := Ar^[I - 1, Pan];
                     Ar^[I - 1, Pan] := Auxiliar;
                     Encontro := TRUE;
                     Mover := FALSE;
                  End;
            End;
         Dec(Cont);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .TomarDatos.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TomarDatos (Pan : Byte);
Var
   DirInfo : SearchRec;
   Num     : Integer;
   FCont   : Byte;
   Ruta    : String;

Begin;
   IF Pa[Pan].Path = '' Then
   	Begin
		   GetDir(0, Ruta);
		   IF Rigth (Ruta, 1) = '\' Then BackSpace (Ruta);
		   Pa[Pan].Path := Ruta;
      End
   else
   	Begin
      	Ruta := Pa[Pan].Path;
		   IF Rigth (Ruta, 1) = '\' Then BackSpace (Ruta);
      End;

   IF IniEnTD Then Inicializa (Pan);

   Num := 1;

	FindFirst (Ruta + '\*.*', $3F, DirInfo);

	While (DosError = 0) and (Num <= MaxArchs) DO
      Begin
     	   IF (DirInfo.Name <> '.') and (DirInfo.Attr AND $10 > 0) THEN
        	   Begin
   	         Ar^[Num, Pan].A  := FileAttr (Ruta + '\' + DirInfo.Name);
	            Ar^[Num, Pan].T  := 0;
	            Ar^[Num, Pan].N  := DirInfo.Name;
               Ar^[Num, Pan].FH := DirInfo.Time;
		         Inc (Num);
	   	   End;

         FindNext(DirInfo);
	   End;

   For FCont := 1 TO Filtro[Pa[Pan].Filter].Max DO Begin
	   FindFirst (Ruta + '\' + Filtro[Pa[Pan].Filter].FStr[FCont], ArchAttr, DirInfo);

	   While (DosError = 0) and (Num <= MaxArchs) DO
	      Begin
	         IF DirInfo.Name = '.' THEN FindNext (DirInfo);

		      Ar^[Num, Pan].A  := FileAttr (Ruta + '\' + DirInfo.Name);
		      Ar^[Num, Pan].T  := DirInfo.Size;
		      Ar^[Num, Pan].N  := DirInfo.Name;
	         Ar^[Num, Pan].FH := DirInfo.Time;

		      Inc (Num);

		      IF Num = 35 THEN
		         Begin
				         Lee (11, 26, 14, 56, Pant^);
		               Recuadro (11, 27, 14, 55, 7, 0);
						   RowCol   (12, 28,  7,  0, ' Rastreando el directorio, ');
							RowCol   (13, 28,  7,  0, ' Un momentito por favor... ');
		            End;

		      FindNext(DirInfo);
	      End;
      End;

      Pa[Pan].Total := Num - 1;
      IF Num >= 35 Then Escribe (11, 26, 14, 56, Pant^);

		IF Pa[Pact].Total > 0 Then
			Begin
            Pa[Pan].Vacio   := FALSE;

				IF IniEnTD Then
					Begin
						Pa[Pan].Posi    := 1;
            		Pa[Pan].Primero := 1;
               End;

				IF Pa[Pan].Orden <> Desordenado Then Ordena (Pan);
         End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .VerOldPosi.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function VerOldPosi (OldCad : String; Pan : Byte) : Integer;
Var
   XCont : Integer;

Begin
   For XCont := 1 To Pa[Pan].Total DO
      IF Ar^[XCont, Pan].N = OldCad THEN
      Begin
         VerOldPosi := XCont;
         Exit
      End;
      VerOldPosi := 1;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .PosiDir.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PosiDir (OldPosi : Integer);
Var
   Actual, Pri, Ult : Integer;
   Ren, MinR, MaxR  : Integer;

Begin
   MinR := Pa[Pact].MinRen;
   MaxR := Pa[Pact].MaxRen;

   IF OldPosi < (MaxR - MinR) + 1 THEN
      Begin
         Actual := OldPosi;
         Pri    := 1;
         Ult    := 1 + (MaxR - MinR);
         Ren    := MinR + Actual - 1;
      End
   ELSE
      Begin
         Actual := OldPosi;
         Pri    := Actual - (MaxR - MinR);
         Ult    := Actual;
         Ren    := MaxR;
      End;

   Pa[Pact].Ren     := Ren;
   Pa[Pact].Posi    := Actual;
   Pa[Pact].Primero := Pri;
   Pa[Pact].Ultimo  := Ult;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .LCom.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LCom;
Begin
   RowCol (24, 1, 7, 0, '                                                                                ');
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .LocateLC.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LocateLC;
Begin
   IF EnUnidad (Pa[Pact].Path) Then
		GotoXY (Length(Pa[Pact].Path + ComandoDos) + 3, 24)
   else
   	IF Length(Pa[Pact].Path + ComandoDos) > 80 Then
      	GotoXY (80, 24)
      else
			GotoXY (Length(Pa[Pact].Path + ComandoDos) + 2, 24);

	Cursor (SI);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                    .MuestraLineaComandos.                      ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure MuestraLineaComandos;
Var
   Ruta   : String;
   Salida : String;
   C      : String[2];
Begin
   Ruta := Pa [Pact].Path;

   IF EnUnidad (Ruta) Then
	   Ruta := Ruta + '\>'
   else
      Ruta := Ruta + '>';

   Salida := ComandoDOS;

   IF Len (Salida) > 79 - Len (Ruta) Then
      Salida := Rigth (Salida, 79 - Len (Ruta));

   RutaLC := Ruta + Salida + ' ';
   RowCol (24, 1, 7, 0, RutaLC);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                     .AgregaAComandosDOS.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure AgregaAComandosDOS (CharNuevo : Char);
Begin

	IF (CharNuevo = #8) THEN
      BackSpace (ComandoDOS)
   else
	   ComandoDOS := ComandoDOS + CharNuevo;

   MuestraLineaComandos;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .ModDir.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ModDir (Actual : Integer);
Var
   Ruta      : String;
   DirNuevo  : String;
   Contador  : Byte;
   UpDir     : Boolean;
   RutaNueva : String;
   LargoR    : Byte;
   Posicion  : Byte;

Begin
   RutaNueva := '';
   DirViejo  := '';
   Posicion := 0;
   Contador := 0;
   DirNuevo := Ar^[Actual, PAct].N;
   Ruta     := Pa [PAct].Path;
   LargoR   := Length (Ruta);

   IF DirNuevo = '..' Then UpDir := TRUE else UpDir := FALSE;

   IF UpDir Then
      Begin
         For Contador := LargoR DownTo 2 do
            IF Ruta [Contador] = '\' Then
               Begin
   				   Posicion := Contador;
                  Contador := 2;
               End;

         RutaNueva := Left  (Ruta, Posicion - 1);
         DirViejo  := Rigth (Ruta, LargoR - Posicion);
      End
   else
      RutaNueva := Ruta + '\' + DirNuevo;

   Pa[Pact].Path := RutaNueva;
   ChDir (RutaNueva);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .CambiarDrive.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CambiarDrive (Panel : Byte);
Var
	Especial  : Boolean;
   Tec       : Char;
   Error     : Boolean;
   NError    : Word;
   UnidadA   : Char;
   VMens     : TPantalla;
   DirUnidad : String;

Begin
   Pagina  := 5;
   Error   := TRUE;
   NError  := 0;
   UnidadA := Pa[Pact].Path[1];

	Ventana (10, 27, 15, 53, 0, 3, 'Cambiar Unidad');

   RowCol (12, 29, 0, 3, '                 ┌───┐');
   RowCol (13, 29, 0, 3, 'Unidad de Disco: │   │');
   RowCol (14, 29, 0, 3, '                 └───┘');
   RowCol (13, 47, 14, 5, ' ' + UnidadA + ' ');

   Repeat
      Cursor (SI);
      GotoXY (48, 13);
      Repeat
		   Especial := DevTecla (Tec);
         Tec      := UpCase (Tec);
         IF Tec = #27 Then Begin; LimpiarVentana; Exit; End;
         IF Tec = #13 Then Tec := UnidadA;
      Until (not Especial) AND (Tec >= 'A') AND (Tec <= 'Z');
      Cursor (NO);

		RowCol (13, 47, 14, 5, ' ' + Tec + ' ');
      GetDir (Ord(Tec) - 64, DirUnidad);
      ChDir (DirUnidad);

      NError := IOResult;
      Error  := (NError <> 0);

      IF (NError = 152) or (NError = 161) Then Begin
	       	ChDir (Pa[Pact].Path);
            Mensaje ('La Unidad de disco ' + Tec + ' no esta preparada');
         End;
      IF NError = 15 Then Begin
	       	ChDir (Pa[Pact].Path);
            Mensaje ('La Unidad de disco ' + Tec + ' es inválida');
         End;
   Until not Error;

   IF Rigth (DirUnidad, 1) = '\' Then BackSpace (DirUnidad);
   LimpiarVentana;
	Pa[Pact].Path := DirUnidad;
	TodosListados (Pact, Pact, TRUE); LCom;
   DebeSalir := TRUE;
   SVars     := FALSE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .CambiarAtributos.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CambiarAtributos (Actual, Total : Integer);
Begin
   Pagina := 13;
   IF TotI [Pact] <> 0 Then
      CambiaAttrInsertados
   else
      CambiaAttr (Pa[PAct].Path + '\' + Ar^[Actual, PAct].N);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                    .CambiaAttrInsertados.                      ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CambiaAttrInsertados;
Var
   Contador : Integer;
   Especial : Boolean;
   Op       : ShortInt;
   Tec      : Char;
   Ant      : Word;
   F        : File;
   RO, ARC  : ShortInt;
   SY, HI   : ShortInt;
   Attr     : Word;
   Arch     : String;
   Ren, Col : Byte;

Label
   Llamada, Print;

Begin
   Attr := 0;
   RO := NADA;
   ARC := NADA;
   SY := NADA;
   HI := NADA;

   Op  := 1;
   Ventana (9, 25, 16, 55, 0, 3, 'Atributos ...');
   RowCol  (12, 28, 0, 3, '[ ]     [ ]   Sólo Lectura');
   RowCol  (13, 28, 0, 3, '[ ]     [ ]   Archivo');
   RowCol  (14, 28, 0, 3, '[ ]     [ ]   Sistema');
   RowCol  (15, 28, 0, 3, '[ ]     [ ]   Oculto');
   RowCOl  (11, 26, 0, 3, ' Poner   Quitar ');
   GOTO Print;

Repeat
   Llamada:
   Especial := DevTecla (Tec);

   IF not Especial Then
	   Case Tec Of
   	   #32: Begin
			       IF Op = 1 THEN
					    Begin
							 IF RO = SI THEN RO := NADA else IF RO = NADA THEN RO := SI;
   	         	    IF RO = NO THEN RO := SI;
	                End;
	             IF Op = 2 THEN
					    Begin
						    IF ARC = SI THEN ARC   := NADA ELSE IF ARC = NADA THEN ARC := SI;
		                IF ARC = NO THEN ARC   := SI;
	                End;
	             IF Op = 3 THEN
					    Begin
						    IF SY = SI THEN SY   := NADA ELSE IF SY = NADA THEN SY := SI;
		                IF SY = NO THEN SY   := SI;
	                End;
	             IF Op = 4 THEN
					    Begin
						    IF HI = SI THEN HI   := NADA ELSE IF HI = NADA THEN HI := SI;
		                IF HI = NO THEN HI   := SI;
   	             End;
			       IF Op = 5 THEN
					    Begin
						    IF RO = NO THEN RO   := NADA ELSE IF RO = NADA THEN RO := NO;
		                IF RO = SI THEN RO   := NO;
	                End;
	             IF Op = 6 THEN
					    Begin
						    IF ARC = NO THEN ARC   := NADA ELSE IF ARC = NADA THEN ARC := NO;
		                IF ARC = SI THEN ARC   := NO;
	                End;
	             IF Op = 7 THEN
					    Begin
						    IF SY = NO THEN SY   := NADA ELSE IF SY = NADA THEN SY := SI;
		                IF SY = SI THEN SY   := NO;
	                End;
	             IF Op = 8 THEN
					    Begin
						    IF HI = NO THEN HI   := NADA ELSE IF HI = NADA THEN HI := NO;
		                IF HI = SI THEN HI   := NO;
	                End;
	           End;
	      #27: Begin; LimpiarVentana; Exit; End;
   	   #13: Begin
                 FOR Contador := 1 TO Pa[Pact].Total DO
                    IF Ar^[Contador, PAct].I = TRUE Then
							  Begin
							     IF RO  = SI Then Ar^[Contador, PAct].A := Ar^[Contador, PAct].A OR ReadOnly;
                          IF ARC = SI Then Ar^[Contador, PAct].A := Ar^[Contador, PAct].A OR Archive;
							     IF SY  = SI Then Ar^[Contador, PAct].A := Ar^[Contador, PAct].A OR SysFile;
							     IF HI  = SI Then Ar^[Contador, PAct].A := Ar^[Contador, PAct].A OR Hidden;
                          Arch  := Pa[PAct].Path + '\' + Ar^[Contador, PAct].N;
                          Assign (F, Arch);
            	           SetFAttr(F, Attr);
                       End;
                 LimpiarVentana;
         	     Exit;
              End;
      End
   else
      Case Tec Of
	      #77: Op := Op + 4;
   	   #75: Op := Op - 4;
      	#80: Inc(Op);
	      #72: Dec(Op);
   	End;

   IF Op = 9 THEN Op := 1;
   IF Op = 0 THEN Op := 8;
   IF Op < 0 Then Op := Op + 8;
   If Op > 9 Then Op := Op - 8;
   GOTO Print;
Until Tec = #27;

Print:
   RowCol  (12, 28, 0, 3, '[ ]     [ ]');
   RowCol  (13, 28, 0, 3, '[ ]     [ ]');
   RowCol  (14, 28, 0, 3, '[ ]     [ ]');
   RowCol  (15, 28, 0, 3, '[ ]     [ ]');
   IF RO  = SI THEN RowCol (12, 29, 15, 3, '√');
	IF ARC = SI THEN RowCol (13, 29, 15, 3, '√');
   IF SY  = SI THEN RowCol (14, 29, 15, 3, '√');
   IF HI  = SI THEN RowCol (15, 29, 15, 3, '√');
   IF RO  = NO THEN RowCol (12, 37, 15, 3, '√');
   IF ARC = NO THEN RowCol (13, 37, 15, 3, '√');
   IF SY  = NO THEN RowCol (14, 37, 15, 3, '√');
	IF HI  = NO THEN RowCol (15, 37, 15, 3, '√');

   IF Op > 4 Then Ren := 11 + Op - 4 else Ren := 11 + Op;
   IF Op <= 4 Then Col := 28 else Col := 36;

   RowCol (Ren, Col, 11, 3, '[');
   RowCol (Ren, Col + 2, 11, 3, ']');
Goto Llamada;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .CambiaAttr.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CambiaAttr (Arch : String);
Var
   Especial : Boolean;
   Op       : Byte;
   Tec      : Char;
   Ant      : Word;
   F        : File;
   RO, AR   : ShortInt;
   SY, HI   : ShortInt;
   Attr     : Word;

Label
   Llamada, Print;

Begin
   IF EsDir (Arch) THen Exit;
   Attr := 0;

   { Toma los atributos del archivo, y lo almacena en Ant }
   { Inicializa los valores de RO, AR, SY, HI segun corresponda }

   Assign (F, Arch);
   GetFAttr (F, Ant);

   IF Ant AND ReadOnly <> 0 THEN RO := SI ELSE RO := NO;
   IF Ant AND Archive  <> 0 THEN AR := SI ELSE AR := NO;
   IF Ant AND SysFile  <> 0 THEN SY := SI ELSE SY := NO;
   IF Ant AND Hidden   <> 0 THEN HI := SI ELSE HI := NO;

   Op  := 1;
   Ventana (9, 30, 15, 50, 0, 3, 'Atributos ...');
   RowCol  (11, 33, 0, 3, '[ ] Sólo Lectura');
   RowCol  (12, 33, 0, 3, '[ ] Archivo');
   RowCol  (13, 33, 0, 3, '[ ] Sistema');
   RowCol  (14, 33, 0, 3, '[ ] Oculto');
   GOTO Print;

Repeat
   Llamada:
   Especial := DevTecla (Tec);

   Case Tec Of
      #32: Begin
		       IF Op = 1 THEN IF RO = SI THEN RO := NO ELSE RO := SI;
             IF Op = 2 THEN IF AR = SI THEN AR := NO ELSE AR := SI;
             IF Op = 3 THEN IF SY = SI THEN SY := NO ELSE SY := SI;
             IF Op = 4 THEN IF HI = SI THEN HI := NO ELSE HI := SI;
           End;
      #80: Inc(Op);
      #72: Dec(Op);
      #27: Begin
              LimpiarVentana;
              Exit;
            End;
      #13: Begin
              IF RO = SI THEN Attr := Attr OR ReadOnly;
              IF AR = SI THEN Attr := Attr OR Archive;
              IF SY = SI THEN Attr := Attr OR SysFile;
              IF HI = SI THEN Attr := Attr OR Hidden;
              SetFAttr(F, Attr);
              LimpiarVentana;
              Ordena (PAct);
              TodosListados (1, NumPaneles, FALSE);
              Exit;
            End;
   End;

   IF Op > 4 THEN Op := 1;
   IF Op < 1 THEN Op := 4;
   GOTO Print;

Until Tec = #27;

Print:
   RowCol  (11, 33, 0, 3, '[ ]');
   RowCol  (12, 33, 0, 3, '[ ]');
   RowCol  (13, 33, 0, 3, '[ ]');
   RowCol  (14, 33, 0, 3, '[ ]');
   IF RO = SI THEN Begin; RowCol (11, 34, 15, 3, '√'); End;
   IF AR = SI THEN Begin; RowCol (12, 34, 15, 3, '√'); End;
   IF SY = SI THEN Begin; RowCol (13, 34, 15, 3, '√'); End;
   IF HI = SI THEN Begin; RowCol (14, 34, 15, 3, '√'); End;

   RowCol (10 + Op, 33, 11, 3, '[');
   RowCol (10 + Op, 35, 11, 3, ']');
Goto Llamada;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Insertar.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Insertar (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Begin
   IF Ar^[Actual, PAct].N <> '..' Then
	   Begin
         Cambio := TRUE;
		   Invertir (Ar^[Actual, PAct].I);
         Ruta_Insert (Pact);
      End;
	IF Actual < Total Then Abajo (Actual, Total, Ren, MinR, MaxR, Pri, Ult);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .InsertTodos.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure InsertTodos (Pan : Byte; Modo : Boolean);
Var
   Contador : Integer;
   Total    : Integer;
Begin
   Total := Pa[Pan].Total;
   FOR Contador := 1 TO Total DO
       Ar^[Contador, Pan].I := Modo;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Invierte.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Invierte (Total : Integer);
Var
   ANum : Integer;

Begin
   Pa[Pact].Posi := 1;
   ANum := 0;
   Repeat
      ANum := ANum + 1;
      IF (Ar^[ANum, Pact].N <> '..') AND (Dir(Ar^[ANum, Pact].A) = FALSE) THEN
         IF Ar^[ANum, Pact].I = FALSE THEN Ar^[ANum, Pact].I := TRUE ELSE Ar^[ANum, Pact].I := FALSE;
   Until ANum = Total;

   Ruta_Insert (Pact);
   Cambio := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .HacerSeleccion.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure HacerSeleccion (Sel : String; Modo : Boolean; Total : Integer);
VAR
   DirInfo : SearchRec;
   F       : File;
   Num     : Integer;
   TempNum : Integer;
   At      : Word;
   Temp    : Array[1..MaxArchs] Of String[12];
   TN      : Integer;

Begin;
   At      := $37;
   Num     := 1;
   TempNum := 0;
   UCase(Sel);
   FindFirst (Pa[Pact].Path + '\' + Sel, At, DirInfo);

   IF DosError = 18 THEN
      Begin
         Lee (10, 30, 14, 50, Pant^);
         Box (10, 30, 14, 50, 7, 0);
         RowCol  (11, 33, 7, 0, 'No se Encuentra');
         Centrar (13, 40, 7, 0, Sel);
         Beep;
         Pause;
         Escribe (10, 30, 14, 50, Pant^);
         Exit;
      End;

   While DosError = 0 DO
      Begin
         IF (DirInfo.Name <> '..') AND (DirInfo.Name <> '.') THEN
            Begin
               Inc (TempNum);
               Temp [TempNum] := DirInfo.Name;
            End;
         FindNext (DirInfo);
      End;

   FOR Num := 1 TO Total DO
       Begin
          FOR TN := 1 TO TempNum DO
             Begin
                IF (Ar^[Num, Pact].N = Temp[TN]) AND (Dir(Ar^[Num, Pact].A) = FALSE) THEN
                    Begin; Ar^[Num, Pact].I := Modo; TN := TempNum; End;
             End;
       End;

   Ruta_Insert (Pact);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .Selecciona.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Selecciona (Total : Integer);
Var
   Dev  : ShortInt;
   Ant  : String;

Begin
   Pagina := 16;
   Ant    := Sel;
   Cursor (SI);
   Ventana (10, 30, 13, 49, 0, 3, '+Seleccionar');
   Intro ('','12070000071234', '++++-', Sel, Dev);
   Cursor(NO);

   IF Dev <> 0 THEN
      Begin; Sel := Ant; LimpiarVentana; Exit; End;

   NoEsp (Sel);
   HacerSeleccion (Sel, TRUE, Total);
   LimpiarVentana;
   Cambio := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .DeSelecciona.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure DeSelecciona (Total : Integer);
Var
   Dev  : ShortInt;
   Ant  : String;
Begin
   Pagina := 16;
   Ant    := Sel;
   Cursor (SI);
   Ventana (10, 30, 13, 49, 0, 3, '-Seleccionar');
   Intro ('','12070000071234', '++++-', Sel, Dev);

   Cursor(NO);
   IF Dev <> 0 THEN
      Begin; Sel := Ant; LimpiarVentana; Exit; End;

   NoEsp (Sel);
   HacerSeleccion (Sel, FALSE, Total);
   LimpiarVentana;
   Cambio := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .CambiarNumPaneles.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CambiarNumPaneles;
Var
   DifA     : Array [1..4] Of Byte;
	Dif      : Byte;
   NPI      : Integer;
	A        : Integer;
   Ant      : Byte;
	P        : Integer;
   AntPact  : Byte;
	U        : Integer;
   Filt     : String;
	T        : Integer;
	R        : Byte;
	MaxR     : Byte;
	MinR     : Byte;
	Especial : Boolean;
	Tec      : Char;

Begin
   Pagina    := 18;
   SVars     := FALSE;
   DebeSalir := TRUE;          { Que salga si no se toca ESCAPE }
   AntPact   := PAct;          { Panel anterior }
   Ant       := NumPaneles;    { Numero de paneles antes del cambio }
   Tec       := Chr (NumPaneles + 48);

   Ventana (10, 18, 15, 62, 0, 3, 'Cambiar Número de Paneles');
   RowCol (12, 21, 0, 3, '                             ┌───┐');
   RowCol (13, 21, 0, 3, 'Número de Paneles (Hasta 4): │   │');
   RowCol (14, 21, 0, 3, '                             └───┘');
   RowCol (13, 51, 14, 5, ' ' + Tec + ' ');
   Cursor (SI);

   Repeat
      GotoXY (52, 13);
      Especial := DevTecla (Tec);
      Tec      := UpCase (Tec);

      IF (Tec = #27) or (Tec = #13) Then
	   	Begin;
				LimpiarVentana;
				Exit;
			End;
   Until (not Especial) AND (Tec >= '1') AND (Tec <= '4');
   RowCol (13, 51, 14, 5, ' ' + Tec + ' ');
   Cursor (NO);

   NPI := Ord (Tec) - 48;

   { Dibuja el recuadro y se introducen los datos  }

   IF NPI = Ant THEN
		Begin
      	DebeSalir := FALSE;                 { DebeSalir = FALSE porque no }
	      LimpiarVentana;     { se hizo nada }
   	   LBuffer;                            { Limpiar el buffer de teclado }
      	Exit;
	   End;

   { Cargo el maximo de renglones a mostrar que tenian los paneles }
   { antes de hacer el cambio }

   For Cont := 1 TO NumPaneles DO
       DifA[Cont] := Pa[Cont].MaxRen - Pa[Cont].MinRen + 1;

   NumPaneles := NPI;               {  NPI contiene el nuevo valor  }

   { Si el Panel actual es > que el nuevo numero de paneles, lo }
   { actualiza a el ultimo panel }

	IF Pact > NumPaneles THEN Pact := NumPaneles;
   PanActPri := Pact;

   CargarDatos;          { Carga los datos estaticos de los paneles, }
                         { como MaxRen, MinRen, etc }

   LimpiarVentana;

   {▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒    MAYOR QUE ANTES    ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

   IF NPI > Ant Then          { El nuevo numero es > que el viejo }
      Begin
         { Carga los datos de cada panel nuevo que no estaba antes }

         For Cont := Ant + 1 TO NPI DO
			    Begin
                Inicializa (Cont);
                Pa[Cont] := Pa[Pact];
					 CopiarDatosAr (PAct, Cont);

                IF not Pa[Cont].Vacio Then
				    	Begin
							Pa[Cont].Primero := 1;
					 		Pa[Cont].Posi    := 1;
                  End;

				    CargarDatosV (Cont);
   				 CargarDatos;
                InsertTodos  (Cont, FALSE);
             End;

         For Cont := 1 TO Ant DO
            Begin
               Dif  := Pa[Cont].MaxRen - Pa[Cont].MinRen + 1;
               A    := Pa[Cont].Posi;
               P    := Pa[Cont].Primero;
               U    := Pa[Cont].Ultimo;
               R    := Pa[Cont].Ren;
               MaxR := Pa[Cont].MaxRen;
               MinR := Pa[Cont].MinRen;

               { Si se agrando, adapto solo ultimo }

               IF Dif > DifA[Cont] Then
	               Pa[Cont].Ultimo := P + Dif - 1;

               { Si se achico, me fijo si Ren es mayor MaxRen. Si es > }
               { lo achico al maximo de la ventana, y pongo en primero }
					{ a Actual - Dif + 1, y a ultimo en actual }
               { Si Ren es menor, ultimo se agranda sin tocar las otras }
               { variables }

               IF Dif < DifA[Cont] Then
                  Begin
                     IF R > MaxR Then
                        Begin
                           Pa[Cont].Ren     := MaxR;
                           Pa[Cont].Primero := A - Dif + 1;
                           Pa[Cont].Ultimo  := A;
                        End
                     else
                        Begin
								   Pa[Cont].Ultimo := P + Dif - 1;
                        End;
                  End;
            End;
      End;


   {▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒    MENOR QUE ANTES    ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

   IF NPI < Ant Then          { El nuevo numero es < que el viejo }
      Begin
         CopiarDatosAr (AntPact, PAct);     { Origen, Destino }
         DifA [Pact]  := DifA [AntPact];
         Pa[Pact]     := Pa[AntPact];

         CargarDatos;
         Pa[Pact].Ren := Pa[AntPact].Posi - Pa[AntPact].Primero + Pa[Pact].MinRen;

         For Cont := 1 TO NumPaneles DO
            Begin
               Dif  := Pa[Cont].MaxRen - Pa[Cont].MinRen + 1;
               A    := Pa[Cont].Posi;
               P    := Pa[Cont].Primero;
               U    := Pa[Cont].Ultimo;
               R    := Pa[Cont].Ren;
               MaxR := Pa[Cont].MaxRen;
               MinR := Pa[Cont].MinRen;

               { Si se agrando, adapto solo ultimo }

               IF Dif > DifA[Cont] Then
	               Pa[Cont].Ultimo := P + Dif - 1;

               { Si se achico, me fijo si Ren es mayor MaxRen. Si es > }
               { lo achico al maximo de la ventana, y pongo en primero }
					{ a Actual - Dif + 1, y a ultimo en actual }
               { Si Ren es menor, ultimo se agranda sin tocar las otras }
               { variables }

               IF Dif < DifA[Cont] Then
                  Begin
                     IF R > MaxR Then
                        Begin
                           Pa[Cont].Ren     := MaxR;
                           Pa[Cont].Primero := A - Dif + 1;
                           Pa[Cont].Ultimo  := A;
                        End
                     else
                        Begin
								   Pa[Cont].Ultimo := P + Dif - 1;
                        End;
                  End;
            End;
      End;

   CargaPaneles (1, NumPaneles);
   MuestraPaneles (1, NumPaneles);
   LCom; MuestraLineaComandos;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .CambiarFecha.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CambiarFecha;
Var
   F   : DateTime;
   Dev : ShortInt;
   Cad : String;

Begin
   Proc2 := NoHaceNada;
   GotoXy (21, 14); Tab (60);
   GotoXy (21, 15); Tab (60);

   GetDate (F.Year, F.Month, F.Day, F.Sec);
   GetTime (F.Hour, F.Min, F.Sec, F.Sec);

   Str (F.Year, Cad);
   Intro ('Año: ', '04000300071322', '--+---', Cad, Dev);
   IF (Dev <> 0) Then Exit;
   Val (Cad, F.Year, F.Year);

   Str (F.Month, Cad);
   Intro ('Mes: ', '02000300071422', '--+---', Cad, Dev);
   IF (Dev <> 0) Then Exit;
   Val (Cad, F.Month, F.Month);

   Str (F.Day, Cad);
   Intro ('Día: ', '02000300071522', '--+---', Cad, Dev);
   IF (Dev <> 0) Then Exit;
   Val (Cad, F.Day, F.Day);

   Str (F.Hour, Cad);
   Intro ('Hora: ', '02000300071342', '--+---', Cad, Dev);
   IF (Dev <> 0) Then Exit;
   Val (Cad, F.Hour, F.Hour);

   Str (F.Min, Cad);
   Intro ('Min : ', '02000300071442', '--+---', Cad, Dev);
   IF (Dev <> 0) Then Exit;
   Val (Cad, F.Min, F.Min);

   Str (F.Sec, Cad);
   Intro ('Sec : ', '02000300071542', '--+---', Cad, Dev);
   IF (Dev <> 0) Then Exit;
   Val (Cad, F.Sec, F.Sec);

   SetDate (F.Year, F.Month, F.Day);
   SetTime (F.Hour, F.Min, F.Sec, F.Sec);

   GotoXy (21, 13); Tab (60);
   GotoXy (21, 14); Tab (60);
   GotoXy (21, 15); Tab (60);
	Proc2 := MuestraHora;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .MuestraHora.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure MuestraHora;
Var
   Hora, Min, Segu, MSegu : Word;
   Anio, Mes, Dia, Dds    : Word;
   H, M, S                : String;
   A                      : String[4];
   Me, D                  : String[2];

Const
   Mxx : Array[1..12] Of String[9] = ('Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio', 'Julio', 'Agosto', 'Septiembre',
	                                   'Octubre', 'Noviembre', 'Diciembre');
   Dxx : Array[0..6] Of String[9] = ('Domingo', 'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado');

Begin
      GetDate(Anio, Mes, Dia,  Dds);
	   GetTime(Hora, Min, Segu, MSegu);
      Str(Hora, H); Str(Min, M);  Str(Segu, S);
      Str(Anio, A); Str(Mes, Me); Str(Dia, D);

      IF Length(H) = 1 THEN H := '0' + H;
      IF Length(M) = 1 THEN M := '0' + M;
      IF Length(S) = 1 THEN S := '0' + S;

      Color (0, 3);
      GotoXY (23, 11);
      Write(H, ':', M, ':', S);
      GotoXY (23, 10);
      Write(Dxx[Dds], ' ', D, ' de ', Mxx[Mes], ' de ', A);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Hora.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Hora;
Var
	Especial : Boolean;
   Tec      : Char;

Begin
   Pagina := 19;
   Proc2  := MuestraHora;
   Ventana (8,  20, 16, 61, 0, 3, 'Cambiar/Ver Fecha/Hora del Sistema');
   RowCol  (12, 20, 0, 3, '╟────────────────────────────────────────╢');

   Repeat
	   RowCol (14, 22, 0, 3, '[ESC]   = Regresar');
      RowCol (15, 22, 0, 3, '[ENTER] = Cambiar Fecha y Hora');

   	Especial := DevTecla (Tec);
      IF Tec = #13 Then CambiarFecha;
   Until (Tec = #27);


   Proc2 := NoHaceNada;
   LimpiarVentana;
   LBuffer;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .Ruta_Insert.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Ruta_Insert (Pan : Byte);
Var
   ForCont, ICont, Total               : Integer; { Cont. y total de archs }
   ITot                                : LongInt; { Tamanio total }
   Row, Fin, Medio, SCol               : Byte;    { Datos de posicion }
   AttrAr                              : Word;    { Atributos de el ar. }
   CadFiles, CadBytes, CadIns          : String;  { Cadenas a mostrar }

Begin
   Total   := Pa[Pan].Total;
   ITot    := 0; ICont   := 0;         { Inicializo porque se inc. despues }
   Row     := Pa[Pan].MaxRen + 2;      { Renglon para imprimir }
   AttrAr  := 37;                      { Atributos de archivo }
   Fin     := Pa[Pan].InsFin;          { Parametros para }
   SCol    := Pa[Pan].InsSCol;         { imprimir los datos }
   Medio   := Pa[Pan].InsCol;

   LRuta (Pan, 0, 0);       { Limpia el espacio para mostrar los datos }

   { Bucle For que calcula la cantidad de archivos insertados y la guarda }
   { en ICont, y calcula la suma de todos sus tamanio y la almacena en    }
   { ITot }

   FOR ForCont := 1 TO Total DO
      Begin
         IF Ar^[ForCont, PAn].I = TRUE THEN
            Begin; Inc (ICont); ITot := ITot  + Ar^[ForCont, PAn].T; End;
      End;

   { Pasa a String los valores contenidos en ITot e ICont }

   CadFiles := Tama(AttrAr, ICont); NoEsp (CadFiles);
   CadBytes := Tama(AttrAr, ITot ); NoEsp (CadBytes);
   CadBytes := CadBytes + ' bytes ';

   { Calcula si no entra en el espacio para mostrar datos, y si es asi }
   { reduce la suma de los tamanios de Bytes a KB }

   IF Len (CadFiles + CadBytes) > 19 Then
      Begin
         CadBytes := '';
         Str (ITot DIV 1024, CadBytes);
         CadBytes := Tama ($20, ITot DIV 1024); NoEsp (CadBytes);
			CadBytes := CadBytes + ' Kb ';
      End;

   CadIns   := CadBytes + 'en ' + CadFiles +  ' Archivos/Dirs';

   IF ICont = 0 THEN
	   RutaEnPanel (PAn, 1, 3)
   else
      Begin
         LRuta (Pact, 0, 0);
			Centrar (Row, Medio, 11, 0, CadIns);
      End;
   Tab (Fin);
   Cambio := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .CambiarOrden.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CambiarOrden;
Var
   Especial : Boolean;
   Op       : Byte;
   Tec      : Char;
   Ant      : Byte;

Label
   Llamada, Print;

Begin
   Pagina := 3;
   Ant    := Pa[Pact].Orden;
   Op     := Ant;
   Ventana (9, 30, 16, 50, 0, 3, 'Cambiar Orden');
   GOTO Print;

Repeat
   Llamada:
   Especial := DevTecla (Tec);

   Case Tec Of
      #80: Inc(Op);
      #72: Dec(Op);
      #27: Begin
              Pa[Pact].Orden := Ant;
              LimpiarVentana;
              Exit;
            End;
      #13: Begin
              Pa[Pact].Orden := Op;
              IniEnTD        := FALSE;
              IF Op <> Ant THEN Ordena(Pact);
              LimpiarVentana;
              Exit;
            End;
   End;

   IF Op > 5 THEN Op := 1;
   IF Op < 1 THEN Op := 5;
   GOTO Print;

Until Tec = #27;

Print:
   RowCol (11, 33, 0, 3, '[ ] Nombre');
   RowCol (12, 33, 0, 3, '[ ] Extensión');
   RowCol (13, 33, 0, 3, '[ ] Tamaño');
   RowCol (14, 33, 0, 3, '[ ] Fecha');
   RowCol (15, 33, 0, 3, '[ ] Desordenado');
   RowCol (10 + Op, 34, 11, 3, '■');
Goto Llamada;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .CambiarRuta.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CambiarRuta;
Var
   PathN   : String;          { Ruta nueva }
   Ant     : String;          { Path Anterior }
   Dev     : ShortInt;        { Devolucion del intro }
   Error   : Boolean;
   NError  : Word;

Begin
   PathN := Pa[Pact].Path;
   Ant   := PathN;

   Ventana (11, 5, 14, 75, 0, 3, 'Cambiar la Ruta del Panel');
   RowCol (13, 7, 3, 0, '▌');
   Pagina := 2;
   IntroPath  ('', '65000707001308', '++++-+', PathN, Dev);
   UCase (PathN);

   IF (Dev <> 0) OR (PathN = Ant) Then
         Begin
			   LimpiarVentana;
            Exit;
         End;

   IF EnUnidad (PathN) Then ChDir (PathN + '\') else ChDir (PathN);

   NError := IOResult;
   Error  := NError <> 0;

   IF Error Then
   	Begin
      	Mensaje ('La ruta indicada no existe');
		   LimpiarVentana;
         Exit;
      End;

   IF Rigth (PathN, 1) = '\' Then BackSpace (PathN);

   DebeSalir     := TRUE;
   SVars         := FALSE;
   Pa[Pact].Path := PathN;

   LimpiarVentana;
   TodosListados (PAct, PAct, TRUE); LCom;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .GuardaEnVector.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure GuardaEnVector (Archivo : PathStr);
Var
	F        : File;
   Tamanio  : LongInt;
   FH       : LongInt;
   Fecha    : String[10];
   Hora     : String[5];
   Ruta     : String;
   Nombre   : String;
   Ext, Nom : String;

Begin
   IF ArchsEnc^ > 250 Then
		Begin
      	Mensaje ('Memoria agotada!, ingrese un patrón más específico.');
      	Terminar := TRUE;
         Exit;
		End;
   Assign (F, Archivo);

   SalvaAttr (Archivo);
   Reset (F);

   Inc (ArchsEnc^);
   ArVec^[ArchsEnc^].Dat := '                                                            ';

   DivideRutaNombre (Archivo, Ruta, Nombre);
   IF Length (Ruta) = 2 Then Ruta := Ruta + '\';

   ArVec^[ArchsEnc^].Ruta := Ruta;
   ArVec^[ArchsEnc^].Nomb := Nombre;

   Ext    := Copy (Nombre, Pos ('.', Nombre) + 1, 3);
   Nombre := Copy (Nombre, 1, Pos ('.', Nombre) - 1);

   GetFTime (F, FH);
   Tamanio := GetTamanio (Archivo);
   Fecha := FormatoFecha(FH);

   Insert (Nombre, ArVec^[ArchsEnc^].Dat, 1);
   Insert (Ext,    ArVec^[ArchsEnc^].Dat, 10);
   Insert (Fecha,  ArVec^[ArchsEnc^].Dat, 35);
   Insert (Tama (0, Tamanio), ArVec^[ArchsEnc^].Dat, 45);

   Close (F);
   RecuperaAttr (Archivo);
   GotoXY (64, 16); Color (14, 3); Write (ArchsEnc^);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                     .MuestraEnPantalla.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure MuestraEnPantalla (P, U, A : Integer);
Var
 	R : Byte;

Begin
   R := Vent^[VentCont].U + 3;
	For COntador := P TO U do
      Begin
			If Contador = A THen
				Begin
					Color (0, 7);
		         GotoXY (Vent^[VentCont].L + 4, R); Write (' ', LCase(ArVec^[Contador].Dat)); Write (' ');
            End
			else
				Begin
					Color (0, 3);
		         GotoXY (VenT^[VentCont].L + 4, R); Write (' ', LCase(ArVec^[Contador].Dat), ' ');
            End;
         Inc (R);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .MuestraArchivos.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure MuestraArchivos;
Var
	A, P, U, T    : Integer;
	MaxR, MinR, R : Integer;
   Tec           : Char;
   Especial      : Boolean;
   Nombre        : String;

Begin
   IF ArchsEnc^ = 0 Then
   	Begin
      	RowCol (11, 27, 11, 3, 'No se encontraron archivos');
         Beep; Pause;
         LimpiarVentana;
      	Exit;
      End;

	A    := 1;
   R    := Vent^[VentCont].U + 3;
   MinR := Vent^[VentCont].U + 3;
   MaxR := Vent^[VentCont].D - 6;
   T    := ArchsEnc^;
   P    := 1;
   U    := MaxR - MinR + 1;
   IF U > T Then U := T;

   Repeat
      MuestraEnPantalla (P, U, A);
      Barra (A, T, 0);
	   RowCol (16, 10, 0, 3, '║ ' + ArVec^[A].Ruta); Tab (55);

   	Especial := DevTecla (Tec);

      IF Especial Then
      	Case Tec Of
	         #80: Abajo  (A, T, R, MinR, MaxR, P, U);
	         #72: Arriba (A, T, R, MinR, MaxR, P, U);
	         #71: Home   (A, T, R, MinR, MaxR, P, U);
	         #79: TecEnd (A, T, R, MinR, MaxR, P, U);
	         #73: PgUp   (A, T, R, MinR, MaxR, P, U);
	         #81: PgDn   (A, T, R, MinR, MaxR, P, U);
         End
      else
      	Case Tec Of
            #13: Begin
						  LimpiarVentana;
                    Pa[Pact].Path := ArVec^[A].Ruta;
		         	  RutaEnPanel (Pact, 1, 3);
      		   	  TodosListados (PAct, PAct, TRUE); LCom;
                    Nombre := ArVec^[A].Nomb;
         			  PosiDir (VerOldPosi (Nombre, Pact));
                    MuestraLineaComandos;
                    Exit;
            	  End;
         End;

   Until Tec = #27;
   LimpiarVentana;
End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .MuestraDir.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure MuestraDir (Path : PathStr);
Begin
	IF Port[$60] = 1 Then Terminar := TRUE;
	RowCol (16, 10, 0, 3, '║ ' + GetRuta (Path, 35)); Tab (55);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .BuscarArchivos.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure BuscarArchivos;
Var
   Busca    : String;         { Patron a buscar }
   Dev      : ShortInt;       { Devolucion del Intro }
   At       : Word;           { Atributos a buscar (archivos) }

Begin
   New (ArVec);
   New (ArchsEnc);
   Pagina    := 14;
   ArchsEnc^ := 0;
   Busca     := '';
   At        := $20 OR $04 OR $10 OR $01 OR $02;

   Ventana (5, 10, 19, 70, 0, 3, 'Buscar Archivo(s)');
   RowCol (15, 10, 0,  3, '╟───────────────────────────────────────────────────────────╢');
   RowCol (16, 12, 15, 3, ' Ingrese el patrón de los archivos a buscar');
   RowCol (17, 10, 0,  3, '╟───────────────────────────────────────────────────────────╢');
   Intro ('', '57070700071812', '++++-+', Busca, Dev);

   Case Dev Of
   	27, 9, 72, 80:
   		Begin
		   	LimpiarVentana;
			   Dispose (ArchsEnc);
			   Dispose (ArVec);
      	   Exit;
	      End;
   End;

   IF Busca <> '' Then
   	Begin
		   RowCol (16, 10, 0, 3, '║ Buscando archivos ...                      ');
		   RowCol (15, 55, 0, 3, '┬');
		   RowCol (16, 55, 0, 3, '│ Total: 0');
		   RowCol (17, 55, 0, 3, '┴');
		   ProcArc := GuardaEnVector;
         SalDir  := MuestraDir;
		   Analizar (Copy (Pa[Pact].Path, 1, 3), Busca, At);

         IF not Terminar Then
				MuestraArchivos
			else
				LimpiarVentana;

		   Dispose (ArchsEnc);
		   Dispose (ArVec);
         LBuffer;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Filtrar.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Filtrar;
Var
   Especial : Boolean;
   Op       : Byte;
   Tec      : Char;
   Ant      : Byte;
   Dev      : ShortInt;
   SB       : Boolean;             { Sube o baja ? }

Begin
   SB := FALSE;
	Ventana (7, 20, 16, 61, 0, 3, ' Filtrar . . .');
   RowCol (15, 22, 0, 3, '▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒');
   RowCol (9,  22, 0, 3, '[ ] Todos los archivos');
   RowCol (10, 22, 0, 3, '[ ] Ejecutables (Exe, Com, Bat)');
   RowCol (11, 22, 0, 3, '[ ] Gráficos (Gif, Pcx, Jpg, Bmp, Pic)');
   RowCol (12, 22, 0, 3, '[ ] Texto (Doc, Txt)');
   RowCol (13, 22, 0, 3, '[ ] Sonido (Wav, Voc, Mod, Mid, Snd)');
   RowCol (14, 22, 0, 3, '[ ] Personalizado');

   Op     := Pa[Pact].Filter;
   Ant    := Op;
   Pagina := 4;

	Repeat
	   RowCol (9,  22, 0, 3, '[ ]'); RowCol (10, 22, 0, 3, '[ ]');
	   RowCol (11, 22, 0, 3, '[ ]'); RowCol (12, 22, 0, 3, '[ ]');
		RowCol (13, 22, 0, 3, '[ ]'); RowCol (14, 22, 0, 3, '[ ]');
	   RowCol (8 + Op, 23, 11, 3, '■');

	   IF Op < 6 Then
			Begin
				RowCol (15, 22, 0, 7, Filtro[Op].FStr[0]);
				Color (7, 0); Write (St (37 - Length (Filtro[Op].FStr[0]) + 1, '▒'));
	   	End
	   else
			Begin
				Intro ('', '37000000071522', '++++-+', AFiltrar, Dev);
         	Case Dev Of
	            80: Begin; SB := TRUE; Tec := ' '; Inc (Op); End;
	            72: Begin; SB := TRUE; Tec := ' '; Dec (Op); End;
	            27: Begin
			             Pa[Pact].Filter := Ant;
	      		       LimpiarVentana;
	            		 Exit;
	            	 End;
	             0: Begin
	                   LimpiarVentana;
	                   IF AFiltrar = '' Then Exit;
	                   SVars     := FALSE;
	                   DebeSalir := TRUE;
	                   Filtrando [Pact] := SI;
							 Filtro [Usuario].Fstr[1] := AFiltrar;
	                   Pa[Pact].Filter          := Usuario;
                      TodosListados (Pact, Pact, TRUE);
	      		       Exit;
	            	 End;
	         End;
	      End;

   	IF not SB Then Especial := DevTecla (Tec);
      SB := FALSE;

	   Case Tec Of
	      #80: Inc(Op);
	      #72: Dec(Op);
	      #27: Begin
	              Pa[Pact].Filter := Ant;
	              LimpiarVentana;
	              Exit;
	            End;
	      #13: Begin
	              SVars     := FALSE;
	              DebeSalir := TRUE;
	              Filtrando [Pact] := SI;
	              Pa[Pact].Filter  := Op;
	              IF Op = 1 Then Filtrando [Pact] := NO;
	              LimpiarVentana;
	              TodosListados (Pact, Pact, TRUE);
	              Exit;
	            End;
	   End;

	   IF Op > 6 THEN Op := 1;
   	IF Op < 1 THEN Op := 6;

	Until Tec = #27;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .SaleBorrar.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SaleBorrar (Modo : ShortInt; Borrados : Integer);
Var
   Dif : Byte;
Begin
   PanActPri := Pact;

   ClrFs; LCom;
   MuestraLineaComandos;
   RowCol (23, 1, 7, 0, '╚');
   RowCol (23, 80, 7, 0, '╝');
   If NumPaneles = 1 Then
      Begin; GotoXY (60, 23); Write ('╝'); Tab (81); End;

   IF Modo = SI THEN
	   Begin
		   For Cont := 1 TO NumPaneles DO
            Begin
	         	IF not (Existe (Pa[Cont].Path)) and not (EnUnidad (Pa[Cont].Path)) Then
   	           	Pa[Cont].Path := Pa[Pact].Path;
	   			InsertTodos (Cont, FALSE);
            End;

         { Establezo el total de archivos que se pueden mostrar en }
         { el panel actual a la vez }

         Dif := (Pa[Pact].MaxRen - Pa[Pact].MinRen + 1);

         { Arriba desinserto todos los archivos, sin actualizar el }
         { Total, ya que podria quedar uno insertado }

         { Si esta en la ultima ventana y no es el ultimo, posi = posi }
         { - borrados }

         IF ((Pa[Pact].Ultimo = Pa[Pact].Total) and (Pa[Pact].Primero <> 1)) and
           ((Pa[Pact].Posi <> Pa[Pact].Total)) Then
           Begin
			  	  Pa[Pact].Posi := Pa[Pact].Posi - Borrados;
           End;

         { Abajo, Total de archivo = total de archivos - la }
         { cantidad de archivos borrados }

         Pa[Pact].Total := Pa[Pact].Total - Borrados;

         { 1 - Si el ultimo en imprimir es > que el total nuevo de archivos }
         { lo actualizo al total }
         { Actualizo primero a ultimo - dif + 1, o sea, que primero va a }
         { quedar justo para que ultimo quede en el ultimo lugar }
         { 3 - Si hay menos archivos o = de los que se pueden imprimir en }
         { en el panel, pongo a primero en 1 }
         { 4 - Despues si la posicion de archivo actual es > que el total }
         { de los mismos, pongo a la posicion en el total actualizado }
         { y a el renglon en que se imprime en donde se imprime el ul_ }
         { timo archivo }

  { 1 }  IF Pa[Pact].Ultimo > Pa[Pact].Total THEN Pa[Pact].Ultimo := Pa[Pact].Total;
  { 2 }  Pa[Pact].Primero := Pa[Pact].Ultimo - Dif + 1;
  { 3 }  IF Pa[Pact].Ultimo < Dif Then Pa[Pact].Primero := 1;
  { 4 }  IF Pa[Pact].Posi   > Pa[Pact].Total THEN
			   Begin
				   Pa[Pact].Posi := Pa[Pact].Total;
			      Pa[Pact].Ren  := Pa[Pact].MinRen + Pa[Pact].Ultimo - Pa[Pact].Primero;
            End;

         IniEnTD := FALSE;
         TodosListados (1, NumPaneles, TRUE);  { Hace el listado de todos }
      	ActualizaIns;

         Ruta_Insert (Pact);             { los paneles, ya que pue_ }
      End;                               { de ser que haya otro pa_ }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .MensajeBorrar.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure MensajeBorrar (Numero : Byte);
Begin
   RowCol (24, 2, 7, 0, St(78, ' '));

   Case Numero Of
      1: RowCol (24, 2, 7, 0, ' ERROR: No se puede borrar archivo.');
      2: RowCol (24, 2, 7, 0, ' ERROR: Disco protegido contra escritura. ');
   End;

   RowCol (24, 2, 14, 0, ' ERROR');
   Beep;
   Pause;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Info.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Info (Archivo : String; Borrados, Total : Integer);
Var
   Borrad : String;
Begin
   Str (Borrados, Borrad);
   RowCol (24, 6, 14, 0, '/'); Color (7, 0);
   GotoXY (7, 24); Write (Total);
   GotoXY (6 - Len (Borrad), 24); Write (Borrad);
   GotoXY (11, 24); Write ('Borrando el archivo ', Archivo, ' ...              ');
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .PantallaBorrar.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PantallaBorrar;
Begin
   RowCol (25, 1, 7, 0, St(79, '═'));
   Print  (79, 24, '╝', 7);
   RowCol (25, 1, 7, 0, '╚');
   RowCol (23, 1, 7, 0, '╠');
   RowCol (23, 80, 7, 0, '╣');
   RowCol (24, 1, 7, 0, '║');
   RowCol (24, 80, 7, 0, '║');
   GotoXY (2, 24); Tab(79);
   If NumPaneles = 1 Then
      Begin; GotoXY (60, 23); Write ('╩═══════════════════╗'); End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .BorrarFile.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure BorrarFile (Archivo : String; Total : Integer);
Var
   FileIns  : ShortInt;
   Opcion   : Byte;
   Hacer    : ShortInt;
   Borrados : Integer;
   InsCont  : Integer;
   Nombre   : String;

Begin
   Pagina := 12;

   IF (Archivo = '..') AND (Total = 0) Then Exit;

   IF Total = 0 THEN
		Begin
			Total := 1;
			FIleIns := NO;
    	End
	 else
	 	FileIns := SI;

   PantallaBorrar;
   SalvaIns;

   IF FileIns = NO THEN
      Begin
         Borrados := 1;
         GotoXY (3, 24); Write ('El archivo/dir ');
         Color (14, 0);  Write (Archivo);
         Color (7,  0);  Write (' será borrado. Proceder ?');
         Nombre  := Archivo;
         Archivo := Pa[Pact].Path + '\' + Archivo;
         Opcion  := MiniMenu (24, 60, '[ SI ]     ', '[ NO ]', '', '');

         IF Opcion = 1 THEN Hacer := SI ELSE Hacer := NO;
         IF Hacer = NO Then
         	Begin
            	SaleBorrar (NO, 0);
               Exit;
         	End;

		   RowCol (24, 2, 7, 0, St(78, ' '));
      	Info (Nombre, Borrados, Total);
		   MiErase (Archivo);

         IF Error THen
   		 	Begin
	   		   SaleBorrar (NO, 0);
				   Exit;
          	End;
      End
   ELSE
      Begin
         Borrados := 0;
         Color (14, 0);
         GotoXY (3, 24); Write (Total); Color (7, 0);
         Write (' archivos/dirs serán borrados. Proceder ?');
         Opcion := MiniMenu (24, 60, '[ SI ]     ', '[ NO ]', '', '');
         RowCol (24, 2, 7, 0, St(78, ' '));

         IF Opcion = 1 THEN Hacer := SI ELSE Hacer := NO;

         IF Hacer = SI THEN
            FOR InsCont := 1 TO TotI[Pact] DO
                Begin
					    Inc (Borrados);
				   	 Archivo := Pa[Pact].Path + '\' + InsVec [InsCont, Pact];
                   MiErase (Archivo);

                   IF Error THen
						 	 Begin
							   SaleBorrar (NO, 0);
								Exit;
                   	 End;

                   InsVec [InsCont, Pact] := '';
                   Info (InsVec [InsCont, Pact], Borrados, Total);
                End;
      End;

   SaleBorrar  (Hacer, Borrados);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .SobreEscribe.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function SobreEscribe (Arch : String) : Byte;
Var
   Opcion : Byte;
Begin
   RowCol (24, 2, 7, 0, St(78, ' '));
   GotoXY (3, 24); Write ('El archivo ');
   Color (14, 0);  Write (Arch, ' ');
   Color (7, 0);   Write ('ya existe. Sobre∙escribir ?');
   Opcion := MiniMenu (24, 56, '[ SI ] ', '[ NO ] ', '[ TODOS ]', '');
   SobreEscribe := Opcion;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Cancelar.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Cancelar (TotInsertados : Integer; Var Copiados : Integer; ArCopiado : Vector; PanAC : Byte) : Byte;
Var
   Opcion   : Byte;
   F        : File;
   Cont     : Integer;
   Archivo  : PathStr;

Begin
   Cancelar := 1;
   Cont     := 1;
   IF TotInsertados <> 1 Then
	   Begin
         Color  (14, 0);
         GotoXY (3, 24); Write (Copiados - 1);  {Porq' todavia no se copio }
         Color  (7,  0); Write (' de ');
         Color  (14, 0); Write (TotInsertados);
         Color  (7,  0); Write (' archivos fueron copiados.'); Tab (78);

	   	Opcion := MiniMenu (24, 54, '[ Cancelar ]   ', '[ Seguir ]', '', '');
         GotoXY (3, 24); Tab (78);
		   Cancelar := Opcion;
      End;

   LBuffer;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .MensajeCopiar.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure MensajeCopiar (Numero : Byte);
Begin
   RowCol (24, 2, 7, 0, St(78, ' '));

   Case Numero Of
      1: RowCol (24, 2, 7, 0,
         ' ERROR: No se puede copiar un archivo sobre si mismo. ');
      2: RowCol (24, 2, 7, 0,
         ' ERROR: Un problema ocurrió con el archivo ORIGEN. ');
      3: RowCol (24, 2, 7, 0,
         ' ERROR: No se puede crear el archivo. ');
      4: RowCol (24, 2, 7, 0,
         ' ERROR: No se pueden copiar muchos archivos en uno. ');
      5: RowCol (24, 2, 7, 0,
		   ' ERROR: Disco protegido contra escritura. ');
   End;

   RowCol (24, 2, 14, 0, ' ERROR');
   Beep;
   Pause;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .CadenaCopiar.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function CadenaCopiar (PathCopiar, Archivo : String) : String;
Begin
   IF (Length(PathCopiar) = 2) AND (Rigth(PathCopiar, 1) = ':') THEN
      Begin
		   CadenaCopiar := PathCopiar + '\' + Archivo;
         Exit;
      End;

	IF EsDir (PathCopiar) THEN
      Begin
		   CadenaCopiar := PathCopiar + '\' + Archivo;
         Exit;
      End;

   IF Rigth (PathCopiar, 1) = '\' THEN
		   CadenaCopiar := PathCopiar + Archivo;

   IF Existe (PathCopiar) = FALSE THEN
      CadenaCopiar := PathCopiar;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .PantallaCopiar.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PantallaCopiar;
Begin
   RowCol (25, 1, 7, 0, St(79, '═'));
   Print  (79, 24, '╝', 7);
   RowCol (25, 1, 7, 0, '╚');
   RowCol (23, 1, 7, 0, '╠');
   RowCol (23, 80, 7, 0, '╣');
   RowCol (24, 1, 7, 0, '║');
   RowCol (24, 80, 7, 0, '║');
   GotoXY (2, 24); Tab(79);
   RowCol (24, 68, 14, 0, '[   ] [   ]');
   RowCol (24, 69,  7, 0, 'TAB');
   RowCol (24, 75,  7, 0, 'ESC');
   If NumPaneles = 1 Then
      Begin; GotoXY (60, 23); Write ('╩═══════════════════╗'); End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .DosEnUno.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function DosEnUno (Archivo : String) : Boolean;
Begin
   DosEnUno := FALSE;

   IF EnUnidad (Archivo) THen Exit;
   IF not (EsDir(Archivo)) and (Rigth(Archivo, 1) <> '\') Then DosEnUno := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .CadenaMover.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function CadenaMover (PathMover, Archivo : String) : String;
Begin
   IF (Length(PathMover) = 2) AND (Rigth(PathMover, 1) = ':') THEN
      Begin
		   CadenaMover := PathMover + '\' + Archivo;
         Exit;
      End;

	IF EsDir (PathMover) THEN
      Begin
		   CadenaMover := PathMover + '\' + Archivo;
         Exit;
      End;

   IF Rigth (PathMover, 1) = '\' THEN
		   CadenaMover := PathMover + Archivo;

   IF Existe (PathMover) = FALSE THEN
      CadenaMover := PathMover;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .MensajeMover.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure MensajeMover (Numero : Byte);
Begin
   RowCol (24, 2, 7, 0, St(78, ' '));

   Case Numero Of
      1: RowCol (24, 2, 7, 0,
         ' ERROR: No se puede mover un archivo sobre si mismo. ');
      2: RowCol (24, 2, 7, 0,
         ' ERROR: Un problema ocurrió con el archivo ORIGEN. ');
      3: RowCol (24, 2, 7, 0,
         ' ERROR: No se puede crear el archivo. ');
      4: RowCol (24, 2, 7, 0,
         ' ERROR: No se pueden mover muchos archivos en uno. ');
   End;

   RowCol (24, 2, 14, 0, ' ERROR');
   Beep;
   Pause;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .MoverEnDir.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure MoverEnDir (Archivo : PathStr);
Begin
   Arch := TomaNombre (Archivo);
   D    := CadenaCopiar (Ruta, Arch);
   Mueve (Archivo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Mueve.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Mueve (O : String);

{ Devuelve un codigo y imprime (si es necesario) un mensaje }
{ Puede ser: }
{ 0 -- Todo bien, el archivo se movio sin problemas }
{ 1 -- Se intenta mover un archivo sobre si mismo, imprime el }
{      mensaje numero 1, y sale del procedimiento }
{ 2 -- Se pregunto sobre SobreEscribir y se contesto que NO a }
{      ese archivo solo, no hace nada, y la variable SE queda }
{      igual en 0 }
{ 3 -- Se contesto TODOS en SobreEscribir, no se muestra ningun }
{      mensaje, pero se pone la variable SE a 3, para saber que }
{      todos los archivos se SobreEscribiran si confirmacion, en }
{      esa movida solamente }

Var
   Origen : File;
   Attr   : Word;

Begin
   InfoMueve (Copiados, TotI[Pact]);
   Assign (Origen, O);

   GetFAttr (Origen, Attr);

   IF Dir (Attr) Then
   	Begin
      	ProcArc   := MoverEnDir;
         EntDir    := EntraDir;
         RutaPos   := Length (O);
         Analizar (O, '*.*', ArchAttr);
         Exit;
      End;

   IF O = D Then
	   Begin
		   Copiando := 1;
         MensajeMover(1); Exit;
      End;

   IF (Existe(D)) AND (SE <> 3) Then
      Begin
		   SE := SobreEscribe (D);
         IF SE = 0 Then SE := 2;
         Case SE Of
            2: Begin; Copiando := 2; Exit; End;
            3: SE := 3;
         End;
      End;

   Rename (Origen, D);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .SaleMover.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SaleMover (Modo : Boolean; PanAM : Byte);
Var
   Contador : Byte;
	Dif      : Byte;
Begin
  	RutaEnPanel (PanAM, 1, 3);

   IF Modo = TRUE THEN
	   Begin
         { Establezo el total de archivos que se pueden mostrar en }
         { el panel actual a la vez }

         Dif := (Pa[Pact].MaxRen - Pa[Pact].MinRen + 1);

         { Arriba desinserto todos los archivos, sin actualizar el }
         { Total, ya que podria quedar uno insertado }

         { Si esta en la ultima ventana y no es el ultimo, posi = posi }
         { - borrados }

         IF ((Pa[Pact].Ultimo = Pa[Pact].Total) and (Pa[Pact].Primero <> 1)) and
           ((Pa[Pact].Posi <> Pa[Pact].Total)) Then
           Begin
			  	  Pa[Pact].Posi := Pa[Pact].Posi - Copiados;
           End;

         { Abajo, Total de archivo = total de archivos - la }
         { cantidad de archivos borrados }

         Pa[Pact].Total := Pa[Pact].Total - Copiados;

         { 1 - Si el ultimo en imprimir es > que el total nuevo de archivos }
         { lo actualizo al total }
         { Actualizo primero a ultimo - dif + 1, o sea, que primero va a }
         { quedar justo para que ultimo quede en el ultimo lugar }
         { 3 - Si hay menos archivos o = de los que se pueden imprimir en }
         { en el panel, pongo a primero en 1 }
         { 4 - Despues si la posicion de archivo actual es > que el total }
         { de los mismos, pongo a la posicion en el total actualizado }
         { y a el renglon en que se imprime en donde se imprime el ul_ }
         { timo archivo }

  { 1 }  IF Pa[Pact].Ultimo > Pa[Pact].Total THEN Pa[Pact].Ultimo := Pa[Pact].Total;
  { 2 }  Pa[Pact].Primero := Pa[Pact].Ultimo - Dif + 1;
  { 3 }  IF Pa[Pact].Ultimo < Dif Then Pa[Pact].Primero := 1;
  { 4 }  IF Pa[Pact].Posi   > Pa[Pact].Total THEN
			   Begin
				   Pa[Pact].Posi := Pa[Pact].Total;
			      Pa[Pact].Ren  := Pa[Pact].MinRen + Pa[Pact].Ultimo - Pa[Pact].Primero;
            End;

         DebeSalir := TRUE;
         IniEnTD   := FALSE;
		   TodosListados (1, NumPaneles, TRUE);
		   ActualizaIns;
         Ruta_Insert (Pact);
      End;

   ClrFs; LCom;
   LCom; MuestraLineaComandos;
   RowCol (23, 1,  7, 0, '╚');
   RowCol (23, 80, 7, 0, '╝');
   If NumPaneles = 1 Then
      Begin; GotoXY (60, 23); Write ('╝'); Tab (81); End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .InfoMueve.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure InfoMueve (Movidos, Total : Integer);
Var
   Movid : String;
Begin
	GotoXY (2, 24); Tab(79);
   Str (Movidos, Movid);
   RowCol (24, 6, 14, 0, '/'); Color (7, 0);
   GotoXY (7, 24); Write (Total);
   GotoXY (6 - Len (Movid), 24); Write (Movid);
   GotoXY (11, 24); Write ('Renombrando archivos, un momentito por favor ...');
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Mover.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Mover (Archivo : String; TotInsertados : Integer);
Var
   Dev        : Shortint;   { Devolucion de IntroPath }
   YaMovio    : Boolean;    { Si se debe actualizar al salir }
   LeeDir     : Integer;    { Contador de el directorio origen }
   InsCont    : Integer;

Begin
   TotI[Pact] := TotInsertados;
   SE         := 0;     { Pone SobreEscribir a 0 para una nueva copia }
   InsCont    := 0;
   Pagina     := 8;

   SalvaIns;

   { Si esta posesionado en .. y no hay archivos insertados }
   IF (Archivo = '..') AND (TotInsertados = 0) THEN Exit;
   IF Pact <> 4 THEN PanAC := 4; IF Pact <> 3 THEN PanAC := 3;
   IF Pact <> 2 THEN PanAC := 2; IF Pact <> 1 THEN PanAC := 1;

   IF NumPaneles = 1 Then PanAC := 1;
   YaMovio  := FALSE;
   Copiados := 0;

   IF NumPaneles > 1 THEN
      RutaAC := Pa[PanAC].Path            { Si hay mas de un panel }
   else
      RutaAC := Left(Pa[Pact].Path, 3);   { Si hay un solo panel, la ruta }
                                        { sugerida es la unidad }

   RutaEnPanel (PanAC, 14, 7);           { Imprime en el panel la ruta }

   PantallaCopiar;                      { Dibuja el entorno de Copiar }

   { Bucle para seleccionar el panel y/o la ruta en donde se copiara }

   Repeat
      IntroPath ('Mover a: ', '55070000072403', '++++-+', RutaAC, Dev);

      IF Dev = 9 THEN                      { Si apreto TAB }
         Begin
            RutaEnPanel (PanAC, 1, 3);

            { Actualiza en Numero de panel, tomando las desiciones }
				{ de que no se copie en el mismo panel }

            RotacionPanel (PanAC);
            IF (TotInsertados > 0) AND (PanAC = Pact) THEN RotacionPanel (PanAC);

            RutaAC := Pa[PanAC].Path;

            RutaEnPanel (PanAC, 14, 7);
         End;
   Until (Dev = 0) OR (Dev = 27);

   { Si pulso ESCAPE sale de la copia sin actualizar nada }

   IF Dev = 27 THEN Begin; SaleCopia (FALSE, PanAC); Exit; End;
   IF Rigth (RutaAC, 1) = '\' Then BackSpace (RutaAC);
   InsCont := 0;
   Dev     := 0;

   { Bucle principal de copia }

   If TotInsertados = 0 Then
      Begin
         Copiados  := 1;
         O         := Pa[Pact].Path + '\' + Archivo;
         D         := CadenaCopiar (RutaAC, Archivo);
         RutaVieja := D;
         Arch      := Archivo;
         Mueve (O);
         IF Copiando = 0 Then YaMovio := TRUE;
      end
   else
      Begin
         IF DosEnUno (RutaAC) Then
			   Begin
				   MensajeCopiar (4);
					SaleCopia (YaMovio, PanAC); Exit;
            End;
			For InsCont := 1 To TotI[Pact] Do
     	      Begin
        	      Inc (Copiados);
	      	   O         := Pa[Pact].Path + '\' + InsVec [InsCont, Pact];
  		      	D         := CadenaCopiar (RutaAC, InsVec [InsCont, Pact]);
               RutaVieja := D;
               Arch      := InsVec [InsCont, Pact];
      		   Mueve (O);

  	            IF Copiando = 0 Then
					   Begin;
						   Ar^[VerOldPosi(InsVec[InsCont, Pact], Pact), Pact].I := FALSE;
							InsVec [InsCont, Pact] := '';
							YaMovio := TRUE;
						End;

     	         IF Copiando = 1 Then InsCont := TotI[Pact];
       		End;
      End;
   SaleMover (YaMovio, PanAC)

End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .ActualizaIns.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ActualizaIns;
Var
   InsCont : Integer;
   Pan     : Byte;

Begin
   For Pan := 1 TO NumPaneles DO
	   For InsCont := 1 to TotI[Pan] DO
   	  	IF (InsVec [InsCont, Pan] <> '') and (Existe(Pa[Pan].Path + '\' + InsVec[InsCont, Pan])) Then
				Ar^[VerOldPosi (InsVec[InsCont, Pan], Pan), Pan].I := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .RecuperaIns.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure RecuperaIns;
Var
   LeeDir : Integer;
Begin
   For LeeDir := 1 to MaxArchs DO
       Ar^[LeeDir, Pact].I := AntInsVec [LeeDir];
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .SaleCopia.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SaleCopia (Modo : Boolean; PanAC : Byte);
Begin
  	RutaEnPanel (PanAC, 1, 3);
   PanActPri := Pact;

   IF Modo = TRUE THEN
	   Begin
         DebeSalir := TRUE;
         IniEnTD   := FALSE;
		   TodosListados (1, NumPaneles, FALSE);

         ActualizaIns;
         Ruta_Insert (Pact);
      End;

   ClrFs; LCom;
   LCom; MuestraLineaComandos;
   RowCol (23, 1,  7, 0, '╚');
   RowCol (23, 80, 7, 0, '╝');
   If NumPaneles = 1 Then
      Begin; GotoXY (60, 23); Write ('╝'); Tab (81); End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .Porcentaje.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Porcentaje (R, C, L : Byte; Archivo : String; Copiados, Total : Integer; PasHechas, TotalPas : Integer);
Var
   Cop, Tot  : String[5];
   PorCopiar : String[12];
   LargoP    : Real;

Begin
   IF PasHechas = 0 THEN
      Begin
         Color (0, 0);
		   GotoXY (2, 24); Tab(79);
		   RowCol (24, 80, 7, 0, '║');
		   RowCol (R, C, 10, 2, St(L, '░'));
		   RowCol (R, C - 6, 14, 0, '/');
      End;

   Str (Copiados, Cop);
   Str (Total,    Tot);

   RowCol (R, C - 5, 7,  0, Tot);
   RowCol (R, C - 6 - Length(Cop), 7, 0, Cop);
   RowCol (R, C + L + 1, 7, 0, Archivo);
   LargoP   := L / TotalPas * PasHechas;

   IF LargoP = 0 THen Exit;

   IF LargoP < L Then
      RowCol (R, C, 10, 2, St (Trunc(LargoP), '█'))
   ELSE
      RowCol (R, C, 10, 2, St (L, '█'));
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .EntraDir.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function EntraDir (Archivo : PathStr) : Boolean;
Begin
	EntraDir := TRUE;
   Ruta     := RutaVieja + Copy (Archivo, RutaPos + 1, 255);

   IF Existe (Ruta) Then
   	Begin
			Mensaje ('El directorio ya existe');
         EntraDir := FALSE;
         Exit;
      End;

   MkDir (Ruta);

   IF IOResult <> 0 Then
   	Begin
			Mensaje ('Error al intentar crear el directorio');
         EntraDir := FALSE;
         Exit;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .CopiarEnDir.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CopiarEnDir (Archivo : PathStr);
Begin
   Arch := TomaNombre (Archivo);
   D    := CadenaCopiar (Ruta, Arch);
   Copia (Archivo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Copia.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Copia (O : String);

{ Devuelve un codigo y imprime (si es necesario) un mensaje }
{ Puede ser: }
{ 0 -- Todo bien, el archivo se copio sin problemas }
{ 1 -- Se intenta copiar un archivo sobre si mismo, imprime el }
{      mensaje numero 1, y sale del procedimiento }
{ 2 -- Se pregunto sobre SobreEscribir y se contesto que NO a }
{      ese archivo solo, no hace nada, y la variable SE queda }
{      igual en 0 }
{ 3 -- Se contesto TODOS en SobreEscribir, no se muestra ningun }
{      mensaje, pero se pone la variable SE a 3, para saber que }
{      todos los archivos se SobreEscribiran si confirmacion, en }
{      esa copia solamente }

TYPE EspacioBuffer = Array[1..65000] Of Byte;
     Buf           = ^ EspacioBuffer;
Var
   Origen, Destino   : File;
   RegsL, RegsE      : Word;
   TamanioOrigen     : LongInt;
   Buffer            : Buf;
   TBuffer, TUBuffer : Word;
   TReal             : Word;
   Pasadas           : Word;
   Ultimo            : Boolean;
   NPas              : Word;
   Can               : Byte;
   Attr              : Word;
	Total             : Integer;

Begin
   Copiando := 0;
   Total    := TotI[Pact];

   IF Total = 0 Then Total := 1;

   Assign  (Origen,  O);
   Assign  (Destino, D);

   GetFAttr (Origen, Attr);

   IF Dir (Attr) Then
   	Begin
      	ProcArc   := CopiarEnDir;
         EntDir    := EntraDir;
         RutaPos   := Length (O);
         Analizar (O, '*.*', ArchAttr);
         Exit;
      End;

   Ultimo := FALSE;
   IF O = D Then
	   Begin
		   Copiando := 1;
         MensajeCopiar(1); Exit;
      End;

   IF (Existe(D)) AND (SE <> 3) Then
      Begin
		   SE := SobreEscribe (Arch);
         IF SE = 0 Then SE := 2;
         Case SE Of
            2: Begin; Copiando := 2; Exit; End;
            3: SE := 3;
         End;
      End;

   NPas := 0;

   { Esto equivale a un nuevo SalvaAttr de O }

   Inc (AttrCount);
   GetFAttr (Origen, SaveAttr [AttrCount]);

   SalvaAttr (O);        { Dos veces para despues asignarle uno al origen }
                         { y otro al que se copio }

   Reset   (Origen, 1);
   IF IOResult <> 0 Then Begin; MensajeCopiar (2); Exit; End;

   SalvaAttr (D);
   ReWrite (Destino, 1);
   NError := IOResult;
   Error  := NError <> 0;

   IF Error THen
   	Begin
			IF NError = 150 Then
				MensajeCopiar (5)
	      else
   	   	MensajeCopiar (3);
         Copiando := 1;
      	Exit;
      End;

   New(Buffer);

   TamanioOrigen := FileSize(Origen);
   TReal         := SizeOf (EspacioBuffer);
   TBuffer       := TReal;
   Pasadas       := TamanioOrigen DIV TReal;
   TUBuffer      := TamanioOrigen MOD TReal;

   IF TamanioOrigen <= TReal THEN
	   Begin
         TUBuffer := TamanioOrigen;
		   Ultimo   := TRUE;
      End;

   IF TamanioOrigen <= TReal THEN Pasadas := 1;
   Porcentaje (24, 13, 53, Arch, Copiados, Total, 0, Pasadas);

   While (Ultimo <> TRUE) AND (NPas <> Pasadas) DO
      Begin
		   Inc(NPas);
         Porcentaje (24, 13, 53, Arch, Copiados, Total, NPas, Pasadas);
         BlockRead  (Origen,  Buffer^, TBuffer, RegsL);
         BlockWrite (Destino, Buffer^, TBuffer, RegsE);

         IF Port[$60] = 1 THEN
            Begin
               Can := Cancelar (Total, Copiados, ArCopiado, PanAC);
               IF Can = 1 Then               { Si es 1 o 2, se cancelo  }
                  Begin                       { por lo tanto se borra    }
						   ReWrite (Destino);       { el archivo que se estaba }
							MiErase (D);             { copiando y se sale }
		   		      Close (Origen);
	   		   	   Close (Destino);
                     RecuperaAttr (D);
                     RecuperaAttr (O);
                     RecuperaAttr (O);
		      	   	Dispose (Buffer);
                     Copiando := 1;             { Para que cancele despues }
                     Terminar := TRUE;
		         	   Exit;
                  End;
            End;
      End;

   Porcentaje (24, 13, 53, Arch, Copiados, Total, NPas + 1, Pasadas);
   BlockRead  (Origen,  Buffer^, TUBuffer, RegsL);
   BlockWrite (Destino, Buffer^, TUBuffer, RegsE);

   Dispose(Buffer);
   Close (Origen);
   Close (Destino);
   RecuperaAttr (D);      { Recupera la basura por si no existia }
   RecuperaAttr (O);      { Recupera el origen }
   RecuperaAttr (D);      { 'Copia' al destino los del origen }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Copiar.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Copiar (Archivo : String; TotInsertados : Integer);
Var
   Dev        : Shortint;   { Devolucion de IntroPath }
   YaCopio    : Boolean;    { Si se debe actualizar al salir }
   LeeDir     : Integer;    { Contador de el directorio origen }
   InsCont    : Integer;

Begin
   TotI[Pact] := TotInsertados;
   SE         := 0;     { Pone SobreEscribir a 0 para una nueva copia }
   InsCont    := 0;
   Ruta       := '';
   Pagina     := 9;

   SalvaIns;

   { Si esta posesionado en .. y no hay archivos insertados }
   IF (Archivo = '..') AND (TotInsertados = 0) THEN Exit;
   IF Pact <> 4 THEN PanAC := 4; IF Pact <> 3 THEN PanAC := 3;
   IF Pact <> 2 THEN PanAC := 2; IF Pact <> 1 THEN PanAC := 1;

   IF NumPaneles = 1 Then PanAC := 1;
   YaCopio  := FALSE;
   Copiados := 0;

   IF NumPaneles > 1 THEN
      RutaAC := Pa[PanAC].Path            { Si hay mas de un panel }
   else
      RutaAC := Left(Pa[Pact].Path, 3);   { Si hay un solo panel, la ruta }
                                        { sugerida es la unidad }

   RutaEnPanel (PanAC, 14, 7);           { Imprime en el panel la ruta }

   PantallaCopiar;                      { Dibuja el entorno de Copiar }

   { Bucle para seleccionar el panel y/o la ruta en donde se copiara }

   Repeat
      IntroPath ('Copiar a: ', '54070000072403', '++++-+', RutaAC, Dev);

      IF Dev = 9 THEN                      { Si apreto TAB }
         Begin
            RutaEnPanel (PanAC, 1, 3);

            { Actualiza en Numero de panel, tomando las desiciones }
				{ de que no se copie en el mismo panel }

            RotacionPanel (PanAC);
            IF (TotInsertados <> 0) AND (PanAC = Pact) Then RotacionPanel (PanAC);
            RutaAC := Pa[PanAC].Path;

            RutaEnPanel (PanAC, 14, 7);
         End;
   Until (Dev = 0) OR (Dev = 27);

   { Si pulso ESCAPE sale de la copia sin actualizar nada }

   IF Dev = 27 THEN Begin; SaleCopia (FALSE, PanAC); Exit; End;
   IF Rigth (RutaAC, 1) = '\' Then BackSpace (RutaAC);

   InsCont := 0;
   Dev     := 0;

   { Bucle principal de copia }

   If TotInsertados = 0 Then
      Begin
         Copiados  := 1;
         O         := Pa[Pact].Path + '\' + Archivo;
         D         := CadenaCopiar (RutaAC, Archivo);
         RutaVieja := D;
         Arch      := Archivo;
         Copia (O);
         IF Copiando = 0 Then YaCopio := TRUE;
      end
   else
      Begin
         IF DosEnUno (RutaAC) Then
			   Begin
				   MensajeCopiar (4);
					SaleCopia (YaCopio, PanAC); Exit;
            End;
			For InsCont := 1 To TotI[Pact] Do
     	      Begin
        	      Inc (Copiados);
	      	   O         := Pa[Pact].Path + '\' + InsVec [InsCont, Pact];
  		      	D         := CadenaCopiar (RutaAC, InsVec [InsCont, Pact]);
               RutaVieja := D;
               Arch      := InsVec [InsCont, Pact];
      		   Copia (O);

  	            IF Copiando = 0 Then
					   Begin;
						   Ar^[VerOldPosi(InsVec[InsCont, Pact], Pact), Pact].I := FALSE;
							InsVec [InsCont, Pact] := '';
							YaCopio := TRUE;
						End;

     	         IF Copiando = 1 Then InsCont := TotI[Pact];
               ArCopiado [Copiados] := InsVec [InsCont, Pact];
       		End;
      End;
   SaleCopia (YaCopio, PanAC)
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .Insertados.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Insertados (Pan : Byte) : Integer;
Var
   ForCont : Integer;
   CIns    : Integer;
Begin
   CIns := 0;
   FOR ForCont := 1 TO Pa[Pan].Total DO
         IF Ar^[ForCont, Pan].I = TRUE THEN Inc(CIns);
   Insertados := CIns;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Invertir.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Invertir (Var Bool : Boolean);
Begin
   IF Bool = True Then Bool := FALSE else Bool := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .BorraDirs.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure BorraDirs (Archivo : PathStr);
Var
	PuedeBorrar : Boolean;
   Comienzo    : PathStr;
   RutaAct     : PathStr;
   DirInfo     : SearchRec;
   YaBorro     : Boolean;

Begin
   YaBorro   := FALSE;
   RutaAct   := Archivo;

   While not YaBorro DO
      Begin
         Comienzo := RutaAct;
	   	FindFirst (RutaAct + '\*.*', AnyFile, DirInfo);

   	   While DosError <> 18 DO
				Begin
				   IF (DirInfo.Name <> '..') and (DirInfo.Name <> '.') Then
         			Begin
               		RutaAct := Comienzo + '\' + DirInfo.Name;
	            	End;
   	   		FindNext (DirInfo);
      		End;

         IF RutaAct = Comienzo Then
				Begin
               IF RutaAct = Archivo Then YaBorro := TRUE;
					RmDir (RutaAct);
               NError := IOResult;
               Error  := NError <> 0;
               IF NError = 150 Then MensajeBorrar (2) else if Error Then MensajeBorrar (1);
               IF Error Then Exit;
					RutaAct := Archivo;
            End;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .MiErase.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure MiErase (Archivo : PathStr);
Var
	F     : File;
   Attr  : Word;

Begin
   Assign (F, Archivo);
   GetFAttr (F, Attr);

   IF not Dir (Attr) Then
		Begin
   		SetFAttr (F, 0);
   		Erase (F);
         NError := IOResult;
         Error  := NError <> 0;
         IF NError = 150 Then MensajeBorrar (2) else if Error Then MensajeBorrar (1);
         IF Error THen Exit;
      End
   else
   	Begin
		   ProcArc := MiErase;
		   Analizar  (Archivo, '*.*', $3F);
         BorraDirs (Archivo);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .DPos_Principal.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function DPos_Principal (Cadena : String) : Integer;
Begin
   DPos_Principal := 0;

	For Cont := 1 TO Pa[Pact].Total DO
   	IF Pos (Cadena, Ar^[Cont, Pact].N) = 1 Then
      	Begin
            DPos_Principal := Cont;
            Exit;
         End;
End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .Alt_Principal.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Alt_Principal (Var Especial : Boolean; Var Tec : Char);
Var
   Ren        : Integer;
   Posicion   : Integer;
   AntPosi    : Integer;
   Cadena     : String;
   Actual, Pri, Ult : Integer;
   MinR, MaxR       : Integer;
   Up, Ab, Iz, De   : Byte;

Begin
   Especial  := FALSE;
   Ren       := Pa[Pact].Ren;
   Actual    := Pa[Pact].Posi;
   MinR      := Pa[Pact].MinRen;
   MaxR      := Pa[Pact].MaxRen;

	Up := Pa[Pact].MaxRen + 1;
   Ab := Pa[Pact].MaxRen + 3;
   Iz := Pa[Pact].InsSCol - 1;
   De := Pa[Pact].InsFin;

   Lee (Up, Iz, Ab, De, Pant^);
   RowCol (Up, Iz, 7, 0, '╠');
   For Cont := Iz + 1 TO De DO
   	Begin; GotoXY (Cont, Up); Write ('═'); End;
   RowCol (Up + 1, Iz + 1, 7, 0, ' Buscar: ▒▒▒▒▒▒▒▒▒▒▒▒'); Tab (Pa[Pact].InsFin + 1);

   Tec      := ASCII [Ord(Tec)];
   Cadena   := '';
   Posicion := DPos_Principal (Tec);

   IF Posicion <> 0 Then
     	Begin
   		Cadena := Cadena + Tec;
   		Actual := Posicion;
         PosiDir (Actual);
         Imprime (Pact, Actual, Pa[Pact].Primero, Pa[Pact].Ultimo);
			Barra (Actual, Pa[Pact].Total, Pact);
      End;
   Tec := ' ';

   GotoXY (Iz + 10, Up + 1);

   Repeat
	   AntPosi := Posicion;

      IF Especial Then
      	Case Tec Of
            #16..#50: Begin; Tec := ASCII [Ord(Tec)]; Especial := FALSE; End;
         End;

      IF not Especial Then
         Case Tec Of
          	#33..#128:
					Begin
  						Cadena := Cadena + Tec;
            		Posicion := DPos_Principal (Cadena);

		            IF Posicion <> 0 Then
      		      	Begin
         					Actual := Posicion;
                  		PosiDir (Actual);
			               IF Posicion <> AntPosi Then
         		           	Begin
								      Imprime (Pact, Actual, Pa[Pact].Primero, Pa[Pact].Ultimo);
										Barra (Actual, Pa[Pact].Total, Pact);
            		         End;
	               		End
            		else
	         			BackSpace (Cadena);
	        		End;

	         #8: Begin
	 	         	 BackSpace (Cadena);
	      			 RowCol (Up + 1, Iz + 10, 0, 7, Cadena);
	            	 Color(7, 0); IF Length (Cadena) = 12 Then Write (' ') else Write ('▒');

	                Posicion := DPos_Principal (Cadena);
	     				 Actual   := Posicion;
	            	 PosiDir (Actual);
                   IF Posicion <> AntPosi Then
                    	 Begin
                         Imprime (Pact, Actual, Pa[Pact].Primero, Pa[Pact].Ultimo);
						   	 Barra (Actual, Pa[Pact].Total, Pact);
                      End;
	         	 End;
         	#13: Begin; Escribe (Up, Iz, Ab, De, Pant^); Exit; End;
      	End
	   else
			Begin
          	Escribe (Up, Iz, Ab, De, Pant^);
      	   Exit;
		   End;

      Cursor (SI);
      RowCol (Up + 1, Iz + 10, 0, 7, Cadena);
   	Especial := DevTecla (Tec);
      Tec      := UPcase(Tec);
      Cursor (NO);

   Until (Tec = #27);

   Tec := #0;
	Escribe (Up, Iz, Ab, De, Pant^);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .ReNombrar.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ReNombrar (Archivo : PathStr);
Var
	Nombre : String;
   Dev    : ShortInt;
   Arch   : File;
   Opcion : Byte;

Begin
   Pagina := 10;
   Nombre := Archivo;
   IF Archivo = '..' Then Exit;
   Assign (Arch, Archivo);

   Ventana (9, 24, 14, 57, 0, 3, 'ReNombrar');

   RowCol (12, 27, 0, 7, ' ' + Archivo + ' ');
   RowCol (12, 41, 0, 3, ':');

   Intro ('█', '12000707001242', '++++-+', Nombre, Dev);
   UCase (Nombre);

   IF (Nombre = Archivo) or (Nombre = '') or (Dev <> 0) Then
   	Begin
			LimpiarVentana;
	      Exit;
   	End;

   IF (Existe (Nombre)) and (EsDir (Nombre)) Then
   	Begin
		   LimpiarVentana;
			Mensaje ('Error al intentar ReNombrar el directorio');
         Exit;
      End;

   IF Existe (Nombre) Then
   	Begin
			LimpiarVentana;
         Ventana (11, 5, 14, 75, 7, 0, 'ReNombrar ... ');
         RowCol (13, 7, 7, 0, Nombre + ' ya existe, sobre∙escribir ? ');
         RowCol (13, 7, 15,0, Nombre);
         Opcion := MiniMenu (13, 58, '[ SI ]   ', '[ NO ]', '', '');

			LimpiarVentana;
         IF (Opcion = 2) or (Opcion = 0) Then Exit;
         MiErase (Nombre);
      End;

   SalvaAttr (Archivo);
   ReName (Arch, Nombre);
   RecuperaAttr (Nombre);
   UCase (Nombre);

   IF (DosError <> 0) or (IOResult <> 0) Then
   	Begin
		   LimpiarVentana;
			Mensaje ('Error al intentar ReNombrar el archivo');
         Exit;
      End;

   DebeSalir := TRUE;
	SVars     := FALSE;
   TodosListados (1, NumPaneles, FALSE);
   PosiDir (VerOldPosi (Nombre, Pact));
   LimpiarVentana;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .CrearDir.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CrearDir;
Var
   Anterior : String;
	DirNuevo : String;
	Dev      : ShortInt;

Begin
   Pagina   := 11;
   DirNuevo := Pa[Pact].Path + '\';
   Anterior := DirNuevo;

   Ventana (11, 5, 14, 75, 0, 3, 'Crear Sub-Directorio');
   IntroPath  ('', '6700070007137', '++++-+', DirNuevo, Dev);
   UCase (DirNuevo);

   IF (Dev <> 0) or (DirNuevo = '') or (DirNuevo = Anterior) Then
   	Begin
			LimpiarVentana;
	      Exit;
      End;

   IF Existe (DirNuevo) Then
   	Begin
		   LimpiarVentana;
			Mensaje ('El directorio ya existe');
         Exit;
      End;

   MkDir (DirNuevo);

   IF IOResult <> 0 Then
   	Begin
		   LimpiarVentana;
			Mensaje ('Error al intentar crear el directorio');
         Exit;
      End;

   DebeSalir := TRUE;
	SVars     := FALSE;
   LimpiarVentana;
   TodosListados (1, NumPaneles, FALSE);
   PosiDir (VerOldPosi (DirNuevo, Pact));
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Comparar.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Comparar (Arch : String);
Var
   Dev      : ShortInt;
   Arch1    : File of Char;
   Arch2    : File of Char;
   Archivo  : Array[1..2] Of String;
   ArchsIns : Byte;
   CL1, CL2 : Char;
   CLeidos  : LongInt;
   CLStr    : String;
   Sale     : Boolean;

Begin
   Pagina     := 15;
   Sale       := FALSE;
   CLeidos    := 0;
   Dev        := 0;
   ArchsIns   := 1;
   Archivo[1] := '';
	Archivo[2] := '';

	IF not EsDir (Arch) Then Archivo[1] := Arch;

   IF TotI [Pact] > 0 Then
     	For Cont := 1 TO Pa[Pact].Total DO
        	IF Ar^[Cont, Pact].I = TRUE Then
  				Begin
     				Archivo[ArchsIns] := Ar^[Cont, Pact].N;
               Inc (ArchsIns);
               IF ArchsIns = 3 Then Cont := Pa[Pact].Total;
            End;

   Ventana (9, 26, 15, 55, 0, 3, 'Comparar');

   IF Archivo[2] = '' Then
	   Intro ('Archivo 1: ', '12000707001128', '++++-+', Archivo[1], Dev);

   IF (Dev = 0) and (Archivo[1] <> '') Then
	   IF Archivo[2] = '' Then
		   Intro ('Archivo 2: ', '12000707001228', '++++-+', Archivo[2], Dev);

   IF (Dev <> 0) or (Archivo[2] = '') Then
   	Begin
		   LimpiarVentana;
         Exit;
      End;

   RowCol (11, 28, 0, 3, 'Archivo 1: ' + Archivo [1]); Tab (51);
   RowCol (12, 28, 0, 3, 'Archivo 2: ' + Archivo [2]); Tab (51);

   IF (not Existe(Archivo[1])) or (not Existe(Archivo[2])) Then
   	Begin
		   LimpiarVentana;
         Mensaje ('Archivo a comparar no Existe');
         Exit;
      End;

   Assign (Arch1, Archivo[1]);
   Assign (Arch2, Archivo[2]);

   SalvaAttr (Archivo[1]);
   SalvaAttr (Archivo[2]);
   Reset (Arch1);
   Reset (Arch2);

   IF FileSize (Arch1) <> FileSize (Arch2) Then
   	Begin
		   LimpiarVentana;
         Mensaje ('Tamaños diferentes !');
         RecuperaAttr (Archivo[2]);
   		RecuperaAttr (Archivo[1]);
         Exit;
      End;

   While not eof (Arch1) DO
   	Begin
      	Read (Arch1, CL1);
         Read (Arch2, CL2);
         Inc (CLeidos);
         GotoXY (28, 14); Color (0, 3);
         Write ('Desplazamiento: ');
			Color (15, 3); Write (CLeidos);

         IF Port[$60] = 1 Then Sale := TRUE;

         IF CL1 <> CL2 Then
         	Begin
               Str (CLeidos, CLStr);
               Mensaje ('Desigualdad en el desplazamiento ' + CLStr);
               Sale := TRUE;
            End;

         IF Sale THen
				Begin
				   LimpiarVentana;
					RecuperaAttr (Archivo[2]);
   				RecuperaAttr (Archivo[1]);
               LBuffer;
               Exit;
            End;
      End;

   RowCol (14, 28, 11, 3, 'Archivos identicos !');
   Beep;
   Pause;
   LimpiarVentana;

   RecuperaAttr (Archivo[2]);
   RecuperaAttr (Archivo[1]);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .VerPantallaDOS.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure VerPantallaDOS;
Begin
	Lee (1, 1, 25, 80, Pant^);
   PantallaDOS;
   Pause;
	Escribe (1, 1, 25, 80, Pant^);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .CargaDeArchivos.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CargaDeArchivos;
Var
	ArEjecuta : Text;
   ArPaneles : File of TipoPa;
   Variables : Text;
   ArFiltro  : File of T_Filtro;

Begin
   Assign  (ArPaneles, RutaEF + '\paneles.tmp');
   Reset   (ArPaneles);
   Read    (ArPaneles, Pa);
   Close   (ArPaneles);

   Assign (Variables, RutaEF + '\vars.tmp');
   Reset  (Variables);
   ReadLn (Variables, PP_Tiempo);
   ReadLn (Variables, NomEditor);
   ReadLn (Variables, NumPaneles);
   ReadLn (Variables, Pact);
   ReadLn (Variables, PanActPri);
   ReadLn (Variables, Sel);
   ReadLn (Variables, Filtrando[1]);
   ReadLn (Variables, Filtrando[2]);
   ReadLn (Variables, Filtrando[3]);
   ReadLn (Variables, Filtrando[4]);
   ReadLn (Variables, AFiltrar);
   Close  (Variables);

   Assign  (ArFiltro, RutaEF + '\filtro.tmp');
   Reset   (ArFiltro);
   Read    (ArFiltro, Filtro);
   Close   (ArFiltro);

   MiErase (RutaEF + '\paneles.tmp');
   MiErase (RutaEF + '\ejecuta.tmp');
   MiErase (RutaEF + '\vars.tmp');
   MiErase (RutaEF + '\filtro.tmp');

	IniEnTD := FALSE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .TDatos.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TDatos (Var Ren, MinR, MaxR, Actual, Pri, Ult, Total : Integer);
Begin
   MinR      := Pa[Pact].MinRen;
   MaxR      := Pa[Pact].MaxRen;
   Actual    := Pa[Pact].Posi;
   Pri       := Pa[Pact].Primero;
   Ult       := Pa[Pact].Ultimo;
   Ren       := Pa[Pact].Ren;
   Total     := Pa[Pact].Total;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Editar.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Editar (Archivo : String);
Begin
	IF NomEditor = '' Then
   	Begin
      	Mensaje ('Falta configuración para el EDITOR, use Opciones/Editor');
         Exit;
      ENd;

   IF not Existe (NomEditor) Then
   	Begin
      	Mensaje ('EDITOR no encontrado, use Opciones/Editor');
         Exit;
      ENd;

   Cls;
	EjecutarAr (NomEditor, Archivo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Editor.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Editor;
Var
   Dev       : ShortInt;
   Anterior  : String;

Begin
   Pagina   := 21;
   Anterior := NomEditor;

   Ventana (10, 5, 15, 75, 0, 3, 'Editor');
   RowCol (12, 5, 0, 3, '║ Ingrese la Ruta y Archivo ejecutable (Ej: C:\EDITOR\editar.exe)');
   RowCol (13, 5, 0, 3, '╟─────────────────────────────────────────────────────────────────────╢');
   IntroPath  ('', '67000707001407', '++++-+', NomEditor, Dev);

   IF (Dev <> 0) or (Anterior = NomEditor) or (NomEditor = '') Then
   	Begin
         LimpiarVentana;
         Exit;
      End;

   LimpiarVentana;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .SalvaIns.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SalvaIns;
Var
	InsCont : Integer;
   LeeDir  : Integer;
Begin
   For Cont := 1 TO NumPaneles DO
   	For LeeDir := 1 TO Pa[Cont].Total DO
         InsVec [LeeDir, Cont] := '';

   For Cont := 1 TO NumPaneles DO
      Begin
			InsCont  := 0;
		   For LeeDir := 1 to Pa[Cont].Total DO
   		   Begin
				   IF Ar^[LeeDir, Cont].I Then
						Begin
							Inc (InsCont);
							InsVec[InsCont, Cont] := Ar^[LeeDir, Cont].N;
		            End;
				   AntInsVec [LeeDir] := Ar^[LeeDir, Pact].I;
      		End;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .EjecutaMenu.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure EjecutaMenu (MenuIt, MenuAct : Byte);
Begin
	IF (MenuAct = P) AND (MenuIt = 1) Then Begin; Esp := FALSE; Tec := #18; End;
	IF (MenuAct = P) AND (MenuIt = 2) Then Begin; Esp := FALSE; Tec := #15; End;
	IF (MenuAct = P) AND (MenuIt = 3) Then Begin; Esp := FALSE; Tec := #6;  End;
	IF (MenuAct = P) AND (MenuIt = 4) Then Begin; Esp := FALSE; Tec := #21; End;

   IF (MenuAct = A) AND (MenuIt = 1) Then Begin; Esp := TRUE; Tec := #60; End;
   IF (MenuAct = A) AND (MenuIt = 2) Then Begin; Esp := TRUE; Tec := #61; End;
   IF (MenuAct = A) AND (MenuIt = 3) Then Begin; Esp := TRUE; Tec := #62; End;
   IF (MenuAct = A) AND (MenuIt = 4) Then Begin; Esp := TRUE; Tec := #63; End;
   IF (MenuAct = A) AND (MenuIt = 5) Then Begin; Esp := TRUE; Tec := #64; End;
   IF (MenuAct = A) AND (MenuIt = 6) Then Begin; Esp := TRUE; Tec := #65; End;
   IF (MenuAct = A) AND (MenuIt = 7) Then Begin; Esp := TRUE; Tec := #66; End;
   IF (MenuAct = A) AND (MenuIt = 8) Then Begin; Esp := FALSE; Tec := #1; End;
   IF (MenuAct = A) AND (MenuIt = 10) Then Begin; Esp := TRUE; Tec := #67; End;

   IF (MenuAct = C) AND (MenuIt = 1) Then Begin; Esp := FALSE; Tec := #2; End;
   IF (MenuAct = C) AND (MenuIt = 2) Then Begin; Esp := FALSE; Tec := #3; End;
   IF (MenuAct = C) AND (MenuIt = 4) Then Begin; Esp := FALSE; Tec := '+'; End;
   IF (MenuAct = C) AND (MenuIt = 5) Then Begin; Esp := FALSE; Tec := '-'; End;
   IF (MenuAct = C) AND (MenuIt = 6) Then Begin; Esp := FALSE; Tec := '*'; End;

	IF (MenuAct = Op) AND (MenuIt = 1) Then Begin; Esp := TRUE;  Tec := #104; End;
	IF (MenuAct = Op) AND (MenuIt = 2) Then Begin; Esp := TRUE;  Tec := #105; End;
	IF (MenuAct = Op) AND (MenuIt = 3) Then Begin; Esp := TRUE;  Tec := #106; End;
	IF (MenuAct = Op) AND (MenuIt = 4) Then Begin; Esp := TRUE;  Tec := #113; End;
	IF (MenuAct = Op) AND (MenuIt = 5) Then Begin; Esp := FALSE; Tec := #200; End;
	IF (MenuAct = Op) AND (MenuIt = 6) Then Begin; Esp := FALSE; Tec := #201; End;
	IF (MenuAct = Op) AND (MenuIt = 8) Then Begin; Esp := TRUE;  Tec := #107; End;

   IF (MenuAct = U) AND (MenuIt = 1) Then Begin; Esp := TRUE; Tec := #108; End;
   IF (MenuAct = U) AND (MenuIt = 3) Then Begin; Esp := TRUE; Tec := #109; End;
   IF (MenuAct = U) AND (MenuIt = 4) Then Begin; Esp := TRUE; Tec := #110; End;

   IF (MenuAct = Y) AND (MenuIt = 1) Then Begin; Esp := TRUE;  Tec := #59;  End;
   IF (MenuAct = Y) AND (MenuIt = 2) Then Begin; Esp := TRUE;  Tec := #94;  End;
   IF (MenuAct = Y) AND (MenuIt = 4) Then Begin; Esp := FALSE; Tec := #202; End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .CargarDatosMenu.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CargarDatosMenu;
Begin
   Mnu [P].MaxI := 4;
   Mnu [P].MinC := 3;
   Mnu [P].MaxC := 25;
   MnuI [P, 1]  := ' Ruta          CTRL∙R ';
   MnuI [P, 2]  := ' Orden...      CTRL∙O ';
   MnuI [P, 3]  := ' Filtrar...    CTRL∙F ';
   MnuI [P, 4]  := ' Unidad        CTRL∙U ';

   Mnu [A].MaxI := 10;
   Mnu [A].MinC := 13;
   Mnu [A].MaxC := 43;
   MnuI [A, 1] := ' Ver                       F2 ';
   MnuI [A, 2] := ' Editar                    F3 ';
   MnuI [A, 3] := ' Mover                     F4 ';
   MnuI [A, 4] := ' Copiar                    F5 ';
   MnuI [A, 5] := ' Renombrar                 F6 ';
   MnuI [A, 6] := ' Crear Sub-Directorios     F7 ';
   MnuI [A, 7] := ' Eliminar                  F8 ';
   MnuI [A, 8] := ' Cambiar atributos...  CTRL∙A ';
   MnuI [A, 9] := '──────────────────────────────';
   MnuI [A,10] := ' Salir de EASY ∙ FILE      F9 ';

   Mnu [C].MaxI := 6;
   Mnu [C].MinC := 24;
   Mnu [C].MaxC := 54;
   MnuI [C, 1]  := ' Buscar archivo(s)     CTRL∙B ';
   MnuI [C, 2]  := ' Comparar Archivos     CTRL∙C ';
   MnuI [C, 3]  := '──────────────────────────────';
   MnuI [C, 4]  := ' Seleccionar                + ';
   MnuI [C, 5]  := ' Deseleccionar              - ';
   MnuI [C, 6]  := ' Invertir la selección      * ';

   Mnu [Op].MaxI := 8;
   Mnu [Op].MinC := 35;
   Mnu [Op].MaxC := 65;

   MnuI [Op, 1] := ' Número de Paneles     ALT∙F1 ';
   MnuI [Op, 2] := ' Fecha/Hora            ALT∙F2 ';
   MnuI [Op, 3] := ' Pantalla DOS          ALT∙F3 ';
   MnuI [Op, 4] := ' Activar PP           ALT∙F10 ';
   MnuI [Op, 5] := ' Editor                       ';
   MnuI [Op, 6] := ' Protector de Pantallas       ';
   MnuI [Op, 7] := '──────────────────────────────';
   MnuI [Op, 8] := ' Grabar opciones       ALT∙F4 ';

   Mnu [U].MaxI := 3;
   Mnu [U].MinC := 46;
   Mnu [U].MaxC := 74;
   MnuI [U, 1] := ' Códigos ASCII       ALT∙F5 ';
   MnuI [U, 2] := '────────────────────────────';
   MnuI [U, 3] := ' Calculadora         ALT∙F6 ';

   Mnu [Y].MaxI := 4;
   Mnu [Y].MinC := 56;
   Mnu [Y].MaxC := 78;
   MnuI [Y, 1] := ' Ayuda             F1 ';
   MnuI [Y, 2] := ' Contenido    CTRL∙F1 ';
   MnuI [Y, 3] := '──────────────────────';
   MnuI [Y, 4] := ' Acerca de Easy∙File  ';
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .ClrAltMenu.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ClrAltMenu;
Begin
   RowCol (1, 1, 3,  1, '  Paneles   Archivos   Comandos   Opciones   Utiles                     Ayuda   ');
   Over   (1, 1, 11, 1, '  P         A          C          O          U                           Y');
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Menu.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Menu (Var TecM : Char) : Boolean;
Var
   CambioIt        : Boolean;
   MenuAct, MenuIt : Byte;
   MenuEst, Modif  : ShortInt;
   Tecla           : Char;
   ItPrint         : Byte;
   Especial        : Boolean;
   TocoTecla       : ShortInt;

Begin
   Esp := FALSE;
   Tec := #0;
   CambioIt := FALSE;
   ClrAltMenu;
   Lee (2, 1, 17, 80, Pant^);
   Escribe (2, 1, 17, 80, Pant^);

   MenuEst := NO;
   MenuAct := 1;
   MenuIt  := 0;
   EnAlt (MenuAct);

   Repeat
      Especial := DevTecla (Tecla);

      IF not Especial THEN
      Begin
         Case Tecla Of
            'P', 'p': Begin; Modif := SI; MenuAct := P;  EnAlt (MenuAct); TocoTecla := SI; End;
            'A', 'a': Begin; Modif := SI; MenuAct := A;  EnAlt (MenuAct); TocoTecla := SI; End;
            'C', 'c': Begin; Modif := SI; MenuAct := C;  EnAlt (MenuAct); TocoTecla := SI; End;
            'O', 'o': Begin; Modif := SI; MenuAct := Op; EnAlt (MenuAct); TocoTecla := SI; End;
            'U', 'u': Begin; Modif := SI; MenuAct := U;  EnAlt (MenuAct); TocoTecla := SI; End;
            'Y', 'y': Begin; Modif := SI; MenuAct := Y;  EnAlt (MenuAct); TocoTecla := SI; End;
            #13:
            Begin
               IF MenuEst = NO THEN
                  Begin
                     Caja (2, Mnu[MenuAct].MinC, 2 + Mnu[MenuAct].MaxI + 1, Mnu[MenuAct].MaxC + 1, 8, 7);
                     TocoTecla := NO;
                     MenuEst   := SI;
                     MenuIt    := 1;
                  End
               ELSE
                  Begin
                     Escribe (2, 1, 17, 80, Pant^);
                     EjecutaMenu (MenuIt, MenuAct);
                     Tecla := #27;
                  End;
            End;
         End;
         IF TocoTecla = SI THEN
         Begin
             Caja   (2, Mnu[MenuAct].MinC, 2 + Mnu[MenuAct].MaxI + 1, Mnu[MenuAct].MaxC + 1, 8, 7);
             MenuEst := SI;
             MenuIt  := 1;
          End;
      End
{--------------------------------------------------------------------------}
      ELSE
{--------------------------------------------------------------------------}
      Begin
         Case Tecla Of
            #80:
               Begin
                  IF MenuEst = NO THEN
                  Begin
                     MenuEst := SI; Caja (2, Mnu[MenuAct].MinC, 2 + Mnu[MenuAct].MaxI + 1, Mnu[MenuAct].MaxC + 1, 8, 7);
                     MenuIt := 0;
                  End;
                  Inc(MenuIt);
                  IF Left(MnuI[MenuAct, MenuIt], 1) = '─' THEN Inc(MenuIt);
               End;
{--------------------------------------------------------------------------}
            #72:
               Begin
                  IF MenuEst = SI THEN
                     Begin
		                  Dec(MenuIt);
      		            IF MenuIt <> 0 THEN
            	         IF Left(MnuI[MenuAct, MenuIt], 1) = '─' THEN Dec(MenuIt)
                     End;
               End;
{--------------------------------------------------------------------------}
            #77:
               Begin
                  Inc(MenuAct);
                  IF MenuAct > 6 THEN MenuAct := 1;
                  IF MenuAct < 1 THEN MenuAct := 6;
                  EnAlt (MenuAct);
                  IF MenuEst = SI THEN MenuIt := 1;
                  Modif := SI;
               End;
{--------------------------------------------------------------------------}
            #75:
               Begin
                  Dec(MenuAct);
                  IF MenuAct > 6 THEN MenuAct := 1;
                  IF MenuAct < 1 THEN MenuAct := 6;
                  EnAlt (MenuAct);
                  IF MenuEst = SI THEN MenuIt := 1;
                  Modif := SI;
               End;
         End;
      End;
{--------------------------------------------------------------------------}

      IF MenuIt  < 1 THEN MenuIt  := Mnu[MenuAct].MaxI;
      IF MenuIt  > Mnu[MenuAct].MaxI THEN MenuIt  := 1;

      IF (MenuEst = SI) AND (Modif = SI) THEN
         Begin
         Modif := NO;
         Escribe (2, 1, 17, 80, Pant^);
         Caja (2, Mnu[MenuAct].MinC, 2 + Mnu[MenuAct].MaxI + 1, Mnu[MenuAct].MaxC + 1, 8, 7);
         End;

{--------------------------------------------------------------------------}
      IF CambioIt <> TRUE THEN
         Begin
            IF MenuEst = SI THEN
            Begin
               FOR ItPrint := 1 TO Mnu[MenuAct].MaxI DO
                  Begin
                     IF ItPrint = MenuIt THEN
                        RowCol (2 + ItPrint, Mnu[MenuAct].MinC + 1, 7, 0, MnuI[MenuAct, ItPrint])
                     ELSE
                        RowCol (2 + ItPrint, Mnu[MenuAct].MinC + 1, 0, 7, MnuI[MenuAct, ItPrint])
                  End;
            End;
         End;
{--------------------------------------------------------------------------}
   Until Tecla = #27;
   LBuffer;
   ClrAlt;
   Menu := Esp;
   TecM := Tec;
   IF CambioIt <> TRUE Then Escribe (2, 1, 17, 80, Pant^);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .CargaTotI.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CargaTotI;
Var
	Pan : Byte;
Begin
	For Pan := 1 TO NumPaneles DO
   	TotI [Pan] := Insertados (Pan);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .EnAlt.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure EnAlt (MenuAct : Byte);
Begin
   ClrAltMenu;

   Case MenuAct Of
      P: Begin;  RowCol (1,  2, 11, 3, ' P'); RowCol (1,  4, 1, 3, 'aneles ' ); End;
      A: Begin;  RowCol (1, 12, 11, 3, ' A'); RowCol (1, 14, 1, 3, 'rchivos '); End;
      C: Begin;  RowCol (1, 23, 11, 3, ' C'); RowCol (1, 25, 1, 3, 'omandos '); End;
      Op: Begin; RowCol (1, 34, 11, 3, ' O'); RowCol (1, 36, 1, 3, 'pciones '); End;
      U: Begin;  RowCol (1, 45, 11, 3, ' U'); RowCol (1, 47, 1, 3, 'tiles '  ); End;
      Y: Begin;  RowCol (1, 72, 1, 3, ' AYuda '); RowCol (1, 74, 11, 3, 'Y');End;
   End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Enter.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Enter (Actual : Integer);
Var
   UpDir     : Boolean;
   Atributos : Word;
   Tamanio   : LongInt;
   Cadena    : String;
   Archivo   : String;

Begin
   Archivo   := Ar^[Actual, PAct].N;
   Atributos := Ar^[Actual, PAct].A;
   Tamanio   := Ar^[Actual, Pact].T;
   Cadena    := Tama (Atributos, Tamanio);

   IF (ComandoDOS <> '') or (Dir (Atributos) = FALSE) Then
	   Begin
         IF ComandoDOS <> '' Then
           	EjecutarCom
         else
            Begin
            	IF Pos(Rigth(Archivo, 4), '.EXE.BAT.COM') <> 0 Then
                  Begin
                     GetDir (0, RutaLC);
                     ComandoDOS := Archivo;
                     RutaLC     := RutaLC + '>' + LCase (ComandoDOS) + ' ';
                     Enter (Actual);
                  End;
            End;
		   Exit;
      End
   else         { Entro o Salio de un Directorio }
      Begin
   		ModDir (Actual);             { Cambia el directorio }
         TomarDatos (Pact);           { Lee los datos del nuevo dir }
         LimpiaPanel (PAct, PAct);    { Limpia el panel para hacer el list }
         RutaEnPanel (PAct, 1, 3);    { Imprime la ruta del panel abajo }
         LCom;                        { Limpia la linea de comandos }
         PosiDir (VerOldPosi (DirViejo, Pact));
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .VaARaiz.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure VaARaiz;
Begin
	Pa[Pact].Path := Copy (Pa[Pact].Path, 1, 2);
   TodosListados (Pact, Pact, TRUE);
   DebeSalir := TRUE;
   SVars     := FALSE;
   LCom;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .GrabaConfig.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure GrabaConfig (Nombre : String);
Var
	Archivo : Text;

Begin
	Assign (Archivo, RutaEF + '\ef.cfg');
   ReWrite (Archivo);

   WriteLn (Archivo, NomEditor);
   WriteLn (Archivo, NumPaneles);
   WriteLn (Archivo, PP_Tiempo);

   For Cont := 1 To 4 DO
	   Begin
	   	WriteLn (Archivo, Pa[Cont].Path);
		   WriteLn (Archivo, Pa[Cont].Orden);
		   WriteLn (Archivo, Pa[Cont].Filter);
      End;
   Close (Archivo);

   PanActPri := Pact;

   For Cont := 1 TO NumPaneles DO
   	IF Pa[Cont].Path = RutaEF Then TodosListados (Cont, Cont, FALSE);

   PosiDir (VerOldPosi (Nombre, Pact));
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .LeeConfig.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LeeConfig;
Var
	Archivo : Text;
Begin
   For Cont := 1 TO 4 Do
   	Pa[Cont].Path := '';

   IF not Existe (RutaEF + '\ef.cfg') Then Exit;

	Assign (Archivo, RutaEF + '\ef.cfg');
	Reset (Archivo);

   ReadLn (Archivo, NomEditor);
   ReadLn (Archivo, NumPaneles);
   ReadLn (Archivo, PP_Tiempo);

   For Cont := 1 To 4 DO
	   Begin
	   	ReadLn (Archivo, Pa[Cont].Path);
		   ReadLn (Archivo, Pa[Cont].Orden);
		   ReadLn (Archivo, Pa[Cont].Filter);
      End;

   IF not Existe (Pa[1].Path) Then Pa[1].Path := '';
   IF not Existe (Pa[2].Path) Then Pa[2].Path := '';
   IF not Existe (Pa[3].Path) Then Pa[3].Path := '';
   IF not Existe (Pa[4].Path) Then Pa[4].Path := '';

   Close (Archivo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .ActualizaPPTimer.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ActualizaPPTimer;
Begin
	PP_UTec := Timer (0, 0, 0, 0);
End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .Inicializa.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Inicializa (Pan : Byte);
Var
	ANum : Integer;
Begin
   For ANum := 1 TO MaxArchs DO
      Begin
	      Ar^[ANum, Pan].A  := 0;
   	   Ar^[ANum, Pan].N  := '';
      	Ar^[ANum, Pan].T  := 0;
	      Ar^[ANum, Pan].I  := FALSE;
   	   Ar^[ANum, Pan].FH := 0;
      End;

   Pa[Pan].Vacio   := TRUE;
   Pa[Pan].Total   := 0;
   Pa[Pan].Ultimo  := 0;
	Pa[Pan].Posi    := 0;
   Pa[Pan].Primero := 0;
   Pa[Pan].Ren     := Pa[Pan].MinRen;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .HaceTab.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure HaceTab (Actual : Integer);
Begin
   LBarra;
   LCom;
   ClrTab (PAct, Actual);
   RotacionPanel (Pact);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .RotacionPanel.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure RotacionPanel (Var P : Byte);
Begin
   IF NumPaneles = 4 THen
	   Case P Of
			4: P := 3;
			3: P := 1;
			2: P := 4;
			1: P := 2;
		End
 	else
   	Begin
			Inc (P); IF P > NumPaneles Then P := 1;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .SigueInsert.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function SigueInsert : Boolean;
Var
	T, FT : Double;
	P60   : Byte;

Begin
   T  := Timer (0, 0, 0, 0);
   FT := T + 0.25;

	Repeat
   	T   := Timer (0, 0, 0, 0);
      P60 := Port [$60];
   Until (T >= FT) or (P60 = 210);

	IF T >= FT Then SigueInsert := TRUE else SigueInsert := FALSE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .AgregaLC.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure AgregaLC (Archivo : String);
Begin
	IF (ComandoDOS <> '') and (Rigth (ComandoDOS, 1) <> ' ') Then Exit;

   IF EsDir (Archivo) Then
   	ComandoDOS := ComandoDOS + Archivo + ' '
   else
	   ComandoDOS := ComandoDOS + LCase (Archivo) + ' ';
	MuestraLineaComandos;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .FileAttr.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function FileAttr (Arch : String) : Word;
Var
	F    : File;
	Attr : Word;

Begin
	Assign (F, Arch);
   GetFAttr (F, Attr);
	FileAttr := Attr;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .CargaArPanDOS.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CargaArPanDOS;
Var
	ArPanDos : File of TPantalla;
Begin
	Assign  (ArPanDos, RutaEF + '\arpandos.tmp');
   Reset   (ArPanDos);
   Read    (ArPanDos, PanDos^);
   Close   (ArPanDos);
	MiErase (RutaEF + '\arpandos.tmp');
End;
End.
