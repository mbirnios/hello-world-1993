{$N+}{$I-}
Unit ADUnit;

Interface

Uses Utiles, Dos;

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

Const MaxRegistro = 4000;
Const MaxUsuario  = 8;
Const MaxMA       = 255;
Const PorOrden    = 0;

Const ANDT = 1;      { Apellido, nombre, dir, tel }
Const NADT = 2;      { Nombre, apellido ... }
Const AEDT = 3;      { Apellido, empresa, dir, tel }
Const EDTT = 4;      { Empresa, dir, tel1, tel2 }
Const ENW  = 5;      { Empresa/nombre, www-email }
Const CDAN = 6;      { Cod Post, Dir, apell, nombre }
Const DCAN = 7;      { Dir, cod post, apell, nombre }

Const A4     = 1;
Const Carta  = 2;
Const Oficio = 3;

Const Hoy     = 0;
Const Maniana = 1;
Const Pasado  = 2;

Const Anual   = 1;
Const Mensual = 2;
Const Semanal = 3;

Const pMemo   = 1;
Const pAvisos = 2;

Const Chica  = 1;
Const Grande = 2;
Const Normal = 1;
Const SanS   = 2;
Const Roman  = 3;
Const Comun  = 1;
Const Tipo1  = 2;
Const Tipo2  = 3;

Const SenialNoHacer = 1000;       { para preparar datos no muestre msg }

Const DatosO : Array [1..3, 1..3] Of String[30] = ((' Normal (Rápida)', ' Muy Buena (Sans Serif)', ' Muy Buena (Roman)'),
                                                  (' A4 (Estandar)', ' Carta', ' Oficio '),
		   													  ('              Imprimir Listado              ', '', ''));

(*-=-=-=-=-=-=--=*)
Const LineasHoja : Array [1..3] Of Byte   = (68, 63, 73);
Const SegCalidad : Array [1..3] Of Single = (0.44, 2.63, 2.7);
(*-=-=-=-=-=-=--=*)

{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Type T_Config = Record
   Datos   : Byte;
   Calidad : Byte;
   THojas  : Byte;
   Encabez : Byte;
   TEti    : Byte;
   Backup  : Byte;
End;

{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Type T_Memo = Record
   Tarea : String [30];
   Fecha : String [15];
   Hora  : String [5];
End;
Type T_250_Memo  = Array [1..MaxMA + 1] Of T_Memo;
Type T_Aviso = Record
   Evento : String [30];
   Fecha  : String [9];
   Tipo   : Byte;
End;
Type T_250_Aviso = Array [1..MaxMA + 1] Of T_Aviso;
Type T_DatosMA   = Array [1..MaxMA + 1] of String [54];
Type T_DatosMACorto = Array [1..MaxMA + 1] of String [38];
Type T_p_DatosMA = ^T_DatosMA;

Type T_Usuario = Record
   Nombre   : String [17];
   Archivo  : PathStr;
   PassWord : String;
   Memo     : PathStr;
   Avisos   : PathStr;
End;
Type T_Usuarios = Array [1..MaxUsuario + 1] Of T_Usuario;

{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Type T_Registro = Record
   Nombre    : String [17];      {--------------------}
   Apellido  : String [17];      {--------------------}
   Empresa   : String [15];      {---------------}
   Direccion : String [30];      {------------------------------}
   CPostal   : String [4];       {----}
   Localidad : String [15];      {---------------}
   WWWEMail  : String [45];      {---------------------------------------...}
   Coment    : String [45];      {---------------------------------------...}

   Telefono1 : String [13];      {---/----/----}
	Telefono2 : String [13];      {---/----/----}
   Fax       : String [8];       {---/----}
   Celular   : String [8];       {---/----}
   RadioM    : String [8];       {---/----}
   ClaveRM   : String [7];       {-------}
   Cumple    : String [5];       {--/--/--}
End;

Type T_100_Registros = Array [1..100] of T_Registro;
Type T_Indice = Array [1..MaxRegistro] Of Integer;
Type T_p_Indice = ^T_Indice;

Type T_TextoE = Array [1..4] of String[35];

Type T_ConfigE = Record
   Datos    : Byte;
   Registro : T_Registro;
   Texto    : T_TextoE;
   Tamanio  : Byte;
   Tipo     : Byte;
   Calidad  : Byte;
   Cantidad : Integer;
End;
Type T_SubOpcionE = Array [1..5] Of Byte;

{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}

Procedure TerminarAD;
Function  TotalRegistros : Integer;    { Incluyendo el 1ero }
Procedure LeerRegistro (Var Registro : T_Registro; NRegistro : Word);
Procedure BuscarBases  (Var Usuarios : T_Usuarios; Var Cantidad : Byte);
Function  IngresarPassWord (PassWord : String) : Byte;
Function  CheckDriveBackup (NroDrive : Byte) : Boolean;
Function  CheckDriveRestore (NroDrive : Byte) : Boolean;
Procedure CopiarBase (Var ArchivoO, ArchivoD : File; Mensajes : Boolean);
Function  CheckBase (Var Archivo : File) : Boolean;
Procedure BorrarArchivo (Usuarios : T_Usuarios; NroUsu, Cantidad : Byte);
Function  CrearBase (Cantidad : Byte) : Boolean;
Procedure BorrarBase (Var Usuarios : T_Usuarios; Var NroUsu, Cantidad : Byte);
Procedure SeleccionarBase (Usuarios : T_Usuarios; Cantidad : Byte);
Procedure IngresarDatosPersona (Var ABuscar : String);
Function  NoHayDatos (Texto : String) : Boolean;
Function  ConfirmarB (Registro : T_Registro) : Byte;
Function  BuscarRegistro (ABuscar : String; Var NRegistro : Word; Tipo : Byte) : Boolean;
Procedure InsertarRegistro (Registro : T_Registro; NRegistro : Integer);
Procedure EnQueRegistro (Registro : T_Registro; Var NRegistro : Integer);
Procedure GrabarRegistro (Registro : T_Registro; NRegistro : Integer);
Function  IngresarDatos (Var Registro : T_Registro; Modifica : Boolean) : Boolean;
Procedure BorrarRegistro (NRegistro : Word);
Procedure PrepararCadena (Var Cadena : String; Registro : T_Registro; Datos : Byte);
Function  PrepararDatos (Var T : Integer; SoloDato : String; Var Indice : T_p_Indice; Datos : Byte) : Boolean;
Function  DatosParaListar (Var Cadena : String) : Boolean;
Function  BuscarUno (ABuscar : String; Var A, T : Integer) : Boolean;
Function  BuscarEnLista (Var A, T, P, U, R : Integer) : Byte;
Procedure Detalle (NRegistro : Integer);
Procedure Swap (Item1, Item2 : Integer; Var Indice : T_P_Indice);
Procedure ShellSort (T : Integer; Var Indice : T_P_Indice);
Procedure Ordenar (Var Indice : T_P_Indice);
Procedure ImprimirListado (T : Integer; Datos : Byte; Indice : T_P_Indice);
Function  ImprimirArchivo (Datos, Calidad, THoja, Encabez : Byte; T : Integer) : Byte;
Procedure VerStatusPrint (Calidad, THoja, Opcion : Byte; T : Integer);
Procedure CambiarDatos (Cadena : String; Indice : T_p_Indice; Var Datos : Byte);
Procedure VerEncabezado (Datos : Byte);
Procedure OrdenarEnArchivo (Datos : Byte);
Procedure LeerConfig (Var C : T_Config);
Procedure GrabarConfig (C : T_Config);
Procedure PantallaAvisosMemo (AD : Byte);
Procedure PrepararDatosAvisos (Var T : Integer; Var DatosAvisos : T_p_DatosMA);
Procedure ImprimeOpcionesMA (Opcion : Byte);
Procedure ImprimeItemsMA (A, MinR, MaxR, P, U : Integer; DatosMA : T_p_DatosMA);
Procedure GrabarAviso (Registro : T_Aviso; DatosAvisos : T_p_DatosMA; Var T : Integer);
Function  IngresarAAnual : String;
Function  IngresarAMensual : String;
Function  IngresarASemanal : String;
Procedure AgregarAviso (Var A, T, P, U, R, MinR, MaxR : Integer; DatosAvisos : T_p_DatosMA);
Procedure EliminarAviso (Var A, T, P, U, R, MinR, MaxR : Integer; DatosAvisos : T_p_DatosMA);
Function  EnAUTOEXEC : Boolean;
Procedure DesInstalarAvisos;
Procedure InstalarAvisos;
Procedure PrepararDatosMemo (Var T : Integer; Var DatosMemo : T_p_DatosMA);
Procedure GrabarMemo (Registro : T_Memo; DatosMemo : T_p_DatosMA; Var T : Integer);
Procedure PonerDiaSemana (Var Cadena : String);
Procedure AgregarMemo (Var A, T, P, U, R, MinR, MaxR : Integer; DatosMemo : T_p_DatosMA);
Procedure EliminarMemoArchivo (A, T : Integer);
Procedure EliminarMemo (Var A, T, P, U, R, MinR, MaxR : Integer; DatosMemo : T_p_DatosMA);
Function  ConfigurarEtiquetas (Var ConfigE : T_ConfigE) : Boolean;
Function  ConfirmarEtiq (Registro : T_Registro) : Byte;
Procedure ImprimirEtiquetas (ConfigE : T_ConfigE);

{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}

Var
                                     { -- Configuracion -- }
   ArUsuario  : File of T_Registro;   { Archivo de usuario  }
   NArUsuario : PathStr;              { Nombre de archivo de usuario }
   ArMemo     : File of T_Memo;       { Archivo de agenda Memo }
   NArMemo    : PathStr;              { Nombre de archivo de ag. Memo }
   ArAvisos   : File of T_Aviso;      { Archivo de agenda Avisos }
   NArAvisos  : PathStr;              { Nombre de archivo de ag. Avisos }
   PassWordU  : String;               { PassWord del usuario }

                                     { -- Control -- }
   Config      : T_Config;             { Configuracion general }
   NLE         : Word;                 { Bytes L/E con BlockRead/Write }
   CambioOrden : Boolean;              { Cambio el orden en los listados? }

Implementation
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

Const OpcionStr : Array [1..5, 1..3] Of String[17] = ((' Toda la lista', ' Una persona ', ' Texto'),
                                                      (' Pequeñas', ' Grandes', ''),
                                                      (' Normal (Rápida)', ' Muy Buena (R)', ' Muy Buena (SS)'),
                                                      (' Carta común', ' Tipo 1', ' Tipo 2'),
                                                      ('         Imprimir          ', '', ''));

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .TotalRegistros.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function TotalRegistros : Integer;    { Incluyendo el 1ero }
Begin
   Reset (ArUsuario);
   TotalRegistros := FileSize (ArUsuario);
   Close (ArUsuario);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .LeerRegistro.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LeerRegistro (Var Registro : T_Registro; NRegistro : Word);
Begin
   Reset (ArUsuario);
   Seek (ArUsuario, NRegistro - 1);
   Read (ArUsuario, Registro);

   Close (ArUsuario);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .BuscarBases.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure BuscarBases (Var Usuarios : T_Usuarios; Var Cantidad : Byte);
Var
   DirInfo  : SearchRec;
   Contador : Byte;
   Archivo  : File of T_Registro;
   Registro : T_Registro;

Begin
   CambioOrden := FALSE;
   Cantidad    := 0;

   FillChar (Usuarios, SizeOf (Usuarios), 0);

   Contador := 1;

   FindFirst ('*.AD', AnyFile, DirInfo);        { Busco las bases de datos }

   IF DosError = 18 Then Exit;                  { Si no hay salgo con FALSE }

   While (DosError = 0) and (Contador <= MaxUsuario) do
	   Begin
         { Leo el primer registro con los datos del usuario }

         Assign (Archivo, DirInfo.Name);
         Reset (Archivo);
         Read (Archivo, Registro);
         Usuarios [Contador].Archivo  := DirInfo.Name;
         Usuarios [Contador].Memo     := Copy (DirInfo.Name, 1, Pos ('.', DirInfo.Name) - 1) + '.dia';
         Usuarios [Contador].Avisos   := Copy (DirInfo.Name, 1, Pos ('.', DirInfo.Name) - 1) + '.ada';
         Usuarios [Contador].Nombre   := Registro.Nombre;
         Usuarios [Contador].PassWord := Registro.Apellido;
         Close (Archivo);

         IF Not Existe (Usuarios [Contador].Memo) Then
            Usuarios [Contador].Memo := '';

         IF Not Existe (Usuarios [Contador].Avisos) Then
            Usuarios [Contador].Avisos := '';

         FindNext (DirInfo);
         Inc (Contador);
		End;

   Cantidad := Contador - 1;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .IngresarPassWord.                     ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function IngresarPassWord (PassWord : String) : Byte;
Var
   Intentos : Byte;
   Dev      : Byte;
   Cadena   : String;

Begin
   IngresarPassWord := 0;
   IF PassWord = '' Then Exit;

   MensajeAyuda ('Ingrese su contraseña por favor...');
   VentanaBold (' Contraseña ', 12, 10, 16, 30, TRUE);
   Color (15, 0);

   Intentos := 1;

   Repeat
      Cadena := '';
      Dev := Intro (17, 15, 12, '!PW!', Cadena);

      IF (Dev <> 0) Then
         Begin
            IngresarPassWord := Dev;
            Break;
         End;

      IF Encriptar (Cadena) <> PassWord Then
		   Write ('')
      else
         Break;

      Inc (Intentos);
      MensajeAyuda ('Contraseña inválida !!!');

      IF Intentos = 3 Then TerminarAD;
   Until Intentos = 3;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .CheckDriveBackup.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function CheckDriveBackup (NroDrive : Byte) : Boolean;
Var
   OK     : Boolean;
   Error  : Integer;
   Libre  : LongInt;
   Temp   : File;

Begin
   Assign (Temp, Chr (Ord (NroDrive + 64)) + ':\temp.tmp');

   CheckDriveBackup := FALSE;
   Error := 0;
   OK    := FALSE;

   Repeat
      Case Error Of
         152: Mensaje (0, 'La Unidad de disco ' + Chr (Ord (NroDrive + 64)) + ' no está preparada', Normal);
         162: Mensaje (0, 'Error en el disco ' + Chr (Ord (NroDrive + 64)), Normal);
         150: Mensaje (0, 'El disco ' + Chr (Ord (NroDrive + 64)) + ' está protegido contra escritura', Normal);
      End;

      Especial := LeeTecla (Tec);
      IF (Especial = FALSE) and (Tec = #27) Then Exit;

      ReWrite (Temp);
      Error := IOResult;
      OK    := Error = 0;

      Libre := DiskFree (NroDrive);
      IF Libre <> -1 Then
   	   IF Libre < TArchivo (NArUsuario) Then
		      Begin
			      Mensaje (0, 'No hay espacio suficiente en [' + Chr (Ord (NroDrive + 64)) + '] para hacer el backup', Normal);
               OK := FALSE;
               Close (Temp);
               Erase (Temp);
            End;
   Until OK;

   Close (Temp);
   Erase (Temp);
   CheckDriveBackup := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .CheckDriveRestore.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function CheckDriveRestore (NroDrive : Byte) : Boolean;
Var
   Libre  : LongInt;

Begin
   CheckDriveRestore := FALSE;

   Repeat
      Especial := LeeTecla (Tec);
      IF (Especial = FALSE) and (Tec = #27) Then Exit;

      Libre := DiskFree (NroDrive);
      IF Libre <> -1 Then
         Break
		else
		   Mensaje (0, 'La Unidad de disco ' + Chr (Ord (NroDrive + 64)) + ' no está preparada', Normal);
   Until FALSE;

   CheckDriveRestore := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .CopiarBase.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CopiarBase (Var ArchivoO, ArchivoD : File; Mensajes : Boolean);
Var
   Buffer   : ^T_100_Registros;
   PorcA    : T_Porc;
   PorcStr  : String[3];
   Copiados : LongInt;
   Total    : LongInt;

Begin
   PorcA := Porc^;
   Porc^.Hecho.L   := 4;
   Porc^.Hecho.F   := 4;
   Porc^.NoHecho.L := 4;
   Porc^.NoHecho.F := 7;
   Porc^.CNHecho   := '░';
   Porc^.CHecho    := '█';

   IF Mensajes Then
      Begin
		   MensajeAyuda ('Aguarde unos segundos por favor...');
		   MostrarOBJ (10, 15, Seg (P_BRPROC), Ofs (P_BRPROC));
		   PrintXY (12, 21, 0, 7, 'Copiando la base de datos...');
      End;

   New (Buffer);
   Copiados := 0;
   Total    := FileSize (ArchivoO);

   While not eof (ArchivoO) do
      Begin
         BlockRead  (ArchivoO,  Buffer^, SizeOf (Buffer^), NLE);
         BlockWrite (ArchivoD, Buffer^, NLE, NLE);
         Copiados := Copiados + NLE;

         IF Mensajes Then
            Begin
				   Str (Porcentaje (14, 21, 39, Copiados, Total), PorcStr);
               PrintXY (15, 37 - Length (PorcStr), 15, 7, PorcStr);
            End;
      End;

   Dispose (Buffer);

   Close (ArchivoO);
   Close (ArchivoD);
   Porc^ := PorcA;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .CheckBase.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function CheckBase (Var Archivo : File) : Boolean;
Var
   RegistroL : T_Registro;
   RegistroR : T_Registro;

Begin
   CheckBase := FALSE;
   LeerRegistro (RegistroL, 1);
   BlockRead (Archivo, RegistroR, SizeOf (RegistroR), NLE);
   Seek (Archivo, 0);

   IF (RegistroR.Nombre) <> (RegistroL.Nombre) Then Exit;
   IF (RegistroR.Apellido) <> (RegistroL.Apellido) Then Exit;
   CheckBase := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .BorrarArchivo.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure BorrarArchivo (Usuarios : T_Usuarios; NroUsu, Cantidad : Byte);
Var
   Archivo : File;

Begin
  { Borro los dos archivos: datos y Memo }

   Assign   (Archivo, Usuarios [NroUsu].Archivo);
   SetFAttr (Archivo, 0);
   Erase    (Archivo);

   IF Usuarios [NroUsu].Memo <> '' Then
      Begin
		   Assign   (Archivo, Usuarios [NroUsu].Memo);
         SetFAttr (Archivo, 0);
         Erase    (Archivo);
      End;

   IF Usuarios [NroUsu].Avisos <> '' Then
      Begin
		   Assign   (Archivo, Usuarios [NroUsu].Avisos);
         SetFAttr (Archivo, 0);
         Erase    (Archivo);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .CrearBase.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function CrearBase (Cantidad : Byte) : Boolean;
Var
   Nombre   : String;
   PassWord : String;
   Confirma : String;
   Registro : T_Registro;
   Dev      : Byte;
   Contador : Byte;

Begin
   CrearBase := FALSE;
   FillChar (Registro, SizeOf (Registro), 0);

   IF Cantidad = MaxUsuario Then
      Begin
         Mensaje (0, ' La agenda tiene un máximo de 8 usuarios ', Normal);
         Exit;
      End;

   MensajeAyuda ('Ingrese el nombre de la base de datos.');

   LimpiarPTrabajo;
   VentanaBold (' Datos del Usuario ', 10, 5, 18, 40, TRUE);
   MostrarOBJ (9, 4, Seg (P_CBase), Ofs (P_CBase));

   Nombre   := '';
   Color (15, 0);

   Dev := Intro (17, 13, 21, '+++++-', Nombre);

   IF (Dev <> 0) Then Exit;

   Repeat
      RowCol (17, 21, '                 ');
		PassWord := '';
      Confirma := '';

      MensajeAyuda ('Ingrese contraseña (ENTER para ninguna)');
      Dev := Intro (17, 15, 21, '!PW!', PassWord);
      IF (Dev <> 0) Then Exit;

      IF PassWord = '' Then Break;

      MensajeAyuda ('Reingrese la contraseña para verificar.');
      Dev := Intro (17, 17, 21, '!PW!', Confirma);
      IF (Dev <> 0) Then Exit;
   Until PassWord = Confirma;

   Contador := 0;

   Repeat
      Inc (Contador);
      NArUsuario := 'base' + Chr (Contador + 48) + '.ad';
   Until not Existe (NArUsuario);

   Assign (ArUsuario, NArUsuario);

   ReWrite (ArUsuario);
     Registro.Nombre   := Nombre;
     Registro.Apellido := Encriptar (PassWord);
     Write (ArUsuario, Registro);
   Close (ArUsuario);

   CrearBase := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .BorrarBase.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure BorrarBase (Var Usuarios : T_Usuarios; Var NroUsu, Cantidad : Byte);
Var
   Contador : Byte;

Begin
   IF Cantidad = 0 Then Exit;         { No hay bases para borrar }

   { Si tiene clave hago que la ingrese }

   IF IngresarPassWord (Usuarios [NroUsu].PassWord) <> 0 Then Exit;

   Proc1 := NoHaceNada;

   MensajeAyuda ('Conteste la pregunta por favor...');
   MensajePreg (0, 'Esta seguro de borrar su base de datos ??', '[ #Si ]', '[ #No ]', '', '');

   IF (M^.Dev <> 1) Then Exit;

   BorrarArchivo (Usuarios, NroUsu, Cantidad);

   { Esto es solo para actualizar el vector usuarios }

   For Contador := NroUsu To Cantidad DO
         Usuarios [Contador] := Usuarios [Contador + 1];

   Usuarios [Cantidad].Nombre := '';

	Dec (Cantidad);
   IF NroUsu > Cantidad Then NroUsu := Cantidad;

   Proc1 := FechaHora1;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .SeleccionarBase.                      ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SeleccionarBase (Usuarios : T_Usuarios; Cantidad : Byte);
Var
   NroUsu   : Byte;
   Contador : Byte;
   Dev      : Byte;

Begin
   Repeat
      LimpiarPTrabajo;
      MostrarOBJ (24, 0, Seg (p_INI_KB), Ofs (p_INI_KB));
      VentanaBold (' Usuarios Disponibles ', 10, 10, 13 + Cantidad, 35, FALSE);

      FillChar (Items^, SizeOf (Items^), 0);

	   For Contador := 1 to Cantidad do
	      Begin
			   Items^[Contador] := '                      #';
	         Insert (Usuarios [Contador].Nombre, Items^[Contador], 2);
	         Items^[Contador][23] := '#';
	         Items^[Contador][0]  := Chr (23);
	      End;

      Dev    := 0;
	   NroUsu := CrearMenu ('', 11, 10, Dev);

	   IF Dev = 27 Then TerminarAD;

      Case Dev Of
         32, F2: Begin
	            	  IF CrearBase (Cantidad) Then Exit;
                    NroUsu := 0;
                 End;
             F3: Begin
   					  LimpiarPTrabajo;
                    BorrarBase (Usuarios, NroUsu, Cantidad);
                    NroUsu := 0;
                 End
            else
       	      IF Cantidad <> 0 Then
                  Begin
						   LimpiarPTrabajo;
					      IF IngresarPassWord (Usuarios [NroUsu].PassWord) <> 0 Then
						      NroUsu := 0;
                  End;
	   End;
   Until (NroUsu <> 0) and (Cantidad <> 0);

   { Asigno a la variable global ArUsuario el nombre del archivo de trabajo }

	Assign (ArUsuario, Usuarios [NroUsu].Archivo);

   SetFAttr (ArUsuario, 0);                 { Por las dudas, le limpio }
   SetFAttr (ArUsuario, Archive);           { los atributos }

   NArUsuario := Usuarios [NroUsu].Archivo;
   NArMemo    := Usuarios [NroUsu].Memo;
   NArAvisos  := Usuarios [NroUsu].Avisos;
   PassWordU  := Usuarios [NroUsu].PassWord;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                    .IngresarDatosPersona.                      ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure IngresarDatosPersona (Var ABuscar : String);
Var
   Dev : Byte;

Begin
   M^.CentroH  := 50;
   M^.CentroV  := 12;
   MM^.CentroH := 50;

   MensajeAyuda ('Escriba Nom/Apell (o parte del mismo).');
	VentanaBold (' Datos de la persona ', 11, 31, 15, 73, FALSE);
   PrintXY (14, 32, 0, 7, ' Nombre o Apellido:▐████████████████████▌');

   ABuscar := '';
   Color (15, 0);
   Dev := Intro (20, 14, 52, '++++++', ABuscar);

   Llenar (9, 30, 21, 80, '░', ColorLF (1, 7));

   IF (Dev <> 0) Then ABuscar := '';
   IF (ABuscar = '') Then Exit;

   MensajeAyuda ('Buscando...');
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .NoHayDatos.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function NoHayDatos (Texto : String) : Boolean;
Begin
   NoHayDatos := FALSE;
   Reset (ArUsuario);

   IF FileSize (ArUsuario) = 1 Then
      Begin
         M^.CentroH := 50;
         Mensaje (0, Texto, Normal);

         Close (ArUsuario);

         NoHayDatos := TRUE;
         Exit;
      End;

   Close (ArUsuario);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .ConfirmarB.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function ConfirmarB (Registro : T_Registro) : Byte;
Var
   AntMM : T_MM;

Begin
   AntMM := MM^;

   MM^.CItemA.L   := 7;
   MM^.CItemA.F   := 1;
   MM^.CItem.L    := 0;
   MM^.CItem.F    := 7;
   MM^.CLetraA.L  := 15;
   MM^.CLetraA.F  := 1;
   MM^.CLetra.L   := 15;
   MM^.CLetra.F   := 7;
   MM^.Separacion := 1;

   MensajeAyuda ('Pulse S/N /' + Chr (26) +', o <ESC> para cancelar');

   MostrarOBJ (9, 27, Seg (P_Confir), Ofs (P_Confir));

   PrintXY (13, 43, 0, 7, Registro.Nombre);
   PrintXY (14, 43, 0, 7, Registro.Apellido);

   IF (Registro.Direccion = '') and (Registro.WWWEMail <> '') Then
      Begin
		   PrintXY (15, 43, 0, 7, Registro.WWWEmail);
         PrintXY (15, 31, 1, 7, 'WWW/E-mail');
      End
   else
      Begin
		   PrintXY (15, 43, 0, 7, Registro.Direccion);
         PrintXY (15, 31, 1, 7, 'Dirección');
      End;

   ConfirmarB := MiniMenu (17, 63, ' #No ', ' #Si ', '', '');
   Llenar (9, 25, 21, 80, '░', ColorLF (1, 7));

   MM^ := AntMM;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .BuscarRegistro.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function BuscarRegistro (ABuscar : String; Var NRegistro : Word; Tipo : Byte) : Boolean;
Var
   Buffer    : ^T_100_Registros;
   Archivo   : File;
   RLeidos   : Byte;
   Contador  : Byte;
   Confirmar : Byte;

Begin
   BuscarRegistro := FALSE;
   ABuscar := Ucase (ABuscar);

   New (Buffer);
   FillChar (Buffer^, SizeOf (Buffer^), 0);

   Assign (Archivo, NArUsuario);
   Reset  (Archivo, 1);

   NLE       := SizeOf (Buffer^);          { Para el comienzo... }
   NRegistro := 0;

   While NLE = SizeOf (Buffer^) do            { Cuando no lleno el buf...}
      Begin
         BlockRead (Archivo, Buffer^, SizeOf (Buffer^), NLE);
         RLeidos := Byte (NLE div SizeOf (T_Registro));

         For Contador := 1 to RLeidos do
            Begin
               Inc (NRegistro);

               IF NRegistro = 1 Then
                  Begin
						   Inc (Contador);
                     Inc (NRegistro);
                  End;

               IF (Pos (ABuscar, UCase (Buffer^[Contador].Nombre))   <> 0) or
                  (Pos (ABuscar, UCase (Buffer^[Contador].Apellido)) <> 0) Then
                  Begin
                     IF Tipo = Tipo1 Then
                        Confirmar := ConfirmarB (Buffer^[Contador])
                     else
                        Confirmar := ConfirmarEtiq (Buffer^[Contador]);

                     IF Confirmar = 2 Then Break;
                     IF Confirmar = 0 Then
							   Begin
                           NRegistro := 0;
                           Dispose (Buffer);
								   Exit;
                        End;
                  End;
            End;

         IF Confirmar = 2 Then Break;
      End;

   Dispose (Buffer);

   { Si la confirmacion OBLIGATORIA fue 2=SI, entonces dar de baja el }
   { nro de registro encontrado. }

   IF Confirmar <> 2 Then NRegistro := 0;
   BuscarRegistro := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .InsertarRegistro.                    ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure InsertarRegistro (Registro : T_Registro; NRegistro : Integer);
Var
   Temp : File of T_Registro;
   R    : T_Registro;
   Cont : Integer;
   T    : Integer;

Begin
   T := TotalRegistros;

   Assign  (Temp, 'TEMP.TMP');
   ReWrite (Temp);
   Reset   (ArUsuario);

   For Cont := 1 to NRegistro do
      Begin
         Read  (ArUsuario, R);
         Write (Temp, R);
      End;

   Write (Temp, Registro);

   For Cont := NRegistro + 1 to T do
      Begin
         Read  (ArUsuario, R);
         Write (Temp, R);
      End;

   Close  (Temp);
   Close  (ArUsuario);            { Borro el archivo de datos }

   SetFAttr (ArUsuario, 0);
   Erase  (ArUsuario);

   Rename (Temp, NArUsuario);     { Renombro temp y ya esta }
   IF IOResult = 0 Then Beep (1);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .EnQueRegistro.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure EnQueRegistro (Registro : T_Registro; Var NRegistro : Integer);
Var
   Archivo  : File;
   Buffer   : ^T_100_Registros;
   RLeidos  : Byte;
   Contador : Byte;
   Mayor    : Boolean;
   Menor    : Boolean;
   CadenaA  : String;
   CadenaR  : String;

Begin
   Assign (Archivo, NArUsuario);
   Reset  (Archivo, 1);

   New (Buffer);

   { Saltear la cabecera }
   BlockRead (Archivo, Buffer^[1], SizeOf (Buffer^[1]), NLE);

   NRegistro := 1;

   Mayor := FALSE;
   Menor := FALSE;

   NLE := SizeOf (Buffer^);

   Case Config.Datos Of
      ANDT: CadenaR := UCase (Registro.Apellido);
      NADT: CadenaR := UCase (Registro.Nombre);
      AEDT: CadenaR := UCase (Registro.Apellido);
      EDTT: CadenaR := UCase (Registro.Empresa);
      CDAN: CadenaR := UCase (Registro.CPostal);
      DCAN: CadenaR := UCase (Registro.Direccion);
      ENW : IF Registro.Empresa = '' Then
		         CadenaR := UCase (Registro.Nombre)
		      else
				   CadenaR := UCase (Registro.Empresa);
   End;

   Repeat
      BlockRead (Archivo, Buffer^, SizeOf (Buffer^), NLE);
      RLeidos := Byte (NLE div SizeOf (T_Registro));

      For Contador := 1 to RLeidos do
         Begin
            Inc (NRegistro);

			   Case Config.Datos Of
			      ANDT: CadenaA := UCase (Buffer^[Contador].Apellido);
			      NADT: CadenaA := UCase (Buffer^[Contador].Nombre);
			      AEDT: CadenaA := UCase (Buffer^[Contador].Apellido);
			      EDTT: CadenaA := UCase (Buffer^[Contador].Empresa);
               CDAN: CadenaA := UCase (Buffer^[Contador].CPostal);
               DCAN: CadenaA := UCase (Buffer^[Contador].Direccion);
			      ENW : IF Registro.Empresa = '' Then
					         CadenaA := UCase (Buffer^[Contador].Nombre);
					      else
							   CadenaA := UCase (Buffer^[Contador].Nombre);
			   End;

            IF Mayor Then
               Begin
   				   IF CadenaR < CadenaA Then
                     Begin
					         Menor := TRUE;
                        Dec (NRegistro);
                     End
                  else
                     Mayor := FALSE;
               End;

            IF not Mayor Then
               Begin
					   IF CadenaR > CadenaA Then
                     Mayor := TRUE;

                  IF (CadenaR < CadenaA) and (NRegistro = 2) Then
						   Begin
                        NRegistro := 1;
							   Break;
                     End;
               End;

            IF (Mayor) and (Menor) Then Break;
         End;

	Until (NLE <> SizeOf (Buffer^)) or ((Mayor) and (Menor));

   Dispose (Buffer);
   Close (Archivo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .GrabarRegistro.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure GrabarRegistro (Registro : T_Registro; NRegistro : Integer);
Begin
   { Grabar en una posicion: como para modificaciones }

   IF NRegistro <> 0 Then
      Begin
         Reset (ArUsuario);
         Seek (ArUsuario, NRegistro - 1);
         Write (ArUsuario, Registro);
         Close (ArUsuario);
         IF IOResult = 0 Then Beep (1);
         Exit;
      End;

   { Grabar en el orden adecuado }
   { 1ero. Averiguar despues de que NRegistro hay q' grabar. Saltear cabec }
   { 2do.  Insertar el registro en el archivo }

   EnQueRegistro (Registro, NRegistro);
   InsertarRegistro (Registro, NRegistro);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .IngresarDatos.                      ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function IngresarDatos (Var Registro : T_Registro; Modifica : Boolean) : Boolean;
Var
   Dev         : Byte;

   Nombre      : String;
   Apellido    : String;
   Empresa     : String;
   Direccion   : String;
   CPostal     : String;
   Localidad   : String;
   WWWEmail    : String;
   Comentarios : String;
   Telefono1   : String;
   Telefono2   : String;
   Celular     : String;
   Fax         : String;
   RadioM      : String;
	Clave       : String;
   Cumple      : String;

   Campo       : Byte;

Begin
   IngresarDatos := FALSE;
   IntroDevs [1] := #60;

   Proc1  := NoHaceNada;

   Nombre      := Registro.Nombre;
   Apellido    := Registro.Apellido;
   Empresa     := Registro.Empresa;
   Direccion   := Registro.Direccion;
   CPostal     := Registro.CPostal;
	Localidad   := Registro.Localidad;
	WWWEmail    := Registro.WWWEMail;
	Comentarios := Registro.Coment;
	Telefono1   := Registro.Telefono1;
	Telefono2   := Registro.Telefono2;
	Celular     := Registro.Celular;
	Fax         := Registro.Fax;
	RadioM      := Registro.RadioM;
	Clave       := Registro.ClaveRM;
	Cumple      := Registro.Cumple;

   MostrarOBJ (0, 0, Seg (P_ModAlt), Ofs (P_ModAlt));

   IF not Modifica Then
  	   MostrarOBJ (0, 65, Seg (P_Altas), Ofs (P_Altas))
 	else
	   MostrarOBJ (0, 60, Seg (P_Modif), Ofs (P_Modif));

   Color (0, 7);

   RowCol (6,  16, Nombre);
   RowCol (8,  16, Apellido);
   RowCol (10, 16, Empresa);
   RowCol (12, 16, Direccion);
   RowCol (14, 16, CPostal);
   RowCol (16, 16, Localidad);
   RowCol (18, 16, WWWEmail);
   RowCol (20, 16, Comentarios);

   RowCol (6,  56, Telefono1);
   RowCol (8,  56, Telefono2);
   RowCol (10, 56, Celular);
   RowCol (12, 56, Fax);
   RowCol (14, 56, RadioM);
   RowCol (14, 74, Clave);
   RowCol (16, 56, Cumple);

   Color (0, 2);

   Campo  := 1;

   Repeat
      IF RadioM = '' Then
		   Begin
		      Clave := '';
		      PrintXY (14, 74, 0, 7, Clave + St (6 - Length (Clave), ' '));
         End;

      Case Campo Of
         1: Begin
 		      { ------ Nombre -------- }
			      Dev := Intro (17, 6,  16, '++++++', Nombre);
			      PrintXY (6, 16, 0, 7, Nombre + St (17 - Length (Nombre), ' '));
            End;
         2: Begin
 		         { ------ Apellido ------ }
	 	         Dev := Intro (17, 8,  16, '++++++', Apellido);
		         PrintXY (8, 16, 0, 7, Apellido + St (17 - Length (Apellido), ' '));
            End;
         3: Begin
 		         { ------ Empresa ------- }
		         Dev := Intro (15, 10, 16, '++++++', Empresa);
		         PrintXY (10, 16, 0, 7, Empresa + St (15 - Length (Empresa), ' '));
            End;
         4: Begin
		         { ------ Direccion ----- }
		         Dev := Intro (30, 12, 16, '++++++', Direccion);
		         PrintXY (12, 16, 0, 7, Direccion + St (30 - Length (Direccion), ' '));
            End;
         5: Begin
		         { ------ CPostal ------- }
		         Dev := Intro (04, 14, 16, '--+--+', CPostal);
		         PrintXY (14, 16, 0, 7, CPostal + St (4 - Length (CPostal), ' '));
            End;
         6: Begin
		         { ------ Localidad ----- }
		         Dev := Intro (15, 16, 16, '++++++', Localidad);
		         PrintXY (16, 16, 0, 7, Localidad + St (15 - Length (Localidad), ' '));
            End;
         7: Begin
		         { ------ WWWEMail ------ }
		         Dev := Intro (45, 18, 16, '++++++', WWWEMail);
		         PrintXY (18, 16, 0, 7, WWWEmail + St (45 - Length (WWWEMail), ' '));
            End;
         8: Begin
		         { ------ Comentarios --- }
		         Dev := Intro (45, 20, 16, '++++++', Comentarios);
		         PrintXY (20, 16, 0, 7, Comentarios + St (45 - Length (Comentarios), ' '));
            End;
         9: Begin
		         { ------ Telefono 1----- }
		         Dev := IntroCTipo (6,  56, '###-####/####', Telefono1);
		         PrintXY (6, 56, 0, 7, Telefono1 + St (13 - Length (Telefono1), ' '));
               AcortarCTel (Telefono1);
            End;
        10: Begin
		         { ------ Telefono 2----- }
		         Dev := IntroCTipo (8,  56, '###-####/####', Telefono2);
		         PrintXY (8, 56, 0, 7, Telefono2 + St (13 - Length (Telefono2), ' '));
               AcortarCTel (Telefono2);
            End;
        11: Begin
		         { ------ Celular ------- }
		         Dev := IntroCTipo (10, 56, '###-####', Celular);
		         PrintXY (10, 56, 0, 7, Celular + St (8 - Length (Celular), ' '));
               AcortarCTel (Celular);
            End;
        12: Begin
		         { ------ Fax ----------- }
		         Dev := IntroCTipo (12, 56, '###-####/####', Fax);
		         PrintXY (12, 56, 0, 7, Fax + St (13 - Length (Fax), ' '));
               AcortarCTel (Fax);
            End;
        13: Begin
	 	         { ------ RadioM -------- }
		         Dev := IntroCTipo (14, 56, '###-####'     , RadioM);
		         PrintXY (14, 56, 0, 7, RadioM + St (8 - Length (RadioM), ' '));
               AcortarCTel (RadioM);
            End;
        14: IF RadioM <> '' Then
               Begin
   		         { ------ Clave --------- }
	   	         Dev := IntroCTipo (14, 74, '######', Clave);
		            PrintXY (14, 74, 0, 7, Clave + St (6 - Length (Clave), ' '));
                  AcortarCTel (Clave);
               End;
        15: Begin
		         { ------ Cumple -------- }
		         Dev := IntroCTipo (16, 56, '##/##', Cumple);
		         PrintXY (16, 56, 0, 7, Cumple + St (5 - Length (Cumple), ' '));
               AcortarCTel (Cumple);
            End;
      End;

      Case Dev Of
         60: IF Nombre + Apellido + Empresa + Direccion + CPostal + Localidad  +
         	       WWWEmail + Comentarios + Telefono1 + Telefono2 + Celular + Fax +
		             RadioM + Clave + Cumple <> '' Then
                      Begin
							    IngresarDatos := TRUE;
                         Break;
                      End;
         27: Break;
         00: Inc (Campo);
         72: Dec (Campo);
         80: Inc (Campo);
         77: Case Campo Of
                1, 2, 3, 4, 5 : Inc (Campo, 8);
                6:  Campo := 15;
                13: IF RadioM <> '' Then Campo := 14;
             End;
         75: Case Campo Of
                9, 10, 11, 12, 13: Dec (Campo, 8);
                14: Campo := 13;
                15: Campo := 6;
             End;
      End;

      IF Campo > 15 Then Campo := 1;
	   IF Campo < 01 Then Campo := 15;
   Until FALSE;

   IntroDevs [1] := #0;

   Registro.Nombre    := Nombre;
   Registro.Apellido  := Apellido;
   Registro.Empresa   := Empresa;
   Registro.Direccion := Direccion;
   Registro.CPostal   := CPostal;
	Registro.Localidad := Localidad;
	Registro.WWWEMail  := WWWEMail;
	Registro.Coment    := Comentarios;
	Registro.Telefono1 := Telefono1;
	Registro.Telefono2 := Telefono2;
	Registro.Celular   := Celular;
	Registro.Fax       := Fax;
	Registro.RadioM    := RadioM;
	Registro.ClaveRM   := Clave;
	Registro.Cumple    := Cumple;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .BorrarRegistro.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure BorrarRegistro (NRegistro : Word);
Var
   Archivo  : File;
   Temp     : File of T_Registro;
   Registro : T_Registro;
   NroR     : Word;

Begin
   MensajeAyuda ('Un momento por favor...');

   Reset (ArUsuario);

   Assign  (Temp, 'temp.tmp');
   ReWrite (Temp);

   NroR := 1;

   While not Eof (ArUsuario) do
      Begin
         Read (ArUsuario, Registro);

         IF NroR <> NRegistro Then
            Write (Temp, Registro);

         Inc (NroR);
      End;

   Close (Temp);
   Close (ArUsuario);
   SetFAttr (ArUsuario, 0);
   Erase (ArUsuario);

   Rename (Temp, NArUsuario);
   IF IOResult = 0 Then Beep (1);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                     .PrepararCadenaANDT.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PrepararCadenaANDT (Var Cadena : String; Registro : T_Registro);
Begin
   Cadena := '';

   IF (Registro.Direccion = '') Then
      Begin
		   Registro.Direccion := Registro.WWWEmail;

         IF Length (Registro.WWWEMail) > 30 Then
			   Registro.Direccion [30] := Chr (26);
      End;

   IF (Registro.Nombre = '') and (Registro.Apellido = '') Then
      Registro.Nombre := Registro.Empresa;

   IF (Registro.Telefono1 = '') Then
      Registro.Telefono1 := Registro.Celular;

   IF Length (Registro.Telefono1) > 8 Then
	   Registro.Telefono1 [0] := Chr (8);

   Cadena := Space (81);
	Insert (Registro.Apellido, Cadena, 2);
   Insert (Registro.Nombre, Cadena, 20);
	Insert (Registro.Direccion, Cadena, 39);
	Insert (Registro.Telefono1, Cadena, 71);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                     .PrepararCadenaNADT.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PrepararCadenaNADT (Var Cadena : String; Registro : T_Registro);
Begin
   Insert (Registro.Nombre, Cadena, 2);
	Insert (Registro.Apellido, Cadena, 20);
	Insert (Registro.Direccion, Cadena, 39);
	Insert (Registro.Telefono1, Cadena, 71);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                     .PrepararCadenaCDAN.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PrepararCadenaCDAN (Var Cadena : String; Registro : T_Registro);
Begin
   Insert (Registro.CPostal, Cadena, 2);
	Insert (Registro.Direccion, Cadena, 10);
   Insert (Registro.Nombre, Cadena, 42);
	Insert (Registro.Apellido, Cadena, 60);
End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                     .PrepararCadenaDCAN.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PrepararCadenaDCAN (Var Cadena : String; Registro : T_Registro);
Begin
	Insert (Registro.Direccion, Cadena, 2);
	Insert (Registro.CPostal, Cadena, 34);
   Insert (Registro.Nombre, Cadena, 42);
	Insert (Registro.Apellido, Cadena, 60);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                     .PrepararCadenaAEDT.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PrepararCadenaAEDT (Var Cadena : String; Registro : T_Registro);
Begin
	Insert (Registro.Apellido, Cadena, 2);
   Insert (Registro.Empresa, Cadena, 20);
	Insert (Registro.Direccion, Cadena, 39);
	Insert (Registro.Telefono1, Cadena, 71);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                     .PrepararCadenaEDTT.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PrepararCadenaEDTT (Var Cadena : String; Registro : T_Registro);
Begin
   Insert (Registro.Empresa, Cadena, 2);
	Insert (Registro.Direccion, Cadena, 20);
	Insert (Registro.Telefono1, Cadena, 54);
	Insert (Registro.Telefono2, Cadena, 71);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .PrepararCadenaENW.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PrepararCadenaENW (Var Cadena : String; Registro : T_Registro);
Begin
   IF Registro.Empresa = '' Then Registro.Empresa := Registro.Nombre;

   Insert (Registro.Empresa, Cadena, 2);
	Insert (Registro.WWWEMail, Cadena, 20);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .PrepararCadena.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PrepararCadena (Var Cadena : String; Registro : T_Registro; Datos : Byte);
Begin
   IF (Registro.Telefono1 = '') Then
      Registro.Telefono1 := Registro.Celular;

   IF Length (Registro.Telefono1) > 8 Then
	   Registro.Telefono1 [0] := Chr (8);

   IF Length (Registro.Telefono2) > 8 Then
	   Registro.Telefono1 [0] := Chr (8);

   Cadena := '';
   Cadena := Space (81);

   Case Datos Of
      ANDT: PrepararCadenaANDT (Cadena, Registro);
      NADT: PrepararCadenaNADT (Cadena, Registro);
      AEDT: PrepararCadenaAEDT (Cadena, Registro);
      EDTT: PrepararCadenaEDTT (Cadena, Registro);
       ENW: PrepararCadenaENW  (Cadena, Registro);
      CDAN: PrepararCadenaCDAN (Cadena, Registro);
      DCAN: PrepararCadenaDCAN (Cadena, Registro);
   End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .PrepararDatos.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function PrepararDatos (Var T : Integer; SoloDato : String; Var Indice : T_p_Indice; Datos : Byte) : Boolean;
Var
   Buffer    : ^T_100_Registros;
   Archivo   : File;
   RLeidos   : Byte;
   Cabecera  : T_Registro;

   Contador  : Integer;
   NBloque   : Byte;
   NLeida    : Byte;
   Cadena    : String;
   MaximoR   : Integer;
   Quiet     : Boolean;

Begin
   Quiet := (T = SenialNoHacer);

   FillChar (Indice^, SizeOf (Indice^), 0);

   IF not Quiet Then
	   MensajeAyuda ('Un momento por favor...');

   PrepararDatos := FALSE;

   T := TotalRegistros - 1;

   MaximoR := 0;

   New (Buffer);
   FillChar (Buffer^, SizeOf (Buffer^), 0);

   Assign (Archivo, NArUsuario);
   Reset  (Archivo, 1);

   BlockRead (Archivo, Cabecera, SizeOf (Cabecera), NLE);

   NLE := SizeOf (Buffer^);          { Para el comienzo... }

   NBloque := 0;

   While NLE = SizeOf (Buffer^) do            { Cuando no lleno el buf...}
      Begin
         Inc (NBloque);

         IF MaxAvail < SizeOf (DatosLR [NBloque]^) Then
            Begin
               Mensaje (0, ' No hay memoria suficiente para el proceso ', Normal);
               Dispose (Buffer);

               For Contador := 1 to NBloque - 1 do
                  Dispose (DatosLR [Contador]);

               Dispose (Indice);
               Exit;
            End;

         New (DatosLR [NBloque]);

         For NLeida := 1 to 8 do
            Begin
				   BlockRead (Archivo, Buffer^, SizeOf (Buffer^), NLE);
               RLeidos := Byte (NLE div SizeOf (T_Registro));

               For Contador := 1 to RLeidos do
                  IF (Pos (SoloDato, Buffer^[Contador].Nombre)   <> 0) or
						   (Pos (SoloDato, Buffer^[Contador].Apellido) <> 0) or
							(Pos (SoloDato, Buffer^[Contador].Empresa)  <> 0) or
							(SoloDato = '') Then

                     Begin
                        PrepararCadena (Cadena, Buffer^[Contador], Datos);
                        Inc (MaximoR);
                        Indice^[MaximoR] := (((NBloque - 1) * MaxDato) + ((NLeida - 1) * 100) + Contador);
                        PutDatoL (MaximoR, Cadena);
                     End;

               IF (T > 1000) and not (Quiet) Then
					   Porcentaje (25, 45, 14, (((NBloque - 1) * MaxDato) + ((NLeida - 1) * 100) + Contador), T);

               IF NLE <> SizeOf (Buffer^) then Break;
            End;
      End;

   Dispose (Buffer);
   T := MaximoR;
   PrepararDatos := TRUE;
   Close (Archivo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .DatosParaListar.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function DatosParaListar (Var Cadena : String) : Boolean;
Var
   Dev : Byte;

Begin
   MensajeAyuda ('Ingrese un dato o pulse <ENTER>.');
   Cadena := '';

   VentanaBold (' Datos para listar ', 11, 31, 16, 71, FALSE);

   PrintXY (14, 33, 0, 7, 'Buscar datos con :▐██████████████████');
   PrintXY (15, 33, 8, 7, 'Pulse <ENTER> para ver lista completa');

   Color (15, 0);
   Dev := Intro (17, 14, 52, '++++++', Cadena);

   Llenar (9, 30, 21, 80, '░', ColorLF (1, 7));
   DatosParaListar := (Dev = 0);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .BuscarUno.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function BuscarUno (ABuscar : String; Var A, T : Integer) : Boolean;
Var
   Contador : Integer;
   Encontro : Boolean;
   P, U     : Integer;
   AAnt     : Integer;

Begin
   AAnt      := A;
   BuscarUno := FALSE;
   Encontro  := FALSE;

   { Busca para arriba }

   For Contador := A + 1 to T do
      IF Pos (UCase (ABuscar), UCase (GetDatoL (Contador))) <> 0 Then
         Begin
            A := Contador;
            Encontro := TRUE;
            Break;
         End;

   { Si ya llego y no encontro, dar la vuelta hasta el actual }

   IF (not Encontro) and (A <> 1) Then
      For Contador := 1 to A do
         IF Pos (UCase (ABuscar), UCase (GetDatoL (Contador))) <> 0 Then
            Begin
               A := Contador;
               Encontro := TRUE;
               Break;
            End;

   IF (not Encontro) or (AAnt = A) Then Exit;
   BuscarUno := TRUE;

   IF A <= (L^.R2 - L^.R1 + 1) Then
      Begin
         P := 1;
         U := (L^.R2 - L^.R1 + 1);
         IF U > T Then U := T;
      End
   else
	   Begin
		   U := A;
         P := U - (L^.R2 - L^.R1 + 1) + 1;
         IF P < 1 Then P := 1;
      End;

   ImprimeItemsRAM (A, T, P, U);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .BuscarEnLista.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function BuscarEnLista (Var A, T, P, U, R : Integer) : Byte;
Var
   ABuscar : String;
   Fondo   : ^T_Pantalla;
   Dev     : Byte;
   Repite  : Boolean;

Begin
   BuscarEnLista := 0;
   Repite        := FALSE;

   New (Fondo);
   Lee (20, 1, 25, 80, Fondo^);

   ABuscar := '';
   MostrarOBJ (21, 18, Seg (P_LBusc), Ofs (P_LBusc));

   Color (0, 2);
   Dev := Intro (23, 23, 38, '++++++', ABuscar);

   IF (Dev <> 0) or (ABuscar = '') Then
      Begin
         Escribe (20, 1, 25, 80, Fondo^);
         Dispose (Fondo);
         Exit;
      End;

   Tec      := #32;                      { Para la primera vez... }
   Especial := FALSE;

   Repeat
      IF Especial Then
         Case Tec Of
            #80: Begin; BuscarEnLista := 80; Break; End;
            #72: Begin; BuscarEnLista := 72; Break; End;
         End
      else
         Case Tec Of
            #27: Break;
            #13: Begin; BuscarEnLista := 13; Break; End;
            #32: Begin
		             IF not BuscarUno (ABuscar, A, T) Then
		 				    Begin
                         IF not Repite Then
                            PrintXY (25, 25, 10, 0, 'No hay datos con esa descripción')
                         else
                            PrintXY (25, 27, 10, 0, 'No se encontraron más datos');

                         Beep (1);
                         Espera (0.40);
					          Break;
                      End
                   else
                      Begin
                        R := 0;
                        U := 0;
                        P := 0;
					         PrintXY (25, 31, 14, 8, '  <BARRA> Siguiente  ');
                      End;
                   End;
         End;

      Especial := LeeTecla (Tec);
      Repite   := TRUE;
   Until FALSE;

   Escribe (20, 1, 25, 80, Fondo^);
   Dispose (Fondo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Detalle.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Detalle (NRegistro : Integer);
Var
   R          : T_Registro;
   Contador   : Byte;
   Col1, Col2 : Byte;
   Extras     : Byte;
   Alto       : Byte;
   Rens       : Array [1..9] of String;
   RenUsado   : Byte;
   RenExtra   : Byte;
   Fondo      : T_Pantalla;
   CRSombraAnt: Byte;

Begin
   Inc (NRegistro);                 { Para sumarle uno por la cabecera }

   LeerRegistro (R, NRegistro);

   VB^.Cuadro.L := 1;
   CRSombraAnt  := CRSombra;
   CRSombra     := ColorLF (8, 0);

   Col1 := 0;
   IF R.Nombre    <> '' Then Inc (Col1);
   IF R.Apellido  <> '' Then Inc (Col1);
   IF R.Empresa   <> '' Then Inc (Col1);
   IF R.Direccion <> '' Then Inc (Col1);
   IF R.CPostal   <> '' Then Inc (Col1);
   IF R.Localidad <> '' Then Inc (Col1);

   Col2 := 0;
   IF R.Telefono1 <> '' Then Inc (Col2);
   IF R.Telefono2 <> '' Then Inc (Col2);
   IF R.Fax       <> '' Then Inc (Col2);
   IF R.Celular   <> '' Then Inc (Col2);
   IF R.RadioM    <> '' Then Inc (Col2);
   IF R.Cumple    <> '' Then Inc (Col2);

   Extras := 0;
   IF R.WWWEMail <> '' Then Inc (Extras);
   IF R.Coment   <> '' Then Inc (Extras);

   Alto := Col1;
   IF Col2 > Alto Then Alto := Col2;
   Alto := Alto + Extras + (Ord (Extras <> 0));

   For Contador := 1 to 9 do
      Rens [Contador] := Space (74);

   RenUsado := 0;

   IF R.Nombre    <> '' Then Begin Inc (RenUsado); Insert ('Nombre...: ' + R.Nombre   , Rens [RenUsado], 2); End;
   IF R.Apellido  <> '' Then Begin Inc (RenUsado); Insert ('Apellido.: ' + R.Apellido , Rens [RenUsado], 2); End;
   IF R.Empresa   <> '' Then Begin Inc (RenUsado); Insert ('Empresa..: ' + R.Empresa  , Rens [RenUsado], 2); End;
   IF R.Direccion <> '' Then Begin Inc (RenUsado); Insert ('Dirección: ' + R.Direccion, Rens [RenUsado], 2); End;
   IF R.CPostal   <> '' Then Begin Inc (RenUsado); Insert ('C. Postal: ' + R.CPostal  , Rens [RenUsado], 2); End;
   IF R.Localidad <> '' Then Begin Inc (RenUsado); Insert ('Localidad: ' + R.Localidad, Rens [RenUsado], 2); End;

   RenExtra := RenUsado + 2;

   RenUsado := 0;
   IF R.Telefono1 <> '' Then Begin Inc (RenUsado); Insert ('Teléfono.: ' + R.Telefono1, Rens [RenUsado], 45); End;
   IF R.Telefono2 <> '' Then Begin Inc (RenUsado); Insert ('Teléfono.: ' + R.Telefono2, Rens [RenUsado], 45); End;
   IF R.Fax       <> '' Then Begin Inc (RenUsado); Insert ('Fax......: ' + R.Fax      , Rens [RenUsado], 45); End;
   IF R.Celular   <> '' Then Begin Inc (RenUsado); Insert ('Celular..: ' + R.Celular  , Rens [RenUsado], 45); End;
   IF R.RadioM    <> '' Then Begin Inc (RenUsado); Insert ('Radio M..: ' + R.RadioM   , Rens [RenUsado], 45); End;
   IF R.ClaveRM   <> '' Then Insert ('C∙' + R.ClaveRM, Rens [RenUsado], 65);
   IF R.Cumple    <> '' Then Begin Inc (RenUsado); Insert ('Cumleaños: ' + R.ClaveRM  , Rens [RenUsado], 45); End;

   IF RenUsado + 2 > RenExtra Then RenExtra := RenUsado + 1;

   RenUsado := 0;
   IF R.WWWEMail <> '' Then Begin Inc (RenUsado); Rens [RenExtra + (RenUsado - 1)] := ' WWW/E-mail..: ' + R.WWWEMail; End;
   IF R.Coment   <> '' Then Begin Inc (RenUsado); Rens [RenExtra + (RenUsado - 1)] := ' Comentrarios: ' + R.Coment;   End;

   For Contador := 1 to 9 do
      Rens [Contador][0] := Chr (74);

   Lee (7, 1, 20, 80, Fondo);
   VentanaBold (' Información detallada ', 8, 3, 11 + Alto, 78, FALSE);

   For Contador := 1 to Alto do
      PrintXY (10 + Contador, 4, 0, 7, Rens [Contador]);

   CursorOff;
   Pause;
   Escribe (7, 1, 20, 80, Fondo);

   VB^.Cuadro.L := 0;
   CRSombra := CRSombraAnt;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                              .Swap.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Swap (Item1, Item2 : Integer; Var Indice : T_P_Indice);
Var
   Aux  : String;
   AuxI : Integer;

Begin
   Aux := GetDatoL (Item1);
   PutDatoL (Item1, GetDatoL (Item2));
   PutDatoL (Item2, Aux);

   AuxI := Indice ^[Item1];
   Indice ^[Item1] := Indice^[Item2];
   Indice ^[Item2] := AuxI;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .ShellSort.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ShellSort (T : Integer; Var Indice : T_P_Indice);
Var
   OffSet : Integer;
   Limite : Integer;
   Cambio : Integer;
   Item   : Integer;

Begin
   Offset := T div 2;

   While OffSet > 0 do
      Begin
         Limite := T - OffSet;

         Repeat
            Cambio := 0;

            For Item := 1 to Limite do
               Begin
                  IF GetDatoL (Item) > GetDatoL (Item + OffSet) Then
                     Swap (Item, Item + OffSet, Indice);

                  Cambio := Item;
               End;

            Limite := Cambio - OffSet;
         Until Cambio = 0;

         OffSet := OffSet div 2;
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .VerEncabezado.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure VerEncabezado (Datos : Byte);
Begin
   Case Datos Of
      ANDT: PrintXY (5, 2, 0, 7, 'Apellido          Nombre             Dirección                       Teléfono');
      NADT: PrintXY (5, 2, 0, 7, 'Nombre            Apellido           Dirección                       Teléfono');
      AEDT: PrintXY (5, 2, 0, 7, 'Apellido          Empresa            Dirección                       Teléfono');
      EDTT: PrintXY (5, 2, 0, 7, 'Empresa           Dirección                         Teléfono 1     Teléfono 2');
       ENW: PrintXY (5, 2, 0, 7, 'Empresa/Nombre    Dirección WWW/E-Mail                                       ');
      CDAN: PrintXY (5, 2, 0, 7, 'C.P.    Dirección                       Apellido          Nombre             ');
      DCAN: PrintXY (5, 2, 0, 7, 'Dirección                       C.P.    Apellido          Nombre             ');
   End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .CambiarDatos.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CambiarDatos (Cadena : String; Indice : T_p_Indice; Var Datos : Byte);
Var
   T : Integer;

Begin
   Inc (Datos); IF Datos > 7 Then Datos := 1;
   VerEncabezado (Datos);

   LiberarDatosLR;

   T := SenialNoHacer;
   IF PrepararDatos (T, Cadena, Indice, Datos) Then;

   IF (Datos <> Config.Datos) and not ((Config.Datos =1) and (Datos = 3)) Then
	   Ordenar (Indice);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Ordenar.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Ordenar (Var Indice : T_P_Indice);
Begin
   Llenar (7, 1, 21, 80, ' ', 0);
   Color (12, 0);

   Centrar (13, 40, 'Ordenando, un momento por favor ...');

   ShellSort (TotalRegistros - 1, Indice);
   PrintXY (13, 1, 0, 0, Space (80));
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .LetraImpresora.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LetraImpresora (Var Impresora : Text; Letra : Byte);
Begin
   Case Letra Of
	   Normal: Begin
		           Write (Impresora, Chr (27) + Chr (120) + Chr (0));
					  Write (Impresora, Chr (18));
              End;
		 Roman: Begin
		           Write (Impresora, Chr (27) + Chr (120) + Chr (1));
					  Write (Impresora, Chr (27) + Chr (107) + Chr (0));
		        End;
		  SanS: Begin
		           Write (Impresora, Chr (27) + Chr (120) + Chr (1));
					  Write (Impresora, Chr (27) + Chr (107) + Chr (1));
		        End;
   End;
End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .ImprimirArchivo.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function ImprimirArchivo (Datos, Calidad, THoja, Encabez : Byte; T : Integer) : Byte;
Var
   Impresora : Text;
   Contador  : Integer;
   YaHizo    : Boolean;
   Linea     : Byte;

Begin
   ImprimirArchivo := 1;    { No esta lista }

   Assign  (Impresora, 'PRN');
   ReWrite (Impresora);

  { Inicializar impresora }
   Write (Impresora, Chr (27) + Chr (64));

   LetraImpresora (Impresora, Calidad);

   IF IOResult = 160 Then
	   Begin
		   Mensaje (0, 'La impresora no está lista', Normal);
         Exit;
      End;

   Llenar (7, 1, 21, 80, ' ', 0);
   Color (12, 0);
   Centrar (13, 40, 'Imprimiendo, un momento por favor ...');
	Centrar (14, 40, 'Apague su impresora para cancelar el proceso');

   Contador := 1;
   YaHizo := FALSE;

   Linea := 1;

   While Contador <= T do
      Begin
         IF (Encabez = 1) or ((Encabez = 2) and not (YaHizo)) Then
			   Begin
               YaHizo := TRUE;

               IF Calidad <> Roman Then
					   LetraImpresora (Impresora, Roman);

               WriteLn (Impresora, '╒══════════════════════════════════════════════════════════════════════════════╕');

					Case Datos Of
				      ANDT: WriteLn (Impresora,'│Apellido          Nombre             Dirección                       Teléfono │');
				      NADT: WriteLn (Impresora,'│Nombre            Apellido           Dirección                       Teléfono │');
				      AEDT: WriteLn (Impresora,'│Apellido          Empresa            Dirección                       Teléfono │');
				      EDTT: WriteLn (Impresora,'│Empresa           Dirección                         Teléfono 1     Teléfono 2 │');
				       ENW: WriteLn (Impresora,'│Empresa/Nombre    Dirección WWW/E-Mail                                        │');
                  CDAN: WriteLn (Impresora,'│C.P.    Dirección                       Apellido          Nombre              │');
                  DCAN: WriteLn (Impresora,'│Dirección                       C.P.    Apellido          Nombre              │');
				   End;

               WriteLn (Impresora, '╘══════════════════════════════════════════════════════════════════════════════╛');

               IF Calidad <> Roman Then
					   LetraImpresora (Impresora, Calidad);

               Linea := Linea + 3;
            End;

         Repeat
            WriteLn (Impresora, GetDatoL (Contador));

            IF Port [$60] = 1 Then
               Begin
                  Llenar (13, 1, 14, 80, ' ', 0);
                  Mensaje (0, 'Impresión cancelada por el usuario', Normal);
                  ImprimirArchivo := 2;
                  Close (Impresora);
                  Exit;
               End;

            IF IOResult = 160 Then
               Begin
                  Llenar (13, 1, 14, 80, ' ', 0);
                  Mensaje (0, 'La impresora no recibe más datos. Cancelando la impresión', Normal);
                  ImprimirArchivo := 2;
                  Close (Impresora);
                  Exit;
               End;

            Inc (Contador);
            Inc (Linea);

            IF Linea > LineasHoja [THoja] Then
				   Begin
                  Linea := 1;
					   Write (Impresora, Chr(12));
               End;

         Until (Contador > T) or (Linea = 1);
      End;

   PrintXY (13, 1, 0, 0, Space (80));

   Write (Impresora, Chr (12));
   Close (Impresora);
   Beep (1);
   ImprimirArchivo := 0;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .VerStatusPrint.                      ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure VerStatusPrint (Calidad, THoja, Opcion : Byte; T : Integer);
Var
   Contador  : Byte;
   TEstimado : String [10];
   CantidadH : String [02];
   Min, Segs : Integer;
   Aux       : String;
   Hojas     : Byte;
   SubOpcion : Array [1..3] Of Byte;

Begin
   SubOpcion [1] := Calidad;
   SubOpcion [2] := THoja;
   SubOpcion [3] := 1;

   Segs := Trunc (T * SegCalidad [Calidad]);
   Min  := Segs div 60;
   Segs := Trunc (Segs + 60) MOD 60;

   Str (Min, Aux); Aux := Aux + 'm';
   Str (Segs, TEstimado);
   TEstimado := Aux + ' ' + TEstimado + 's';
   Hojas := T div (LineasHoja [THoja] - (Config.Encabez * 2)) + 1;
   Str (Hojas, CantidadH);

   Color (1, 7);
	RowCol (09, 52, TEstimado); Tab (62);
	RowCol (10, 52, CantidadH); Tab (62);

   For Contador := 1 to 3 do
      Begin
         IF (Contador = Opcion) Then
            IF Contador <= 2 Then Color (7, 8) else Color (15, 8)
         else
            IF Contador <= 2 Then Color (1, 7) else Color (6, 7);

         RowCol (10 + (Contador * 2), 18, DatosO [Contador, SubOpcion [Contador]]);
         Tab (61);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .ImprimirListado.                      ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImprimirListado (T : Integer; Datos : Byte; Indice : T_P_Indice);
Var
   Fondo     : T_Pantalla;
   Opcion    : Byte;
   SubOpcion : Array [1..3] Of Byte;
   Dev       : Byte;

Begin
   AyudaT := 'Impresión de listados';
   AyudaC := 336;
   AyudaF := 352;

   SalvarCursor;
   CursorOff;

   Lee (1, 1, 21, 80, Fondo);

  { Prepara la Pantalla }

   LlenarColor (9, 17, 18, 66, 8);
   MostrarOBJ (7, 14, Seg (P_ImpLis), Ofs (P_ImpLis));
   PrintXY (20, 1, 0, 0, Space (80));
   PrintXY (21, 1, 2, 0, ' Use los cursores (' + Chr (26) + ') y el ENTER, para cambiar la configuración...         ');

 { Prepara el menu }
   Opcion := 3;
   SubOpcion [1] := Config.Calidad;
   SubOpcion [2] := Config.THojas;
   SubOpcion [3] := 1;

   Repeat
      VerStatusPrint (SubOpcion [1], SubOpcion [2], Opcion, T);

      Especial := LeeTecla (Tec);

      IF Especial Then
         Case Tec Of
            #80: Inc (Opcion);
            #72: Dec (Opcion);
         End
      else
         Case Tec Of
            #27: Break;
            #13: IF Opcion = 3 Then
   					  Begin
						     Dev := ImprimirArchivo (Datos, SubOpcion [1], SubOpcion [2], Config.Encabez, T);
							  IF Dev = 0 Then Break;       { 0=Todo OK }  { 2=canc}
							  IF Dev = 2 Then Break;       { 1=No esta lista }
                    End
                 else
                    Begin
      				     Inc (SubOpcion [Opcion]);
                       IF (SubOpcion [Opcion] > 3) or (DatosO [Opcion, SubOpcion [Opcion]] = '') Then SubOpcion [Opcion] := 1;
                    End;
         End;

      IF Opcion > 3 Then Opcion := 3;
      IF Opcion < 1 Then Opcion := 1;
   Until FALSE;

   RecuperarCursor;
   Escribe (1, 1, 21, 80, Fondo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .OrdenarEnArchivo.                     ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure OrdenarEnArchivo (Datos : Byte);
Var
   Contador : Integer;
   Indice   : T_p_Indice;
   T        : Integer;
   Aux      : Byte;

   Temp     : File Of T_Registro;
   Registro : T_Registro;

Begin
   New (Indice);
   T := SenialNoHacer;

   IF Not PrepararDatos (T, '', Indice, Datos) then Exit;

   ShellSort (TotalRegistros - 1, Indice);

   Assign  (Temp, 'Temp.tmp');
   ReWrite (Temp);
   Reset   (ArUsuario);

   Read  (ArUsuario, Registro);              { Copio la cabecera }
   Write (Temp, Registro);

   For Contador := 1 to T do
      Begin
         Seek (ArUsuario, Indice^[Contador]);
         Read (ArUsuario, Registro);
         Write (Temp, Registro);
      End;

   Close  (Temp);
   Close  (ArUsuario);
   Erase  (ArUsuario);
   Rename (Temp, NArUsuario);

   LiberarDatosLR;
	Dispose (Indice);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .LeerConfig.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure LeerConfig (Var C : T_Config);
Var
   Archivo : File of T_Config;

Begin
   Assign (Archivo, 'agenda.cfg');
   Reset  (Archivo);

   FillChar (C, SizeOf (C), 1);

   IF IOResult = 0 Then
      Begin
		   Read (Archivo, C);
         Close (Archivo);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .GrabarConfig.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure GrabarConfig (C : T_Config);
Var
   Archivo : File of T_Config;

Begin
   Assign (Archivo, 'agenda.cfg');
   ReWrite (Archivo);
   Write (Archivo, C);
   Close (Archivo);

   IF IOResult = 0 Then Beep (3);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .PantallaAvisosMemo.                      ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PantallaAvisosMemo (AD : Byte);
Begin
   RSombra := FALSE;
   Llenar (8, 1, 25, 80, '░', ColorLF (1, 7));

   IF AD = pMemo Then
      PrintXY (8, 1, 0, 7, '                                 Agenda Diaria                                  ')
   else
      PrintXY (8, 1, 0, 7, '                               Sistema de Avisos                                ');

   MostrarOBJ (8, 0,  Seg (P_DA_I), Ofs (P_DA_I));
   MostrarOBJ (8, 74, Seg (P_DA_D), Ofs (P_DA_D));
   PrintXY (25, 8, 1, 7, St (67, '▓'));

   Llenar (11, 13, 23, 72, '░', ColorLF (7, 0));
   Recuadro (10, 11, 22, 70, AnchoM2);

   PrintXY (12, 12, 0, 7, '╞════════════════════════════════════════════════════════╡');
   PrintXY (20, 12, 0, 7, '╞════════════════════════════════════════════════════════╡');

   IF AD = pMemo Then
      Begin
         PrintXY (11, 13, 0, 2, ' Tarea                           Día             Hora   ');
		   PrintXY (11, 14, 4, 2, 'T');
		   PrintXY (11, 46, 4, 2, 'D');
		   PrintXY (11, 62, 4, 2, 'H');
      End
   else
      Begin
         PrintXY (11, 13, 0, 2, ' Evento (Cumple, TV, etc)          Tipo        Día/Mes  ');
		   PrintXY (11, 14, 4, 2, 'E');
		   PrintXY (11, 60, 4, 2, 'D');
		   PrintXY (11, 48, 4, 2, 'T');
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .PrepararDatosAvisos.                    ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PrepararDatosAvisos (Var T : Integer; Var DatosAvisos : T_p_DatosMA);
Var
   Archivo  : File of T_Aviso;
   Registro : T_Aviso;

Begin
   T := 0;

   New (DatosAvisos);
   FillChar (DatosAvisos^, SizeOf (DatosAvisos^), 32);

   IF NArAvisos = '' Then Exit;

   Assign (Archivo, NArAvisos);
   Reset  (Archivo);

   IF IOResult <> 0 Then Exit;

   While (not Eof (Archivo)) and (T < 255) do
      Begin
         Inc (T);
         Read (Archivo, Registro);

         DatosAvisos^[T][0] := Chr (54);

         Insert (Registro.Evento, DatosAvisos^ [T], 2);
         Insert (Registro.Fecha,  DatosAvisos^ [T], 53 - Length (Registro.Fecha));

         Case Registro.Tipo Of
            Anual: Insert ('Æ', DatosAvisos^ [T], 35);
          Mensual: Insert ('M', DatosAvisos^ [T], 35);
          Semanal: Insert ('S', DatosAvisos^ [T], 35);
         End;
      End;

   Close (Archivo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .ImprimeOpcionesMA.                     ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImprimeOpcionesMA (Opcion : Byte);
Const
   Opciones : Array [1..3] Of String [10] = (' Agregar ', ' Eliminar ', ' Regresar ');
Var
   Contador : Byte;

Begin
   For Contador := 1 to 3 do
      Begin
         IF Contador = Opcion Then Color (7, 8) else Color (4, 7);
         RowCol (21, 6 + Contador * 15, Opciones [Contador]);
         IF Contador = Opcion Then Color (15, 8) else Color (14, 7);
         RowCol (21, 6 + Contador * 15 + 1, Opciones [Contador][2]);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .ImprimeItemsMA.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImprimeItemsMA (A, MinR, MaxR, P, U : Integer; DatosMA : T_p_DatosMA);
Var
   Contador : Byte;
   Ren      : Byte;

Begin
   Ren := MinR;

   For Contador := P to U do
      Begin
		   IF Contador = A Then Color (14, 8) else Color (0, 7);
         RowCol (Ren, 14, DatosMA^[Contador]);
         Inc (Ren);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .GrabarAviso.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure GrabarAviso (Registro : T_Aviso; DatosAvisos : T_p_DatosMA; Var T : Integer);
Var
   Buffer    : ^T_250_Aviso;
   Archivo   : File;
   RegLeido  : T_Aviso;
   Codigo    : Integer;
   ValRegL   : Integer;
   ValRegE   : Integer;
   Contador  : Byte;
   ContMover : Byte;
   Encontro  : Boolean;

Begin
   IF T = MaxMA Then
      Begin
         Mensaje (0, 'No hay mas espacio para avisos', Normal);
         Exit;
      End;

   Dispose (DatosAvisos);
   New (Buffer);

   IF T <> 0 Then                { Para que no abra el archivo al pedo }
      Begin
         Assign (Archivo, NArAvisos);
		   Reset (Archivo, 1);
         BlockRead (Archivo, Buffer^, SizeOf (Buffer^), NLE);
         Close (Archivo);
      End
   else
      Begin
         NArAvisos := Copy (NArUsuario, 1, Pos ('.', NArUsuario) - 1) + '.ada';
         Assign (Archivo, NArAvisos);
      End;

  { Ahora GRABAR: semanal, mensual, y anual }

   Contador := 1;
   Encontro := FALSE;

   IF T = 0 Then
      Begin
         T := 1;
         Buffer^[1] := Registro;
      End
   else
      Begin
         For Contador := 1 to T do
            IF (Buffer^[Contador].Tipo = Registro.Tipo) or
				   (Buffer^[Contador].Tipo < Registro.Tipo) Then
					   Begin
						   Encontro := TRUE;
							Break;
                  End;

         IF (Contador = T) and (not Encontro) Then Inc (Contador);

         For ContMover := T downTO Contador do
            Buffer^[ContMover + 1] := Buffer^[ContMover];

         Buffer^[Contador] := Registro;
         Inc (T);
      End;

   ReWrite (Archivo, 1);
	BlockWrite (Archivo, Buffer^, SizeOf (T_Aviso) * T, NLE);
	Close (Archivo);
	Dispose (Buffer);

   PrepararDatosAvisos (T, DatosAvisos);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .IngresarAAnual.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function IngresarAAnual : String;
Var
   Cadena : String;
   Dev    : Byte;

Begin
   IngresarAAnual := '';

   PrintXY (21, 46, 0, 7, 'Anual');
   Cadena := '';

   Color (15, 8);

	Repeat
	   Dev := IntroCTipo (21, 63, '##/##', Cadena);
	   IF (Dev <> 0) Then Cadena := '';
		IF (Cadena = '') Then Break;
      CheckFecha (Cadena);
      IF Cadena = '' Then Beep (6) else IngresarAAnual := Cadena;
   Until (Cadena <> '');
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .IngresarAMensual.                      ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function IngresarAMensual : String;
Var
   Cadena : String;
   Dev    : Byte;

Begin
   IngresarAMensual := '';

   PrintXY (21, 46, 0, 7, 'Mensual.    El día:');
	PrintXY (21, 65, 8, 7, '▐');
   Cadena := '';

   Color (15, 8);

	Repeat
	   Dev := IntroCTipo (21, 66, '##', Cadena);
	   IF (Dev <> 0) Then Cadena := '';
		IF (Cadena = '') Then Break;
      Cadena := Cadena + '/01';            { Para chequear }
      CheckFecha (Cadena);
      Cadena := Left (Cadena, 2);
      IF Cadena = '' Then Beep (6) else IngresarAMensual := Cadena;
   Until (Cadena <> '');
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .IngresarASemanal.                     ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function IngresarASemanal : String;
Var
   Fondo  : ^T_Pantalla;
   Dev    : Byte;
   Opcion : Byte;

Begin
   IngresarASemanal := '';

   PrintXY (21, 46, 0, 7, 'Semanal');

   New (Fondo);
	Lee (16, 55, 25, 75, Fondo^);

   Items^[1] := ' #Lunes         ';
   Items^[2] := '  #Martes       ';
   Items^[3] := '   #Miércoles   ';
   Items^[4] := '    #Jueves     ';
   Items^[5] := '     #Viernes   ';
   Items^[6] := '      #Sábado   ';
   Items^[7] := '       #Domingo ';

   Dev := 0;
   Opcion := Crearmenu (' Que días? ', 16, 55, Dev);
   Escribe (16, 55, 25, 75, Fondo^);
   Dispose (Fondo);

   Case Opcion Of
      1: IngresarASemanal := 'Lunes';
      2: IngresarASemanal := 'Martes';
      3: IngresarASemanal := 'Miércoles';
      4: IngresarASemanal := 'Jueves';
      5: IngresarASemanal := 'Viernes';
      6: IngresarASemanal := 'Sábado';
      7: IngresarASemanal := 'Domingo';
   End;

   FillChar (Items^, SizeOF (Items^), 0);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .AgregarAviso.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure AgregarAviso (Var A, T, P, U, R, MinR, MaxR : Integer; DatosAvisos : T_p_DatosMA);
Var
   Cadena   : String;
   Dev      : Byte;
   Registro : T_Aviso;
   Fondo    : ^T_Pantalla;

Begin
   New (Fondo);

   PrintXY (21, 13, 7, 8, '▌                              ▐█████████████████▌     ▐');

   Color (15, 8);

   FillChar (Registro, SizeOf (Registro), 0);

   Repeat
	   Cadena := '';
	   Dev := Intro (30, 21, 14, '++++++', Cadena);
	   IF (Dev <> 0) or (Cadena = '') Then Break;
      Registro.Evento := Cadena;


      Lee (20, 45, 25, 70, Fondo^);
      Items^[1] := ' #Anual     ';
      Items^[2] := '  #Mensual  ';
      Items^[3] := '   #Semanal ';
      Registro.Tipo := Crearmenu (' Tipo ', 20, 45, dev);
      Escribe (20, 45, 25, 70, Fondo^);
      Dispose (Fondo);

      Case Registro.Tipo of
         0: Break;
         1: Registro.Fecha := IngresarAAnual;
         2: Registro.Fecha := IngresarAMensual;
         3: Registro.Fecha := IngresarASemanal;
      End;

      IF Registro.Fecha = '' Then Break;

      GrabarAviso (Registro, DatosAvisos, T);
   Until TRUE;

   R := MinR;
   A := Ord (T <> 0);
   P := A;
   U := (MaxR - MinR + 1);
   IF U > T Then U := T;

   IF T <> 0 Then
	   PrintXY (16, 13, 7, 7, Space (56));     { Limpia la el "no hay datos" }

   PrintXY (21, 13, 0, 7, Space (56));     { Limpia los campo de ingresar }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .EliminarAviso.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure EliminarAviso (Var A, T, P, U, R, MinR, MaxR : Integer; DatosAvisos : T_p_DatosMA);
Var
   Archivo  : File;
   Buffer   : ^T_250_Aviso;
   Contador : Byte;

Begin
   IF T = 0 Then Exit;

   New (Buffer);

   Assign (Archivo, NArAvisos);
   Reset  (Archivo, 1);

   BlockRead (Archivo, Buffer^, SizeOf (Buffer^), NLE);
   Close (Archivo);

   Dec (T);

   For Contador := A to T do
      Buffer^[Contador] := Buffer^[Contador + 1];

   For Contador := A to T do
      DatosAvisos^[Contador] := DatosAvisos^ [Contador + 1];

   ReWrite (Archivo, 1);
   BlockWrite (Archivo, Buffer^, SizeOf (T_Aviso) * T, NLE);
   Close (Archivo);

   Dispose (Buffer);

  { Actualizar las vars del listado }

   R := MinR;
   A := Ord (T <> 0);
   P := A;
   U := (MaxR - MinR + 1);
   IF U > T Then U := T;

   Beep (3);

   Llenar (MinR, 13, MaxR, 68, ' ', ColorLF (0, 7));

   IF T = 0 Then
	   Begin
		   PrintXY (16, 29, 5, 7, 'No hay datos para avisar');
         Erase (Archivo);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .EnAUTOEXEC.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function EnAUTOEXEC : Boolean;
Var
   Archivo     : Text;
   Cadena      : String;
   DirActual   : String;
   ParamMemo   : String;
   ParamAvisos : String;

Begin
   EnAUTOEXEC := FALSE;

   ParamMemo   := Copy (NArUsuario, 1, Pos ('.', NArUsuario) - 1) + '.dia';
   ParamAvisos := Copy (NArUsuario, 1, Pos ('.', NArUsuario) - 1) + '.ada';

   GetDir (0, DirActual);

   Assign (Archivo, 'C:\AUTOEXEC.BAT');
   Reset  (Archivo);

   IF IOResult <> 0 Then Exit;

   While not eof (Archivo) do
      Begin
         ReadLn (Archivo, Cadena);

         IF Pos (DirActual + '\AVISOS.EXE ' + ParamMemo + ' ' + ParamAvisos, Cadena) <> 0 Then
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
{│▒▒▒▌                        .DesInstalarAvisos.                     ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure DesInstalarAvisos;
Var
   ArOrigen    : Text;
   ArDestino   : Text;
   Cadena      : String;
   DirActual   : String;
   ParamMemo   : String;
   ParamAvisos : String;

Begin
   ParamMemo   := Copy (NArUsuario, 1, Pos ('.', NArUsuario) - 1) + '.dia';
   ParamAvisos := Copy (NArUsuario, 1, Pos ('.', NArUsuario) - 1) + '.ada';

   GetDir (0, DirActual);

   Assign (ArOrigen, 'C:\AUTOEXEC.BAT');
   Reset  (ArOrigen);

   Assign  (ArDestino, 'C:\AUTOEXEC.tmp');
   ReWrite (ArDestino);

   IF IOResult <> 0 Then Exit;

   While not eof (ArOrigen) do
      Begin
         ReadLn (ArOrigen, Cadena);

         IF Pos (DirActual + '\AVISOS.EXE ' + ParamMemo + ' ' + ParamAvisos, Cadena) = 0 Then
           WriteLn (ArDestino, Cadena);
      End;

   Close (ArOrigen);
   Close (ArDestino);

   SetFAttr (ArOrigen, 0);
   Erase (ArOrigen);

   Rename (ArDestino, 'C:\AUTOEXEC.BAT');

   IF IOResult = 0 Then Beep (3);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .InstalarAvisos.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure InstalarAvisos;
Var
   Archivo     : Text;
   DirActual   : String;
   ParamMemo   : String;
   ParamAvisos : String;

Begin
   ReDrawMenu := FALSE;

   IF EnAUTOEXEC Then
      Begin
         T^[1] := 'El programa ya ha sido instalado, para ver los avisos';
         T^[2] := 'al encender/reiniciar la computadora.';
         T^[3] := ' ';
         T^[4] := 'Está seguro que quiere desinstalarlo ahora ? ';

         C^[1] := ' #No ';
         C^[2] := ' #Si ';

         Mensaje (13, '', Pregunta);

         IF M^.Dev = 2 Then DesInstalarAvisos;
         Exit;
      End;

   Assign (Archivo, 'C:\AUTOEXEC.BAT');
   Append  (Archivo);

   IF IOResult <> 0 Then
      Begin
         Mensaje (0, ' Error en el proceso de instalación ', Normal);
         Exit;
      End;

   ParamMemo   := NArMemo;
   ParamAvisos := NArAvisos;

   IF ParamMemo   = '' Then ParamMemo   := Copy (NArUsuario, 1, Pos ('.', NArUsuario) - 1) + '.dia';
   IF ParamAvisos = '' Then ParamAvisos := Copy (NArUsuario, 1, Pos ('.', NArUsuario) - 1) + '.ada';

   GetDir (0, DirActual);
   WriteLn (Archivo, DirActual + '\AVISOS.EXE ' + ParamMemo + ' ' + ParamAvisos);
   Close (Archivo);

   Mensaje (0, ' Instalación exitosa! ', Normal);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .PrepararDatosMemo.                      ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PrepararDatosMemo (Var T : Integer; Var DatosMemo : T_p_DatosMA);
Var
   Archivo  : File of T_Memo;
   Registro : T_Memo;

Begin
   T := 0;

   New (DatosMemo);
   FillChar (DatosMemo^, SizeOf (DatosMemo^), 32);

   IF NArMemo = '' Then Exit;

   Assign (Archivo, NArMemo);
   Reset  (Archivo);

   IF IOResult <> 0 Then Exit;

   While (not Eof (Archivo)) and (T < 255) do
      Begin
         Inc (T);
         Read (Archivo, Registro);

         DatosMemo^[T][0] := Chr (54);

         Insert (Registro.Tarea, DatosMemo^ [T], 2);
         Insert (Registro.Fecha, DatosMemo^ [T], 33);
         Insert (Registro.Hora,  DatosMemo^ [T], 49);
      End;

   Close (Archivo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .GrabarMemo.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure GrabarMemo (Registro : T_Memo; DatosMemo : T_p_DatosMA; Var T : Integer);
Var
   Buffer    : ^T_250_Memo;
   Archivo   : File;
   RegLeido  : T_Memo;
   ValRegL   : Integer;
   ValRegE   : Integer;
   Contador  : Byte;
   ContMover : Byte;
   Hecho     : Boolean;

Begin
   IF T = MaxMA Then
      Begin
         Mensaje (0, 'No hay mas espacio en el memorandum', Normal);
         Exit;
      End;

   Dispose (DatosMemo);
   New (Buffer);

   IF T <> 0 Then                { Para que no abra el archivo al pedo }
      Begin
         Assign (Archivo, NArMemo);
		   Reset (Archivo, 1);
         BlockRead (Archivo, Buffer^, SizeOf (Buffer^), NLE);
         Close (Archivo);
      End
   else
      Begin
         NArMemo := Copy (NArUsuario, 1, Pos ('.', NArUsuario) - 1) + '.dia';
         Assign (Archivo, NArMemo);
      End;

   Hecho := FALSE;
   ValRegE := DiaMesVal (Registro.Fecha);

   For Contador := 1 to T do
      Begin
         ValRegL := DiaMesVal (Buffer^[Contador].Fecha);

         IF (ValRegE < ValRegL) and (not Hecho) Then
            Begin
               For ContMover := T downTO Contador do
                  Buffer^[ContMover + 1] := Buffer^[ContMover];

               Buffer^[Contador] := Registro;
               Hecho := TRUE;
            End;
      End;

   Inc (T);

   IF not Hecho Then Buffer^[T] := Registro;

   ReWrite (Archivo, 1);
   BlockWrite (Archivo, Buffer^, SizeOf (T_Memo) * T, NLE);
   Close (Archivo);

   Dispose (Buffer);

   PrepararDatosMemo (T, DatosMemo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .PonerDiaSemana.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PonerDiaSemana (Var Cadena : String);
Var
   Dia, Mes : Word;
   Codigo   : Integer;
   Anio, a  : Word;
   DiaS     : Byte;

Begin
   CheckFecha (Cadena);

   IF Cadena = '' Then Exit;

   Val (LRTrim (Copy (Cadena, 1, 2)), Dia, Codigo);
   Val (LRTrim (Copy (Cadena, 4, 2)), Mes, Codigo);

   IF (Mes = 0) or (Mes > 12) or (Dia = 0) or (Dia > 31) Then
      Begin
         Cadena := '';
         Exit;
      End;

   Cadena := Space (2 - Length (LRTrim (Copy (Cadena, 1, 2)))) + LRTrim (Copy (Cadena, 1, 2)) + '/' +
	          Copy (Cadena, 4, 2);

   GetDate (Anio, a, a, a);

   DiaS := DiaSemana (Dia, Mes, Anio);

   Case DiaS Of
      1: Cadena := 'Domingo   ' + Cadena;
      2: Cadena := 'Lunes     ' + Cadena;
      3: Cadena := 'Martes    ' + Cadena;
      4: Cadena := 'Miércoles ' + Cadena;
      5: Cadena := 'Jueves    ' + Cadena;
      6: Cadena := 'Viernes   ' + Cadena;
      7: Cadena := 'Sábado    ' + Cadena;
   End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .AgregarMemo.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure AgregarMemo (Var A, T, P, U, R, MinR, MaxR : Integer; DatosMemo : T_p_DatosMA);
Var
   Cadena   : String;
   Dev      : Byte;
   Registro : T_Memo;

Begin
   PrintXY (21, 13, 7, 8, '▌                              ▐▌               ▐▌     ▐');

   Color (15, 8);

   FillChar (Registro, SizeOf (Registro), 0);

   Repeat
	   Cadena := '';
	   Dev := Intro (30, 21, 14, '++++++', Cadena);
	   IF (Dev <> 0) or (Cadena = '') Then Break;
      Registro.Tarea := Cadena;

	   Repeat
         IF Cadena = '' Then Beep (6);
		   Cadena := '';
		   Dev := IntroCTipo (21, 56, '##/##', Cadena);
		   IF (Dev <> 0) Then Cadena := '';
			IF (Cadena = '') Then Break;

	      PonerDiaSemana (Cadena);
	      RowCol (21, 46, Cadena); Tab (60);
	      Registro.Fecha := Cadena;
      Until (Cadena <> '');

      IF Cadena = '' Then Break;

	   Cadena := '';
	   Dev := IntroCTipo (21, 63, '##:##', Cadena);
	   IF (Dev <> 0) or (Cadena = '') Then Break;
      Registro.Hora := Cadena;

      GrabarMemo (Registro, DatosMemo, T);
   Until TRUE;

   R := MinR;
   A := Ord (T <> 0);
   P := A;
   U := (MaxR - MinR + 1);
   IF U > T Then U := T;

   IF T <> 0 Then
	   PrintXY (16, 13, 7, 7, Space (56));     { Limpia la el "no hay datos" }

   PrintXY (21, 13, 0, 7, Space (56));     { Limpia los campo de ingresar }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .EliminarMemoArchivo.                     ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure EliminarMemoArchivo (A, T : Integer);
Var
   Buffer   : ^T_250_Memo;
   Archivo  : File;
   Contador : Byte;

Begin
   New (Buffer);

   Assign (Archivo, NArMemo);
   Reset  (Archivo, 1);

   BlockRead (Archivo, Buffer^, SizeOf (Buffer^), NLE);
   Close (Archivo);

   Dec (T);

   For Contador := A to T do
      Buffer^[Contador] := Buffer^[Contador + 1];

   ReWrite (Archivo, 1);
   BlockWrite (Archivo, Buffer^, SizeOf (T_Memo) * T, NLE);
   Close (Archivo);
   Dispose (Buffer);

   IF T = 0 Then Erase (Archivo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .EliminarMemo.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure EliminarMemo (Var A, T, P, U, R, MinR, MaxR : Integer; DatosMemo : T_p_DatosMA);
Var
   Contador : Byte;

Begin
   IF T = 0 Then Exit;

   EliminarMemoArchivo (A, T);

   Dec (T);

   For Contador := A to T do
      DatosMemo^[Contador] := DatosMemo^ [Contador + 1];

  { Actualizar las vars del listado }

   R := MinR;
   A := Ord (T <> 0);
   P := A;
   U := (MaxR - MinR + 1);
   IF U > T Then U := T;

   Beep (3);

   Llenar (MinR, 13, MaxR, 68, ' ', ColorLF (0, 7));

   IF T = 0 Then
      PrintXY (16, 27, 5, 7, 'No hay datos en el memorandum');
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .PrepararTextos.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure PrepararTextos (ConfigE : T_ConfigE; R : T_Registro; Var T : T_TextoE);
Var
   Cadena  : String [40];
   CPostal : String [15];

Begin
   FillChar (T, SizeOf (T), 32);
   T[1][0] := Chr (35);
   T[2][0] := Chr (35);               { Todas '              ' }
   T[3][0] := Chr (35);
   T[4][0] := Chr (35);

   IF ConfigE.Datos = 3 Then         { Es textos entonces }
      Begin
         Insert (ConfigE.Texto [1], T [1], 1);
         Insert (ConfigE.Texto [2], T [2], 1);
         Insert (ConfigE.Texto [3], T [3], 1);
         Insert (ConfigE.Texto [4], T [4], 1);
         Exit;
      End;

	CPostal := R.CPostal;
   IF (R.Nombre = '') and (R.Apellido = '') and (R.Empresa = '') Then
      Begin
         R.Nombre    := 'Nombre y';
         R.Apellido  := 'Apellido';
         R.Direccion := 'Dirección';
         R.Localidad := 'Localidad,';
			CPostal     := 'Código Postal';
      End;

   IF ConfigE.Tipo = 1 Then
      Begin
         Cadena := R.Nombre;
         IF R.Apellido <> '' Then Cadena := Cadena + ' ' + R.Apellido;
		   T[1] := CentrarEnCadena (T[1], Cadena);
		   T[2] := CentrarEnCadena (T[2], R.Direccion);

		   Cadena := R.Localidad;
		   IF CPostal <> '' Then Cadena := Cadena + ' (' + CPostal + ')';

		   T[3] := CentrarEnCadena (T[3], Cadena);
		   T[4] := CentrarEnCadena (T[4], 'ARGENTINA');
     End;

   IF ConfigE.Tipo = 2 Then
	   T[2] := CentrarEnCadena (T[2], R.Nombre + ' ' + R.Apellido);

   IF ConfigE.Tipo = 3 Then
      Begin
         Cadena := R.Nombre;
         IF R.Apellido <> '' Then Cadena := Cadena + ' ' + R.Apellido;

		   T[1] := CentrarEnCadena (T[1], Cadena);
		   T[2] := CentrarEnCadena (T[2], R.Direccion);

		   Cadena := R.Localidad;
		   IF CPostal <> '' Then Cadena := Cadena + ' (' + CPostal + ')';

		   T[3] := CentrarEnCadena (T[3], Cadena);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .MuestraE.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure MuestraE (ConfigE : T_ConfigE; R : T_Registro);
Var
   Textos : T_TextoE;

Begin
   Llenar (14, 37, 17, 71, ' ', ColorLF (0, 7));

   IF ConfigE.Datos = 1 Then PrepararTextos (ConfigE, R, Textos);
   IF ConfigE.Datos = 2 Then PrepararTextos (ConfigE, R, Textos);
	IF ConfigE.Datos = 3 Then Textos := ConfigE.Texto;

   Color (0, 7);
   RowCol (14, 37, ''); Write (Textos [1]);
   RowCol (15, 37, ''); Write (Textos [2]);
   RowCol (16, 37, ''); Write (Textos [3]);
   RowCol (17, 37, ''); Write (Textos [4]);
   Exit;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .ImprimeOpcionesE.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImprimeOpcionesE (SubOpcion : T_SubOpcionE; Opcion : Byte; ConfigE : T_ConfigE);
Var
   Contador : Byte;
   Cadena   : String[20];

Begin
   For Contador := 1 to 5 do
      IF Contador = 5 Then
         Begin
			   IF Contador = Opcion Then Color (15, 1) else Color (7, 8);
   		   RowCol (13 + Contador, 7, OpcionStr [Contador, SubOpcion [Contador]]);
            Tab (32);
         End
      else
		   Begin
			   IF Contador = Opcion Then Color (7, 1) else Color (4, 7);

            Cadena := OpcionStr [Contador, SubOpcion [Contador]];

            IF (Contador = 1) and (ConfigE.Datos = 2) Then
   			   Begin
				      Cadena :=  ' '+ ConfigE.Registro.Nombre;
                  IF Length (Cadena) > 16 Then
                     Cadena := Copy (Cadena, 1, 13) + '...';
               End;

            IF (Contador = 4) and (ConfigE.Datos = 3) Then Cadena := ' ---';

   		   RowCol (12 + Contador, 16, Cadena);
            Tab (32)
         End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .ObtenerTexto.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function ObtenerTexto (Var Texto : T_TextoE) : Boolean;
Var
   Cadena   : String;
   Dev      : Byte;
   NroTexto : Byte;

Begin
   ObtenerTexto := FALSE;

   MensajeAyuda ('Ingrese el texto que desea imprimir.');
   Llenar (14, 37, 17, 71, ' ', ColorLF (15, 8));
   CursorOn;

   NroTexto := 1;

   Repeat
      Cadena := Texto [NroTexto];
      Dev := Intro (35, 13 + NroTexto, 37, '++++++', Cadena);
      Texto [NroTexto] := Cadena;

      Case Dev Of
          0: Inc (NroTexto);
         72: Dec (NroTexto);
		   80: Inc (NroTexto);
         27: Break;
      End;
   Until NroTexto = 5;

   CursorOff;
   IF Texto[1] + Texto[2] + Texto[3] + Texto[4] = '' Then Exit;
   IF (NroTexto = 5) Then ObtenerTexto := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .ConfirmarEtiq.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function ConfirmarEtiq (Registro : T_Registro) : Byte;
Var
   AntMM  : T_MM;
   Opcion : Byte;

Begin
   AntMM := MM^;

   MM^.CItemA.L   := 7;
   MM^.CItemA.F   := 1;
   MM^.CItem.L    := 0;
   MM^.CItem.F    := 7;
   MM^.CLetraA.L  := 15;
   MM^.CLetraA.F  := 1;
   MM^.CLetra.L   := 15;
   MM^.CLetra.F   := 7;
   MM^.Separacion := 1;

   MensajeAyuda ('Pulse S/N /' + Chr (26) +', o <ESC> para cancelar');

   Llenar (13, 36, 18, 72, '█', 7);

   PrintXY (13, 37, 0, 7, Registro.Nombre);
   PrintXY (14, 37, 0, 7, Registro.Apellido);
   PrintXY (15, 37, 0, 7, Registro.Direccion);
   PrintXY (16, 37, 0, 7, Registro.Telefono1);

   PrintXY (17, 35, 0, 7, '───────────────────────────────────────');
   PrintXY (18, 36, 0, 7, 'Esta es la presona buscada?');

   Opcion := MiniMenu (18, 64, ' #Si ', ' #No ', '', '');

	IF Opcion = 1 Then Opcion := 2 else
   IF Opcion = 2 Then Opcion := 1;

   ConfirmarEtiq := Opcion;
   MM^ := AntMM;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .ObtenerPersona.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function ObtenerPersona (Var Registro : T_Registro) : Boolean;
Var
   Cadena    : String;
   Dev       : Byte;
   Busqueda  : Boolean;
   NRegistro : Word;
   Fondo     : ^T_Pantalla;

Begin
   ObtenerPersona := FALSE;

   MensajeAyuda ('Tipee nombre o apellido.');

   Llenar (14, 40, 17, 69, '█', 7);
   PrintXY (14, 40, 0, 7, ' Ingrese nombre o apellido: ');
   PrintXY (16, 46, 8, 7, '▐████████████████▌');
   Cadena := '';
   Dev := Intro (35, 16, 37, '++++++', Cadena);

   IF (Dev <> 0) or (Cadena = '') Then Exit;

   New (Fondo);
   Lee (10, 1, 18, 80, Fondo^);

   NRegistro := 0;
   Busqueda  := TRUE;

   IF TotalRegistros <> 1 Then
      Busqueda := BuscarRegistro (Cadena, NRegistro, Tipo2);

   IF NRegistro <> 0 Then
      Begin
		   LeerRegistro (Registro, NRegistro);
         ObtenerPersona := TRUE;
      End
   else
      IF Busqueda THEN
		  Mensaje (0, 'No se encontró nada con esa descripción', Normal);


   Escribe (10, 1, 18, 80, Fondo^);
   Dispose (Fondo);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .IngresarCantidad.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function IngresarCantidad (Var Cantidad : Integer) : Boolean;
Var
   Cadena : String;
   Dev    : Byte;
   Codigo : Integer;

Begin
   IngresarCantidad := FALSE;
   Llenar (13, 7, 18, 32, ' ', ColorLF (0, 7));
   Cadena := '';

   PrintXY (15, 13, 0, 7, 'Cantidad:');
   PrintXY (15, 27, 8, 7, '▄');
   PrintXY (16, 24, 8, 7, '▀▀▀▀');

   Dev := IntroCTipo (15, 23, '####', Cadena);

   IF (Dev <> 0) or (LRTrim (Cadena) = '0') Then Exit;

   IF Cadena = '    ' Then Cadena := '1';
   Val (LRTrim (Cadena), Cantidad, Codigo);
   IngresarCantidad := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .EspacioImp.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure EspacioImp (Var Impresora : Text; Cantidad : Byte);
Begin
   Write (Impresora, Chr (27) + Chr (102) + Chr (0) + Chr (Cantidad));
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .ImprimirEChicas.                      ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImprimirEChicas (Var Impresora : Text; ConfigE : T_ConfigE);
Var
   Buffer1  : T_TextoE;
   Buffer2  : T_TextoE;
   Buffer3  : T_TextoE;
   Contador : Integer;

Begin
   IF ConfigE.Cantidad = 0 Then ConfigE.Cantidad := TotalRegistros;

   For Contador := 1 to ConfigE.Cantidad do
      Begin
         { Saltar de pagina si hizo las 10 lineas }

         IF Contador = 31 Then WriteLn (Impresora, Chr (12));

         FillChar (Buffer1, SizeOF (Buffer1), 0);
         FillChar (Buffer2, SizeOF (Buffer2), 0);
         FillChar (Buffer3, SizeOF (Buffer2), 0);

         IF ConfigE.Datos = 1 Then
            Begin
               LeerRegistro (ConfigE.Registro, Contador + 1);
               PrepararTextos (ConfigE, ConfigE.Registro, Buffer1);
            End
			else
			   Buffer1 := ConfigE.Texto;

         IF Contador + 1 <= ConfigE.Cantidad Then
            Begin
		         IF ConfigE.Datos = 1 Then
		            Begin
		               LeerRegistro (ConfigE.Registro, Contador + 1);
		               PrepararTextos (ConfigE, ConfigE.Registro, Buffer2);
		            End
					else
					   Buffer2 := ConfigE.Texto;

               Inc (Contador);
            End;

         IF Contador + 1 <= ConfigE.Cantidad Then
            Begin
		         IF ConfigE.Datos = 1 Then
		            Begin
		               LeerRegistro (ConfigE.Registro, Contador + 1);
		               PrepararTextos (ConfigE, ConfigE.Registro, Buffer3);
		            End
					else
					   Buffer3 := ConfigE.Texto;

               Inc (Contador);
            End;

         WriteLn (Impresora);

         WriteLn (Impresora, '      ' + Buffer1 [1] + '             ' + Buffer2 [1] + '             ' + Buffer3 [1]);
         WriteLn (Impresora, '      ' + Buffer1 [2] + '             ' + Buffer2 [2] + '             ' + Buffer3 [2]);
         WriteLn (Impresora, '      ' + Buffer1 [3] + '             ' + Buffer2 [3] + '             ' + Buffer3 [3]);
         WriteLn (Impresora, '      ' + Buffer1 [4] + '             ' + Buffer2 [4] + '             ' + Buffer3 [4]);

         WriteLn (Impresora);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .ImprimirEGrandes.                     ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImprimirEGrandes (Var Impresora : Text; ConfigE : T_ConfigE);
Var
   Buffer1  : T_TextoE;
   Buffer2  : T_TextoE;
   Contador : Integer;

Begin
   IF ConfigE.Cantidad = 0 Then ConfigE.Cantidad := TotalRegistros;

   For Contador := 1 to ConfigE.Cantidad do
      Begin
         FillChar (Buffer1, SizeOF (Buffer1), 0);
         FillChar (Buffer2, SizeOF (Buffer2), 0);

         IF ConfigE.Datos = 1 Then
            Begin
               LeerRegistro (ConfigE.Registro, Contador + 1);
               PrepararTextos (ConfigE, ConfigE.Registro, Buffer1);
            End
			else
			   Buffer1 := ConfigE.Texto;

         IF Contador + 1 <= ConfigE.Cantidad Then
            Begin
		         IF ConfigE.Datos = 1 Then
		            Begin
		               LeerRegistro (ConfigE.Registro, Contador + 1);
		               PrepararTextos (ConfigE, ConfigE.Registro, Buffer2);
		            End
					else
					   Buffer2 := ConfigE.Texto;

               Inc (Contador);
            End;

         WriteLn (Impresora);

         WriteLn (Impresora, Buffer1 [1] + '  ' + Buffer2 [1]);
         WriteLn (Impresora, Buffer1 [2] + '  ' + Buffer2 [2]);
         WriteLn (Impresora, Buffer1 [3] + '  ' + Buffer2 [3]);
         WriteLn (Impresora, Buffer1 [4] + '  ' + Buffer2 [4]);

         WriteLn (Impresora); WriteLn (Impresora); WriteLn (Impresora); WriteLn (Impresora);
      End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .ImprimirEtiquetas.                    ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImprimirEtiquetas (ConfigE : T_ConfigE);
Var
   Impresora : Text;

Begin
   Assign  (Impresora, 'PRN');
   ReWrite (Impresora);
   Write (Impresora, Chr (27) + Chr (64));

   IF ConfigE.Tamanio = Grande Then
      LetraImpresora (Impresora, ConfigE.Calidad)
   else
      Begin
         Write (Impresora, Chr (27) + Chr (120) + Chr (0));   { Draft }
		   WriteLn (Impresora, Chr (15));                       { Condensed }
      End;

   IF IOResult = 160 Then
	   Begin
		   Mensaje (0, 'La impresora no está lista', Normal);
         Exit;
      End;

   Llenar (13, 7, 18, 32, ' ', ColorLF (0, 7));
   PrintXY (15, 13, 4, 7, 'Imprimiendo...');


   Case ConfigE.Tamanio Of
      Chica: ImprimirEChicas  (Impresora, ConfigE);
     Grande: ImprimirEGrandes (Impresora, ConfigE);
   End;

   Close (Impresora);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .ConfigurarEtiquetas.                    ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function ConfigurarEtiquetas (Var ConfigE : T_ConfigE) : Boolean;
Var
   Opcion    : Byte;
   SubOpcion : T_SubOpcionE;
   Cambio    : Boolean;

Begin
   ConfigurarEtiquetas := FALSE;

   FillChar (ConfigE, SizeOf (ConfigE), 0);

   Opcion := 5;
   SubOpcion [1] := 1;
   SubOpcion [2] := Config.TEti;
   SubOpcion [3] := Config.Calidad;
   SubOpcion [4] := 1;
   SubOpcion [5] := 1;

   Repeat
      ConfigE.Datos   := SubOpcion [1];
      ConfigE.Tamanio := SubOpcion [2];
      ConfigE.Calidad := SubOpcion [3];
      ConfigE.Tipo    := SubOpcion [4];

      MensajeAyuda ('Usar cursores para configurar a gusto.');

      IF Cambio Then MuestraE (ConfigE, ConfigE.Registro);

      ImprimeOpcionesE (SubOpcion, Opcion, ConfigE);

      Especial := LeeTecla (Tec);
      Cambio := FALSE;

      IF Especial Then
         Case Tec Of
            #80: Inc (Opcion);
            #72: Dec (Opcion);
         End
      else
		   Case Tec Of
			   #13, #32: Begin
                         IF (Tec = #13) and (Opcion = 5) Then Break;

				             IF SubOpcion [Opcion] < 3 Then Inc (SubOpcion [Opcion]) else SubOpcion [Opcion] := 1;

                         IF (Opcion = 4) and (SubOpcion [1] = 3) Then SubOpcion [4] := 1;
                         IF (Opcion = 4) or (Opcion = 1) Then Cambio := TRUE;

                         IF SubOpcion [1] = 3 Then ConfigE.Datos := 3;
                         ImprimeOpcionesE (SubOpcion, Opcion, ConfigE);

                         IF (Opcion = 1) Then
								    Begin
									    IF (SubOpcion [1] = 1) Then
										    FillChar (ConfigE.Registro, SizeOf (ConfigE.Registro), 0);

                               IF (SubOpcion [1] = 2) Then
									       Begin
											    IF not ObtenerPersona (ConfigE.Registro) Then
											       Begin
													    SubOpcion [1] := 3;
                                           ConfigE.Datos := SubOpcion [1];
                                           ImprimeOpcionesE (SubOpcion, Opcion, ConfigE);
                                        End
                                     else
  												    Opcion := 5;
                                  End;

                               IF (SubOpcion [1] = 3) Then
   							          Begin
											    IF not ObtenerTexto (ConfigE.Texto) Then
											       Begin
      											    FillChar (ConfigE.Registro, SizeOf (ConfigE.Registro), 0);
													    SubOpcion [1] := 1
                                        End
                                     else
                                        Begin
                                           FillChar (ConfigE.Registro, SizeOf (ConfigE.Registro), 0);
													    Opcion := 5;
                                        End;
                                  End;
                            End;
                      End;
            #27: Exit;
         End;

      IF Opcion > 5 Then Opcion := 1;
      IF Opcion < 1 Then Opcion := 5;
      IF OpcionStr [Opcion, SubOpcion [Opcion]] = '' Then SubOpcion [Opcion] := 1;
   Until FALSE;

  { Si no es toda la lista }

   IF (ConfigE.Datos > 1) Then
	   Begin
		   IF not IngresarCantidad (ConfigE.Cantidad) Then Exit;

         IF ConfigE.Datos > 1 Then
			   PrepararTextos (ConfigE, ConfigE.Registro, ConfigE.Texto);
      End;

   ConfigurarEtiquetas := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .TerminarAD.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TerminarAD;
Begin
   Cls;
   CursorOn;
   BrilloOff;
   Halt (0);
End;

Begin

End.