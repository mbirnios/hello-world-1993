Unit Globales;

Interface

CONST DirHome = 1; DirMas = 2; DirMenos = 3;
CONST Arriba = 1; Izquierda = 1; Abajo = 25; Derecha = 80;
CONST MaxLines = 150;
CONST MinRen = 2; MaxRen = 24; Maximo = MaxRen - MinRen + 1;
CONST PosiBar  = 54;
CONST LargoBar = 24;
CONST Bar      = '▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒';
CONST Texto = 1; Nomral = 2; Hex = 3;
CONST Cad64 = '                                                                ';

TYPE LF = Record
   L : Byte;
   F : Byte;
END;

TYPE ColoresMenu = Record
   BarraNormal,  HotKey,     HotKeyA,
	HotKeyI,      BarraItemA, BarraItemI,
	Normal,       ItemA,      ItemI,
	Borde : LF;
END;

TYPE ColoresListado = Record
   Borde, Normal, Titulos,
   ItemA, ItemI,  InsertInfo,
   InsertS, Insert: LF;
END;

TYPE ColoresVarios = Record
   FuncionNormal : LF;
END;

TYPE ColoresVentana = Record
   Borde, Normal, Titulos,
   ItemA, ItemI   : LF;
END;

Type Celda = Record
   Caracter : Byte;
   Atributo : Byte;
End;

Type DatosArchivo = Array [0..MaxLines] Of String;
Type AttrArr  = Array [1..15] Of Word;

Var
   RutaEF     : String;            { Ruta de EasyFile }
   Datos      : DatosArchivo;      { Datos del archivo en si }

   SeguirUpDn : Byte;              { Si se debe seguir bajando o subiendo }
                                   { en la vars. P, U ... (En PgUp, PgDn) }
   UpDn       : Byte;              { Cant. a seguir bajando o subiendo }
   DebeCargar : Boolean;           { Indica si se deben cargar + datos }
   Direccion  : Byte;              { En la q' se cargan mas datos }
   Up, Ab     : Byte;              { Variables usadas por Lee y Escribe }
   Iz, De     : Byte;              { Para automatizar }

   Pan        : Array [1..25, 1..80] Of Celda;   { Info de una Pantalla }

   CMenu      : ColoresMenu;         { Colores del menu }
   CLis       : ColoresListado;      { Colores del listado del panel }
   CVarios    : ColoresVarios;       { Colores de varias cosas }
   CVen       : ColoresVentana;      { Colores de las ventanas }

   Col        : Byte;                { Columna actual }
   Linea      : LongInt;             { Linea actual }

   Nombre     : String[12];          { Nombre del archivo viendo }
   Tamanio    : LongInt;             { Tamanio del archivo }
   ARchivo    : Text;                { ARchivo que se esta viendo }
   Total      : LongInt;             { Total de lineas }
   Primero    : Byte;                { Primera linea visualizada del vec }
   Ultimo     : Byte;                { Ultima  linea visualizada del vec }

   PrimerLinea : LongInt;            { Primera linea visualizada }
   UltimaLinea : LongInt;            { Ultima linea visualizada }

   Modo        : Byte;               { Texto, Normal, Hex }

   ABuscar     : String;             { Cadena a buscar }
   UltEnc      : LongInt;            { Linea de la ult. busqueda exitosa }
   NoHayMas    : Boolean;            { Hay mas datos con esa descripcion ? }

   SaveAttr   : AttrArr;   { Atributos de un archivo salvados }
   AttrCount  : Byte;      { Contador para poner Datos en SaveAttr }

Implementation
Begin
	AttrCount := 0;
End.