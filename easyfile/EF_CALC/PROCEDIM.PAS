Unit Procedim;
{$O+}

Interface

Uses Dos, Crt, Teclado;

{ Declaracion de Variables }

CONST
   SI = -1;
   NO =  0;

Type Celda = Record
   Caracter : Byte;
   Atributo : Byte;
End;

Var
   VSeg : Word;
   Pan  : Array[1..25, 1..80] Of Celda;

Procedure Cursor (Modo : ShortInt);
Procedure Color  (Letra, Fondo : Byte);
Procedure RowCol (Ren, Col, Letra, Fondo : Byte; Texto : String);
Procedure Recuadro (Arriba, Izquierda, Abajo, Derecha, Letra, Fondo: Integer);
Procedure Tab (Posi : Byte);
Procedure Pause;
Procedure Lee     (R1, C1, R2, C2 : Byte);
Procedure Escribe (R1, C1, R2, C2 : Byte);
Function  Pot (Base, Exponente : Word) : Word;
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

Implementation
Var
   Contador : Byte;

Procedure BackSpace (Var Cadena : String);
Begin
   IF Length (Cadena) <> 0 Then
	   Cadena := Left (Cadena, Length (Cadena) - 1);
End;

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

Procedure LBuffer;
Var
   Cont : Byte;
Begin
   Port[$60] := 0;
   For Cont := $1E TO $3D DO
      MemW [$0040 : Cont] := 0;
End;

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

Function Left;
Begin
   Left := Copy(Texto, 1, Long);
End;

Function Rigth;
Begin
    Rigth := Copy(Texto, Length(Texto) - Long + 1, Length(Texto));
End;

Procedure SacaDer (Var Cadena : String);
Begin
   IF (Cadena[Length(Cadena)] <> ' ') OR (Cadena = '') THEN Exit;
   Repeat
      Delete (Cadena, Length(Cadena), 1);
   Until Cadena[Length(Cadena)] <> ' ';
End;

Procedure SacaIzq (Var Cadena : String);
Begin
   IF (Cadena[1] <> ' ') OR (Cadena = '') THEN Exit;
   Repeat
      Delete (Cadena, 1, 1);
   Until Cadena[1] <> ' ';
End;

Procedure NoEsp (Var Cadena : String);
Begin
   SacaIzq(Cadena);
   SacaDer(Cadena);
End;

Procedure Tab (Posi : Byte);
Var
   Cad : String;
Begin
   Cad := '                                                                                ';
   Cad := Copy(Cad, 1, Posi - WhereX);
   GotoXY (WhereX, WhereY);
   Write(Cad);
End;

Procedure Pause;
Var
   Esp : Char;
Begin
   Esp := ReadKey;
End;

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

Procedure Color;
BEGIN;
   TextColor(Letra); TextBackground(Fondo);
END;

Procedure RowCol (Ren, Col, Letra, Fondo : Byte; Texto : String);
BEGIN
   GotoXY (Col, Ren);
   Color (Letra, Fondo);
   Write(Texto);
END;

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
         GotoXY (Izquierda, Row); Write ('║'); Tab (Derecha); Write ('║');
      END;
END;

Procedure Lee (R1, C1, R2, C2 : Byte);

Var
    X, Y : Byte;
    D    : Word;

Begin

    For Y := R1 to R2 do
        For X := C1 to C2 do
            Begin
                D := ( ( Y - 1 ) * 80 + ( X - 1 ) ) * 2;
                Pan [Y,X].Caracter := Mem [VSeg : D];
                Pan [Y,X].Atributo := Mem [VSeg : D + 1];
            End;

End;

Procedure Escribe (R1, C1, R2, C2 : Byte);
Var
    X, Y : byte;
    D    : word;

Begin

    For Y := R1 to R2 do
        For X := C1 to C2 do
            Begin
                D := ( ( Y - 1 ) * 80 + ( X - 1 ) ) * 2;
                Mem [VSeg : D]     := Pan [Y,X].caracter;
                Mem [VSeg : D + 1] := Pan [Y,X].atributo;
            End;

End;

Begin
   IF Mem [$40:$49] = 7 THEN
        VSeg := $B000
   ELSE VSeg := $B800;
End.
