Unit Viewer;

Interface

Uses Globales, Crt, DOs, Procedim, Pantalla, IntroPas, Teclado, Tec;

Procedure MiWrite (Texto : String);
Procedure MasDatos;
Procedure MenosDatos;
Procedure Inicializa;
Procedure TomarDatos;
Procedure Mensaje (Texto : String);
Procedure Barra_Scroll;
Procedure InitStatus;
Procedure Status;
Procedure ClrFs (f1, f2, f3, f4, f5, f6, f7, f8, f9, f10 : String);
Procedure Pantalla_Ver;
Procedure SaleEf_Ver;
Procedure Imprime;
Function  Init : Boolean;
Function  GetTotal (Nombre : String) : LongInt;
Procedure Ayuda;
Procedure CambiarModo;
Procedure TextoInit;
Procedure Buscar;

Implementation

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒   SaleEF_Ver: Sale del viewer   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure SaleEf_Ver;
Begin
   Escribe (Arriba, Izquierda, Abajo, Derecha);
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒   Mensaje : Imprime un mensaje   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure Mensaje (Texto : String);
Var
   ColS : Byte;
   ColF : Byte;

Begin
   ColS := 40 - (Length (Texto) DIV 2) - 2;
   ColF := 40 + (Length (Texto) DIV 2) + 2;

   Lee (11, ColS - 2, 15, ColF + 2);

   Recuadro (12, ColS, 14, ColF, 7, 0);
   GotoXY (ColS + 1, 13); Tab (ColF);
   RowCol (13, ColS + 1, 31, 0, ' ' + Texto + ' ');

   Beep;
   Pause;
   LBuffer;

   Escribe (11, ColS - 2, 15, ColF + 2);
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒   Barra_Scroll : Actualiza la barra de Scroll   ▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
Procedure Barra_Scroll;
Var
   Cont : Byte;
   Posi : Byte;

Begin
   IF Total = 0  Then Total := 1;
   Posi := Linea * LargoBar DIV Total;

   If UltimaLinea = Total Then Posi := LargoBar;
	IF Posi = 0 Then Posi := 1;

	Color (7, 0);

   GotoXY (PosiBar, 25); Write (Copy (Bar, 0, Posi - 1));

   Color (10, 2); Write ('▓'); Color (7, 0);

   Write (Copy (Bar, Posi, LargoBar - Posi));
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒   InitStatus : Inicializa el Status Bar   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure InitStatus;
Begin
   RowCol (1, 1, 4, 7, ' ' + Nombre); Color (0, 7); Write (' │');

   GotoXY (60, 1); Write (Tamanio DIV 1024, ' Kb');

   Barra_Scroll;

   Color (0, 7);
	GotoXY (PosiBar - 3, 25);
	MiWrite ('▌▐');
   GotoXY (PosiBar + LargoBar, 25);
   MiWrite ('▌▐');
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒   Status : Actauliza la barra de status   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure Status;
Const
   Modos : Array [1..3] Of String[8] = ('Texto', 'Normal', 'Hex.');
Var
   Porcent : Byte;

Begin
   Color (0, 7);
   Porcent := Linea * 100 DIV Total;
   IF UltimaLinea = Total Then Porcent := 100;

   RowCol (1, 20, 0, 7, 'Linea: '); Color (1, 7); Write (Linea); Tab (34);
   RowCol (1, 35, 0, 7, 'Columna: '); Color (1, 7); Write (Col, ' ');
   RowCol (1, 73, 0, 7, '│ %'); Color (4, 7); Write (Porcent, '  ');

   RowCol (25, 43, 5, 7, ' ' + Modos [Modo]); Tab(51);

   Barra_Scroll;
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒   ClrFs : Actauliza las barra de Fs   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure ClrFs (f1, f2, f3, f4, f5, f6, f7, f8, f9, f10 : String);
Var
   Fs    : String[79];
   Cont  : Byte;
   Largo : Byte;
   Posi  : Byte;
   F     : Array [1..10] of String[5];

Const
   Fx : Array [1..10] Of String[2] = ('F1', 'F2', 'F3', 'F4', 'F5', 'F6', 'F7' ,'F8', 'F9', 'F0');

Begin
   Posi := 1;
   F[1] := f1; F[2] := f2; F[3] := f3; F[4] := f4; F[5] := f5;
   F[6] := f6; F[7] := f7; F[8] := f8; F[9] := f9; F[10] := f10;

   For Cont := 1 TO 10 DO
      Begin
         IF F[Cont] <> '' Then
            Begin
					Largo := Length (F[Cont]);
  		 	      Color (0, 7);
					GotoXY (Posi, 25);
					Write (' ', Fx [Cont], ' ');
					Color (4, 7);
					Write(F[Cont]);
					Color (0, 7);
					Write (' │');
	   	      Posi  := Posi + Largo + 6;
            End;
      End;

   Fs := '';
End;
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒   Pantalla_Ver : Prepara la pantalla   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure Pantalla_Ver;
Begin
   RowCol (1, 1, 7, 7, St (80, ' '));
   ClrFs ('Ayuda', 'Modo', 'Busca', 'Calc', '', '', '', '', '', '');
   InitStatus;
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒   Init : Secuencia de inicializacion   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Function Init : Boolean;
Var
   Cont  : Byte;
   ArTam : File of Byte;

Begin
   Lee (Arriba, Izquierda, Abajo, Derecha);

   Nombre  := ParamStr(1);
   RutaEF  := ParamStr(2);
   Init    := TRUE;
   Modo    := 1;
   Primero := 1;
   Tamanio := 0;
   Linea   := 0;
   Col     := 0;

   SalvaAttr (Nombre);
   IF Not Existe (Nombre) Then
	   Begin
		   Mensaje ('Problemas al leer el archivo');
         Init := FALSE;
         Exit;
      End;

   Assign (ArTam, Nombre);
   Reset (ArTam);
   Tamanio := FileSize (ArTam);
   Close (ArTam);

   Total := GetTotal (Nombre);

   If Total > Maximo Then Ultimo := Maximo else Ultimo := Total;
   PrimerLinea := 1;
   UltimaLinea := Ultimo;
   DebeCargar  := FALSE;

   Pantalla_Ver;
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒   Imprime : Imp. los datos em pant.    ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure MiWrite (Texto : String);
Var
   Cont  : Byte;
   Row   : Byte;
   Col   : Byte;
   Car   : Byte;
   OffS  : Word;
   Largo : Byte;

Begin
   Row    := WhereY - 1;
   Col    := WhereX - 1;
   Largo  := Length (Texto);
   Cont   := 0;

   Repeat

      Inc (Cont);
   	Car  := Ord (Texto[Cont]);
	   OffS := ((Row * 80) + Col) * 2;
  		Mem [ VSeg : OffS]     := Car;
     	Mem [ VSeg : OffS + 1] := TextAttr;
      Inc (Col);

   Until Cont = Largo;
End;

Procedure Imprime;
Var
   Cont : Byte;
   R    : Byte;

Begin
   R := MinRen;

   Color (7, 0);

   For Cont := Primero TO Ultimo DO
      Begin
		   GotoXY (1, R); MiWrite (Copy (Datos [Cont], Col, 80));
         Inc (R);
      End;
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒   GetTotal : Asigna un valor a total   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Function GetTotal (Nombre : String) : LongInt;
Var
   Cont   : LongInt;              { Contador para total }
   F      : Text;                 { ARchivo }
   Basura : String;               { Sirve para almacenar lo leido temp }

Begin
   Cont := 0;
   Assign (F, Nombre);
   Reset (F);

   While not Eof (F) DO
      Begin
         Inc (Cont);
         ReadLN (F, Basura);
      End;

   IF Cont = 0 Then Cont := 1;
   GetTotal := Cont;
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒  Inicializa : Pone a ' ' el vec Datos  ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
Procedure Inicializa;
Var
   COnt : Byte;
Begin
   For Cont := 1 TO MaxLInes DO
      Datos [Cont] := Datos[0]
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒  TomarDatos : Carga los datos en Vec   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure TomarDatos;
Var
   Cont    : Byte;
   ARchivo : Text;
   Cadena  : String;
   HayTab  : Boolean;

Begin
   Inicializa;
   Cont   := 0;
   HayTab := FALSE;

   Assign (Archivo, Nombre);
   Reset  (Archivo);

   While (not eof(ARChivo)) AND (Cont < MaxLines) DO
      Begin
         Inc (Cont);
         ReadLn (ARchivo, Cadena);
			Insert (Cadena, Datos [Cont], 1);

         Repeat
            IF Pos ('	', Datos[Cont]) <> 0 Then
               Begin
                  HayTab := TRUE;
                  Delete (Datos[Cont], Pos ('	', Datos[Cont]), 1);
                  Insert ('         ', Datos[Cont], Pos ('	', Datos[Cont]));
               End
            else
               HayTab := FALSE;
         Until HayTab = FALSE;
      End;
   Close (ARchivo);
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒    MasDatos : Carga mas datos en Vec   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
Procedure MasDatos;
Var
   Cont      : LongInt;
   ContVec   : Byte;
   Cadena    : String;
   HayTab    : Boolean;

Begin
   Inicializa;
   Assign (Archivo, Nombre);
   Reset  (Archivo);

   Primero := 1;
   Ultimo  := Maximo;

   ContVec := 0;
   Cont    := 0;

   While (not Eof (ARchivo)) AND (ContVec < MaxLines) DO
      Begin
         Inc (Cont);
   	   ReadLN (ARchivo, Cadena);

         IF Cont >= PrimerLinea Then
            Begin
               Inc (ContVec);
               Insert (Cadena, Datos[ContVec], 1);

		         Repeat
      		      IF Pos ('	', Datos[ContVec]) <> 0 Then
            		   Begin
                  		HayTab := TRUE;
		                  Delete (Datos[ContVec], Pos ('	', Datos[ContVec]), 1);
      		            Insert ('         ', Datos[ContVec], Pos ('	', Datos[ContVec]));
            		   End
		            else
		               HayTab := FALSE;
      		   Until HayTab = FALSE;
            End;
      End;

   Close (ARchivo);
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒  MenosDatos : Para retroceder en Vec   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
Procedure MenosDatos;
Var
   APartir   : LongInt;
   Cont      : LongInt;
   ContVec   : Byte;
   Cadena    : String;
   HayTab    : Boolean;

Begin
   Inicializa;
   Assign (Archivo, Nombre);
   Reset  (Archivo);

   APartir := UltimaLinea - MaxLines;
   Ultimo  := MaxLines;
   Primero := Ultimo - Maximo + 1;

   IF APartir <= 0 Then
	   Begin
         Ultimo  := MaxLines + APartir;
		   Primero := Ultimo - Maximo + 1;
		   APartir := 0;
      End;

   ContVec := 0;
   Cont    := 0;

   While (not Eof (ARchivo)) AND (ContVec < MaxLines) DO
      Begin
         Inc (Cont);
   	   ReadLN (ARchivo, Cadena);

         IF Cont > APartir Then
            Begin
               Inc (ContVec);
               Insert (Cadena, Datos[ContVec], 1);

		         Repeat
      		      IF Pos ('	', Datos[ContVec]) <> 0 Then
            		   Begin
                  		HayTab := TRUE;
		                  Delete (Datos[ContVec], Pos ('	', Datos[ContVec]), 1);
      		            Insert ('         ', Datos[ContVec], Pos ('	', Datos[ContVec]));
            		   End
		            else
      		         HayTab := FALSE;
		         Until HayTab = FALSE;
            End;
      End;

   Close (ARchivo);
End;

Procedure Ayuda;
Begin
   Lee (Arriba, Izquierda, Abajo, Derecha);
   Recuadro (4, 10, 22, 70, 0, 3);
   RowCol (5,  11, 0, 3, '   ▐▀▀▀▀▀▌ ▐▀▀▀▀▌                ▐▀▌    ▐▀▌▐▀▀▀▀▀▌ ▐▀▀▀▌   ');
   RowCol (6,  11, 0, 3, '   ▐▀▀▌    ▐▀▀▌   ·∙-░▒▓██▓▒░-∙·   ▐    ▌  ▐▀▀▌    ▐▄▄▄▌   ');
   RowCol (7,  11, 0, 3, ' ⌠ ▐▄▄▄▄▄▌ ▐                        ▌▄▄▐   ▐▄▄▄▄▄▌ ▐ ▐▄    ');
   RowCol (8,  11, 0, 3, ' └───────────────────────────────────────────────────────┐ ');
   RowCol (9,  11, 0, 3, ' F1     -- Esta ayuda.                                   ⌡ ');
   RowCol (10, 11, 0, 3, ' F2     -- Modos: Texto, Normal, o Hex.                    ');
   RowCol (11, 11, 0, 3, ' F3     -- Buscar una cadena ASCII (Solo en modo Texto).   ');
   RowCol (12, 11, 0, 3, ' F4     -- Usar EF-Calc (Calculadora Dec/Hex/Bin/Oct)      ');
   RowCol (13, 11, 0, 3, '                                                           ');
   RowCol (14, 11, 0, 3, Char(26) + '       -- 2 Columnas a la derecha.                        ');
   RowCol (15, 11, 0, 3, '       -- 2 Columnas a la izquierda.                      ');
   RowCol (16, 11, 0, 3, '       -- Línea arriba.                                   ');
   RowCol (17, 11, 0, 3, '       -- Línea abajo.                                    ');
   RowCol (18, 11, 0, 3, ' PageUp -- Página arriba.                                  ');
   RowCol (19, 11, 0, 3, ' PageDn -- Página abajo.                                   ');
   RowCol (20, 11, 0, 3, ' Home   -- Ir al principio del archivo.                    ');
   RowCol (21, 11, 0, 3, ' End    -- Ir al fin del archivo.                          ');
   LBuffer;
   Pause;
   LBuffer;
   Escribe (Arriba, Izquierda, Abajo, Derecha);
End;

Procedure CambiarModo;
Begin
   Inc (Modo);
   IF Modo = 4 Then Modo := 1;
   IF Modo > 1 Then
      RowCol (25, 23, 8, 7, 'F3')
   else
      RowCol (25, 23, 0, 7, 'F3');
   Color (0, 0);
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒     TextoInit : Inicializa para Texto   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure TextoInit;
Var
   Cont  : Byte;
   ArTam : File of Byte;

Begin
   Color (7, 0);
   Window (1, 2, 80, 24);
   ClrScr;
   Window (1, 1, 80, 25);

   Primero := 1;
   Tamanio := 0;
   Linea   := 0;
   Col     := 0;

   Assign (ArTam, Nombre);
   Reset (ArTam);
   Tamanio := FileSize (ArTam);
   Close (ArTam);

   Total := GetTotal (Nombre);

   If Total > Maximo Then Ultimo := Maximo else Ultimo := Total;
   PrimerLinea := 1;
   UltimaLinea := Ultimo;
   DebeCargar  := FALSE;
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒        Buscar : Busca una cadena        ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒   SaleBuscar : Sale del procedimiento   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
Procedure SaleBuscar;
Begin
   InitStatus;
   ClrFs ('Ayuda', 'Modo', 'Busca', 'Calc', '', '', '', '', '', '');
   NoHayMas := FALSE;
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒  BuscarEnArchivo : Buscar en Arch       ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure BuscarEnArchivo (ABuscar : String; Var UltEnc : LongInt);
Var
   Cont   : LongInt;      { Linea actual que es leida }
   Cadena : String;       { Cadena leida del archivo con ReadLN }
Begin
   Assign (Archivo, Nombre);
   Reset  (Archivo);

   Cont    := 0;

   While Cont < UltEnc do          { Deja posicionado para que se lea }
   	Begin                        { abajo el archivo desde la linea  }
      	ReadLN (Archivo, Cadena); { siguiente de la que se encontro  }
         Inc (Cont);               { ultima con la cadena }
      End;

   While not Eof (ARchivo) DO
      Begin
         Inc (Cont);
   	   ReadLN (ARchivo, Cadena);

         IF Pos (ABuscar, Cadena) <> 0 Then      { Compara con ABuscar }
            Begin
            	UltimaLinea := Cont;
               UltEnc      := Cont;
               PrimerLinea := UltimaLinea - Maximo + 1;
               IF PrimerLinea < 1 Then PrimerLinea := 1;
               Linea := PrimerLinea - 1;
               Close (Archivo);
               MasDatos;
               Imprime;

               IF UltEnc > Maximo Then
	               RowCol (Maximo + 1, 1, 15, 0, Copy(Datos[Maximo], Col, 80))
               else
                  Begin
	                  RowCol (1 + UltEnc, 1, 15, 0, Copy(Datos[UltEnc], Col, 80));
				         PrimerLinea := 1;
				         UltimaLinea := Maximo;
 				         Primero     := 1;
  				         Ultimo      := Maximo;
				         Linea       := 0;
                  End;

					Exit;
            End;
      End;

   RowCol (25, 1, 0, 7, ' Presione una tecla para continuar . . .'); Tab (79);
   Mensaje ('No se encuentran más datos');
   Close (Archivo);
   NoHayMas := TRUE;
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒        Buscar : Busca una cadena        ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure Buscar;
Var
   ABuscar   : String;     { Cadena a buscar }
   Dev       : ShortInt;   { Devolucion del intro }
   TecPuls   : Char;       { Tecla presionada }
   Escape    : Boolean;    { Se toco Escape ? }
   UltEnc    : LongInt;    { Ultima linea donde se encontro }
   Especial  : Boolean;

Begin
   Escape := FALSE;

   While (not Escape) and (not NoHayMas) do
      Begin
         UltEnc := 0;            { No se encontro nada }

	   	RowCol (25, 42, 0, 7, ' │ BARRA Siguiente │ ESC -- Finaliza  '); MiWrite('█');
		   RowCol (25, 51, 8, 7, 'Siguiente');
		   RowCol (25, 70, 8, 7, 'Finaliza');

			Intro (' Cadena a buscar: ', '23000715072501', '++++++', ABuscar, Dev);

         IF (ABuscar = '') or (Dev <> 0) Then
				Begin;
					SaleBuscar;
					Exit;
				End;

         BuscarEnArchivo (ABuscar, UltEnc);
         Status;

	      While (not Escape) and (not NoHayMas) do
	         Begin
					Especial := LeeTecla (TecPuls);

               IF Especial Then
               	Case TecPuls Of
                     #80: Begin; TecAbajo;  Escape := TRUE; End;
                     #72: Begin; TecArriba; Escape := TRUE; End;
                  End
               else
	               Case TecPuls Of
   	               #27: Escape := TRUE;
      	            #32: Begin
							        BuscarEnArchivo (ABuscar, UltEnc);
                          	  Status;
                          End; 
                  End;
         	End;
      End;

   SaleBuscar;
End;

Begin
   NoHayMas   := FALSE;
   SeguirUpDn := 0;
   UpDn       := 0;
End.