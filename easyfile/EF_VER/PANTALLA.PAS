Unit Pantalla;

Interface

Uses Dos, Crt, Procedim, Teclado, Globales;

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
Procedure Print (X, Y : Byte; Car : Char; Color : Byte);
Procedure Pause;
Procedure Lee     (R1, C1, R2, C2 : Byte);
Procedure Escribe (R1, C1, R2, C2 : Byte);

Implementation
Var
   Contador : Byte;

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

Procedure Print (X, Y : Byte; Car : Char; Color : Byte);
Var
   VOfs : Word;

Begin
   VOfs := (( Y * 80 ) + X ) * 2;
   Mem[ VSeg : VOfs ]:= Ord( Car );
   Inc( VOfs );
   Mem[ VSeg : VOfs ]:= Color;
End;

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