{$M 60000,0,600000}
PROGRAM Consultex;


USES Crt, Dos;


{$L PANTALLA.OBJ}
{$L SINTAXIS.OBJ}
{$L P_TURNOS.OBJ}
{$L P_VACUNA.OBJ}
{$L P_SANGRE.OBJ}
{$L P_CALEND.OBJ}
{$L P_CANCEL.OBJ}
{$L P_CONSUL.OBJ}
{$L P_TIPODR.OBJ}
{$L P_VISITA.OBJ}
{$L P_HISTOR.OBJ}
Procedure Pantalla; External;
Procedure Sintaxis; External;
Procedure P_Turnos; External;
Procedure P_Vacuna; External;
Procedure P_Sangre; External;
Procedure P_Calend; External;
Procedure P_Cancel; External;
Procedure P_Consul; External;
Procedure P_TipoDr; External;
Procedure P_Visita; External;
Procedure P_Histor; External;


TYPE
   Registro = record
   	Nombre : String[20];		{ Nombre del paciente }
   	Apell  : String[20];		{ Apellido del paciente }
      Fecha  : String[10];    { Fecha del turno }
      Hora   : String[5];     { Hora del turno }
      Clase  : String[20];		{ Clase de médico (ej: alergista) }
      Lugar  : String[20];		{ Lugar de la visita }
      Doctor : String[20];    { Nombre del doctor/a }
	End;

	T_Celda = Record
   	Caracter : Byte;
   	Atributo : Byte;
	End;

	T_Pantalla = Array [1..25, 1..80] Of T_Celda;

	MenuVec  = Array [1..20] of String;
   BarraVec = Array [1..500] of String[80];
   DatosVec = Array [1..500] of Registro;
   P_BarraVec = ^BarraVec;
   P_DatosVec = ^DatosVec;


Function MenuBarra (Vector: MenuVec; Total, Row, Col: Byte): Byte; Forward;


VAR
	VSeg     : Word;				{ Variable de segmento de video }
   lugar    : Byte;				{ Posición en que está el menú  }
	WorkFile : String[12];		{ Nombre del archivo de trabajo }
   IntVec1B : Procedure;  		{ Dirección original de la Int $1B del DOS  }
   IntVec23 : Procedure;  		{ Dirección original de la Int $23 del BIOS }




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .CursorOff.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure CursorOff;
Var
	Regs : Registers;
Begin
	Regs.AH := $01;            { Función $01 de la Int $10 }
	Regs.CH := $20;            { Fijamos las opciones para }
	Regs.CL := $20;            { ocultar el cursor.        }
	Intr ($10, Regs);          { Llama a interrupción $10. }
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .CursorOn.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure CursorOn;
Var
	Regs : Registers;
Begin
	Regs.AH := $01;            { Función $01 de la Int $10 }
	Regs.CH := $06;            { Fijamos las opciones para }
	Regs.CL := $07;            { hacer visible el cursor.  }
	Intr ($10, Regs);          { Llama a interrupción $10. }
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .Monitor.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Monitor;
Begin
	IF Mem [$40 : $49] = 7 Then
	   VSeg := $B000          		{ Monitor Monocromático }
	else
	   VSeg := $B800;         		{ Monitor Color }
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .MostrarOBJ.                        ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure MostrarOBJ (Row, Col: Byte; Segmento, Offset : Word);
Const
	Depth = 4;		{ Depth y Width son los desplazamientos en memoria }
	Width = 6;		{ para obtener la cant. de líneas y cols. del .OBJ }
Var
   Renglon  : Byte;		{ Cantidad de renglones del .OBJ }
   Columna  : Byte;		{ Cantidad de columnas del .OBJ }
   Contador : Byte;		{ Contador en ciclos FOR }

Begin
   Renglon := Mem [Segmento : OffSet - Depth];
   Columna := Mem [Segmento : OffSet - Width];

   For Contador := Row to Row + Renglon - 1 Do
      Move (Ptr (Segmento, OffSet + (Columna * 2) * (Contador - Row))^,
		 Ptr ($B800, Contador * 160 + Col * 2)^, Columna * 2);
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .GetScreen.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure GetScreen (R1, C1, R2, C2: Byte; Var Vector : T_Pantalla);
Var
   x, y  : Byte;
   OffSet: Word;
Begin
   For y := R1 to R2 do
      For x := C1 to C2 do
         Begin
            OffSet := ((y - 1) * 80 + (x - 1)) * 2;
            Vector[y,x].Caracter := Mem [VSeg : OffSet];
            Vector[y,x].Atributo := Mem [VSeg : OffSet + 1];
         End;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .PutScreen.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure PutScreen (R1, C1, R2, C2: Byte; Var Vector : T_Pantalla);
Var
   x, y  : Byte;
   OffSet: Word;
Begin
   For y := R1 to R2 do
      For x := C1 to C2 do
         Begin
            OffSet := ((y - 1) * 80 + (x - 1)) * 2;
            Mem [VSeg : OffSet] := Vector[y,x].Caracter;
				Mem [VSeg : OffSet + 1] := Vector[y,x].Atributo
         End;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .CtrlBreak.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure CtrlBreak; Interrupt;
Begin
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                        .Ctrl_Break.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Ctrl_Break (Estado: Boolean);
Begin
	IF Estado = FALSE Then
		Begin
	   	SetIntVec ($1B, Addr (CtrlBreak));
	   	SetIntVec ($23, Addr (CtrlBreak));
   	End
   ELSE
   	Begin
		   SetIntVec ($1B, Addr (IntVec1B));
		   SetIntVec ($23, Addr (IntVec23));
      End;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                      .Limpiar_Buffer.                       ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Limpiar_Buffer;
Var
   CabezaBuffer : Byte Absolute $0040:$001A;
   ColaBuffer   : Byte Absolute $0040:$001C;
Begin
   CabezaBuffer := ColaBuffer;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .Color.                           ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Color (Letra, Fondo: Byte);
Begin
	TextColor (Letra);
   TextBackground (Fondo);
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                            .Salir.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Salir;
Begin
   Color (7,0);
   CursorOn;
  	Clrscr;
	Halt;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                            .Beep.                           ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Beep (nro: Byte);
Begin
	Case nro Of
   	1:	Begin
            Write (Chr(7));
      	End;
      2:	Begin
				Sound (1500); Delay (100);
			   Sound (1000); Delay (100);
				NoSound;
     		End;
   End;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .Mayusculas.                        ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Function Mayusculas (Cadena: String): String;
Var
	x : Byte;
Begin
	For x := 1 TO Length (Cadena) DO
      Cadena[x] := UpCase (Cadena[x]);

	Mayusculas := Cadena;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                            .RTrim.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Function RTrim (Cadena: String): String;
Var
	cont: Byte;
Begin
	For cont := Length (Cadena) DOWNTO 1 DO
   	Begin
      	IF Cadena[cont] = ' ' Then
				Delete (Cadena, cont, 1)
         ELSE
				Begin
					RTrim := Cadena; Exit;
				End;
		End;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .Cadena.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Function Cadena (Caracter: Char; Cantidad: Byte): String;
Var
	Aux  : String;
	cont : Byte;
Begin
   Aux := '';
	For cont := 1 TO Cantidad DO
   	Aux := Aux + Caracter;
	Cadena := Aux;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .CadSpace.                        ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Function CadSpace (Cadena: String; Largo: Byte): String;
Var
	Aux  : String;
	cont : Byte;
Begin
   Aux := '';
	For cont := 1 TO Largo - Length (Cadena) DO
		Aux := Aux + ' ';

	CadSpace := Cadena + Aux;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .FechaHoy.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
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




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .FechaMayor.                        ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Function FechaMayor (Fecha1, Fecha2: String): Boolean;
Var
	F1, F2: String;
Begin
	F1 := Copy (Fecha1, 7, 4) + Copy (Fecha1, 4, 2) + Copy (Fecha1, 1, 2);
	F2 := Copy (Fecha2, 7, 4) + Copy (Fecha2, 4, 2) + Copy (Fecha2, 1, 2);

	IF F1 > F2 Then
   	FechaMayor := TRUE
   ELSE
   	FechaMayor := FALSE;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                          .Recuadro.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Recuadro (Row1, Col1, Row2, Col2, Letra, Fondo: Byte; Tipo: Char);
Var
   cont     : Byte;
	Caracter : Array [1..6] of Char;
Begin

	TextColor (Letra);
   TextBackground (Fondo);

	Case Tipo Of
   	'A':	Begin
			      Caracter[1] := '┌';
					Caracter[2] := '┐';
			      Caracter[3] := '└';
			      Caracter[4] := '┘';
			      Caracter[5] := '─';
			      Caracter[6] := '│';
  				End;
   	'B':	Begin
			      Caracter[1] := '╔';
			      Caracter[2] := '╗';
			      Caracter[3] := '╚';
			      Caracter[4] := '╝';
			      Caracter[5] := '═';
			      Caracter[6] := '║';
  				End;
	   'C':	Begin
			      Caracter[1] := '╓';
			      Caracter[2] := '╖';
			      Caracter[3] := '╙';
			      Caracter[4] := '╜';
			      Caracter[5] := '─';
			      Caracter[6] := '║';
  				End;
	   'D':	Begin
			      Caracter[1] := '╒';
			      Caracter[2] := '╕';
			      Caracter[3] := '╘';
			      Caracter[4] := '╛';
			      Caracter[5] := '═';
			      Caracter[6] := '│';
  				End;
		else
      	Begin
				Sound(220); Delay(200);	NoSound;
         	ClrScr; GotoXY (30,13);
            Write ('Error en el proc. Recuadro');
            ReadLn; Halt;
         End;
   End;

   GotoXY (Col1, Row1);
   Write (Caracter[1]);
   Write ( Cadena (Caracter[5], Col2 - Col1 - 1) );
	Write (Caracter[2]);

	For cont := Row1+1 TO Row2-1 DO
      Begin
   		GotoXY (Col1, cont); Write (Caracter[6]);
   		GotoXY (Col2, cont); Write (Caracter[6]);
      End;

   GotoXY (Col1, Row2);
   Write (Caracter[3]);
   Write ( Cadena (Caracter[5], Col2 - Col1 - 1) );
	Write (Caracter[4]);

End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .Mensaje.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Mensaje (Row, Col, Letra, Fondo, Marco: Byte; Cad: String);
Begin
   CursorOff;
	Recuadro (Row, Col, Row+2, Col+Length (Cad)+1, Marco, Fondo, 'A');
	GotoXY (Col+1, Row+1);
	Color (Letra, Fondo);
   Write (Cad);
	Beep (1);
   ReadKey;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                            .Intro.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}

{     +/-  Mayúsculas   ┐                                             }
{     +/-  Minúsculas   │   En el parámetro "Formato" establecemos    }
{     +/-  Números      │   el tipo de texto a ingresar. Para eso,    }
{     +/-  Espacios     │   debemos habilitar (+) o inhabilitar (-)   }
{     +/-  Acentos      │   las opciones correspondientes.            }
{     +/-  Otros        ┘                                             }

Function Intro (Row, Col, Tam, C1, C2: Byte; Var Variable: String;
					 Formato: String) : Byte;
Var
   Tecla : Char;
	Letra : String;
   Mays  : Byte;
	cont  : Byte;

Begin
   CursorOn;
   Intro := 0;
   Mays  := 0;
	Letra := '';

   IF Copy (Formato, 1, 1) = '+' Then Letra := Letra + 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
   IF Copy (Formato, 2, 1) = '+' Then Letra := Letra + 'abcdefghijklmnopqrstuvwxyz';
   IF Copy (Formato, 3, 1) = '+' Then Letra := Letra + '0123456789';
   IF Copy (Formato, 4, 1) = '+' Then Letra := Letra + ' ';
   IF Copy (Formato, 5, 1) = '+' Then Letra := Letra + 'áéíóúÑñÜü';
   IF Copy (Formato, 6, 1) = '+' Then
		For cont := 1 TO 255 DO Letra := Letra + Chr(cont);


	IF (Pos ('a', Letra) = 0) AND (Pos ('A', Letra) <> 0) Then
      Begin
   		Letra := Letra + 'abcdefghijklmnopqrstuvwxyz';
   		Mays  := 1;
      End;


	Repeat
   	TextColor (C1);
      TextBackground (C2);
      GotoXY (Col, Row);
      Write (Variable);

		Tecla := ReadKey;

		IF Tecla = #0 Then
			Tecla := ReadKey
      ELSE
		   Case Tecla Of
  		   	#13:	Exit;
	         #27:	Begin; Intro := 27; Exit; End;
	         #08:	Begin
  		      			IF Length (Variable) <> 0 Then
     		   				Begin
        		            	GotoXY (Col + Length (Variable) - 1, Row);
           		            Write (' ');
              		         Delete (Variable, Length(Variable), 1);
     							End
	               End
  		      else
     		   	Begin
         	   	IF Pos (Tecla, Letra) <> 0 Then
  	         	      Begin
     	         	   	IF Mays = 1 Then Tecla := UpCase (Tecla);
        	      			IF Length (Variable) < Tam Then
           	      			Variable := Variable + Tecla;
	              	   End;
   	         End;
  			End;
	Until FALSE;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                        .IntroConTipo.                       ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Function IntroConTipo (Row, Col, C1, C2: Byte; Var Variable: String;
							 Formato: String): Byte;
Var
   Contador : Byte;
	Posicion : Byte;
   Tecla    : Char;
   Letra    : String;
   Cadena   : String;
Begin

   CursorOn;				{ Hacemos visible el cursor     }
	Posicion := 1;			{ Posición dentro de la cadena  }
   Cadena := Formato;   { Cadena auxiliar para recorrer }
   IntroConTipo := 0;	{ Inicializamos la función en 0 }

	For Contador := 1 TO Length (Formato) DO
   	Begin
			IF Pos (Copy (Formato, Contador, 1), '@#$') <> 0 Then
         	Cadena[Contador] := ' '
			ELSE
            Cadena[Contador] := Formato[Contador];
      End;

	Variable := Cadena;

   Repeat
		Letra := '';
      TextColor (C1);
      TextBackground (C2);
		GotoXY (Col, Row);
      Write (Variable);

		GotoXY (Col + Posicion - 1, Row);
      Tecla := ReadKey;

		IF Tecla = #0 Then
			Tecla := ReadKey
      ELSE
	   	Case Tecla Of
  		   	#13:	Exit;
      	   #27:	Begin; IntroConTipo := 27; Exit; End;
  				#08:	Begin
        	   	   	IF Length (Variable) <> 0 Then
           	   	      Begin
              	   			IF Posicion <> 1 Then
                 	   			Repeat
                    	   			Posicion := Posicion - 1;
                       			   IF Cadena[Posicion] = ' ' Then Break;
	                       		Until Cadena[Posicion] = '';
   	                 		Variable[Posicion] := Cadena[Posicion];
      	              	End;
        				End;
	         ELSE
  		      	Begin
     		      	IF Formato[Posicion] = '@' Then Letra := 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyzÑñÜüáéíóú';
        		   	IF Formato[Posicion] = '#' Then Letra := '0123456789';
           			IF Formato[Posicion] = '$' Then For Contador := 1 TO 255 DO Letra := Letra + Chr(Contador);

	            	IF Pos (Tecla, Letra) <> 0 Then
  		            	IF Posicion <= Length (Cadena) Then
     		               Begin
        		         		Variable[Posicion] := Tecla;
           		         	IF Posicion = Length(Cadena) Then
              		         	Posicion := Length (Cadena) + 1
                 		      ELSE
                     			Repeat
  	                     	   	Posicion := Posicion + 1;
     	                     	   IF Cadena[Posicion] = ' ' Then Break;
	        	                  Until Cadena[Posicion] = '';
   	        	         End;
      	      End;
      	End;
	Until FALSE;

End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .IngFecha.                        ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}

{   Con el parámetro Enter verificamos si se puede devolver una ca-   }
{   dena vacía o no. Si Enter=FALSE, repetimos el bucle para ingre-   }
{   sar una fecha; Si Enter=TRUE la función devuelve el valor: 13.    }
{   La fecha a ingresar debe ser mayor o igual que la fecha actual.   }

Function IngFecha (Row, Col, C1, C2: Byte; Var Variable: String;
						 Enter: Boolean): Byte;
Var
   Codigo  : Integer;
	Control : Boolean;
	D, M, A : Word;
	Auxiliar: Byte;
Begin
   Control := FALSE;
   Repeat
      Auxiliar := IntroConTipo (Row, Col, C1, C2, Variable, '##/##/####');
		IngFecha := Auxiliar;
      IF Auxiliar = 27 Then Exit;
      IF (Enter = TRUE) AND (Variable[1] = ' ') Then
			Begin	IngFecha := 13; Exit; End;
      Val (Copy (Variable, 1, 2), D, Codigo); IF Codigo <> 0 Then Continue;
      Val (Copy (Variable, 4, 2), M, Codigo); IF Codigo <> 0 Then Continue;
      Val (Copy (Variable, 7, 4), A, Codigo); IF Codigo <> 0 Then Continue;
      IF (D < 32) AND (D > 0) AND (M < 13) AND (M > 0) AND
			((FechaMayor (Variable, FechaHoy)) OR (Variable = FechaHoy))
			Then Control := TRUE;
   Until Control = TRUE;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                            .IngHora.                        ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Function IngHora (Row, Col, C1, C2: Byte; Var Variable: String): Byte;
Var
   Codigo  : Integer;
	Control : Boolean;
	hh, mm  : Byte;
	Auxiliar: Byte;
Begin
   Control := FALSE;
   Repeat
		Auxiliar := IntroConTipo (Row, Col, C1, C2, Variable, '##:##');
      IngHora := Auxiliar;
      IF Auxiliar = 27 Then Exit;
      Val (Copy (Variable, 1, 2), hh, Codigo); IF Codigo <> 0 Then Continue;
      Val (Copy (Variable, 4, 2), mm, Codigo); IF Codigo <> 0 Then Continue;
		IF (hh < 24) AND (mm < 60) Then Control := TRUE;
   Until Control = TRUE;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                          .DiasMes.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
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




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .DiaSemana.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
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




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .Almanaque.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Almanaque (Row, Col, C1, C2, C3, C4, ancho, Mes: Byte;
							Anno: Word; Cadena: String);
Var
   x, hoy : Byte;
Begin
	TextColor (C1); TextBackGround (C2); GotoXY (Col,Row);
	Write (Cadena); TextColor (C3); TextBackGround (C4);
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




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                        .CambiaFecha.                        ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}

{    Mediante esta función podemos sumar o restar días a una fecha    }
{    determinada, controlando si el año es bisiesto, y la cantidad    }
{    de días por mes. La única restricción es que el resultado de-    }
{    be encontrarse en el mes contiguo (anterior o posterior) a la    }
{    fecha pasada por parámetro. (Ej: si la fecha es 15/06/1996 el    }
{    resultado deberá estar entre los meses de Mayo y Julio).         }

Function CambiaFecha (Fecha: String; Op: Char; Cant: Byte): String;
Var
   Aux   : Byte;
	Dia   : Byte;
	Mes   : Byte;
	Ano   : Word;
	Ctrl  : Integer;
   D,M,A : String;
Begin
	Val (Copy (Fecha, 1, 2), Dia, Ctrl);
	Val (Copy (Fecha, 4, 2), Mes, Ctrl);
	Val (Copy (Fecha, 7, 4), Ano, Ctrl);

	D := ''; Str (Dia, D);
	M := ''; Str (Mes, M);
	A := ''; Str (Ano, A);

	Case Op Of
   	'-':	Begin
					IF Dia > Cant Then
	               Str (Dia - Cant, D)
               ELSE
               	Begin
                  	IF Mes = 1 Then
								Begin Mes := 12; Dec (Ano); Str (Ano, A); End
							ELSE Dec (Mes);
							Aux := DiasMes (Mes, Ano);
                     Dia := Aux - (Cant - Dia);
                     Str (Dia, D); Str (Mes, M);
                  End;
      		End;
      '+':	Begin
               IF DiasMes (Mes, Ano) >= (Dia + Cant) Then
               	Str (Dia+Cant, D)
               ELSE
               	Begin
                     Aux := DiasMes (Mes, Ano);
                  	IF Mes = 12 Then
								Begin Mes := 1; Inc (Ano); Str (Ano, A); End
                     ELSE	Inc (Mes);
                     Dia := Cant - (Aux - Dia);
                     Str (Dia, D); Str (Mes, M);
                  End;
      		End;
	End;

   IF Length (D) = 1 Then D := '0' + D;
   IF Length (M) = 1 Then M := '0' + M;
	CambiaFecha := D + '/' + M + '/' + A;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .EsArchivo.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Function EsArchivo (Nombre: PathStr): Boolean;
Var
	Archivo : File;
   Attr    : Word;
Begin
   Assign (Archivo, Nombre);
   GetFAttr (Archivo, Attr);
   EsArchivo := (DOSError = 0) AND (IOResult = 0);
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .Atributos.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Atributos;
Var
   x         : Byte;
	Attr      : Word;
   Archivo   : File Of Registro;
	Directorio: String;
	DatosArch : SearchRec;
Begin

   Directorio := ParamStr(0);
   For x := Length (Directorio) DOWNTO 1 DO
   	IF Directorio[x] <> '\' Then Delete (Directorio, x, 1) ELSE Break;

	FindFirst (Directorio + '*.CTX', 39, DatosArch);

	While DosError = 0 DO
   	Begin
         Assign (Archivo, DatosArch.Name);
         GetFAttr (Archivo, Attr);
         SetFAttr (Archivo, 0);
         FindNext (DatosArch);
      End;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                          .Barras.                           ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Function Barras (Vector: P_BarraVec; R1, C1, R2, C2: Byte;
					  tot: Word; Del: Boolean): Word;
Const
	letra    = 7;     	{  Color de letra de la barra              }
	fondo    = 0;     	{  Color de fondo de la barra              }
	letravec = 1;     	{  Color de letra de elementos del vector  }
	fondovec = 7;     	{  Color de fondo de elementos del vector  }
Var
	Maximo  : Byte;		{  Cant. de elementos imprimibles  }
	Renglon : Byte;		{  Posición en la pantalla         }
	Primero : Integer;   {  Primer elemento a imprimir      }
	Ultimo  : Integer;   {  Ultimo elemento a imprimir      }
	Actual  : Integer;	{  Posición en el vector        	  }
   Tecla   : Char;
   cont    : Integer;
   r       : Word;

Begin
	IF tot < (R2 - R1 + 1) Then R2 := tot + R1 - 1;
	Maximo  := R2 - R1 + 1;
	Primero := 1;
	Ultimo  := Maximo;
	Renglon := R1;
	Actual  := 1;

Repeat
	r := 0;
   For cont := Primero TO Ultimo Do
      Begin
      	IF Actual = cont Then
				Color (letra, fondo)
			else
				Color (letravec, fondovec);

      	GotoXY (C1, R1 + r);
      	r := r + 1;
         Write (Vector^[cont]);
   	End;

   Tecla := Readkey;

   IF Tecla = #0 Then			{  Verifico si es una tecla especial  }
   	Begin
   	   Tecla := Readkey;
   		Case Tecla Of
   			#72: 	Begin
         				IF Actual <> 1 Then
                  		Begin
		            			Actual := Actual - 1;
      		      			Renglon := Renglon - 1;
            					IF Renglon < R1 Then
                  		  		Begin
               						Renglon := R1;
		               				Primero := Primero - 1;
      		         				Ultimo := Ultimo - 1;
            						End;
         					End;
		            End;
		   	#80: 	Begin
      		   		IF Actual <> tot Then
            				Begin
            					Actual := Actual + 1;
		            			Renglon := Renglon + 1;
      		      			IF Renglon > R2 Then
            		            Begin
              	 						Renglon := R2;
               						Primero := Primero + 1;
		               				Ultimo := Ultimo + 1;
      		      				End;
         					End;
		            End;
		   	#71: 	Begin
      		   		Primero := 1;
         				Ultimo := Maximo;
		         		Renglon := R1;
      		   		Actual := 1;
      				End;
   			#79: 	Begin
      	   			Ultimo := tot;
		         		Primero := Ultimo - Maximo + 1;
      		   		Renglon := R2;
         				Actual := tot;
		            End;
		   	#73: 	Begin
      		   		Actual := Actual - Maximo + 1;
         				Primero := Primero - Maximo + 1;
		         		Ultimo := Ultimo - Maximo + 1;

      		   		IF Actual < 1 + 1 Then
            		      Begin
            					Primero := 1;
		            			Ultimo := Maximo;
      		      			Actual := 1;
            					Renglon := R1;
		         			End;

      		   		IF Ultimo < Maximo Then
            		      Begin
            					Ultimo := Maximo;
 		        					Primero := 1;
      		      			Renglon := R2;
            					Actual := Ultimo;
         					End;
		            End;
		   	#81: 	Begin
				         Actual := Actual + Maximo - 1;
      				   Primero := Primero + Maximo - 1;
		   		      Ultimo := Ultimo + Maximo - 1;

	   		      	IF Actual > tot - 1 Then
            		   	Begin
    	        					Ultimo := tot;
		      	      		Primero := Ultimo - Maximo + 1;
      		   	   		Actual := tot;
            					Renglon := R2;
         					End;

		         		IF Primero > tot - Maximo + 1 Then
      		         	Begin
            					Ultimo := tot;
            					Primero := Ultimo - Maximo + 1;
		            			Renglon := R1;
      		      			Actual := Primero;
         					End;
		            End;
            #83:	Begin
                  	IF Del = TRUE Then
                     	Begin
                        	Barras := Actual;
                           Exit;
                        End;
            		End;
      	End;
      End
Until Tecla = #27;

Barras := 0;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                       .Linea_Comando.                       ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Linea_Comando;
Var
   Reg       : Registro;
   Control   : Boolean;
   x, Total  : Word;
	DatosArch : SearchRec;
   Directorio: String;
   Archivo   : File Of Registro;
   Vector    : Array [1..500] Of String[12];
Begin

   Total := 0;
   Directorio := ParamStr(0);

   For x := Length (Directorio) DOWNTO 1 DO
   	IF Directorio[x] <> '\' Then Delete (Directorio, x, 1) ELSE Break;

   FillChar (Vector, SizeOf (Vector), 0);
	FindFirst (Directorio + '*.CTX', 39, DatosArch);

	While DosError = 0 DO
   	Begin
         Inc (Total);
      	Vector[Total] := DatosArch.Name;
         FindNext (DatosArch);
      End;

	For x := 1 TO Total DO
   	Begin
		   Control := FALSE;
			Assign (Archivo, Directorio + Vector[x]);
         Reset (Archivo);
         WriteLn; Color (14,1);
			WriteLn (Vector[x]); WriteLn;

			While NOT Eof (Archivo) DO
         	Begin
            	Read (Archivo, Reg);
               IF Reg.Fecha = FechaHoy Then
               	Begin
                  	Control := TRUE;
                     Color (6,0); Write ('HOY'); Color (7,0);
							Write (' ', Reg.Fecha, ', ', Reg.Hora, ', ');
                     WriteLn (Reg.Clase, ', Dr. ', Reg.Doctor);
                  End;
               IF CambiaFecha (Reg.Fecha, '-', 1) = FechaHoy Then
               	Begin
                  	Control := TRUE;
                     Color (2,0); Write ('MAÑANA'); Color (7,0);
							Write (' ', Reg.Fecha, ', ', Reg.Hora, ', ');
                     WriteLn (Reg.Clase, ', Dr. ', Reg.Doctor);
                  End;
               IF CambiaFecha (Reg.Fecha, '-', 2) = FechaHoy Then
               	Begin
                  	Control := TRUE;
                     Color (3,0); Write ('PASADO MAÑANA'); Color (7,0);
							Write (' ', Reg.Fecha, ', ', Reg.Hora, ', ');
                     WriteLn (Reg.Clase, ', Dr. ', Reg.Doctor);
                  End;
            End;

         IF Control = FALSE Then
         	Begin
               Color (7,0);
               GotoXY (WhereX, WhereY - 2);
					Write  (CadSpace ('', 20));
               GotoXY (1, WhereY);
            End;
         Close (Archivo);
      End;

   WriteLn;
   Halt;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                          .Ordenar.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Ordenar;
Var
	Reg     : Registro;
   cont    : Word;
	i, j    : Word;
   Control : Boolean;
   Datos   : P_DatosVec;
   Archivo : File Of Registro;
Begin

   i := 0;
	j := 0;
	cont := 1;
   Control := FALSE;

   New (Datos);
	Assign (Archivo, WorkFile);
   Reset (Archivo);

	While NOT Eof (Archivo) DO
     	Begin
			Read (Archivo, Reg);
         Datos^[cont] := Reg;
        	Inc (cont);
      End;

	Dec (cont);
	While (Control = FALSE) DO
   	Begin
			Control := TRUE;
         For i := 1 TO cont-1-j DO
         	IF FechaMayor (Datos^[i].Fecha, Datos^[i+1].Fecha) Then
            	Begin
                  Reg := Datos^[i];
                  Datos^[i] := Datos^[i+1];
                  Datos^[i+1] := Reg;
               	Control := FALSE;
               End;
      	Inc (j);
      End;

   Seek (Archivo, 0);
   For i := 1 TO cont DO
   	Write (Archivo, Datos^[i]);
	Dispose (Datos);
   Close (Archivo);

End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                       .ClaseDoctor.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Function ClaseDoctor: String;
Var
   Tecla   : Byte;
	Screen  : T_Pantalla;
   ClaseDr : MenuVec;
Begin
   ClaseDr[01] := 'ALERGISTA     ';   ClaseDr[08] := 'MEDICO CLINICO';
   ClaseDr[02] := 'DENTISTA      ';   ClaseDr[09] := 'OCULISTA      ';
   ClaseDr[03] := 'DEPORTOLOGO   ';   ClaseDr[10] := 'PEDIATRA      ';
   ClaseDr[04] := 'DERMATOLOGO   ';   ClaseDr[11] := 'PEDICURA      ';
   ClaseDr[05] := 'DIETOLOGO     ';   ClaseDr[12] := 'PSICOLOGO     ';
   ClaseDr[06] := 'GINECOLOGO    ';   ClaseDr[13] := 'TRAUMATOLOGO  ';
   ClaseDr[07] := 'KINESIOLOGO   ';   ClaseDr[14] := 'OTROS         ';

	lugar := 1;
	CursorOff;
   GetScreen (1, 1, 25, 80, Screen);
   MostrarOBJ (9, 0, Seg (P_TipoDr), Ofs (P_TipoDr));
  	Tecla := MenuBarra (ClaseDr, 14, 10, 23);
   PutScreen (1, 1, 25, 80, Screen);

   Case Tecla Of
     	00: ClaseDoctor := '';
     	14: ClaseDoctor := '';
   ELSE
     	ClaseDoctor := RTrim (ClaseDr[Tecla]);
  	End;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                      .CancelarLista.                        ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure CancelarLista (Del: Boolean);
Var
   OK      : Boolean;		{ Es una señal para ver si hay turnos futuros. }
   Reg     : Registro;		{ Almacena los registros leidos del archivo.   }
   N_Turno : Word;         { Compara: Nº turno a eliminar con el actual.  }
   cont, x : Word;			{ Las dos variables se usan como contadores.   }
	Tecla   : Word;			{ Almacena el Nº de turno a eliminar.          }
   Datos   : P_DatosVec;	{ Vector usado para guardar los datos del .CTX }
   Vector  : P_BarraVec;
	Archivo : File Of Registro;

Begin
   cont := 1;
   OK := FALSE;
   New (Vector);
   FillChar (Vector^, SizeOf (Vector^), 0);

	IF NOT EsArchivo (WorkFile) Then
     	Begin
      Mensaje (20, 39, 12, 6, 14, ' El archivo de trabajo .CTX no existe ');
      Dispose (Vector);
      Exit;
      End;

	Assign (Archivo, WorkFile);
   Reset (Archivo);

   While NOT Eof (Archivo) DO
     	Begin
        	Read (Archivo, Reg);
         IF (Reg.Fecha = FechaHoy) OR FechaMayor (Reg.Fecha, FechaHoy) Then
           	Begin
           		Vector^[cont] := '│  ' + Reg.Fecha + '  │  ' + Reg.Hora +
										'  │   ' + CadSpace (Reg.Lugar, 20) + '   │   '
										+ CadSpace (Reg.Clase, 20) +  '   │' ;
			      Inc (cont);
            	OK := TRUE;
            End;
		End;

   IF OK = FALSE Then
   	Begin
      	Mensaje (20, 44, 12, 6, 14, ' No hay turnos programados. ');
			Dispose (Vector);
         Close (Archivo);
         Exit;
      End;

   Dec (cont);
   CursorOff;
   MostrarOBJ (0, 0, Seg (P_Consul), Ofs (P_Consul));
   IF Del = FALSE Then
   	Begin
		   Color (0,3); GotoXY (58,25);
			Write (' ■ Bal-Mar Software ■ ');
      End;
   Tecla := Barras (Vector, 14, 1, 23, 80, cont, Del);
	Dispose (Vector);
	Close (Archivo);

  	IF Tecla = 0 Then
		Exit
	ELSE
		Begin
			cont := 1;
         N_Turno := 0;
         New (Datos);
			Assign (Archivo, WorkFile);
		   Reset (Archivo);
			While NOT Eof (Archivo) DO
         	Begin
					Read (Archivo, Reg);
               Datos^[cont] := Reg;
            	Inc (cont);
            End;
         Dec (cont);
			Close (Archivo);
         Assign (Archivo, WorkFile);
         Rewrite (Archivo);
			For x := 1 TO cont DO
            Begin
               IF (Datos^[x].Fecha = FechaHoy) OR
					FechaMayor (Datos^[x].Fecha, FechaHoy) Then Inc (N_Turno);
					IF N_Turno <> Tecla Then
						Write (Archivo, Datos^[x])
               ELSE
                  Begin
                     Beep (2);
							Inc (N_Turno);
                  End;
         	End;
			Dispose (Datos);
      	Close (Archivo);
		End;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                       .CancelarUno.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure CancelarUno (Cadena: String; Del: Boolean);
Var
   OK      : Boolean;		{ Es una señal para ver si hay turnos futuros. }
   Reg     : Registro;		{ Almacena los registros leidos del archivo.   }
   Tecla   : Char;			{ Esta variable guarda la tecla pulsada.       }
   N_Turno : Word;         { Guarda el Nº del turno programado a cancelar }
   cont, x : Word;			{ Las dos variables se usan como contadores.   }
   Datos   : P_DatosVec;	{ Vector usado para guardar los datos del .CTX }
	Archivo : File Of Registro;

Begin
   cont := 0;
   N_Turno := 0;
   OK := FALSE;

	IF NOT EsArchivo (WorkFile) Then
     	Begin
      Mensaje (20, 39, 12, 6, 14, ' El archivo de trabajo .CTX no existe ');
      Exit;
      End;

	CursorOff;
	MostrarOBJ (10, 29, Seg (P_Cancel), Ofs (P_Cancel));
   IF Del = FALSE Then
   	Begin
		   Color (15,2); GotoXY (39,20);
			Write (' <Esc> = Anterior │ <ENTER> = Próximo ');
      End;
	Assign (Archivo, WorkFile);
   Reset (Archivo);

   While NOT Eof (Archivo) DO
     	Begin
			Inc (cont);
        	Read (Archivo, Reg);
         IF Reg.Fecha = Cadena Then
           	Begin
               Color (11,1);
               GotoXY (53,12); Write (CadSpace (Reg.Nombre, 20));
					GotoXY (53,13); Write (CadSpace (Reg.Apell, 20));
               GotoXY (53,14); Write (Reg.Fecha);
               GotoXY (53,15); Write (Reg.Hora);
               GotoXY (53,16); Write (CadSpace (Reg.Clase, 20));
               GotoXY (53,17); Write (CadSpace (Reg.Lugar, 20));
               GotoXY (53,18); Write (CadSpace (Reg.Doctor, 20));
            	OK := TRUE;

            	Tecla := ReadKey;
               IF Tecla = #0 Then
                  Begin
               		Tecla := ReadKey;
                  	IF Tecla = #83 Then
                     	IF Del = TRUE Then Begin N_Turno := cont; Break; End;
                  End
               ELSE
              		IF Tecla = #27 Then Begin; Close (Archivo); Exit; End;
            End;
		End;

   IF OK = FALSE Then
   	Begin
      	Mensaje (22, 42, 12, 6, 14, '   No hay turnos programados.   ');
         Close (Archivo);
         Exit;
      End;

	cont := 1;
	Close (Archivo);
   New (Datos);
	Assign (Archivo, WorkFile);
   Reset (Archivo);
	While NOT Eof (Archivo) DO
     	Begin
			Read (Archivo, Reg);
         Datos^[cont] := Reg;
        	Inc (cont);
      End;
   Dec (cont);
	Close (Archivo);
   Assign (Archivo, WorkFile);
   Rewrite (Archivo);
	For x := 1 TO cont DO
	   Begin
         IF x = N_Turno Then
            Begin
               Beep (2);
	         	N_Turno := 0;
            End
         ELSE
         	Write (Archivo, Datos^[x])
      End;
	Dispose (Datos);
  	Close (Archivo);
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .ProxTurnos.                        ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure ProxTurnos;
Var
   Tecla   : Byte;
   Cadena  : String;
Begin
   Color (8,7);
   GotoXY (54,14); Write ('┌────────────────────┐');
   GotoXY (54,15); Write ('│ Turno a consultar: │');
   GotoXY (54,16); Write ('│ <ENTER> = Listado. │');
   GotoXY (54,17); Write ('│     00/00/0000     │');
   GotoXY (54,18); Write ('└────────────────────┘');
	Color (10,1);
	GotoXY (59,17); Write ('   /  /     ');

	Tecla := IngFecha (17, 60, 10, 1, Cadena, TRUE);

   Case Tecla Of
   	27:	Exit;
      13:	CancelarLista (FALSE);
      ELSE	CancelarUno (Cadena, FALSE);
   End;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .UltVisitas.                        ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure UltVisitas;
Var
   cont    : Byte;
   F_Aux   : String;			{ Guarda la mayor fecha que encuentre  }
   NroReg  : Word;         { Almacena el Nº de registro a mostrar }
   CantReg : Word;         { Tiene la cantidad total de registros }
   Reg     : Registro;
	Archivo : File Of Registro;
	ClaseDr : Array [1..13] Of String;
Begin
   ClaseDr[01] := 'ALERGISTA     ';   ClaseDr[08] := 'MEDICO CLINICO';
   ClaseDr[02] := 'DENTISTA      ';   ClaseDr[09] := 'OCULISTA      ';
   ClaseDr[03] := 'DEPORTOLOGO   ';   ClaseDr[10] := 'PEDIATRA      ';
   ClaseDr[04] := 'DERMATOLOGO   ';   ClaseDr[11] := 'PEDICURA      ';
   ClaseDr[05] := 'DIETOLOGO     ';   ClaseDr[12] := 'PSICOLOGO     ';
   ClaseDr[06] := 'GINECOLOGO    ';   ClaseDr[13] := 'TRAUMATOLOGO  ';
   ClaseDr[07] := 'KINESIOLOGO   ';

	IF NOT EsArchivo (WorkFile) Then
     	Begin
      Mensaje (20, 39, 12, 6, 14, ' El archivo de trabajo .CTX no existe ');
      Exit;
      End;

   Color (7,0);
  	MostrarOBJ (9, 0, Seg (P_Visita), Ofs (P_Visita));

	For cont := 1 TO 13 DO
   	Begin
		   NroReg := 0;
		   CantReg := 0;
		   F_Aux := '00/00/0000';
		   Assign (Archivo, WorkFile);
		   Reset (Archivo);

			While NOT Eof (Archivo) DO
         	Begin
				Read (Archivo, Reg);
            Inc (CantReg);
            IF (Reg.Clase = Rtrim (ClaseDr[cont]))
					AND FechaMayor (Reg.Fecha, F_Aux)
					AND FechaMayor (FechaHoy, Reg.Fecha) Then
               Begin
					NroReg := CantReg;
  	            F_Aux := Reg.Fecha;
               End;
            End;

         IF NroReg <> 0 Then
         	Begin
         		Seek (Archivo, NroReg - 1);
					Read (Archivo, Reg);
					GotoXY (18, 11+cont); Write (Reg.Fecha);
					GotoXY (29, 11+cont); Write (Reg.Hora);
					GotoXY (36, 11+cont); Write (Reg.Lugar);
					GotoXY (59, 11+cont); Write (Reg.Doctor);
            End;
      	Close (Archivo);
		End;
	ReadKey;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .Historial.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Historial;
Var
   Reg    : Registro;
   cont   : Word;
   Tecla  : Byte;
   Cadena : String;
	Vector : P_BarraVec;
	Archivo: File Of Registro;
Begin

   cont := 1;
   Cadena := '';
   New (Vector);
   FillChar (Vector^, SizeOf (Vector^), 0);

	IF NOT EsArchivo (WorkFile) Then
     	Begin
      Mensaje (20, 39, 12, 6, 14, ' El archivo de trabajo .CTX no existe ');
      Dispose (Vector);
      Exit;
      End;

   Color (8,7);
   GotoXY (54,14); Write ('┌──────────────────────┐');
   GotoXY (54,15); Write ('│  Clase de doctor/a:  │');
   GotoXY (54,16); Write ('│  <ENTER> = Listado.  │');
   GotoXY (54,17); Write ('│                      │');
   GotoXY (54,18); Write ('└──────────────────────┘');
	Color (10,1);	GotoXY (55,17);
	Write ('                      ');

   Repeat
		Tecla := Intro (17, 56, 20, 10, 1, Cadena, '+-++--');
		IF Tecla = 27 Then Exit;
	   IF Cadena = '' Then Cadena := ClaseDoctor;
   Until Cadena <> '';

	Assign (Archivo, WorkFile);
   Reset (Archivo);

   While NOT Eof (Archivo) DO
     	Begin
        	Read (Archivo, Reg);
         IF (Reg.Clase = RTrim (Cadena))
				AND FechaMayor (FechaHoy, Reg.Fecha) Then
           	Begin
           		Vector^[cont] := '│' + Reg.Fecha + '│ ' +
										  CadSpace (Reg.Apell, 20) + '│ ' +
               					  CadSpace (Reg.Lugar, 20) + ' │ ' +
                                CadSpace (Reg.Doctor, 20) + ' │ ';
			      Inc (cont);
            End;
		End;

   IF (cont-1) <> 0 Then
   	Begin
         CursorOff;
			MostrarOBJ (9, 0, Seg (P_Histor), Ofs (P_Histor));
         Color (4,7); GotoXY (31,11); Write (Cadena);
		   Tecla := Barras (Vector, 15, 1, 24, 80, cont-1, FALSE);
      End
   ELSE
   	Begin
			Color (10,1); GotoXY (56,17); Write (Cadena);
	      Mensaje (20, 43, 12, 6, 14, ' No se registran antecedentes ');
   		Exit;
      End;

	Dispose (Vector);
	Close (Archivo);

End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .MenuBarra.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Function MenuBarra (Vector: MenuVec; Total, Row, Col: Byte): Byte;
Const
   BarraLetra = 14;
   BarraFondo = 5;
	ColorLetra = 7;
   ColorFondo = 0;
   ColorBorde = 9;
	FondoBorde = 0;
Var
	cont  : Byte;
	Largo : Byte;
	Tecla : Char;
Begin

   Largo := 0;
   For cont := 1 TO Total DO
   	IF Length (Vector[cont]) > Largo Then Largo := Length (Vector[cont]);

	Color (ColorBorde, FondoBorde);
   Recuadro (Row, Col, Row+Total+1, Col+Largo+1, ColorBorde, FondoBorde, 'A');


   Repeat
      For cont := 1 TO Total DO
			Begin
            IF cont = lugar Then	Color (BarraLetra, BarraFondo)
            	else Color (ColorLetra, ColorFondo);
				GotoXY (Col+1, Row + cont);
         	WriteLn (Vector[cont]);
         End;


      Tecla := ReadKey;

      IF Tecla = #0 Then
      	Begin
         	Tecla := ReadKey;
      		Case Tecla Of
            	#72:	lugar := lugar - 1;
            	#80:	lugar := lugar + 1;
            End;
         	IF lugar < 1 Then lugar := 1;
            IF lugar > Total Then lugar := Total;
         End
      ELSE
      	Case Tecla Of
         	#13:	Begin
                  	MenuBarra := lugar;
                     Exit;
            		End;

            #27:	Begin
                  	MenuBarra := 0;
                     Exit;
            		End;
         End;
	Until FALSE;

End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                          .Trabajo.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Trabajo;
Var
	Cadena  : String;
   Formato : String;
Begin
	Cadena  := '';
   Formato := '+-+---';
	Color (12,0); GotoXY (63,24); Write ('            ');
   Intro (24, 63, 8, 12, 0, Cadena, Formato);
   IF Cadena <> '' Then WorkFile := Cadena + '.CTX';
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .Turnos.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Turnos;
Var
	Reg     : Registro;
   cont    : Byte;
   Tecla   : Byte;
	Vector  : Array[1..7] of String;
	Archivo : File Of Registro;
Begin

   CursorOff;
   FillChar (Vector, SizeOf (Vector), 0);
   MostrarOBJ (10, 38, Seg (P_Turnos), Ofs (P_Turnos));

   For cont := 1 TO 7 DO
      Begin
      	IF cont < 1 Then cont := 1;
   		Case cont Of
      		1: Tecla := Intro (13, 54, 20, 7, 1, Vector[1], '+++++-');
				2: Tecla := Intro (14, 54, 20, 7, 1, Vector[2], '+++++-');
				3: Tecla := IngFecha (15, 54, 7, 1, Vector[3], FALSE);
				4: Tecla := IngHora  (16, 54, 7, 1, Vector[4]);
				5: Tecla := Intro (17, 54, 20, 7, 1, Vector[5], '+-++--');
				6: Tecla := Intro (18, 54, 20, 7, 1, Vector[6], '+++++-');
				7: Tecla := Intro (19, 54, 20, 7, 1, Vector[7], '+++++-');
      	End;

         IF Tecla = 27 Then Exit;
         IF (cont = 5) AND (Vector[5] = '') Then
            Begin
               Vector[5] := ClaseDoctor;
		        	Color (7,1); GotoXY (54,17);
					Write (Vector[5]);
            	lugar := 2;
            End;
         IF Vector [cont] = '' Then Dec (cont);
		End;

   Reg.Nombre := Vector[1];
   Reg.Apell  := Vector[2];
   Reg.Fecha  := Vector[3];
   Reg.Hora   := Vector[4];
   Reg.Clase  := Vector[5];
   Reg.Lugar  := Vector[6];
   Reg.Doctor := Vector[7];

	Assign (Archivo, WorkFile);
   IF EsArchivo (WorkFile) Then Reset (Archivo) ELSE Rewrite (Archivo);
   IF FileSize (Archivo) = 500 Then
   	Begin
	      Mensaje (22, 42, 12, 6, 14, ' El archivo tiene 500 registros ');
         Exit;
      End;
   Seek (Archivo, FileSize (Archivo));
   Write (Archivo, Reg);
	Close (Archivo);
   Ordenar;
   Limpiar_Buffer;

End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .Cancelar.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Cancelar;
Var
	Tecla  : Byte;
   Cadena : String;
Begin
   Color (8,7);
   GotoXY (43,13); Write ('┌──────────────────────────────┐');
   GotoXY (43,14); Write ('│ Ingrese la fecha del turno a │');
   GotoXY (43,15); Write ('│ cancelar. Pulse <ENTER> para │');
   GotoXY (43,16); Write ('│ ver el listado de los turnos │');
   GotoXY (43,17); Write ('│ programados:             .   │');
   GotoXY (43,18); Write ('└──────────────────────────────┘');
	Color (14,6);
	GotoXY (58,17); Write ('   /  /     ');

	Tecla := IngFecha (17, 59, 14, 6, Cadena, TRUE);

   Case Tecla Of
   	27:	Exit;
      13:	CancelarLista (TRUE);
	   ELSE  CancelarUno (Cadena, TRUE);
   End;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .Consultas.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Consultas;
Var
	Vector  : MenuVec;
	Opcion  : Byte;
Begin
	Vector[1] := ' PROXIMOS TURNOS ';
	Vector[2] := ' ULTIMAS VISITAS ';
	Vector[3] := ' HISTORIAL       ';

   lugar := 1;
   Repeat
		Opcion := MenuBarra (Vector, 3, 15, 30);

   	Case Opcion Of
   		0:	Begin; lugar := 4; Exit; End;
         1: Begin;
               ProxTurnos;
            	lugar := 4;
               Exit;
				End;
         2: Begin
               UltVisitas;
            	lugar := 4;
               Exit;
         	End;
         3: Begin
               Historial;
            	lugar := 4;
               Exit;
         	End;
		End;
   Until FALSE;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                           .Varios.                          ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Varios;
Var
   Cadena  : String;
	Vector  : MenuVec;
	Opcion  : Byte;
	A,M,D,Z : Word;
Begin
	Vector[1] := ' ALMANAQUE   ';
	Vector[2] := ' VACUNAS     ';
	Vector[3] := ' TIPO SANGRE ';

   lugar := 1;
   Cadena := 'Do Lu Ma Mi Ju Vi Sa';
   Repeat
		Opcion := MenuBarra (Vector, 3, 15, 30);

   	Case Opcion Of
   		0:	Begin; lugar := 5; Exit; End;
         1: Begin
               Color (15,2);
               GetDate (A, M, D, Z);
            	MostrarOBJ (8, 0, Seg (P_Calend), Ofs (P_Calend));
               GotoXY (04,11); Write ('1'); GotoXY (04,18); Write ('4');
               GotoXY (29,11); Write ('2'); GotoXY (29,18); Write ('5');
               GotoXY (54,11); Write ('3'); GotoXY (54,18); Write ('6');
					Almanaque (11, 06, 11, 1, 0, 2, 3, 01, A, Cadena);
               Almanaque (11, 31, 11, 1, 0, 2, 3, 02, A, Cadena);
               Almanaque (11, 56, 11, 1, 0, 2, 3, 03, A, Cadena);
               Almanaque (18, 06, 11, 1, 0, 2, 3, 04, A, Cadena);
               Almanaque (18, 31, 11, 1, 0, 2, 3, 05, A, Cadena);
               Almanaque (18, 56, 11, 1, 0, 2, 3, 06, A, Cadena);
               IF ReadKey = #0 Then ReadKey;
            	MostrarOBJ (8, 0, Seg (P_Calend), Ofs (P_Calend));
               Color (15,2);
               GotoXY (04,11); Write ('7'); GotoXY (03,18); Write ('10');
               GotoXY (29,11); Write ('8'); GotoXY (28,18); Write ('11');
               GotoXY (54,11); Write ('9'); GotoXY (53,18); Write ('12');
               Almanaque (11, 06, 11, 1, 0, 2, 3, 07, A, Cadena);
               Almanaque (11, 31, 11, 1, 0, 2, 3, 08, A, Cadena);
               Almanaque (11, 56, 11, 1, 0, 2, 3, 09, A, Cadena);
               Almanaque (18, 06, 11, 1, 0, 2, 3, 10, A, Cadena);
               Almanaque (18, 31, 11, 1, 0, 2, 3, 11, A, Cadena);
               Almanaque (18, 56, 11, 1, 0, 2, 3, 12, A, Cadena);
            	ReadKey; lugar := 5; Exit;
         	End;
      	2: Begin
            	MostrarOBJ (5, 10, Seg (P_Vacuna), Ofs (P_Vacuna));
               ReadKey; lugar := 5; Exit;
				End;
      	3:	Begin
            	MostrarOBJ (6, 8, Seg (P_Sangre), Ofs (P_Sangre));
               ReadKey; lugar := 5; Exit;
         	End;
		End;
	Until FALSE;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                          .Instalar.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Instalar;
Var
	Cadena   : String;
   Control  : Boolean;
	Archivo  : Text;
	DirActual: String;
Begin
   Cadena := '';
	Control := FALSE;
   GetDir (0, DirActual);
   IF Length (DirActual) = 3 Then Delete (DirActual, 3, 1);
	Assign (Archivo, 'C:\AUTOEXEC.BAT');
	{$I-}
   Reset  (Archivo);
	{$I+}

   IF IOResult <> 0 Then
      Begin
			Mensaje (15, 43, 12, 6, 14, ' Error al abrir: AUTOEXEC.BAT ');
      	Exit;
      End;

	While NOT Eof (Archivo) DO
   	Begin
			ReadLn (Archivo, Cadena);
         IF Pos ('CONSULTX.EXE -LISTADO', Cadena) <> 0 Then
				Control := TRUE;
      End;

   Beep (2);
	Close (Archivo);

	IF Control = FALSE Then
   	Begin
         Assign  (Archivo, 'C:\AUTOEXEC.BAT'); Append  (Archivo);
        	WriteLn (Archivo, DirActual + '\CONSULTX.EXE -LISTADO');
         Close   (Archivo);
      End;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .Principal.                         ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Principal;
Var
	Vector : MenuVec;
	Opcion : Byte;
Begin

	Vector[1] := ' ARCHIVO DE TRABAJO ';
	Vector[2] := ' INGRESAR TURNO     ';
   Vector[3] := ' CANCELAR TURNO     ';
	Vector[4] := ' CONSULTAS         ';
	Vector[5] := ' VARIOS            ';
	Vector[6] := ' AUTOEXEC.BAT       ';
	Vector[7] := ' SALIR              ';

   Repeat
   	CursorOff;
      MostrarOBJ (0, 0, Seg (Pantalla), Ofs (Pantalla));
		Color (12,0); GotoXY (63,24); Write (WorkFile);

		Opcion := MenuBarra (Vector, 7, 12, 8);

   	Case Opcion Of
   		0:	Salir;
      	1: Trabajo;
      	2:	Turnos;
         3: Cancelar;
      	4:	Consultas;
      	5:	Varios;
      	6: Instalar;
      	7:	Salir;
		End;
	Until FALSE;

End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                         .Parametros.                        ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Parametros;
Begin
	Case ParamCount Of
   	1:	Begin
         	IF Mayusculas (ParamStr(1)) = '-LISTADO' Then
            	Linea_Comando
            ELSE
               Begin
			         CursorOff;
			   		MostrarOBJ (0, 0, Seg (Sintaxis), Ofs (Sintaxis));
                  ReadKey;
               End;
      	End;
   ELSE
      Begin
         CursorOff;
   		MostrarOBJ (0, 0, Seg (Sintaxis), Ofs (Sintaxis));
         ReadKey;
      End;
   End;
	Salir;
End;




{---------------------------------------------------------------------}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒                        .Inicializar.                        ▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{---------------------------------------------------------------------}
Procedure Inicializar;
Begin
   ClrScr;
   Monitor;
   Atributos;
   lugar := 1;
   WorkFile := 'CONSULTX.CTX';
   GetIntVec ($1B, @IntVec1B);
   GetIntVec ($23, @IntVec23);
   Ctrl_Break (FALSE);
End;




{╔═════════════════════════════════════════════════════════════╗}
{║                       Cuerpo Principal                      ║}
{╚═════════════════════════════════════════════════════════════╝}
BEGIN
   Inicializar;
   IF ParamCount <> 0 Then	Parametros ELSE Principal;
END.

