{$N+}{$I-}
Uses Dos, Crt;

Type T_Registro = Record
   Nombre    : String [17];      {--------------------}
   Apellido  : String [17];      {--------------------}
   Empresa   : String [15];      {---------------}
   Direccion : String [30];      {------------------------------}
   CPostal   : String [4];       {----}
   Localidad : String [15];      {---------------}
   WWWEMail  : String [45];      {---------------------------------------...}
   Coment    : String [45];      {---------------------------------------...}

   Telefono1 : String [13];      {---/----/----}
	Telefono2 : String [13];      {---/----/----}
   Fax       : String [8];       {---/----}
   Celular   : String [8];       {---/----}
   RadioM    : String [8];       {---/----}
   ClaveRM   : String [7];       {-------}
   Cumple    : String [5];       {--/--/--}
End;

Const MaxMA = 255;

Const Hoy     = 0;
Const Maniana = 1;
Const Pasado  = 2;

Const Anual   = 1;
Const Mensual = 2;
Const Semanal = 3;

Type T_Memo = Record
   Tarea : String [30];
   Fecha : String [15];
   Hora  : String [5];
End;
Type T_250_Memo  = Array [1..MaxMA + 1] Of T_Memo;
Type T_Aviso = Record
   Evento : String [30];
   Fecha  : String [9];
   Tipo   : Byte;
End;
Type T_250_Aviso = Array [1..MaxMA + 1] Of T_Aviso;
Type T_DatosMA   = Array [1..MaxMA + 1] of String [54];
Type T_DatosMACorto = Array [1..MaxMA + 1] of String [50];
Type T_p_DatosMA = ^T_DatosMA;

Var
   VSeg : Word;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .RArchivo.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function RArchivo (Archivo : PathStr) : String;
Var
	Contador : Byte;
   Cadena   : PathStr;
Begin
   RArchivo := '';

	For Contador := Length (Archivo) DownTo 1 DO
      IF Archivo [Contador] = '\' Then
      	Begin
			   Cadena := Copy (Archivo, 1, Contador - 1);
            IF Length (Cadena) = 2 Then Cadena := Cadena + '\';
            RArchivo := Cadena;

				Exit;
         End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Timer.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Timer : Double;
Var
	H, M, S, C : Word;
Begin
	GetTime (H, M, S, C);
	Timer :=  (H * 60 + M) * 60 + S + C / 100;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .ImpAMem.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImpAMem (Linea, Columna : Byte; Cadena : String);
Var
	Contador : Byte;
Begin
	For Contador := 1 TO Length (Cadena) Do
   	Begin
		   Mem [VSeg : ((Linea - 1) * 160) + ((Columna - 1) * 2) + ((Contador-1) * 2)]   := Ord (Cadena [Contador]);
      	Mem [VSeg : ((Linea - 1) * 160) + ((Columna - 1) * 2) + ((Contador-1) * 2)+1] := TextAttr;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Color.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Color (Letra, Fondo : Byte);
Begin
	TextColor      (Letra);
	TextBackGround (Fondo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .PrintXY.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PrintXY (Linea, Columna, L, F : Byte; Cadena : String);
Var
   SalvaTA : Byte;

Begin
   SalvaTA := TextAttr;

   Color (L, F);
   ImpAMem (Linea, Columna, Cadena);

   TextAttr := SalvaTA;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Espera.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Espera (Tiempo : Double);
Var
	TimerActual : Double;
Begin
	TimerActual := Timer;
	While (Timer - TimerActual < Tiempo) do;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Beep.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Beep;
Begin
   Sound  (1500);
  	Espera (0.032);
 	Sound  (1000);
  	Espera (0.032);
  	NoSound;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .BrilloOff.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure BrilloOff;
Var
	Reg : Registers;
Begin
   Reg.BX  := 1;        { Vuelve a llamar a la Int $10 funcion $03 }
	Reg.AX  := $1003;    { los de alta intensidad }
   Intr ($10, Reg);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .DiasAnno.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function DiasAnno (Anno: Word): Word;
Begin
	IF (Anno MOD 4 = 0) AND (Anno MOD 100 <> 0) OR (Anno MOD 400 = 0) THEN
   	DiasAnno := 366
	ELSE
   	DiasAnno := 365;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .DiaMesVal.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function DiaMesVal (Fecha : String) : Integer;         {--/--}
Var
   DStr   : String[2];
   MStr   : String[2];
   ValStr : String[4];
   Valor  : Integer;
   Codigo : Integer;

Begin
   DStr   := Copy (Fecha, Pos ('/', Fecha) - 2, 2);
   MStr   := Copy (Fecha, Pos ('/', Fecha) + 1, 2);
   ValStr := MStr + DStr;

   Val (ValStr, Valor, Codigo);

   DiaMesVal := Valor;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .DiasMes.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function DiasMes (Mes: Byte; Anno: Word): Byte;
Begin
	Case Mes Of
   	1, 3, 5, 7, 8, 10, 12: DiasMes := 31;
      4, 6, 9, 11: DiasMes := 30;
      2: Begin
         	IF (Anno MOD 4 = 0) AND (Anno MOD 100 <> 0) OR (Anno MOD 400 = 0) Then
            	DiasMes := 29
            Else
            	DiasMes := 28;
	      End;
	End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .DifFecha.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function DifFecha (F1, F2: String): Longint;
Var
	Cont   : Word;
   Total  : Longint;
	Codigo : Integer;
   difDia : Longint;
   difMes : Longint;
   difAno : Longint;
   M1, M2 : Byte;
   D1, D2 : Byte;
	A1, A2 : Word;

Begin
	Val (Copy (F1, 1, 2), D1, Codigo);
	Val (Copy (F2, 1, 2), D2, Codigo);
	Val (Copy (F1, 4, 2), M1, Codigo);
	Val (Copy (F2, 4, 2), M2, Codigo);
	Val (Copy (F1, 7, 4), A1, Codigo);
	Val (Copy (F2, 7, 4), A2, Codigo);

	IF D2 < D1 Then
      Begin
	   	DifDia := DiasMes (M1, A1) - D1 + D2;
   	   IF M1 < 12 Then Inc (M1)
      	ELSE Begin M1 := 1; Inc (A1); End;
      End
   ELSE
   	DifDia := D2 - D1;

   IF M2 < M1 Then
		Begin DifMes := 12 - M1 + M2; Inc (A1); End
   ELSE
		DifMes := M2 - M1;

   Total := 0;
   DifAno := A2 - A1;

   IF DifMes <> 0 Then
      Begin
   		IF M1 < M2 Then
      		For Cont := M1 TO (M2-1) DO Total := Total + DiasMes (Cont, A1)
      	ELSE
         	Begin
      			For Cont := M1 TO 12 DO	Total := Total + DiasMes (Cont, A1);
      			For Cont := 1 TO (M2-1) DO
						Total := Total + DiasMes (Cont, A1+1);
         	End;
   		DifMes := Total;
			Total := 0;
      End;

	IF DifAno <> 0 Then
      Begin
			For Cont := A1 TO (A2 - 1) DO Total := Total + DiasAnno (Cont);
         IF (DiasAnno (A2) = 366) AND (M2 > 2) Then Inc (Total);
   		IF (DiasAnno (A1) = 366) AND (M1 > 2) THEN Dec (Total);
      	DifAno := Total;
      End;

	DifFecha := DifDia + DifMes + DifAno;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .VerFecha.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function VerFecha (Var Cadena : String; Cuando : Byte) : Boolean;
Var
   FechaHoy : String[10];
   FechaReg : String[10];
   DiaHStr  : String[2];
   MesHStr  : String[2];
   DiaH     : Word;
   MesH     : Word;
   AnioStr  : String[4];
   x        : Word;

Begin
   VerFecha := FALSE;

  { Cargo la fecha de hoy en --/-- }

   GetDate (x, MesH, DiaH, x);
   Str (DiaH, DiaHStr);
	IF Length (DiaHStr) = 1 Then DiaHStr := '0' + DiaHStr;
   Str (MesH, MesHStr);
	IF Length (MesHStr) = 1 Then MesHStr := '0' + MesHStr;
   FechaHoy := DiaHStr + '/' + MesHStr;

  { Cargo la fecha del registro en --/-- }

   IF Length (Cadena) = 2 Then
      Begin
         FechaReg := Cadena + '/' + MesHStr;
      End
   else
	   FechaReg := Copy (Cadena, Length (Cadena) - 4, 255);

   Str (x, AnioStr);
   FechaHoy := FechaHoy + '/' + AnioStr;

   IF DiaMesVal (FechaHoy) > DiaMesVal (FechaReg) Then
      Begin
         Str (x + 1, AnioStr);
		   FechaReg := FechaReg + '/' + AnioStr;
      End
   else
      FechaReg := FechaReg + '/' + AnioStr;


   IF DifFecha (FechaHoy, FechaReg) = Cuando Then
	   Begin
		   VerFecha := TRUE;
         IF Cuando = 0 Then Cadena := 'HOY';
         IF Cuando = 1 Then Cadena := 'MAÑANA';
         IF Cuando = 2 Then Cadena := 'Pasado Mañana';
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .CheckDiaSemana.                      ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function CheckDiaSemana (DiaStr : String) : Boolean;
Var
   DiaHoy  : Word;
   x       : Word;

Begin
   CheckDiaSemana := FALSE;
   GetDate (x, x, x, DiaHoy);

   IF (DiaHoy = 0) and (DiaStr = 'Domingo')   Then CheckDiaSemana := TRUE;
   IF (DiaHoy = 1) and (DiaStr = 'Lunes')     Then CheckDiaSemana := TRUE;
   IF (DiaHoy = 2) and (DiaStr = 'Martes')    Then CheckDiaSemana := TRUE;
   IF (DiaHoy = 3) and (DiaStr = 'Miércoles') Then CheckDiaSemana := TRUE;
   IF (DiaHoy = 4) and (DiaStr = 'Jueves')    Then CheckDiaSemana := TRUE;
   IF (DiaHoy = 5) and (DiaStr = 'Viernes')   Then CheckDiaSemana := TRUE;
   IF (DiaHoy = 6) and (DiaStr = 'Sábado')    Then CheckDiaSemana := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .CheckMA.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CheckMA (NArMemo, NArAvisos : PathStr);
Var
   NUsuario   : PathStr;
   ArUsuario  : File of T_Registro;
   Registro   : T_Registro;
   Contador   : Byte;
   CantidadM  : Byte;
   CantidadA  : Byte;
   ArMemo     : File of T_Memo;
   ArAvisos   : File of T_Aviso;
   RMemo      : T_Memo;
   RAvisos    : T_Aviso;
   DatosM     : ^T_DatosMACorto;
   DatosA     : ^T_DatosMACorto;
   CadenaF    : String;
   MaxM, MaxA : Byte;
   RevisarM   : Boolean;
   RevisarA   : Boolean;

Begin
   New (DatosM);
   New (DatosA);

   FillChar (DatosM^, SizeOf (DatosM^), 32);
   FillChar (DatosA^, SizeOf (DatosA^), 32);

   CantidadM := 0;
   CantidadA := 0;

   IF not (NArMemo = '') Then
      Begin
         Assign (ArMemo, NArMemo);
         Reset (ArMemo);

         IF IOResult = 0 Then
	         Begin
				   While not Eof (ArMemo) do
		            Begin
		               Read (ArMemo, RMemo);
                     CadenaF := RMemo.Fecha;

		               IF VerFecha (CadenaF, Hoy) Then
		                  Begin
		                     Inc (CantidadM);
		                     Insert (RMemo.Tarea, DatosM^[CantidadM], 2);
		                     Insert (RMemo.Hora,  DatosM^[CantidadM], 33);
		                  End;
		            End;

	            Close (ArMemo);
            End;
      End;

   IF not (NArAvisos = '') Then
      Begin
         Assign (ArAvisos, NArAvisos);
         Reset (ArAvisos);

         IF IOResult = 0 Then
	         Begin
		         While not Eof (ArAvisos) do
		            Begin
		               Read (ArAvisos, RAvisos);

                     CadenaF := RAvisos.Fecha;

		               IF (RAvisos.Tipo = Anual) or (RAvisos.Tipo = Mensual) Then
			               IF (VerFecha (CadenaF, Hoy)) or
			                  (VerFecha (CadenaF, Maniana)) or
			                  (VerFecha (CadenaF, Pasado)) Then
			                  Begin
			                     Inc (CantidadA);
			                     Insert (RAvisos.Evento, DatosA^[CantidadA], 2);
			                     Insert (CadenaF, DatosA^[CantidadA], 33);
			                  End;

                     IF (RAvisos.Tipo = Semanal) Then
                        IF CheckDiaSemana (RAvisos.Fecha) Then
			                  Begin
									   Inc (CantidadA);
			                     Insert (RAvisos.Evento, DatosA^[CantidadA], 2);
			                     Insert ('HOY', DatosA^[CantidadA], 33);
                           End;
		            End;
		      End;
      End;

   IF CantidadM + CantidadA = 0 Then
	   Begin
		   Dispose (DatosM);
			Dispose (DatosA);
			Exit;
      End;

   MaxM := 0; MaxA := 0;

   IF CantidadA = 0 Then MaxM := 20;
   IF CantidadM = 0 Then MaxA := 20;

   IF (MaxM = 0) and (MaxA = 0) Then
      Begin
         MaxM := 9;
			MaxA := 9;
      End;

   IF MaxA > CantidadA Then MaxA := CantidadA;
   IF MaxM > CantidadM Then MaxM := CantidadM;

   RevisarM := FALSE;
   RevisarA := FALSE;

   IF MaxM < CantidadM Then RevisarM := TRUE;
   IF MaxA < CantidadA Then RevisarA := TRUE;

   NUsuario := Copy (NArMemo, 1, Pos ('.', NArMemo) - 1) + '.ad';
   Assign (ArUsuario, NUsuario);
   Reset  (ArUsuario);
   IF IOResult <> 0 Then Exit;
   Read (ArUsuario, Registro);
   Close (ArUsuario);

   NUsuario := Registro.Nombre;

   ClrScr;
   PrintXY (1, 1, 0, 7, ' ' + NUsuario + ' ');

   GotoXY (1, 3);
   TextAttr := 12;
	BrilloOff;

   IF CantidadM > 0 Then
      Begin
         WriteLn (' -- [ Memorandum ] --');
         TextAttr := 3;

         For Contador := 1 to MaxM do
            WriteLn (DatosM^[Contador]);

         WriteLn;
      End;

   TextAttr := 12;

   IF CantidadA > 0 Then
      Begin
         WriteLn (' -- [ Avisos anuales, mensuales y semanales ] --');

         For Contador := 1 to MaxA do
            Begin
               TextAttr := 3;

		         IF Pos ('HOY', Copy (DatosA^[Contador], 32, 255)) <> 0 Then
		            Begin
		               Write (Copy (DatosA^[Contador], 1, 32));
		               TextAttr := 15 + 128;
		               WriteLn (Copy (DatosA^[Contador], 33, 255));
		            End;

		         IF Pos ('MA', Copy (DatosA^[Contador], 32, 255)) <> 0 Then
		            Begin
		               Write (Copy (DatosA^[Contador], 1, 32));
		               TextAttr := 9;
		               WriteLn (Copy (DatosA^[Contador], 33, 255));
		            End;

		         IF Pos ('Pa', Copy (DatosA^[Contador], 32, 255)) <> 0 Then
		            Begin
		               Write (Copy (DatosA^[Contador], 1, 32));
		               TextAttr := 3;
		               WriteLn (Copy (DatosA^[Contador], 33, 255));
		            End;
          End;
      End;

   IF RevisarM Then PrintXY (8,  52, 13, 0, ' Hay más datos en su memo ! ');
   IF RevisarA Then PrintXY (10, 52, 13, 0, '  Hay más recordatorios !!  ');

   Dispose (DatosM);
	Dispose (DatosA);

   TextAttr := 7;
   ReadKey;
   Beep;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│▒▒▒▌                          .Principal.                           ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
Var
   Ruta : String;

Begin
	IF Mem [$40 : $49] = 7 Then VSeg := $B000 else VSeg := $B800;

   Ruta := RArchivo (ParamStr (0));

   IF (Ruta <> '') and (Ruta [Length (Ruta)] <> '\') Then
	   Ruta := Ruta + '\';

	CheckMA (Ruta + ParamStr (1), Ruta + ParamStr (2));
End.