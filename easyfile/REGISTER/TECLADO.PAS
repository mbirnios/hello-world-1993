{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓                                                                   ▓▓▓▓}
{▓▓▓ Unidad Teclado. Tiene  funciones y  procedimientos para usar  los ▓▓▓▓}
{▓▓▓ Leds, y para verificar los estados de las teclas Ctrl, Alt, Shift ▓▓▓▓}
{▓▓▓ Usa la unidad DOS y depende en parte de BITS.                     ▓▓▓▓}
{▓▓▓                                                                   ▓▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{                                                                          }
{ Por Mariano Nicolás Birnios.                                             }
{                                                                          }
{ En este momento no se si subirlo o no a BBSs o cosas asi, para que       }
{ todos puedan usar el Unit este o aprender como se maneja el byte         }
{ de estado de teclado, pero si lo subo, y esto llega a sus manos, usted   }
{ lo puede cambiar y modificar a su gusto, pero por favor no lo suba       }
{ a ningun lado con otro nombre, ya que yo fui quien escribio todo         }
{ lo que esta leyendo, y no me gustaria ni a mi ni a nadie, que solo       }
{ cambie mi nombre y suba el resto del archivo igual.                      }
{ Lo repito, puede modificarlo como quiera para su uso sin pagarme nada    }
{ pero no lo suba con otro nombre por favor.                               }
{ Esta Unidad la hice integramente yo en ARGENTINA, aunque con el nombre   }
{ de algunas variables como RShift, LShift o SaveByte, no lo parezca. Pero }
{ asi es, y vuevlo a decir que fue hecho con orgullo en A∙R∙G∙E∙N∙T∙I∙N∙A. }
{
{ Pueden encontrarme en MP On Line, con el nombre de Tennessee, pero ojo }
{ que comparto el User con mi primo Fabian, y mi hermano Baltazar, asi }
{ que si me quieren dar criticas o decir algo pregunten primero quien es }
{ o especifique para quien es en un mail }

Unit Teclado;

Interface

Uses Dos, Bits;

Type ProcDT = Procedure;

Var
   Est      : Byte Absolute $0 : $417;  { Variable para uso rapido del }
                                        { Byte de estado del teclado }
   SaveByte : Byte;                     { Esta Variable es usada por los }
                                        { procedimientos GuardarEstado y }
                                        { RecuperarEstados }

	Proc1  : ProcDT;         { 1 Proc. mientras no se toca nada }
	Proc2  : ProcDT;         { 2 Proc. mientras no se toca nada }
	ProcF1 : ProcDT;         { Proc. si se toca F1 }

	ProcD : ProcDT;         { 1 Proc. cuando ya se toco algo   }

Procedure NoSCA;                                   { Shift, Ctrl, Alt a 0 }
Procedure NumLock (Modo : Boolean);                { NumLock On o Off }
Procedure CapsLock (Modo : Boolean);               { CapsLock On o Off }
Procedure ScrollLock (Modo : Boolean);             { ScrollLock On o Off }
Function  LeeTecla (Var Tec : Char) : Boolean;     { Lee una char del Tec }
Function  DevTecla (Var Tec : Char) : Boolean;     { Lee una tecla s/esp }
Procedure GuardaEstado;                            { Guarda byte de Teclado }
Procedure RecuperaEstado;                          { Recupera el byte  }
Function  Ctrl   : Boolean;                        { Ctrl   apretado ? }
Function  Alt    : Boolean;                        { Alt    apretado ? }
Function  RShift : Boolean;                        { RShift apretado ? }
Function  LShift : Boolean;                        { LShift apretado ? }
Function  Shift  : Boolean;                        { Shift  apretado ? }
Procedure NoHaceNada;

Implementation

Const
   CLock = 6; NLock = 5; SLock = 4;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .NoSCA.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure NoSCA;
Begin
   Est := BitOff (Est, 0);     { Pone a 0 los bits 0, 1, 2, y 3 del }
   Est := BitOff (Est, 1);     { byte de estado del teclado, que se }
   Est := BitOff (Est, 2);     { guarda y modifica con la variable  }
   Est := BitOff (Est, 3);     { Est, absoluta }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .GuardaEstado.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure GuardaEstado;
Begin
   SaveByte := Est;       { Guarda en la variable el estado actual }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .RecuperaEstado.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure RecuperaEstado;
Begin
   Est := SaveByte;       { Recupera el estado almacenado previamente }
   NoSCA;                 { Pongo a 0 los bits de Ctrl, Alt y Shift   }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .NumLock.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure NumLock (Modo : Boolean);
Var
   Mascara : Word;         { Mascara para cambiar solo el bit deseado }
Begin
	Mascara := Pot (2, NLock);  { Hago la potenciacion de 2 elevado al numero }
                           { de Bit a cambiar, para obtener por ejemplo: }
                           { 00100000 }

   IF Modo = TRUE Then
      Est := Est or Mascara
   else
      IF Bit (Est, NLock) = TRUE Then          { Cambio el estado segun }
         Est := Est xor Mascara            { el MODO }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .CapsLock.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CapsLock (Modo : Boolean);
Var
   Mascara : Word;
Begin
	Mascara := Pot (2, CLock);
                                             { TODO es igual a NumLock }
   IF Modo = TRUE Then                       { solo que el Bit es el 6 }
      Est := Est or Mascara
   else
      IF Bit (Est, CLock) = TRUE Then
         Est := Est xor Mascara
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .ScrollLock.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ScrollLock (Modo : Boolean);
Var
   Mascara : Word;
Begin
	Mascara := Pot (2, SLock);

   IF Modo = TRUE Then                        { TODO es igual a NumLock }
      Est := Est or Mascara                   { solo que el Bit es el 4 }
   else
      IF Bit (Est, SLock) = TRUE Then
         Est := Est xor Mascara
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Ctrl.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Ctrl : Boolean;            {                                     }
Begin                               {                                     }
   Ctrl := Bit (Est, 2);            {                                     }
End;                                {                                     }
                                    {                                     }

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Alt.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Alt : Boolean;             {                                     }
Begin                               {    TODOS estas funciones son para   }
   Alt := Bit (Est, 2);             {    preguntar si la tecla que se     }
End;                                {    indica esta apretada o no.       }
                                    {                                     }

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .RShift.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function RShift : Boolean;          {                                     }
Begin                               {                                     }
   RShift := Bit (Est, 0);          {                                     }
End;                                {                                     }
                                    {                                     }

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .LShift.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function LShift : Boolean;          {                                     }
Begin                               {                                     }
   LShift := Bit (Est, 1);          {                                     }
End;                                {                                     }
                                    {                                     }

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Shift.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Shift : Boolean;           {                                     }
Begin
   IF (Bit (Est, 0)) or (Bit (Est, 1)) Then Shift := TRUE else Shift := FALSE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .LeeTecla.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function LeeTecla (Var Tec : Char) : Boolean;
Var
   Reg : Registers;
Begin
   Tec      := #0;
   LeeTecla := FALSE;
   Reg.AH := 7;
   Intr ($21, Reg);

   Tec := Chr (Reg.AL);

   IF Reg.AL = 0 Then
      Begin
		   Reg.AH := 8;
		   Intr ($21, Reg);
		   Tec := Chr (Reg.AL);
         LeeTecla := TRUE;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .DevTecla.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function DevTecla (Var Tec : Char) : Boolean;
Var
   Reg : Registers;

Begin
	Tec      := #0;
   Repeat
	   DevTecla := FALSE;
	   Reg.AH := 6;             { Lea sin pausa }
	   Reg.DL := $FF;
	   Intr ($21, Reg);
      Proc1;
      Proc2;
	Until Reg.Flags AND FZero = 0;

   Tec := Chr (Reg.AL);

   IF Reg.AL = 0 Then
      Begin
		   Reg.AH := 8;
		   Intr ($21, Reg);
		   Tec := Chr (Reg.AL);
         DevTecla := TRUE;
      	IF Tec = #59 Then ProcF1;
      End;

   ProcD;
End;

Procedure NoHaceNada;
Begin
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│▒▒▒▌                Cuerpo Principal del Programa                   ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
Begin
   NoSCA;                { Inicializo poniendo a 0 SaveByte, y tambien }
   SaveByte    := 0;     { a 0 los Bits de Shift, Ctrl, y Alt }
   Proc1  := NoHaceNada;
   Proc2  := NoHaceNada;
   ProcF1 := NoHaceNada;
   ProcD  := NoHaceNada;
End.
