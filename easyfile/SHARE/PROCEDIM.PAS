Unit Procedim;

Interface

Uses Dos, Crt, Globales, Teclado;

{$L ASCII1.OBJ}
{$L ASCII2.OBJ}

{ Declaracion de Variables }

CONST
   SI = -1;
   NO =  0;

Const
	ASCII : Array [1..85] of Char = (#27,#49,#50,#51, #52,#53, #54,#55,#56,#57,
	                                 #48,#45, #61,#8, #9,#81, #87, #69,#82,#84,
												#89,#85,#73,#79,#80, #123,#125,#13,#0,#65,
												#83,#68,#70, #71, #72,#74,#75,#76,#58,#34,
												#126,#0, #124,#90,#88,#67,#86,#66,#78,#77,
												#60,#62,#63,#0,#0,#0, #32,#0, #84,#85,#86,
												#87,#88,#89,#90,#91,#92,#93,#0,#0,#55,#56,
												#57,#45,#52,#0,#54, #43,#49, #50,#51, #48,
	                                 #46,#135,#136);

Type Celda = Record
   Caracter : Byte;
   Atributo : Byte;
End;

Var
   CursorX    : Byte;      { Para SalvaCursor y RecuperaCursor }
   CursorY    : Byte;
   CursorCH   : Byte;
   CursorCL   : Byte;

Procedure Cls;
Procedure TablaASCII;
Procedure SalvaCursor;
Procedure RecuperaCursor;
Procedure Over (Row, Col, Letra, Fondo : Byte; Texto : String);
Function  Timer (h, m, s, c : WORD) : Double;
Procedure ImpAMem (Row, COl : byte; Texto : String);
Procedure Cursor (Modo : ShortInt);
Procedure Color  (Letra, Fondo : Byte);
Procedure RowCol (Ren, Col, Letra, Fondo : Byte; Texto : String);
Procedure Recuadro (Arriba, Izquierda, Abajo, Derecha, Letra, Fondo: Integer);
Procedure Box (Arriba, Izquierda, Abajo, Derecha, Letra, Fondo: Integer);
Procedure Tab (Posi : Byte);
Procedure Print (X, Y : Byte; Car : Char; Color : Byte);
Procedure Centrar (Row, Col, Let, Fon : Byte; Texto : String);
Procedure Pause;
Procedure Ventana (Arriba, Izquierda, Abajo, Derecha, Letra, Fondo : Byte; Titulo : String);
Procedure LimpiarVentana;
Procedure Clear (MinR, MinC, MaxR, MaxC, Letra, Fondo : Byte);
Function  MiniMenu (Row, Col : Byte; O1, O2, O3, O4 : String) : Byte;
Function  Len (Cadena : String) : Byte;
Procedure Lee     (R1, C1, R2, C2 : Byte; Var Vector : TPantalla);
Procedure Escribe (R1, C1, R2, C2 : Byte; Var Vector : TPantalla);
Procedure Llenar (R1, C1, R2, C2, Attr : Byte; Car : Char);
Procedure Mensaje (Texto : String);
Function  Pot (Base, Exponente : Word) : Word;
Function  LCase (Txt : String) : String;
Procedure UCase (Var Txt : String);
Function  Left (Texto : String; Long : Byte) : String;
Function  Rigth (Texto : String; Long : byte) : String;
Procedure NoEsp (Var Cadena : String);
Procedure SacaIzq (Var Cadena : String);
Procedure SacaDer (Var Cadena : String);
Function  Space (Posi : Byte) : String;
Function  St (Cant : Byte; Car : String): String;
Procedure Beep;
Procedure LBuffer;
Procedure BackSpace (Var Cadena : String);
Function  TomaNombre (Archivo : PathStr) : String;
Procedure Caja (Arriba, Izquierda, Abajo, Derecha, Letra, Fondo : Byte);
Function  CarsToUno (Cad : String) : String;
Function  FormatoHora  (Dato : LongInt) : String;
Function  FormatoFecha (Dato : LongInt) : String;
Function  GetTamanio   (Archivo : PathStr) : LongInt;
Function  Existe       (FileName : String): Boolean;
Function  EsDir        (FileName : String): Boolean;
Function  Tama         (GAt : Word; Numero : LongInt) : String;
Function  GetNom       (GAt : Word; N : String) : String;
Procedure SalvaAttr (Archivo : String);
Procedure RecuperaAttr (Archivo : String);
Function  HidSysDir (At : Word) : Boolean;
Function  HidSys (At : Word) : Boolean;
Function  Dir (At : Word) : Boolean;
Function  Hid (At : Word) : Boolean;
Function  Arc (At : Word) : Boolean;
Function  AttrStr (GAt : Word) : String;
Function  GetRuta (Ruta : String; Max : Byte) : String;
Procedure EjecutarAr (Archivo, P : String);
Procedure EjecutarCom;
Function  EnUnidad (Ruta : String) : Boolean;
Function  HidSysNom (Nom : String; At : Word) : String;
Procedure Abajo (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Procedure Arriba (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Procedure PgUp (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Procedure PgDn (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Procedure Home (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Procedure TecEnd (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Procedure DivideRutaNombre (Todo : String; Var Ruta : String; Var Nomb : String);
Procedure IrADos;
Procedure LeePantallaDOS;
Procedure PantallaDOS;
Procedure Panel1 (P1, NumPaneles : Byte);
Procedure Panel2 (P1, P2, NumPaneles : Byte);
Procedure Panel3 (P1, P2, P3, NumPaneles : Byte);
Procedure Panel4 (P1, P2, P3, P4, NumPaneles : Byte);
Procedure Paneles (P, Modo : ShortInt; P1, P2, P3, P4 : Byte);
Procedure RutaEnPanel (P : Byte; Letra, Fondo : Byte);
Procedure ClrAlt;
Procedure ClrFs;
Procedure LRuta (P, Letra, Fondo: Byte);
Procedure CuadritoEF;
Procedure CuadritoShare;

Implementation

Procedure ASCII1; external;
Procedure ASCII2; external;

Var
   Contador : Byte;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .BackSpace.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure BackSpace (Var Cadena : String);
Begin
   IF Length (Cadena) <> 0 Then
	   Cadena := Left (Cadena, Length (Cadena) - 1);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Pot.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Pot (Base, Exponente : Word) : Word;
Var
   Cont : Word;
   Res  : Word;
Begin
   Res := Base;
   For COnt := 1 TO Exponente  - 1 DO
       Begin
          Res := Res * Base;
       End;
   Pot := Res;
   IF Exponente = 0 Then Pot := 1;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .LBuffer.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LBuffer;
Var
   Reg   : Registers;
Begin
   Port[$60] := 0;

   Repeat
	   Reg.AH := 6;             { Lea sin pausa }
	   Reg.DL := $FF;           { Flag de 0 a 1 si no habia car }
	   Intr ($21, Reg);
	Until Reg.FLAGS AND FZero <> 0;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .St.                               ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function  St (Cant : Byte; Car : String): String;
Var
   Cad : String;
   Num : byte;
Begin
   Cad := '';
   FOR Num := 1 TO Cant DO
      Begin
		   Insert (Car, Cad, Num);
      End;
   St := Cad;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Beep.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Beep;
Var
   Snd : Word;
Begin

   Sound (5000);
   Delay (100);
   Sound (10000);
   Delay (200);
   NoSound;

  { Contador := 0;
   Repeat
      FOR Snd := 150 TO 8250 DO
          Sound(Snd);
      Delay(100);
      NoSound;
      Inc(Contador);
   Until Contador = 2; }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .UCase.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure UCase (Var Txt : String);
Begin
   FOR Contador := 1 TO Length(Txt) DO
       Txt[Contador] := UpCase(Txt[Contador]);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Space.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Space (Posi : Byte) : String;
Var
   Cadena : String;
Begin
   Cadena := '';
   Contador := 1;
   Repeat
      Cadena := Cadena + ' ';
      Inc(Contador);
   Until Contador = Posi;
   Space := Cadena;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Left.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Left;
Begin
   Left := Copy(Texto, 1, Long);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Rigth.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Rigth;
Begin
    Rigth := Copy(Texto, Length(Texto) - Long + 1, Length(Texto));
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .LCase.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function LCase;
Var
   N       : Byte;
   LC      : String;

BEGIN
   LC := '';

   For N := 1 TO Length(Txt) DO
      Begin;
         IF (Ord(Txt[N]) > 64) AND (Ord(Txt[N]) < 91) THEN
            Txt[N] := Chr(Ord(Txt[N]) + 32);

         LC := LC + Txt[N];
      End;
   LCase := LC;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .SacaDer.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SacaDer (Var Cadena : String);
Begin
   IF (Cadena[Length(Cadena)] <> ' ') OR (Cadena = '') THEN Exit;
   Repeat
      Delete (Cadena, Length(Cadena), 1);
   Until Cadena[Length(Cadena)] <> ' ';
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .SacaIzq.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SacaIzq (Var Cadena : String);
Begin
   IF (Cadena[1] <> ' ') OR (Cadena = '') THEN Exit;
   Repeat
      Delete (Cadena, 1, 1);
   Until Cadena[1] <> ' ';
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .NoEsp.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure NoEsp (Var Cadena : String);
Begin
   SacaIzq(Cadena);
   SacaDer(Cadena);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Mensaje.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Mensaje (Texto : String);
Var
   ColS   : Byte;
   ColF   : Byte;
   Vector : TPantalla;

Begin
   ColS := 40 - Length (Texto) DIV 2 - 2;
   ColF := 40 + Length (Texto) DIV 2 + 2;

   Lee (11, ColS - 2, 15, ColF + 2, Vector);

   Llenar (11, ColS - 2, 15, ColF + 2, 0, ' ');

   Recuadro (12, ColS, 14, ColF, 7, 0);
   RowCol (13, ColS + 2, 31, 0, Texto);

   Beep;
   Pause;
   LBuffer;

   Escribe (11, ColS - 2, 15, ColF + 2, Vector);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .MiniMenu.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function MiniMenu (Row, Col : Byte; O1, O2, O3, O4 : String) : Byte;
Var
   Opcion   : Byte;
   Especial : Boolean;
   Tec      : Char;
   Op, Max  : Byte;
   O        : Array[1..4] Of String;
   C        : Array[1..4] Of Byte;
   L        : Array[1..4] Of Char;
   Toco     : ShortInt;

Begin
   LBuffer;
   Toco := NO;
   O[1] := O1; O[2] := O2; O[3] := O3; O[4] := O4;
   L[1] := O1[3]; L[2] := O2[3];
   L[3] := O3[3]; L[4] := O3[3];
   C[1] := Col;
   C[2] := C[1] + Len (O[1]);
   C[3] := Col  + Len (O[1]) + Len (O[2]);
   C[4] := Col  + Len (O[1]) + Len (O[2]) + Len (O[3]);
   NoEsp (O[1]); NoEsp (O[2]); NoEsp (O[3]); NoEsp (O[4]);

   IF O3 = '' THEN Max := 2 ELSE
      IF O4 = '' THEN Max := 3 ELSE Max := 4;

   Op := 1;

   FOR Opcion := 1 TO Max DO
       Begin
		    IF Op <> Opcion THEN Color (7, 0) ELSE Color (0, 7);
             GotoXY (C[Opcion], Row); Write (O[Opcion]);
       End;

   Repeat
      Especial := DevTecla (Tec);

      IF Especial = FALSE THEN
         Begin
			   IF UPcase (Tec) = UPcase (L[1]) THEN Begin; Op := 1; Toco := SI; End;
            IF UPcase (Tec) = UPcase (L[2]) THEN Begin; Op := 2; Toco := SI; End;
            IF UPcase (Tec) = UPcase (L[3]) THEN Begin; Op := 3; Toco := SI; End;
            IF UPcase (Tec) = UPcase (L[4]) THEN Begin; Op := 4; Toco := SI; End;
            IF Tec = #13 THEN Toco := SI;
            IF Tec = #27 THEN Toco := SI;
         End
      ELSE
         Case Tec Of
            #77: Inc (Op);
            #75: Dec (Op);
         End;

      IF Op > Max THEN Op := 1;
      IF Op < 1 THEN Op := Max;

      FOR Opcion := 1 TO Max DO
          Begin
			    IF Op <> Opcion THEN Color (7, 0) ELSE Color (0, 7);
                GotoXY (C[Opcion], Row); Write (O[Opcion]);
          End;
   Until Toco = SI;

   IF Tec = #27 THEN Op := 0;
   Color (7, 0);

   MiniMenu := Op;

   FOR Opcion := 1 TO Max DO
		RowCol (Row, C[Opcion], 7, 0,  St(Length(O[Opcion]), ' '));
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Len.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Len;
Begin
   Len := 0;
   Len := Length (Cadena);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Tab.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Tab (Posi : Byte);
Var
   Cad : String;
Begin
   Cad := '                                                                                ';
   Cad := Copy(Cad, 1, Posi - WhereX);
   GotoXY (WhereX, WhereY);
   Write(Cad);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Pause.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Pause;
Var
   Especial : Boolean;
	Tec      : Char;

Begin
   Especial := DevTecla (Tec);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Centrar.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Centrar (Row, Col, Let, Fon : Byte; Texto : String);
Begin
   RowCol (Row, Col - (Length(Texto) DIV 2), Let, Fon, Texto);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Cursor.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Cursor;
Var
   Regs : Registers;

Begin
   IF Modo = NO THEN
   Begin
      Regs.AH:=$01;
      Regs.CH:=$20;
      Regs.CL:=$20;
      Intr($10, Regs);
   End
   ELSE
   Begin
      Regs.AH:=$01;
      Regs.CH:=$06;
      Regs.CL:=$07;
      Intr($10, Regs);
   End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .SalvaCursor.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SalvaCursor;
Var
   Reg : Registers;

Begin
   CursorX  := WhereX;
   CursorY  := WhereY;

   Reg.AH   := 3;
   Reg.BH   := 0;
   Intr ($10, Reg);

   CursorCH := Reg.CH;
   CursorCL := Reg.CL;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .RecuperaCursor.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure RecuperaCursor;
Var
   Reg : Registers;

Begin
   GotoXY (CursorX, CursorY);

   Reg.AH   := 1;
   Reg.CH := CursorCH;
   Reg.CL := CursorCL;

   Intr ($10, Reg);
End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Color.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Color;
Begin;
   TextColor(Letra); TextBackground(Fondo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .RowCol.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure RowCol (Ren, Col, Letra, Fondo : Byte; Texto : String);
BEGIN
   GotoXY (Col, Ren);
   Color (Letra, Fondo);
   Write(Texto);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Over.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Over (Row, Col, Letra, Fondo : Byte; Texto : String);
Begin
   GotoXY (Col, Row);
   Color  (Letra, Fondo);
	For Cont := 1 TO Length (Texto) DO
     	IF Texto [Cont] <> ' ' Then Write (Texto [Cont]) else GotoXY (WhereX + 1, Row);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Print.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Print (X, Y : Byte; Car : Char; Color : Byte);
Var
   VOfs : Word;

Begin
   VOfs := (( Y * 80 ) + X ) * 2;
   Mem[ VSeg : VOfs ]:= Ord( Car );
   Inc( VOfs );
   Mem[ VSeg : VOfs ]:= Color;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Recuadro.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Recuadro;
   Var
      Col, Row : Integer;
BEGIN;
   TextColor(Letra); TextBackground(Fondo);

   For Col := Izquierda + 1 TO Derecha - 1 DO
      BEGIN;
         GotoXY (Col, Arriba); Write('═');
         GotoXY (Col, Abajo);  Write('═');
      END;

   GotoXY (Izquierda, Abajo);  Write('╚');
   GotoXY (Izquierda, Arriba); Write('╔');
   GotoXY (Derecha, Arriba);   Write('╗');
   GotoXY (Derecha, Abajo);    Write('╝');

   For Row := Arriba + 1 TO Abajo - 1 DO
      BEGIN;
         GotoXY (Izquierda, Row); Write('║');
         GotoXY (Derecha,   Row); Write('║');
      END;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Box.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Box;
   Var
      Col, Row : Integer;
BEGIN;
   Llenar (Arriba, Izquierda, Abajo, Derecha, Letra, ' ');
   TextColor(Letra); TextBackground(Fondo);

   For Col := Izquierda + 1 TO Derecha - 1 DO
      BEGIN;
         GotoXY (Col, Arriba); Write('═');
         GotoXY (Col, Abajo);  Write('═');
      END;

   GotoXY (Izquierda, Abajo);  Write('╚');
   GotoXY (Izquierda, Arriba); Write('╔');
   GotoXY (Derecha, Arriba);   Write('╗');
   GotoXY (Derecha, Abajo);    Write('╝');

   For Row := Arriba + 1 TO Abajo - 1 DO
      BEGIN;
         GotoXY (Izquierda, Row); Write('║');
         GotoXY (Derecha,   Row); Write('║');
      END;

End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Ventana.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Ventana (Arriba, Izquierda, Abajo, Derecha, Letra, Fondo : Byte; Titulo : String);
Var
   Tit      : String;
   LTit     : Byte;
   Row, Col : Byte;

Begin
   Inc (VentCont);

   Vent^[VentCont].U := Arriba - 1;
	Vent^[VentCont].L := Izquierda - 3;
   Vent^[VentCont].D := Abajo + 1;
   Vent^[VentCont].R := Derecha + 3;

   Lee (Vent^[VentCont].U, Vent^[VentCont].L, Vent^[VentCont].D, Vent^[VentCont].R, Vent^[VentCont].C);

   Llenar (Arriba - 1, Izquierda - 3, Abajo + 1, Derecha + 3, Fondo, '█');

   LTit := Length(Titulo);
   Tit  := '╡ ' + Titulo + ' ╞';
   Recuadro (Arriba, Izquierda, Abajo, Derecha, Letra, Fondo);
   Color(Letra, Fondo);

   GotoXY (Izquierda + 2, Arriba - 1); Write('┌');
   GotoXY (Izquierda + Length(Tit) + 1, Arriba - 1); Write('┐');

   FOR Col := 1 TO LTit + 2 DO
      Begin GotoXY (Izquierda + 2 + Col, Arriba - 1); Write('─'); End;

   FOR Col := Izquierda + 1 TO Derecha DO
	   Begin; GotoXY (Col, Arriba + 1); Write('─'); End;

   GotoXY (Izquierda, Arriba + 1); Write('╟');
   GotoXY (Derecha, Arriba + 1); Write('╢');

   GotoXY (Izquierda + 2, Arriba + 1); Write('┴');
   GotoXY (Izquierda + Length(Tit) + 1, Arriba + 1); Write('┴');
   GotoXY (Izquierda + 2, Arriba); Write(Tit); Color (Fondo + 7, Fondo);
   GotoXY (Izquierda + 3, Arriba); Write (' ' + Titulo + ' ');
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .LimpirVentana.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LimpiarVentana;
Begin
   Escribe (Vent^[VentCont].U, Vent^[VentCont].L, Vent^[VentCont].D, Vent^[VentCont].R, Vent^[VentCont].C);
	Dec (VentCont);
End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Clear.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Clear (MinR, MinC, MaxR, MaxC, Letra, Fondo : Byte);
Var
   R : Byte;
Begin
   Color (Letra, FOndo);
   FOR R := MinR TO MaxR DO
      Begin
         GotoXy (MinC, R); Tab (MaxR);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Lee.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Lee (R1, C1, R2, C2 : Byte; Var Vector : TPantalla);
Var
    X, Y : Byte;
    D    : Word;

Begin
    For Y := R1 to R2 do
        For X := C1 to C2 do
            Begin
                D := ( ( Y - 1 ) * 80 + ( X - 1 ) ) * 2;
                Vector [Y,X].Caracter := Mem [VSeg : D];
                Vector [Y,X].Atributo := Mem [VSeg : D + 1];
            End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Escribe.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Escribe (R1, C1, R2, C2 : Byte; Var Vector : TPantalla);
Var
    X, Y : byte;
    D    : word;

Begin
    For Y := R1 to R2 do
        For X := C1 to C2 do
            Begin
                D := ( ( Y - 1 ) * 80 + ( X - 1 ) ) * 2;
                Mem [VSeg : D]     := Vector [Y,X].caracter;
                Mem [VSeg : D + 1] := Vector [Y,X].atributo;
            End;

End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Llenar.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Llenar (R1, C1, R2, C2, Attr : Byte; Car : Char);
Var
    X, Y : byte;
    D    : word;

Begin

    For Y := R1 to R2 do
        For X := C1 to C2 do
            Begin
                D := ( ( Y - 1 ) * 80 + ( X - 1 ) ) * 2;
                Mem [VSeg : D]     := Ord (Car);
                Mem [VSeg : D + 1] := Attr;
            End;

End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .TomaNombre.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function TomaNombre (Archivo : PathStr) : String;
Var
	Cont   : Byte;
Begin
   TomaNombre := '';
	For Cont := Length (Archivo) DOWNTO 1 DO
      IF Archivo[Cont] = '\' Then
      	Begin
         	TomaNombre := Copy (Archivo, Cont + 1, 12); Cont := 1;
         End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Caja.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Caja (Arriba, Izquierda, Abajo, Derecha, Letra, Fondo : Byte);
   Var
      Col, Row : Integer;
BEGIN;
   TextColor(Letra); TextBackground(Fondo);

   For Col := Izquierda + 1 TO Derecha - 1 DO
      BEGIN;
         GotoXY (Col, Arriba); Write('═');
         GotoXY (Col, Abajo);  Write('═');
      END;

   Color (0, Fondo); GotoXY (Izquierda - 1, Abajo);  Write('▌'); Color (Letra, Fondo); Write('╚');
   Color (0, Fondo); GotoXY (Izquierda - 1, Arriba); Write('▌'); Color (Letra, Fondo); Write('╔');
   GotoXY (Derecha, Arriba); Write('╗'); Color (0, Fondo); Write('▐'); Color (Letra, Fondo);
   GotoXY (Derecha, Abajo);  Write('╝'); Color (0, Fondo); Write('▐');

   For Row := Arriba + 1 TO Abajo - 1 DO
      BEGIN;
         Color (0, Fondo); GotoXY (Izquierda - 1, Row); Write('▌'); Color (Letra, Fondo); Write('║');
         GotoXY (Derecha, Row); Write('║'); Color (0, Fondo); Write('▐');
      END;

END;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Caja.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function CarsToUno (Cad : String) : String;
Var
	Pos94, Pos95, Pos96 : Boolean;
Begin
	Pos94 := Pos ('^', Cad) <> 0;
	Pos95 := Pos ('_', Cad) <> 0;
	Pos96 := Pos ('`', Cad) <> 0;

   While (Pos94) or (Pos95) or (Pos96) Do
   	Begin
      	IF Pos94 Then Cad[Pos('^', Cad)] := Chr(1);
      	IF Pos95 Then Cad[Pos('_', Cad)] := Chr(2);
      	IF Pos96 Then Cad[Pos('`', Cad)] := Chr(3);
			Pos94 := Pos ('^', Cad) <> 0;
			Pos95 := Pos ('_', Cad) <> 0;
			Pos96 := Pos ('`', Cad) <> 0;
      End;

	CarsToUno := Cad;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .FormatoHora.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function FormatoHora (Dato : LongInt) : String;
Var
   Dat     : DateTime;
   Dia, Mes, Hora, Min: String[2];
   Anio    : String[4];

Begin
   UnPackTime(Dato, Dat);

	Str(Dat.Day, Dia);
	Str(Dat.Hour, Hora);
	Str(Dat.Min, Min);
	IF Length(Hora) = 1 then Hora := '0' + Hora;
	IF Length(Min)  = 1 then Min  := '0' + Min;

   FormatoHora := Hora + ':' + Min;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .FormatoFecha.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function FormatoFecha (Dato : LongInt) : String;
Var
   Dat     : DateTime;
   Dia, Mes, Hora, Min: String[2];
   Anio    : String[4];
Begin
   UnPackTime(Dato, Dat);

   Str(Dat.Day, Dia);
	Str(Dat.Month, Mes);
	Str(Dat.Year, Anio);

	Anio := Copy(Anio, 3, 2);
   IF Length(Dia) = 1 then Dia := '0' + Dia;
	IF Length(Mes) = 1 then Mes := '0' + Mes;

   FormatoFecha := Dia  + '/' + Mes + '/' + Anio;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .GetNom.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function  GetNom (GAt : Word; N : String) : String;
Var
   NomCom  : String[12];
   Ext     : ExtStr;
   Nom     : NameStr;
   D       : DirStr;

Begin
   NomCom := '            ';

   FSplit (N, D, Nom, Ext);

   Insert (Nom, NomCom, 1);
	Insert (Copy(Ext, 2, 3), NomCom, 10);

   If GAt AND Directory = 0 Then N := LCase (NomCom);

   GetNom := N;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .GetTamanio.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function GetTamanio (Archivo : PathStr) : LongInt;
Var
	F : File Of Byte;
Begin
	Assign (F, Archivo);
   SalvaAttr (Archivo);
   Reset (F);
   GetTamanio := FileSize (F);
   Close (F);
   RecuperaAttr (Archivo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .SalvaAttr.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SalvaAttr (Archivo : String);
Var
   F : File;
Begin
   Inc (AttrCount);
   Assign (F, Archivo);
	GetFAttr (F, SaveAttr[AttrCount]);
   IF SaveAttr [AttrCount] AND $10 > 0 Then SaveAttr[AttrCount] := SaveAttr[AttrCount] - $10;
   SetFAttr (F, 0);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .RecuperaAttr.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure RecuperaAttr (Archivo : String);
Var
   F : File;
Begin
   Assign (F, Archivo);
	SetFAttr (F, SaveAttr[AttrCount]);
   Dec (AttrCount);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Existe.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Existe (FileName : String): Boolean;
Var
   F    : File;
   Attr : Word;
Begin
   Assign (F, FileName);
   GetFAttr (F, Attr);
   Existe := (DosError = 0) AND (IOResult = 0) AND (FileName <> '');
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .EsDir.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function EsDir (FileName : String): Boolean;
Var
   Atributos : Word;
   F         : File;
Begin
   Assign (F, FileName);
   GetFAttr (F, Atributos);
   IF Dir (Atributos) = TRUE THEN EsDir := TRUE ELSE EsDir := FALSE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .HidSys.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function HidSys;
Begin
   HidSys := FALSE;
   IF At AND Hidden  <> 0 THEN HidSys := TRUE;
   IF At AND SysFile <> 0 THEN HidSys := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .HidSysDir.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function HidSysDir;
Begin
   HidSysDir := FALSE;
   IF At AND Hidden    <> 0 THEN HidSysDir := TRUE;
   IF At AND SysFile   <> 0 THEN HidSysDir := TRUE;
   IF At AND Directory <> 0 THEN HidSysDir := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Arch.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Arc;
Begin
   Arc := TRUE;
   IF At AND Directory <> 0 THEN Arc := FALSE;
   IF At AND Hidden    <> 0 THEN Arc := FALSE;
   IF At AND SysFile   <> 0 THEN Arc := FALSE;
   IF At AND VolumeID  <> 0 THEN Arc := FALSE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Dir.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Dir;
Begin
   Dir := FALSE;
   IF At AND Directory <> 0 THEN Dir := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Hid.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Hid;
Begin
   Hid := FALSE;
   IF At AND Hidden <> 0 THEN Hid := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Tama.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Tama (GAt : Word; Numero : LongInt) : String;
VAR
   Cad        : String[14];
   Espacios   : String[14];
   Salida     : String[14];
   Largo      : Byte;

BEGIN
   Str (Numero, Cad);
   Largo := Length(Cad);

   Espacios := '              ';
   Salida   := '';

   Case Largo Of
      9: Salida := Left (Cad, 3) + ',' + Copy (Cad, 4, 3) + ',' + Rigth (Cad, 3);
      8: Salida := Left (Cad, 2) + ',' + Copy (Cad, 4, 3) + ',' + Rigth (Cad, 3);
      7: Salida := Left (Cad, 1) + ',' + Copy (Cad, 4, 3) + ',' + Rigth (Cad, 3);
      6: Salida := Left (Cad, 3) + ',' + Rigth (Cad, 3);
      5: Salida := Left (Cad, 2) + ',' + Rigth (Cad, 3);
      4: Salida := Left (Cad, 1) + ',' + Rigth (Cad, 3);
      3: Salida := Cad;
      2: Salida := Cad;
      1: Salida := Cad;
   End;

   Cad := Salida;
   Insert (Cad, Espacios, 12 - Length (Cad));
   Tama := Espacios;
                                         {  /- para que lo centre }
   IF GAt AND Directory <> 0 THEN Tama := ' <SUB--DIR>';
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .HidSysNom.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function HidSysNom (Nom : String; At : Word) : String;
Begin
   IF HidSys(At) = TRUE THEN
      Begin
         HidSysNom := UpCase(Nom[1]) + Copy(Nom, 2, 7) + '░' + UpCase(Nom[10]) + Rigth(Nom, 2)
      End
   ELSE
      HidSysNom := Nom;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Abajo.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Abajo;
Begin
   IF Actual <> Total Then
   Begin
      IF Ren = MaxR Then
         Begin
            Inc(Pri); Inc(Ult); Dec(Ren);
            Cambio := TRUE;
         End;
      Inc(Actual); Inc(Ren);
      Cambio := TRUE;
   End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Arriba.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Arriba;
Begin
   IF Actual > 1 THEN
      Begin
   	   IF Ren = MinR THEN
      	 	Begin
					Dec(Pri); Dec(Ult); Inc(Ren);
               Cambio := TRUE;
         	End;
         Dec(Actual); Dec(Ren);
         Cambio := TRUE;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .PgUp.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PgUp;
Var
   PagesX : ShortInt;

      Begin
         IF Actual <> 1 THEN
         Begin
            Cambio := TRUE;
            Pri    := Pri - (MaxR - MinR);
            Ult    := Pri + (MaxR - MinR);
            Actual := Actual - (MaxR - MinR);

            IF Pri < -(MaxR - MinR) + 2 Then PagesX := SI;

            IF Pri < 1 Then
            Begin
               Pri    := 1;
               Ult    := 1 + (MaxR - MinR);
               Ren    := MaxR;
               Actual := Ult;
            End;

            IF PagesX = SI THEN
            Begin
               PagesX := NO;
               Pri    := 1;
               Ult    := (MaxR - MinR) + 1;
               IF Ult > Total THEN Ult := Total;
               Actual := Pri;
               Ren    := MinR;
            End;

         End;
      End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .PgDn.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PgDn;
Var
   PagesX : ShortInt;

      Begin
         IF Actual <> Total THEN
         Begin
            Cambio := TRUE;
            Ult    := Ult + (MaxR - MinR);
            Pri    := Ult - (MaxR - MinR);
            Actual := Actual + (MaxR - MinR);

            IF Ult > Total + (MaxR - MinR) - 1 Then PagesX := SI;
            IF Ult > Total Then
            Begin
               Ult    := Total;
               Pri    := Ult - (MaxR - MinR);
               Actual := Ult - (MaxR - MinR);
               Ren    := MinR;
            End;

            IF PagesX = SI THEN
            Begin
               PagesX := NO;
               Ult    := Total;
               Pri    := Ult - (MaxR - MinR);
               IF Pri < 1 THEN Pri := 1;
               Actual := Ult;
               Ren    := MaxR;
            End;
 
         End;
     End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Home.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Home;
      Begin
         IF Actual <> 1 THEN
	      	Begin
               Cambio := TRUE;
					Actual := 1;
   	      	Ren    := MinR;
      	   	Pri    := 1;
         		Ult    := Pri + (MaxR - MinR);
         	End;
      End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .TecEnd.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecEnd;
Begin
   IF ACtual <> Total Then
      Begin
         Cambio := TRUE;
         IF Total >= (MaxR - MinR + 1) THEN
   	   	Begin
        			Actual := Total;
	           	Ren    := MaxR;
   	      	Ult    := Total;
        			Pri    := Ult - (MaxR - MinR);
	        	End
      	else
     			Begin
        			Actual := Total;
        			Ren    := MinR + Total;
        			Ult    := Total;
        			Pri    := 1;
     			End;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                     .DivideRutaNombre.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure DivideRutaNombre (Todo : String; Var Ruta : String; Var Nomb : String);
Var
	Posi : Byte;

Begin
   Posi := Length (Todo);

	Repeat
   	Dec (Posi);
   Until Todo[Posi] = '\';

   Ruta := Copy (Todo, 1, Posi - 1);
   Nomb := Copy (Todo, Posi + 1, Length (Todo) - Posi + 1);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .EjecutarCom.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure EjecutarCom;
Var
	ArEjecuta : Text;
   ArPaneles : File of TipoPa;
   Variables : Text;
   ArFiltro  : File of T_Filtro;

Begin
   IrADos;

   Assign  (ArEjecuta, RutaEF + '\ejecuta.tmp');
	ReWrite (ArEjecuta);
   WriteLn (ArEjecuta, ComandoDOS);
   Close   (ArEjecuta);

   Assign  (ArPaneles, RutaEF + '\paneles.tmp');
   ReWrite (ArPaneles);
   Write   (ArPaneles, Pa);
   Close   (ArPaneles);

   Assign  (Variables, RutaEF + '\vars.tmp');
   ReWrite (Variables);
   WriteLn (Variables, PP_Tiempo);
   WriteLn (Variables, NomEditor);
   WriteLn (Variables, NumPaneles);
   WriteLn (Variables, Pact);
   WriteLn (Variables, PanActPri);
   WriteLn (Variables, Sel);
   Close   (Variables);

   Assign  (ArFiltro, RutaEF + '\filtro.tmp');
   ReWrite (ArFiltro);
   Write   (ArFiltro, Filtro);
   Close   (ArFiltro);
                                        { ErrorLevel 14 = Ejecute la  }
   Halt (14);                           { Linea de Comandos }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .EjecutarAr.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure EjecutarAr (Archivo, P : String);
Var
	ArEjecuta : Text;
   ArPaneles : File of TipoPa;
   Variables : Text;
   ArPanDos  : File of TPantalla;
   ArFiltro  : File of T_Filtro;

Begin
   Assign  (ArEjecuta, RutaEF + '\ejecuta.tmp');
	ReWrite (ArEjecuta);
   WriteLn (ArEjecuta, Archivo);
   WriteLn (ArEjecuta, P);
   Close   (ArEjecuta);

   Assign  (ArPaneles, RutaEF + '\paneles.tmp');
   ReWrite (ArPaneles);
   Write   (ArPaneles, Pa);
   Close   (ArPaneles);

   Assign  (Variables, RutaEF + '\vars.tmp');
   ReWrite (Variables);
   WriteLn (Variables, PP_Tiempo);
   WriteLn (Variables, NomEditor);
   WriteLn (Variables, NumPaneles);
   WriteLn (Variables, Pact);
   WriteLn (Variables, PanActPri);
   WriteLn (Variables, Sel);
   Close   (Variables);

   Assign  (ArPanDos, RutaEF + '\arpandos.tmp');
   ReWrite (ArPanDos);
   Write   (ArPanDos, PanDos^);
   Close   (ArPanDos);

   Assign  (ArFiltro, RutaEF + '\filtro.tmp');
   ReWrite (ArFiltro);
   Write   (ArFiltro, Filtro);
   Close   (ArFiltro);
                                        { ErrorLevel 15 = Ejecute el  }
   Halt (15);                           { archivo indicado }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .IrADos.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure IrADos;
Begin
   Color (7, 0);
	PantallaDOS;
   GotoXY (1, 24);
   Cursor (SI);
   WriteLn (RutaLC);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .PantallaDOS.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PantallaDOS;
Var
    X, Y : byte;
    D    : word;

Begin
    For Y := 1 to 25 do
        For X := 1 to 80 do
            Begin
                D := ( ( Y - 1 ) * 80 + ( X - 1 ) ) * 2;
                Mem [VSeg : D]     := PanDOS^[Y,X].caracter;
                Mem [VSeg : D + 1] := PanDOS^[Y,X].atributo;
            End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .LeePantallaDOS.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LeePantallaDOS;
Var
    X, Y : Byte;
    D    : Word;

Begin
    For Y := 1 to 25 do
        For X := 1 to 80 do
            Begin
                D := ( ( Y - 1 ) * 80 + ( X - 1 ) ) * 2;
                PanDOS^[Y,X].Caracter := Mem [VSeg : D];
                PanDOS^[Y,X].Atributo := Mem [VSeg : D + 1];
            End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .AttrStr.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function AttrStr (GAt : Word) : String;
Var
   Cad : String[4];
Begin
   Cad := '....';
   IF GAt AND ReadOnly  <> 0 THEN Insert('R', Cad, 1);
   IF GAt AND Hidden    <> 0 THEN Insert('H', Cad, 2);
   IF GAt AND SysFile   <> 0 THEN Insert('S', Cad, 3);
   IF GAt AND Archive   <> 0 THEN Insert('A', Cad, 4);
   AttrStr := Cad;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .GetRuta.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function GetRuta (Ruta : String; Max : Byte) : String;
Begin
   IF Max = 0 Then
	   Begin
			IF (Length(Ruta) > 36) AND (NumPaneles > 1) THEN
	      	Ruta := '...' + Rigth(Ruta, 33);
	   	IF (Length(Ruta) > 56) AND (NumPaneles = 1) THEN
   	   	Ruta := '...' + Rigth(Ruta, 53);
      End
   else
   	IF (Length(Ruta) > Max) THEN
  	   	Ruta := '...' + Rigth(Ruta, Max - 3);
   GetRuta := Ruta;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .EnUnidad.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function EnUnidad (Ruta : String) : Boolean;
Begin
   EnUnidad := (Length (Ruta) = 2) AND (Rigth (Ruta, 1) = ':');
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Panel1.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Panel1;
BEGIN;
   Recuadro (2, 1, 23, 60, 7, 0);
   RowCol   (2, 1, 7, 0, '╔══════════════╤════════════╤══════════╤═══════╤═══════════╗');
   RowCol   (3, 1, 7, 0, '║    Nombre    │   Tamaño   │  Fecha   │ Hora  │ Atributos ║');
   Over     (3, 1, 2, 0, '     Nombre        Tamaño      Fecha     Hora    Atributos  ');
   RowCol   (4, 1, 7, 0, '╟──────────────┼────────────┼──────────┼───────┼───────────╢');

   Contador := 4;
   Repeat
      Contador := Contador + 1;
   RowCol(Contador, 1, 7, 0, '║              │            │          │       │           ║');
   Until Contador = 20;

   RowCol  (21, 1, 7, 0, '╟──────────────┴────────────┴──────────┴───────┴───────────╢');
   RowCol  (22, 1, 7, 0, '║                                                          ║');
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Panel2.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Panel2;
BEGIN;

IF P1 <> NoHacer THEN
   BEGIN
      Recuadro (2, 1, 23, 40, 7, 0);
      RowCol   (2, 1, 7, 0, '╔══════════════╤════════════╤══════════╗');
      RowCol   (3, 1, 7, 0, '║    Nombre    │   Tamaño   │  Fecha   ║');
      Over     (3, 1, 2, 0, '     Nombre        Tamaño      Fecha    ');
      RowCol   (4, 1, 7, 0, '╟──────────────┼────────────┼──────────╢');

      Contador := 4;
      Repeat
         Contador := Contador + 1;
      RowCol(Contador, 1, 7, 0, '║              │            │          ║');
      Until Contador = 20;

      RowCol  (21, 1, 7, 0, '╟──────────────┴────────────┴──────────╢');
      RowCol  (22, 1, 7, 0, '║                                      ║');
   END;

IF P2 <> NoHacer THEN
   BEGIN
      Recuadro (2, 41, 23, 80, 7, 0);
      RowCol   (2, 41, 7, 0, '╔══════════════╤════════════╤══════════╗');
      RowCol   (3, 41, 7, 0, '║    Nombre    │   Tamaño   │  Fecha   ║');
      Over     (3, 41, 2, 0, '     Nombre        Tamaño      Fecha    ');
      RowCol   (4, 41, 7, 0, '╟──────────────┼────────────┼──────────╢');

      Contador := 4;
      Repeat
         Contador := Contador + 1;
      RowCol(Contador, 41, 7, 0, '║              │            │          ║');
      Until Contador = 20;

      RowCol  (21, 41, 7, 0, '╟──────────────┴────────────┴──────────╢');
      RowCol  (22, 41, 7, 0, '║                                      ║');
   END;

End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Panel3.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Panel3;
BEGIN;

IF P1 <> NoHacer THEN
   BEGIN
      Recuadro (2, 1, 23, 40, 7, 0);
      RowCol   (2, 1, 7, 0, '╔══════════════╤════════════╤══════════╗');
      RowCol   (3, 1, 7, 0, '║    Nombre    │   Tamaño   │  Fecha   ║');
      Over     (3, 1, 2, 0, '     Nombre        Tamaño      Fecha    ');
      RowCol   (4, 1, 7, 0, '╟──────────────┼────────────┼──────────╢');

      Contador := 4;
      Repeat
         Contador := Contador + 1;
      RowCol(Contador, 1, 7, 0, '║              │            │          ║');
      Until Contador = 20;

      RowCol  (21, 1, 7, 0, '╟──────────────┴────────────┴──────────╢');
      RowCol  (22, 1, 7, 0, '║                                      ║');
  END;

IF P2 <> NoHacer THEN
   BEGIN
      Recuadro (2, 41, 12, 80, 7, 0);
      RowCol   (2, 41, 7, 0, '╔══════════════╤════════════╤══════════╗');
      RowCol   (3, 41, 7, 0, '║    Nombre    │   Tamaño   │  Fecha   ║');
      Over     (3, 41, 2, 0, '     Nombre        Tamaño      Fecha    ');
      RowCol   (4, 41, 7, 0, '╟──────────────┼────────────┼──────────╢');

      Contador := 4;
      Repeat
         Contador := Contador + 1;
      RowCol(Contador, 41, 7, 0, '║              │            │          ║');
      Until Contador = 9;

      RowCol  (10, 41, 7, 0, '╟──────────────┴────────────┴──────────╢');
      RowCol  (11, 41, 7, 0, '║                                      ║');
   END;


IF P3 <> NoHacer THEN
   BEGIN
      Recuadro (13, 41, 23, 80, 7, 0);
      RowCol   (13, 41, 7, 0, '╔══════════════╤════════════╤══════════╗');
      RowCol   (14, 41, 7, 0, '║    Nombre    │   Tamaño   │  Fecha   ║');
      Over     (14, 41, 2, 0, '     Nombre        Tamaño      Fecha    ');
      RowCol   (15, 41, 7, 0, '╟──────────────┼────────────┼──────────╢');

      Contador := 15;
      Repeat
         Contador := Contador + 1;
      RowCol(Contador, 41, 7, 0, '║              │            │          ║');
      Until Contador = 21;

      RowCol  (21, 41, 7, 0, '╟──────────────┴────────────┴──────────╢');
      RowCol  (22, 41, 7, 0, '║                                      ║');
 END;

End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Panel4.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Panel4;
Begin;

IF P1 <> NoHacer THEN
   BEGIN
      Recuadro (2, 1, 12, 40, 7, 0);
      RowCol   (2, 1, 7, 0, '╔══════════════╤════════════╤══════════╗');
      RowCol   (3, 1, 7, 0, '║    Nombre    │   Tamaño   │  Fecha   ║');
      Over     (3, 1, 2, 0, '     Nombre        Tamaño      Fecha    ');
      RowCol   (4, 1, 7, 0, '╟──────────────┼────────────┼──────────╢');

	   Contador := 4;
      Repeat
         Contador := Contador + 1;
      	RowCol(Contador, 1, 7, 0, '║              │            │          ║');
      Until Contador = 9;

	   RowCol  (10, 1, 7, 0, '╟──────────────┴────────────┴──────────╢');
      RowCol  (11, 1, 7, 0, '║                                      ║');
End;

IF P2 <> NoHacer THEN
   BEGIN
      Recuadro (2, 41, 12, 80, 7, 0);
      RowCol   (2, 41, 7, 0, '╔══════════════╤════════════╤══════════╗');
      RowCol   (3, 41, 7, 0, '║    Nombre    │   Tamaño   │  Fecha   ║');
      Over     (3, 41, 2, 0, '     Nombre        Tamaño      Fecha    ');
      RowCol   (4, 41, 7, 0, '╟──────────────┼────────────┼──────────║');

      Contador := 4;
      Repeat
         Contador := Contador + 1;
      RowCol(Contador, 41, 7, 0, '║              │            │          ║');
      Until Contador = 9;

      RowCol  (10, 41, 7, 0, '╟──────────────┴────────────┴──────────╢');
      RowCol  (11, 41, 7, 0, '║                                      ║');
   END;

IF P3 <> NoHacer THEN
   BEGIN
      Recuadro (13, 1, 23, 40, 7, 0);
      RowCol   (13, 1, 7, 0, '╔══════════════╤════════════╤══════════╗');
      RowCol   (14, 1, 7, 0, '║    Nombre    │   Tamaño   │  Fecha   ║');
      Over     (14, 1, 2, 0, '     Nombre        Tamaño      Fecha    ');
      RowCol   (15, 1, 7, 0, '╟──────────────┼────────────┼──────────║');

      Contador := 15;
      Repeat
         Contador := Contador + 1;
      RowCol(Contador, 1, 7, 0, '║              │            │          ║');
      Until Contador = 21;

      RowCol  (21, 1, 7, 0, '╟──────────────┴────────────┴──────────╢');
      RowCol  (22, 1, 7, 0, '║                                      ║');
   End;


IF P4 <> NoHacer THEN
   BEGIN
      Recuadro (13, 41, 23, 80, 7, 0);
      RowCol   (13, 41, 7, 0, '╔══════════════╤════════════╤══════════╗');
      RowCol   (14, 41, 7, 0, '║    Nombre    │   Tamaño   │  Fecha   ║');
      Over     (14, 41, 2, 0, '     Nombre        Tamaño      Fecha    ');
      RowCol   (15, 41, 7, 0, '╟──────────────┼────────────┼──────────║');

      Contador := 15;
      Repeat
         Contador := Contador + 1;
      RowCol(Contador, 41, 7, 0, '║              │            │          ║');
      Until Contador = 21;

      RowCol  (21, 41, 7, 0, '╟──────────────┴────────────┴──────────╢');
      RowCol  (22, 41, 7, 0, '║                                      ║');
   End;
End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Paneles.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Paneles;
BEGIN;
   IF Modo = SI Then ClrAlt;
   IF Modo = SI Then ClrFs;

   IF P = 0 THEN
   Begin
      Case NumPaneles Of
      1: Panel1 (P1, NumPaneles);
      2: Panel2 (P1, P2, NumPaneles);
      3: Panel3 (P1, P2, P3, NumPaneles);
      4: Panel4 (P1, P2, P3, P4, NumPaneles);
      End;
   End
   ELSE
      Case NumPaneles Of
      1: Panel1 (P1, NumPaneles);
      2: IF P = 1 THEN Panel2 (P1, NoHacer, NumPaneles) Else Panel2 (NoHacer, P2, NumPaneles);
      3:
      Begin
         IF P = 1 THEN Panel3 (P1, NoHacer, NoHacer, NumPaneles);
         IF P = 2 THEN Panel3 (NoHacer, P2, NoHacer, NumPaneles);
         IF P = 3 THEN Panel3 (NoHacer, NoHacer, P3, NumPaneles);
      End;
      4:
      Begin
         IF P = 1 THEN Panel4 (P1, NoHacer, NoHacer, NoHacer, NumPaneles);
         IF P = 2 THEN Panel4 (NoHacer, P2, NoHacer, NoHacer, NumPaneles);
         IF P = 3 THEN Panel4 (NoHacer, NoHacer, P3, NoHacer, NumPaneles);
         IF P = 4 THEN Panel4 (NoHacer, NoHacer, NoHacer, P4, NumPaneles);
      End;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .RutaEnPanel.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure RutaEnPanel (P : Byte; Letra, Fondo : Byte);
Var
   Row, Col : Byte;
   Ruta     : String;

Begin
   LRuta (P, Letra, Fondo);
   Ruta := Pa[P].Path + '\' + Filtro[Pa[P].Filter].FStr[0];

   Ruta := GetRuta (Ruta, 0);

   Row := Pa[P].MaxRen  + 2;
   Col := Pa[P].InsSCol + 1;
   RowCol (Row, Col, Letra, Fondo, Ruta);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .ClrAlt.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ClrAlt;
Begin
	RowCol (1, 1, 3,  1, '  Paneles   Archivos   Comandos   Opciones   Utiles                     AYuda   ');
   Over   (1, 1, 11, 1, '  P         A          C          O          U                           Y');
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .ClrFs.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ClrFs;
Begin
   RowCol (25, 1, 8, 7, '         │       │        │        │        │        │        │        │       ');
   Over   (25, 1, 4, 7, '    Ayuda    Ver     Edita    Mueve    Copia    ReNom    Crea     Borra     Fin');
   Over   (25, 1, 0,7, ' F1       F2      F3       F4       F5       F6       F7       F8        F9');

   Print (79, 24, '█', 7);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .LRuta.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LRuta (P, Letra, Fondo : Byte);
Var
   Row, Col  : Byte;
   LargoRuta : Byte;
Begin
   LargoRuta := Pa[P].InsFin - Pa[P].InsSCol + 1;
   Row := Pa[P].MaxRen  + 2;
   Col := Pa[P].InsSCol;
   RowCol (Row, Col, Letra, Fondo, St (LargoRuta, ' '));
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .ImpAMem.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImpAMem (Row, COl : byte; Texto : String);
Var
	Cont : Byte;
Begin
	For Cont := 1 TO Length (Texto) DO
    	Mem [VSeg : (Row - 1) * 160 + (Col * 2) + Cont - 1] := Ord(Texto[Cont]);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Timer.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Timer (h, m, s, c : WORD) : Double;
Begin
    IF h + m + s + c = 0 THEN GetTime (h, m, s, c);
    Timer :=  (h * 60 + m) * 60 + s + c / 100;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .TablaASCII.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TablaASCII;
Var
	Tec      : Char;
   Especial : Boolean;

Begin
   Pagina := 24;
	Lee (1, 1, 25, 80, Pant^);

   Repeat
   	Move (Pointer(@ASCII1)^, Ptr (VSeg, 160)^, 3680);
      Especial := DevTecla (Tec);

      IF Tec = #32 THen
         Begin
		   	Move (Pointer(@ASCII2)^, Ptr (VSeg, 160)^, 3680);
            Especial := DevTecla (Tec);
         End;
   Until Tec = #27;

   Escribe (1, 1, 25, 80, Pant^);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Cls.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Cls;
Begin
   TextAttr := 7; ClrScr;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Cls.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CuadritoEF;
Begin
   Lee (6, 1, 17, 80, Pant^);

   Centrar ( 6, 40, 7, 0, '╔═════════════════════════╗');
   Centrar ( 7, 40, 7, 0, '║    εasy ∙ ƒile v1.5     ║');
   Centrar ( 8, 40, 7, 0, '╟─────────────────────────╢');
	Centrar ( 9, 40, 7, 0, '║     ┌─────┐ ┌─────┐     ║');
	Centrar (10, 40, 7, 0, '║     │ ┌───┘ │ ┌───┘     ║');
	Centrar (11, 40, 7, 0, '║     │ └─┐   │ └─┐       ║');
	Centrar (12, 40, 7, 0, '║     │ ┌─┘   │ ┌─┘       ║');
	Centrar (13, 40, 7, 0, '║     │ └───┐ │ │         ║');
	Centrar (14, 40, 7, 0, '║     └─────┘ └─┘         ║');
   Centrar (15, 40, 7, 0, '╟─────────────────────────╢');
   Centrar (16, 40, 7, 0, '║ Mariano Nicolás Birnios ║');
   Centrar (17, 40, 7, 0, '╚═════════════════════════╝');

   RowCol ( 7, 28,  1, 3, '    εasy ∙ ƒile v1.5     ');
   RowCol (16, 28,  1, 3, ' Mariano Nicolás Birnios ');
	RowCol ( 9, 28, 14, 7, '     ┌─────┐ ┌─────┐     ');
	RowCol (10, 28, 14, 7, '     │ ┌───┘ │ ┌───┘     ');
	RowCol (11, 28, 14, 7, '     │ └─┐   │ └─┐       ');
	RowCol (12, 28, 14, 7, '     │ ┌─┘   │ ┌─┘       ');
	RowCol (13, 28, 14, 7, '     │ └───┐ │ │         ');
	RowCol (14, 28, 14, 7, '     └─────┘ └─┘         ');

	Beep;
   Delay (2000);
   LBuffer;
   Escribe (6, 1, 17, 80, Pant^);
End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Cls.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CuadritoShare;
Var
	Tiempo : Byte;
	T      : Double;

Begin
   Lee (6, 1, 17, 80, Pant^);
   Tiempo := 10;
   Centrar ( 7, 40, 7, 0, '╔════════════════════════════════╗');
   Centrar ( 8, 40, 7, 0, '║  εasy ∙ ƒile v1.5 (Shareware)  ║');
   Centrar ( 9, 40, 7, 0, '╟────────────────────────────────╢');
	Centrar (10, 40, 7, 0, '║ Regístrese a EasyFile por $10! ║');
	Centrar (11, 40, 7, 0, '║ Para más  detalles puede  leer ║');
	Centrar (12, 40, 7, 0, '║ el archivo Leame.Txt o ir a la ║');
	Centrar (13, 40, 7, 0, '║ ayuda aquí mismo.              ║');
   Centrar (14, 40, 7, 0, '╟────────────────────────────────╢');
   Centrar (15, 40, 7, 0, '║                                ║');
   Centrar (16, 40, 7, 0, '╚════════════════════════════════╝');

   Repeat
      Sound (200);
      Delay (20);
      NoSound;
      Color (11, 0); GotoXY (40, 15);
      WriteLn (Tiempo, ' ');
      T := Timer (0, 0, 0, 0) + 1;
      Repeat
      Until Timer (0, 0, 0, 0) > T;
      Dec (Tiempo);
   Until Tiempo = 0;
   Escribe (6, 1, 17, 80, Pant^);
   LBuffer;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│▒▒▒▌                Cuerpo Principal del Programa                   ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
Begin
   IF Mem [$40:$49] = 7 THEN
        VSeg := $B000
   ELSE VSeg := $B800;
End.
