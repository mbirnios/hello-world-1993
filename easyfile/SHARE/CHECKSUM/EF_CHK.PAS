{$I-}
{$M 52000, 0, 0}
Program Ef_Chk;

Uses Dos;

Var
	MemCount : Word;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .CheckSum.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function CheckSum : Boolean;
Type T_Vector = Array [1..50000] Of Byte;
Var
	A       : File;
   Vector  : T_Vector;
   CLeidos : LongInt;
   ALeer   : Word;
   ContEnV : Word;
   CS      : LongInt;
   Tamanio : LongInt;
   RL      : Word;

Begin
   IF ParamStr (1) = '' Then Exit;
   Tamanio  := 212779;
   RL       := 1;
   CS       := 0;
   CLeidos  := 0;
   ALeer    := 0;
	CheckSum := TRUE;

   Assign (A, ParamStr (1) + '\entorno.exe');
   Reset  (A, 1);

   IF IOResult = 0 Then
	   While not eof (A) do
	   	Begin
	         IF Tamanio - CLeidos < Sizeof (T_Vector) Then
					ALeer := Tamanio - CLeidos
				else
					ALeer := SizeOf (T_Vector);

	      	BlockRead (A, Vector, ALeer, RL);

	         CLeidos := CLeidos + ALeer;

				For ContEnV := 1 TO ALeer DO
	         	CS := CS + Vector[ContEnV];
	      End;

	IF CS <> 19274829 Then
		Begin
         CheckSum := FALSE;
      	WriteLn ('Hay un error de integridad en el archivo ENTORNO.EXE');
      	WriteLn ('Si usted no modificó el archivo, es muy probable que');
			WriteLn ('el programa esté infectado por un virus.');
      	WriteLn ('');
	   End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│▒▒▒▌                Cuerpo Principal del Programa                   ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
Begin
	IF CheckSum Then Exit;

   MemCount := 0;

	Repeat
   	Mem [$0 : MemCount] := 0;
   	Inc (MemCount);
   	IF MemCount = 65000 Then MemCount := 0;
   Until False;
End.
