Unit Hex_View;

Interface

Uses Crt, Pantalla, Procedim, Dos, Globales, Viewer, Teclado, Tec;

Procedure Hex;

Implementation

{$L MAT.OBJ}

FUNCTION HexStr(n: WORD; count: BYTE): STRING; EXTERNAL;
FUNCTION OctStr(n: WORD; count: BYTE): STRING; EXTERNAL;
FUNCTION BinStr(n: WORD; count: BYTE): STRING; EXTERNAL;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒  TomarDatosH : Carga los datos en Vec   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure TomarDatosH;
Var
   CadPos  : Byte;
   Cont    : Byte;
   ARchivo : File;
   Cadena  : String[16];
   HayTab  : Boolean;
   CadTemp : String[15];
   ALeer   : Byte;
   Leidos  : LongInt;
   H       : Array[1..4] Of String[11];
   HPos    : Byte;
   HNum    : String[2];
   HLin    : String[5];
   HTexto  : String;

Begin
   Inicializa;
   Cont   := 0;
   ALeer  := 16;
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
		   H[1]   := ''; H[2] := '';
			H[3]   := ''; H[4] := '';

         For CadPos := 1 TO ALeer DO
            Begin
            	Cadena[CadPos] := CadTemp[CadPos - 1];
               HPos    := (CadPos - 1) DIV 4 + 1;
               HNum    := HexStr (Ord(CadTemp[CadPos - 1]), 2);
               H[HPos] := H[HPos] + HNum + ' ';
            End;

         HLin  := HexStr ((Cont - 1) * 16, 5);
         HTexto := HLin + ' │  ' + H[1] + '  ' + H[2] + '   ' + H[3] + '  '+ H[4];

         Cadena[0] := Chr(ALeer);
         Insert (HTexto, Datos [Cont], 1);
			Insert ('│ ' + Cadena, Datos [Cont], 63);

      End;
   Close (ARchivo);
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒    MasDatosH : Carga mas datos en Vec   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
Procedure MasDatosH;
Var
   Cont      : LongInt;
   CadPos    : Byte;
   ContVec   : Byte;
   Cadena    : String[16];
   ARchivo   : File;
   CadTemp   : String[15];
   ALeer     : Byte;
   Leidos    : LongInt;
   H         : Array[1..4] Of String[11];
   HPos      : Byte;
   HNum      : String[2];
   HLin      : String[5];
   HTexto    : String;

Begin
   Inicializa;
   Assign (Archivo, Nombre);
   Reset  (Archivo, 1);

   Primero := 1;
   Ultimo  := Maximo;

   ALeer   := 16;
   ContVec := 0;
   Cont    := PrimerLinea - 1;
   Leidos  := 16 * (PrimerLinea - 1);

   Seek (ARchivo, 16 * (PrimerLinea - 1));

   While (not Eof (ARchivo)) AND (ContVec < MaxLines) DO
      Begin
         Inc (Cont);
         Inc (ContVec);

         IF ALeer > Tamanio - Leidos THEN ALeer := Tamanio - Leidos;
         BlockRead (ARchivo, CadTemp, ALeer);

         Leidos := Leidos + ALeer;

		   H[1]   := ''; H[2] := '';
			H[3]   := ''; H[4] := '';

         For CadPos := 1 TO ALeer DO
            Begin
            	Cadena[CadPos] := CadTemp[CadPos - 1];
               HPos    := (CadPos - 1) DIV 4 + 1;
               HNum    := HexStr (Ord(CadTemp[CadPos - 1]), 2);
               H[HPos] := H[HPos] + HNum + ' ';
            End;

         HLin  := HexStr ((Cont - 1) * 16, 5);
         HTexto := HLin + ' │  ' + H[1] + '  ' + H[2] + '   ' + H[3] + '  '+ H[4];

         Cadena[0] := Chr(ALeer);
         Insert (HTexto, Datos [ContVec], 1);
			Insert ('│ ' + Cadena, Datos [ContVec], 63);
      End;

   Close (ARchivo);
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒  MenosDatosH : Para retroceder en Vec   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
Procedure MenosDatosH;
Var
   APartir   : LongInt;
   Cont      : LongInt;
   ContVec   : Byte;
   Cadena    : String[16];
   ARchivo   : File;
   CadTemp   : String[15];
   CadPos    : Byte;
   H         : Array[1..4] Of String[11];
   HPos      : Byte;
   HNum      : String[2];
   HLin      : String[5];
   HTexto    : String;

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
   Cont    := APartir;
   Seek (ARchivo, APartir * 16);


   While (not Eof (ARchivo)) AND (ContVec < MaxLines) DO
      Begin
         Inc (Cont);
         Inc (ContVec);
         BlockRead (ARchivo, CadTemp, 16);

		   H[1]   := ''; H[2] := '';
			H[3]   := ''; H[4] := '';

         For CadPos := 1 TO 16 DO
            Begin
            	Cadena[CadPos] := CadTemp[CadPos - 1];
               HPos    := (CadPos - 1) DIV 4 + 1;
               HNum    := HexStr (Ord(CadTemp[CadPos - 1]), 2);
               H[HPos] := H[HPos] + HNum + ' ';
            End;

         HLin  := HexStr ((Cont - 1)* 16, 5);
         HTexto := HLin + ' │  ' + H[1] + '  ' + H[2] + '   ' + H[3] + '  '+ H[4];

         Cadena[0] := Chr(16);
         Insert (HTexto, Datos [ContVec], 1);
			Insert ('│ ' + Cadena, Datos [ContVec], 63);
      End;

   Close (ARchivo);
End;
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒       HexInit : Inicializa para Hex     ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure HexInit;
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

   Total := Tamanio DIV 16;
   IF Tamanio MOD 16 <> 0 Then Inc (Total);

   If Total > Maximo Then Ultimo := Maximo else Ultimo := Total;
   PrimerLinea := 1;
   UltimaLinea := Ultimo;
   DebeCargar  := FALSE;
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒       Hex   : Procedimiento principal   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure Hex;
Var
   Tecla      : Char;
   Especial   : Boolean;
Begin
   Datos[0] := Cad64 + Cad64 + Cad64 + Cad64;

   HexInit;

   TomarDatosH;

   Repeat
      Status;
      Imprime;

{      Color (15, 0);
      GotoXY (1, 1);
      Write
		('P: ', Primero, '  U: ', Ultimo, ' PL: ', PrimerLinea, ' UL: ', UltimaLinea, ' T: ', Total, ' L: ', Linea, ' ');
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
				   DirMas:   MasDatosH;
				   DirMenos: MenosDatosH;
               DirHome:  TomarDatosH;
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