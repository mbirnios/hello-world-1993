{$L MAT.OBJ}

Program Ef_Calc;

Uses Crt, Procedim, Teclado;

Const
   Row1 = 5; Row2 = 23; Col1 = 42; Col2 = 78;
   Decimales = 10;
   MaxDig = Col2 - Col1 - 4;
   MaxIntDig = 9;

Var
   N      : Array [1..2] Of Extended;
   Num    : Array [1..2] Of String;
   Oper   : String;
   NAct   : Byte;
   IntDig : Byte;
   DecDig : Byte;
   Igual  : Boolean;
   FNum   : LongInt;

FUNCTION HexStr(n: WORD; count: BYTE): STRING; EXTERNAL;
FUNCTION OctStr(n: WORD; count: BYTE): STRING; EXTERNAL;
FUNCTION BinStr(n: WORD; count: BYTE): STRING; EXTERNAL;

Procedure Boton (Bot : String; Modo : Boolean);
Var
   c1, c2, c3 : Byte;
Begin
   c3 := 0;
   IF Modo = TRUE Then
	   Begin; c1 := 7; c2 := 15; end
	else
	   Begin; c1 := 15; c2 := 7; end;

   IF Bot = '0' Then
	   Begin
         RowCol (Row2 - 3, Col1 + 1, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 2, Col1 + 1, c1, c3, '│'); Color (c2, c3); Write('  0  │');
         RowCol (Row2 - 1, Col1 + 1, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;

   IF Bot = '1' Then
	   Begin
         RowCol (Row2 - 6, Col1 + 1, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 5, Col1 + 1, c1, c3, '│'); Color (c2, c3); Write('  1  │');
         RowCol (Row2 - 4, Col1 + 1, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;
   IF Bot = '4' Then
	   Begin
         RowCol (Row2 - 9, Col1 + 1, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 8, Col1 + 1, c1, c3, '│'); Color (c2, c3); Write('  4  │');
         RowCol (Row2 - 7, Col1 + 1, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;
   IF Bot = '7' Then
	   Begin
         RowCol (Row2 - 12, Col1 + 1, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 11, Col1 + 1, c1, c3, '│'); Color (c2, c3); Write('  7  │');
         RowCol (Row2 - 10, Col1 + 1, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;

   IF Bot = '.' Then
	   Begin
         RowCol (Row2 - 3, Col1 + 8, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 2, Col1 + 8, c1, c3, '│'); Color (c2, c3); Write('  ∙  │');
         RowCol (Row2 - 1, Col1 + 8, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;
   IF Bot = '2' Then
	   Begin
         RowCol (Row2 - 6, Col1 + 8, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 5, Col1 + 8, c1, c3, '│'); Color (c2, c3); Write('  2  │');
         RowCol (Row2 - 4, Col1 + 8, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;
   IF Bot = '5' Then
	   Begin
         RowCol (Row2 - 9, Col1 + 8, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 8, Col1 + 8, c1, c3, '│'); Color (c2, c3); Write('  5  │');
         RowCol (Row2 - 7, Col1 + 8, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;
   IF Bot = '8' Then
	   Begin
         RowCol (Row2 - 12, Col1 + 8, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 11, Col1 + 8, c1, c3, '│'); Color (c2, c3); Write('  8  │');
         RowCol (Row2 - 10, Col1 + 8, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;

   IF (Bot = '=') or (Bot = #13) Then
	   Begin
         RowCol (Row2 - 3, Col1 + 15, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 2, Col1 + 15, c1, c3, '│'); Color (c2, c3); Write(' ─┘ │');
         RowCol (Row2 - 1, Col1 + 15, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;
   IF Bot = '3' Then
	   Begin
         RowCol (Row2 - 6, Col1 + 15, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 5, Col1 + 15, c1, c3, '│'); Color (c2, c3); Write('  3  │');
         RowCol (Row2 - 4, Col1 + 15, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;
   IF Bot = '6' Then
	   Begin
         RowCol (Row2 - 9, Col1 + 15, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 8, Col1 + 15, c1, c3, '│'); Color (c2, c3); Write('  6  │');
         RowCol (Row2 - 7, Col1 + 15, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;
   IF Bot = '9' Then
	   Begin
         RowCol (Row2 - 12, Col1 + 15, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 11, Col1 + 15, c1, c3, '│'); Color (c2, c3); Write('  9  │');
         RowCol (Row2 - 10, Col1 + 15, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;

   IF Bot = '/' Then
	   Begin
         RowCol (Row2 - 3, Col1 + 23, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 2, Col1 + 23, c1, c3, '│'); Color (c2, c3); Write('  /  │');
         RowCol (Row2 - 1, Col1 + 23, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;
   IF Bot = '*' Then
	   Begin
         RowCol (Row2 - 6, Col1 + 23, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 5, Col1 + 23, c1, c3, '│'); Color (c2, c3); Write('  *  │');
         RowCol (Row2 - 4, Col1 + 23, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;
   IF Bot = '-' Then
	   Begin
         RowCol (Row2 - 9, Col1 + 23, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 8, Col1 + 23, c1, c3, '│'); Color (c2, c3); Write('  -  │');
         RowCol (Row2 - 7, Col1 + 23, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;
   IF Bot = '+' Then
	   Begin
         RowCol (Row2 - 12, Col1 + 23, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 11, Col1 + 23, c1, c3, '│'); Color (c2, c3); Write('  +  │');
         RowCol (Row2 - 10, Col1 + 23, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;

   IF (Bot = '%') or (Bot = '\') Then
	   Begin
         RowCol (Row2 - 12, Col1 + 30, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 11, Col1 + 30, c1, c3, '│'); Color (c2, c3); Write('  %  │');
         RowCol (Row2 - 10, Col1 + 30, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;
   IF Bot = 'H' Then
	   Begin
         RowCol (Row2 - 9, Col1 + 30, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 8, Col1 + 30, c1, c3, '│'); Color (c2, c3); Write('  ⁿ │');
         RowCol (Row2 - 7, Col1 + 30, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;
   IF Bot = 'P' Then
	   Begin
         RowCol (Row2 - 6, Col1 + 30, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 5, Col1 + 30, c1, c3, '│'); Color (c2, c3); Write('  ² │');
         RowCol (Row2 - 4, Col1 + 30, c1, c3, '└'); Color (c2, c3); Write('─────┘');
		End;

   IF Bot = 'S' Then
	   Begin
         RowCol (Row2 - 3, Col1 + 30, c1, c3, '┌─────'); Color (c2, c3); Write('┐');
         RowCol (Row2 - 2, Col1 + 30, c1, c3, '│'); Color (c2, c3); Write('     │');
         RowCol (Row2 - 1, Col1 + 30, c1, c3, '└'); Color (c2, c3); Write('─────┘');
         Color (15, 0);
         RowCol (ROw2 - 2, COl1 + 33, 15, c3, 'S');
		End;
End;


Procedure Error;
Begin
   NAct := 1;
   Num[1] := '0'; N[1] := 0;
   Num[2] := '0'; N[2] := 0;
   COlor (11, 3);
   GotoXY (Col1 + 9, Row1 + 1); Write ('Número demasiado largo     ');
   Boton (Oper, FALSE);
   Oper  := '';
   Igual := FALSE;
   Beep;
   Pause;                        End;

Function NoCero (Cad : String) : String;
Var
   Posi   : Byte;
   HastaD : byte;

Begin
   NoCero := Cad;
   IF Pos ('.', Cad) = 0 Then Exit;

   For Posi := Length(Cad) DOWNTO Pos('.', Cad) DO
       IF Cad [Posi] <> '0' Then Posi := Pos('.', Cad) else HastaD := Posi - 1;

   Cad := Left (Cad, HastaD);
   IF Rigth(Cad, 1) = '.' Then Cad := Left (Cad, HastaD - 1);

   NoEsp (Cad);
   NoCero := Cad;
End;

Function NoCeroI (Cad : String) : String;
Var
   Posi   : Byte;
   HastaI : Byte;

Begin
   NoCeroI := Cad;

   For Posi := 1 TO Length(Cad) DO
       IF Cad [Posi] <> '0' Then Posi := Length(Cad) else HastaI := Posi + 1;

   Cad := Copy (Cad, HastaI, Length(Cad));

   NoEsp (Cad);
   IF Cad = '' Then Cad := '0';
   NoCeroI := Cad;
End;

Function Potencia (Base, Exponente : Extended) : Extended;
Var
   Cont : LongInt;
   Res  : Extended;
   E    : LongInt;
   B    : LongInt;
Begin
   Potencia := 0;
   E   := Trunc (Exponente);
   B   := Trunc (Base);

   Res := B;
   For COnt := 1 TO E - 1 DO
       Begin
          IF Res > 99999999999999999999999999.0 Then
			    Begin;
				    Error;
				    Exit;
			    End;
		    Res  := Res * B;
       End;

   Potencia := Res;
   IF Exponente = 0 Then Potencia := 1;
End;

Procedure Resultado;
Var
   Code      : Integer;
   Ascii     : String;
   NAsc      : LongInt;
   X         : LongInt;
   E         : String;

Begin
   E := '';
   IF Num[1] = '' Then Num[1] := '0';
   IF Num[2] = '' Then Num[2] := '0';
   Val (Num[1], N[1], Code);
 	Val (Num[2], N[2], Code);

   X    := Trunc(N[NAct]);
   IF X > 65535 Then
         Begin
	         FNum := 65535;
            E := ' Error';
         End
		else
		   FNum := X;

   IF FNum < 0 Then FNum := 0;

   Num[1] := NoCero(Num[1]);
   Num[2] := NoCero(Num[2]);

   COlor (11, 3);
   GotoXY (Col1 + 4, 5); Write (St (MaxDig, ' '));
   GotoXY (Col2 - 1 - Length(Num[NAct]), 5); Write (Num[NAct], ' ');

   NAsc  := Trunc (N[NAct]);
   Ascii := Chr (NAsc);

   IF (Ascii = #0) or ((NAsc + 1) MOD 256 = 0) THEN Ascii := 'Nulo';

   IF Ascii = #7  THEN Ascii := 'Bip';
   IF Ascii = #10 THEN Ascii := 'Avance de línea';
   IF Ascii = #13 THEN Ascii := 'Retorno de carro';
   IF Ascii = #8  THEN Ascii := 'Back Space';
   IF Ascii = #32 THEN Ascii := '(Espacio)';

   COlor (7, 0);
   GotoXY (Col1 + 4, 6); Write (St (MaxDig, ' '));
   GotoXY (Col1 + 4, 6); Write (NoCeroI(HexStr (FNum, MaxDig)), E);

   COlor (7, 0);
   GotoXY (Col1 + 4, 7); Write (St (MaxDig, ' '));
   GotoXY (Col1 + 4, 7); Write (NoCeroI(BinStr (FNum, MaxDig)), E);

   COlor (7, 0);
   GotoXY (Col1 + 4, 8); Write (St (MaxDig, ' '));
   GotoXY (Col1 + 4, 8); Write (NoCeroI(OctStr (FNum, MaxDig)), E);

   COlor (7, 0);
   GotoXY (Col1 + 4, 9); Write (St (MaxDig, ' '));
   GotoXY (Col1 + 4, 9); Write (Ascii, ' ');
End;

Procedure HaceOper;
Var
   Entera    : LongInt;
   PuntoPos  : Byte;
   R         : Extended;

Begin
   IF Oper = '*' Then R := N[1] * N[2];
   IF (Oper = '/')  AND (N[1] <> 0) AND (N[2] <> 0) Then R := N[1] / N[2];
   IF Oper = '+' Then R := N[1] + N[2];
   IF Oper = '-' Then R := N[1] - N[2];
   IF (Oper = '%') or (Oper = '\') Then R := N[1] * N[2] / 100;
   IF Oper = 'H' Then R := Potencia (N[1], N[2]);
   IF Oper = 'P' Then R := Sqrt (N[NAct]);

   N[1]   := R;
   N[2]   := 0;
   Str (N[1] : MaxDig : Decimales, Num[1]);
   Num[2] := '0';

   IF Length(Num[1]) > MaxDig Then Error;
End;

Procedure DibujaCalc;
Var
   Contador : Byte;
Begin
   Recuadro (2, 41, 23, 80, 7, 0);
   RowCol (5, Col1 + 1, 7, 0, ' D ');
   RowCol (6, Col1 + 1, 7, 0, ' H ');
   RowCol (7, Col1 + 1, 7, 0, ' B ');
   RowCol (8, Col1 + 1, 7, 0, ' O ');
   RowCol (9, Col1 + 1, 7, 0, ' C ');

   RowCol (3, 42, 15, 0,  '         C A L C U L A D O R A        ');
   RowCol (4, 41, 7,  0, '╟──────────────────────────────────────╢');
   RowCol (10, 41, 7, 0, '╟──────────────────────────────────────╢');

   Resultado;
   Boton ('1', FALSE); Boton ('2', FALSE); Boton ('3', FALSE); Boton ('4', FALSE);
   Boton ('5', FALSE); Boton ('6', FALSE); Boton ('7', FALSE); Boton ('8', FALSE);
   Boton ('9', FALSE); Boton ('0', FALSE); Boton ('+', FALSE); Boton ('-', FALSE);
   Boton ('/', FALSE); Boton ('*', FALSE); Boton ('=', FALSE); Boton ('S', FALSE);
   Boton ('%', FALSE); Boton ('.', FALSE); Boton ('H', FALSE); Boton ('P', FALSE);
End;

Procedure CHeckIgual;
Begin
   IF Igual = TRUE Then
      Begin
         Num[1] := '0'; N[1] := 0; Igual := FALSE;
      End;
End;


Procedure Calculadora;
Var
   Tec    : Char;
Begin
   Lee (1, 40, 25, 80);
   Igual  := FALSE;
   NAct   := 1;
   Oper   := '';
   N[1]   := 0;
   N[2]   := 0;
   Num[1] := '0';
   Num[2] := '0';
   Color (7, 0);
   GuardaEstado;
   NumLock (TRUE);
   Cursor (NO);

   DibujaCalc;

   Repeat
      IF Pos ('.', Num[NAct]) = 0 Then
	      Begin
		     	IntDig := Length(Num[NAct]);
            DecDig := 0;
         End
      else
	      Begin
			   IntDig := Length (Left (Num[NAct], Pos ('.', Num[NAct]) - 1));
            DecDig := Length (Copy (Num[NAct], Pos('.', Num[NAct]) + 1, Length(Num[NAct])));
         End;
      Color (7, 0);
      GotoXY (1, 1);
 {		WriteLN ('Numero Actual   : ', NAct);
   	WriteLN ('Primer Operando : ', Num[1], '     ');
		WriteLN ('Segundo Operando: ',Num[2], '     ');
		WriteLN ('Operacion       : ', Oper, '     ');
      WriteLN ('Digitos enteros : ', IntDig, '     ');
      WriteLN ('Digitos decimal : ', DecDig, '     ');
      WriteLN ('Maximo de digs  : ', MaxDig, '     ');   }

      Tec := UpCase(ReadKey);

      IF (Tec = #27) Then
		   Begin;
            RecuperaEstado;
		      Escribe (1, 40, 25, 80);
			   Exit;
			End;

      IF (Tec = #8) AND (Num [NAct] <> '0') Then
		   Begin
			   Num[NAct] := Left (Num[NAct], Length (Num[NAct]) - 1);
            Resultado;
         End;

      IF (Tec = '=') or (Tec = #13) and (NAct <> 1) Then
		   Begin;
			   HaceOper;
				NAct := 1;
            Resultado;
            Igual := TRUE;
            Boton ('=',  FALSE);
            Boton (Oper, FALSE);
			   Oper := '';
			End;

      IF (Tec = 'S') AND (Num[NAct] <> '0') Then
		   Begin
			   N[NAct] := -N[NAct];
            Str (N[NAct] : MaxDig : Decimales, Num[NAct]);
            Num[NAct] := NoCero (Num[NAct]);
            Resultado;
            Boton ('S', TRUE); Delay (150);
            Boton ('S', FALSE);
         End;

      IF (Tec = 'P') AND (Num[NAct] <> '0') Then
		   Begin
            Igual := TRUE;
            Oper  := 'P';
            Boton ('P', TRUE); Delay (150); Boton('P', FALSE);
            HaceOper;
            Resultado;
            Oper := '';
         End;

      IF Pos (Tec, '0123456789/*-+.%\MH') <> 0 Then
         Begin
            IF (Tec = '.') AND (Pos ('.', Num[NAct]) = 0) Then
               Begin
                  CheckIgual;
                  Boton (Tec, TRUE); Delay (150); Boton (Tec, FALSE);
			         Num[NAct] := Num[NAct] + '.';
              	   Resultado;
               End;

            { Si se ingreso un numero }
            { Si la longitud total del numero entra en el visor }
            { Si la cantidad de cifras enteras es <= a la establecida }
            { Si la cantidad de cifras decimales es <= a la establecida }

            IF  (Pos (Tec, '0123456789') <> 0) AND (Length (Num[NAct]) < MaxDig)
				AND (IntDig <> MaxIntDig) AND (DecDig <> Decimales) Then
               Begin
                  CheckIgual;
                  Boton (Tec, TRUE); Delay (150); Boton (Tec, FALSE);
   	            IF Num[NAct] = '0' Then Num[NAct] := '';
			         Num[NAct] := Num[NAct] + Tec;
              	   Resultado;
               End;

            IF (Pos (Tec, '/*-+%\MPSH') <> 0) AND (Num[NAct] <> '0') Then
				   Begin;
                  IF NAct = 2 Then
	                  Begin
								Boton (Oper, FALSE);
								HaceOper;
                        Oper := Tec;
                  		Boton (Oper, TRUE);
                        NAct := 1;
         	            Resultado;
                        NAct := 2;
                     End
						else
						   Begin
                        Igual := FALSE;
								Oper  := Tec;
				 				NAct  := 2;
                  		Boton (Oper, TRUE);
				        End;
					End;
	   End;

   Until Tec = #27;
End;

Begin
   Calculadora;
End.