{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌────────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░ Unit      : UTILES                                                 ░▓▓▓}
{▓▓▓░ Autor     : Mariano Nicolas Birnios                                ░▓▓▓}
{▓▓▓░ Contenido : Procedimientos y funciones para AgenDesk.              ░▓▓▓}
{▓▓▓└────────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{$F+} {$N+} {$I-}
Unit Utiles;

{$L OBJS\P_CALEND.OBJ}
{$L OBJS\P_CALC.OBJ}

Interface

Uses Crt, Dos;

{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Const MaximoI = 8;
Const MaximoS = 27;

Const Bold    = 0;
Const Simple  = 1;
Const Doble   = 2;
Const Mixto1  = 3;
Const Mixto2  = 4;
Const Mixto3  = 5;
Const Mixto4  = 6;
Const AnchoS  = 7;
Const AnchoD  = 8;
Const AnchoM1 = 9;
Const AnchoM2 = 10;
Const AnchoM3 = 11;
Const AnchoM4 = 12;

Const CarUne  : Array [1..12, 1..2] Of Char = (('├','┤'),('╟','╢'),('╟','╢'),('├','┤'),('╟','┤'),('├','╢'),
                                               ('├','┤'),('╟','╢'),('╟','╢'),('├','┤'),('╟','┤'),('├','╢'));

Const SeparaMenu   = 4;          { Separacion entre menues }
Const ComLineaMenu = 1;          { Comienzo linea menu     }
Const FinLineaMenu = 80;         { Fin Linea Menu          }
Const MaximoMenu   = 6;          { Maximos de menues       }
Const MaximoItem   = 7;          { Maximo de Items p/menu  }
Const MaximoLargoI = 17;         { Maximo Largo Item       }
Const MaximoLargoN = 13;         { Maximo Largo Menu       }
Const MenuRen      = 8;          { Renglon del menu        }
Const Normal       = 1;          { Tipo Normal             }
Const Ultimo       = 2;          { Tipo Ultimo             }
Const On           = 1;          { Estado = On             }
Const Off          = 2;          { Estado = Off            }

Const	LetraCad = 11;    { Color de letra de la cadena.    }
Const	FondoCad = 3;     { Color de fondo de la cadena.    }
Const	LetraOp  = 11;    { Color de letra del operando.    }
Const	FondoOp  = 3;     { Color de fondo del operando.    }
Const	TamCalc  = 11;    { Tamaño de la cadena a imprimir. }
Const	RowCad   = 10;    { Renglón para imprimir cadena.   }
Const	ColCad   = 41;    { Columna para imprimir cadena.   }
Const	RowOp    = 10;    { Renglón para imprimir operando. }
Const	ColOp    = 53;    { Columna para imprimir operando. }

Const MaximoTextos = 5;
Const SinPausa = 2;
Const Pregunta = 3;
Const Separacion = 2;

Const F1 = 59;
Const F2 = 60;
Const F3 = 61;
Const F4 = 62;
Const F5 = 63;

Const MaximoVentanas = 7;

Type T_RGB = Record
   R : Byte;
   G : Byte;
   B : Byte;
End;

Type T_PTexto = Array [0..15] Of T_RGB;

Type T_Textos   =  Array [1..150] Of String[80];
Type T_p_Textos = ^T_Textos;

Type T_Color = Record
   L : Byte;
   F : Byte;
End;

Type T_Mensaje = Record
	Titulo  : String;
   CTitulo : T_Color;
   CCuadro : T_Color;
	CTexto  : T_Color;
   CItems  : T_Color;
   Dev     : Byte;
   CentroH : Byte;
   CentroV : Byte;
   Espera  : Double;
End;

Type T_Cadena = Array [1..MaximoTextos] Of String [80];
Type T_Texto  = Array [1..MaximoTextos] Of String [80];

Type T_Celda = Record
   Caracter : Byte;
   Atributo : Byte;
End;
Type T_Pantalla = Array [1..25, 1..80] Of T_Celda;
Type T_Capa = Record
   Dato      : T_Pantalla;
   Arriba    : Byte;
   Abajo     : Byte;
   Izquierda : Byte;
   Derecha   : Byte;
End;
Type P_Pantalla = Array [1..MaximoVentanas] Of ^T_Capa;

Type T_Items = Array [1..MaximoI] Of String [MaximoS];

Type T_ColorM = Record
   Cuadro : T_Color;
   Item   : T_Color;
   ItemA  : T_Color;
   Letra  : T_Color;
   LetraA : T_Color;
   Titulo : T_Color;
End;

Type T_VB = Record
   Cuadro : T_Color;
   TItulo : T_Color;
End;

Type T_ProcDT = Procedure;

Type T_MM = Record
   CItem      : T_Color;
   CItemA     : T_Color;
   CLetra     : T_Color;
   CLetraA    : T_Color;
   CSombra    : T_Color;
   Sombra     : Boolean;
   Separacion : Byte;
   CentroH    : Byte;
End;

Type T_HotKey = Record
   Especial : Boolean;
   Tecla    : Char;
End;

Type T_Columna = Record
   I : Byte;
   D : Byte;
End;

Const MaxDato   = 800;
Const MaxBloque = 5;

Const OfsLo = 39;
Const OfsHi = 40;

Type T_UnDato     = String [79];
Type T_Bloque     = Array [1..MaxDato] of T_UnDato;
Type T_Bloques    = Array [1..MaxBloque] Of ^T_Bloque;

Type T_Bus = Record
   X   : Byte;
   Y   : Byte;
   Max : Byte;
   Cad : String;
   L   : Byte;
   F   : Byte;
End;


Type T_L = Record
   R1     : Integer;
   R2     : Integer;
   C1     : Integer;
   C2     : Integer;
   Letra  : Byte;
   Fondo  : Byte;
   LetraA : Byte;
   FondoA : Byte;
   Bus    : T_Bus;
End;

Type T_Porc = Record
	Hecho   : T_Color;
   NoHecho : T_Color;
   CHecho  : Char;
   CNHecho : Char;
End;

Type T_Menu = Record
   MaxMenu    : Byte;
   CSombra    : Byte;
   Sombra     : Boolean;
   Tipo       : Array [1..MaximoMenu] Of Byte;
   Columna    : Array [0..MaximoMenu] Of T_Columna;
   BarraCol   : Array [0..MaximoMenu] Of T_Columna;
   Maximo     : Array [1..MaximoMenu] Of Byte;
   Nombre     : Array [0..MaximoMenu] Of String [MaximoLargoN];
   Item       : Array [1..MaximoMenu, 1..MaximoItem] Of String [MaximoLargoI];
   HotKey     : Array [1..MaximoMenu, 1..MaximoItem] Of T_HotKey;
   TSens      : Array [1..MaximoMenu, 0..MaximoItem] Of Byte;
   Ayudas     : Array [1..MaximoMenu, 0..MaximoItem] Of String[38];
   Cuadro     : Byte;
   CCuadro    : T_Color;
   CItem      : T_Color;
   CItemA     : T_Color;
   CItemHT    : T_Color;
   CItemHTA   : T_Color;
   CBarraHT   : T_Color;
   CBarraHTA  : T_Color;
   CBarra     : T_Color;
   CBarraA    : T_Color;
End;

Type T_IntroDevs = Array [1..10] Of Char;

{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Procedure Cls;
Procedure Color          (Letra, Fondo : Byte);
Procedure BrilloOn;
Procedure BrilloOff;
Procedure RowCol         (Linea, Columna : Byte; Cadena : String);
Procedure MostrarOBJ     (Linea, Columna: Byte; S, O : Word);
Procedure VentanaBold (Titulo : String; L1, C1, L2, C2 : Byte; Expl : Boolean);
Procedure Centrar (Linea, Columna : Byte; Cadena : String);
Function  ColorLF (Letra, Fondo : Byte) : Byte;
Function  ColorLetras (AttrColor : Byte) : Byte;
Function  ColorFondo (AttrColor : Byte) : Byte;
Function  ColorInverso (Color : Byte) : Byte;
Function  LeeTecla   (Var Tec : Char) : Boolean;
Procedure LBuffer;
Function  CrearMenu (Titulo : String; L1, C1 : Byte; Var Dev : Byte) : Byte;
Procedure Tab (Columna : Byte);
Procedure CursorOn;
Procedure CursorOff;
Procedure SalvarCursor;
Procedure RecuperarCursor;
Procedure Recuadro (Arriba, Izquierda, Abajo, Derecha : Byte; Tipo : Byte);
Procedure MensajeAyuda (Texto : String);
Procedure WaitRetrace;
Procedure ImpAMem (Linea, Columna : Byte; Cadena : String);
Function  Intro (Max, Linea, Columna : Byte; Formato : String; Var Salida : String) : Byte;
Function  IntroCTipo (Linea, Columna : Byte; Formato : String; Var Salida : String) : Byte;
Procedure Lee          (R1, C1, R2, C2 : Byte; Var Vector : T_Pantalla);
Procedure Escribe      (R1, C1, R2, C2 : Byte; Vector : T_Pantalla);
Procedure Llenar (R1, C1, R2, C2 : Byte; Caracter : Char; Atributo : Byte);
Procedure Mensaje     (Linea : Byte; Texto : String; Modo : Byte);
Procedure MensajePreg (Linea : Byte; Texto, o1, o2, o3, o4 : String);
Function  MiniMenu (Linea, Columna : Byte; o1, o2, o3, o4 : String) : Byte;
Procedure Beep (Numero : Byte);
Procedure Pause;
Procedure NoHaceNada;
Procedure Espera (Tiempo : Double);
Function  Timer : Double;
Procedure SetearColor    (NColor, R, G, B : Byte);
Procedure GetPaleta      (Var P : T_PTexto);
Procedure SetPaleta      (P : T_PTexto);
Function  FadeTextoOut (Retardo : Integer) : Boolean;
Procedure PaletaACero;
Procedure BarraMenu       (MenuActual : Byte);
Procedure NuevoMenu       (Nombre : String);
Procedure NuevoItem       (NMenu : Byte; Nombre : String; HotKey : Char; Esp : Boolean);
Procedure InitMenu;
Procedure ActivarMenu (MA, Estado : Byte);
Procedure CheckLogica (Var Unidad : Byte);

Function  CentrarEnCadena (Original : String; ACentrar : String) : String;
Function  St           (Cantidad : Byte; Caracter : String): String;
Function  Space        (Cantidad : Byte) : String;
Function  UCase        (Cadena : String) : String;
Function  LCase        (Cadena : String) : String;
Function  RTrim        (Cadena : String) : String;
Function  LTrim        (Cadena : String) : String;
Function  LRTrim       (Cadena : String) : String;
Function  Left         (Cadena : String; Cantidad : Byte) : String;
Function  Rigth        (Cadena : String; Cantidad : Byte) : String;
Procedure BackSpace    (Var Cadena : String);
Function  FormatoNro   (Separador : Char; Numero : LongInt) : String;
Function  NumAStr      (Numero : LongInt; Largo : Byte) : String;
Procedure AcortarCTel (Var Telefono : String);
Function  DiaSemana (Dia, Mes: Byte; Anno: Word): Byte;

Procedure PrintXY      (Linea, Columna, L, F : Byte; Cadena : String);
Function  TArchivo     (Archivo : PathStr) : LongInt;
Function  Encriptar    (Texto : String) : String;
Function  DesEncriptar (Texto : String) : String;
Procedure FechaHora1;
Procedure FechaHora2;
Procedure LimpiarPTrabajo;
Function  DifFecha (F1, F2: String): Longint;           {--/--}
Function  DiaMesVal (Fecha : String) : Integer;         {--/--}
Function  DiaMesValA : Integer;
Procedure CheckFecha (Var Cadena : String);             {--/--}
Function  FechaHoy: String;                             {--/--/--}
Function  VerFecha (Var Cadena : String; Cuando : Byte) : Boolean;
Function  CheckDiaSemana (DiaStr : String) : Boolean;

Procedure ListadoTexto (R1, C1, R2, C2 : Byte; Datos : T_p_Textos; T : Integer);
Procedure LiberarDatosLR;
Function  ListadoRAM (Var A, T, xP, xU, xR : Integer) : Byte;
Procedure ImprimeItemsRAM (A, T, P, U : Integer);
Function  GetDatoL (A : Integer) : String;
Procedure PutDatoL (A : Integer; Dato : T_UnDato);
Procedure TecAbajo     (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Procedure TecArriba    (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Procedure TecPgUp      (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Procedure TecPgDn      (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Procedure TecHome      (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Procedure TecEnd       (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Function  Porcentaje (Linea, Columna, Largo, Actual, Total : LongInt) : Byte;
Procedure LlenarColor (R1, C1, R2, C2, ColorAttr : Byte);
Function  Existe (Archivo : PathStr): Boolean;

Procedure ActualizaTimer;
Procedure Almanaque;
Procedure Calculadora;
Procedure SalvaPantallas;

{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Const SegundosSS = 60;

Var
   Items         : ^T_Items;
   ColorM        : ^T_ColorM;
   VB            : ^T_VB;
   VSeg          : Word;
   Especial      : Boolean;
   Tec           : Char;
	Proc1         : T_ProcDT;
	Proc2         : T_ProcDT;
   Proc3         : T_ProcDT;
	ProcD         : T_ProcDT;
	ProcF1        : T_ProcDT;
   ProcF2        : T_ProcDT;
   ProcF3        : T_ProcDT;
   Pant          : T_Pantalla;
   FuncA         : Byte;
   FuncB         : Byte;
   FuncC         : Byte;
   FuncD         : Byte;
   FuncE         : Byte;
   FuncF         : Byte;
   M             : ^T_Mensaje;
   T             : ^T_Texto;
   C             : ^T_Cadena;
   MM            : ^T_MM;
   Menu          : ^T_Menu;
   RSombra       : Boolean;
   CRSombra      : Byte;
   IntroDevs     : T_IntroDevs;
   CambioTecs    : Boolean;
   L             : ^T_L;
   DatosLR       : T_Bloques;
   Porc          : ^T_Porc;
   MensajeAyudaX : Byte;
   UltimaTec     : Double;              { Para el salva pantalla }

   Result        : String[TamCalc];     { Guarda el resultado de la última operación. }
   Cadena        : String[TamCalc];		{ Datos que se ingresan en la calculadora.    }
	Operando1     : String[TamCalc];      { Guarda el primer operando a calcular.       }
	Operando2     : String[TamCalc];      { Guarda el segundo operando a calcular.      }
   Operacion     : Char;        { Almacena la operación a realizar.           }
   OpActual      : Byte;        { Indica el operando a asignar (1/2).         }
   ReDrawMenu    : Boolean;

Var
   AyudaT : String;
   AyudaC : Integer;
   AyudaF : Integer;


Implementation
Procedure P_Calc;   External;
Procedure P_Calend; External;

Type T_TeclaR = Array [1..4] Of Byte;
Type T_OpStr  = Array [1..4] Of String;

Type T_DatosCursor = Record
	DL : Byte;                  { Columna del cursor             }
	DH : Byte;                  { Linea del cursor               }
	CH : Byte;                  { Comienzo de cursor en vertical }
	CL : Byte;                  { Fin del cursor en vertical     }
End;

Const Mays   = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
Const Mins   = 'abcdefghijklmnopqrstuvwxyz';
Const Nums   = '0123456789';
Const Esp    = ' ';
Const Otros  = 'áéóíúºÑñ~!@#$%^&*()_+-=`/*-\|?":{}[]<>.,;';
Const Espacios = '                                                                                   ';
Const Asteriscos = '***********************************************';

Const
   Caracter : Array [0..12, 1..8] of Char = (('█','▀','█','█','█','▄', '█','█'),
	                                          ('┌','─','┐','│','┘','─', '└','│'),
	                                          ('╔','═','╗','║','╝','═', '╚','║'),
                                             ('╓','─','╖','║','╜','─', '╙','║'),
                                             ('╒','═','╕','│','╛','═', '╘','│'),
                                             ('╔','═','╕','│','┘','─', '╙','║'),
                                             ('┌','─','╖','║','╝','═', '╘','│'),

                                             ('┌','─','┐','│','┘','─', '└','│'),
	                                          ('╔','═','╗','║','╝','═', '╚','║'),
                                             ('╓','─','╖','║','╜','─', '╙','║'),
                                             ('╒','═','╕','│','╛','═', '╘','│'),
                                             ('╔','═','╕','│','┘','─', '╙','║'),
                                             ('┌','─','╖','║','╝','═', '╘','│'));

Type T_LetrasS = Array [1..MaximoI] Of Byte;

Var
   DatosCursor   : ^T_DatosCursor;
   Regs          : Registers;
   Brillo        : Boolean;
   Pantalla      : P_Pantalla;
   PantCont      : Byte;
   DatosPantalla : ^T_Pantalla;
   ItemActual    : Byte;
   MenuActual    : Byte;
   PantallaM     : ^T_Pantalla;   { Pantalla donde se hacen los cuadritos }
                                  { de los menues. (MenuRen + 1)          }

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .LlenarColor.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LlenarColor (R1, C1, R2, C2, ColorAttr : Byte);
Var
   R, C : Byte;

Begin
   For R := R1 to R2 do
      For C := C1 to C2 do
         Mem [VSeg : ((R - 1) * 160) + (C - 1) * 2 + 1] := ColorAttr;
End;

{-------------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .FechaHoy.                            ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{-------------------------------------------------------------------------}
Function FechaHoy: String;
Var
	Dia, Mes, Ano, Dow: Word;
	D, M, A: String;
Begin
	GetDate (Ano, Mes, Dia, Dow);
	Str (Dia, D); IF Length (D) = 1 Then D := '0' + D;
	Str (Mes, M); IF Length (M) = 1 Then M := '0' + M;
	Str (Ano, A);
	FechaHoy := D + '/' + M + '/' + A;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .DiaMesValA.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function DiaMesValA : Integer;
Var
   x, M, D    : Word;
   MStr, DStr : String[2];

Begin
   GetDate (x, M, D, x);

   Str (M, MStr); IF Length (MStr) = 1 Then MStr := '0' + MStr;
   Str (D, DStr); IF Length (DStr) = 1 Then DStr := '0' + DStr;

   DiaMesValA := DiaMesVal (DStr + '/' + MStr);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .DiaMesVal.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function DiaMesVal (Fecha : String) : Integer;         {--/--}
Var
   DStr   : String[2];
   MStr   : String[2];
   ValStr : String[4];
   Valor  : Integer;
   Codigo : Integer;

Begin
   DStr   := Copy (Fecha, Pos ('/', Fecha) - 2, 2);
   MStr   := Copy (Fecha, Pos ('/', Fecha) + 1, 2);
   ValStr := MStr + DStr;

   Val (ValStr, Valor, Codigo);

   DiaMesVal := Valor;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .VerFecha.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function VerFecha (Var Cadena : String; Cuando : Byte) : Boolean;
Var
   FechaHoy : String[10];
   FechaReg : String[10];
   DiaHStr  : String[2];
   MesHStr  : String[2];
   DiaH     : Word;
   MesH     : Word;
   AnioStr  : String[4];
   x        : Word;

Begin
   VerFecha := FALSE;

  { Cargo la fecha de hoy en --/-- }

   GetDate (x, MesH, DiaH, x);
   Str (DiaH, DiaHStr);
	IF Length (DiaHStr) = 1 Then DiaHStr := '0' + DiaHStr;
   Str (MesH, MesHStr);
	IF Length (MesHStr) = 1 Then MesHStr := '0' + MesHStr;
   FechaHoy := DiaHStr + '/' + MesHStr;

  { Cargo la fecha del registro en --/-- }

   IF Length (Cadena) = 2 Then
      Begin
         FechaReg := Cadena + '/' + MesHStr;
      End
   else
	   FechaReg := Copy (Cadena, Length (Cadena) - 4, 255);

   Str (x, AnioStr);
   FechaHoy := FechaHoy + '/' + AnioStr;

   IF DiaMesVal (FechaHoy) > DiaMesVal (FechaReg) Then
      Begin
         Str (x + 1, AnioStr);
		   FechaReg := FechaReg + '/' + AnioStr;
      End
   else
      FechaReg := FechaReg + '/' + AnioStr;


   IF DifFecha (FechaHoy, FechaReg) = Cuando Then
	   Begin
		   VerFecha := TRUE;
         IF Cuando = 0 Then Cadena := 'HOY';
         IF Cuando = 1 Then Cadena := 'MAÑANA';
         IF Cuando = 2 Then Cadena := 'Pasado Mañana';
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .CheckDiaSemana.                      ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function CheckDiaSemana (DiaStr : String) : Boolean;
Var
   DiaHoy  : Word;
   x       : Word;

Begin
   CheckDiaSemana := FALSE;
   GetDate (x, x, x, DiaHoy);

   IF (DiaHoy = 0) and (DiaStr = 'Domingo')   Then CheckDiaSemana := TRUE;
   IF (DiaHoy = 1) and (DiaStr = 'Lunes')     Then CheckDiaSemana := TRUE;
   IF (DiaHoy = 2) and (DiaStr = 'Martes')    Then CheckDiaSemana := TRUE;
   IF (DiaHoy = 3) and (DiaStr = 'Miércoles') Then CheckDiaSemana := TRUE;
   IF (DiaHoy = 4) and (DiaStr = 'Jueves')    Then CheckDiaSemana := TRUE;
   IF (DiaHoy = 5) and (DiaStr = 'Viernes')   Then CheckDiaSemana := TRUE;
   IF (DiaHoy = 6) and (DiaStr = 'Sábado')    Then CheckDiaSemana := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .CheckFecha.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CheckFecha (Var Cadena : String);
Var
   Dia, Mes   : Word;
   Codigo     : Integer;
   DStr, MStr : String[2];

Begin
   { Devuelve si la fecha (--/--) es valida, y le agrega los 0s }

   IF Cadena = '' Then Exit;

   Val (LRTrim (Copy (Cadena, 1, 2)), Dia, Codigo);
   Val (LRTrim (Copy (Cadena, 4, 2)), Mes, Codigo);

   IF (Mes = 0) or (Mes > 12) or (Dia = 0) or (Dia > 31) Then
      Begin
         Cadena := '';
         Exit;
      End
   else
      Begin
		   Str (Dia, DStr); IF Length (DStr) = 1 Then DStr := '0' + DStr;
         Str (Mes, MStr); IF Length (MStr) = 1 Then MStr := '0' + MStr;
         Cadena := DStr + '/' + MStr;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .DiasMes.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function DiasMes (Mes: Byte; Anno: Word): Byte;
Begin
	Case Mes Of
   	1, 3, 5, 7, 8, 10, 12: DiasMes := 31;
      4, 6, 9, 11: DiasMes := 30;
      2: Begin
         	IF (Anno MOD 4 = 0) AND (Anno MOD 100 <> 0) OR (Anno MOD 400 = 0) Then
            	DiasMes := 29
            Else
            	DiasMes := 28;
	      End;
	End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .DiasAnno.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function DiasAnno (Anno: Word): Word;
Begin
	IF (Anno MOD 4 = 0) AND (Anno MOD 100 <> 0) OR (Anno MOD 400 = 0) THEN
   	DiasAnno := 366
	ELSE
   	DiasAnno := 365;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .DifFecha.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function DifFecha (F1, F2: String): Longint;
Var
	Cont   : Word;
   Total  : Longint;
	Codigo : Integer;
   difDia : Longint;
   difMes : Longint;
   difAno : Longint;
   M1, M2 : Byte;
   D1, D2 : Byte;
	A1, A2 : Word;

Begin
	Val (Copy (F1, 1, 2), D1, Codigo);
	Val (Copy (F2, 1, 2), D2, Codigo);
	Val (Copy (F1, 4, 2), M1, Codigo);
	Val (Copy (F2, 4, 2), M2, Codigo);
	Val (Copy (F1, 7, 4), A1, Codigo);
	Val (Copy (F2, 7, 4), A2, Codigo);

	IF D2 < D1 Then
      Begin
	   	DifDia := DiasMes (M1, A1) - D1 + D2;
   	   IF M1 < 12 Then Inc (M1)
      	ELSE Begin M1 := 1; Inc (A1); End;
      End
   ELSE
   	DifDia := D2 - D1;

   IF M2 < M1 Then
		Begin DifMes := 12 - M1 + M2; Inc (A1); End
   ELSE
		DifMes := M2 - M1;

   Total := 0;
   DifAno := A2 - A1;

   IF DifMes <> 0 Then
      Begin
   		IF M1 < M2 Then
      		For Cont := M1 TO (M2-1) DO Total := Total + DiasMes (Cont, A1)
      	ELSE
         	Begin
      			For Cont := M1 TO 12 DO	Total := Total + DiasMes (Cont, A1);
      			For Cont := 1 TO (M2-1) DO
						Total := Total + DiasMes (Cont, A1+1);
         	End;
   		DifMes := Total;
			Total := 0;
      End;

	IF DifAno <> 0 Then
      Begin
			For Cont := A1 TO (A2 - 1) DO Total := Total + DiasAnno (Cont);
         IF (DiasAnno (A2) = 366) AND (M2 > 2) Then Inc (Total);
   		IF (DiasAnno (A1) = 366) AND (M1 > 2) THEN Dec (Total);
      	DifAno := Total;
      End;

	DifFecha := DifDia + DifMes + DifAno;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .DiaSemana.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function DiaSemana (Dia, Mes: Byte; Anno: Word): Byte;
Var
	Aux: Byte;
Begin
	IF Mes <=2 Then
   	Begin
      	Mes := Mes + 12;
         Dec (anno);
      End;

	Aux := (Dia + 2 * Mes + 3 * (Mes + 1) Div 5 + Anno + Anno
			  Div 4 - Anno Div 100 + Anno Div 400 + 2) MOD 7;

	IF Aux = 0 Then Aux := 7;
   DiaSemana := Aux;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Calenadario.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Calendario (Row, Col, C1, C2, C3, C4, ancho, Mes: Byte;
							Anno: Word; Cadena: String);
Var
   x, hoy : Byte;
Begin
   Color (6, 7);
	GotoXY (Col - 1,Row); Write ('▐');
	GotoXY (Col + Length (Cadena), Row); Write ('▌');
   Color (C1, C2);
	GotoXY (Col,Row);
	Write (Cadena);
	Color (C3, C4);
	Inc (Row);

   For x := 1 TO DiasMes (Mes, Anno) DO
   	Begin
			hoy := DiaSemana (x, Mes, Anno);
         GotoXY ((ancho * hoy) + Col - ancho, Row);
         IF x < 10 Then GotoXY (WhereX + 1, WhereY);
      	Write (x);
         IF hoy = 7 Then Inc (Row);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Almamaque.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Almanaque;
Var
   Pant    : T_Pantalla;
   Cadena  : String;
	A,M,D,Z : Word;
   TAAnt   : Byte;
   RSAnt   : Boolean;

Begin
   AyudaT := 'Almanaque';
   AyudaC := 277;
   AyudaF := 279;

   ProcF2 := NoHaceNada;
   ProcF3 := NoHaceNada;

   SalvarCursor;
   CursorOff;

   RSAnt := RSombra;
   TAAnt := TextAttr;
   Lee (1, 1, 25, 80, Pant);
   RSombra := FALSE;

   GetDate (A, M, D, Z);
   Cadena := 'Do Lu Ma Mi Ju Vi Sa';

   MostrarOBJ (6, 0, Seg (P_Calend), Ofs (P_Calend));
   Color (1, 7);
   Recuadro (8, 1, 25, 80, Mixto1);

   Color (1, 3);
   RowCol (9,  6, '        Enero       ');
   RowCol (9, 31, '       Febrero      ');
   RowCol (9, 56, '        Marzo       ');
   RowCol (17, 6, '        Abril       ');
   RowCol (17,31, '        Mayo        ');
   RowCol (17,56, '        Junio       ');
	Calendario (10, 06, 15, 6, 1, 7, 3, 01, A, Cadena);
   Calendario (10, 31, 15, 6, 1, 7, 3, 02, A, Cadena);
   Calendario (10, 56, 15, 6, 1, 7, 3, 03, A, Cadena);
   Calendario (18, 06, 15, 6, 1, 7, 3, 04, A, Cadena);
   Calendario (18, 31, 15, 6, 1, 7, 3, 05, A, Cadena);
   Calendario (18, 56, 15, 6, 1, 7, 3, 06, A, Cadena);

   Pause;

   MostrarOBJ (6, 0, Seg (P_Calend), Ofs (P_Calend));
   Color (1, 3);
   RowCol ( 9, 6, '        Julio       ');
   RowCol ( 9,31, '       Agosto       ');
   RowCol ( 9,56, '      Septiembre    ');
   RowCol (17, 6, '       Octubre      ');
   RowCol (17,31, '      Noviembre     ');
   RowCol (17,56, '      Diciembre     ');
   Calendario (10, 06, 15, 6, 1, 7, 3, 07, A, Cadena);
   Calendario (10, 31, 15, 6, 1, 7, 3, 08, A, Cadena);
   Calendario (10, 56, 15, 6, 1, 7, 3, 09, A, Cadena);
   Calendario (18, 06, 15, 6, 1, 7, 3, 10, A, Cadena);
   Calendario (18, 31, 15, 6, 1, 7, 3, 11, A, Cadena);
   Calendario (18, 56, 15, 6, 1, 7, 3, 12, A, Cadena);

   Pause;
   Escribe (1, 1, 25, 80, Pant);

   TextAttr := TAAnt;
   RSombra  := RSAnt;
   RecuperarCursor;
   ProcF2 := Almanaque;
   ProcF3 := Calculadora;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .ActualizaTimer.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ActualizaTimer;
Begin
   UltimaTec := Timer;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .SalvaPantallas.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Const LargoV = 25;
Type T_XY = Record
   X : Byte;
   Y : Byte;
End;

Procedure SalvaPantallas;
Var
   Vibora  : Array [1..LargoV] of T_XY;
   Cont    : Byte;
   DirX    : ShortInt;
   DirY    : ShortInt;
   DirYA   : ShortInt;
   DirXA   : ShortInt;
   Ran     : ShortInt;
   P       : T_PTexto;
   Pant    : T_Pantalla;
   SalvaTA : Byte;

Begin
   IF Timer - UltimaTec < SegundosSS Then Exit;

   SalvaTA := TextAttr;
   SalvarCursor;
   CursorOff;

   Lee (1, 1, 25, 80, Pant);
   GetPaleta (P);

   IF not FadeTextoOut (0) Then
      Begin
         SetPaleta (P);
         RecuperarCursor;
         UltimaTec := Timer;               { Para que vuelva a contra de 0 }
         LBuffer;
         TextAttr := SalvaTA;
         Exit;
      End;

   FillChar (Ptr (VSeg, 0)^, 4000, 0);
   SetPaleta (P);

   DirX := +1;
   DirY := 0;

   For Cont := 1 to LargoV do
      Begin
         Vibora [Cont].X := 10 + Cont;
         Vibora [Cont].Y := 24;
      End;

   Repeat
      For Cont := 1 to LargoV do
         Begin
            Mem [VSeg : Vibora [Cont].Y * 160 + Vibora [Cont].X * 2]     := Ord ('°');
            Mem [VSeg : Vibora [Cont].Y * 160 + Vibora [Cont].X * 2 + 1] := Random (7) + 8 + 1;
         End;

      Mem [VSeg : Vibora [1].Y * 160 + Vibora [1].X * 2]     := 0;
      Mem [VSeg : Vibora [1].Y * 160 + Vibora [1].X * 2 + 1] := 0;

      For Cont := 1 to (LargoV - 1) do
         Vibora [Cont] := Vibora [Cont + 1];

      Ran := Random (3);
      Dec (Ran);

     IF Ran = 1 Then
         Begin
            IF DirX <> -1 Then DirX := 1;
         End;
      IF Ran = -1 Then
         Begin
            IF DirX <> 1 Then DirX := -1;
         End;
      IF Ran = 0 Then DirX := 0;
      IF Vibora [LargoV].X = 79 Then
         Begin
            Ran := Random (2);
            Dec (Ran);
            DirX := Ran;
         End;
      IF Vibora [LargoV].X = 0 Then
         Begin
            Ran := Random (2);
            DirX := Ran;
         End;

		Ran := Random (3);
	   Dec (Ran);
      IF Ran = 1 Then
         Begin
            IF DirY <> -1 Then DirY := 1;
         End;
      IF Ran = -1 Then
         Begin
            IF DirY <> 1 Then DirY := -1;
         End;
      IF Ran = 0 Then DirY := 0;
      IF Vibora [LargoV].Y = 24 Then
         Begin
            Ran := Random (2);
            Dec (Ran);
            DirY := Ran;
         End;
      IF Vibora [LargoV].Y = 0 Then
         Begin
            Ran := Random (2);
            DirY := Ran;
	      End;

      Vibora [LargoV].X := Vibora [LargoV].X + DirX;
      Vibora [LargoV].Y := Vibora [LargoV].Y + DirY;

      WaitRetrace;
   Until KeyPressed;

   Escribe (1, 1, 25, 80, Pant);
	RecuperarCursor;

   UltimaTec := Timer;               { Para que vuelva a contra de 0 }
   LBuffer;
   TextAttr := SalvaTA;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .ImpAMem.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImpAMem (Linea, Columna : Byte; Cadena : String);
Var
	Contador : Byte;
Begin
	For Contador := 1 TO Length (Cadena) Do
   	Begin
		   Mem [VSeg : ((Linea - 1) * 160) + ((Columna - 1) * 2) + ((Contador-1) * 2)]   := Ord (Cadena [Contador]);
      	Mem [VSeg : ((Linea - 1) * 160) + ((Columna - 1) * 2) + ((Contador-1) * 2)+1] := TextAttr;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .CursorOn.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CursorOn;
Begin
	Regs.AH := $01;            { Funcion $01 de la Int $10     }
	Regs.CH := $06;            { Seteo las opciones del cursor }
	Regs.CL := $07;            { para hacerlo visible.         }
	Intr ($10, Regs);          { Llama a la interrupcion $10   }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .CursorOff.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CursorOff;
Begin
	Regs.AH := $01;            { Funcion $01 de la Int $10 }
	Regs.CH := $20;            { Seteo las opciones del    }
	Regs.CL := $20;            { Cursor para ocultarlo.    }
	Intr ($10, Regs);          { Llama a la Int $10        }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .SalvarCursor.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SalvarCursor;
Begin
   Regs.AH := $03;
	Regs.BH := 0;                   { Obtiene los datos del cursor }
   Intr ($10, Regs);               { Interrupcion $10 funcion $03 }

	DatosCursor^.DH := Regs.DH;    { Salva los datos en sus variables }
	DatosCursor^.DL := Regs.DL;    { correspondientes                 }
	DatosCursor^.CH := Regs.CH;
	DatosCursor^.CL := Regs.CL;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                     .RecuperarCursor.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure RecuperarCursor;
Begin
   Regs.AH := $02;                 { Recupera la posicion }
   Regs.DH := DatosCursor^.DH;
   Regs.DL := DatosCursor^.DL;
   Intr ($10, Regs);

	Regs.AH := $01;
	Regs.CH := DatosCursor^.CH;      { Recupera los datos }
	Regs.CL := DatosCursor^.CL;
	Intr ($10, Regs);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .ColorLF.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function ColorLF (Letra, Fondo : Byte) : Byte;
Begin
   ColorLF := (Fondo * 16) or Letra;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .RowCol.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure RowCol (Linea, Columna : Byte; Cadena : String);
Begin
	GotoXY (Columna, Linea); Write (Cadena);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Cls.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Cls;
Begin
	TextAttr := 7;          { Para que despeje en los colores Default }
	ClrScr;                 { del DOS.                                }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .BrilloOn.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure BrilloOn;
Var
	Reg : Registers;
Begin
   Reg.BX  := 0;       { Llamada a la Int $10, funcion $03, para setear }
   Brillo  := TRUE;    { el modo de Brillo en vez de colores titilantes }
	Reg.AX  := $1003;
   Intr ($10, Reg);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .BrilloOff.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure BrilloOff;
Var
	Reg : Registers;
Begin
   Reg.BX  := 1;        { Vuelve a llamar a la Int $10 funcion $03 }
   Brillo  := FALSE;    { y setea los colores titilantes en vez de }
	Reg.AX  := $1003;    { los de alta intensidad }
   Intr ($10, Reg);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Centrar.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Centrar (Linea, Columna : Byte; Cadena : String);
Begin
	GotoXY (Columna - Length (Cadena) div 2, Linea);
   Write  (Cadena);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Color.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Color (Letra, Fondo : Byte);
Begin
   { Si Brillo es TRUE y Fondo mayor que 7, sumar 16 a Letra para que }
   { se pueda hacer el cambio de colores.                             }

   IF (Brillo) and (Fondo > 7) Then Letra := Letra + 16;

	TextColor      (Letra);       { Cambia los colores }
	TextBackGround (Fondo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .ColorInverso.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function ColorInverso (Color : Byte) : Byte;
Begin
   ColorInverso := Color XOR 7;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .MostrarOBJ.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure MostrarOBJ (Linea, Columna: Byte; S, O : Word);
Const
   Depth = 4;
   Width = 6;

Var
   Contador : Byte;
   Lineas   : Byte;
   Columnas : Byte;

Begin
   Lineas   := Mem [S : O - Depth];
   Columnas := Mem [S : O - Width];

   For Contador := Linea to Linea + Lineas - 1 Do
      Move (Ptr (S, O + Columnas * 2 * (Contador - Linea))^, Ptr (VSeg, Contador * 160 + Columna * 2)^, Columnas * 2);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Llenar.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Llenar (R1, C1, R2, C2 : Byte; Caracter : Char; Atributo : Byte);
Var
   X, Y : byte;
   D    : word;

Begin
   For Y := R1 to R2 do
      For X := C1 to C2 do
         Begin
             D := ((Y - 1) * 80 + (X - 1)) * 2;
             Mem [VSeg : D]     := Ord (Caracter);
             Mem [VSeg : D + 1] := Atributo;
         End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .VentanaBold.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure VentanaBold (Titulo : String; L1, C1, L2, C2 : Byte; Expl : Boolean);
Var
   Contador : Byte;
   X1, Y1   : Byte;
   X2, Y2   : Byte;
   Xs, Ys   : Byte;
   ContWR   : Byte;

Begin
   Color (VB^.Cuadro.L, VB^.Cuadro.F);

   IF Expl Then
      Begin
			Xs := C2 - C1 + 1;
         Ys := L2 - L1 + 1;
         X1 := C1 + (Xs div 2);
         X2 := C2 - (Xs div 2);
         Y1 := L1 + (Ys div 2);
         Y2 := L2 - (Ys div 2);

         ContWR := 0;
         While not ((C1 = X1) and (C2 = X2) and (L1 = Y1) and (L2 = Y2)) do
            Begin
               Inc (ContWR);
               Recuadro (Y1, X1, Y2, X2, Bold);
               IF ContWR MOD 2 = 0 Then WaitRetrace;
               IF X1 <> C1 then Dec (X1);
               IF X2 <> C2 then Inc (X2);
               IF ContWR MOD 3 = 0 Then IF Y1 <> L1 then Dec (Y1);
               IF ContWR MOD 3 = 0 Then IF Y2 <> L2 then Inc (Y2);
            End;
      End;

   Llenar (L1, C1, L2, C2, ' ', ColorLF (VB^.Cuadro.L, VB^.Cuadro.F));
   Recuadro (L1, C1, L2, C2, Bold);

   For Contador := C1 + 1 to C2 - 1 do
      Begin
         Mem [VSeg : (L1 + 1) * 160 + ((Contador - 1) * 2)]     := Ord ('─');
         Mem [VSeg : (L1 + 1) * 160 + ((Contador - 1) * 2) + 1] := ColorLF (0, 7);
      End;

   Color (VB^.Titulo.L, VB^.Titulo.F);
   RowCol (L1 + 1, C1 + ((C2 - C1 + 1) div 2) - Length (Titulo) div 2, Titulo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .LeeTecla.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function LeeTecla (Var Tec : Char) : Boolean;
Var
	Reg : Registers;

Begin
	Tec := #0;
	Repeat
	   LeeTecla := FALSE;
	   Reg.AH := 6;             { Lea sin pausa }
	   Reg.DL := $FF;
	   Intr ($21, Reg);
		Proc1;
		Proc2;
      Proc3;
	Until Reg.Flags AND FZero = 0;

	Tec := Chr (Reg.AL);

	IF Reg.AL = 0 Then
		Begin
		   Reg.AH := 8;
		   Intr ($21, Reg);
		   Tec := Chr (Reg.AL);
			LeeTecla := TRUE;

         IF Tec = #59 Then ProcF1;
			IF Tec = #60 Then ProcF2;
			IF Tec = #61 Then ProcF3;
		End;

	ProcD;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .LBuffer.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LBuffer;
Var
   CabezaBuffer : Byte Absolute $0040:$001A;
   ColaBuffer   : Byte Absolute $0040:$001C;
Begin
   CabezaBuffer := ColaBuffer;

   { Cuando la cabeza y la cola del Buffer apuntan al mismo lugar,  }
   { este esta vacio. En las direcciones mencionadas estan los pun_ }
   { teros a la Cabeza y Cola del Buffer.                           }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .NoHaceNada.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure NoHaceNada;
Begin
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .ImprimeItemsM.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImprimeItemsM (L1, C1, C2, Opcion, Total : Byte; TeclasS : T_LetrasS);
Var
   Contador : Byte;
Begin
   For Contador := 1 To Total Do
      IF Contador <> Opcion Then
         Begin
            GotoXY (C1 + 2, L1 + Contador + 1);
            Color (ColorM^.Item.L, ColorM^.Item.F);
            Write (Copy (Items^[Contador], 1, TeclasS [Contador] - 1));
            Color (ColorM^.Letra.L, ColorM^.Letra.F);
            Write (Copy (Items^[Contador], TeclasS [Contador], 1));
            Color (ColorM^.Item.L, ColorM^.Item.F);
            Write (Copy (Items^[Contador], TeclasS [Contador] + 1, 255));
            Tab (C2 - 2);
         End
       else
         Begin
            GotoXY (C1 + 2, L1 + Contador + 1);
            Color (ColorM^.ItemA.L, ColorM^.ItemA.F);
            Write (Copy (Items^[Contador], 1, TeclasS [Contador] - 1));
            Color (ColorM^.LetraA.L, ColorM^.LetraA.F);
            Write (Copy (Items^[Contador], TeclasS [Contador], 1));
            Color (ColorM^.ItemA.L, ColorM^.ItemA.F);
            Write (Copy (Items^[Contador], TeclasS [Contador] + 1, 255));
            Tab (C2 - 2);
         End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .CrearMenu.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function CrearMenu (Titulo : String; L1, C1 : Byte; Var Dev : Byte) : Byte;
Const
   Alt196 = '─────────────────────────────────────────────────────────';
Var
   Contador   : Byte;
   Largo      : Byte;
   Total      : Integer;
   Opcion     : Integer;
   TeclasS    : T_LetrasS;
   L2, C2     : Byte;
   ChA, ChB   : Char;
   ChC, ChD   : Char;
   ChE, ChF   : Char;

Begin
   ChA := Chr (FuncA);
   ChB := Chr (FuncB);
   ChC := Chr (FuncC);
   ChD := Chr (FuncD);
   ChE := Chr (FuncE);
   ChF := Chr (FuncF);

   Opcion := Dev;
   IF Opcion = 0 Then Opcion := 1;
   Dev := 0;

   CrearMenu := 0;
   Total     := 0;
   Largo     := 0;

   SalvarCursor;
   CursorOff;

   For Contador := 1 to MaximoI Do
      Begin
         IF Items^[Contador] = '' Then
            Begin
               Total    := Contador - 1;
               Contador := MaximoI;
            End
         else
            Begin
               TeclasS [Contador] := Pos ('#', Items^[Contador]);
               Delete (Items^[Contador], TeclasS [Contador], 1);
            End;

         IF Length (Items^[Contador]) > Largo Then
            Largo := Length (Items^[Contador]);
      End;

   IF Largo < Length (Titulo) Then Largo := Length (Titulo);

   Color (ColorM^.Cuadro.L, ColorM^.Cuadro.F);

   L2 := L1 + Total + 2;
   C2 := C1 + Largo + 3;

   IF Titulo <> '' Then
      Begin
		   Recuadro (L1, C1, L2, C2, AnchoS);
		   RowCol (L1 + 1, C1 + 1, '├' + Copy (Alt196, 1, Largo) + '┤');

		   Color (ColorM^.Titulo.L, ColorM^.Titulo.F);
		   RowCol (L1, (C1 + (C2 - C1 + 1) div 2) - Length (Titulo) div 2, Titulo);
      End;

   Repeat
      ImprimeItemsM (L1, C1, C2, Opcion, Total, TeclasS);

      Especial := LeeTecla (Tec);

      IF Especial Then
         Begin
			   IF Tec = ChA Then Begin; RecuperarCursor; CrearMenu := Opcion; Dev := FuncA; Exit; End;
            IF Tec = ChB Then Begin; RecuperarCursor; CrearMenu := Opcion; Dev := FuncB; Exit; End;
            IF Tec = ChC Then Begin; RecuperarCursor; CrearMenu := Opcion; Dev := FuncC; Exit; End;

	         Case Tec Of
		         #80: IF Opcion <> Total Then Inc (Opcion);
	            #72: IF Opcion <> 1 Then Dec (Opcion);
		         #71: Opcion := 1;
		         #79: Opcion := Total;
		         #77:; #75:;
	         End;
         End
      else
         Begin
			   IF Tec = ChD Then Begin; RecuperarCursor; CrearMenu := Opcion; Dev := FuncD; Exit; End;
				IF Tec = ChE Then Begin; RecuperarCursor; CrearMenu := Opcion; Dev := FuncE; Exit; End;
				IF Tec = ChF Then Begin; RecuperarCursor; CrearMenu := Opcion; Dev := FuncF; Exit; End;

            Case Tec Of
               #27: Begin; RecuperarCursor; Dev := 27; Exit; End;
               #13: Begin
	                    RecuperarCursor;
	                    CrearMenu := Opcion;
	                    Exit;
	                 End;
	            else For Contador := 1 TO Total Do
	                    IF UpCase (Tec) = UpCase (Items^[Contador][TeclasS [Contador]]) Then
	                       Begin
	                          ImprimeItemsM (L1, C1, C2, Contador, Total, TeclasS);
	                          RecuperarCursor;
	                          CrearMenu := Contador;
	                          Exit;
	                       End;
	         End;
        End;
   Until FALSE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .ColorFondo.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function ColorFondo (AttrColor : Byte) : Byte;
Begin
   ColorFondo := AttrColor div 16;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .ColorLetras.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function ColorLetras (AttrColor : Byte) : Byte;
Begin
   ColorLetras := AttrColor AND 15;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Recuadro.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Recuadro (Arriba, Izquierda, Abajo, Derecha, Tipo : Byte);
Var
   Columna, Linea : Byte;
   OffSet         : Word;
   ColorAncho     : Byte;

Begin;
   IF (Tipo <= Mixto4) Then
	   Begin
         OffSet := ((Arriba - 1) * 160) + (Izquierda * 2 - 2);
			Mem [VSeg : Offset]     := Ord (Caracter [Tipo, 1]);
			Mem [VSeg : Offset + 1] := TextAttr;

		   For Columna := Izquierda + 1 TO Derecha - 1 DO
      		Begin;
               OffSet := ((Arriba - 1) * 160) + (Columna * 2 - 2);
					Mem [VSeg : OffSet]     := Ord (Caracter [Tipo, 2]);
			      Mem [VSeg : Offset + 1] := TextAttr;

               OffSet := ((Abajo - 1) * 160) + (Columna * 2 - 2);
					Mem [VSeg : OffSet]     := Ord (Caracter [Tipo, 6]);
      			Mem [VSeg : Offset + 1] := TextAttr;
		      End;

         OffSet := ((Arriba - 1) * 160) + (Derecha * 2 - 2);
			Mem [VSeg : OffSet]     := Ord (Caracter [Tipo, 3]);
      	Mem [VSeg : Offset + 1] := TextAttr;

		   For Linea := Arriba + 1 TO Abajo - 1 DO
		      Begin;
               OffSet := ((Linea - 1) * 160) + (Izquierda * 2 - 2);
					Mem [VSeg : OffSet]     := Ord (Caracter [Tipo, 8]);
      			Mem [VSeg : Offset + 1] := TextAttr;

               OffSet := ((Linea - 1) * 160) + (Derecha * 2 - 2);
					Mem [VSeg : OffSet]     := Ord (Caracter [Tipo, 4]);
      			Mem [VSeg : Offset + 1] := TextAttr;
		      End;

         OffSet := ((Abajo - 1) * 160) + (Derecha * 2 - 2);
			Mem [VSeg : Offset]     := Ord (Caracter [Tipo, 5]);
			Mem [VSeg : Offset + 1] := TextAttr;

         OffSet := ((Abajo - 1) * 160) + (Izquierda * 2 - 2);
			Mem [VSeg : Offset]     := Ord (Caracter [Tipo, 7]);
			Mem [VSeg : Offset + 1] := TextAttr;

         Llenar (Arriba + 1, Izquierda + 1, Abajo - 1, Derecha - 1, ' ', TextAttr);
      End;



   {▓▒░░░░░░ Es de tipo Ancho ░░░░░░░▒▓ }



   IF (Tipo >= AnchoS) Then
	   Begin
         OffSet := ((Arriba - 1) * 160) + (Izquierda * 2 - 2);
         ColorAncho := Mem [VSeg : OffSet + 1];
         ColorAncho := ColorLF (ColorFondo (ColorAncho), ColorFondo (TextAttr));

			Mem [VSeg : Offset]     := Ord ('▌');
			Mem [VSeg : Offset + 1] := ColorAncho;
 			Mem [VSeg : Offset + 2] := Ord (Caracter [Tipo, 1]);
			Mem [VSeg : Offset + 3] := TextAttr;

		   For Columna := Izquierda + 2 TO Derecha - 2 DO
      		Begin;
               OffSet := ((Arriba - 1) * 160) + (Columna * 2 - 2);
					Mem [VSeg : OffSet]     := Ord (Caracter [Tipo, 2]);
			      Mem [VSeg : Offset + 1] := TextAttr;

               OffSet := ((Abajo - 1) * 160) + (Columna * 2 - 2);
					Mem [VSeg : OffSet]     := Ord (Caracter [Tipo, 6]);
      			Mem [VSeg : Offset + 1] := TextAttr;
		      End;

         OffSet := ((Arriba - 1) * 160) + ((Derecha - 1) * 2 - 2);
			Mem [VSeg : OffSet]     := Ord (Caracter [Tipo, 3]);
      	Mem [VSeg : Offset + 1] := TextAttr;
			Mem [VSeg : OffSet + 2] := Ord ('▐');
      	Mem [VSeg : Offset + 3] := ColorAncho;

		   For Linea := Arriba + 1 TO Abajo - 1 DO
		      Begin;
               OffSet := ((Linea - 1) * 160) + (Izquierda * 2 - 2);
      			Mem [VSeg : Offset]     := Ord ('▌');
		      	Mem [VSeg : Offset + 1] := ColorAncho;
    		   	Mem [VSeg : Offset + 2] := Ord (Caracter [Tipo, 8]);
		   	   Mem [VSeg : Offset + 3] := TextAttr;

               OffSet := ((Linea - 1) * 160) + ((Derecha - 1) * 2 - 2);
    		   	Mem [VSeg : Offset] := Ord (Caracter [Tipo, 4]);
		   	   Mem [VSeg : Offset + 1] := TextAttr;
      			Mem [VSeg : Offset + 2] := Ord ('▐');
		      	Mem [VSeg : Offset + 3] := ColorAncho;
		      End;

         OffSet := ((Abajo - 1) * 160) + ((Derecha - 1) * 2 - 2);
      	Mem [VSeg : Offset] := Ord (Caracter [Tipo, 5]);
   	   Mem [VSeg : Offset + 1] := TextAttr;
   		Mem [VSeg : Offset + 2] := Ord ('▐');
      	Mem [VSeg : Offset + 3] := ColorAncho;

         OffSet := ((Abajo - 1) * 160) + (Izquierda * 2 - 2);
  			Mem [VSeg : Offset]     := Ord ('▌');
      	Mem [VSeg : Offset + 1] := ColorAncho;
	   	Mem [VSeg : Offset + 2] := Ord (Caracter [Tipo, 7]);
   	   Mem [VSeg : Offset + 3] := TextAttr;

         Llenar (Arriba + 1, Izquierda + 2, Abajo - 1, Derecha - 2, ' ', TextAttr);
   End;

   IF RSombra Then
      Begin
         For Linea := Arriba + 1 TO Abajo + 1 DO
       	   Begin;
               OffSet := ((Linea - 1) * 160) + ((Derecha + 1) * 2 - 2);
	          	Mem [VSeg : OffSet + 1]     := CRSombra;
	     	      Mem [VSeg : OffSet + 1 + 2] := CRSombra;
	         End;
		   For Columna := Izquierda + 3 TO Derecha - 1 DO
      		Begin;
               OffSet := ((Abajo) * 160) + (Columna * 2 - 2);
					Mem [VSeg : OffSet + 1]     := CRSombra;
			      Mem [VSeg : Offset + 1 + 2] := CRSombra;
		      End;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Tab.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Tab (Columna : Byte);
Begin
	Write (Copy (Espacios, 1, Columna - WhereX + 1));
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .MensajeAyuda.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure MensajeAyuda (Texto : String);
Var
   ColorS : Byte;

Begin
   ColorS := TextAttr;
   Color (0, 7);
   GotoXY (MensajeAyudaX, 25); Tab (59);
   RowCol (25, MensajeAyudaX, ' ' + Texto);
   TextAttr := ColorS;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .WaitRetrace.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure WaitRetrace;
Begin
     While (Port [$3DA] and 8) <> 0 do;
     While (Port [$3DA] and 8)  = 0 do;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Intro.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Intro (Max, Linea, Columna : Byte; Formato : String; Var Salida : String) : Byte;
Var
   Let        : String;
   Minusculas : Boolean;
   Sale       : Boolean;
   Letra      : Byte;
   Fondo      : Byte;
   PassWord   : Boolean;
   Contador   : Byte;

Begin
   PassWord := Formato = '!PW!';

   IF PassWord Then Formato := '++++++';

   Letra      := ColorLetras (TextAttr);
   Fondo      := ColorFondo  (TextAttr);
   Minusculas := FALSE;
   Intro      := 0;

   SalvarCursor;
   CursorOn;

   Let := '';

   IF Formato[1] = '@' THEN
      Let := Copy (Formato, 2, Length (Formato))
   else
      Begin
	      IF Formato[1] = '+' THEN Let := Let + Mays;
  	      IF Formato[2] = '+' THEN Let := Let + Mins;
  	      IF Formato[3] = '+' THEN Let := Let + Nums;
  	      IF Formato[4] = '+' THEN Let := Let + Otros;
  	      IF Formato[5] = '+' THEN Let := Let + ' ';
		   IF Formato[6] = '+' THEN Sale := TRUE else Sale := FALSE;
      End;

   IF (Pos ('a', Let) = 0) and (Pos ('A', Let) <> 0) Then
		Begin
		   Let := Let + 'abcdefghijklmnopqrstuvwxyz';
   		Minusculas := TRUE;
      End;

   Color (Letra, Fondo);

   Repeat
      IF not PassWord Then
		   RowCol (Linea, Columna, Salida)
      else
		   RowCol (Linea, Columna, Copy (Asteriscos, 1, Length (Salida)));

		IF Length (Salida) <> Max Then Tab (WhereX + Max - Length (Salida) - 1);

      IF Length (Salida) = Max Then
         GotoXY (Columna + Max - 1, WhereY)
      else
         GotoXY (Columna + Length (Salida), WhereY);

      Especial := LeeTecla (Tec);

      { para ALT + x }

      IF Especial Then
         Case Tec Of
            #30: Begin; Especial := FALSE; Tec := 'á'; End;
            #18: Begin; Especial := FALSE; Tec := 'é'; End;
            #23: Begin; Especial := FALSE; Tec := 'í'; End;
            #24: Begin; Especial := FALSE; Tec := 'ó'; End;
            #22: Begin; Especial := FALSE; Tec := 'ú'; End;
            '1': Begin; Especial := FALSE; Tec := 'ñ'; End;
            'â': Begin; Especial := FALSE; Tec := 'º'; End;
            'é': Begin; Especial := FALSE; Tec := 'º'; End;
         End;

      IF Especial THEN
	      Case Tec Of
   	      #80: Begin; Intro := 80; RecuperarCursor; Exit; End;
      	   #72: Begin; Intro := 72; RecuperarCursor; Exit; End;
      	   #77: Begin; Intro := 77; RecuperarCursor; Exit; End;
      	   #75: Begin; Intro := 75; RecuperarCursor; Exit; End;
            else
               Begin
                  For Contador := 1 to 10 do
                     IF IntroDevs [Contador] = Tec Then
                        Begin
                           Intro := Ord (Tec);
                           RecuperarCursor;
                           Exit;
                        End;
               End;
	      End
      else
	      Case Tec Of
   	      #13: IF ((Salida = '') AND (Sale = TRUE)) OR (Salida <> '') THEN Begin; RecuperarCursor; Exit;End;
	         #27: Begin; Intro := 27; RecuperarCursor; Exit; End;
	         #08: IF Length (Salida) <> 0 THEN Begin; Salida := Copy (Salida, 1, Length (Salida) - 1); End;
	         else
				     IF (Pos (Tec, Let) <> 0) THEN
			   	     Begin
                       IF Minusculas Then Tec := UpCase (Tec);
   					     IF Length (Salida) <= Max - 1 Then Salida := Salida + Tec
	                 End;
	      End;
   Until FALSE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Lee.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Lee (R1, C1, R2, C2 : Byte; Var Vector : T_Pantalla);
Var
   X, Y : Byte;
   D    : Word;
Begin
   For Y := R1 to R2 do
      For X := C1 to C2 do
         Begin
            D := ((Y - 1) * 80 + (X - 1)) * 2;
            Vector [Y,X].Caracter := Mem [VSeg : D];
            Vector [Y,X].Atributo := Mem [VSeg : D + 1];
         End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Escribe.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Escribe (R1, C1, R2, C2 : Byte; Vector : T_Pantalla);
Var
   X, Y : Byte;
   D    : Word;
Begin
   For Y := R1 to R2 do
      For X := C1 to C2 do
         Begin
            D := ((Y - 1) * 80 + (X - 1)) * 2;
            Mem [VSeg : D]     := Vector [Y,X].caracter;
            Mem [VSeg : D + 1] := Vector [Y,X].atributo;
         End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .Maximo_LargoT.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Maximo_LargoT (Textos : T_Texto; Var Largo : Byte) : Byte;
Var
	Contador : Byte;

Begin
   Maximo_LargoT := 0;
   For Contador := 1 TO MaximoTextos DO
     	Begin
         IF Length (Textos [Contador]) > Largo Then Largo := Length (Textos [Contador]);
         IF Textos [Contador] = '' Then
           	Begin
              	Maximo_LargoT := Contador - 1;
               Contador      := MaximoTextos;
            End;
	   End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Mensaje.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Mensaje (Linea : Byte; Texto : String; Modo : Byte);
Const
   Alt196 = '────────────────────────────────────────────────────────────────────────────';
Var
	Contador    : Byte;
	Largo       : Byte;               { Largo de un texto   }
   Arriba      : Byte;               {                     }
   Abajo       : Byte;               {   Coordenadas       }
   Izquierda   : Byte;               {                     }
	Derecha     : Byte;               {                     }
   MaximoT     : Byte;               { Maximo de textos    }
   MaximoC     : Byte;               { Maximo de cadenas   }
   PantallaM   : T_Pantalla;
   RSombraAnt  : Boolean;
   CRSombraAnt : Byte;

Begin
   RSombraAnt  := RSombra;
   CRSombraAnt := CRSombra;
   RSombra     := TRUE;
   CRSombra    := 8;

   IF Linea = 0 Then Linea := M^.CentroV;
   Largo   := Length (Texto);

   IF Texto <> '' Then T^[1] := Texto;
	MaximoT := Maximo_LargoT (T^, Largo);

   IF Length (M^.Titulo) > Largo Then Largo := Length (M^.Titulo);

   Largo     := Largo + 4;
   Arriba    := Linea - (MaximoT div 2) - 1;
   Abajo     := Arriba + 1 + MaximoT + 1;
   Izquierda := M^.CentroH - (Largo div 2);
   Derecha   := Izquierda + Largo - 1;

   IF Modo = Pregunta Then
	   Begin
		   Abajo := Abajo + 2;
         IF MM^.Sombra = TRUE Then Inc (Abajo);
      End;

   Lee (Arriba, Izquierda, Abajo + Byte(RSombra), Derecha + Ord (RSombra) * 2, PantallaM);

   Color    (M^.CCuadro.L, M^.CCuadro.F);
   Recuadro (Arriba, Izquierda, Abajo, Derecha, Doble);
   RowCol   (Arriba + 1, Izquierda, '╟' + Copy (Alt196, 1, Largo - 2) + '╢');

   IF Modo = Pregunta Then
	   RowCol (Arriba + MaximoT + 2, Izquierda, '╟' + Copy (Alt196, 1, Largo - 2) + '╢');

   Color (M^.CTexto.L, M^.CTexto.F);

   For Contador := 1 TO MaximoT DO
    	Begin
		   RowCol (Arriba + 1 + Contador, Izquierda + 1, ' ' + T^[Contador]);
		   Tab (Derecha - 1);
      End;

   Color  (M^.CTitulo.L, M^.CTitulo.F);
   RowCol (Arriba, M^.CentroH - (Length (M^.Titulo) div 2), M^.Titulo);

   IF Modo = Pregunta Then
      Begin
		   M^.Dev := MiniMenu (Arriba + MaximoT + 3, 0, C^[1], C^[2], C^[3], C^[4]);
      	Escribe (Arriba, Izquierda, Abajo + Byte(RSombra), Derecha + Ord (RSombra) * 2, PantallaM);
      End;

   IF Modo = Normal Then
	   Begin
         Beep (6);

         IF M^.Espera = 0 Then
   		   Pause
         else
            Espera (M^.Espera);

      	Escribe (Arriba, Izquierda, Abajo + Byte(RSombra), Derecha + Ord (RSombra) * 2, PantallaM);
      End;

   For Contador := 1 TO MaximoTextos Do
      Begin
		   T^[Contador] := '';
         C^[Contador] := '';
      End;

   RSombra  := RSombraAnt;
   CRSombra := CRSombraAnt;

   LBuffer;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .MensajePreg.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure MensajePreg (Linea : Byte; Texto, o1, o2, o3, o4 : String);
Begin
   C^[1] := o1;
   C^[2] := o2;
   C^[3] := o3;
   C^[4] := o4;

   Mensaje (Linea, Texto, Pregunta);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .ImprimeItemsMM.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImprimeItemsMM (Linea, Columna, Opcion, Maximo : Byte; OpStr : T_OpStr; TeclaR : T_TeclaR);
Const
   Sombra   = '▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀';
Var
   Contador : Byte;
   Posicion : Byte;
   CadAux   : String;

Begin
   Posicion  := 0;
   For Contador := 1 to Maximo Do
      Begin
         IF Contador <> 1 Then
			   Begin
				   Posicion := Posicion + Length (OpStr [Contador - 1]);
               Posicion := Posicion + MM^.Separacion;
            End;

         CadAux := OpStr [Contador];
         GotoXY (Columna + Posicion, Linea);

         IF (TeclaR [Contador] = 0) Then TeclaR [Contador] := 1;
			IF (TeclaR [Contador] = Length (OpStr [Contador])) Then TeclaR [Contador] := 1;

         IF Contador <> Opcion Then
            Begin
               Color (MM^.CItem.L, MM^.CItem.F);
               Write (Copy (CadAux, 1, TeclaR [Contador] - 1));
               Color (MM^.CLetra.L, MM^.CLetra.F);
               Write (CadAux [TeclaR [Contador]]);
               Color (MM^.CItem.L, MM^.CItem.F);
               Write (Copy (CadAux, TeclaR [Contador] + 1, 255));
            End
         else
            Begin
               Color (MM^.CItemA.L, MM^.CItemA.F);
               Write (Copy (CadAux, 1, TeclaR [Contador] - 1));
               Color (MM^.CLetraA.L, MM^.CLetraA.F);
               Write (CadAux [TeclaR [Contador]]);
               Color (MM^.CItemA.L, MM^.CItemA.F);
               Write (Copy (CadAux, TeclaR [Contador] + 1, 255));
            End;

         IF MM^.Sombra Then
    		   Begin
               Color (MM^.CSombra.L, MM^.CSombra.F);
               Write ('▄' );
               RowCol (Linea + 1, Columna + Posicion + 1, Copy (Sombra, 1, Length (CadAux)));
            End;
   	End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .MiniMenu.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function MiniMenu (Linea, Columna : Byte; o1, o2, o3, o4 : String) : Byte;
Var
   TeclaR   : T_TeclaR;
	OpStr    : T_OpStr;
   Opcion   : Byte;
   Contador : Byte;
   ContL    : Byte;
   Maximo   : Byte;
   Salir    : Boolean;
   ColAux   : Byte;

Begin
   ColAux    := 0;
   Salir     := FALSE;
   Opcion    := 1;
   OpStr [1] := o1;
   OpStr [2] := o2;
   OpStr [3] := o3;
   OpStr [4] := o4;

   For Contador := 1 TO 4 do
   	IF OpStr [Contador] = '' Then
		   Begin
			   Maximo   := Contador - 1;
            Contador := 4;
         End;

   For Contador := 1 To Maximo do
   	Begin
         TeclaR [Contador] := Pos ('#', OpStr [Contador]);
         Delete (OpStr [Contador], Pos ('#', OpStr [Contador]), 1);

         ColAux := ColAux + Length (OpStr[Contador]) + MM^.Separacion;
         IF Contador = Maximo Then ColAux := ColAux - MM^.Separacion;
      End;

   IF Columna = 0 Then Columna := MM^.CentroH - (ColAux div 2);

   Repeat
      ImprimeItemsMM (Linea, Columna, Opcion, Maximo, OpStr, TeclaR);
      IF Salir Then Exit;

      Especial := LeeTecla (Tec);

      IF Especial Then
			Case Tec of
            #15: Dec (Opcion);
   	      #77: Inc (Opcion);
         	#75: Dec (Opcion);
      	End
      else
			Case Tec of
            #9:  Inc (Opcion);
   	      #27: Begin; MiniMenu := 0; Exit; End;
         	#13: Begin; MiniMenu := Opcion; Exit; End;
            else For Contador := 1 To Maximo Do
                    IF UpCase (Tec) = UpCase (OpStr[Contador][TeclaR[Contador]]) Then
                       Begin
                          Opcion   := Contador;
		          		     MiniMenu := Contador;
                          Salir    := TRUE;
                       End;
      	End;

      IF Opcion > Maximo Then Opcion := 1;
      IF Opcion < 1 Then Opcion := Maximo;
   Until FALSE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Timer.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Timer : Double;
Var
	H, M, S, C : Word;
Begin
	GetTime (H, M, S, C);
	Timer :=  (H * 60 + M) * 60 + S + C / 100;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Espera.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Espera (Tiempo : Double);
Var
	TimerActual : Double;
Begin
	TimerActual := Timer;
	While (Timer - TimerActual < Tiempo) do;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Beep.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Beep (Numero : Byte);
Var
   Contador1 : Integer;
   Contador2 : Integer;

Begin
	Case Numero Of
	   1: Begin
		      Sound  (1500);
          	Espera (0.032);
         	Sound  (1000);
         	Espera (0.032);
         	NoSound;
         End;
	   2: Begin
            For Contador1 := 1 to 100 do
               For Contador2 := 100 to 250 do
                  Sound (Contador2);
               NoSound;
         End;
	   3: Begin
            Sound (5000);
          	Espera (0.052);
            Sound (10000);
          	Espera (0.052);
            NoSound;
         End;
	   4: Begin
            For Contador1 := 50 to 10000 do
               Sound (Contador1);
            NoSound;
         End;
	   5: Begin
            For Contador1 := 10000 downto 50 do
               Sound (Contador1);
            NoSound;
         End;
	   6: Begin
            Sound (300);
            Espera (0.1);
            NoSound;
         End;
   End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Pause.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Pause;
Begin
	Especial := LeeTecla (Tec);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .SetearColor.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SetearColor (NColor, R, G, B : Byte); Assembler;
Asm
    Mov Dx,$3c8
    Mov Al, NColor
    Out Dx,Al
    Inc Dx
    Mov Al,R
    Out Dx,Al
    Mov Al,G
    Out Dx,Al
    Mov Al,B
    Out Dx,Al
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .GetPaleta.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure GetPaleta (Var P : T_PTexto);
Var
   Contador : Byte;
   Regs     : Registers;

Begin
   For Contador := 0 to 15 do
      Begin
         Regs.BX := Contador;
         Regs.AX := $1007;
         Intr ($10, Regs);

         Regs.BL := Regs.BH;
         Regs.AX := $1015;
         Intr ($10, Regs);

         P [Contador].R := Regs.DH;
         P [Contador].G := Regs.CH;
         P [Contador].B := Regs.CL;
         Regs.BX := 0;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .SetPaleta.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SetPaleta (P : T_PTexto);
Var
   Contador : Byte;
   Regs     : Registers;

Begin
  For Contador := 0 to 15 do
     Begin
         Regs.BX := Contador;
         Regs.AX := $1007;
         Intr ($10, Regs);

	      SetearColor (Regs.BH, P[Contador].R, P[Contador].G, P[Contador].B);
     End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .FadeTextoOut.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function FadeTextoOut (Retardo : Integer) : Boolean;
Var
   Contador : Byte;
	ContDec  : Byte;
	P        : T_PTexto;
   PAnt     : T_PTexto;

Begin
   FadeTextoOut := FALSE;

   GetPaleta (P);
   PAnt := P;

   For Contador := 0 to 63 do
      Begin
         For ContDec := 0 to 15 do
            Begin
               IF P [ContDec].R <> 0 Then Dec (P [ContDec].R);
               IF P [ContDec].G <> 0 Then Dec (P [ContDec].G);
               IF P [ContDec].B <> 0 Then Dec (P [ContDec].B);
            End;

         IF Port [$60] < 128 Then
            Begin
               SetPaleta (P);
               LBuffer;
               Exit;
            End;

         WaitRetrace;
         SetPaleta (P);

         Delay (Retardo);
      End;

   FadeTextoOut := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .PaletaACero.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PaletaACero;
Var
   P : T_PTexto;

Begin
   FillChar (P, SizeOf (P), 0);
   SetPaleta (P);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .InitMenu.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure InitMenu;
Var
   ContadorM : Byte;
   ContadorI : Byte;
   Largo     : Byte;
   NombreI   : String [MaximoLargoI];

Begin
   Menu^.Sombra      := TRUE;
   Menu^.CSombra     := 7;
   Menu^.CCuadro.L   := 0;
   Menu^.CCuadro.F   := 7;
   Menu^.CItem.L     := 0;
   Menu^.CItem.F     := 7;
   Menu^.CItemA.L    := 0;
   Menu^.CItemA.F    := 2;
   Menu^.CBarraHTA.L := 4;
   Menu^.CBarraHTA.F := 2;
   Menu^.CBarraHT.L  := 4;
   Menu^.CBarraHT.F  := 7;
   Menu^.CItemHTA.L  := 4;
   Menu^.CItemHTA.F  := 2;
   Menu^.CItemHT.L   := 4;
   Menu^.CItemHT.F   := 7;
   Menu^.CBarra.L    := 0;
   Menu^.CBarra.F    := 7;
   Menu^.CBarraA.L   := 0;
   Menu^.CBarraA.F   := 2;

   ItemActual := 1;
   MenuActual := 1;

   Largo := 0;
   For ContadorM := 1 TO Menu^.MaxMenu Do
      For ContadorI := 1 TO Menu^.Maximo [ContadorM] Do
         Begin
            IF Left (Menu^.Item [ContadorM, ContadorI], 1) = '─' Then Inc (ContadorI);
            NombreI := Menu^.Item [ContadorM, ContadorI];

            IF Menu^.Tipo [ContadorM] = Ultimo Then
               IF Menu^.Columna [ContadorM].D - Length (NombreI) - 1 < Menu^.Columna [ContadorM].I Then
      		  	   Menu^.Columna [ContadorM].I := Menu^.Columna [ContadorM].D - Length (NombreI) - 1;

            IF Menu^.Tipo [ContadorM] <> Ultimo Then
   				IF Menu^.Columna [ContadorM].I + Length (NombreI) + 1 > Menu^.Columna [ContadorM].D Then
      				Menu^.Columna [ContadorM].D := Menu^.Columna [ContadorM].I + Length (NombreI) + 1;

            IF Menu^.Columna [ContadorM].D >= FinLineaMenu Then
               Begin
                  Menu^.Columna [ContadorM].D := FinLineaMenu - 1;
					   Menu^.Columna [ContadorM].I := FinLineaMenu - Length (NombreI) - 2;
               End;
         End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .BarraMenu.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure BarraMenu (MenuActual : Byte);
Var
   Contador : Byte;

Begin
   { Situarse al principio y llenar con espacios del color comun de la }
   { barra hasta el primer nombre de menu }

   Color (Menu^.CBarra.L, Menu^.CBarra.F);
   GotoXY (ComLineaMenu, MenuRen); Tab (Menu^.BarraCol [1].I - 1);

   For Contador := 1 To Menu^.MaxMenu Do
      Begin
         IF Contador = MenuActual Then
            Begin
					Color (Menu^.CBarraA.L, Menu^.CBarraA.F);
               Write (Left (Menu^.Nombre [Contador], Menu^.TSens [Contador, 0] - 1));
               Color (Menu^.CBarraHTA.L, Menu^.CBarraHTA.F);
               Write (Menu^.Nombre [Contador][Menu^.TSens [Contador, 0]]);
               Color (Menu^.CBarraA.L, Menu^.CBarraA.F);
               Write (Copy (Menu^.Nombre [Contador], Menu^.TSens [Contador, 0] + 1, 255));
               Color (Menu^.CBarra.L, Menu^.CBarra.F);
               IF Contador = Menu^.MaxMenu Then Tab (FinLineaMenu) else Tab (Menu^.BarraCol [Contador + 1].I - 1);
            End
         else
            Begin
               Color (Menu^.CBarra.L, Menu^.CBarra.F);
               Write (Left (Menu^.Nombre [Contador], Menu^.TSens [Contador, 0] - 1));
               Color (Menu^.CBarraHT.L, Menu^.CBarraHT.F);
               Write (Menu^.Nombre [Contador][Menu^.TSens [Contador, 0]]);
               Color (Menu^.CBarra.L, Menu^.CBarra.F);
               Write (Copy (Menu^.Nombre [Contador], Menu^.TSens [Contador, 0] + 1, 255));
               IF Contador = Menu^.MaxMenu Then Tab (FinLineaMenu) else Tab (Menu^.BarraCol [Contador + 1].I - 1);
            End;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .ItemsMenu.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ItemsMenu (MenuActual, ItemActual : Byte);
Var
	Contador : Byte;
   NombreI  : String;

Begin
   For Contador := 1 TO Menu^.Maximo [MenuActual] Do
      Begin
         NombreI := Menu^.Item [MenuActual, Contador];
         GotoXY (Menu^.Columna [MenuActual].I + 1, MenuRen + 1 + Contador);

         IF Left (NombreI, 1) = '─' Then
            Begin
               IF Contador = ItemActual Then
   					Color (Menu^.CItemA.L, Menu^.CItemA.F)
               else
                  Color (Menu^.CItem.L, Menu^.CItem.F);

               GotoXY (WhereX - 1, WhereY); Write (CarUne [Menu^.Cuadro, 1], NombreI, CarUne [Menu^.Cuadro, 2]);

               Inc (Contador);
               NombreI := Menu^.Item [MenuActual, Contador];
               GotoXY (Menu^.Columna [MenuActual].I + 1, MenuRen + 1 + Contador);
            End;

         IF Contador = ItemActual Then
				Begin
					Color (Menu^.CItemA.L, Menu^.CItemA.F);
			      Write (Left (NombreI, Menu^.TSens [MenuActual, Contador] - 1));
					Color (Menu^.CItemHTA.L, Menu^.CItemHTA.F);
            	Write (NombreI [Menu^.TSens [MenuActual, Contador]]);
					Color (Menu^.CItemA.L, Menu^.CItemA.F);
   	      	Write (Copy (NombreI, Menu^.TSens [MenuActual, Contador] + 1, 255));
            End
         else
				Begin
					Color (Menu^.CItem.L, Menu^.CItem.F);
			      Write (Left (NombreI, Menu^.TSens [MenuActual, Contador] - 1));
					Color (Menu^.CItemHT.L, Menu^.CItemHT.F);
            	Write (NombreI [Menu^.TSens [MenuActual, Contador]]);
					Color (Menu^.CItem.L, Menu^.CItem.F);
   	      	Write (Copy (NombreI, Menu^.TSens [MenuActual, Contador] + 1, 255));
            End;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .CuadroMenu.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CuadroMenu (MenuActual : Byte);
Var
   Contador : Byte;
Begin
   Color (Menu^.CCuadro.L, Menu^.CCuadro.F);

   IF Menu^.Cuadro <= 6 Then
      Recuadro (MenuRen + 1, Menu^.Columna [MenuActual].I,
		MenuRen + 1 + Menu^.Maximo [MenuActual] + 1,
		Menu^.Columna [MenuActual].D, Menu^.Cuadro)
   else
      Recuadro (MenuRen + 1, Menu^.Columna [MenuActual].I - 1,
		MenuRen + 1 + Menu^.Maximo [MenuActual] + 1,
		Menu^.Columna [MenuActual].D + 1, Menu^.Cuadro);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .EstadoOn.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure EstadoOn (Var Estado : Byte; Var ItemActual : Byte);
Begin
   IF Estado = Off Then
      Begin
         Estado     := On;
         ItemActual := 1;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .ItemAbajo.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ItemAbajo (MenuActual : Byte; Var ItemActual : Byte);
Begin
   Inc (ItemActual);
   IF ItemActual > Menu^.Maximo [MenuActual] Then ItemActual := 1;

   IF Left (Menu^.Item [MenuActual, ItemActual], 1) = '─' Then Inc (ItemActual);
   IF ItemActual > Menu^.Maximo [MenuActual] Then ItemActual := 1;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .ItemArriba.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ItemArriba (MenuActual : Byte; Var ItemActual : Byte);
Begin
   IF Menu^.Maximo [MenuActual] = 0 Then Exit;

   Dec (ItemActual);
   IF ItemActual < 1 Then ItemActual := Menu^.Maximo [MenuActual];

   IF Left (Menu^.Item [MenuActual, ItemActual], 1) = '─' Then Dec (ItemActual);
   IF ItemActual < 1 Then ItemActual := Menu^.Maximo [MenuActual];
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .ActivarMenu.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ActivarMenu (MA, Estado : Byte);
Var
   Contador    : Byte;
   DibuMenu    : Boolean;
   DibuItem    : Boolean;
   DibuCuadro  : Boolean;
   MaximoItem  : Byte;
   PantAnt     : T_Pantalla;     { Pantalla anterior }
   RSombraAnt  : Boolean;
   CRSombraAnt : Byte;

Begin
   RSombraAnt  := RSombra;
   CRSombraAnt := CRSombra;
   RSombra     := Menu^.Sombra;
   CRSombra    := Menu^.CSombra;

   MaximoItem  := 0;

   IF ReDrawMenu Then
      Begin
         DibuMenu    := TRUE;
         DibuItem    := TRUE;
         DibuCuadro  := TRUE;
      End
   else
      Begin
         DibuMenu    := FALSE;
         DibuItem    := FALSE;
         DibuCuadro  := FALSE;
      End;

   IF MA <> 0 Then MenuActual := MA;
   IF ItemActual = 0 Then ItemActual := 1;

   IF Estado = Off Then ItemActual := 0;
   IF Estado = On  Then EstadoOn (Estado, ItemActual);

   For Contador := 1 To Menu^.MaxMenu Do
      If Menu^.Maximo [Contador] > MaximoItem Then
         MaximoItem := Menu^.Maximo [Contador];

   Lee (MenuRen, ComLineaMenu, MenuRen + 2 + MaximoItem + (1 * Ord (Menu^.Sombra)), FinLineaMenu, PantAnt);

   IF PantallaM = Nil Then
	   Begin
		   New (PantallaM);
         Lee (MenuRen + 1, ComLineaMenu, MenuRen + 2 + MaximoItem + (1 * Ord (Menu^.Sombra)), FinLineaMenu, PantallaM^);
      End;

   Repeat
      IF (DibuCuadro) and (Estado = On) Then
         Begin
            Escribe (MenuRen + 1, ComLineaMenu, MenuRen + 2 + MaximoItem + (1 * Ord (Menu^.Sombra)), FinLineaMenu, PantallaM^);
            IF (Menu^.Maximo [MenuActual] <> 0) Then
				   Begin
					   CuadroMenu (MenuActual);
                  DibuCuadro := FALSE;
               End;
         End;

      IF (DibuItem) and (Estado = On) and (Menu^.Maximo [MenuActual] <> 0) Then
         Begin
            ItemsMenu (MenuActual, ItemActual);
            DibuItem := FALSE;
         End;

      IF DibuMenu Then
		   Begin
			   BarraMenu (MenuActual);
            DibuMenu := FALSE;
         End;

      MensajeAyuda (Menu^.Ayudas [MenuActual, ItemActual]);

      Especial := LeeTecla (Tec);

      IF Especial Then
         Case Tec Of
            #77: Begin;
				        DibuMenu   := TRUE;
						  DibuItem   := TRUE;
                    DibuCuadro := TRUE;
						  Inc (MenuActual);
						  ItemActual := 1;
				     End;
            #75: Begin;
				        DibuMenu   := TRUE;
						  DibuItem   := TRUE;
                    DIbuCuadro := TRUE;
						  Dec (MenuActual);
						  ItemActual := 1;
				     End;
            #72: Begin;
				        DibuItem  := TRUE;
						  ItemArriba (MenuActual, ItemActual);
                 End;
            #80: Begin
				        DibuItem := TRUE;
				        IF Estado = Off Then
				           Begin
							     EstadoOn (Estado, ItemActual);
                          DibuCuadro := TRUE;
                       End
				        else
					        ItemAbajo (MenuActual, ItemActual);
                 End;
         End
      else
         Begin
            Tec := UpCase (Tec);

            IF Estado = On Then
					For Contador := 1 TO Menu^.Maximo [MenuActual] do
                  Begin
                     IF Menu^.Item [MenuActual, Contador][1] = '─' Then Inc (Contador);

						   IF Tec = UpCase (Menu^.Item [MenuActual, Contador][Menu^.TSens [MenuActual, Contador]]) Then
	                     Begin
                 {         Escribe (MenuRen, ComLineaMenu, MenuRen + 2+(1*Ord(Menu^.Sombra))+MaximoItem,FinLineaMenu,PantAnt);}
                           ItemActual := Contador;

                           ItemsMenu (MenuActual, ItemActual);

									Especial := Menu^.HotKey [MenuActual, Contador].Especial;
	                        Tec      := Menu^.HotKey [MenuActual, Contador].Tecla;
	                        RSombra  := RSombraAnt;
	                        CRSombra := CRSombraAnt;
	                        Exit;
   	                  End;
                  End;

            IF Estado = Off Then
					For Contador := 1 TO Menu^.MaxMenu do
	               IF Tec = UpCase (Menu^.Nombre [Contador][Menu^.TSens [Contador, 0]]) Then
	                  Begin
                        MenuActual := Contador;
   	                  EstadoOn (Estado, ItemActual);
                        DibuCuadro := TRUE;
                        DibuItem   := TRUE;
                        DibuMenu   := TRUE;
	                  End;

	         Case Tec Of
	            #27, 's', 'S': Begin
                   {    Escribe (MenuRen, ComLineaMenu, MenuRen + 2 + MaximoItem +(1*Ord(Menu^.Sombra)),FinLineaMenu,PantAnt);
                    }   RSombra := RSombraAnt;
                       CRSombra := CRSombraAnt;
                       Exit;
                    End;

	            #13:
					IF Estado = Off Then
					        EstadoOn (Estado, ItemActual)
	                 else
	                    Begin
   	                 {    Escribe (MenuRen, ComLineaMenu,MenuRen+2+MaximoItem+(1*Ord(Menu^.Sombra)),FinLineaMenu,PantAnt);
                        }   Especial := Menu^.HotKey [MenuActual, ItemActual].Especial;
                           Tec      := Menu^.HotKey [MenuActual, ItemActual].Tecla;
                           RSombra  := RSombraAnt;
                           CRSombra := CRSombraAnt;
                           Exit;
	                    End;
	         End
         End;

      IF MenuActual > Menu^.MaxMenu Then MenuActual := 1;
      IF MenuActual < 1 Then MenuActual := Menu^.MaxMenu;
   Until FALSE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .NuevoMenu.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure NuevoMenu (Nombre : String);
Var
   Contador : Byte;

Begin
   Inc (Menu^.MaxMenu);

   Menu^.TSens [Menu^.MaxMenu, 0] := Pos ('#', Nombre);
   Delete (Nombre, Pos ('#', Nombre), 1);

   Menu^.Nombre   [Menu^.MaxMenu]    := Nombre;
   Menu^.BarraCol [Menu^.MaxMenu].I  := Menu^.BarraCol [Menu^.MaxMenu - 1].I + Length (Menu^.Nombre [Menu^.MaxMenu - 1]);
   Menu^.Columna  [Menu^.MaxMenu].I  := Menu^.BarraCol [Menu^.MaxMenu].I + 1;

   IF Menu^.MaxMenu <> 1 Then          { Agregar separa menu }
	   Begin
		   Menu^.BarraCol [Menu^.MaxMenu].I := Menu^.BarraCol [Menu^.MaxMenu].I + SeparaMenu;
		   Menu^.Columna  [Menu^.MaxMenu].I := Menu^.Columna  [Menu^.MaxMenu].I + SeparaMenu;
      End;

   IF Menu^.Tipo [Menu^.MaxMenu] = Ultimo Then
      Begin
		   Menu^.BarraCol [Menu^.MaxMenu].D := FinLineaMenu - 1;
		   Menu^.BarraCol [Menu^.MaxMenu].I := FinLineaMenu - Length (Nombre);
		   Menu^.Columna  [Menu^.MaxMenu].D := FinLineaMenu - 1;
         Menu^.Columna  [Menu^.MaxMenu].I := FinLineaMenu - 1;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .NuevoItem.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure NuevoItem (NMenu : Byte; Nombre : String; HotKey : Char; Esp : Boolean);
Var
   Contador : Byte;
   Largo    : Byte;

Begin
   Inc (Menu^.Maximo [NMenu]);

   Menu^.TSens [NMenu, Menu^.Maximo [NMenu]] := Pos ('#', Nombre);

   Delete (Nombre, Pos ('#', Nombre), 1);

   Menu^.HotKey  [NMenu, Menu^.Maximo [NMenu]].Tecla    := HotKey;
   Menu^.HotKey  [NMenu, Menu^.Maximo [NMenu]].Especial := Esp;
   Menu^.Item    [NMenu, Menu^.Maximo [NMenu]] := Nombre;
   Largo := 0;

	For Contador := 1 TO Menu^.Maximo[NMenu] do
      IF Length (Menu^.Item [NMenu, Contador]) > Largo Then
		   Largo := Length (Menu^.Item [NMenu, Contador]);
End;

{╒══════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                              .St.                                ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘══════════════════════════════════════════════════════════════════════════╛}
Function St (Cantidad : Byte; Caracter : String): String;
Var
	Devolucion : String;
	Contador   : Byte;
Begin
	Devolucion := '';

	For Contador := 1 TO Cantidad do
	Devolucion := Devolucion + Caracter;

	St := Devolucion;
End;

{╒══════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .UCase.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘══════════════════════════════════════════════════════════════════════════╛}
Function UCase (Cadena : String) : String;
Var
	Contador : Byte;
Begin
	FOR Contador := 1 TO Length (Cadena) DO
		Cadena [Contador] := UpCase (Cadena [Contador]);

   UCase := Cadena;
End;

{╒══════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .LCase.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘══════════════════════════════════════════════════════════════════════════╛}
Function LCase (Cadena : String) : String;
Var
	Contador   : Byte;
	Largo      : Byte;

Begin
	Largo  := Length (Cadena);

	For Contador := 1 TO Largo DO
      Cadena [Contador] := Chr (Ord (Cadena[Contador]) or $20);

	LCase := Cadena;
End;

{╒══════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Space.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘══════════════════════════════════════════════════════════════════════════╛}
Function Space (Cantidad : Byte) : String;
Begin
	Space := Copy (Espacios, 1, Cantidad);
End;

{╒══════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Left.                               ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘══════════════════════════════════════════════════════════════════════════╛}
Function Left (Cadena : String; Cantidad : Byte) : String;
Begin
	Left := Copy (Cadena, 1, Cantidad);
End;

{╒══════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Rigth.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘══════════════════════════════════════════════════════════════════════════╛}
Function Rigth (Cadena : String; Cantidad : Byte) : String;
Begin
	Rigth := Copy (Cadena, Length (Cadena) - Cantidad + 1, Length (Cadena));
End;

{╒══════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .LTrim.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘══════════════════════════════════════════════════════════════════════════╛}
Function LTrim (Cadena : String) : String;
Begin
   LTrim := Cadena;
	IF (Cadena[1] <> ' ') OR (Cadena = '') THEN Exit;

	Repeat
		Delete (Cadena, 1, 1);
	Until (Cadena[1] <> ' ') or (Cadena = '');
   LTrim := Cadena;
End;

{╒══════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .RTrim.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘══════════════════════════════════════════════════════════════════════════╛}
Function RTrim (Cadena : String) : String;
Begin
   RTrim := Cadena;
	IF (Cadena [Length (Cadena)] <> ' ') OR (Cadena = '') THEN Exit;

	Repeat
		Delete (Cadena, Length (Cadena), 1);
	Until (Cadena [Length (Cadena)] <> ' ') or (Cadena = '');
   RTrim := Cadena;
End;

{╒══════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .LRTrim.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘══════════════════════════════════════════════════════════════════════════╛}
Function LRTrim (Cadena : String) : String;
Begin
	LRTrim := LTrim (RTrim ((Cadena)));
End;

{╒══════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .BackSpace.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘══════════════════════════════════════════════════════════════════════════╛}
Procedure BackSpace (Var Cadena : String);
Begin
	IF Length (Cadena) <> 0 Then
	   Cadena := Copy (Cadena, 1, Length (Cadena) - 1);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .FormatoNro.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function FormatoNro (Separador : Char; Numero : LongInt) : String;
Var
   Contador  : Byte;
   NStr      : String;
   PuntoCont : Byte;

Begin
   Str (Numero, NStr);

   PuntoCont := 0;

   For Contador := Length (NStr) DownTo 1 Do
      Begin
         Inc (PuntoCont);

         IF (PuntoCont = 3) and (Contador <> 1) Then
            Begin
				   Insert (Separador, NStr, Contador);
               PuntoCont := 0;
            End;
      End;
   FormatoNro := NStr;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .NumAStr.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function NumAStr (Numero : LongInt; Largo : Byte) : String;
Var
   Devolucion : String;
   Contador   : Byte;

Begin
   Str (Numero : Largo, Devolucion);

   For Contador := 1 TO Largo DO
      IF Devolucion [Contador] = ' ' Then Devolucion [Contador] := '0';

   NumAStr := Devolucion;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                     .AumentarPosicion.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure AumentarPosicion (CadenaAux : String; Var Posicion : Byte);
Var
   Contador : Byte;
Begin
   Repeat
      Inc (Posicion);
      IF CadenaAux [Posicion] = ' ' Then Exit;
   Until FALSE;
End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .RestarPosicion.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure RestarPosicion (CadenaAux : String; Var Posicion : Byte);
Var
   Contador : Byte;
Begin
   Repeat
      Dec (Posicion);
      IF CadenaAux [Posicion] = ' ' Then Exit;
   Until FALSE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .IntroCTipo.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function IntroCTipo (Linea, Columna : Byte; Formato : String; Var Salida : String) : Byte;
Var
   Let        : String;
   Vacia      : Boolean;        { Se recibe cadena vacia ?? }
   Letra      : Byte;
   Fondo      : Byte;
   Contador   : Byte;
   CadenaAux  : String;
   Posicion   : Byte;
   Aux        : String;

Begin
   Letra      := ColorLetras (TextAttr);
   Fondo      := ColorFondo  (TextAttr);
   IntroCTipo := 0;
   CadenaAux  := '';

   IF Salida = '' Then Vacia := TRUE else Vacia := FALSE;

   CadenaAux[0] := Formato [0];

   For Contador := 1 to Length (Formato) Do
      IF Pos (Formato [Contador], '#$@') <> 0 Then
         Begin
  		      IF Vacia Then Salida [Contador] := ' ';
            CadenaAux [Contador] := ' ';
         End
      else
         Begin
      	   IF Vacia Then Salida [Contador] := Formato [Contador];
            CadenaAux [Contador] := Formato [Contador];
         End;

   Aux    := Salida;
   Salida := CadenaAux;

   IF not Vacia Then
      For Contador := 1 to Length (Aux) do
         Salida [Contador] := Aux [Contador];

   IF not Vacia Then
      Begin
		   Posicion := Length (Aux) + 1;
			While (Salida [Posicion] <> ' ') and not (Posicion = Length (Salida) + 1) do
			   Inc (Posicion);
      End
   else
      Posicion := 1;

   SalvarCursor;
   CursorOn;

   Repeat
      Let := '';
      Color (Letra, Fondo);
      RowCol (Linea, Columna, Salida);

      GotoXY (Columna + Posicion - 1 -
		(Ord ((Posicion -1 = Length (Salida)) and
		((Mem [VSeg : ((Linea-1) * 160 + (Columna+Posicion-2) * 2) + 1] = ColorLF (8, 7))))), Linea);

      Especial := LeeTecla (Tec);

      IF Especial THEN
	      Case Tec Of
   	      #80: Begin; IntroCTipo := 80; RecuperarCursor; Exit; End;
      	   #72: Begin; IntroCTipo := 72; RecuperarCursor; Exit; End;
      	   #77: Begin; IntroCTipo := 77; RecuperarCursor; Exit; End;
      	   #75: Begin; IntroCTipo := 75; RecuperarCursor; Exit; End;
            else
               Begin
                  For Contador := 1 to 10 do
                     IF IntroDevs [Contador] = Tec Then
                        Begin
                           IntroCTipo := Ord (Tec);
                           RecuperarCursor;
                           Exit;
                        End;
               End;
	      End
      else
	      Case Tec Of
   	      #13: Begin; RecuperarCursor; Exit; End;
	         #27: Begin; IntroCTipo := 27; RecuperarCursor; Exit; End;
	         #09: Begin; IntroCTipo := 9;  RecuperarCursor; Exit; End;
	         #08: IF Length (Salida) <> 0 THEN
				        Begin;
                       IF Posicion <> 1 Then
							     RestarPosicion (CadenaAux, Posicion);
						     Salida [Posicion] := CadenaAux [Posicion];
						  End;
	         else
				   Begin
                 IF Formato [Posicion] = '#' Then Let := Nums + ' ';
                 IF Formato [Posicion] = '@' Then Let := Mays + Mins + ' ';
                 IF Formato [Posicion] = '$' Then Let := Nums + Mays + Mins + ' ';

					  IF (Pos (Tec, Let) <> 0) THEN
					     Begin
 							  IF Posicion <= Length (Salida) Then
   						     Begin
	   						     Salida [Posicion] := Tec;
                             IF Posicion = Length (Salida) Then
                                Posicion := Length (Salida) + 1
                             else
                                AumentarPosicion (CadenaAux, Posicion);
                       End
                    End
               End;
	      End;
   Until FALSE;

 	RecuperarCursor;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Encriptar.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Encriptar (Texto : String) : String;
Var
   Cont   : Byte;
   Salida : String;

Begin
   Salida := '';

   For Cont := 1 to Length (Texto) do
      Salida := Salida + Chr (Ord (Texto [Cont]) XOR 1415 and $1415);

   Encriptar := Salida;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .DesEncriptar.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function DesEncriptar (Texto : String) : String;
Var
   Cont   : Byte;
   Salida : String;

Begin
   Salida := '';

   For Cont := 1 to Length (Texto) do
      Salida := Salida + Chr (Ord (Texto [Cont]) OR 1415 and not $1415);

   DesEncriptar := Salida;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .FechaHora1.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure FechaHora1;
Var
   Anio, Mes, Dia, DiaS : Word;
   Hora, Min, Seg, SSeg : Word;
   HoraStr, MinStr      : String[2];
   MesStr,  DiaSStr     : String[9];
   DiaStr               : String[2];
   Contador             : Byte;
   Senial               : ShortInt;
   SalvaTA              : Byte;

Begin
   SalvaTA := TextAttr;
   Senial  := 0;

   GetDate (Anio, Mes, Dia, DiaS);
   GetTime (Hora, Min, Seg, SSeg);

   Str (Hora, HoraStr);
   IF Length (HoraStr) = 1 Then HoraStr := '0' + HoraStr;
   Str (Min,  MinStr);
   IF Length (MinStr) = 1 Then MinStr := '0' + MinStr;
   Str (Dia, DiaStr);
   IF Length (DiaStr) = 1 Then DiaStr := ' ' + DiaStr;

   Case Mes Of
      01: MesStr := 'ENERO';
      02: MesStr := 'FEBRERO';
      03: MesStr := 'MARZO';
      04: MesStr := 'ABRIL';
      05: MesStr := 'MAYO';
      06: MesStr := 'JUNIO';
      07: MesStr := 'JULIO';
      08: MesStr := 'AGOSTO';
      09: MesStr := 'SETIEMBRE';
      10: MesStr := 'OCTUBRE';
      11: MesStr := 'NOVIEMBRE';
      12: MesStr := 'DICIEMBRE';
   End;

   Case DiaS Of
      0: DiaSStr := 'Domingo';
      1: DiaSStr := 'Lunes';
      2: DiaSStr := 'Martes';
      3: DiaSStr := 'Miércoles';
      4: DiaSStr := 'Jueves';
      5: DiaSStr := 'Viernes';
      6: DiaSStr := 'Sábado';
   End;

   Color (14, 5); ImpAMem (11, 57 + 5 - Length (MesStr) div 2, MesStr);
   Color (01, 3); ImpAMem (15, 57 + 5 - Length (DiaSStr) div 2, DiaSStr);

   Color (02, 0);
	ImpAMem (13, 69, HoraStr);
   ImpAMem (13, 72, MinStr);

   Color (10, 0);
   If Seg MOD 2 = 0 Then
	   ImpAMem (13, 71, ':')
   else
	   ImpAMem (13, 71, ' ');

   Color (0, 7);

   For Contador := 1 to 2 do
      IF DiaStr [Contador] <> ' ' Then
         Case DiaStr [Contador] Of
            '1': Begin
                    ImpAMem (12, 55 + Senial + (4 * Contador), ' ╖ ');
                    ImpAMem (13, 55 + Senial + (4 * Contador), ' ║ ');
                    ImpAMem (14, 55 + Senial + (4 * Contador), ' ╨ ');
                 End;
            '2': Begin
                    ImpAMem (12, 55 + Senial + (4 * Contador), '──╖');
                    ImpAMem (13, 55 + Senial + (4 * Contador), '╓─╜');
                    ImpAMem (14, 55 + Senial + (4 * Contador), '╙──');
                 End;
            '3': Begin
                    ImpAMem (12, 55 + Senial + (4 * Contador), '──╖');
                    ImpAMem (13, 55 + Senial + (4 * Contador), ' ─╢');
                    ImpAMem (14, 55 + Senial + (4 * Contador), '──╜');
                 End;
            '4': Begin
                    ImpAMem (12, 55 + Senial + (4 * Contador), '╥ ╥');
                    ImpAMem (13, 55 + Senial + (4 * Contador), '╙─╢');
                    ImpAMem (14, 55 + Senial + (4 * Contador), '  ╨');
                 End;
            '5': Begin
                    ImpAMem (12, 55 + Senial + (4 * Contador), '╓──');
                    ImpAMem (13, 55 + Senial + (4 * Contador), '╙─╖');
                    ImpAMem (14, 55 + Senial + (4 * Contador), '──╜');
                 End;
            '6': Begin
                    ImpAMem (12, 55 + Senial + (4 * Contador), '╓─┐');
                    ImpAMem (13, 55 + Senial + (4 * Contador), '╟─╖');
                    ImpAMem (14, 55 + Senial + (4 * Contador), '╙─╜');
                 End;
            '7': Begin
                    ImpAMem (12, 55 + Senial + (4 * Contador), '──╖');
                    ImpAMem (13, 55 + Senial + (4 * Contador), ' ─╢');
                    ImpAMem (14, 55 + Senial + (4 * Contador), '  ╨');
                 End;
            '8': Begin
                    ImpAMem (12, 55 + Senial + (4 * Contador), '╓─╖');
                    ImpAMem (13, 55 + Senial + (4 * Contador), '╟─╢');
                    ImpAMem (14, 55 + Senial + (4 * Contador), '╙─╜');
                 End;
            '9': Begin
                    ImpAMem (12, 55 + Senial + (4 * Contador), '╓─╖');
                    ImpAMem (13, 55 + Senial + (4 * Contador), '╙─╢');
                    ImpAMem (14, 55 + Senial + (4 * Contador), ' ─╜');
                 End;
            '0': Begin
                    ImpAMem (12, 55 + Senial + (4 * Contador), '╓─╖');
                    ImpAMem (13, 55 + Senial + (4 * Contador), '║∙║');
                    ImpAMem (14, 55 + Senial + (4 * Contador), '╙─╜');
                 End;
   	   End
      else
		   Senial := -2;

   TextAttr := SalvaTA;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .FechaHora2.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure FechaHora2;
Var
   Anio, Mes, Dia, DiaS : Word;
   Hora, Min, Seg, SSeg : Word;
   HoraStr, MinStr      : String[5];
   DiaStr, DiaSStr      : String[9];
   CadDia               : String[12];
   Contador             : Byte;
   Senial               : ShortInt;
   SalvaTA              : Byte;

Begin
   SalvaTA := TextAttr;
   Senial  := 0;

   GetDate (Anio, Mes, Dia, DiaS);
   GetTime (Hora, Min, Seg, SSeg);

   Str (Hora, HoraStr);
   IF Length (HoraStr) = 1 Then HoraStr := '0' + HoraStr;
   Str (Min,  MinStr);
   IF Length (MinStr) = 1 Then MinStr := '0' + MinStr;

   Str (Dia, DiaStr);

   Case DiaS Of
      0: DiaSStr := 'Domingo';
      1: DiaSStr := 'Lunes';
      2: DiaSStr := 'Martes';
      3: DiaSStr := 'Miércoles';
      4: DiaSStr := 'Jueves';
      5: DiaSStr := 'Viernes';
      6: DiaSStr := 'Sábado';
   End;

   CadDia  := DiaSStr + ' ' + DiaStr;
   HoraStr := HoraStr + ':' + MinStr;

   Color (9, 0); ImpAMem (6, 65 + 6 - Length (CadDia) div 2, DiaSStr);
   Color (3, 0); ImpAMem (6, 65 + 6 - Length (CadDia) div 2 + Length (CadDia) - 1, DiaStr);

   Color (10, 0);
   If Seg MOD 2 = 0 Then
	   ImpAMem (3, 71, ':')
   else
	   ImpAMem (3, 71, ' ');

   Color (2, 0);

   For Contador := 1 to 5 do
      IF HoraStr [Contador] <> ' ' Then
         Case HoraStr [Contador] Of
            '1': Begin
      			     ImpAMem (2, 60 + Senial + (4 * Contador), ' ╖ ');
                    ImpAMem (3, 60 + Senial + (4 * Contador), ' ║ ');
                    ImpAMem (4, 60 + Senial + (4 * Contador), ' ╨ ');
                 End;
            '2': Begin
                    ImpAMem (2, 60 + Senial + (4 * Contador), '──╖');
                    ImpAMem (3, 60 + Senial + (4 * Contador), '╓─╜');
                    ImpAMem (4, 60 + Senial + (4 * Contador), '╙──');
                 End;
            '3': Begin
                    ImpAMem (2, 60 + Senial + (4 * Contador), '──╖');
                    ImpAMem (3, 60 + Senial + (4 * Contador), ' ─╢');
                    ImpAMem (4, 60 + Senial + (4 * Contador), '──╜');
                 End;
            '4': Begin
                    ImpAMem (2, 60 + Senial + (4 * Contador), '╥ ╥');
                    ImpAMem (3, 60 + Senial + (4 * Contador), '╙─╢');
                    ImpAMem (4, 60 + Senial + (4 * Contador), '  ╨');
                 End;
            '5': Begin
                    ImpAMem (2, 60 + Senial + (4 * Contador), '╓──');
                    ImpAMem (3, 60 + Senial + (4 * Contador), '╙─╖');
                    ImpAMem (4, 60 + Senial + (4 * Contador), '──╜');
                 End;
            '6': Begin
                    ImpAMem (2, 60 + Senial + (4 * Contador), '╓─┐');
                    ImpAMem (3, 60 + Senial + (4 * Contador), '╟─╖');
                    ImpAMem (4, 60 + Senial + (4 * Contador), '╙─╜');
                 End;
            '7': Begin
                    ImpAMem (2, 60 + Senial + (4 * Contador), '──╖');
                    ImpAMem (3, 60 + Senial + (4 * Contador), ' ─╢');
                    ImpAMem (4, 60 + Senial + (4 * Contador), '  ╨');
                 End;
            '8': Begin
                    ImpAMem (2, 60 + Senial + (4 * Contador), '╓─╖');
                    ImpAMem (3, 60 + Senial + (4 * Contador), '╟─╢');
                    ImpAMem (4, 60 + Senial + (4 * Contador), '╙─╜');
                 End;
            '9': Begin
                    ImpAMem (2, 60 + Senial + (4 * Contador), '╓─╖');
                    ImpAMem (3, 60 + Senial + (4 * Contador), '╙─╢');
                    ImpAMem (4, 60 + Senial + (4 * Contador), ' ─╜');
                 End;
            '0': Begin
                    ImpAMem (2, 60 + Senial + (4 * Contador), '╓─╖');
                    ImpAMem (3, 60 + Senial + (4 * Contador), '║∙║');
                    ImpAMem (4, 60 + Senial + (4 * Contador), '╙─╜');
                 End;
            ':': Senial := -4;
   	   End;

   TextAttr := SalvaTA;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .LimpiarPTrabajo.                      ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LimpiarPTrabajo;
Begin
   Llenar (9, 1, 22, 50, '░', ColorLF (1, 7));
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .PrintXY.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PrintXY (Linea, Columna, L, F : Byte; Cadena : String);
Var
   SalvaTA : Byte;

Begin
   SalvaTA := TextAttr;

   Color (L, F);
   ImpAMem (Linea, Columna, Cadena);

   TextAttr := SalvaTA;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .TArchivo.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function TArchivo (Archivo : PathStr) : LongInt;
Var
	Arch : File Of Byte;
   Attr : Word;
Begin
	Assign (Arch, Archivo);

   GetFAttr (Arch, Attr);          { Grabo los atributos y los pongo a 0 }
   SetFAttr (Arch, 0);             { para usar reset sin problemas       }

   Reset (Arch);
   TArchivo := FileSize (Arch);
   Close (Arch);

   SetFAttr (Arch, Attr);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .TecAbajo.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecAbajo (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Begin
	IF Actual <> Total Then
		Begin
			IF Ren = MaxR Then
				Begin
					Inc (Pri);
					Inc (Ult);
					Dec (Ren);
				End;

		   Inc (Actual);
			Inc (Ren);
			CambioTecs := TRUE;
		End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .TecArriba.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecArriba (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Begin
	IF Actual > 1 THEN
		Begin
	   	CambioTecs := TRUE;

			IF Ren = MinR THEN
	 			Begin
					Dec (Pri);
					Dec (Ult);
					Inc (Ren);
				End;

			Dec (Actual);
			Dec (Ren);
		End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .TecPgUp.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecPgUp (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Var
	PrimeraPagina : Boolean;

Begin
	IF Actual = 1 then Exit;

	PrimeraPagina := FALSE;
	CambioTecs := TRUE;

	Pri    := Pri - (MaxR - MinR);
	Ult    := Pri + (MaxR - MinR);
	Actual := Actual - (MaxR - MinR);

	IF Pri < -(MaxR - MinR) + 2 Then PrimeraPagina := TRUE;

	IF Pri < 1 Then
		Begin
			Pri    := 1;
			Ult    := 1 + (MaxR - MinR);
			Ren    := MaxR;
			Actual := Ult;
		End;

	IF PrimeraPagina = TRUE Then
		Begin
			Pri    := 1;
			Ult    := (MaxR - MinR) + 1;
			Actual := Pri;
			Ren    := MinR;
			IF Ult > Total Then Ult := Total;
		End;
End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .TecPgDn.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecPgDn (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Var
	UltimaPagina : Boolean;

Begin
	UltimaPagina := FALSE;
	IF Actual <> Total THEN
		Begin
			CambioTecs := TRUE;
			Ult    := Ult + (MaxR - MinR);
			Pri    := Ult - (MaxR - MinR);
			Actual := Actual + (MaxR - MinR);

			IF Ult > Total + (MaxR - MinR) - 1 Then UltimaPagina := TRUE;

			IF Ult > Total Then
				Begin
					Ult    := Total;
					Pri    := Ult - (MaxR - MinR);
					Actual := Ult - (MaxR - MinR);
					Ren    := MinR;
				End;

			IF UltimaPagina = TRUE THEN
				Begin
					Ult    := Total;
					Pri    := Ult - (MaxR - MinR);
					IF Pri < 1 Then Pri := 1;
					Actual := Ult;
					Ren    := MaxR;
				End;
		End;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .TecHome.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecHome (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Begin
	IF Actual <> 1 THEN
	  	Begin
			CambioTecs := TRUE;
   		Actual     := 1;
	     	Ren        := MinR;
	   	Pri        := 1;
	      Ult        := Pri + (MaxR - MinR);
         IF Ult > Total Then Ult := Total;
		End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .TecEnd.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecEnd (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Begin
	IF Actual <> Total Then
		Begin
			CambioTecs := TRUE;
         Ult    := Total;
         Actual := Total;

			IF Total >= (MaxR - MinR + 1) THEN
	         Begin
	           	Ren := MaxR;
					Pri := Ult - (MaxR - MinR);
	        	End
			else
				Begin
					Ren := MinR + Total;
					Pri := 1;
				End;
		End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .CheckLogica.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CheckLogica (Var Unidad : Byte);
Begin
   Regs.AX := $440E;
   Regs.BX := Unidad;
   MsDos (Regs);
   IF (Regs.AL = Regs.BX) or (Regs.AL = 0) Then Exit else Unidad := Regs.AL;
End;

{╒══════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .GetDatoL.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘══════════════════════════════════════════════════════════════════════════╛}
Function GetDatoL (A : Integer) : String;
Var
   NBloque : Byte;

Begin
   NBloque := ((A - 1) DIV MaxDato) + 1;

   GetDatoL := DatosLR [NBloque]^ [A - ((NBloque - 1) * MaxDato)];
End;

{╒══════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .PutDato.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘══════════════════════════════════════════════════════════════════════════╛}
Procedure PutDatoL (A : Integer; Dato : T_UnDato);
Var
   NBloque : Byte;

Begin
   NBloque := ((A - 1) DIV MaxDato) + 1;

   DatosLR [NBloque]^ [A - ((NBloque - 1) * MaxDato)] := Dato;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .ImprimeItemsRAM.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImprimeItemsRAM (A, T, P, U : Integer);
Var
   Ren     : Byte;
   Cont    : Word;
   Cadena  : String;

Begin
   CursorOff;

   Ren := L^.R1;

   For Cont := P to U do
      Begin
         IF A = Cont Then
			   Color (L^.LetraA, L^.FondoA)
         else
			   Color (L^.Letra, L^.Fondo);

         Cadena := GetDatoL (Cont);

         Cadena := Copy (Cadena, 1, L^.C2 - L^.C1 + 1);
         ImpAMem (Ren, L^.C1, Cadena);

         Inc (Ren);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .ActualizaVars.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ActualizaVars (Var A, P, U, T, R : Integer);
Var
   Maximo : Byte;

Begin
   Maximo := L^.R2 - L^.R1 + 1;

   IF A <= Maximo Then
      Begin
         P := 1;
         U := Maximo;
         IF U > T Then U := T;
         R := L^.R1 + A - 1;
         Exit;
      End;

   IF A >= (T - Maximo) + 1 Then
      Begin
         U := T;
         P := U - Maximo + 1;
         R := L^.R1 + (A - (T - Maximo + 1));
         Exit;
      End;

   P := A;
   U := A + Maximo - 1;
   R := L^.R1;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .ImprimeBus.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImprimeBus;
Begin
   Color   (L^.Bus.L, L^.Bus.F);
   ImpAMem (L^.Bus.Y, L^.Bus.X, St (L^.Bus.Max, ' '));
   RowCol  (L^.Bus.Y, L^.Bus.X, L^.Bus.Cad);

   IF Length (L^.Bus.Cad) = L^.Bus.Max Then
	   GotoXY (WhereX - 1, WhereY);

   CursorOn;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .BusquedaRAM.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure BusquedaRAM (Tec : Char; Var A, T : Integer);
Var
   Contador : Integer;
   Cadena   : String;

Begin
   IF L^.Bus.X = 0 Then Exit;              { No hacer busqueda veloz }

   Case Tec Of
      #00: Begin
		        ImprimeBus;
				  Exit;
		     End;
      #08: BackSpace (L^.Bus.Cad);
      else IF Length (L^.Bus.Cad) < L^.Bus.Max Then
		        L^.Bus.Cad := L^.Bus.Cad + Tec
   End;

   ImprimeBus;

   For Contador := 1 to T do
      Begin
         Cadena := GetDatoL (Contador);
         Cadena := UCase (Cadena);

		   IF Pos (Ucase (L^.Bus.Cad), LTrim (Cadena)) = 1 Then
            Begin
               A := Contador;
               Exit;
            End
      End;

   BackSpace (L^.Bus.Cad);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .LiberarDatosLR.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LiberarDatosLR;
Var
   Contador : Byte;

Begin
   For Contador := 1 to MaxBloque do
      IF DatosLR [Contador] <> nil then Dispose (DatosLR [Contador]);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .AcortarCTel.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure AcortarCTel (Var Telefono : String);
Begin
   Telefono := RTrim (Telefono);
   IF Telefono [Length (Telefono)] = '/' Then Begin BackSpace (Telefono); Telefono := RTrim (Telefono);End;
   IF Telefono [Length (Telefono)] = '-' Then Begin BackSpace (Telefono); Telefono := RTrim (Telefono);End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .ListadoRAM.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function ListadoRAM (Var A, T, xP, xU, xR : Integer) : Byte;
Var
   P, U, R  : Integer;
   Contador : Integer;
   LargoC   : Byte;
   Cadena   : String;
   AStr     : String [4];
   TStr     : String [4];

Begin
   L^.Bus.Cad := '';
   SalvarCursor;

   IF A = 0 Then A := 1;
   LargoC := L^.C2 - L^.C1 + 1;

   IF xR = 0 Then
	   Begin
		   IF A = 1 Then
		      Begin
				   R := L^.R1;
		         P := 1;
		         U := (L^.R2 - L^.R1 + 1);
		         IF U > T Then U := T;
		      End
		   else
		      Begin
		         R := L^.R2;

		         IF A < (L^.R2 - L^.R1 + 1) Then
		            R := L^.R1 + A - 1;

		         IF A <= (L^.R2 - L^.R1 + 1) Then
				      Begin
				         P := 1;
				         U := (L^.R2 - L^.R1 + 1);
                     IF U > T Then U := T;
				      End
				   else
					   Begin
						   U := A;
				         P := U - (L^.R2 - L^.R1 + 1) + 1;
				         IF P < 1 Then P := 1;
				      End;
		      End;
      End
   else
      Begin
         P := xP;
         U := xU;
         R := xR;
      End;

   CambioTecs := TRUE;

   Repeat
      Str (A, AStr);
      Str (T, TStr);

      Color (9, 0);
      ImpAMem (3, 72, '    /    ');
      Color (3, 0);
      ImpAMem (3, 76 - Length (AStr), AStr);
      ImpAMem (3, 77, TStr);

      IF CambioTecs Then ImprimeItemsRAM (A, T, P, U);

      BusquedaRAM (#0, A, T);

      Especial := LeeTecla (Tec);

      xR := R;
      xU := U;
      xP := P;

      IF Especial Then
         Case Tec Of
	         #80: Begin; L^.Bus.Cad := ''; TecAbajo  (A, T, R, L^.R1, L^.R2, P, U); End;
	         #72: Begin; L^.Bus.Cad := ''; TecArriba (A, T, R, L^.R1, L^.R2, P, U); End;
	         #71: Begin; L^.Bus.Cad := ''; TecHome   (A, T, R, L^.R1, L^.R2, P, U); End;
	         #79: Begin; L^.Bus.Cad := ''; TecEnd    (A, T, R, L^.R1, L^.R2, P, U); End;
	         #73: Begin; L^.Bus.Cad := ''; TecPgUp   (A, T, R, L^.R1, L^.R2, P, U); End;
	         #81: Begin; L^.Bus.Cad := ''; TecPgDn   (A, T, R, L^.R1, L^.R2, P, U); End;
	         #77:; #75:;
            #59: Begin ListadoRAM := 59; Break; End;
            #60: Begin ListadoRAM := 60; Break; End;
            #61: Begin ListadoRAM := 61; Break; End;
            #62: Begin ListadoRAM := 62; Break; End;
            #63: Begin ListadoRAM := 63; Break; End;
            #64: Begin ListadoRAM := 64; Break; End;
            #65: Begin ListadoRAM := 65; Break; End;
            #66: Begin ListadoRAM := 66; Break; End;
            #67: Begin ListadoRAM := 67; Break; End;
            #68: Begin ListadoRAM := 68; Break; End;
         End
      else
         Case Tec Of
            #27: Begin ListadoRAM := 27; Break; End;
            #13: Begin ListadoRAM := 13; Break; End;
            #32: Begin ListadoRAM := 32; Break; End;
            else Begin
                    { Una vez que devuelve el A, actualizar las otras vars }
				        BusquedaRAM (Tec, A, T);
                    ActualizaVars (A, P, U, T, R);
                 End;
         End;
   Until FALSE;

   RecuperarCursor;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .Porcentaje.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Porcentaje (Linea, Columna, Largo, Actual, Total : LongInt) : Byte;
Begin
   IF Actual = 0 Then Actual := 1;
   Porcentaje := Actual * 100 div Total;

   Actual := Largo * Actual div Total;

   Color (Porc^.Hecho.L, Porc^.Hecho.F);
   RowCol (Linea, Columna, St (Actual, Porc^.CHecho));

   Color (Porc^.Hecho.L, Porc^.NoHecho.F);
   RowCol (Linea, Columna + Actual, St (Largo - Actual, Porc^.CNHecho));
End;

{-------------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                             .InicCalc.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{-------------------------------------------------------------------------}
Procedure InicCalc;
Begin
	Result := '';
	Cadena := '0';
   OpActual := 1;
	Operando1 := '';
   Operando2 := '';
   Operacion := '=';
End;

{-------------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .MostrarCad.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{-------------------------------------------------------------------------}
Procedure MostrarCad;
Var
	cont : Byte;
Begin
	IF Length (Cadena) > TamCalc Then
		Delete (Cadena, TamCalc + 1, Length (Cadena) - TamCalc);

   TextColor (LetraCad);
   TextBackground (FondoCad);
   GotoXY (ColCad, RowCad);
   For cont := 1 TO TamCalc DO Write (' ');
	GotoXY (TamCalc - Length (Cadena) + ColCad, RowCad);
   Write (Cadena);
End;


{-------------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .DibujarCad.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{-------------------------------------------------------------------------}
Procedure DibujarCad;
Var
	x, y: Byte;
Begin
   x := WhereX;
	y := WhereX;
   TextColor (LetraCad);
   TextBackground (FondoCad);
   GotoXY (ColCad - 1, RowCad);
   Write ('           0 = ');
   GotoXY (x,y);
	TextColor (7);
   TextBackground (0);
End;





{-------------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .DibujarCalc.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{-------------------------------------------------------------------------}
Procedure DibujarCalc;
Begin
   MostrarOBJ (6, 23, Seg (P_Calc), Ofs (P_Calc));
   DibujarCad;
End;



{-------------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .BotonCalc.                           ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{-------------------------------------------------------------------------}
Procedure BotonCalc (Tec: Char);
Begin
   Color (4, 15);

   Case Tec Of
      '0': Begin GotoXY (29,19); Write (' 0 '); End;
      '.': Begin GotoXY (35,19); Write (' . '); End;
      #13: Begin GotoXY (41,19); Write ('─┘'); End;
      '1': Begin GotoXY (29,17); Write (' 1 '); End;
      '2': Begin GotoXY (35,17); Write (' 2 '); End;
      '3': Begin GotoXY (41,17); Write (' 3 '); End;
      '4': Begin GotoXY (29,15); Write (' 4 '); End;
      '5': Begin GotoXY (35,15); Write (' 5 '); End;
      '6': Begin GotoXY (41,15); Write (' 6 '); End;
      '7': Begin GotoXY (29,13); Write (' 7 '); End;
      '8': Begin GotoXY (35,13); Write (' 8 '); End;
      '9': Begin GotoXY (41,13); Write (' 9 '); End;
      '+': Begin GotoXY (51,13); Write ('─┼─'); End;
      '-': Begin GotoXY (51,15); Write ('───'); End;
      '*': Begin GotoXY (51,17); Write ('  '); End;
      '/': Begin GotoXY (51,19); Write (' / '); End;
   End;

   DibujarCalc;
   MostrarCad;
End;


{-------------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                            .MostrarOp.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{-------------------------------------------------------------------------}
Procedure MostrarOp;
Begin
	TextColor (LetraOp);
   TextBackground (FondoOp);
   GotoXY (ColOp, RowOp);
   Write (Operacion);
End;







{-------------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .HayError.                            ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{-------------------------------------------------------------------------}
Procedure HayError;
Var
	Tecla: Char;
Begin
	Operacion := 'E';
	MostrarOp;
	Repeat
		Tecla := ReadKey;
	Until (Tecla = #13) OR (Tecla = #27);
	IF Tecla = #27 Then Halt;
	InicCalc;
	DibujarCad;
End;




{-------------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .SacaCeros.                           ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{-------------------------------------------------------------------------}
Procedure SacaCeros (Var Nro: String);
Var
   cont : Byte;
Begin
   IF Length (Nro) > TamCalc Then Delete (Nro, TamCalc + 1, 255);
	For cont := Length (Nro) DOWNTO Pos ('.', Nro) DO
		IF Nro[cont] = '0' Then
			Delete (Nro, cont, 1)
		ELSE
         Begin
				IF Nro[Length(Nro)] = '.' Then Delete (Nro, Length (Nro), 1);
         	Exit;
         End;
End;




{-------------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .Resultado.                           ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{-------------------------------------------------------------------------}
Function Resultado: String;
Var
   R   : String;
   Op1 : Double;
   Op2 : Double;
	Aux : Double;
	Cod : Integer;
Begin
   Aux := 0;
	Val (Operando1, Op1, Cod);
	Val (Operando2, Op2, Cod);

	IF (Operando1 = '') OR (Operando2 = '') Then
   	Begin
      	IF Operando1 = ''	Then Val (Operando2, Aux, Cod);
			IF Operando2 = '' Then Val (Operando1, Aux, Cod);
      End
   ELSE
		Case Operacion Of
      	'+':	Aux := Op1 + Op2;
      	'-':	Aux := Op1 - Op2;
      	'*':	Aux := Op1 * Op2;
      	'/':	IF Op2 <> 0 Then Aux := Op1 / Op2;
      	'%':	Aux := Op1 * Op2 / 100;
      	'=':  Aux := Op2;
      End;

   IF Aux > 99999999999.0 Then
   	Begin
         HayError;
         Resultado := '';
         Exit;
      End;

	Str (Aux : 0 : 9, R);
   SacaCeros (R);
   Resultado := R;
End;




{-------------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                             .Asignar.                           ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{-------------------------------------------------------------------------}
Procedure Asignar (Simbolo: Char);
Begin

   IF (Operacion = '=') AND (Simbolo = '=') Then
   	Begin
      	InicCalc;
         DibujarCad;
         Exit;
      End;

	IF OpActual = 1 Then
      Begin
   		Operando1 := Cadena;
   		Operacion := Simbolo;
			MostrarOp;
      End
   ELSE
   	Begin
      	Operando2 := Cadena;
         Result := Resultado;
			Operacion := Simbolo;
         IF (Result = '') Then
         	Begin
            	Operando1 := Cadena;
               Operando2 := '';
               IF Operacion = '=' Then Exit;
            End
         ELSE
         	Begin
               Cadena := Result;
            	Operando1 := Result;
               Operando2 := '';
					MostrarOp;
            	MostrarCad;
            End;
      End;

   Cadena := '';
   OpActual := 2;
End;




{-------------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .IngValores.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{-------------------------------------------------------------------------}
Procedure IngValores;
Var
   Cont : Byte;
   Total: Byte;
	Tecla: Char;
Begin

   Total := 0;

	Repeat
		Tecla := UpCase (ReadKey);
      IF Tecla = #0 Then Tecla := ReadKey;

      Case Tecla Of
      	'+':	Begin BotonCalc ('+'); Asignar ('+'); End;
      	'-':	Begin BotonCalc ('-'); Asignar ('-'); End;
      	'*':	Begin BotonCalc ('*'); Asignar ('*'); End;
      	'/':	Begin BotonCalc ('/'); Asignar ('/'); End;
      	'%':	Begin BotonCalc ('%'); Asignar ('%'); End;
      	#13:	Begin BotonCalc (#13); Asignar ('='); End;
         ELSE
            Begin
           		IF Pos (Tecla, '1234567890') <> 0 Then
            		Begin
                     IF Cadena = '0' Then Cadena := '';
		               BotonCalc (Tecla);
               		Cadena := Cadena + Tecla;
                  	MostrarCad;
            		End;
            	IF (Tecla = '.') Then
                  Begin
		               BotonCalc (Tecla);
                  	For Cont := 1 TO Length (Cadena) DO
                  		IF Cadena [Cont] = '.' Then Inc (Total);
							IF Total < 1 Then Cadena := Cadena + Tecla;
                     IF Length (Cadena) = 1 Then Cadena := '0.';
                     MostrarCad;
                     Total := 0;
                  End;

            	IF (Tecla = #8) Then
                  Begin
                     Cadena := Copy (Cadena, 1, Length (Cadena) - 1);
                     IF Cadena = '' Then Cadena := '0';
                     IF Cadena [Length (Cadena)] = '.' Then
                        Cadena := Copy (Cadena, 1, Length (Cadena) - 1);
                     MostrarCad;
                  End;
            End;
      End;
   Until Tecla = #27;

End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Calculadora.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Calculadora;
Var
   Contador : Integer;
   Fondo    : T_Pantalla;
   TAAnt    : Byte;

Begin
   AyudaT := 'Calculadora';
   AyudaC := 285;
   AyudaF := 288;

   TAAnt := TextAttr;

   Lee (1, 1, 25, 80, Fondo);

 { Prepara la pantalla }
   SalvarCursor;
   CursorOff;

   LlenarColor (1, 1, 25, 80, 8);

   ProcF2 := NoHaceNada;
   ProcF3 := NoHaceNada;

   InicCalc;
	DibujarCalc;
	IngValores;

  { Recupera todo bien }
   Escribe (1, 1, 25, 80, Fondo);
   RecuperarCursor;
   ProcF2 := Almanaque;
   ProcF3 := Calculadora;
   TextAttr := TAAnt;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .InitDatosMenu.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure InitDatosMenu;
Var
   ContadorM : Byte;
   ContadorI : Byte;

Begin
   New (Menu);
   PantallaM := NIL;

   FillChar (Menu^.Ayudas, SizeOf (Menu^.Ayudas), 0);

   Menu^.MaxMenu := 0;
   Menu^.Cuadro  := AnchoS;
   Menu^.Columna  [0].I := ComLineaMenu + 1;
   Menu^.Columna  [0].D := ComLineaMenu + 1;
   Menu^.BarraCol [0].I := ComLineaMenu + 1;
   Menu^.BarraCol [0].D := ComLineaMenu + 1;
   Menu^.Nombre   [0]   := '';

   For ContadorM := 1 To MaximoMenu DO
   	Begin
         Menu^.Maximo   [ContadorM]   := 0;
         Menu^.Tipo     [ContadorM]   := Normal;
         Menu^.Nombre   [ContadorM]   := '';
         Menu^.Columna  [ContadorM].I := 0;
         Menu^.Columna  [ContadorM].D := 0;
         Menu^.BarraCol [ContadorM].I := 0;
         Menu^.BarraCol [ContadorM].D := 0;

		   For ContadorI := 1 To MaximoItem Do
      	   Begin
				   Menu^.Item   [ContadorM, ContadorI] := '';
               Menu^.TSens  [ContadorM, ContadorI] := 0;
               Menu^.HotKey [ContadorM, ContadorI].Tecla    := #0;
               Menu^.HotKey [ContadorM, ContadorI].Especial := FALSE;
            End;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .CentrarEnCadena.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function CentrarEnCadena (Original : String; ACentrar : String) : String;
Var
   PosiCad : Byte;

Begin
   PosiCad := ((Length (Original) div 2) - (Length (ACentrar) div 2)) + 1;

   Delete (Original, PosiCad, Length (ACentrar));
   Insert (ACentrar, Original, PosiCad);

   CentrarEnCadena := Original;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Existe.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Existe (Archivo : PathStr): Boolean;
Var
   Arch : File;
   Attr : Word;
Begin
   IF Archivo = '' Then Exit;

   Assign (Arch, Archivo);
   GetFAttr (Arch, Attr);

   Existe := (DOSError = 0) and (IOResult = 0);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .TecAbajoT.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecAbajoT (Var P, U, T, M : Integer);
Begin
   IF U <> T Then
      Begin
         Inc (U);
         Inc (P);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .TecArribaT.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecArribaT (Var P, U, T, M : Integer);
Begin
   IF P <> 1 Then
      Begin
         Dec (P);
         Dec (U);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .TecHomeT.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecHomeT (Var P, U, T, M : Integer);
Begin
   P := 1;
   U := M;
   IF U > T Then U := T;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .TecEndT.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecEndT (Var P, U, T, M : Integer);
Begin
   U := T;

   IF T > M Then
      P := U - M + 1
   else
      P := 1;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .TecPgDnT.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecPgDnT (Var P, U, T, M : Integer);
Begin
   IF U <> T Then Inc (U, M);

   IF U > T Then U := T;

   IF T > M Then
      P := U - M + 1
   else
      P := 1;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .TecPgUpT.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecPgUpT (Var P, U, T, M : Integer);
Begin
   IF P <> 1 Then Dec (P, M);
   IF P < 1 Then P := 1;

   U := P + M - 1;
   IF U > T Then U := T;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .ImprimeItemsLT.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImprimeItemsLT (R, C1, C2 : Byte; P, U : Integer; Datos : T_p_Textos);
Var
   Contador : Byte;

Begin
   For Contador := P to U do
      Begin
         RowCol (R, C1, Copy (Datos ^[Contador], 1, C2 - C1 + 1));
         Tab (C2);
			Inc (R);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .ListadoTexto.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ListadoTexto (R1, C1, R2, C2 : Byte; Datos : T_p_Textos; T : Integer);
Var
   P, U, M : Integer;

Begin
   IF Datos = Nil Then Exit;

   M := (R2 - R1 + 1);
   P := 1;
   U := M;
   IF U > T Then U := T;

   Repeat
      ImprimeItemsLT (R1, C1, C2, P, U, Datos);

      Especial := LeeTecla (Tec);

      IF Especial Then
		   Case Tec Of
            #80: TecAbajoT  (P, U, T, M);
            #72: TecArribaT (P, U, T, M);
            #71: TecHomeT   (P, U, T, M);
            #79: TecEndT    (P, U, T, M);
            #73: TecPgUpT   (P, U, T, M);
            #81: TecPgDnT   (P, U, T, M);
         End
      else
         Case Tec Of
            #27: Exit;
            #13: Exit;
         End;

   Until FALSE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│▒▒▒▌                        Inicializacion                          ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
Var
   Contador : Byte;

Begin
{ Pantalla }

	IF Mem [$40 : $49] = 7 Then
	   VSeg := $B000          { Monitor Monocromatico }
	else
	   VSeg := $B800;         { Monitor Color }

   Brillo   := FALSE;
   RSombra  := FALSE;
   CRSombra := 8;

	New (DatosCursor);
   SalvarCursor;


{ Teclado }

	Proc1      := NoHaceNada;
	Proc2      := NoHaceNada;
   Proc3      := NohaceNada;
	ProcF1     := NoHaceNada;
	ProcF2     := NoHaceNada;
	ProcF3     := NoHaceNada;
	ProcD      := NoHaceNada;
   CambioTecs := FALSE;
   FillChar (IntroDevs, SizeOf (IntroDevs), 0);

{ Menu barra }

   New (Items);
   New (ColorM);
   New (VB);

   For Contador := 1 To MaximoI Do
      Items^[Contador] := '';

   VB^.Cuadro.L     := 0;
   VB^.Cuadro.F     := 7;
   VB^.Titulo.L     := 1;
   VB^.Titulo.F     := 3;
   ColorM^.ItemA.L  := 15;
   ColorM^.ItemA.F  := 6;
   ColorM^.Item.L   := 0;
   ColorM^.Item.F   := 7;
   ColorM^.Cuadro.L := 7;
   ColorM^.Cuadro.F := 0;
   ColorM^.Letra.L  := 15;
   ColorM^.Letra.F  := 7;
   ColorM^.LetraA.L := 15;
   ColorM^.LetraA.F := 6;
   ColorM^.Titulo.L := 0;
   ColorM^.Titulo.F := 7;

   FuncA := 0;
	FuncB := 0;
	FuncC := 0;
	FuncD := 0;

{ Menu descolgable }

   New (M);
   New (T);
   New (C);

   For Contador := 1 TO MaximoTextos Do
      Begin
		   T^[Contador] := '';
         C^[Contador] := '';
      End;

   InitDatosMenu;

{ Mensajes }

   M^.Titulo    := ' Mensaje ';
   M^.CTitulo.L := 0;
   M^.CTitulo.F := 15;
   M^.CCuadro.L := 7;
   M^.CCuadro.F := 4;
   M^.CTexto.L  := 7;
   M^.CTexto.F  := 4;
   M^.CItems.L  := 7;
   M^.CItems.F  := 4;
   M^.Dev       := 0;
   M^.CentroH   := 26;
   M^.CentroV   := 13;

{ MiniMenu }

   New (MM);
   MM^.CItem.L    := 7;
   MM^.CItem.F    := 4;
   MM^.CItemA.L   := 0;
   MM^.CItemA.F   := 7;
   MM^.CLetra.L   := 15;
   MM^.CLetra.F   := 4;
   MM^.CLetraA.L  := 15;
   MM^.CLetraA.F  := 7;
   MM^.CSombra.L  := 0;
   MM^.CSombra.F  := 7;
   MM^.Sombra     := FALSE;
   MM^.Separacion := 2;
   MM^.CentroH    := 26;

{ Listados }
   New (L);
   FillChar (DatosLR, SizeOf (DatosLR), 0);

   L^.R1      := 7;
   L^.R2      := 21;
   L^.C1      := 1;
   L^.C2      := 80;
   L^.Letra   := 7;
   L^.Fondo   := 0;
   L^.LetraA  := 14;
   L^.FondoA  := 8;
   L^.Bus.X   := 65;
   L^.Bus.Y   := 23;
   L^.Bus.Max := 14;
   L^.Bus.Cad := '';
   L^.Bus.L   := 15;
   L^.Bus.F   := 8;

{ Barras de porcentaje }

   Porc^.Hecho.L   := 11;
   Porc^.Hecho.F   := 7;
   Porc^.NoHecho.L := 1;
   Porc^.NoHecho.F := 7;
   Porc^.CHecho := '■';
   Porc^.CNHecho := '■';

End.