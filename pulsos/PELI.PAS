{$M 60000,0,655360}
{$I-}
Uses Dos, Crt, Unidad;

{$L IMAGEN.OBJ}
{$L P_BORRAR.OBJ}
{$L P_INGRE.OBJ}
{$L P_LISTA.OBJ}
{$L PRESENTA.OBJ}

Procedure Presenta;        External;
Procedure Presenta_Width;  External;
Procedure Presenta_Depth;  External;
Procedure Presenta_Length; External;

Type T_PantallaMsg = array [0..3999] of Byte;

Const
   PresentaPtr       : ^T_PantallaMsg = @Presenta;
   PresentaWidthPtr  : ^Integer    = @Presenta_Width;
   PresentaDepthPtr  : ^Integer    = @Presenta_Depth;
   PresentaLengthPtr : ^Integer    = @Presenta_Length;

Type T_Registro = Record
   Nombre  : String[30];
   Dia     : Byte;
   Mes     : Byte;
   Anio    : Word;
   Hora    : Byte;
   Minutos : Byte;
   DiaDeSemana : String [9];
   Canal   : Byte;
End;

Type T_Lista = Array [1..100] Of String [71];
Type T_Datos = Array [1..100] Of T_Registro;

Type T_Fecha = Record
   Dia  : Word;
   Mes  : Word;
   Anio : Word;
   DiaDeSemana : Word;
End;

Procedure Imagen; External;
Procedure P_Borrar; External;
Procedure P_Ingre; External;
Procedure P_Lista; External;

Procedure Instalar; Forward;
Procedure ChkVistas (Mensaje : Boolean); Forward;
Procedure OrdenarDatos (Var Datos : T_Datos; Total : Byte); Forward;
Procedure Terminar (ErrorLevel : Byte); Forward;

Var
   Fecha    : T_Fecha;
   NArchivo : String;
   NRuta    : String;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Ingresar.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Ingresar;
Var
   Archivo   : File;
   NumLeidos : Integer;
   Registro  : T_Registro;
   Datos     : ^T_Datos;
   Dev       : Byte;
   Cadena    : String;
   Cadena2   : String;
   Codigo    : Integer;
   Auxiliar1 : T_Registro;
   Auxiliar2 : Byte;
   Total     : Byte;

Begin
   FillChar (Registro, SizeOF (T_Registro), 0);
   Move (Pointer(@P_Ingre)^, Ptr (VSeg, 0)^, 4000);

   Cadena := '';
   Color (0, 7);
   Dev := Intro (30, 11, 29, '+++++-', Cadena);
   IF (Dev <> 0) or (Cadena = '') Then Exit;
   Registro.Nombre := Cadena;

   Repeat
   	Cadena := '';
   	Color (0, 7);
   	Dev := Intro (2, 12, 29, '--+--+', Cadena);
   	IF (Dev <> 0) Then Exit;
   	Val (Cadena, Registro.Dia, Codigo);
   Until Registro.Dia < 32;

   IF Registro.Dia = 0 then
      Begin
         Registro.Dia := Fecha.Dia;
         Str (Fecha.Dia, Cadena);
         RowCol (12, 30, Cadena);
      End;

   Repeat
   	Cadena := '';
   	Color (0, 7);
   	Dev := Intro (2, 13, 29, '--+--+', Cadena);
   	IF (Dev <> 0) Then Exit;
   	Val (Cadena, Registro.Mes, Codigo);
   Until Registro.Mes < 13;

   IF Registro.Mes = 0 then
      Begin
         Registro.Mes := Fecha.Mes;
         Str (Fecha.Mes, Cadena);
         RowCol (13, 30, Cadena);
      End;

   Cadena := '';
   Color (0, 7);
   Dev := Intro (4, 14, 29, '--+--+', Cadena);
   IF (Dev <> 0) Then Exit;
   Val (Cadena, Registro.Anio, Codigo);

   IF Registro.Anio < 1996 then
      Begin
         Registro.Anio := Fecha.Anio;
         Str (Fecha.Anio, Cadena);
         RowCol (14, 30, Cadena);
      End;

   Repeat
   	Cadena := '';
   	Color (0, 7);
   	Dev := IntroCTipo (15, 29, '##:##', Cadena);
   	IF (Dev <> 0) Then Exit;
   	Val (LRTrim(Copy (Cadena, 1, 2)), Registro.Hora, Codigo);
   	Val (LRTrim(Copy (Cadena, 4, 2)), Registro.Minutos, Codigo);
   Until not ((Registro.Hora = 24) AND (Registro.Minutos > 0));

   IF Registro.Hora + Registro.Minutos = 0 Then
      Begin
         Dec (Registro.Dia);
         Registro.Hora := 24;
      End;

   Cadena := '';
   Color (0, 7);
   Dev := Intro (2, 16, 29, '--+---', Cadena);
   IF (Dev <> 0) or (Cadena = '') Then Exit;
   Val (Cadena, Registro.Canal, Codigo);

   Auxiliar1 := Registro;

   IF Auxiliar1.Mes <= 2 THEN
      Begin
         Auxiliar1.Mes  := Auxiliar1.Mes + 12;
         Auxiliar1.Anio := Auxiliar1.Anio - 1;
      End;

   With Auxiliar1 do
      Auxiliar2 := (Dia + 2 * Mes + 3 * (Mes + 1) div 5 + Anio + Anio div 4 - Anio div 100 + Anio div 400 + 2) MOD 7;

   IF Auxiliar2 = 0 THEN Auxiliar2 := 7;

   Case Auxiliar2 Of
      1: Registro.DiaDeSemana := 'Domingo';
      2: Registro.DiaDeSemana := 'Lunes';
      3: Registro.DiaDeSemana := 'Martes';
      4: Registro.DiaDeSemana := 'Miércoles';
      5: Registro.DiaDeSemana := 'Jueves';
      6: Registro.DiaDeSemana := 'Viernes';
      7: Registro.DiaDeSemana := 'Sábado';
   End;

   New (Datos);
   FillChar (Datos^, SizeOf (T_Datos), 0);

   Assign (Archivo, NArchivo);
   Reset  (Archivo);

   IF IOResult = 0 Then
      Begin
         BlockRead (Archivo, Datos^, SizeOf (T_Datos), NumLeidos);
         Total := TArchivo (NArchivo) div SizeOf (T_Registro);
         Close (Archivo);
      End
   else
      Total := 0;

   Inc (Total);

   Datos^[Total] := Registro;

   OrdenarDatos (Datos^, Total);

   ReWrite (Archivo);
   IF IOResult <> 0 Then Terminar (1);

   ReWrite (Archivo, 1);
   BlockWrite (Archivo, Datos^, SizeOf (T_Registro) * (Total), NumLeidos);
   Close (Archivo);

   Dispose (Datos);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .PrepararDatos.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PrepararDatos (Datos : T_Datos; Var Lista : T_Lista; Total : Byte);
Var
   Contador : Byte;
   Cadena   : String;
   Auxiliar : String;

Begin
   For Contador := 1 to Total do
      Begin
         Lista [Contador] := '                                                                        ';
         Insert (' '+ Datos [Contador].Nombre, Lista [Contador], 1);
         Insert ('-', Lista [Contador], 35);

         Insert (Datos [Contador].DiaDeSemana, Lista [Contador], 37);

         Str (Datos [Contador].Dia, Auxiliar);
         IF Length (Auxiliar) = 1 Then Auxiliar := '0' + Auxiliar;
         Cadena :=  Auxiliar + '/';
         Str (Datos [Contador].Mes, Auxiliar);
         IF Length (Auxiliar) = 1 Then Auxiliar := '0' + Auxiliar;
         Cadena := Cadena + Auxiliar + '/';
         Str (Datos [Contador].Anio, Auxiliar);
         IF Length (Auxiliar) = 1 Then Auxiliar := '0' + Auxiliar;
         Cadena := Cadena + Copy (Auxiliar, 3, 2);
         Insert (Cadena, Lista [Contador], 47);
         Insert ('-', Lista [Contador], 56);

         Str (Datos [Contador].Hora, Auxiliar);
         IF Length (Auxiliar) = 1 Then Auxiliar := '0' + Auxiliar;
         Cadena := Auxiliar + ':';
         Str (Datos [Contador].Minutos, Auxiliar);
         IF Length (Auxiliar) = 1 Then Auxiliar := '0' + Auxiliar;
         Cadena := Cadena + Auxiliar;

         Insert (Cadena, Lista [Contador], 58);
         Insert ('-', Lista [Contador], 64);

         Str (Datos [Contador].Canal, Cadena);
         Insert (Cadena, Lista [Contador], 68);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .HacerListado.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function HacerListado (Lista : T_Lista; Total : Integer) : Integer;
Var
   P, U, A, R, T, MinR, MaxR : Integer;
   Contador : Byte;
   Reng     : Byte;

Begin
   MinR := 11;
   MaxR := 17;
   A    := 1;
   P    := 1;
   R    := MinR;
   T    := Total;
   U    := T;
   IF U > (MaxR - MinR + 1) Then U := (MaxR - MinR + 1);

   Repeat
      Reng := MinR;
      For Contador := P to U do
         Begin
            IF Contador = A Then Color (7, 0) else Color (0, 7);
            RowCol (Reng, 5, Lista [Contador]);
            Inc (Reng);
         End;

      Especial := LeeTecla (Tec);

      IF Especial Then
         Case Tec Of
	         #80: TecAbajo  (A, T, R, MinR, MaxR, P, U);
	         #72: TecArriba (A, T, R, MinR, MaxR, P, U);
	         #71: TecHome   (A, T, R, MinR, MaxR, P, U);
	         #79: TecEnd    (A, T, R, MinR, MaxR, P, U);
	         #73: TecPgUp   (A, T, R, MinR, MaxR, P, U);
	         #81: TecPgDn   (A, T, R, MinR, MaxR, P, U);
	         #77:; #75:;
         End

   Until (Tec = #27) or (Tec = #13);
   IF Tec = #13 Then HacerListado := A else HacerListado := 0;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .FechaVal.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function FechaVal (Registro : T_Registro) : LongInt;
Var
   A, M, D : LongInt;
Begin
   With Registro Do
      Begin
		   A := Anio * 1000000;
         M := Mes; M := M * 10000;
         D := Dia; D := D * 100;
   End;

   FechaVal := A + M + D + Registro.Hora;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .OrdenarDatos.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure OrdenarDatos (Var Datos : T_Datos; Total : Byte);
Var
   Contador : Byte;
   I        : Byte;
   Auxiliar : T_Registro;
   Encontro : Boolean;       { Si se hizo un cambio en el ultimo proceso }

Begin
   Contador := Total;
   Encontro := TRUE;

   While (Encontro = TRUE) AND (Contador >= 1) DO
      Begin
         Encontro := FALSE;
         For I := 2 To Total Do
            Begin

            IF FechaVal (Datos[I - 1]) > FechaVal (Datos[I]) Then
               Begin
                  Auxiliar     := Datos[I];
                  Datos[I]     := Datos[I - 1];
                  Datos[I - 1] := Auxiliar;
                  Encontro := TRUE;
               End;
            end;
         Dec (Contador);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .BorrarDeArchivo.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure BorrarDeArchivo (Nombre : String; Posicion : Byte);
Var
   Datos       : ^T_Datos;
   Auxiliar    : ^T_Datos;
   Archivo     : File;
   NumLeidos   : Integer;
   NumEscritos : Integer;
   Total       : Byte;
   Contador    : Byte;
   ContadorAux : Byte;

Begin
   New (Datos);
   New (Auxiliar);

   FillChar (Auxiliar^, SizeOf (T_Datos), 0);
   FillChar (Datos^, SizeOf (T_Datos), 0);

   Assign (Archivo, NArchivo);
   Reset  (Archivo);

   BlockRead (Archivo, Datos^, SizeOf (T_Datos), NumLeidos);
   Total := TArchivo (NArchivo) div SizeOf (T_Registro);
   Close (Archivo);

   ContadorAux := 0;

   IF Posicion <> 0 Then
      Begin
         For Contador := 1 to Posicion - 1 do
            Auxiliar^[Contador] := Datos^[Contador];

         For Contador := Posicion + 1 to Total do
            Auxiliar^[Contador - 1] := Datos^[Contador];
         ContadorAux := Total - 1;
      End
   else
      For Contador := 1 to Total do
         IF Nombre <> Datos^[Contador].Nombre Then
            Begin
               Inc (ContadorAux);
               Auxiliar^[ContadorAux] := Datos^[Contador];
            End;

   IF ContadorAux > 0 Then
      Begin
         ReWrite (Archivo, 1);
         BlockWrite (Archivo, Auxiliar^, SizeOf (T_Registro) * (ContadorAux), NumEscritos);
         Close (Archivo);
      End
   else
      Erase (Archivo);

   IF ContadorAux = Total Then
      Mensaje (0, ' No hay película que tenga ese nombre ', Normal);

   Dispose (Datos);
   Dispose (Auxiliar);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Borrar.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Borrar;
Var
   Dev       : Byte;
   Cadena    : String;
   Archivo   : File;
   Posicion  : Byte;
   Total     : Byte;
   Lista     : ^T_Lista;
   Datos     : ^T_Datos;
   NumLeidos : Integer;

Begin
   New (Lista);
   New (Datos);

   IF not Existe (NArchivo) Then
      Begin
         Mensaje (0, 'No hay datos en el archivo', Normal);
         Dispose (Datos);
         Dispose (Lista);
         Exit;
      End;

   FillChar (Datos^, SizeOf (T_Datos), 0);
   FillChar (Lista^, SizeOf (T_Lista), 0);

   Move (Pointer(@P_Borrar)^, Ptr (VSeg, 0)^, 4000);

   Cadena := '';
   Dev := Intro (30, 11, 30, '++++++', Cadena);
   IF (Dev <> 0) Then Exit;

   IF Cadena <> '' Then
      BorrarDeArchivo (Cadena, 0)
   else
      Begin
         Assign (Archivo, NArchivo);
         Reset  (Archivo);
         BlockRead (Archivo, Datos^, SizeOf (T_Datos), NumLeidos);
         Total := TArchivo (NArchivo) div SizeOf (T_Registro);
         Close (Archivo);

         PrepararDatos (Datos^, Lista^, Total);
         Move (Pointer(@P_Lista)^, Ptr (VSeg, 0)^, 4000);
         Color (0, 7); RowCol (9, 6, 'BORRAR ...');

         Posicion := HacerListado (Lista^, Total);
         IF Posicion <> 0 Then BorrarDeArchivo ('', Posicion);
      End;

   Dispose (Datos);
   Dispose (Lista);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Listado.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Listado;
Var
   Archivo       : File;
   NumLeidos     : Integer;
   Datos         : ^T_Datos;
   Lista         : ^T_Lista;
   Posicion      : Byte;
   Total         : Byte;

Begin
   New (Datos);
   New (Lista);

   FillChar (Lista^, SizeOf (T_Lista), 0);
   FillChar (Datos^, SizeOf (T_Datos), 0);

   Assign (Archivo, NArchivo);
   Reset (Archivo);

   IF IOResult <> 0 Then
      Begin
         Mensaje (0, 'No hay datos en el archivo', Normal);
         Dispose (Datos);
         Dispose (Lista);
         Exit;
      End;

   Move (Pointer(@P_Lista)^, Ptr (VSeg, 0)^, 4000);

   BlockRead (Archivo, Datos^, SizeOf (T_Datos), NumLeidos);
   Total := TArchivo (NArchivo) div SizeOf (T_Registro);
   Close (Archivo);

   PrepararDatos (Datos^, Lista^, Total);
   Posicion := HacerListado (Lista^, Total);

   Dispose (Datos);
   Dispose (Lista);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .EnAUTOEXEC.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function EnAUTOEXEC : Boolean;
Var
   Archivo   : Text;
   Cadena    : String;
   DirActual : String;

Begin
   EnAUTOEXEC := FALSE;

   GetDir (0, DirActual);

   Assign (Archivo, 'C:\AUTOEXEC.BAT');
   Reset  (Archivo);

   IF IOResult <> 0 Then Exit;

   While not eof (Archivo) do
      Begin
         ReadLn (Archivo, Cadena);

         IF Pos (DirActual + '\PELI.EXE -C', Cadena) <> 0 Then
            Begin
               EnAUTOEXEC := TRUE;
               Close (Archivo);
               Exit;
            End;
      End;
   Close (Archivo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Instalar.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Instalar;
Var
   Archivo   : Text;
   DirActual : String;
Begin
   IF EnAUTOEXEC Then
      Begin
         Mensaje (0, 'El programa ya está instalado en su AUTOEXEC.BAT', Normal);
         Exit;
      End;

   Assign (Archivo, 'C:\AUTOEXEC.BAT');
   Append  (Archivo);

   IF IOResult <> 0 Then
      Begin
         Mensaje (0, ' Error en el proceso de instalación ', Normal);
         Exit;
      End;

   GetDir (0, DirActual);
   WriteLn (Archivo, DirActual + '\PELI.EXE -C');
   Close (Archivo);

   Mensaje (0, ' Instalación exitosa! ', Normal);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .Parametros.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Parametros;
Var
   Archivo   : File;
   Total     : Byte;
   Datos     : ^T_Datos;
   NumLeidos : Integer;
   Contador  : Byte;
   Hora      : String;
   Minutos   : String;

Begin
   ChkVistas (FALSE);
   Assign (Archivo, NArchivo);

   Reset  (Archivo);
   IF IOResult <> 0 Then Terminar (1);

   New (Datos);
   BlockRead (Archivo, Datos^, SizeOf (T_Datos), NumLeidos);
   Total := TArchivo (NArchivo) div SizeOf (T_Registro);
   Close (Archivo);

   Color (7, 0);
	WriteLn;

   For Contador := 1 to Total do
      Begin
         IF (Datos^[Contador].Anio = Fecha.Anio) and
            (Datos^[Contador].Mes  = Fecha.Mes)  and
            (Datos^[Contador].Dia  = Fecha.Dia) then
               Begin
                  Str (Datos^[Contador].Hora, Hora);
                  IF Length (Hora) = 1 Then Hora := '0' + Hora;
                  Str (Datos^[Contador].Minutos, Minutos);
                  IF Length (Minutos) = 1 Then Minutos := '0' + Minutos;
                  Hora := Hora + ':' + Minutos;
                  Color (15, 0); Write ('HOY'); Color (7, 0);
						Write (' está '); Color (12, 0);
						Write (Datos^[Contador].Nombre); Color (7, 0);
                  WriteLn (' a las ', Hora, ', en el canal ', Datos^[Contador].Canal);
               End;

         IF (Datos^[Contador].Anio = Fecha.Anio) and
            (Datos^[Contador].Mes  = Fecha.Mes)  and
            (Datos^[Contador].Dia-1= Fecha.Dia) then
               Begin
                  Str (Datos^[Contador].Hora, Hora);
                  IF Length (Hora) = 1 Then Hora := '0' + Hora;
                  Str (Datos^[Contador].Minutos, Minutos);
                  IF Length (Minutos) = 1 Then Minutos := '0' + Minutos;
                  Hora := Hora + ':' + Minutos;
                  Color (3, 0); Write ('MAÑANA'); Color (7, 0);
                  Write (' está '); Color (12, 0);
						Write (Datos^[Contador].Nombre); Color (7, 0);
                  WriteLn (' a las ', Hora, ', en el canal ', Datos^[Contador].Canal);
               End;

         IF (Datos^[Contador].Anio = Fecha.Anio) and
            (Datos^[Contador].Mes  = Fecha.Mes)  and
            (Datos^[Contador].Dia-2= Fecha.Dia) then
               Begin
                  Str (Datos^[Contador].Hora, Hora);
                  IF Length (Hora) = 1 Then Hora := '0' + Hora;
                  Str (Datos^[Contador].Minutos, Minutos);
                  IF Length (Minutos) = 1 Then Minutos := '0' + Minutos;
                  Hora := Hora + ':' + Minutos;
                  Color (3, 0); Write ('PASADO MAÑANA'); Color (7, 0);
                  Write (' está '); Color (12, 0);
						Write (Datos^[Contador].Nombre); Color (7, 0);
                  WriteLn (' a las ', Hora, ', en el canal ', Datos^[Contador].Canal);
               End;
      End;

   WriteLn;
   Dispose (Datos);
   Halt (0);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .ChkVistas.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ChkVistas (Mensaje : Boolean);
Var
   Archivo   : File;
   NumLeidos : Integer;
   Total     : Byte;
   Datos     : ^T_Datos;
   Auxiliar  : ^T_Datos;
   RFecha    : T_Registro;
   Contador  : Byte;
   ContAux   : Byte;
   VistasA   : Byte;

Begin
   VistasA := 0;
   Total   := 0;
   ContAux := 0;

   RFecha.Anio := Fecha.Anio;
   RFecha.Mes  := Fecha.Mes;
   RFecha.Dia  := Fecha.Dia;
   RFecha.Hora := 00;

   Assign (Archivo, NArchivo);
   Reset  (Archivo);

   IF IOResult = 0 Then
      Begin
	      New (Datos);
		   New (Auxiliar);

		   FillChar (Auxiliar^, SizeOf (T_Datos), 0);
		   FillChar (Datos^, SizeOf (T_Datos), 0);

		   BlockRead (Archivo, Datos^, SizeOf (T_Datos), NumLeidos);
		   Total := TArchivo (NArchivo) div SizeOf (T_Registro);
		   Close (Archivo);

		   ContAux := 0;

		   For Contador := 1 to Total do
		      IF FechaVal (Datos^[Contador]) >= FechaVal (RFecha) Then
		         Begin
		            Inc (ContAux);
		            Auxiliar^[ContAux] := Datos^[Contador];
		         End;

		   ReWrite (Archivo, 1);
		   BlockWrite (Archivo, Auxiliar^, SizeOf (T_Registro) * (ContAux), NumLeidos);
		   Close (Archivo);

		   IF ContAux = 0 Then Erase (Archivo);

		   Dispose (Datos);
		   Dispose (Auxiliar);
      End;

   IF Mensaje Then
      Begin
		   IF Existe ('vistas.dat') Then
      		Begin
		         Assign (Archivo, 'vistas.dat');
		         Reset (Archivo);
		         BlockRead (Archivo, VistasA, 1, NumLeidos);
		         Close (Archivo);
		      End;

		   IF VistasA + (Total - ContAux) <> 0 Then
		      Begin
				   Color (9, 1);
				   Recuadro (17, 10, 19, 62, Mixto1);
               Color (7, 1);
				   GotoXY (12, 18);
				   Write ('Fue(ron) borrada(s) ');
				   Color (14, 1);
				   Write ((Total - ContAux) + VistasA);
		         Color (7, 1);
		         Write (' películas pasadas de fecha ');
		      End;

         IF VistasA <> 0 Then Erase (Archivo);
      End
   else
      Begin
         IF (Total - ContAux) = 0 Then Exit;

         Assign (Archivo, NRuta + '\vistas.dat');

         IF Existe (NRuta + '\vistas.dat') Then
            Begin
               Reset (Archivo, 1);
		         BlockRead (Archivo, VistasA, 1, NumLeidos);
               Seek (Archivo, 0);
            End
         else
            ReWrite (Archivo, 1);

         VistasA := VistasA + (Total - ContAux);
   	   BlockWrite (Archivo, VistasA, 1, NumLeidos);
         Close (Archivo);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Terminar.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Terminar (ErrorLevel : Byte);
Begin
   IF ErrorLevel = 0 Then Beep (5);

   BrilloOff;
   RecuperarCursor;
   Color (7, 0);
   ClrScr;
   Halt (ErrorLevel);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│▒▒▒▌                          .Principal.                           ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
Var
   Opcion   : Byte;
   Contador : Byte;

Begin
   NArchivo := Copy (ParamStr(0), 1, Length (ParamStr(0)) - 3) + 'dat';
   NRuta    := Copy (ParamStr(0), 1, Length (ParamStr(0)) - 9);

   GetDate (Fecha.Anio, Fecha.Mes, Fecha.Dia, Fecha.DiaDeSemana);
   IF (ParamCount = 1) and ((ParamStr (1) = '-C') or (ParamStr(1) = '-c')) Then Parametros;

   SalvarCursor;
   CursorOff;
   BrilloOn;

   ColorM^.Cuadro.L := 0;
   ColorM^.Cuadro.F := 7;
   ColorM^.Item.L   := 0;
   ColorM^.Item.F   := 7;
   ColorM^.ItemA.L  := 7;
   ColorM^.ItemA.F  := 0;
   ColorM^.Letra.L  := 15;
   ColorM^.Letra.F  := 7;
   ColorM^.LetraA.L  := 15;
   ColorM^.LetraA.F  := 0;
   ColorM^.Titulo.L  := 15;
   ColorM^.Titulo.F  := 3;
   M^.CTitulo.L := 0;
   M^.CTitulo.F := 15;
   M^.CCuadro.L  := 7;
   M^.CCuadro.F  := 4;
   M^.CTexto.L   := 7;
   M^.CTexto.F   := 4;
   M^.CItems.L   := 7;
   M^.CItems.F   := 4;

   Move (Pointer(@Imagen)^, Ptr (VSeg, 0)^, 4000);

   For Contador := 0 To PresentaDepthPtr ^ - 1 Do
      Move (PresentaPtr^ [Contador * PresentaWidthPtr^ * 2], Ptr (VSeg, Contador * 160 + 1164)^, PresentaWidthPtr^ * 2);

   Beep (3);
   ReadKey;

   IF not EnAUTOEXEC Then
      Begin
		   M^.Titulo := ' ATENCION ';
		   T^[1] := ' Este programa es de utilidad, cuando se instala ';
   		T^[2] := ' en el archivo AUTOEXEC.BAT. En este momento, el ';
   		T^[3] := ' programa no se encuentra instalado allí, o está ';
   		T^[4] := ' instalado en forma errónea. Instalar ahora?     ';
   		T^[5] := ' Para más información vea LEAME.TXT.             ';
   		MensajePreg (0, '', ' SI ', ' NO ', '', '');

   		IF M^.Dev = 1 Then Instalar;
      End;

   Opcion := 0;

   Repeat
      Move (Pointer(@Imagen)^, Ptr (VSeg, 0)^, 4000);
      IF Opcion = 0 Then ChkVistas (TRUE);

      Items^[1] := ' #Ingresar película ';
      Items^[2] := ' #Borrar película del listado ';
      Items^[3] := ' #Listado de películas pendientes ';
      Items^[4] := ' #Instalar en el AUTOEXEC.BAT ';
      Items^[5] := ' #Mejor me voy... ';

      Opcion := CrearMenu (' Menú principal ', 8, 10);

      IF (Opcion <> 0) and (Opcion <> 5) Then Beep (4);

      Case Opcion Of
         1: Ingresar;
         2: Borrar;
         3: Listado;
         4: Instalar;
      End;
   Until (Opcion = 0) or (Opcion = 5);

   Terminar (0);
End.