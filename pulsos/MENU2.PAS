{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░ Unit      : Menu2                                                 ░▓▓▓}
{▓▓▓░ Autor     : Mariano Nicolas Birnios                               ░▓▓▓}
{▓▓▓░ Contenido : Un menu simple.                                       ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░                   Explicacion de los Procedimientos               ░▓▓▓}
{▓▓▓░───────────────────────────────────────────────────────────────────░▓▓▓}
{▓▓▓░ CreaMenu: Crea un menu en las coordenadas pasadas. Se ingresa ti_ ░▓▓▓}
{▓▓▓░ tulo tambien. El sistema crea un recuadro. Los items se definen   ░▓▓▓}
{▓▓▓░ en la variable puntero Items asi:                                 ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Items^[1] := ' #Primera opcion '; Donde la letra que sigue a '#'  ░▓▓▓}
{▓▓▓░                                   es la tecla rapida.             ░▓▓▓}
{▓▓▓░ Todas las opciones debe tener su '#'. Si se quiere que una no ten_░▓▓▓}
{▓▓▓░ ga se pone el '#' al final de la cadena.                          ░▓▓▓}
{▓▓▓░ Los colores se definen en el siguiente arreglo:                   ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ ColorM^.Cuadro --- Color del recuadro.                            ░▓▓▓}
{▓▓▓░ ColorM^.Item ----- Color del los items normales.                  ░▓▓▓}
{▓▓▓░ ColorM^.ItemA  --- Color del item actual.                         ░▓▓▓}
{▓▓▓░ ColorM^.Letra ---- Color de la tecla rapida del item normal.      ░▓▓▓}
{▓▓▓░ ColorM^.LetraA --- Color de la tecla rapida del item actual.      ░▓▓▓}
{▓▓▓░ ColorM^.Titulo --- Color del titulo.                              ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Todos son del tipo T_Color o sea que tienen un .L y un .F (de     ░▓▓▓}
{▓▓▓░ letra y fondo respectivamente).                                   ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Unit Menu2;

Interface

Uses Crt, Cursor, Teclado, Pantalla, Cuadros;

Const MaximoI = 15;
Const MaximoS = 50;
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

Type T_Items = Array [1..MaximoI] Of String [MaximoS];

Type T_Color = Record
   L : Byte;
   F : Byte;
End;

Type T_ColorM = Record
   Cuadro : T_Color;
   Item   : T_Color;
   ItemA  : T_Color;
   Letra  : T_Color;
   LetraA : T_Color;
   Titulo : T_Color;
End;

Var
   Items  : ^T_Items;
   ColorM : ^T_ColorM;

Function CrearMenu (Titulo : String; L1, C1 : Byte) : Byte;

Implementation
Type T_LetrasS = Array [1..MaximoI] Of Byte;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .ImprimeItems.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImprimeItems (L1, C1, C2, Opcion, Total : Byte; TeclasS : T_LetrasS);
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
Function CrearMenu (Titulo : String; L1, C1 : Byte) : Byte;
Const
   Alt196 = '─────────────────────────────────────────────────────────';
Var
   Contador   : Byte;
   Largo      : Byte;
   Total      : Integer;
   Opcion     : Integer;
   TeclasS    : T_LetrasS;
   L2, C2     : Byte;

Begin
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

   C2 := C1 + Largo + 3;
   L2 := L1 + Total + 2;

   IF Titulo <> '' Then
      Begin
		   IF Largo < Length (Titulo) Then Largo := Length (Titulo);

		   Color (ColorM^.Cuadro.L, ColorM^.Cuadro.F);

		   L2 := L1 + Total + 2;
		   C2 := C1 + Largo + 3;

		   Recuadro (L1, C1, L2, C2, AnchoS);
		   RowCol (L1 + 1, C1 + 1, '├' + Copy (Alt196, 1, Largo) + '┤');

		   Color (ColorM^.Titulo.L, ColorM^.Titulo.F);
		   RowCol (L1, (C1 + (C2 - C1 + 1) div 2) - Length (Titulo) div 2, Titulo);
      End;

   Opcion := 1;

   Repeat
      ImprimeItems (L1, C1, C2, Opcion, Total, TeclasS);

      Especial := LeeTecla (Tec);

      IF Especial Then
         Case Tec Of
	         #80: IF Opcion <> Total Then Inc (Opcion);
            #72: IF Opcion <> 1 Then Dec (Opcion);
	         #71: Opcion := 1;
	         #79: Opcion := Total;
	         #77:; #75:;
         End
      else
         Case Tec Of
            #27: Begin; RecuperarCursor; Exit; End;
            #13: Begin
                    RecuperarCursor;
                    CrearMenu := Opcion;
                    Exit;
                 End;
            else For Contador := 1 TO Total Do
                    IF UpCase (Tec) = UpCase (Items^[Contador][TeclasS [Contador]]) Then
                       Begin
                          ImprimeItems (L1, C1, C2, Contador, Total, TeclasS);
                          RecuperarCursor;
                          CrearMenu := Contador;
                          Exit;
                       End;
         End;
   Until FALSE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .InitDatos.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure InitDatos;
Var
   Contador : Byte;

Begin
   New (Items);
   New (ColorM);

   For Contador := 1 To MaximoI Do
      Items^[Contador] := '';

   ColorM^.Cuadro.L := 7;
   ColorM^.Cuadro.F := 0;
   ColorM^.Item.L   := 7;
   ColorM^.Item.F   := 0;
   ColorM^.ItemA.L  := 0;
   ColorM^.ItemA.F  := 7;
   ColorM^.Letra.L  := 15;
   ColorM^.Letra.F  := 0;
   ColorM^.LetraA.L := 15;
   ColorM^.LetraA.F := 7;
   ColorM^.Titulo.L := 0;
   ColorM^.Titulo.F := 7;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│▒▒▒▌                      Inicializacion                            ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
Begin
   InitDatos;
End.