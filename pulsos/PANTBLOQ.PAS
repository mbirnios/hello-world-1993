{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░ Unit      : PantBloq                                              ░▓▓▓}
{▓▓▓░ Autor     : Mariano Nicolas Birnios                               ░▓▓▓}
{▓▓▓░ Contenido : Manejo de bloques en la pantalla.                     ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░                   Explicacion de los Procedimientos               ░▓▓▓}
{▓▓▓░───────────────────────────────────────────────────────────────────░▓▓▓}
{▓▓▓░ Lee            : Lee una parte de la pantalla en un vec T_Pantalla░▓▓▓}
{▓▓▓░ Escribe        : Escribe una parte de la pantalla de un vec T_Pant░▓▓▓}
{▓▓▓░ LeeCapa        : Lee un bloque y lo guarda en un vector privado   ░▓▓▓}
{▓▓▓░ EscribeCapa    : Escribe un bloque y lo guarda en un vector privad░▓▓▓}
{▓▓▓░ Llenar         : Llena una parte de la pantalla con Carcact, Attr ░▓▓▓}
{▓▓▓░ PantallaAbajo  : Desliza la pantalla abajo.                       ░▓▓▓}
{▓▓▓░ PantallaArriba : Vuelve deslizando la pantalal anterior hacia arri░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ La diferencia entre lee y leecapa (= para escribe), es que Lee    ░▓▓▓}
{▓▓▓░ guarda la informacion en el vector pasado, y lee capa lleva la    ░▓▓▓}
{▓▓▓░ cuenta de las pantallas salvadas para que al usar EscribeCapa sin ░▓▓▓}
{▓▓▓░ parametros, reestablezca la ultima pantalla salvada en su lugar   ░▓▓▓}
{▓▓▓░ exacto.                                                           ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Unit PantBloq;

Interface

Uses Crt;

Const MaximoVentanas = 7;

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

Procedure LeeCapa      (R1, C1, R2, C2 : Byte);
Procedure EscribeCapa;
Procedure Lee          (R1, C1, R2, C2 : Byte; Var Vector : T_Pantalla);
Procedure Escribe      (R1, C1, R2, C2 : Byte; Vector : T_Pantalla);
Procedure Llenar       (R1, C1, R2, C2 : Byte; Caracter : Char; Atributo : Byte);
Procedure PantallaArriba;
Procedure PantallaAbajo;

{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌────────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░                          IMPLEMENTATION                            ░▓▓▓}
{▓▓▓└────────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Implementation
Var
   Pantalla      : P_Pantalla;
   PantCont      : Byte;
   VSeg          : Word;
   DatosPantalla : ^T_Pantalla;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .LeeCapa.                               ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LeeCapa (R1, C1, R2, C2 : Byte);
Begin
   Inc (PantCont);
   New (Pantalla [PantCont]);

   Pantalla [PantCont]^.Arriba    := R1;
   Pantalla [PantCont]^.Abajo     := R2;
   Pantalla [PantCont]^.Izquierda := C1;
   Pantalla [PantCont]^.Derecha   := C2;

   Lee (R1, C1, R2, C2, Pantalla [PantCont]^.Dato);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .EscribeCapa.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure EscribeCapa;
Begin
   Escribe (Pantalla[PantCont]^.Arriba, Pantalla[PantCont]^.Izquierda,
	         Pantalla[PantCont]^.Abajo,  Pantalla[PantCont]^.Derecha,
				Pantalla[PantCont]^.Dato);

   Dispose (Pantalla [PantCont]);
   Dec (PantCont);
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
{│▒▒▒▌                         Inicializacion                         ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
Begin
	IF Mem [$40 : $49] = 7 then
	   VSeg := $B000
	else
	   VSeg := $B800;
End.