Unit Globales;

Interface

CONST
   NoHacer = 255;
   SI = -1; NO =  0; NADA = 2;
   P = 1; A = 2; C = 3; Op = 4; U = 5; Y = 6;

CONST
   Nombre = 1; Extension = 2; Tamanio = 3; Fecha = 4; Desordenado = 5;

CONST
   Usuario  = 6;
   MaxArchs = 650;       { 681 }
   ArchAttr = $1 or $2 or $4 or $20;

TYPE LF = Record
   L : Byte;
   F : Byte;
END;

TYPE MnuRec = Record
    MinC : Byte;
    MaxC : Byte;
    MaxI : Byte;
END;

TYPE TipoPanel = Record
   Orden   : Byte;
   Path    : String;
   Posi    : Integer;
   Primero : Integer;
   Ultimo  : Integer;
   Total   : Integer;
   Ren     : Byte;
   Filter  : Byte;

   MinRen  : Byte;
   MaxRen  : Byte;
   InsSCol : Byte;
   InsCol  : Byte;
   InsFin  : Byte;
	Vacio   : Boolean;
END;

TYPE TipoAr = Record
   T  : LongInt;
   N  : String[12];
   FH : LongInt;
   A  : Word;
   I  : Boolean;
END;

TYPE TipoBDat = Record
   R : Byte;
   C : Byte;
   M : Byte;
END;

Type Celda = Record
   Caracter : Byte;
   Atributo : Byte;
End;

Type TPantalla = Array [1..25, 1..80] Of Celda;

Type TVentana = Record
   C : TPantalla;
   U : Byte;
   D : Byte;
   L : Byte;
   R : Byte;
End;

Type Filt = Record
	Max  : Byte;
   FStr : Array[0..10] Of String[12];
End;

Type IVecBol   = Array [1..300, 1..4] Of Boolean;
Type TipoPa    = Array [1..4] Of TipoPanel;
Type AttrArr   = Array [1..15] Of Word;
Type P_Arch    = Array [1..MaxArchs, 1..4] Of TipoAr;
Type V         = Array [1..2] Of TVentana;
Type T_Filtro  = Array [0..6] Of Filt;

Var
   Filtrando  : Array[1..4] Of ShortInt; { Se esta usando el filter ? }
   Filtro     : T_Filtro;                { Contiene los filtros de c/panel }
   AFiltrar   : String;                  { Cadena en el intro de Filtrar }

   SVars      : Boolean;       { Indica si se grabaran las vars con }
                               { DebeSalir }
   DirViejo   : String;        { Guarda el dir. despues de tocar Enter }
   Cambio     : Boolean;       { Si se necesita actualizar el listado }
   DebeSalir  : Boolean;       { Si se debea salir despues de una oper }
   VSeg       : Word;          { El segmento de Video }

   Pant       : ^TPantalla;    { Info de una Pantalla }
   PanDOS     : ^TPantalla;    { Info Pantalla del DOS }
   Vent       : ^V;            { Info de las ventanas }
   VentCont   : Byte;          { Contador de Ventana Act }

   Sel        : String;        { Cadena para - y + Seleccionar }
   ComandoDos : String;        { la linea de comandos de DOS }
   Cont       : Byte;          { Un Contador de uso publico }
   Cad        : String[10];

   NumPaneles : Byte;          { Numero de paneles }
	Pact       : Byte;          { Panel actual }
	PanActPri  : Byte;          { El panel acutal que no se debe imprimir }
                               { llamando a TodosListados }

   Ar         : ^P_Arch;
   Pa         : TipoPa;                             { Datos de los paneles }
   BDat       : Array [1..4, 1..4] Of TipoBDat;     { Datos  barra de Scr }
   BPos       : Array [1..4] Of Byte;               { Pos barra de Scroll }

   RutaEF     : String;    { Ruta desde donde se cargo el EF }

   SaveAttr   : AttrArr;   { Atributos de un archivo salvados }
   AttrCount  : Byte;      { Contador para poner Datos en SaveAttr }

   RutaLC     : String;    { Ruta + Linea de COmandos }

   PP_UTec    : Double;   { Contador del Protector de Pantallas }
   PP_Tiempo  : Double;   { Tiempo para activarse }

   NomEditor  : String;    { Nombre del editor }

   Error      : Boolean;    { IOResult <> 0 ? }
   NError     : Word;       { Numero del ultimo error }
   IniEnTD    : Boolean;    { Inicializar en TomarDatos ? }
   Pagina     : Integer;    { Pagina de la ayuda }
   PrimeraVez : Boolean;    { Primer vez o viene de bucle EF.EXE ?? }


Procedure CopiarDatosAr (P1, P2 : Byte);

Implementation

Procedure CopiarDatosAr (P1, P2 : Byte);
Var
   Cont : Integer;
Begin
   FOR Cont := 1 TO Pa[P1].Total DO
      Ar^[Cont, P2] := Ar^[Cont, P1];
End;

Begin
	GetDir (0, RutaEF);
   AttrCount := 1;
   VentCont  := 0;
   Error     := FALSE;
   NError    := 0;

   AFiltrar := '';
   Filtro[0].Max     := 1;

   Filtrando [1] := NO;
   Filtrando [2] := NO;
   Filtrando [3] := NO;
   Filtrando [4] := NO;

   Pa[1].Filter  := 1;
   Pa[2].Filter  := 1;
   Pa[3].Filter  := 1;
   Pa[4].Filter  := 1;

   Pa[1].Orden := Nombre;
   Pa[2].Orden := Nombre;
   Pa[3].Orden := Nombre;
   Pa[4].Orden := Nombre;

   Filtro[1].Max     := 1;
   Filtro[1].FStr[0] := '*.*';
   Filtro[1].FStr[1] := '*.*';

   Filtro[2].Max := 3;
   Filtro[2].FStr[0] := '[Ejec]';
   Filtro[2].FStr[1] := '*.exe';
   Filtro[2].FStr[2] := '*.com';
   Filtro[2].FStr[3] := '*.bat';

   Filtro[3].Max := 6;
   Filtro[3].FStr[0] := '[Graficos]';
   Filtro[3].FStr[1] := '*.gif';
   Filtro[3].FStr[2] := '*.pcx';
   Filtro[3].FStr[3] := '*.pic';
   Filtro[3].FStr[4] := '*.bmp';
   Filtro[3].FStr[5] := '*.jpg';
   Filtro[3].FStr[6] := '*.tif';

   Filtro[4].Max := 2;
   Filtro[4].FStr[0] := '[Texto]';
   Filtro[4].FStr[1] := '*.txt';
   Filtro[4].FStr[2] := '*.doc';

   Filtro[5].Max := 5;
   Filtro[5].FStr[0] := '[Sonido]';
   Filtro[5].FStr[1] := '*.snd';
   Filtro[5].FStr[2] := '*.wav';
   Filtro[5].FStr[3] := '*.voc';
   Filtro[5].FStr[4] := '*.mod';
   Filtro[5].FStr[5] := '*.mid';

   Filtro [Usuario].Max     := 1;
   Filtro [Usuario].FStr[0] := '[Pers]';
   Filtro [Usuario].FStr[1] := '';
End.