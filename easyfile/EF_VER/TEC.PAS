Unit Tec;

Interface

Uses Globales;

Procedure TecArriba;
Procedure TecAbajo;
Procedure TecDerecha;
Procedure TecIzquierda;
Procedure TecPageDn (ABajar : Byte);
Procedure TecPageUp (ASubir : Byte);
Procedure TecEnd;
Procedure TecHome;

Implementation

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒      Tecla     A R R I B A      ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure TecArriba;
Begin
   IF (Primero = 1) AND (PrimerLinea <> 1) Then
      Begin
         Direccion  := DirMenos;
		   DebeCargar := TRUE;
      End;

   IF PrimerLinea > 1 Then
      Begin
         Dec (Primero);
         Dec (Ultimo);
         Dec (PrimerLinea);
         Dec (UltimaLinea);
         Dec (Linea);
      End;
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒      Tecla     A B A J O        ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure TecAbajo;
Begin
   IF Ultimo = MaxLines Then
      Begin
         Direccion  := DirMas;
		   DebeCargar := TRUE;
      End;

   IF UltimaLinea < Total Then
      Begin
         Inc (Primero);
         Inc (Ultimo);
         Inc (PrimerLinea);
         Inc (UltimaLinea);
         Inc (Linea);
      End;
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒      Tecla     E N D            ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure TecEnd;
Begin
   IF UltimaLinea = Total Then Exit;
   IF (Total < MaxLines) Then
      Begin
         Ultimo      := Total;
         Primero     := Total - Maximo + 1;
         UltimaLinea := Ultimo;
         PrimerLinea := Primero;
         Linea       := Primero;
      End
   else
      Begin
  	      DebeCargar  := TRUE;
     	   Direccion   := DirMas;
        	UltimaLinea := Total;
         PrimerLinea := Total - Maximo + 1;
  	      Linea       := PrimerLinea - 1;
     	End;
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒      Tecla     H O M E          ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure TecHome;
Begin
   IF PrimerLinea <> 1 Then
      Begin
         PrimerLinea := 1;
         UltimaLinea := Maximo;
         Primero     := 1;
         Ultimo      := Maximo;
         Linea       := 0;
         DebeCargar  := TRUE;
         Direccion   := DirHome;
      ENd;
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒      Tecla     D E R E C H A    ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure TecDerecha;
Begin
   IF Col + 80 < 256 Then Col := Col + 2;
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒      Tecla  I Z Q U I E R D A   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure TecIzquierda;
Begin
   If Col > 0 Then Col := Col - 2;
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒      Tecla  PAGE  DOWN          ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure TecPageDn (ABajar : Byte);
Var
   Cont : Byte;
Begin
   SeguirUpDn := Abajo;

   IF UltimaLinea < Total Then
      FOR UpDn := ABajar DOWNTO 1 DO
         Begin
			   TecAbajo;
            IF DebeCargar Then Exit;
         End;

   SeguirUpDn := 0;
   UpDn       := 0;
End;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒      Tecla  PAGE  UP            ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}

Procedure TecPageUp (ASubir : Byte);
Var
   Cont : Byte;
Begin
   SeguirUpDn := Arriba;

   IF PrimerLinea <> 1 Then
      FOR UpDn := ASubir DOWNTO 1 DO
         Begin
			   TecArriba;
            IF DebeCargar Then Exit;
         End;

   SeguirUpDn := 0;
   UpDn       := 0;
End;
End.