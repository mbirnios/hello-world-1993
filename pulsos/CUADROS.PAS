{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░ Unit      : Cuadros                                               ░▓▓▓}
{▓▓▓░ Autor     : Mariano Nicolas Birnios                               ░▓▓▓}
{▓▓▓░ Contenido : Procedimiento Recuadro.                               ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░                   Explicacion de los Procedimientos               ░▓▓▓}
{▓▓▓░────────────┬──────────────────────────────────────────────────────░▓▓▓}
{▓▓▓░ ,Recuadro, │ PROCEDIMIENTO                                        ░▓▓▓}
{▓▓▓░────────────┘                                                      ░▓▓▓}
{▓▓▓░ Entradas: Arriba, Izquierda, Abajo, Derecha, Tipo : Byte;         ░▓▓▓}
{▓▓▓░ Salida  : Estado del Bit.                                         ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Hace un recuadro con las coordenadas indicadas.                   ░▓▓▓}
{▓▓▓░ Para el parametro Tipo se pueden usar las Constantes ya definidas ░▓▓▓}
{▓▓▓░ Simple, Doble y Ancho.                                            ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Simple  = Recuadro finito (─)                                     ░▓▓▓}
{▓▓▓░ Doble   = Recuadro grueso (═)                                     ░▓▓▓}
{▓▓▓░ Mixto1  = Recuadro combinado 1 (─)                                ░▓▓▓}
{▓▓▓░ Mixto2  = Recuadro combinado 2 (═)                                ░▓▓▓}
{▓▓▓░ AnchoS  = Bordes laterales anchos Mixtos 1 (▐│)                   ░▓▓▓}
{▓▓▓░ AnchoD  = Bordes laterales anchos Mixtos 2 (▐║)                   ░▓▓▓}
{▓▓▓░ AnchoM1 = Bordes laterales anchos simple (▐│)                     ░▓▓▓}
{▓▓▓░ AnchoM2 = Bordes laterales anchos doble  (▐║)                     ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Atencion!: Los tipos ancho no se pueden apreciar de esta forma,   ░▓▓▓}
{▓▓▓░ para poder verlos puede usar:                                     ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ TextColor (0);                                                    ░▓▓▓}
{▓▓▓░ TextBackGround (7);                                               ░▓▓▓}
{▓▓▓░ Recuadro (1,   1, 10, 10, AnchoS);                                ░▓▓▓}
{▓▓▓░ Recuadro (11, 11, 20, 20, AnchoD);                                ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Ahora bien ? Si se fija en el procedimiento recuadro vera que,    ░▓▓▓}
{▓▓▓░ se usa la funcion Mem en vez de Write y GotoXY. Por que ? Porque  ░▓▓▓}
{▓▓▓░ es muchas veces mas rapido, y evita que si se hace un recuadro en ░▓▓▓}
{▓▓▓░ la Linea 25, la pantalla se desplaze. Ademas el cursor no se mue_ ░▓▓▓}
{▓▓▓░ ve de lugar.                                                      ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Unit Cuadros;

Interface

Uses Crt;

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

Procedure Recuadro (Arriba, Izquierda, Abajo, Derecha : Byte; Tipo : Byte);

Implementation

Var
   VSeg : Word;
Const
   Caracter : Array [1..12, 1..8] of Char = (('┌','─','┐','│','┘','─', '└','│'),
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
{│▒▒▒▌                         .ColorFondo.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function ColorFondo (AttrColor : Byte) : Byte;
Begin
   ColorFondo := AttrColor div 16;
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
         Exit;
      End;



   {▓▒░░░░░░ Es de tipo Ancho ░░░░░░░▒▓ }



   IF (Tipo >= AnchoS) Then
	   Begin
         OffSet := ((Arriba - 1) * 160) + (Izquierda * 2 - 2);
         ColorAncho := Mem [VSeg : OffSet + 1];
         ColorAncho := ColorLF (ColorFondo (ColorAncho), ColorFondo (TextAttr));

			Mem [VSeg : Offset]     := Ord ('▌');
			Mem [VSeg : Offset + 1] := ColorAncho;
			Mem [VSeg : Offset + 2] := Ord (Caracter [Tipo, 1]);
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
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│▒▒▒▌                        Inicializacion                          ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
Begin
	IF Mem [$40 : $49] = 7 Then
	   VSeg := $B000          { Monitor Monocromatico }
	else
	   VSeg := $B800;         { Monitor Color }
End.