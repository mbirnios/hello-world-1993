{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░ Unit      : MMenu                                                 ░▓▓▓}
{▓▓▓░ Autor     : Mariano Nicolas Birnios                               ░▓▓▓}
{▓▓▓░ Contenido : Manejo de "MiniMenus"                                 ░▓▓▓}
{▓▓▓░ Necesita  : Teclado, Pantalla;                                    ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░                   Explicacion de los Procedimientos               ░▓▓▓}
{▓▓▓░────────────┬──────────────────────────────────────────────────────░▓▓▓}
{▓▓▓░ ,MiniMenu, │ FUNCION                                              ░▓▓▓}
{▓▓▓░────────────┘                                                      ░▓▓▓}
{▓▓▓░ Entradas: Linea, Columna : Byte; o1, o2, o3, o4 : String;         ░▓▓▓}
{▓▓▓░ Salida  : Devulelve un valor Byte;                                ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Un "MiniMenu" es un menu pequeño, que tiene a lo sumo 3 o 4 op_   ░▓▓▓}
{▓▓▓░ cones. Por ejemplo: Grabar en disco ?  [ SI ]  [ NO ]             ░▓▓▓}
{▓▓▓░ Las opciones se ingresan en los parametros o1, o2, o3, y o4.      ░▓▓▓}
{▓▓▓░ Para el ejemplo anterior las opciones hubiesen sido:              ░▓▓▓}
{▓▓▓░ o1: ' [ #SI ] '                                                   ░▓▓▓}
{▓▓▓░ o2: ' [ #NO ] '                                                   ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ La tecla rapida de c/MiniMenu es la siguiente a el signo #.       ░▓▓▓}
{▓▓▓░ El MiniMenu se situa en Linea, Columna.                           ░▓▓▓}
{▓▓▓░ Las opciones inactivas (Una vez en el menu) se veran del color    ░▓▓▓}
{▓▓▓░ actual, mientras que la opcion activa tendra los colores inversos ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ La opciones se seleccionan con las teclas de cursor o con la pri_ ░▓▓▓}
{▓▓▓░ mera letra de la opcion deseada.                                  ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Datos para los colores (MM es un puntero) a:                      ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ MM^.CItem     : Color de un Item normal                           ░▓▓▓}
{▓▓▓░ MM^.CItemA    : Color del Item actual                             ░▓▓▓}
{▓▓▓░ MM^.CLetra    : Color de la letra rapida de un item normal        ░▓▓▓}
{▓▓▓░ MM^.CLetraA   : Color de la letra rapida del item actual.         ░▓▓▓}
{▓▓▓░ MM^.CSombra   : Color de la sombra.                               ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Todos son del tipo T_Color (.L y .F).                             ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ MM^.Sombra    : Hacer la sombrita de abajo ??                     ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Pueden usar la var MM^.Separacion = n para cambiar la separacion. ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Unit MMenu;

Interface

Uses Crt, Teclado, Pantalla;

Function MiniMenu (Linea, Columna : Byte; o1, o2, o3, o4 : String) : Byte;

Type T_Color = Record
   L : Byte;
   F : Byte;
End;

Type T_MM = Record
   CItem      : T_Color;
   CItemA     : T_Color;
   CLetra     : T_Color;
   CLetraA    : T_Color;
   CSombra    : T_Color;
   Sombra     : Boolean;
   Separacion : Byte;
End;

Var
   MM         : ^T_MM;

Implementation

Type T_TeclaR = Array [1..4] Of Byte;
Type T_OpStr  = Array [1..4] Of String;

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
   Letra    : Byte;
   Fondo    : Byte;
   ColAux   : Byte;

Begin
   ColAux    := 0;
   Letra     := ColorLetras (TextAttr);
   Fondo     := ColorFondo  (TextAttr);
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

   IF Columna = 0 Then Columna := 40 - ColAux div 2;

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
{│▒▒▒▌                        Inicializacion                          ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
Begin
   New (MM);
   MM^.CItem.L    := 7;
   MM^.CItem.F    := 0;
   MM^.CItemA.L   := 0;
   MM^.CItemA.F   := 7;
   MM^.CLetra.L   := 15;
   MM^.CLetra.F   := 0;
   MM^.CLetraA.L  := 15;
   MM^.CLetraA.F  := 7;
   MM^.CSombra.L  := 0;
   MM^.CSombra.F  := 7;
   MM^.Sombra     := FALSE;
   MM^.Separacion := 2;
End.
