Unit Norm;

Interface

Uses Crt, Pantalla, Procedim, Dos, Globales, Viewer, Teclado, Tec;

Procedure Normal;

Implementation

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒  TomarDatosN : Carga los datos en Vec   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure TomarDatosN;
Var
   CadPos  : Byte;
   Cont    : Byte;
   ARchivo : File;
   Cadena  : String[80];
   HayTab  : Boolean;
   CadTemp : String[79];
   ALeer   : Byte;
   Leidos  : LongInt;

Begin
   Inicializa;
   Cont   := 0;
   ALeer  := 80;
   Leidos := 0;
   HayTab := FALSE;

   Assign (Archivo, Nombre);
   Reset  (Archivo, 1);

   While (not eof(ARChivo)) AND (Cont < MaxLines) DO
      Begin
         Inc (Cont);

         IF ALeer > Tamanio - Leidos THEN ALeer := Tamanio - Leidos;
         BlockRead (ARchivo, CadTemp, ALeer);

         Leidos := Leidos + ALeer;

         For CadPos := 1 TO 80 DO
            Cadena[CadPos] := CadTemp[CadPos - 1];

         Cadena[0] := Chr(ALeer);
			Insert (Cadena, Datos [Cont], 1);

      End;
   Close (ARchivo);
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒    MasDatosN : Carga mas datos en Vec   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
Procedure MasDatosN;
Var
   Cont      : LongInt;
   CadPos    : Byte;
   ContVec   : Byte;
   Cadena    : String[80];
   ARchivo   : File;
   CadTemp   : String[79];
   ALeer     : Byte;
   Leidos    : LongInt;

Begin
   Inicializa;
   Assign (Archivo, Nombre);
   Reset  (Archivo, 1);

   Primero := 1;
   Ultimo  := Maximo;

   ALeer   := 80;
   ContVec := 0;
   Cont    := PrimerLinea - 1;
   Leidos  := 80 * (PrimerLinea - 1);

   Seek (ARchivo, 80 * (PrimerLinea - 1));

   While (not Eof (ARchivo)) AND (ContVec < MaxLines) DO
      Begin
         Inc (Cont);
         Inc (ContVec);

         IF ALeer > Tamanio - Leidos THEN ALeer := Tamanio - Leidos;

         BlockRead (ARchivo, CadTemp, ALeer);

         Leidos := Leidos + ALeer;

         For CadPos := 1 TO 80 DO
  		      Cadena[CadPos] := CadTemp[CadPos - 1];

         Cadena[0] := Chr(ALeer);
         Insert (Cadena, Datos[ContVec], 1);
      End;

   Close (ARchivo);
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒  MenosDatosN : Para retroceder en Vec   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
Procedure MenosDatosN;
Var
   APartir   : LongInt;
   Cont      : LongInt;
   ContVec   : Byte;
   Cadena    : String[80];
   ARchivo   : File;
   CadTemp   : String[79];
   CadPos    : Byte;

Begin
   Inicializa;
   Assign (Archivo, Nombre);
   Reset  (Archivo, 1);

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
   Cont    := APartir * 80;
   Seek (ARchivo, APartir * 80);

   While (not Eof (ARchivo)) AND (ContVec < MaxLines) DO
      Begin
         Inc (Cont);
         BlockRead (ARchivo, CadTemp, 80);

         For CadPos := 1 TO 80 DO
  		      Cadena[CadPos] := CadTemp[CadPos - 1];

	         Cadena[0] := Chr(80);

            Inc (ContVec);
            Insert (Cadena, Datos[ContVec], 1);
      End;

   Close (ARchivo);
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒      NormInit : Inicializa para Normal  ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure NormInit;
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
   IF Tamanio = 0 Then Tamanio := 1;
   Close (ArTam);

   Total := Tamanio DIV 80;
   IF Tamanio MOD 80 <> 0 Then Inc (Total);

   If Total > Maximo Then Ultimo := Maximo else Ultimo := Total;
   PrimerLinea := 1;
   UltimaLinea := Ultimo;
   DebeCargar  := FALSE;
End;


{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒   Normal : Cuando se ve en Modo Normal   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
Var
   Tecla      : Char;
   Especial   : Boolean;

Procedure Normal;
Begin
   NormInit;

   Datos[0] := Cad64 + Cad64 + Cad64 + Cad64;

   TomarDatosN;

   Repeat
      Status;
      Imprime;

{      Color (15, 0);
      GotoXY (1, 1);
      Write ('P: ', Primero, '  U: ', Ultimo, ' PL: ', PrimerLinea, ' UL: ', UltimaLinea);
}
      Especial := LeeTecla (Tecla);

      IF Especial Then
         Begin
            Case Tecla Of
               #59: { F1 } Ayuda;
               #60: { F2 } Begin; CambiarModo; Exit; End;
               #62: { F4 } Exec ('calc.exe', '');
               #80: TecAbajo;
               #72: TecArriba;
               #79: TecEnd;
               #71: TecHome;
               #81: TecPageDn (Maximo);
               #73: TecPageUp (Maximo);
            End;
         End;

      IF DebeCargar Then
         Begin
            DebeCargar := FALSE;

            Case Direccion Of
				   DirMas:   MasDatosN;
				   DirMenos: MenosDatosN;
               DirHome:  TomarDatosN;
            End;

            IF UpDn <> 0 Then            { Se uso PgUp o Dn y no se termino }
               Begin
					   IF SeguirUpDn = Arriba Then TecPageUp (UpDn - 1);
                  IF SeguirUpDn = Abajo  Then TecPageDn (UpDn - 1);
               End;
         End;

   Until Tecla = #27;
   Modo := 0;
End;
End.