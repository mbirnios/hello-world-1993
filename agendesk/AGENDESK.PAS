{$M 25000,0,655360}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌────────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░ Programa   : AgenDesk                                              ░▓▓▓}
{▓▓▓░ Autor      : Mariano Nicolas Birnios                               ░▓▓▓}
{▓▓▓░ Fecha/Hora : Viernes 24 de enero de 1997, 2:00 pm.                 ░▓▓▓}
{▓▓▓└────────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{$F+} {$N+} {$I-}
Uses Dos, Crt, ADUnit, Utiles;

{$L OBJS\P_ACERCA.OBJ}
{$L OBJS\P_INI_T.OBJ}
{$L OBJS\P_INI_B.OBJ}
{$L OBJS\P_RELOJ.OBJ}
{$L OBJS\P_CBASE.OBJ}
{$L OBJS\P_INI_KB.OBJ}
{$L OBJS\P_AGE_T.OBJ}
{$L OBJS\P_AGE_B.OBJ}
{$L OBJS\P_MODALT.OBJ}
{$L OBJS\P_ALTAS.OBJ}
{$L OBJS\P_MODIF.OBJ}
{$L OBJS\P_CONFIR.OBJ}
{$L OBJS\P_LIST_T.OBJ}
{$L OBJS\P_LDATOS.OBJ}
{$L OBJS\P_LBUSC.OBJ}
{$L OBJS\P_IMPLIS.OBJ}
{$L OBJS\P_CONFIG.OBJ}
{$L OBJS\P_BACKUP.OBJ}
{$L OBJS\P_RESTOR.OBJ}
{$L OBJS\P_BRPROC.OBJ}
{$L OBJS\P_DA_I.OBJ}
{$L OBJS\P_DA_D.OBJ}
{$L OBJS\P_ETIQ.OBJ}

Procedure P_Acerca; External;
Procedure P_Ini_T;  External;
Procedure P_Ini_B;  External;
Procedure P_Reloj;  External;
Procedure P_CBase;  External;
Procedure P_Ini_KB; External;
Procedure P_Age_T;  External;
Procedure P_Age_B;  External;
Procedure P_ModAlt; External;
Procedure P_Altas;  External;
Procedure P_Modif;  External;
Procedure P_Confir; External;
Procedure P_List_T; External;
Procedure P_LDatos; External;
Procedure P_LBusc;  External;
Procedure P_ImpLis; External;
Procedure P_Config; External;
Procedure P_Backup; External;
Procedure P_Restor; External;
Procedure P_BRProc; External;
Procedure P_DA_I;   External;
Procedure P_DA_D;   External;
Procedure P_Etiq;   External;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .LeerTextoAyuda.                      ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LeerTextoAyuda (Var Datos : T_p_Textos; Var T : Integer);
Var
   Archivo  : Text;
   Contador : Integer;
   Indice   : Integer;

Begin
   T := 0;

   Assign (Archivo, 'MANUAL.TXT');
   Reset  (Archivo);

   IF IOResult <> 0 Then
      Begin
         Mensaje (0, 'El archivo de ayuda MANUAL.TXT no se encuentra', Normal);
			Exit;
		End;

   IF TArchivo ('MANUAL.TXT') <> 23630 Then
      Begin
         Mensaje (0, 'El archivo MANUAL.TXT ha sido modificado', Normal);
			Exit;
		End;

   New (Datos);

   For Contador := 1 to AyudaC - 1 do
      ReadLn (Archivo, Datos^[1]);

   Indice := 0;
   For Contador := AyudaC to AyudaF do
      Begin
         Inc (Indice);
         ReadLn (Archivo, Datos^[Indice]);
         Datos^[Indice] := Copy (Datos^[Indice], 3, 255);
      End;

   T := Indice;
   Close (Archivo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Ayuda.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Ayuda;
Var
   Fondo      : ^T_Pantalla;
   TextoAyuda : T_p_Textos;
   Proc1Ant   : T_ProcDT;
   T          : Integer;
   TAAnt      : Byte;

Begin
{ Salvar un estado general }

   SalvarCursor;
   CursorOff;
   TAAnt := TextAttr;
   Proc1Ant := Proc1;
   Proc1 := NoHaceNada;
   Beep (3);
   New (Fondo);
   Lee (5, 5, 25, 80, Fondo^);

{ Preparar la pantalla }

   Color (0, 3);
   Recuadro (5, 5, 20, 75, Mixto1);
   RowCol (7, 5, '╟─────────────────────────────────────────────────────────────────────╢');
   Color (14, 3);
	Centrar (6, 40, 'Ayuda: ' + AyudaT);
   PrintXy (8, 75, 0, 15, '');
   PrintXy (19, 75, 0, 15, '');
   Color (1, 3);

{ Hacer el listado finalmente }

   LeerTextoAyuda (TextoAyuda, T);
   IF T <> 0 Then ListadoTexto (8, 8, 19, 72, TextoAyuda, T);

{ Recuperar el estado general salvado antes }

   Escribe (5, 5, 25, 80, Fondo^);
   Dispose (Fondo);
   IF T <> 0 Then Dispose (TextoAyuda);
   Proc1 := Proc1Ant;
   RecuperarCursor;
   TextAttr := TAAnt;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                              .Backup.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Backup;
Var
   Archivo : File;
   ArBase  : File;
   OK      : Boolean;

Begin
   AyudaT := 'Backups';
   AyudaC := 487;
   AyudaF := 496;

   ProcF2 := NoHaceNada;
   ProcF3 := Calculadora;

   CheckLogica (Config.Backup);

   MostrarOBJ (8, 15, Seg (P_Backup), Ofs (P_Backup));

   PrintXY (12, 54, 4, 7, Chr (64 + Config.Backup));

   Assign (ArBase, NArUsuario);
   Reset (ArBase, 1);

   IF Not CheckDriveBackup (Config.Backup) Then Exit;

   Assign (Archivo, Chr (Ord (Config.Backup + 64)) + ':\backup.ad');
   ReWrite (Archivo, 1);
   CopiarBase (ArBase, Archivo, TRUE);

   IF NArAvisos <> '' Then
      Begin
         Assign (ArBase, NArAvisos);
  		   Reset (ArBase, 1);
         Assign (Archivo, Chr (Ord (Config.Backup + 64)) + ':\backup.ada');
         ReWrite (Archivo, 1);
         CopiarBase (ArBase, Archivo, FALSE);
      End;

   ProcF2 := Almanaque;
   ProcF3 := Calculadora;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Restore.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Restore;
Var
   Archivo : File;
   ArBase  : File;

Begin
   AyudaT := 'Recuperación de datos';
   AyudaC := 485;
   AyudaF := 491;

   ProcF2 := NoHaceNada;
   ProcF3 := Calculadora;

   CheckLogica (Config.Backup);

   MostrarOBJ (8, 15, Seg (P_Restor), Ofs (P_Restor));

   PrintXY (11, 54, 4, 7, Chr (64 + Config.Backup));

   IF Not CheckDriveRestore (Config.Backup) Then Exit;

   IF not Existe (Chr (Ord (Config.Backup + 64)) + ':\backup.ad') Then
      Begin
         Mensaje (0, 'No hay archivo de resguardo en ese disquette', Normal);
         Exit;
      End;

   Assign (Archivo, Chr (Ord (Config.Backup + 64)) + ':\backup.ad');
   Reset (Archivo, 1);

   IF Not CheckBase (Archivo) Then
	    Begin
          Mensaje (0, 'El Backup no fue hecho de esta base de datos', Normal);
          Close (Archivo);
		    Exit;
       End;

   Assign (ArBase, NArUsuario);
   ReWrite (ArBase, 1);

   Llenar (9, 10, 20, 70, '░', ColorLF (1, 7));
   CopiarBase (Archivo, ArBase, TRUE);

   IF Existe (Chr (Ord (Config.Backup + 64)) + ':\backup.ada') Then
      Begin
         IF NArAvisos = '' Then NArAvisos := Left (NArUsuario, Pos ('.', NArUsuario) - 1) + '.ada';
         Assign (ArBase, NArAvisos);
  		   ReWrite (ArBase, 1);
         Assign (Archivo, Chr (Ord (Config.Backup + 64)) + ':\backup.ada');
         Reset (Archivo, 1);
         CopiarBase (Archivo, Arbase, FALSE);
      End;

   Mensaje (0, 'Recupero exitoso!', Normal);

   ProcF2 := Almanaque;
   ProcF3 := Calculadora;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .CargarUsuario.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CargarUsuario;
Var
   Usuarios : T_Usuarios;
   Cantidad : Byte;

Begin
   CRSombra := ColorLF (7, 8);

   BuscarBases (Usuarios, Cantidad);

   FuncA := F2;              { F2 para crear bases }
   FuncB := F3;              { F3 para borrar bases }
   FuncD := 32;              { ' ' Para crear bases }

   SeleccionarBase (Usuarios, Cantidad);

   FuncA := 0;
   FuncB := 0;
   FuncD := 0;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                              .Altas.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Altas;
Var
   Registro : T_Registro;
   Grabar   : Boolean;

Begin
   AyudaT := 'Altas';
   AyudaC := 228;
   AyudaF := 233;

   ProcF2 := NoHaceNada;
   ProcF3 := NoHaceNada;

   Repeat
      FillChar (Registro, SizeOf (Registro), 0);

      Grabar := IngresarDatos (Registro, FALSE);

      IF Grabar Then GrabarRegistro (Registro, PorOrden);

   Until not Grabar;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                              .Bajas.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Bajas;
Var
   ABuscar   : String;
   NRegistro : Word;
   Busqueda  : Boolean;

Begin
   AyudaT := 'Bajas';
   AyudaC := 239;
   AyudaF := 242;

   ReDrawMenu := FALSE;
   IF NoHayDatos (' No hay datos para eliminar ') then Exit;

   IngresarDatosPersona (ABuscar);

   IF ABuscar = '' Then Exit;

   Busqueda := BuscarRegistro (ABuscar, NRegistro, Tipo1);

   IF NRegistro <> 0 Then
      BorrarRegistro (NRegistro)
   else
      IF Busqueda THEN
         Mensaje (0, 'No se encontró nada con esa descripción', Normal);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Modificar.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Modificar;
Var
   ABuscar   : String;
   NRegistro : Word;
   Registro  : T_Registro;
   Grabar    : Boolean;
   Busqueda  : Boolean;

Begin
   AyudaT := 'Modificaciones';
   AyudaC := 248;
   AyudaF := 251;

   ReDrawMenu := FALSE;
   IF NoHayDatos (' No hay datos para modificar ') then Exit;

   IngresarDatosPersona (ABuscar);

   IF ABuscar = '' Then Exit;

   Busqueda := BuscarRegistro (ABuscar, NRegistro, Tipo1);

   IF NRegistro <> 0 Then
      Begin
         ReDrawMenu := TRUE;
         LeerRegistro (Registro, NRegistro);
         Grabar := IngresarDatos (Registro, TRUE);
         IF Grabar Then GrabarRegistro (Registro, NRegistro);
      End
   else
      IF Busqueda Then
		   Mensaje (0, 'No se encontró nada con esa descripción', Normal);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Listados.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Listados;
Var
   A, T, P, U, R : Integer;
   Dev           : Byte;
   Cadena        : String;
   Datos         : Byte;
   Indice        : T_p_Indice;

Begin
   AyudaT := 'Listados de datos';
   AyudaC := 300;
   AyudaF := 326;

   ReDrawMenu := FALSE;
   IF NoHayDatos (' No hay datos para buscar/listar ') then Exit;

   IF not DatosParaListar (Cadena)  then Exit;

   New (Indice);

   Datos := Config.Datos;
   IF not PrepararDatos (T, Cadena, Indice, Datos) then Exit;

   IF T = 0 Then
	   Begin
         Mensaje (0, ' No hay datos con esa descripción ', Normal);
		   LiberarDatosLR;
		   Exit;
      End;

 { Preparar la pantalla, y ocultar el reloj }

   ReDrawMenu := TRUE;

   Cls;
   MostrarOBJ (00, 0, Seg (P_LIST_T), Ofs (P_List_T));
   MostrarOBJ (21, 0, Seg (P_LDATOS), Ofs (P_LDATOS));
   VerEncabezado (Datos);

   Proc1 := NoHaceNada;

 { Datos iniciales del listado, el total ya esta calculado }

   A := 1;
   P := 0;
   U := 0;
   R := 0;

   Repeat
      Dev := ListadoRAM (A, T, P, U, R);

      Case Dev Of
         13: Detalle (Indice^[A]);
         27: Break;
     {F4}62: Begin                                     { Si fue buscar }
			       Dev := BuscarEnLista (A, T, P, U, R);
                Case Dev Of
                   80: Inc (A);
                   72: Dec (A);
                   13: Detalle (Indice^[A]);
                End;
             End;
     {F5}63: ImprimirListado (T, Datos, Indice);
	  {F6}64: CambiarDatos (Cadena, Indice, Datos);
	   End;

   Until FALSE;

   Dispose (Indice);
   LiberarDatosLR;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Etiquetas.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Etiquetas;
Var
   ConfigE : T_ConfigE;

Begin
   AyudaT := 'Etiquetas y mailing';
   AyudaC := 362;
   AyudaF := 385;

  { Prepara Pantalla }

   Llenar (9, 1, 20, 40, '░', ColorLF (1, 7));
   MostrarOBJ (9, 3, Seg (P_Etiq), Ofs (P_Etiq));

   IF not ConfigurarEtiquetas (ConfigE) then Exit;

   ImprimirEtiquetas (ConfigE);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .CambiarPW.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CambiarPW;
Var
   PassWord : String;
   Confirma : String;
   Dev      : Byte;
   Registro : T_Registro;

Begin
   AyudaT := 'Cambio de contraseña';
   AyudaC := 503;
   AyudaF := 506;

   ReDrawMenu := FALSE;

   IF IngresarPassWord (PassWordU) <> 0 Then Exit;

   Llenar (9, 1, 17, 42, '░', ColorLF (1, 7));
   VentanaBold (' Nueva Contraseña ', 11, 3, 17, 37, TRUE);

   PrintXY (14, 5, 0, 7, 'Contraseña..:▐█████████████████▌');
   PrintXY (16, 5, 0, 7, 'Confirmación:▐█████████████████▌');

   Color (15, 0);

   Repeat
      RowCol (16, 19, '                 ');
		PassWord := '';
      Confirma := '';

      MensajeAyuda ('Ingrese contraseña (ENTER para ninguna)');
      Dev := Intro (17, 14, 19, '!PW!', PassWord);
      IF (Dev <> 0) Then Exit;

      IF PassWord = '' Then Break;

      MensajeAyuda ('Reingrese la contraseña para verificar.');
      Dev := Intro (17, 16, 19, '!PW!', Confirma);
      IF (Dev <> 0) Then Exit;
   Until PassWord = Confirma;

   { Grabo en el archivo }

   Reset (ArUsuario);
   Read (ArUsuario, Registro);
   Registro.Apellido := Encriptar (PassWord);
   Seek (ArUsuario, 0);
   Write (ArUsuario, Registro);
   Close (ArUsuario);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Configurar.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Configurar;
Const DatosO : Array [1..6, 1..8] Of String = ((' Apell, Nom, Dir, Tel.', ' Nom, Apell, Dir, Tel.',
                                               ' Apell, Emp, Dir, Tel.', ' Emp, Dir, Tel1, Tel2.',
															  ' Emp/Nom, WWW-EMail', ' C.P., Dir, Apell, Nom.', ' Dir, C.P., Apell, Nom.',''),
                                             (' Normal (Rápida)',' Muy Buena (Sans Serif)',' Muy Buena (Roman)','','','','','')
                                               ,(' A4 (Estandar)', ' Carta', ' Oficio','', '','','',''),
                                               (' Todas las hojas', ' Solo la primera', '', '', '', '','',''),
															  (' Pequeñas (6,5 x 2,5) ', ' Grandes (9 x 3,5) ', '', '', '','','',''),
															  (' [A]', ' [B]', '', '', '','','',''));
Var
   Dev       : Byte;
   Opcion    : Byte;
   Contador  : Byte;
   SubOpcion : Array [1..7] Of Byte;
   ConfigAnt : T_Config;

Begin
   AyudaT := 'Cambio de configuración';
   AyudaC := 518;
   AyudaF := 530;

   Llenar (9, 1, 25, 80, ' ', 0);
   MostrarOBJ (10, 10, Seg (P_CONFIG), Ofs (P_CONFIG));

   LeerConfig (Config);

   ConfigAnt := Config;

   SubOpcion [1] := Config.Datos;
   SubOpcion [2] := Config.Calidad;
   SubOpcion [3] := Config.THojas;
   SubOpcion [4] := Config.Encabez;
   SubOpcion [5] := Config.TEti;
   SubOpcion [6] := Config.Backup;

   Dev := 0;

   Repeat
		Items^[1] := ' Datos para #Listados      ';
   	Items^[2] := ' #Calidad de impresión     ';
		Items^[3] := ' #Tipo de hoja usada       ';
		Items^[4] := ' Encabe#Zado               ';
		Items^[5] := ' Tipo de #etiquetas        ';
		Items^[6] := ' #Unidad para backups      ';

      Color (4, 7);

      For Contador := 1 to 6 do
         Begin
			   RowCol (13 + Contador, 40, DatosO [Contador][SubOpcion [Contador]]);
				Tab (63);
         End;

      Opcion := CrearMenu ('', 12, 11, Dev);
      Dev := Opcion;

      IF Opcion = 0 Then Break;

      Inc (SubOpcion [Opcion]);

		IF DatosO [Opcion][SubOpcion [Opcion]] = '' Then SubOpcion [Opcion] := 1;
   Until FALSE;

   Config.Datos   := SubOpcion [1];
   Config.Calidad := SubOpcion [2];
   Config.THojas  := SubOpcion [3];
   Config.Encabez := SubOpcion [4];
   Config.TEti    := SubOpcion [5];
   Config.Backup  := SubOpcion [6];

   IF (Config.Calidad <> ConfigAnt.Calidad) or
      (Config.THojas  <> ConfigAnt.THojas) or
      (Config.Datos   <> ConfigAnt.Datos) or
      (Config.Encabez <> ConfigAnt.Encabez) or
      (Config.TEti    <> ConfigAnt.TEti) or
      (Config.Backup  <> ConfigAnt.Backup) Then
         Begin
            C^[1] := ' #Si ';
            C^[2] := ' #No ';

            Mensaje (0, ' Desea grabar la configuración ? ', Pregunta);

            CheckLogica (Config.Backup);

            IF M^.Dev = 1 Then
               Begin
					   IF Config.Datos <> ConfigAnt.Datos Then
   			         Begin
                        TextAttr := 7;
                        Centrar (25, 40, 'Indexando archivos, un momento por favor... ');
							   OrdenarEnArchivo (Config.Datos);
                     End;

                  GrabarConfig (Config);
               End;
         End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                              .Avisos.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Avisos;
Var
   NoHayDatos    : Boolean;
   A, T, P, U, R : Integer;
   MaxR, MinR    : Integer;
   Opcion        : Byte;
   DatosAvisos   : T_p_DatosMA;

Begin
   AyudaT := 'Sistema de avisos';
   AyudaC := 417;
   AyudaF := 433;

   PantallaAvisosMemo (pAvisos);

  { Prepara los datos }

   PrepararDatosAvisos (T, DatosAvisos);

   IF T = 0 Then PrintXY (16, 29, 5, 7, 'No hay datos para avisar');

   MinR := 13;
   MaxR := 19;

   R := MinR;
   A := Ord (T <> 0);
   P := A;
   U := (MaxR - MinR + 1);
   IF U > T Then U := T;

   Opcion := 1;

   Repeat
      ImprimeOpcionesMA (Opcion);

      IF T <> 0 Then ImprimeItemsMA (A, MinR, MaxR, P, U, DatosAvisos);
      Especial := LeeTecla (Tec);

      IF Especial Then
         Case Tec Of
   	      #80: IF T <> 0 Then TecAbajo  (A, T, R, MinR, MaxR, P, U);
      	   #72: IF T <> 0 Then TecArriba (A, T, R, MinR, MaxR, P, U);
         	#77: Inc (Opcion);
	         #75: Dec (Opcion);
   	   End
      else
         Case Tec Of
            #27: Break;
            'a', 'A': AgregarAviso  (A, T, P, U, R, MinR, MaxR, DatosAvisos);
            'e', 'E': EliminarAviso (A, T, P, U, R, MinR, MaxR, DatosAvisos);
            'r', 'R': Break;
            #13: Case Opcion Of
                    1: AgregarAviso  (A, T, P, U, R, MinR, MaxR, DatosAvisos);
                    2: EliminarAviso (A, T, P, U, R, MinR, MaxR, DatosAvisos);
                    3: Break;
                 End;
         End;

      IF Opcion > 3 Then Opcion := 3;
      IF Opcion < 1 Then Opcion := 1;
   Until FALSE;

   Dispose (DatosAvisos);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                              .Memo.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Memo;
Var
   NoHayDatos    : Boolean;
   A, T, P, U, R : Integer;
   MaxR, MinR    : Integer;
   Opcion        : Byte;
   DatosMemo     : T_p_DatosMA;

Begin
   AyudaT := 'Agenda Diaria';
   AyudaC := 395;
   AyudaF := 407;

  { Prepara la pantalla }

   PantallaAvisosMemo (pMemo);

  { Prepara los datos }

   PrepararDatosMemo (T, DatosMemo);

   IF T = 0 Then PrintXY (16, 27, 5, 7, 'No hay datos en el memorandum');

   MinR := 13;
   MaxR := 19;

   R := MinR;
   A := Ord (T <> 0);
   P := A;
   U := (MaxR - MinR + 1);
   IF U > T Then U := T;

   Opcion := 1;

   Repeat
      ImprimeOpcionesMA (Opcion);

      IF T <> 0 Then ImprimeItemsMA (A, MinR, MaxR, P, U, DatosMemo);
      Especial := LeeTecla (Tec);

      IF Especial Then
         Case Tec Of
   	      #80: IF T <> 0 Then TecAbajo  (A, T, R, MinR, MaxR, P, U);
      	   #72: IF T <> 0 Then TecArriba (A, T, R, MinR, MaxR, P, U);
         	#77: Inc (Opcion);
	         #75: Dec (Opcion);
   	   End
      else
         Case Tec Of
            #27: Break;
            'a', 'A': AgregarMemo (A, T, P, U, R, MinR, MaxR, DatosMemo);
            'e', 'E': EliminarMemo (A, T, P, U, R, MinR, MaxR, DatosMemo);
            'r', 'R': Break;
            #13: Case Opcion Of
                    1: AgregarMemo (A, T, P, U, R, MinR, MaxR, DatosMemo);
                    2: EliminarMemo (A, T, P, U, R, MinR, MaxR, DatosMemo);
                    3: Break;
                 End;
         End;

      IF Opcion > 3 Then Opcion := 3;
      IF Opcion < 1 Then Opcion := 1;
   Until FALSE;

   Dispose (DatosMemo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Acerca.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Acerca;
Var
   StrMaxAvail : String;
   StrXMSLibre : String;

Begin
   AyudaT := 'Acerca de los autores';
   AyudaC := 541;
   AyudaF := 551;

   MostrarOBJ (9, 12, Seg (P_Acerca), Ofs (P_Acerca));
   Str (MaxAvail div 1024, StrMaxAvail);
   Color (15, 7);
   GotoXY (39, 18);
   Write (StrMaxAvail);

   Color (0, 7);
   Write (' Kb libres');
   Pause;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                             .Inicio.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Inicio;
Begin
   TextMode (3);
   Cls;

   Randomize;                  { Inicia la semilla }

   Proc1  := FechaHora1;              { Instalo Fecha Hora 1 }
   Proc3  := SalvaPantallas;          { Instalo el SS, unamobible }
   ProcD  := ActualizaTimer;          { Preparo el contador del SS }
   ProcF1 := Ayuda;                   { Preparo el sistema de ayuda }

   UltimaTec := Timer;               { Inicializo la variable del SS }

   MensajeAyudaX := 16;              { Ayuda = F1 entonces...}

   LeerConfig (Config);              { Lee la configuracion, si hay }

   BrilloOn;                         { Colores brillantes ON }
   CursorOff;                        { Ocultar cursor }

   MostrarOBJ (0,  0,  Seg (P_Ini_T), Ofs (P_Ini_T));
   MostrarOBJ (21, 0,  Seg (P_Ini_B), Ofs (P_Ini_B));
   Llenar (9, 1, 21, 80, '░', ColorLF (1, 7));
   MostrarOBJ (9, 53, Seg (P_Reloj), Ofs (P_Reloj));

   RSombra := TRUE;
   AyudaC := 159;
   AyudaF := 170;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .CheckMA.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CheckMA;
Var
   Contador    : Byte;
   CantidadM   : Byte;
   CantidadA   : Byte;
   ArMemo      : File of T_Memo;
   ArAvisos    : File of T_Aviso;
   RMemo       : T_Memo;
   RAvisos     : T_Aviso;
   DatosM      : ^T_DatosMACorto;
   DatosA      : ^T_DatosMACorto;
   CadenaF     : String;
   ContABorrar : Byte;
   MaxM, MaxA  : Byte;
   RevisarM    : Boolean;
   RevisarA    : Boolean;

Begin
   New (DatosM);
   New (DatosA);

   FillChar (DatosM^, SizeOf (DatosM^), 32);
   FillChar (DatosA^, SizeOf (DatosA^), 32);

   CantidadM   := 0;
   CantidadA   := 0;
   ContABorrar := 0;

   IF not (NArMemo = '') Then
      Begin
         Assign (ArMemo, NArMemo);
         Reset (ArMemo);

         While not Eof (ArMemo) do
            Begin
               Read (ArMemo, RMemo);

               CadenaF := RMemo.Fecha;
               IF VerFecha (CadenaF, Hoy) Then
                  Begin
                     Inc (CantidadM);
                     Insert (RMemo.Tarea, DatosM^[CantidadM], 4);
                     Insert (RMemo.Hora,  DatosM^[CantidadM], 2);
                  End
               else
					   IF DiaMesVal (RMemo.Fecha) < DiaMesValA Then Inc (ContABorrar);
            End;

         Close (ArMemo);
      End;

   For Contador := 1 to ContABorrar do
      EliminarMemoArchivo (1, TArchivo (NArMemo) div SizeOF (T_Memo));

   IF not (NArAvisos = '') Then
      Begin
         Assign (ArAvisos, NArAvisos);
         Reset (ArAvisos);

         IF IOResult = 0 Then
	         Begin
		         While not Eof (ArAvisos) do
		            Begin
		               Read (ArAvisos, RAvisos);

                     CadenaF := RAvisos.Fecha;

		               IF (RAvisos.Tipo = Anual) or (RAvisos.Tipo = Mensual) Then
			               IF (VerFecha (CadenaF, Hoy)) or
			                  (VerFecha (CadenaF, Maniana)) or
			                  (VerFecha (CadenaF, Pasado)) Then
			                  Begin
			                     Inc (CantidadA);
			                     Insert (RAvisos.Evento, DatosA^[CantidadA], 2);
			                     Insert (CadenaF, DatosA^[CantidadA], 33);
			                  End;

                     IF (RAvisos.Tipo = Semanal) Then
                        IF CheckDiaSemana (RAvisos.Fecha) Then
			                  Begin
									   Inc (CantidadA);
			                     Insert (RAvisos.Evento, DatosA^[CantidadA], 2);
			                     Insert ('HOY', DatosA^[CantidadA], 33);
                           End;
		            End;
		      End;
      End;

   IF CantidadM + CantidadA = 0 Then
	   Begin
		   Dispose (DatosM);
			Dispose (DatosA);
			Exit;
      End;


   Llenar (9, 1, 25, 80, ' ', 0);
   MaxM := 0; MaxA := 0;

   IF CantidadA = 0 Then MaxM := 14;
   IF CantidadM = 0 Then MaxA := 14;

   IF (MaxM = 0) and (MaxA = 0) Then
      Begin
         MaxM := 6;
			MaxA := 6;
      End;

   IF MaxA > CantidadA Then MaxA := CantidadA;
   IF MaxM > CantidadM Then MaxM := CantidadM;

   RevisarM := FALSE;
   RevisarA := FALSE;

   IF MaxM < CantidadM Then RevisarM := TRUE;
   IF MaxA < CantidadA Then RevisarA := TRUE;


   Proc1 := FechaHora2;
   PrintXY (8, 26, 0, 7, ' Revisando su Memorandum y Avisos');

   PrintXY (09, 59, 07, 0, '└───────────────────┘');
   PrintXY (10, 61, 07, 0, 'Hoy es ');
	PrintXY (10, 68, 14, 0, FechaHoy);


   GotoXY (1, 10);
   TextAttr := 12;

   IF CantidadM > 0 Then
      Begin
         WriteLn (' -- [ Memorandum ] --');
         TextAttr := 3;

         For Contador := 1 to MaxM do
            WriteLn (DatosM^[Contador]);

         WriteLn;
      End;

   TextAttr := 12;

   IF CantidadA > 0 Then
      Begin
         WriteLn (' -- [ Avisos anuales, mensuales y semanales ] --');

         For Contador := 1 to MaxA do
            Begin
               TextAttr := 3;

		         IF Pos ('HOY', Copy (DatosA^[Contador], 32, 255)) <> 0 Then
		            Begin
		               Write (Copy (DatosA^[Contador], 1, 32));
		               TextAttr := 15;
		               WriteLn (Copy (DatosA^[Contador], 33, 255));
		            End;

		         IF Pos ('MA', Copy (DatosA^[Contador], 32, 255)) <> 0 Then
		            Begin
		               Write (Copy (DatosA^[Contador], 1, 32));
		               TextAttr := 9;
		               WriteLn (Copy (DatosA^[Contador], 33, 255));
		            End;

		         IF Pos ('Pa', Copy (DatosA^[Contador], 32, 255)) <> 0 Then
		            Begin
		               Write (Copy (DatosA^[Contador], 1, 32));
		               TextAttr := 3;
		               WriteLn (Copy (DatosA^[Contador], 33, 255));
		            End;
          End;
      End;

   IF RevisarM Then PrintXY (15, 52, 13, 0, ' Hay más datos en su memo ! ');
   IF RevisarA Then PrintXY (17, 52, 13, 0, '  Hay más recordatorios !!  ');

   Dispose (DatosM);
	Dispose (DatosA);

   Beep (4);
   Pause;

   Llenar (9, 1, 25, 80, '░', ColorLF (1, 7));
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .InicioAgenda.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure InicioAgenda;
Begin
{ Mensajes }

   M^.Titulo    := ' Atención ';
   M^.CTitulo.L := 14;
   M^.CTitulo.F := 3;
   M^.CCuadro.L := 7;
   M^.CCuadro.F := 1;
   M^.CTexto.L  := 7;
   M^.CTexto.F  := 8;
   M^.CItems.L  := 7;
   M^.CItems.F  := 8;
   M^.Dev       := 0;
   M^.CentroH   := 40;
   M^.CentroV   := 12;
   M^.Espera    := 1;

{ Mini menus }

   MM^.CItemA.L   := 0;
   MM^.CItemA.F   := 7;
   MM^.CItem.L    := 7;
   MM^.CItem.F    := 1;
   MM^.CLetraA.L  := 15;
   MM^.CLetraA.F  := 7;
   MM^.CLetra.L   := 15;
   MM^.CLetra.F   := 1;
   MM^.Separacion := 3;
   MM^.CentroH    := 40;

{ Menu descolgable }

   NuevoMenu (' #Datos ');
   NuevoItem (1, ' #Altas          ', #11, TRUE);
   NuevoItem (1, ' #Bajas          ', #12, TRUE);
   NuevoItem (1, ' #Modificaciones ', #13, TRUE);
   NuevoItem (1, '────────────────',  #00, FALSE);
   NuevoItem (1, ' #Listar/Buscar  ', #14, TRUE);
   NuevoItem (1, '────────────────',  #00, FALSE);
   NuevoItem (1, ' #Etiquetas      ', #15, TRUE);
   Menu^.Ayudas [1, 1] := 'Ingresa un nuevo registro.';
   Menu^.Ayudas [1, 2] := 'Elimina un registro.';
   Menu^.Ayudas [1, 3] := 'Modifica los datos de un registro.';
   Menu^.Ayudas [1, 5] := 'Hace un listado con búsqueda de datos.';
   Menu^.Ayudas [1, 7] := 'Hace mailing de una o más personas.';

   NuevoMenu (' #Memos ');
   NuevoItem (2, ' #Agenda Diaria    ', #21, TRUE);
   NuevoItem (2, ' Avisos A/#M/S.    ', #22, TRUE);
   NuevoItem (2, '──────────────────',  #00, FALSE);
   NuevoItem (2, ' #Instalar avisos  ', #23, TRUE);
   Menu^.Ayudas [2, 1] := 'Ingresa al memorandum diario.';
   Menu^.Ayudas [2, 2] := 'Avisos anuales/mensuales/semanales.';
   Menu^.Ayudas [2, 4] := 'Instala "avisos" al reiniciar la PC.';

   NuevoMenu (' #Seguridad ');
   NuevoItem (3, ' #Backup      ', #31, TRUE);
   NuevoItem (3, ' #Recuperar   ', #32, TRUE);
   NuevoItem (3, '─────────────',  #00, FALSE);
   NuevoItem (3, ' C#ontraseña  ', #33, TRUE);
   NuevoItem (3, '─────────────',  #00, FALSE);
   NuevoItem (3, ' #Configurar  ', #34, TRUE);
   Menu^.Ayudas [3, 1] := 'Hace una copia de seguridad (Backup).';
   Menu^.Ayudas [3, 2] := 'Recupera la copia de seguridad hecha.';
   Menu^.Ayudas [3, 4] := 'Ingresa o modifica la contraseña.';
   Menu^.Ayudas [3, 6] := 'Opciones del Agen∙Desk.';

   Menu^.HotKey [4, 1].Tecla := #27;
   NuevoMenu (' #Salir ');
   Menu^.Ayudas [4, 1] := 'Salir del programa.';

   Menu^.HotKey [5, 1].Tecla := #68;
   Menu^.Tipo [5] := Ultimo;
   NuevoMenu (' #Acerca ');
   Menu^.Ayudas [5, 1] := 'Datos acerca del programa.';

   InitMenu;                         { Inicializo estos datos... }

{ Menu 1 }
   ColorM^.ItemA.L  := 7;
   ColorM^.ItemA.F  := 8;
   ColorM^.Item.L   := 0;
   ColorM^.Item.F   := 7;
   ColorM^.Letra.L  := 1;
   ColorM^.Letra.F  := 7;
   ColorM^.LetraA.L := 15;
   ColorM^.LetraA.F := 8;
   ColorM^.Titulo.L := 7;
   ColorM^.Titulo.F := 0;
   ColorM^.Cuadro.L := 0;
   ColorM^.Cuadro.F := 7;

{ Pantalla}

	MostrarOBJ (0,  0, Seg (P_Age_T), Ofs (P_Age_T));
   CheckMA;
   MostrarOBJ (21, 0, Seg (P_Age_B), Ofs (P_Age_B));
   Llenar (9, 1, 21, 80, '░', ColorLF (1, 7));

   MensajeAyudaX := 20;              { <F1> Columa ayuda: c/Calculadora }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Agenda.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Agenda;
Var
   Fondo : T_Pantalla;

Begin
   ReDrawMenu := TRUE;
   InicioAgenda;

   Repeat
      CursorOff;                         { Siempre cusror off }

      RSombra := TRUE;                    { Que haya sombra }
      M^.CentroH  := 40;                  { Siempre mensajes centrados }
      MM^.CentroH := 40;
      AyudaT := 'El entorno de la agenda';
      AyudaC := 180;
      AyudaF := 215;

      Proc1   := FechaHora2;              { Segundo tipo de feca/hora }
      ProcF2  := Almanaque;               { Preparo el sistema de almanaque }
      ProcF3  := Calculadora;             { Preparo la calcu }

      ActivarMenu (0, On);

      ReDrawMenu := TRUE;
      Lee (1, 1, 25, 80, Fondo);

      Case Tec Of
         'S': Break;
         's': Break;
         #27: Break;
         #68: Acerca;

         #11: Altas;
         #12: Bajas;
         #13: Modificar;
         #14: Listados;
         #15: Etiquetas;

         #21: Memo;
         #22: Avisos;
         #23: InstalarAvisos;

         #31: Backup;
         #32: Restore;
         #33: CambiarPW;
         #34: Configurar;
      End;

	   Escribe (1, 1, 25, 80, Fondo)
   Until FALSE;

   Exit;
End;

{╒══════════════════════════════════════════════════════════════════════════╕}
{│▒▒▒▌                            .Principal.                           ▐▒▒▒│}
{╘══════════════════════════════════════════════════════════════════════════╛}
Begin
   Cls;
   Inicio;
   CargarUsuario;
   Agenda;
   TerminarAD;
End.




