{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░ Unidad      : Procedim                                            ░▓▓▓}
{▓▓▓░ Descripcion : Procedimientos generales de Super Reset.            ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}

{$I-}
Unit Procedim;


INTERFACE

Uses DOS, Crt;

Type T_Celda = Record
   Caracter : Byte;
   Atributo : Byte;
End;
Type T_Pantalla = Array [1..25, 1..80] Of T_Celda;
Type T_ProcDT = Procedure;

Const Espacios = '                                                                                ';

Var
   Especial      : Boolean;
   Tec           : Char;
	Proc1         : T_ProcDT;
	Proc2         : T_ProcDT;
   Proc3         : T_ProcDT;
	ProcD         : T_ProcDT;
	ProcF1        : T_ProcDT;
   Dev           : Byte;
   Brillo        : Boolean;
   VSeg          : Word;
   DatosPantalla : ^T_Pantalla;
   CambioTecs    : Boolean;

Procedure Cls;
Procedure Color       (Letra, Fondo : Byte);
Procedure BrilloOn;
Procedure BrilloOff;
Procedure RowCol      (Linea, Columna : Byte; Cadena : String);
Function  Intro       (Max, Linea, Columna : Byte; Var Salida : String) : Byte;
Procedure CursorOn;
Procedure CursorOff;
Function  LeeTecla    (Var Tec : Char) : Boolean;
Procedure Pause;
Procedure LBuffer;
Procedure MostrarHora;
Procedure Tab         (Columna : Byte);
Procedure Mensaje     (Numero : Byte; Pausa : Boolean);
Procedure Lee         (R1, C1, R2, C2 : Byte; Var Vector : T_Pantalla);
Procedure Escribe     (R1, C1, R2, C2 : Byte; Vector : T_Pantalla);
Function  NumAStr     (Numero, Largo : Byte) : String;
Function  UCase       (Cadena : String) : String;
Procedure PantallaAbajo;
Procedure PantallaArriba;
Procedure TecAbajo    (Var Actual, Total, Ren, Pri, Ult : Byte; MinR, MaxR : Byte);
Procedure TecArriba   (Var Actual, Total, Ren, Pri, Ult : Byte; MinR, MaxR : Byte);
Procedure TecPgUp     (Var Actual, Total, Ren, Pri, Ult : Byte; MinR, MaxR : Byte);
Procedure TecPgDn     (Var Actual, Total, Ren, Pri, Ult : Byte; MinR, MaxR : Byte);
Procedure TecHome     (Var Actual, Total, Ren, Pri, Ult : Byte; MinR, MaxR : Byte);
Procedure TecEnd      (Var Actual, Total, Ren, Pri, Ult : Byte; MinR, MaxR : Byte);
Function  BaseADec    (Numero : String; Base : Byte) : LongInt;
Function  Existe      (Archivo : PathStr): Boolean;
Procedure Invertir    (Var variable : Boolean);
Procedure BackSpace   (Var Cadena : String);
Function  Rigth       (Cadena : String; Cantidad : Byte) : String;
Procedure Espera      (Tiempo : Double);
Function  Timer       : Double;
Procedure NoHaceNada;


IMPLEMENTATION

{$L C:\MNB\BACKUPS\SR\OBJS\MENSAJE1.OBJ}
{$L C:\MNB\BACKUPS\SR\OBJS\MENSAJE2.OBJ}
{$L C:\MNB\BACKUPS\SR\OBJS\MENSAJE3.OBJ}
{$L C:\MNB\BACKUPS\SR\OBJS\MENSAJE4.OBJ}
{$L C:\MNB\BACKUPS\SR\OBJS\MENSAJE5.OBJ}

Procedure Mensaje1;        External;
Procedure Mensaje1_Width;  External;
Procedure Mensaje1_Depth;  External;
Procedure Mensaje1_Length; External;
Procedure Mensaje2;        External;
Procedure Mensaje2_Width;  External;
Procedure Mensaje2_Depth;  External;
Procedure Mensaje2_Length; External;
Procedure Mensaje3;        External;
Procedure Mensaje3_Width;  External;
Procedure Mensaje3_Depth;  External;
Procedure Mensaje3_Length; External;
Procedure Mensaje4;        External;
Procedure Mensaje4_Width;  External;
Procedure Mensaje4_Depth;  External;
Procedure Mensaje4_Length; External;
Procedure Mensaje5;        External;
Procedure Mensaje5_Width;  External;
Procedure Mensaje5_Depth;  External;
Procedure Mensaje5_Length; External;

Type T_PantallaMsg = array [0..3999] of Byte;

Const
   Mensaje1Ptr       : ^T_PantallaMsg = @Mensaje1;
   Mensaje1WidthPtr  : ^Integer    = @Mensaje1_Width;
   Mensaje1DepthPtr  : ^Integer    = @Mensaje1_Depth;
   Mensaje1LengthPtr : ^Integer    = @Mensaje1_Length;
   Mensaje2Ptr       : ^T_PantallaMsg = @Mensaje2;
   Mensaje2WidthPtr  : ^Integer    = @Mensaje2_Width;
   Mensaje2DepthPtr  : ^Integer    = @Mensaje2_Depth;
   Mensaje2LengthPtr : ^Integer    = @Mensaje2_Length;
   Mensaje3Ptr       : ^T_PantallaMsg = @Mensaje3;
   Mensaje3WidthPtr  : ^Integer    = @Mensaje3_Width;
   Mensaje3DepthPtr  : ^Integer    = @Mensaje3_Depth;
   Mensaje3LengthPtr : ^Integer    = @Mensaje3_Length;
   Mensaje4Ptr       : ^T_PantallaMsg = @Mensaje4;
   Mensaje4WidthPtr  : ^Integer    = @Mensaje4_Width;
   Mensaje4DepthPtr  : ^Integer    = @Mensaje4_Depth;
   Mensaje4LengthPtr : ^Integer    = @Mensaje4_Length;
   Mensaje5Ptr       : ^T_PantallaMsg = @Mensaje5;
   Mensaje5WidthPtr  : ^Integer    = @Mensaje5_Width;
   Mensaje5DepthPtr  : ^Integer    = @Mensaje5_Depth;
   Mensaje5LengthPtr : ^Integer    = @Mensaje5_Length;

Var
   Regs : Registers;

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
{│▒▒▒▌                             .Tab.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Tab (Columna : Byte);
Begin
	Write (Copy (Espacios, 1, Columna - WhereX + 1));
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
{│▒▒▒▌                           .RowCol.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure RowCol (Linea, Columna : Byte; Cadena : String);
Begin
	GotoXY (Columna, Linea); Write (Cadena);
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
{│▒▒▒▌                            .Intro.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Intro (Max, Linea, Columna : Byte; Var Salida : String) : Byte;
Begin
   Intro  := 0;
   CursorOn;

   GotoXY (Columna, Linea); Tab (Columna + Max - 1);

   Repeat
      RowCol (Linea, Columna, Salida);

		IF Length (Salida) <> Max Then Write(' ');

      GotoXY (WhereX - 1, WhereY);

      Especial := LeeTecla (Tec);

      IF Especial THEN
	      Case Tec Of
   	      #80: Begin; Intro := 80; CursorOff; Exit; End;
      	   #72: Begin; Intro := 72; CursorOff; Exit; End;
	      End
      else
	      Case Tec Of
   	      #13: Begin; CursorOff; Exit; End;
	         #27: Begin; Intro := 27; CursorOff; Exit; End;
	         #09: Begin; Intro := 9;  CursorOff; Exit; End;
	         #08: IF Length (Salida) <> 0 THEN Begin; Salida := Copy (Salida, 1, Length (Salida) - 1); End;
	         else IF Length (Salida) <= Max - 1 Then Salida := Salida + Tec
	      End;
   Until FALSE;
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
	   End;

	ProcD;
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
{│▒▒▒▌                        .MostrarHora.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure MostrarHora;
Const
	Row = 20;
   Col = 39;

Var
	hh, mm, ss, cc : Word;
	Hora, h, m, s  : String;
   Contador       : Byte;
   Atributos      : Byte;

Begin
   Atributos := TextAttr;
   TextAttr  := 6;

	Gettime (hh,mm,ss,cc);

   Str (hh,h); IF Length (h) = 1 then h := '0' + h;
   Str (mm,m); IF Length (m) = 1 then m := '0' + m;
   Str (ss,s); IF Length (s) = 1 then s := '0' + s;

   Hora := h + ':' + m + ':' + s;

	for Contador := 1 To length (Hora) DO
   	Begin
			Case Hora [Contador] of
          	'1': 	Begin
   				     	ImpAMem (Row + 0, Contador * 4 + Col, ' ▐ ');
                    	ImpAMem (Row + 1, Contador * 4 + Col, ' █ ');
                    	ImpAMem (Row + 2, Contador * 4 + Col, ' ▀ ');
                 	End;

         	'2': 	Begin
   					  	ImpAMem (Row + 0, Contador * 4 + Col, '▀▀█');
                    	ImpAMem (Row + 1, Contador * 4 + Col, '█▀▀');
                    	ImpAMem (Row + 2, Contador * 4 + Col, '▀▀▀');
                  End;

         	'3': 	Begin
							ImpAMem (Row + 0, Contador * 4 + Col, '▀▀█');
   	              	ImpAMem (Row + 1, Contador * 4 + Col, '▀▀█');
      	           	ImpAMem (Row + 2, Contador * 4 + Col, '▀▀▀');
                  End;

         	'4':  Begin
							ImpAMem (Row + 0, Contador * 4 + Col, '█ ▐');
   	              	ImpAMem (Row + 1, Contador * 4 + Col, '▀▀█');
      	           	ImpAMem (Row + 2, Contador * 4 + Col, '  ▀');
                  End;

         	'5':  Begin
							ImpAMem (Row + 0, Contador * 4 + Col, '█▀▀');
   	              	ImpAMem (Row + 1, Contador * 4 + Col, '▀▀█');
      	           	ImpAMem (Row + 2, Contador * 4 + Col, '▀▀▀');
                  End;

         	'6':  Begin
							ImpAMem (Row + 0, Contador * 4 + Col, '█▀▀');
            	     	ImpAMem (Row + 1, Contador * 4 + Col, '█▀█');
               	  	ImpAMem (Row + 2, Contador * 4 + Col, '▀▀▀');
                  End;

         	'7':  Begin
							ImpAMem (Row + 0, Contador * 4 + Col, '▀▀█');
	                 	ImpAMem (Row + 1, Contador * 4 + Col, '  █');
   	              	ImpAMem (Row + 2, Contador * 4 + Col, '  ▀');
                  End;

         	'8':  Begin
							ImpAMem (Row + 0, Contador * 4 + Col, '█▀█');
   	              	ImpAMem (Row + 1, Contador * 4 + Col, '█▀█');
      	           	ImpAMem (Row + 2, Contador * 4 + Col, '▀▀▀');
                  End;

         	'9':  Begin
							ImpAMem (Row + 0, Contador * 4 + Col, '█▀█');
            	     	ImpAMem (Row + 1, Contador * 4 + Col, '▀▀█');
               	  	ImpAMem (Row + 2, Contador * 4 + Col, '▀▀▀');
                  End;

         	'0':  Begin
							ImpAMem (Row + 0, Contador * 4 + Col, '█▀█');
   	              	ImpAMem (Row + 1, Contador * 4 + Col, '█ █');
      	           	ImpAMem (Row + 2, Contador * 4 + Col, '▀▀▀');
                  End;

         	':':  Begin
							ImpAMem (Row + 0, Contador * 4 + Col, ' ▄ ');
      	           	ImpAMem (Row + 1, Contador * 4 + Col, ' ▄ ');
         	        	ImpAMem (Row + 2, Contador * 4 + Col, '   ');
                  End;
         End;
      End;

   TextAttr := Atributos;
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
{│▒▒▒▌                          .Mensaje.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Mensaje (Numero : Byte; Pausa : Boolean);
Var
   FondoMsg : T_Pantalla;
   Contador : Word;

Begin
   Lee (1, 1, 25, 80, FondoMsg);

   Case Numero Of
      1:	For Contador := 0 To Mensaje1DepthPtr ^ - 1 Do
            Move (Mensaje1Ptr^ [Contador * Mensaje1WidthPtr^ * 2], Ptr (VSeg, Contador * 160 + 1198)^, Mensaje1WidthPtr^ * 2);
      2:	For Contador := 0 To Mensaje2DepthPtr ^ - 1 Do
            Move (Mensaje2Ptr^ [Contador * Mensaje2WidthPtr^ * 2], Ptr (VSeg, Contador * 160 + 1300)^, Mensaje2WidthPtr^ * 2);
      3:	For Contador := 0 To Mensaje3DepthPtr ^ - 1 Do
            Move (Mensaje3Ptr^ [Contador * Mensaje3WidthPtr^ * 2], Ptr (VSeg, Contador * 160 + 592)^, Mensaje3WidthPtr^ * 2);
      4:	For Contador := 0 To Mensaje4DepthPtr ^ - 1 Do
            Move (Mensaje4Ptr^ [Contador * Mensaje4WidthPtr^ * 2], Ptr (VSeg, Contador * 160 + 1354)^, Mensaje4WidthPtr^ * 2);
      5:	For Contador := 0 To Mensaje5DepthPtr ^ - 1 Do
            Move (Mensaje5Ptr^ [Contador * Mensaje5WidthPtr^ * 2], Ptr (VSeg, Contador * 160 + 386)^, Mensaje5WidthPtr^ * 2);
   End;

   IF Pausa Then
      Begin
		   Pause;
         Escribe (1, 1, 25, 80, FondoMsg);
      End;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .NumAStr.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function NumAStr (Numero, Largo : Byte) : String;
Var
   Devolucion : String;
   Contador   : Byte;

Begin
   Str (Numero : Largo, Devolucion);

   For Contador := 1 TO Largo DO
      IF Devolucion [Contador] = ' ' Then Devolucion [Contador] := '0';

   NumAStr := Devolucion;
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
{│▒▒▒▌                         .PantallaAbajo.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘══════════════════════════════════════════════════════════════════════════╛}
Procedure PantallaAbajo;
Var
   Contador : Byte;
Begin
   New (DatosPantalla);

   Lee (1, 1, 25, 80, DatosPantalla^);

   Color (7, 0);

   Contador := 0;

   Repeat
      Inc (Contador);
      GotoXY (1, 1); InsLine;
   Until Contador = 25;
End;


{╒══════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .PantallaArriba.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘══════════════════════════════════════════════════════════════════════════╛}
Procedure PantallaArriba;
Var
   Contador : Byte;
   Columna  : Byte;

Begin
   Contador := 0;

   Repeat
      Inc (Contador);
      GotoXY (1, 1); DelLine;

      For Columna := 1 to 80 do
         Begin
			   Mem [VSeg : 3840 + (Columna - 1) * 2  ] := DatosPantalla^ [Contador, Columna].Caracter;
 			   Mem [VSeg : 3840 + (Columna - 1) * 2+1] := DatosPantalla^ [Contador, Columna].Atributo;
         End;

   Until Contador = 25;

   Dispose (DatosPantalla);
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .TecAbajo.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecAbajo (Var Actual, Total, Ren, Pri, Ult : Byte; MinR, MaxR : Byte);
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
Procedure TecArriba (Var Actual, Total, Ren, Pri, Ult : Byte; MinR, MaxR : Byte);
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
Procedure TecPgUp (Var Actual, Total, Ren, Pri, Ult : Byte; MinR, MaxR : Byte);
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
Procedure TecPgDn (Var Actual, Total, Ren, Pri, Ult : Byte; MinR, MaxR : Byte);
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
Procedure TecHome (Var Actual, Total, Ren, Pri, Ult : Byte; MinR, MaxR : Byte);
Begin
	IF Actual <> 1 THEN
	  	Begin
			CambioTecs := TRUE;
   		Actual     := 1;
	     	Ren        := MinR;
	   	Pri        := 1;
	      Ult        := Pri + (MaxR - MinR);
		End;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .TecEnd.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecEnd (Var Actual, Total, Ren, Pri, Ult : Byte; MinR, MaxR : Byte);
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
{│▒▒▒▌                        .BaseADec.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function BaseADec (Numero : String; Base : Byte) : LongInt;
Var
   Salida   : LongInt;
   Contador : Byte;
   Auxiliar : LongInt;
   Largo    : Byte Absolute Numero;

Begin
   Salida := 0;

   For Contador := 1 to Largo do
      Begin
         Auxiliar := Ord (Numero [Contador]) - 48;
         Salida   := Salida * Base + Auxiliar - 7 * Ord (Auxiliar > 9);
      End;

   BaseADec := Salida;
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
{│▒▒▒▌                           .Existe.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Invertir (Var variable : Boolean);
Begin
	IF variable = TRUE Then
   	variable := FALSE
   else
   	variable := TRUE;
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


{╒══════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Rigth.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘══════════════════════════════════════════════════════════════════════════╛}
Function Rigth (Cadena : String; Cantidad : Byte) : String;
Begin
	Rigth := Copy (Cadena, Length (Cadena) - Cantidad + 1, Length (Cadena));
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


Procedure NoHaceNada;
Begin
End;


BEGIN
	IF Mem [$40 : $49] = 7 Then
	   VSeg := $B000          { Monitor Monocromatico }
	else
	   VSeg := $B800;         { Monitor Color }

   Brillo := FALSE;

	Proc1      := NoHaceNada;
	Proc2      := NoHaceNada;
   Proc3      := NohaceNada;
	ProcF1     := NoHaceNada;
	ProcD      := NoHaceNada;

   CambioTecs := FALSE;
END.

