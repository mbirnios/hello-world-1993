Unit Procedim;
{$O+}

Interface

Uses Dos, Crt, Globales;

{ Declaracion de Variables }

CONST
   SI = -1;
   NO =  0;

Function  Left (Texto : String; Long : Byte) : String;
Function  Space (Posi : Byte) : String;
Function  St (Cant : Byte; Car : String): String;
Procedure Beep;
Procedure LBuffer;
Procedure BackSpace (Var Cadena : String);
Function  Existe (FileName : String): Boolean;
Procedure SalvaAttr (Archivo : String);
Procedure RecuperaAttr (Archivo : String);

Implementation
Var
   Contador : Byte;

Function Existe (FileName : String): Boolean;
Var
   F : File;
Begin
   {$I-}
   Assign (F, FileName);
   Reset(F); Close(F);
   Existe := (IOResult = 0) AND (FileName <> '');
   {$I+}
End;


Procedure BackSpace (Var Cadena : String);
Begin
   IF Length (Cadena) <> 0 Then
	   Cadena := Left (Cadena, Length (Cadena) - 1);
End;

Procedure LBuffer;
Var
   Reg   : Registers;
Begin
   Port[$60] := 0;

   Repeat
	   Reg.AH := 6;             { Lea sin pausa }
	   Reg.DL := $FF;           { Flag de 0 a 1 si no habia car }
	   Intr ($21, Reg);
	Until Reg.FLAGS AND FZero <> 0;
End;

Function  St (Cant : Byte; Car : String): String;
Var
   Cad : String;
   Num : byte;
Begin
   Cad := '';
   FOR Num := 1 TO Cant DO
      Insert (Car, Cad, Num);
   St := Cad;
End;

Procedure Beep;
Var
   Snd : Word;
Begin

   Sound (5000);
   Delay (100);
   Sound (10000);
   Delay (200);
   NoSound;

  { Contador := 0;
   Repeat
      FOR Snd := 150 TO 8250 DO
          Sound(Snd);
      Delay(100);
      NoSound;
      Inc(Contador);
   Until Contador = 2; }
End;

Procedure UCase (Var Txt : String);
Begin
   FOR Contador := 1 TO Length(Txt) DO
       Txt[Contador] := UpCase(Txt[Contador]);
End;

Function Space (Posi : Byte) : String;
Var
   Cadena : String;
Begin
   Cadena := '';
   Contador := 1;
   Repeat
      Cadena := Cadena + ' ';
      Inc(Contador);
   Until Contador = Posi;
   Space := Cadena;
End;

Function Left;
Begin
   Left := Copy(Texto, 1, Long);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .SalvaAttr.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SalvaAttr (Archivo : String);
Var
   F : File;
Begin
   Inc (AttrCount);
   Assign (F, Archivo);
	GetFAttr (F, SaveAttr[AttrCount]);
   SetFAttr (F, 0);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .RecuperaAttr.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure RecuperaAttr (Archivo : String);
Var
   F : File;
Begin
   Assign (F, Archivo);
	SetFAttr (F, SaveAttr[AttrCount]);
   Dec (AttrCount);
End;
End.
