{$M 65520, 0, 0}
Program Ef_Ver;          { Visualizador de archivos del Easy-File }

Uses Crt, Pantalla, Procedim, Dos, Globales, Viewer, Teclado, Tec, Norm, Hex_View;

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒   Principal : Procedimiento principal   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
Procedure Principal;
Var
   Tecla      : Char;
   Especial   : Boolean;
Begin
   Datos[0] := Cad64 + Cad64 + Cad64 + Cad64;

   TextoInit;

   TomarDatos;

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
               #61: { F3 } Buscar;
               #62: { F4 } Begin
					               Exec (RutaEF + '\ef_calc.exe', '');
                              IF DosError <> 0 Then
                                 IF DosError = 8 Then
                                    Mensaje (' No hay memoria suficiente para EF_Calc v1.0 ')
                                 else
                                    Mensaje (' No se puede ejecutar EF_CALC.EXE ')
                           End;
               #80: TecAbajo;
               #72: TecArriba;
               #77: TecDerecha;
               #75: TecIzquierda;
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
				   DirMas:   MasDatos;
				   DirMenos: MenosDatos;
               DirHome:  TomarDatos;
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

{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒   Cuerpo principal del programa   ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
{▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒}
Begin
   Cursor (NO);
   Color (7, 0); ClrScr;
   IF not Init Then
	   Begin
		   SaleEf_Ver;
   		Exit;
      End;

   Repeat
	   Case Modo Of
		   1: Principal;
         2: Normal;
         3: Hex;
      End;
   Until Modo = 0;
	RecuperaAttr (Nombre);
	Color (7, 0);
End.