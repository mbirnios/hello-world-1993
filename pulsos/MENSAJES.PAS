{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░ Unit      : Mensajes                                              ░▓▓▓}
{▓▓▓░ Autor     : Mariano Nicolas Birnios                               ░▓▓▓}
{▓▓▓░ Contenido : Pone un lindo mensaje en la pantalla                  ░▓▓▓}
{▓▓▓░ Necesita  : Pantalla, PantBloq, Cuadros, MMenu, Beeps, Teclado;   ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░                   Explicacion de los Procedimientos               ░▓▓▓}
{▓▓▓░───────────────────────────────────────────────────────────────────░▓▓▓}
{▓▓▓░ Mensaje     : Imprime un mensaje (Ver mas abajo).                 ░▓▓▓}
{▓▓▓░ MensajePreg : Imprime un mensaje y hace una pregunta (Ver abajo)  ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ El parametro Linea es optativo. Si ingresa uno, el mensaje queda_ ░▓▓▓}
{▓▓▓░ ra centrado a partir de esa Linea. Si se ingresa Linea = 0, se    ░▓▓▓}
{▓▓▓░ centrara a partir del renglon 12 (La ½ de la pantalla).           ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ El mensaje se centra en vertical y horizontal.                    ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ El parametro Texto es opcional. Si se usa, el procedimiento usara ░▓▓▓}
{▓▓▓░ a este solo. Si no se usa, se usaran los valores de la var T.     ░▓▓▓}
{▓▓▓░ La variable T es un puntero que apunta a un Vector de Strings.    ░▓▓▓}
{▓▓▓░ La maxima posicion de T^ esta definida en la Constante MaximoTex_ ░▓▓▓}
{▓▓▓░ tos.                                                              ░▓▓▓}
{▓▓▓░ Se debe usar este ultimo metodo si el mensaje tiene mas de una    ░▓▓▓}
{▓▓▓░ linea. Ahi van 2 ejemplos:                                        ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Mensaje (0, ' Hola terricolas ! ', Normal);                       ░▓▓▓}
{▓▓▓░ -------------------------------------------                       ░▓▓▓}
{▓▓▓░ T^[1] := ' Primer renglon del mensaje ';                          ░▓▓▓}
{▓▓▓░ T^[2] := ' Segundo renglon del mensaje ! ';                       ░▓▓▓}
{▓▓▓░ T^[3] := ' Ultimo renglon del mensaje ???? ';                     ░▓▓▓}
{▓▓▓░ Mensaje (0, '', Normal);                                          ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Aunque haya una linea mas larga que otra, el procedimiento cen_   ░▓▓▓}
{▓▓▓░ trara todo bien.                                                  ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Tipos de mensajes:                                                ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Como se ve, para los mensajes anteriores se uso el tipo normal.   ░▓▓▓}
{▓▓▓░ Existen 3 Tipos:                                                  ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Normal   : Pone el mensaje en pantalla, emite un sonido, y hace   ░▓▓▓}
{▓▓▓░            una pausa.                                             ░▓▓▓}
{▓▓▓░ SinPausa : Pone el mensaje en pantalla sin sonido ni pausa.       ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ La variable M es un puntero que apunta el tipo T_Mensaje:         ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Titulo  : String;     --- Titulo del mensaje                      ░▓▓▓}
{▓▓▓░ CTitulo : T_Color;    --- Color del titulo                        ░▓▓▓}
{▓▓▓░ CCuadro : T_Color;    --- Color de recuadro                       ░▓▓▓}
{▓▓▓░ CTexto  : T_Color;    --- Color del texto                         ░▓▓▓}
{▓▓▓░ CItems  : T_Color;    --- Color de los items en modo Pregunta     ░▓▓▓}
{▓▓▓░ Dev     : Byte;       --- Devolucion del MiniMenu de modo Pregunta░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ T_Color es un tipo que tiene los campos L y F para color de Letra ░▓▓▓}
{▓▓▓░ y Fondo respectivamente. Ejs:                                     ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Mensaje (0, ' Hola mundo !', Normal);                             ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ T^[1] := ' Primer renglon del mensaje ';                          ░▓▓▓}
{▓▓▓░ T^[2] := ' Segundo renglon del mensaje ! ';                       ░▓▓▓}
{▓▓▓░ T^[3] := ' Ultimo renglon del mensaje ???? ';                     ░▓▓▓}
{▓▓▓░ Mensaje (0, '', SinPausa);                                        ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ MensjePreg (0, 'Borrar el archivo ? ', ' SI ', ' NO ', '', '');   ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Unit Mensajes;

Interface

Uses Crt, Pantalla, PantBloq, Cuadros, MMenu, Beeps, Teclado;

Const MaximoTextos = 10;
Const Normal   = 1;
Const SinPausa = 2;
Const Pregunta = 3;
Const Separacion = 2;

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
End;

Type T_Cadena = Array [1..MaximoTextos] Of String [80];
Type T_Texto  = Array [1..MaximoTextos] Of String [80];

Var
   M : ^T_Mensaje;
   T : ^T_Texto;
   C : ^T_Cadena;

Procedure Mensaje     (Linea : Byte; Texto : String; Modo : Byte);
Procedure MensajePreg (Linea : Byte; Texto, o1, o2, o3, o4 : String);

{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌─────────────────────────────────────────────────────────────────────┐▓▓}
{▓▓▓░                          IMPLEMENTATION                             ░▓▓}
{▓▓▓└─────────────────────────────────────────────────────────────────────┘▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Implementation
Var
   VSeg   : Word;
   Brillo : Boolean;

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
	Contador  : Byte;
	Largo     : Byte;               { Largo de un texto   }
   Arriba    : Byte;               {                     }
   Abajo     : Byte;               {   Coordenadas       }
   Izquierda : Byte;               {                     }
	Derecha   : Byte;               {                     }
   MaximoT   : Byte;               { Maximo de textos    }
   MaximoC   : Byte;               { Maximo de cadenas   }
   PantallaM : T_Pantalla;

Begin
   IF Linea = 0 Then Linea := 12;
   Largo   := Length (Texto);

   IF Texto <> '' Then T^[1] := Texto;
	MaximoT := Maximo_LargoT (T^, Largo);

   IF Length (M^.Titulo) > Largo Then Largo := Length (M^.Titulo);

   Largo     := Largo + 4;
   Arriba    := Linea - (MaximoT div 2) - 1;
   Abajo     := Arriba + 1 + MaximoT + 1;
   Izquierda := 40 - (Largo div 2);
   Derecha   := Izquierda + Largo - 1;

   IF Modo = Pregunta Then
	   Begin
		   Abajo := Abajo + 2;
         IF MM^.Sombra = TRUE Then Inc (Abajo);
      End;

   Lee (Arriba, Izquierda, Abajo, Derecha, PantallaM);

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
   RowCol (Arriba, 40 - (Length (M^.Titulo) div 2), M^.Titulo);

   IF Modo = Pregunta Then
      Begin
		   M^.Dev := MiniMenu (Arriba + MaximoT + 3, 0, C^[1], C^[2], C^[3], C^[4]);
      	Escribe (Arriba, Izquierda, Abajo, Derecha, PantallaM);
      End;

   IF Modo = Normal Then
	   Begin
         Beep (1);
         Pause;
      	Escribe (Arriba, Izquierda, Abajo, Derecha, PantallaM);
      End;

   For Contador := 1 TO MaximoTextos Do
      Begin
		   T^[Contador] := '';
         C^[Contador] := '';
      End;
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
{│▒▒▒▌                         Inicializacion                         ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
Var
   Contador : Byte;
Begin
	IF Mem [$40 : $49] = 7 Then
	   VSeg := $B000          { Monitor Monocromatico }
	else
	   VSeg := $B800;         { Monitor Color }

   New (M);
   New (T);
   New (C);

   For Contador := 1 TO MaximoTextos Do
      Begin
		   T^[Contador] := '';
         C^[Contador] := '';
      End;

   M^.Titulo    := ' Mensaje ';
   M^.CTitulo.L := 0;
   M^.CTitulo.F := 7;
   M^.CCuadro.L := 7;
   M^.CCuadro.F := 0;
   M^.CTexto.L  := 7;
   M^.CTexto.F  := 0;
   M^.CItems.L  := 0;
   M^.CItems.F  := 0;
   M^.Dev       := 0;
End.
