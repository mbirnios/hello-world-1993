{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░ Unit      : Teclado                                               ░▓▓▓}
{▓▓▓░ Autor     : Mariano Nicolas Birnios                               ░▓▓▓}
{▓▓▓░ Contenido : Procedimiento para el manejo del teclado.             ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░                   Explicacion de los Procedimientos               ░▓▓▓}
{▓▓▓░───────────────────────────────────────────────────────────────────░▓▓▓}
{▓▓▓░ NumLock         : Prende o apaga el NumLock.                      ░▓▓▓}
{▓▓▓░ CapsLock        : Prende o apaga el CapsLock.                     ░▓▓▓}
{▓▓▓░ ScrollLock      : Prende o apaga el ScrollLock.                   ░▓▓▓}
{▓▓▓░ Ctrl            : Ctrl presionado ?                               ░▓▓▓}
{▓▓▓░ Alt             : Alt presionado ?                                ░▓▓▓}
{▓▓▓░ RShift          : Shift derecho presionado ?                      ░▓▓▓}
{▓▓▓░ LShift          : Shift izquierda presionado ?                    ░▓▓▓}
{▓▓▓░ Shift           : Algun Shift presionado ?                        ░▓▓▓}
{▓▓▓░ SalvarEstado    : Salva el estador del Byte de teclado.           ░▓▓▓}
{▓▓▓░ RecuperarEstado : Recupera el estado anteriormente salvado.       ░▓▓▓}
{▓▓▓░ Pause           : Hace una pausa (Con las ventajas de LeeTecla).  ░▓▓▓}
{▓▓▓░ LBuffer         : Limpia el Buffer de teclado.                    ░▓▓▓}
{▓▓▓░────────────┬──────────────────────────────────────────────────────░▓▓▓}
{▓▓▓░ ,LeeTecla, │ FUNCION                                              ░▓▓▓}
{▓▓▓░────────────┘                                                      ░▓▓▓}
{▓▓▓░ Entradas: Tec : Char;    (No importa su valor)                    ░▓▓▓}
{▓▓▓░ Salida  : Devuelve una valor Boolean, y la variable Tec con un    ░▓▓▓}
{▓▓▓░           valor asignado.                                         ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Esta Funcion espera hasta que se pulse una tecla. Cuando se pulsa ░▓▓▓}
{▓▓▓░ una, devuelve el valor Boolean correspondiente a el tipo de tecla ░▓▓▓}
{▓▓▓░ presionada: TRUE si es especial, FALSE si no lo es. Ademas, en la ░▓▓▓}
{▓▓▓░ variable Tec, devuelve el Caracter pulsado.                       ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ LeeTecla tambien soporta el uso de procedimiento mientras no se   ░▓▓▓}
{▓▓▓░ pulsan teclas. ¿ Para que sirve ? Por ejemplo para poner un sal_  ░▓▓▓}
{▓▓▓░ va pantallas en un programa (Mientras no se toca una tecla, se    ░▓▓▓}
{▓▓▓░ debe verificar si es tiempo de activar el Salva Pantallas).       ░▓▓▓}
{▓▓▓░ Consta de los siguientes procedimientos:                          ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Proc1      - Se ejecuta mientras no se pulsan teclas.             ░▓▓▓}
{▓▓▓░ Proc2      - Idem Proc1.                                          ░▓▓▓}
{▓▓▓░ Proc2      - Idem Proc1.                                          ░▓▓▓}
{▓▓▓░ ProcD      - Se ejecuta despues de una pulsacion (Con el ejemplo  ░▓▓▓}
{▓▓▓░             (del salva Pantalallas, serviria para inicializar un  ░▓▓▓}
{▓▓▓░             contador cada vez que el usuario pulsa una tecla).    ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Para usar estos procedimientos, se debe hacer lo siguiente:       ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Proc1 := Nombre_Mi_Procedimiento.                                 ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Acordarse que ninguno puede tener parametros.                     ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{$F+}
Unit Teclado;

Interface

Uses Dos;

Const F1 = #59;
Const F2 = #60;
Const F3 = #61;
Const F4 = #62;
Const F5 = #63;
Const F6 = #64;
Const F7 = #65;
Const F8 = #66;
Const F9 = #67;
Const F0 = #68;

Const ASCII : Array [1..85] of Char = (#27,#49,#50,#51,#52,#53,#54,#55,#56,#57,#48,#45,#61,#8,#9,#81,#87,#69,#82,#84,#89,
                                       #85,#73,#79,#80,#123,#125,#13,#0,#65,#83,#68,#70,#71,#72,#74,#75,#76,#58,#34,#126,#0,
													#124,#90,#88,#67,#86,#66,#78,#77,#60,#62,#63,#0,#0,#0,#32,#0,#84,#85,#86,#87,#88,#89,
													#90,#91,#92,#93,#0,#0,#55,#56,#57,#45,#52,#0,#54,#43,#49,#50,#51,#48,#46,#135,#136);

Type T_ProcDT   = Procedure;
Var
   Especial   : Boolean;
   Tec        : Char;
	Proc1      : T_ProcDT;
	Proc2      : T_ProcDT;
   Proc3      : T_ProcDT;
	ProcD      : T_ProcDT;
	ProcF1     : T_ProcDT;

Procedure NumLock          (Modo : Boolean);
Procedure CapsLock         (Modo : Boolean);
Procedure ScrollLock       (Modo : Boolean);
Procedure SalvarEstado;
Procedure RecuperarEstado;
Function  Ctrl   : Boolean;
Function  Alt    : Boolean;
Function  RShift : Boolean;
Function  LShift : Boolean;
Function  Shift  : Boolean;
Function  LeeTecla   (Var Tec : Char) : Boolean;
Procedure Pause;
Procedure LBuffer;

Implementation

Const ShiftDer = 1;
Const ShiftIzq = 2;
Const Control  = 4;
Const AltX     = 8;
Const SLock    = 16;
Const NLock    = 32;
Const CLock    = 64;

Var
   Est        : Byte Absolute $0 : $417;      { Byte de estado del teclado }
   SaveByte   : Byte;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .SalvarEstado.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SalvarEstado;
Begin
   SaveByte := Est;       { Guarda en la variable el estado actual }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .RecuperarEstado.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure RecuperarEstado;
Begin
   Est := SaveByte;       { Recupera el estado almacenado previamente }
   Est := Est and not (ShiftDer or ShiftIzq or AltX or Control);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .NumLock.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure NumLock (Modo : Boolean);
Begin
   IF Modo = TRUE Then
      Est := Est or NLock
   else
      Est := Est and not  NLock;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .CapsLock.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CapsLock (Modo : Boolean);
Begin
   IF Modo = TRUE Then
      Est := Est or CLock
   else
      Est := Est and not CLock;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .ScrollLock.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ScrollLock (Modo : Boolean);
Begin
   IF Modo = TRUE Then
      Est := Est or SLock
   else
      Est := Est and not SLock;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Ctrl.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Ctrl : Boolean;
Begin
   Ctrl := Est AND Control <> 0;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Alt.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Alt : Boolean;
Begin
   Alt := Est AND AltX <> 0;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .RShift.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function RShift : Boolean;
Begin
   RShift := Est AND ShiftDer <> 0;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .LShift.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function LShift : Boolean;
Begin
   LShift := Est AND ShiftIzq <> 0;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Shift.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Shift : Boolean;
Begin
   Shift := (Est and ShiftDer <> 0) or (Est and ShiftIzq <> 0);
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
	Tec := #0;
	Repeat
	   LeeTecla := FALSE;
	   Reg.AH := 6;             { Lea sin pausa }
	   Reg.DL := $FF;
	   Intr ($21, Reg);
		Proc1;
		Proc2;
      Proc3;
	Until Reg.Flags AND FZero = 0;

	Tec := Chr (Reg.AL);

	IF Reg.AL = 0 Then
		Begin
		   Reg.AH := 8;
		   Intr ($21, Reg);
		   Tec := Chr (Reg.AL);
			LeeTecla := TRUE;
			IF Tec = #59 Then ProcF1;
	End;

	ProcD;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Pause.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Pause;
Begin
	Especial := LeeTecla (Tec);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .LBuffer.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LBuffer;
Var
   CabezaBuffer : Byte Absolute $0040:$001A;
   ColaBuffer   : Byte Absolute $0040:$001C;
Begin
   CabezaBuffer := ColaBuffer;

   { Cuando la cabeza y la cola del Buffer apuntan al mismo lugar,  }
   { este esta vacio. En las direcciones mencionadas estan los pun_ }
   { teros a la Cabeza y Cola del Buffer.                           }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .NoHaceNada.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure NoHaceNada;
Begin
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│▒▒▒▌                        Inicializacion                          ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
Begin
   SaveByte   := 0;
   Est        := Est and not (ShiftDer or ShiftIzq or AltX or Control);
	Proc1      := NoHaceNada;
	Proc2      := NoHaceNada;
   Proc3      := NohaceNada;
	ProcF1     := NoHaceNada;
	ProcD      := NoHaceNada;
End.
