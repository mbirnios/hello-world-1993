{ INTRO-PAS ▒=▒=▒=▒=▒=▒=▒=▒=▒=▒=▒ Por Mariano Nicolás Birnios }

{ Parametros }
{ Texto    : Texto a imprimir }
{ Comandos : En String 'LargoLetra1Fondo1Letra2Fondo2RowCol' }
{ IntroCar :

   { +/- 1 -- Mayusculas }
   { +/- 2 -- Minusculas }
   { +/- 3 -- Numero 0/9 }
   { +/- 4 -- Cars. Especiales }
   { +/- 5 -- Barra Respaciadora }
   { +/- 6 -- Salir con la cadena vacia }

   { Solo los cars. que el usuario ingresa, con una arroba @ adelante }
   { ej: @SNsn }

{ Salida : La cadena devuelta }
{ Dev    : La tecla que se toco para salir }

{ ESCAPE = 27; TAB = 9; UP = 72; DN = 80; }
Unit IntroPas;
{$O+}

Interface

Uses Crt, Procedim, Teclado;

{ Declaracion de Variables }

CONST
   SI = -1;
   NO =  0;

Procedure Intro     (Texto, Comandos, IntroCar : String; Var Salida : String; Var Dev : ShortInt);
Procedure IntroPath (Texto, Comandos, IntroCar : String; Var Salida : String; Var Dev : ShortInt);

Implementation
Var
   Contador : Byte;
   Cont     : Byte;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Intro.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Intro (Texto, Comandos, IntroCar : String; Var Salida : String; Var Dev : ShortInt);
Var
   Especial : Boolean;
   Car : Char;
   Len, Letra, Fon, ILet, IFon, Row, Col : Integer;
   Let : String;
   IntroLet : ShortInt;
   Num, May, Min, Esp, BEs, Otros, Sal : ShortInt;
   Bor    : ShortInt;
   BorCol : Byte;

Const
   ESCAPE = 27; TAB = 9; UP = 72; DN = 80;

Begin
   Dev := 0;
   Bor := NO;
   IF Length(Salida) <> 0 THEN Bor := SI;
   Cursor(SI);
   Let := '';
   Val( Copy(Comandos,  1, 2), Len,     Len);    { Largo de Cadena }
   Val( Copy(Comandos,  3, 2), Letra, Letra);    { Color del texto }
   Val( Copy(Comandos,  5, 2), Fon,     Fon);    { Fondo del texto }
   Val( Copy(Comandos,  7, 2), ILet,   ILet);    { Color del intro }
   Val( Copy(Comandos,  9, 2), IFon,   IFon);    { Fondo del intro }
   Val( Copy(Comandos, 11, 2), Row,     Row);    { Renglon de todo }
   Val( Copy(Comandos, 13, 2), Col,     Col);    { Columna de todo }
   IF Copy(IntroCar, 1, 1) = '@' THEN
      Otros := SI
   ELSE
      Begin
      IF Copy(IntroCar, 1, 1) = '+' THEN May := SI ELSE May := NO;
      IF Copy(IntroCar, 2, 1) = '+' THEN Min := SI ELSE Min := NO;
      IF Copy(IntroCar, 3, 1) = '+' THEN Num := SI ELSE Num := NO;
      IF Copy(IntroCar, 4, 1) = '+' THEN Esp := SI ELSE Esp := NO;
      IF Copy(IntroCar, 5, 1) = '+' THEN BEs := SI ELSE BEs := NO;
      IF Copy(IntroCar, 6, 1) = '-' THEN Sal := NO ELSE Sal := SI;
      End;

   IF Otros = SI THEN
      Let := Copy (IntroCar, 2, Length(IntroCar))
   ELSE
      Begin
      IF May = SI THEN Let := Let + 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
      IF Min = SI THEN Let := Let + 'abcdefghijklmnopqrstuvwxyz';
      IF Num = SI THEN Let := Let + '0123456789';
      IF Esp = SI THEN Let := Let + '~!@#$%^&*()_+-=`/*-\|?":{}[]<>.,;';
      IF BEs = SI THEN Let := Let + ' ';
      End;

   BorCol := ILet + 8;
   IF BorCol = 15 Then BorCol := 7;
   RowCol (Row, Col, Letra, Fon, Texto);
   Cont := 0; Color (7, 0);
	Repeat; Inc(Cont); Write  ('▒'); Until Cont = Len;

   Repeat
      IF Bor = SI THEN
         RowCol (Row, Col + Length(Texto), BorCol, IFon, Salida)
      ELSE
         RowCol (Row, Col + Length(Texto), ILet, IFon, Salida);

      Color(7, 0); IF Length(Salida) <> Len THEN Write('▒') ELSE Begin; Color (Letra, Fon); Write(' '); End;
      GotoXY (WhereX - 1, WhereY);

      Especial := DevTecla(Car);

      IF Especial THEN
      Case Car Of
         #80: Begin; Dev := DN; Cursor(NO); Exit; End;
         #72: Begin; Dev := UP; Cursor(NO); Exit; End;
         #75, #77: Bor := NO;
      End
      ELSE
      Case Car Of
         #13: Begin;
                 IF ((Salida = '') AND (Sal = SI)) OR (Salida <> '') THEN
                    Begin
			        	     Cursor(NO);
		        	    	  Exit;
                    End;
			     End;
         #27: Begin;
	              Dev := ESCAPE;
	        	     Cursor(NO);
        	    	  Exit;
              End;
         #09: Begin;
                 IF ((Salida = '') AND (Sal = SI)) OR (Salida <> '') THEN
                    Begin
			              Dev := TAB;
			        	     Cursor(NO);
		        	    	  Exit;
                    End;
              End;
         #08: IF Length(Salida) <> 0 THEN Begin; Salida := Left(Salida, Length(Salida) - 1); Bor := NO; End;
         ELSE
			     IF (Pos(Car, Let) <> 0) THEN
		   	     Begin
   			   	  IF (Bor = NO) THEN
	   			        Begin
							     IF Length(Salida) <= Len - 1 Then Salida := Salida + Car;
                       End
                    ELSE
                       Begin
		   	   		     Salida := '';
                          RowCol (Row, Col, Letra, Fon, Texto);
                          Cont := 0; Color (7, 0);
                          Repeat; Inc(Cont); Write  ('▒'); Until Cont = Len;
                          IF Len <> 1 Then Bor := NO;
                          Salida := Salida + Car;
                       End;
                 End;
      End;
   Until Let = '';
 	Cursor (NO);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .IntroPath.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure IntroPath (Texto, Comandos, IntroCar : String; Var Salida : String; Var Dev : ShortInt);
Var
   Especial : Boolean;
   Car : Char;
   Len, Letra, Fon, ILet, IFon, Row, Col : Integer;
   Let : String;
   IntroLet : ShortInt;
   Num, May, Min, Esp, BEs, Otros, Sal : ShortInt;
   Bor : ShortInt;
   LenToPrint : Byte;
   CadToPrint : String;
   BorCol     : Byte;

Const
   ESCAPE = 27; TAB = 9; UP = 72; DN = 80;

Begin
   Dev := 0;
   Bor := NO;
   IF Length(Salida) <> 0 THEN Bor := SI;
   Cursor(SI);
   Let := '';
   Val( Copy(Comandos,  1, 2), Len,     Len);    { Largo del texto }
   Val( Copy(Comandos,  3, 2), Letra, Letra);    { Color del texto }
   Val( Copy(Comandos,  5, 2), Fon,     Fon);    { Fondo del texto }
   Val( Copy(Comandos,  7, 2), ILet,   ILet);    { Color del intro }
   Val( Copy(Comandos,  9, 2), IFon,   IFon);    { Fondo del intro }
   Val( Copy(Comandos, 11, 2), Row,     Row);    { Renglon de todo }
   Val( Copy(Comandos, 13, 2), Col,     Col);    { Columna de todo }
   IF Copy(IntroCar, 1, 1) = '@' THEN
      Otros := SI
   ELSE
      Begin
      IF Copy(IntroCar, 1, 1) = '+' THEN May := SI ELSE May := NO;
      IF Copy(IntroCar, 2, 1) = '+' THEN Min := SI ELSE Min := NO;
      IF Copy(IntroCar, 3, 1) = '+' THEN Num := SI ELSE Num := NO;
      IF Copy(IntroCar, 4, 1) = '+' THEN Esp := SI ELSE Esp := NO;
      IF Copy(IntroCar, 5, 1) = '+' THEN BEs := SI ELSE BEs := NO;
      IF Copy(IntroCar, 6, 1) = '-' THEN Sal := NO ELSE Sal := SI;
      End;

   IF Otros = SI THEN
      Let := Copy (IntroCar, 2, Length(IntroCar))
   ELSE
      Begin
      IF May = SI THEN Let := Let + 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
      IF Min = SI THEN Let := Let + 'abcdefghijklmnopqrstuvwxyz';
      IF Num = SI THEN Let := Let + '0123456789';
      IF Esp = SI THEN Let := Let + '~!@#$%^&*()_+-=`/*-\|?":{}[]<>.,;';
      IF BEs = SI THEN Let := Let + ' ';
      End;

   BorCol := ILet + 8;
   IF BorCol = 15 Then BorCol := 7;
   RowCol (Row, Col, Letra, Fon, Texto);
   Cont := 0; Color (7, 0);
	Repeat; Inc(Cont); Write  ('▒'); Until Cont = Len;

   Repeat
      IF Length(Salida) - Len >= 0 THEN
		   LenToPrint := Len
		ELSE
		   LenToPrint := Length(Salida);

      CadToPrint := Rigth(Salida, LenToPrint);

      IF Bor = SI THEN
         RowCol (Row, Col + Length(Texto), BorCol, IFon, CadToPrint)
      ELSE
         RowCol (Row, Col + Length(Texto), ILet, IFon, CadToPrint);

      Color(7, 0); IF Length(Salida) < Len THEN Write('▒') ELSE Begin; Color (Letra, Fon); Write(' '); End;
      GotoXY (WhereX - 1, WhereY);

      Especial := DevTecla (Car);

      IF Especial THEN
      Case Car Of
         #80: Begin; Dev := DN; Cursor(NO); Exit; End;
         #72: Begin; Dev := UP; Cursor(NO); Exit; End;
         #75, #77:   Bor := NO;
      End
      ELSE
      Case Car Of
         #13: Begin;
                 IF ((Salida = '') AND (Sal = SI)) OR (Salida <> '') THEN
                    Begin
			        	     Cursor(NO);
		        	    	  Exit;
                    End;
			     End;
         #27: Begin;
	              Dev := ESCAPE;
	        	     Cursor(NO);
        	    	  Exit;
              End;
         #09: Begin;
                 IF ((Salida = '') AND (Sal = SI)) OR (Salida <> '') THEN
                    Begin
			              Dev := TAB;
			        	     Cursor(NO);
		        	    	  Exit;
                    End;
              End;
         #08: IF Length(Salida) <> 0 THEN Begin; Salida := Left(Salida, Length(Salida) - 1); Bor := NO; End;
         ELSE
			     IF (Pos(Car, Let) <> 0) THEN
		   	     Begin
   			   	  IF Bor = NO THEN
	   			        Salida := Salida + Car
                    ELSE
                       Begin
		   	   		     Salida := '';
                          RowCol (Row, Col, Letra, Fon, Texto);
                          Cont := 0; Color (7, 0);
                          Repeat; Inc(Cont); Write  ('▒'); Until Cont = Len;
                          Bor := NO;
                          Salida := Salida + Car;
                       End;
                 End;
      End;
   Until Let = '';
	Cursor (NO);
End;
End.
