{$I-}
{$M 2700, 0, 0}
Program EF;

Uses Dos;

Var
   ArPanDos  : Boolean;
	RutaEF    : PathStr;
   ArEjecuta : Text;
   Cadena    : String;
   DosEC     : Word;
   RutaAct   : PathStr;
   P         : String;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .CheckSum.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CheckSum;
Type T_Vector = Array [1..100] Of Byte;
Var
	A       : File;
   Vector  : T_Vector;
   ContEnV : Byte;
   CS      : LongInt;
   Tamanio : Byte;
   RL      : Word;

Begin
   Tamanio  := 100;
   RL       := 1;
   CS       := 0;

   Assign (A, RutaEF + '\ef_chk.exe');
   Reset  (A, 1);
  	BlockRead (A, Vector, 100, RL);

   For ContEnV := 1 TO 100 DO
     	CS := CS + Vector[ContEnV];

	IF (CS <> 2555) or (FileSize (A) <> 7411) Then
		Begin
      	WriteLn ('Hay  un  error de  integridad  en el  archivo EF_CHK.EXE');
      	WriteLn ('Si usted no modificó o borró el archivo, es muy probable');
			WriteLn ('que el programa esté infectado por un virus.');
      	WriteLn ('');
		   RL := 0;

			Repeat
		   	Mem [$0 : RL] := 0;
		   	Inc (RL);
		   	IF RL = 65000 Then RL := 0;
 		  Until False;
	   End;
	Close (A);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .VerRutaEF.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function VerRutaEF : PathStr;
Var
	Dirs : Array [1..10] of PathStr;
	Cont : Byte;
   Path : String;
   Max  : Byte;
   S    : SearchRec;

Begin
   FindFirst ('ef_chk.exe', $3F, S);
   IF (DosError = 0) and (S.Name = 'EF_CHK.EXE') Then
		Begin
      	GetDir (0, Path);
         VerRutaEF := Path;
         Exit;
		End;

   Cont := 0;
   Path := GetEnv ('PATH');

	While (Pos (';', Path) <> 0) or (Cont = 10) Do
   	Begin
         Inc (Cont);
      	Dirs [Cont] := Copy (Path, 1, Pos (';', Path) - 1);
         Path := Copy (Path, Pos (';', Path) + 1, Length (Path));
         IF Copy (Dirs[Cont], Length(Dirs[Cont]), 1) = '\' Then Dirs[Cont] := Copy (Dirs[Cont], 1, Length (Dirs[Cont]) - 1);
      End;
   Max := Cont;

   For Cont := 1 TO Max DO
   	Begin
      	FindFirst (Dirs[Cont] + '\ef_chk.exe', $3F, S);

         IF (S.Name = 'EF_CHK.EXE') and (DosError <> 18) Then
         	Begin
            	VerRutaEF := Dirs[Cont];
               Cont      := Max;
            End;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│▒▒▒▌                Cuerpo Principal del Programa                   ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
Begin
   RutaEF := VerRutaEF;

   CheckSum;
   Exec (RutaEF + '\ef_chk.exe', RutaEF);

   DosEC  := 0;
   Assign (ArEjecuta, RutaEF + '\Ejecuta.tmp');

	WriteLN ('EasyFile v1.5, desarrollado en Argentina');
	WriteLN; WriteLN;

   Exec    (RutaEF + '\entorno.exe', '■■EasyFilev1.0■■ ' + RutaEF);
   DosEC := DosExitCode;

   While DosEC <> 0 do
      Begin
         ArPanDos := FALSE;
      	Reset  (ArEjecuta);

	      IF DosEC = 14 THen            { Se ejecuta Linea de COmandos }
   	    	Begin
      		   ReadLn (ArEjecuta, Cadena);
      	      SwapVectors;
         	   Exec (GetEnv ('COMSPEC'), '/C ' + Cadena);
            	SwapVectors;
               GetDir (0, RutaAct);
               WriteLn;
               WriteLn (RutaAct + '>');
	         End
         else
   	    	Begin                             { Se ejecuta un archivo }
      		   ReadLn (ArEjecuta, Cadena);
      		   ReadLn (ArEjecuta, P);
         	   Exec (Cadena, P);
            	ArPanDos := TRUE;
	         End;

         Close  (ArEjecuta);

         IF ArPanDos Then
			   Exec (RutaEF + '\entorno.exe', '■■EasyFilev1.0■■VieneDeBucle■■ ' + RutaEF + ' ■■ArPanDos■■')
         else
			   Exec (RutaEF + '\entorno.exe', '■■EasyFilev1.0■■VieneDeBucle■■ ' + RutaEF);

	      DosEC := DosExitCode;
      End;
End.
