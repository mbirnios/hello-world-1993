{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░ Unit      : Tecs                                                  ░▓▓▓}
{▓▓▓░ Autor     : Mariano Nicolas Birnios                               ░▓▓▓}
{▓▓▓░ Contenido : Manejo de las teclas en listados.                     ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░                   Explicacion de los Procedimientos               ░▓▓▓}
{▓▓▓░───────────────────────────────────────────────────────────────────░▓▓▓}
{▓▓▓░ Todos los procedimientos funcionan con los mismos parametros.     ░▓▓▓}
{▓▓▓░ La utilidad de todos los procedimientos es gestionar el uso de    ░▓▓▓}
{▓▓▓░ las teclas de movimiento, en un listado.                          ░▓▓▓}
{▓▓▓░ Para hacer un listado, se supone que se necesitan estas vars:     ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Actual       : Posicion actual;                                   ░▓▓▓}
{▓▓▓░ Primero      : Primera posicion a imprimir;                       ░▓▓▓}
{▓▓▓░ Ultimo       : Ultima posicion a imprimir;                        ░▓▓▓}
{▓▓▓░ Total        : Total de posiciones;                               ░▓▓▓}
{▓▓▓░ MinR         : Primero renglon donde imprimir;                    ░▓▓▓}
{▓▓▓░ MaxR         : Ultimo renglon donde imprimir;                     ░▓▓▓}
{▓▓▓░ Ren          : Renglon actual donde se imprime;                   ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Deberia ser inicializadas asi:                                    ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ Actual  := 1;                                                     ░▓▓▓}
{▓▓▓░ Primero := 1;                                                     ░▓▓▓}
{▓▓▓░ Ultimo  := MaxR - MinR + 1;                                       ░▓▓▓}
{▓▓▓░ IF Ultimo > Total Then Ultimo := Total;                           ░▓▓▓}
{▓▓▓░ Ren     := MinR;                                                  ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ (Total varia segun el listado, y MinR y MaxR varian segun el pri_ ░▓▓▓}
{▓▓▓░ mer renglon donde se imprima).                                    ░▓▓▓}
{▓▓▓░                                                                   ░▓▓▓}
{▓▓▓░ La variable Boolean CambioTecs esta en TRUE si se necesita impri_ ░▓▓▓}
{▓▓▓░ mir el listado otra vez porque hubo un cambio.                    ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}

Unit Tecs;

Interface

Var
   CambioTecs : Boolean;

Procedure TecAbajo  (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Procedure TecArriba (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Procedure TecPgUp   (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Procedure TecPgDn   (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Procedure TecHome   (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Procedure TecEnd    (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);

Implementation

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .TecAbajo.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecAbajo (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Begin
	IF Actual <> Total Then
		Begin
			IF Ren = MaxR Then
				Begin
					Inc (Pri);
					Inc (Ult);
					Dec (Ren);
				End;

		   Inc (Actual);
			Inc (Ren);
			CambioTecs := TRUE;
		End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .TecArriba.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecArriba (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Begin
	IF Actual > 1 THEN
		Begin
	   	CambioTecs := TRUE;

			IF Ren = MinR THEN
	 			Begin
					Dec (Pri);
					Dec (Ult);
					Inc (Ren);
				End;

			Dec (Actual);
			Dec (Ren);
		End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .TecPgUp.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecPgUp (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Var
	PrimeraPagina : Boolean;

Begin
	IF Actual = 1 then Exit;

	PrimeraPagina := FALSE;
	CambioTecs := TRUE;

	Pri    := Pri - (MaxR - MinR);
	Ult    := Pri + (MaxR - MinR);
	Actual := Actual - (MaxR - MinR);

	IF Pri < -(MaxR - MinR) + 2 Then PrimeraPagina := TRUE;

	IF Pri < 1 Then
		Begin
			Pri    := 1;
			Ult    := 1 + (MaxR - MinR);
			Ren    := MaxR;
			Actual := Ult;
		End;

	IF PrimeraPagina = TRUE Then
		Begin
			Pri    := 1;
			Ult    := (MaxR - MinR) + 1;
			Actual := Pri;
			Ren    := MinR;
			IF Ult > Total Then Ult := Total;
		End;
End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .TecPgDn.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecPgDn (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Var
	UltimaPagina : Boolean;

Begin
	UltimaPagina := FALSE;
	IF Actual <> Total THEN
		Begin
			CambioTecs := TRUE;
			Ult    := Ult + (MaxR - MinR);
			Pri    := Ult - (MaxR - MinR);
			Actual := Actual + (MaxR - MinR);

			IF Ult > Total + (MaxR - MinR) - 1 Then UltimaPagina := TRUE;

			IF Ult > Total Then
				Begin
					Ult    := Total;
					Pri    := Ult - (MaxR - MinR);
					Actual := Ult - (MaxR - MinR);
					Ren    := MinR;
				End;

			IF UltimaPagina = TRUE THEN
				Begin
					Ult    := Total;
					Pri    := Ult - (MaxR - MinR);
					IF Pri < 1 Then Pri := 1;
					Actual := Ult;
					Ren    := MaxR;
				End;
		End;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .TecHome.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecHome (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Begin
	IF Actual <> 1 THEN
	  	Begin
			CambioTecs := TRUE;
   		Actual     := 1;
	     	Ren        := MinR;
	   	Pri        := 1;
	      Ult        := Pri + (MaxR - MinR);
         IF Ult > Total Then Ult := Total;
		End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .TecEnd.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TecEnd (Var Actual, Total, Ren, MinR, MaxR, Pri, Ult : Integer);
Begin
	IF Actual <> Total Then
		Begin
			CambioTecs := TRUE;
         Ult    := Total;
         Actual := Total;

			IF Total >= (MaxR - MinR + 1) THEN
	         Begin
	           	Ren := MaxR;
					Pri := Ult - (MaxR - MinR);
	        	End
			else
				Begin
					Ren := MinR + Total;
					Pri := 1;
				End;
		End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│▒▒▒▌                        Inicializacion                          ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
Begin
   CambioTecs := FALSE;
End.