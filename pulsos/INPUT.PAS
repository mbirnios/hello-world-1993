{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░ Unit      : Input                                                 ░▓▓▓}
{▓▓▓░ Autor     : Mariano Nicolas Birnios                               ░▓▓▓}
{▓▓▓░ Contenido : Procedimiento para la entrada de datos.               ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░                   Explicacion de los Procedimientos               ░▓▓▓}
{▓▓▓░───────────────────────────────────────────────────────────────────░▓▓▓}
{▓▓▓░ IntroChar  : Ingresa un caracter sin esperar el ENTER.            ░▓▓▓}
{▓▓▓░ Intro      : Ingresa una cadena de caracteres con maximo.         ░▓▓▓}
{▓▓▓░ IntroLargo : Ingresa una cadena de caracteres que puede pasar.    ░▓▓▓}
{▓▓▓░ IntroCTipo : Ingresa una cadena con un formato. (Ver abajo).      ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ IntroChar  (Linea, Columna, Formato, Salida)     : Byte           ░▓▓▓}
{▓▓▓░ IntroCTipo (Linea, Columna, Formato, Salida)     : Byte           ░▓▓▓}
{▓▓▓░ Intro      (Max, Linea, Columna, Formato, Salida): Byte           ░▓▓▓}
{▓▓▓░ IntroLargo (Max, Linea, Columna, Formato, Salida): Byte           ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Significado de Formato:                                           ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ +/- Mayusculas ?                 ┐                                ░▓▓▓}
{▓▓▓░ +/- Minusculas ?                 │                                ░▓▓▓}
{▓▓▓░ +/- Numeros ?                    ├ o   Arroba + Caracteres        ░▓▓▓}
{▓▓▓░ +/- Otros ?                      │                                ░▓▓▓}
{▓▓▓░ +/- Espacios ?                   │ Ej : @SNsn                     ░▓▓▓}
{▓▓▓░ +/- Salir con la cadena vacia ?  ┘                                ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ o tambien en IntroCTipo:                                          ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ # Para un numero          Ej:   ###-#### Telefono                 ░▓▓▓}
{▓▓▓░ @ Para una letra                @@@@@@@@ Letras                   ░▓▓▓}
{▓▓▓░ $ Letra o Numero                $$$$$$$$ Cualquiera de los 2      ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Unit Input;

Interface

Uses Crt, Teclado, Pantalla, Cursor;

Function IntroChar  (Linea, Columna : Byte; Formato : String; Var Salida : Char) : Byte;
Function IntroCTipo (Linea, Columna : Byte; Formato : String; Var Salida : String) : Byte;
Function Intro      (Max, Linea, Columna : Byte; Formato : String; Var Salida : String) : Byte;
Function IntroLargo (Max, Linea, Columna : Byte; Formato : String; Var Salida : String) : Byte;

Implementation

Const Mays   = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
Const Mins   = 'abcdefghijklmnopqrstuvwxyz';
Const Nums   = '0123456789';
Const Esp    = ' ';
Const Otros  = '~!@#$%^&*()_+-=`/*-\|?":{}[]<>.,;';

Const Puntos = '................................................................................';
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .IntroChar.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function IntroChar (Linea, Columna : Byte; Formato : String; Var Salida : Char) : Byte;
Var
	Minusculas : Boolean;
   Sale       : Boolean;
   Let        : String;
   Letra      : Byte;
   Fondo      : Byte;

Begin
   Letra      := ColorLetras (TextAttr);
   Fondo      := ColorFondo  (TextAttr);
   Minusculas := FALSE;

   SalvarCursor;
   CursorOn;
   IntroChar := 0;
   Salida    := #0;

   Color (Letra, Fondo);

   IF Formato[1] = '@' THEN
      Let := Copy (Formato, 2, Length (Formato))
   else
      Begin
	      IF Formato[1] = '+' THEN Let := Let + Mays;
  	      IF Formato[2] = '+' THEN Let := Let + Mins;
  	      IF Formato[3] = '+' THEN Let := Let + Nums;
  	      IF Formato[4] = '+' THEN Let := Let + Otros;
  	      IF Formato[5] = '+' THEN Let := Let + ' ';
		   IF Formato[6] = '+' THEN Sale := TRUE else Sale := FALSE;
      End;

   IF (Pos ('a', Formato) = 0) and (Pos ('A', Formato) <> 0) Then
		Begin
		   Formato := Formato + 'abcdefghijklmnopqrstuvwxyz';
   		Minusculas := TRUE;
      End;

   Repeat
      RowCol (Linea, Columna + 1, ' ' + Salida + ' ');
      GotoXY (Columna + 2, Linea);

      Especial := LeeTecla (Tec);

      IF Especial THEN
	      Case Tec Of
   	      #80: Begin; IntroChar := 80; RecuperarCursor; Exit; End;
      	   #72: Begin; IntroChar := 72; RecuperarCursor; Exit; End;
	      End
      else
	      Case Tec Of
   	      #13: IF ((Salida = #0) and (Sale)) or (Salida <> #0) THen
						  Begin
							  RecuperarCursor;
   						  Exit;
                    End;
	         #27: Begin; IntroChar := 27; RecuperarCursor; Exit; End;
	         #09: Begin; IntroChar := 9;  RecuperarCursor; Exit; End;
	         else Begin;
                    IF Minusculas Then Tec := UpCase (Tec);
				        IF Pos (Tec, Let) <> 0 Then
						     Begin
							     Salida := Tec;
                          RowCol (Linea, Columna + 1, ' ' + Salida + ' ');
                          GotoXY (Columna + 2, Linea);
                          RecuperarCursor;
                          Exit;
                       End;
                 End;
	      End;
   Until FALSE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Intro.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Intro (Max, Linea, Columna : Byte; Formato : String; Var Salida : String) : Byte;
Var
   Let        : String;
   Minusculas : Boolean;
   Vacia      : Boolean;        { Se recibe cadena vacia ?? }
   Sale       : Boolean;
   Letra      : Byte;
   Fondo      : Byte;
   ColorNVL   : Byte;
   ColorNVF   : Byte;

Begin
   Letra      := ColorLetras (TextAttr);
   Fondo      := ColorFondo  (TextAttr);
   Minusculas := FALSE;
   Intro      := 0;
   ColorNVL   := ColorInverso (Letra);
   ColorNVF   := ColorInverso (Fondo);
   Vacia      := TRUE;

   IF Length (Salida) <> 0 THEN Vacia := FALSE;
   SalvarCursor;
   CursorOn;

   Let := '';

   IF Formato[1] = '@' THEN
      Let := Copy (Formato, 2, Length (Formato))
   else
      Begin
	      IF Formato[1] = '+' THEN Let := Let + Mays;
  	      IF Formato[2] = '+' THEN Let := Let + Mins;
  	      IF Formato[3] = '+' THEN Let := Let + Nums;
  	      IF Formato[4] = '+' THEN Let := Let + Otros;
  	      IF Formato[5] = '+' THEN Let := Let + ' ';
		   IF Formato[6] = '+' THEN Sale := TRUE else Sale := FALSE;
      End;

   IF (Pos ('a', Let) = 0) and (Pos ('A', Let) <> 0) Then
		Begin
		   Let := Let + 'abcdefghijklmnopqrstuvwxyz';
   		Minusculas := TRUE;
      End;

   Color  (Letra, Fondo);
	RowCol (Linea, Columna, '[' + Copy (Puntos, 1, Max) + ']');

   Repeat
      IF not Vacia THEN Color (ColorNVL, ColorNVF) else Color (Letra, Fondo);
      RowCol (Linea, Columna + 1, Salida);

      Color (Letra, Fondo);

		IF Length (Salida) <> Max THEN
			Write('.')
		else
		   Begin
			   Color (Letra, Fondo);
				Write (']');
			End;

      GotoXY (WhereX - 1, WhereY);

      Especial := LeeTecla (Tec);

      IF Especial THEN
	      Case Tec Of
   	      #80: Begin; Intro := 80; RecuperarCursor; Exit; End;
      	   #72: Begin; Intro := 72; RecuperarCursor; Exit; End;
         	#75, #77:   Vacia := TRUE;
	      End
      else
	      Case Tec Of
   	      #13: IF ((Salida = '') AND (Sale = TRUE)) OR (Salida <> '') THEN Begin; RecuperarCursor; Exit; End;
	         #27: Begin; Intro := 27; RecuperarCursor; Exit; End;
	         #09: IF ((Salida = '') AND (Sale = TRUE)) OR (Salida <> '') THEN Begin; Intro := 9; RecuperarCursor; Exit; End;
	         #08: IF Length (Salida) <> 0 THEN Begin; Salida := Copy (Salida, 1, Length (Salida) - 1); Vacia := TRUE; End;
	         else
				     IF (Pos (Tec, Let) <> 0) THEN
			   	     Begin
                       IF Minusculas Then Tec := UpCase (Tec);
	   			 	     IF (Vacia = TRUE) THEN
							     Begin
								     IF Length (Salida) <= Max - 1 Then Salida := Salida + Tec
                          End
	                    else
	                       Begin
			   	   		     Salida := '';
                             Color (Letra, Fondo); RowCol (Linea, Columna, '[' + Copy (Puntos,1, Max - Length (Salida)) + ']');
	                          IF Max <> 1 Then Vacia := TRUE;
	                          Salida := Salida + Tec;
	                       End;
	                 End;
	      End;
   Until Let = '';

 	RecuperarCursor;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .IntroLargo.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function IntroLargo (Max, Linea, Columna : Byte; Formato : String; Var Salida : String) : Byte;
Var
   Minusculas : Boolean;
   Let        : String;
   Vacia      : Boolean;        { Se recibe cadena vacia ?? }
   Sale       : Boolean;
   Letra      : Byte;
   Fondo      : Byte;
   ColorNVL   : Byte;
   ColorNVF   : Byte;

Begin
   Letra      := ColorLetras (TextAttr);
   Fondo      := ColorFondo  (TextAttr);
   Minusculas := FALSE;
   IntroLargo := 0;
   ColorNVL   := ColorInverso (Letra);
   ColorNVF   := ColorInverso (Fondo);
   Vacia      := TRUE;

   IF Length (Salida) <> 0 THEN Vacia := FALSE;
   SalvarCursor;
   CursorOn;

   Let := '';

   IF Formato[1] = '@' THEN
      Let := Copy (Formato, 2, Length (Formato))
   else
      Begin
	      IF Formato[1] = '+' THEN Let := Let + Mays;
  	      IF Formato[2] = '+' THEN Let := Let + Mins;
  	      IF Formato[3] = '+' THEN Let := Let + Nums;
  	      IF Formato[4] = '+' THEN Let := Let + Otros;
  	      IF Formato[5] = '+' THEN Let := Let + Esp;
		   IF Formato[6] = '+' THEN Sale := TRUE else Sale := FALSE;
      End;

   IF (Pos ('a', Let) = 0) and (Pos ('A', Let) <> 0) Then
		Begin
		   Let := Let + Mins;
   		Minusculas := TRUE;
      End;

   Color (Letra, Fondo);
	RowCol (Linea, Columna, '[' + Copy (Puntos, 1, Max) + ']');

   Repeat
      IF not Vacia THEN Color  (ColorNVL, ColorNVF) else Color (Letra, Fondo);

      RowCol (Linea, Columna + 1, Copy (Salida, Length (Salida) - Max, Max));

      Color (Letra, Fondo);

		IF Length (Salida) < Max THEN
			Write('.')
		else
		   Begin
			   Color (Letra, Fondo);
				Write (']');
			End;

      GotoXY (WhereX - 1, WhereY);

      Especial := LeeTecla (Tec);

      IF Especial THEN
	      Case Tec Of
   	      #80: Begin; IntroLargo := 80; RecuperarCursor; Exit; End;
      	   #72: Begin; IntroLargo := 72; RecuperarCursor; Exit; End;
         	#75, #77:   Vacia := TRUE;
	      End
      else
	      Case Tec Of
   	      #13: IF ((Salida = '') AND (Sale = TRUE)) OR (Salida <> '') THEN Begin; RecuperarCursor; Exit; End;
	         #27: Begin; IntroLargo := 27; RecuperarCursor; Exit; End;
	         #09: IF ((Salida = '') AND (Sale = TRUE)) OR (Salida <> '') THEN Begin; IntroLargo := 9; RecuperarCursor; Exit; End;
	         #08: IF Length (Salida) <> 0 THEN Begin; Salida := Copy (Salida, 1, Length (Salida) - 1); Vacia := TRUE; End;
	         else
				     IF (Pos (Tec, Let) <> 0) THEN
			   	     Begin
                       IF Minusculas Then Tec := UpCase (Tec);
	   			 	     IF (Vacia = TRUE) THEN
							     IF Length (Salida) < 255 Then Salida := Salida + Tec
	                    else
	                       Begin
			   	   		     Salida := '';
                             Color (Letra, Fondo); RowCol (Linea, Columna, '[' + Copy (Puntos,1, Max - Length (Salida)) + ']');
	                          IF Max <> 1 Then Vacia := TRUE;
	                          Salida := Salida + Tec;
	                       End;
	                 End;
	      End;
   Until Let = '';

 	RecuperarCursor;
End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                     .AumentarPosicion.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure AumentarPosicion (CadenaAux : String; Var Posicion : Byte);
Var
   Contador : Byte;
Begin
   Repeat
      Inc (Posicion);
      IF CadenaAux [Posicion] = ' ' Then Exit;
   Until FALSE;
End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .RestarPosicion.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure RestarPosicion (CadenaAux : String; Var Posicion : Byte);
Var
   Contador : Byte;
Begin
   Repeat
      Dec (Posicion);
      IF CadenaAux [Posicion] = ' ' Then Exit;
   Until FALSE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .IntroCTipo.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function IntroCTipo (Linea, Columna : Byte; Formato : String; Var Salida : String) : Byte;
Var
   Let        : String;
   Vacia      : Boolean;        { Se recibe cadena vacia ?? }
   Letra      : Byte;
   Fondo      : Byte;
   ColorNVL   : Byte;
   ColorNVF   : Byte;
   Contador   : Byte;
   CadenaAux  : String;
   Posicion   : Byte;

Begin
   Letra      := ColorLetras (TextAttr);
   Fondo      := ColorFondo  (TextAttr);
   IntroCTipo := 0;
   ColorNVL   := ColorInverso (Letra);
   ColorNVF   := ColorInverso (Fondo);
   Vacia      := TRUE;
   CadenaAux  := '';

   IF Salida <> '' Then
	   Begin
		   Vacia := FALSE;
         Posicion := Length (Salida) + 1;
      End
   else
      Posicion     := 1;

   Salida[0]    := Formato [0];
   CadenaAux[0] := Formato [0];

   For Contador := 1 to Length (Formato) Do
      IF Pos (Formato [Contador], '#$@') <> 0 Then
         Begin
  		      IF Vacia Then Salida [Contador] := ' ';
            CadenaAux [Contador] := ' ';
         End
      else
         Begin
      	   IF Vacia Then Salida [Contador] := Formato [Contador];
            CadenaAux [Contador] := Formato [Contador];
         End;

   SalvarCursor;
   CursorOn;

   Repeat
      Let := '';
      IF not Vacia Then Color (ColorNVL, ColorNVF) else Color (Letra, Fondo);
      RowCol (Linea, Columna, Salida);

      GotoXY (Columna + Posicion - 1, Linea);

      Especial := LeeTecla (Tec);

      IF Especial THEN
	      Case Tec Of
   	      #80: Begin; IntroCTipo := 80; RecuperarCursor; Exit; End;
      	   #72: Begin; IntroCTipo := 72; RecuperarCursor; Exit; End;
         	#75, #77:   Vacia := TRUE;
	      End
      else
	      Case Tec Of
   	      #13: Begin; RecuperarCursor; Exit; End;
	         #27: Begin; IntroCTipo := 27; RecuperarCursor; Exit; End;
	         #09: Begin; IntroCTipo := 9;  RecuperarCursor; Exit; End;
	         #08: IF Length (Salida) <> 0 THEN
				        Begin;
                       IF Posicion <> 1 Then
							     RestarPosicion (CadenaAux, Posicion);
						     Salida [Posicion] := CadenaAux [Posicion];
							  Vacia := TRUE;
						  End;
	         else
				   Begin
                 IF Formato [Posicion] = '#' Then Let := Nums;
                 IF Formato [Posicion] = '@' Then Let := Mays + Mins;
                 IF Formato [Posicion] = '$' Then Let := Nums + Mays + Mins;

					  IF (Pos (Tec, Let) <> 0) THEN
   			 	     IF (Vacia = TRUE) THEN
  						     Begin
   							  IF Posicion <= Length (Salida) Then
	   						     Begin
		   						     Salida [Posicion] := Tec;
                                IF Posicion = Length (Salida) Then
                                   Posicion := Length (Salida) + 1
                                else
                                   AumentarPosicion (CadenaAux, Posicion);
                          End
                       End
                    else
                       Begin
		   	   		     Salida := '';
                          Color (Letra, Fondo);
                          Salida[1] := Tec;
                          AumentarPosicion (CadenaAux, Posicion);
                       End;
               End;
	      End;
   Until FALSE;

 	RecuperarCursor;
End;
End.