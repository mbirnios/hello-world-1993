{$M 62000,0,655360}
{$N+}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░ Programa  : PUL$O$                                                ░▓▓▓}
{▓▓▓░ Autor     : Mariano Nicolas Birnios                               ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░                   Explicacion de los Procedimientos               ░▓▓▓}
{▓▓▓░───────────────────────────────────────────────────────────────────░▓▓▓}
{▓▓▓░ Inicialicazion  : Inicializa las variables y las cosas necesarias ░▓▓▓}
{▓▓▓░ Presentacion    : Muestra la pantalla de presentacion.            ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Uses Dos, Crt, Cursor, Pantalla, Teclado, Tiempos, Menu2, Mensajes, Beeps, Input, PantBloq, Tecs, Archivos;

Const Izquierda = 1;
Const Derecha   = 2;

{$L IMAGEN.OBJ}
{$L P_MENU.OBJ}
{$L P_LIS_R.OBJ}
{$L P_LIS_E.OBJ}

Procedure IMAGEN;  External;
Procedure P_MENU;  External;
Procedure P_LIS_R; External;
Procedure P_LIS_E; External;

Type T_Registro = Record
   Dia      : Byte;
   NroDia   : Byte;
   Mes      : Byte;
   Anio     : Word;
   Hora     : Byte;
   Minutos  : Byte;
   Segundos : Byte;
End;

Type T_Pulso = Record
   Valor      : Double;
   CNormal  : Byte;
   FNormal  : Byte;
   CNormalS : Byte;
   FNormalS : Byte;
   CNormalD : Byte;
   FNormalD : Byte;
End;

Type T_Fecha = Record
   Anio   : Word;
   Mes    : Word;
   Dia    : Word;
   NroDia : Word;
End;

Type T_Lista = Array [1..255] Of String [41];
Type T_Datos = Array [1..5000] Of T_Registro;

Var
   Pulso : T_Pulso;
   Fecha : T_Fecha;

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
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .Presentacion.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Presentacion;
Const
   DireccionEfecto = 3865;               { Direccion en pantalla donde hacer }
                                         { el efecto }
Var
   Colores  : Array [1..23] Of Byte;     { Vector con los colores }
   Contador : Byte;

Begin
   Move (Pointer (@Imagen)^, Ptr (VSeg, 0)^, 4000);

   Sound (3000);
   Espera (0.001);
   NoSound;
   Sound (6000);
   Espera (0.001);
   NoSound;

   FillChar (Colores, SizeOf (Colores) - 1, 8);
   FillChar (Ptr (Seg (Colores), Ofs (Colores) + 5)^, 12, 7);
   FillChar (Ptr (Seg (Colores), Ofs (Colores) + 10)^, 2, 15);

   (*   Colores = 8,8,8,8,8,7,7,7,7,7,15,15,7,7,7,7,7,8,8,8,8,8,X   *)

   Repeat
      Move (Ptr (Seg (Colores), Ofs (Colores))^, Ptr (Seg (Colores), Ofs (Colores) + 1)^, 22);
      Colores [1] := Colores [23];

      For Contador := 0 to 21 do
         Mem [VSeg : DireccionEfecto + Contador * 2] := Colores [Contador + 1];

      Espera (0.01);
   Until KeyPressed;
   LBuffer;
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

         IF Pos (DirActual + '\PULTSR.COM', Cadena) <> 0 Then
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
   DirPort   : String;
   Dev       : Byte;
   PantallaA : T_Pantalla;

Begin
   IF EnAUTOEXEC Then
      Begin
         Mensaje (0, 'El programa ya está instalado en su AUTOEXEC.BAT', Normal);
         Exit;
      End;

   Lee (8, 1, 20, 79, PantallaA);

   DirPort := '';
   M^.Titulo := ' Instalación ';
	T^[1] := ' Ingresá en HEX.,   Por lo general:                 ';
	T^[2] := ' la dirección del     COM/1 = 3f8    COM/5 = 3f8    ';
	T^[3] := ' puerto del MODEM     COM/2 = 2f8    COM/6 = 3f8    ';
	T^[4] := '                      COM/3 = 3e8    COM/7 = 3f8    ';
	T^[5] := '                      COM/4 = 2e8    COM/8 = 3f8    ';
   Mensaje (0, '', SinPausa);

   Color (15, 0);
   Dev := Intro (4, 15, 20, '@0123456789ABCDEFabcdef', DirPort);

   Escribe (8, 1, 20, 79, PantallaA);

   IF (Dev <> 0) or (DirPort = '') Then Exit;

   Assign (Archivo, 'C:\AUTOEXEC.BAT');
   Append  (Archivo);

   IF IOResult <> 0 Then
      Begin
         Mensaje (0, ' Error en el proceso de instalación ', Normal);
         Exit;
      End;

   GetDir (0, DirActual);
   WriteLn (Archivo, DirActual + '\PULTSR.COM -p ' + DirPort + ' -r ' + DirActual);
   Close (Archivo);

   Mensaje (0, ' Instalación exitosa! ', Normal);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .HacerListado.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function HacerListado (Lista : T_Lista; Total : Integer) : Byte;
Var
   P, U, A, R, T, MinR, MaxR : Integer;
   Contador : Byte;
   Reng     : Byte;

Begin
   MinR := 10;
   MaxR := 23;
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
            IF Contador = A Then Color (0, 7) else Color (3, 0);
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
	         #77: Begin; HacerListado := Derecha;   Exit; End;
	         #75: Begin; HacerListado := Izquierda; Exit; End;
         End

   Until (Tec = #27) or (Tec = #13);
   HacerListado := 0;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .LRecibidos.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LRecibidos;
Begin
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .TiempoVal.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function TiempoVal (Registro : T_Registro) : LongInt;
Var
   H, M, S : LongInt;
Begin
   With Registro Do
      Begin
		   H := Hora; H := H * 10000;
         M := Minutos; M := M * 100;
         S := Segundos; S := S;
   End;

   TiempoVal := H + M + S;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .CostoSegs.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function CostoSegs (Registro : T_Registro; Segundos : LongInt) : Double;
Var
   CN : T_Registro;
   FN : T_Registro;

Begin
   FillChar (CN, SizeOf (CN), 0);
   FillChar (FN, SizeOf (FN), 0);

   IF Registro.Dia = 0 Then
      Begin
         CN.Hora := Pulso.CNormalD;
         FN.Hora := Pulso.FNormalD;
      End;

   IF Registro.Dia = 6 Then
      Begin
         CN.Hora := Pulso.CNormalS;
         FN.Hora := Pulso.FNormalS;
      End;

   IF (Registro.Dia <> 0) and (Registro.Dia <> 6) Then
      Begin
         CN.Hora := Pulso.CNormal;
         FN.Hora := Pulso.FNormal;
      End;

   IF (TiempoVal (Registro) > TiempoVal (CN)) and (TiempoVal (Registro) < TiempoVal (FN)) then
	   CostoSegs := (Segundos div (60*2) + 1) * Pulso.Valor
   else
	   CostoSegs := (Segundos div (60*6) + 1) * Pulso.Valor;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .PrepararDatos.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PrepararDatos (Datos : T_Datos; Var Lista : T_Lista; Var Total : Byte; NroMes : Byte);
Const
   NombreDia : Array [0..6] Of String [9] = ('Domingo','Lunes','Martes','Miércoles','Jueves','Viernes','Sábado');

Var
   Contador  : Byte;
   Cadena    : String;
   Auxiliar  : String;
   DHora     : Byte;
   DMinutos  : Byte;
   DSegundos : Byte;
   DiaAnt    : Byte;
   DifSegs   : LongInt;
   ListaCont : Byte;

Begin
   DiaAnt    := 0;
   ListaCont := 0;

   For Contador := 1 to Total do
      Begin
         Inc (ListaCont);
         Lista [ListaCont] := '                                          ';
         IF DiaAnt <> Datos [Contador].NroDia Then
            Begin
      		   Str (Datos [Contador].NroDia, Auxiliar);
       		   Auxiliar := NombreDia [Datos [Contador].Dia] + ' ' + Auxiliar + ',';
         		Insert (Auxiliar, Lista [ListaCont], 2);
               DiaAnt := Datos [Contador].NroDia;
            End;

         Str (Datos [Contador].Hora, Auxiliar);
         IF Length (Auxiliar) = 1 Then Auxiliar := '0' + Auxiliar;
         Cadena := Auxiliar + ':';
         Str (Datos [Contador].Minutos, Auxiliar);
         IF Length (Auxiliar) = 1 Then Auxiliar := '0' + Auxiliar;
         Cadena := Cadena + Auxiliar + ':';
         Str (Datos [Contador].Segundos, Auxiliar);
         IF Length (Auxiliar) = 1 Then Auxiliar := '0' + Auxiliar;
         Cadena := Cadena + Auxiliar;
         Insert (Cadena, Lista [ListaCont], 14);

         Inc (Contador);     { Apunto al paquete de Corte }

         DifSegs := TiempoVal (Datos [Contador]) - TiempoVal (Datos [Contador-1]);


         DSegundos := DifSegs MOD 60;
         DMinutos  := DifSegs div 60;
         DHora     := DifSeg  div 60 div 60;

         Str (DHora, Auxiliar);
         IF Length (Auxiliar) = 1 Then Auxiliar := '0' + Auxiliar;
         Cadena := Auxiliar + ':';
         Str (DMinutos, Auxiliar);
         IF Length (Auxiliar) = 1 Then Auxiliar := '0' + Auxiliar;
         Cadena := Cadena + Auxiliar + ':';
         Str (DSegundos, Auxiliar);
         IF Length (Auxiliar) = 1 Then Auxiliar := '0' + Auxiliar;
         Cadena := Cadena + Auxiliar;

         Insert (Cadena, Lista [ListaCont], 25);

         Str (CostoSegs (Datos [Contador-1], DifSegs) : 4 : 2, Cadena);
         Insert ('$ ' + Cadena, Lista [ListaCont], 35);
      End;

   Total := ListaCont;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .LEfectuados.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LEfectuados;
Var
   Archivo   : File;
   Lista     : ^T_Lista;
   Datos     : ^T_Datos;
   NumLeidos : Integer;
   Total     : Byte;
   MaxMes    : Byte;
   NroMes    : Byte;
   Dev       : Byte;

Begin
   IF Not Existe ('datos.pul') Then
     Begin
        Mensaje (0, ' No hay datos en el archivo ', Normal);
        Exit;
     End;

   Move (Pointer (@P_LIS_E)^, Ptr (VSeg, 0)^, 4000);

   New (Datos);
   New (Lista);
   FillChar (Datos^, SizeOf (T_Datos), 0);
   FillChar (Lista^, SizeOf (T_Lista), 0);

   Assign (Archivo, 'datos.pul');
   Reset  (Archivo, 1);

   BlockRead (Archivo, Datos^, SizeOf (T_Datos), NumLeidos);
   Total := TArchivo ('datos.pul') div SizeOf (T_Registro);
   Close (Archivo);

   NroMes := 1;
   MaxMes := ((Fecha.Anio - 1900) * 100 + Fecha.Mes) - (Datos^[1].Anio * 100 + Datos^[1].Mes) + 1;

   Repeat
      PrepararDatos (Datos^, Lista^, Total, NroMes);

      IF (Dev = Izquierda) and (NroMes <> 1) Then Dec (NroMes);
      IF (Dev = Derecha) and (NroMes <> MaxMes) Then Inc (NroMes);

   Until HacerListado (Lista^, Total) = 0;

   Dispose (Datos);
   Dispose (Lista);
End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Tarifas.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Tarifas;
Begin
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│▒▒▒▌                          .Principal.                           ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
Var
   Opcion    : Byte;
   Contador  : Byte;

Begin
   GetDate (Fecha.Anio, Fecha.Mes, Fecha.NroDia, Fecha.Dia);

   SalvarCursor;
   CursorOff;
   BrilloOn;
   Presentacion;

   Pulso.Valor    := 0.0430 + (0.0430 * 21 / 100);
   Pulso.CNormal  := 8;
	Pulso.FNormal  := 20;
	Pulso.CNormalS := 8;
	Pulso.CNormalS := 13;
	Pulso.CNormalD := 0;
	Pulso.CNormalD := 0;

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

   Items^[1] := '  >;)  Llamadas #Recibidas            ';
   Items^[2] := '  :~(  Llamadas #Efectuadas           ';
   Items^[3] := '  >:(  #Sistema de tarifas            ';
   Items^[4] := '  :-o  #Instalar en el AUTOEXEC.BAT   ';
   Items^[5] := '       #Rajemos ...  :->              ';

   Opcion := 0;

   Repeat
      Move (Pointer (@P_Menu)^, Ptr (VSeg, 0)^, 4000);

      Opcion := CrearMenu ('', 15, 5);

      IF (Opcion <> 0) and (Opcion <> 5) Then Beep (4);

      Case Opcion Of
         1: LRecibidos;
         2: LEfectuados;
         3: Tarifas;
         4: Instalar;
      End;
   Until (Opcion = 0) or (Opcion = 5);

   Terminar (0);
End.