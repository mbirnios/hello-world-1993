{$I-}
{$M 60000,0,600000}

{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░ Programa    : Super Reset                                         ░▓▓▓}
{▓▓▓░ Autor       : Mariano Nicolas Birnios y Baltazar Benito Birnios   ░▓▓▓}
{▓▓▓░ Descripcion : Manejo de multiples configuraciones.                ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}

PROGRAM SR;

USES Dos, Crt, Procedim;

{$L C:\MNB\BACKUPS\SR\OBJS\IMAGEN.OBJ}
{$L C:\MNB\BACKUPS\SR\OBJS\BOTON0.OBJ}
{$L C:\MNB\BACKUPS\SR\OBJS\BOTON1.OBJ}
{$L C:\MNB\BACKUPS\SR\OBJS\BOTON2.OBJ}
{$L C:\MNB\BACKUPS\SR\OBJS\BOTON3.OBJ}
{$L C:\MNB\BACKUPS\SR\OBJS\BOTON4.OBJ}
{$L C:\MNB\BACKUPS\SR\OBJS\BOTON5.OBJ}
{$L C:\MNB\BACKUPS\SR\OBJS\PAYUDA.OBJ}
{$L C:\MNB\BACKUPS\SR\OBJS\PCREAR.OBJ}
{$L C:\MNB\BACKUPS\SR\OBJS\CREARB0.OBJ}
{$L C:\MNB\BACKUPS\SR\OBJS\CREARB1.OBJ}
{$L C:\MNB\BACKUPS\SR\OBJS\CREARB2.OBJ}
{$L C:\MNB\BACKUPS\SR\OBJS\CREARB3.OBJ}

Procedure Imagen; External;
Procedure Boton0; External;
Procedure Boton1; External;
Procedure Boton2; External;
Procedure Boton3; External;
Procedure Boton4; External;
Procedure Boton5; External;
Procedure PAyuda; External;
Procedure PCrear; External;
Procedure CrearB0; External;
Procedure CrearB1; External;
Procedure CrearB2; External;
Procedure CrearB3; External;

Const Separador    = '≡-≡-≡-≡-≡-≡-≡-≡-≡-≡-≡-≡-≡-≡-≡-≡-≡-≡-≡-≡-≡-≡-≡-≡-≡';
Const ItemActualL  = 15;
Const ItemActualF  = 8;
Const ItemL        = 0;
Const ItemF        = 7;
Const MaximoNombre = 19;
Const ComLinea     = 2;
Const ComColumna   = 7;
Const FinColumna   = 26;
Const Maximo       = 14;

Const C = 1;
Const A = 2;

Type T_Archivo = PathStr;

Type T_DOpciones = Record
   Confirmacion : Boolean;
   Directorio   : String;
End;

Type T_Items = Record
   Nombre  : String [MaximoNombre];
   Archivo : T_Archivo;
End;

Type T_Vector    = Array [1..100] of String;
Type T_Seleccion = Array [1..100] of Boolean;

VAR
   Items         : Array [1..15] Of T_Items;
   ItemActual    : Byte;
   Total         : Byte;
   DOpciones     : T_DOpciones;
   SecuenciaBoot : Procedure;
   RutaSR        : String;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .VerRutaSR.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function VerRutaSR : String;
Var
   Path         : String;
   DatosArchivo : SearchRec;
   Directorio   : String;

Begin
   GetDir (0, Directorio);
   FindFirst (Directorio + '\sr.exe', AnyFile, DatosArchivo);
   VerRutaSR := Directorio + '\';

   IF DosError = 0 then Exit;

   VerRutaSR := '';
   Path      := GetEnv ('PATH');

   While Pos (';', Path) <> 0 do
      Begin
         Directorio := Copy (Path, 1, Pos (';', Path) - 1);
         Path := Copy (Path, Pos (';', Path) + 1, 255);

         FindFirst (Directorio + '\sr.exe', AnyFile, DatosArchivo);

         IF (DosError = 0) and (DatosArchivo.Size = 80048) Then
            Begin
               VerRutaSR := Directorio + '\';
               Exit;
            End;
      End;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .ImprimeItems.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure ImprimeItems;
Var
   Contador : Byte;

Begin
   For Contador := 1 to Maximo DO
      Begin
      IF Contador = ItemActual Then
		   Color (ItemActualL, ItemActualF)
      else
	      Color (ItemL, ItemF);

      RowCol (ComLinea + Contador, ComColumna, ' ' + Items [Contador].Nombre);
      Tab (FinColumna);
  	End;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                      .DibujarPantalla.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure DibujarPantalla;
Begin
   Cls;
   CursorOff;
   BrilloOn;

   Move (Pointer (@Imagen)^, Ptr (VSeg, 0)^, 4000);

   Color (0, 15);
   RowCol (1, 7, ' Configuraciones ');
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .InsertarArchivo.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure InsertarArchivo;
Var
   Archivo  : File;
   Contador : Byte;

Begin
   For Contador := Total - 1 DownTo ItemActual DO
      Begin
         Assign (Archivo, Items [Contador + 0].Archivo);
         Rename (Archivo, Items [Contador + 1].Archivo);
      End;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .BorrarArchivo.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure BorrarArchivo;
Var
   Archivo1 : File;
   Archivo2 : File;
   Contador : Byte;

Begin
   Assign   (Archivo2, Items [ItemActual].Archivo);
   SetFAttr (Archivo2, 0);
   Erase    (Archivo2);

   For Contador := ItemActual TO Total - 1 DO
      Begin
         Assign (Archivo1, Items [Contador + 1].Archivo);
         Assign (Archivo2, Items [Contador + 0].Archivo);
         Rename (Archivo1, Items [Contador + 0].Archivo);
      End;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .TomarDatos.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure TomarDatos;
Var
   Archivo : Text;
   NItem   : Byte;
   Datos   : SearchRec;

Begin
   For NItem := 1 TO Maximo DO
      Items [NItem].Archivo := DOpciones.Directorio + 'config' + NumAStr (NItem, 2) + '.sr';

   NItem := 0;
   Total := 0;

   Repeat
	   Inc (NItem);

       Assign (Archivo, Items [NItem].Archivo);
       Reset  (Archivo);

       IF IOResult = 0 Then
          Begin
	   	    ReadLn (Archivo, Items [NItem].Nombre);
             Total := NItem;
          End
       else
          Exit;

   Until NItem = Maximo;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Bootear.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Bootear;
Begin
    MemW [$0040:$0072] := $1234;

    @SecuenciaBoot := Ptr ($FFFF, $0000);
    SecuenciaBoot;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .QuiereSN.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function QuiereSN : Boolean;
Const
   Opciones : Array [1..2] Of String [8] = ('[  SI  ]', '[  NO  ]');
Var
   Pantalla : T_Pantalla;
   Opcion   : Byte;
   Contador : Byte;

Begin
   Lee (1, 1, 25, 80, Pantalla);

   Mensaje (1, FALSE);
   Color (15, 8); RowCol (8, 53, ' Mensaje ');

   Opcion := 1;

   Repeat
      For Contador := 1 to 2 do
         Begin
			   IF Opcion = Contador Then Color (10, 2) else Color (0, 7);
            RowCol (12, 48 + ((Contador - 1) * 13), Opciones [Contador]);
         End;

      Especial := LeeTecla (Tec);

      IF Especial Then
         Case Tec Of
            #77: Inc (Opcion);
            #75: Dec (Opcion);
         End
      else
         Case Tec Of
            #13    : Tec := #13;
            'S','s': Tec := #0;
            'N','n': Tec := #0;
            #27    : Tec := #0;
         End;

      IF Opcion < 1 Then Opcion := 1;
      IF Opcion > 2 Then Opcion := 2;
   Until (Tec = #0) or (Tec = #13);

   QuiereSN := ((Opcion = 1) and (Tec = #13)) or (UpCase (Tec) = 'S');

   Escribe (1, 1, 25, 80, Pantalla);
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .EjecutarConfig.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure EjecutarConfig (NroConfig : Byte; Confirmar : Boolean);
Var
   Autoexec  : Text;
   Config    : Text;
   ArchivoSR : Text;
   Linea     : String;
   Actual    : Byte;
   NoBootear : Boolean;

Begin
   NoBootear := FALSE;

   IF NroConfig >= 100 Then
      Begin
         NoBootear := TRUE;
         NroConfig := NroConfig - 100;
      End;

   IF (Total = 0) or (ItemActual > Total) Then Exit;

   Assign (Autoexec,  'C:\AUTOEXEC.BAT');
   Assign (Config,    'C:\CONFIG.SYS');
   Assign (ArchivoSR, Items [NroConfig].Archivo);

   Erase (Autoexec);
   Erase (Config);
   IF IOResult = 0 Then;

   ReWrite (Autoexec);
   ReWrite (Config);
   Reset   (ArchivoSR);

   ReadLn (ArchivoSR, Linea);       { Saltearse la cabecera y el separador }
   ReadLn (ArchivoSR, Linea);

   Actual := C;

   While not eof (ArchivoSR) do
      Begin
         ReadLn (ArchivoSR, Linea);

         IF Linea = Separador Then         { Si hay un separador, saltearlo }
            Begin                          { ademas de actualizar la var    }
               Actual := A;                { actual para que copie en AutoE }
               ReadLn (ArchivoSR, Linea);  { y volver a leer la linea }
            End;

         IF Actual = C Then                { En que archivo escribir ? }
			   WriteLn (Config, Linea)
			else
			   WriteLn (Autoexec, Linea);
      End;

   Close (Autoexec);
   Close (Config);
   Close (ArchivoSR);

   IF NoBootear Then
      Begin
         WriteLn ('Configuración cambiada satisfactoriamente.');
         WriteLn;
         WriteLn ('Gracias por usar Super ∙ Reset v1.0');
         WriteLn ('Baltazar y Mariano Birnios');
         Halt;
      End;

   IF Confirmar Then                     { Hay que hacer confirmacion ? }
      Begin
		   IF QuiereSN Then Bootear;
      End
   else
      Bootear;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Ayuda.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Ayuda;
Var
   Pantalla : T_Pantalla;
Begin
   Proc1 := NoHaceNada;
   Lee (1, 1, 25, 80, Pantalla);

   Move (Pointer (@Boton1)^, Ptr (VSeg, 3520)^, 622);
   Delay (300);
   Move (Pointer (@Boton0)^, Ptr (VSeg, 3520)^, 622);

   Move (Pointer (@PAyuda)^, Ptr (VSeg, 0)^, 4000);
	Pause;

   Escribe (1, 1, 25, 80, Pantalla);
   Proc1 := MostrarHora;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Agregar.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Agregar;
Var
   Nombre   : String;
   Linea    : String;
   Dev      : Byte;
   Contador : Byte;
   Archivo  : Text;
   Autoexec : Text;
   Config   : Text;

Begin
   IF Total = Maximo Then Exit;

   Move (Pointer (@Boton2)^, Ptr (VSeg, 3520)^, 622);

   For Contador := Total DownTo ItemActual DO
      Items [Contador + 1].Nombre := Items [Contador].Nombre;

   Inc (Total);

   ImprimeItems;

   Nombre := '';
   Color (15, 8);
   Dev := Intro (MaximoNombre, ComLinea + ItemActual, ComColumna + 1, Nombre);

   IF (Dev <> 0) or (Nombre = '') Then
      Begin
         For Contador := ItemActual To Total DO
            Items [Contador].Nombre := Items [Contador + 1].Nombre;

         Items [Total].Nombre := '';
         Dec (Total);
      End
   else
      Begin
         InsertarArchivo;
         Items [ItemActual].Nombre  := Nombre;

         Assign (Archivo, Items [ItemActual].Archivo);
         Assign (Autoexec, 'C:\AUTOEXEC.BAT');
         Assign (Config,   'C:\CONFIG.SYS');

         Reset   (Autoexec);
         Reset   (Config);

         IF IOResult <> 0 Then
            Begin
               Mensaje (1, TRUE);
               Exit;
            End;

         ReWrite (Archivo);
         WriteLn (Archivo, Nombre);
         WriteLn (Archivo, Separador);

         While not Eof (Config) do
         	begin
            	ReadLn  (Config, Linea);
               WriteLn (Archivo, Linea);
            end;

         WriteLn (Archivo, Separador);

         While not Eof (Autoexec) do
         	begin
            	ReadLn  (Autoexec, Linea);
               WriteLn (Archivo, Linea);
            end;

			Close (Archivo);
         Close (Autoexec);
         Close (Config);
      End;

   Move (Pointer (@Boton0)^, Ptr (VSeg, 3520)^, 622);
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .Seleccionar.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Seleccionar (Var Seleccion : T_Seleccion; Vector : T_Vector; TotalLineas : Byte) : Boolean;
Const
   MinR   = 4;
   MaxR   = 21;
   Maximo = MaxR - MinR + 1;

Var
   Actual   : Byte;
   Pri      : Byte;
   Ult      : Byte;
   Ren      : Byte;
   Contador : Byte;
   R        : Byte;

Begin
   Seleccionar := TRUE;
   Ren    := MinR;
   Actual := 1;
   Pri    := 1;
   Ult    := TotalLineas;
   IF TotalLineas > Maximo Then Ult := Maximo;

   Repeat
      R := 0;

		For Contador := Pri to Ult do
         Begin
            Color (7, 0);

	   	   RowCol (MinR + R, 5, Copy (Vector [Contador], 1, 74)); Tab (79);

            IF Contador = Actual Then
				   Begin
					   IF Seleccion [Contador] Then
					      Color (15, 4)
   					else
	   				   Color (7, 4);
               End
				else
				   Begin
					   IF Seleccion [Contador] Then
					      Color (15, 3)
   					else
	   				   Color (7, 3);
               End;

            GotoXY (2, MinR + R);
            IF Seleccion [Contador] Then Write ('+') else Write ('-');

            Inc (R);
         End;

      Especial := LeeTecla (Tec);

      IF Especial Then
         Case Tec Of
            #80: TecAbajo  (Actual, TotalLineas, Ren, Pri, Ult, MinR, MaxR);
            #72: TecArriba (Actual, TotalLineas, Ren, Pri, Ult, MinR, MaxR);
            #73: TecPgUp   (Actual, TotalLineas, Ren, Pri, Ult, MinR, MaxR);
            #81: TecPgDn   (Actual, TotalLineas, Ren, Pri, Ult, MinR, MaxR);
            #71: TecHome   (Actual, TotalLineas, Ren, Pri, Ult, MinR, MaxR);
            #79: TecEnd    (Actual, TotalLineas, Ren, Pri, Ult, MinR, MaxR);
         End
      else
         Case Tec Of
            #32: Begin
                    Move (Pointer (@CrearB1)^, Ptr (VSeg, 3520)^, 622);
                    Delay (200);
                    Move (Pointer (@CrearB0)^, Ptr (VSeg, 3520)^, 622);

				        IF Seleccion [Actual] Then
						     Seleccion [Actual] := FALSE
						  else
						     Seleccion [Actual] := TRUE;
                    IF Actual <> TotalLineas Then TecAbajo  (Actual, TotalLineas, Ren, Pri, Ult, MinR, MaxR);
                 End;

            #27: Begin
                    Move (Pointer (@CrearB3)^, Ptr (VSeg, 3520)^, 622);
                    Delay (200);
                    Move (Pointer (@CrearB0)^, Ptr (VSeg, 3520)^, 622);
				        Seleccionar := FALSE;
            		  Exit;
                 End;

            #13: Begin;
				        Seleccionar := TRUE;
                    Move (Pointer (@CrearB2)^, Ptr (VSeg, 3520)^, 622);
                    Delay (200);
                    Move (Pointer (@CrearB0)^, Ptr (VSeg, 3520)^, 622);
					     Exit;
   				  End;
         End;

   Until FALSE;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                     .CargarDatosArchivo.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure CargarDatosArchivo (Nombre : PathStr; Var Vector : T_Vector; Var Total : Byte);
Var
   Archivo     : Text;
   LineaActual : Byte;

Begin
   Total       := 0;
   LineaActual := 0;

   Assign (Archivo, Nombre);
   Reset  (Archivo);

   IF IOResult <> 0 Then
      Begin
         Mensaje (1, TRUE);
         Exit;
      End;

   While not eof (Archivo) do
      Begin
         Inc (LineaActual);
         ReadLn (Archivo, Vector [LineaActual]);
         IF Vector [LineaActual] = '' Then Dec (LineaActual);
      End;

   Total := LineaActual;
   Close (Archivo);
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                     .GrabarDatosArchivo.                       ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure GrabarDatosArchivo (Nombre : String; SeleccionC, SeleccionA : T_Seleccion;
                             DatosC, DatosA : T_Vector; TotalC, TotalA : Byte);
Var
   Archivo  : Text;
   Contador : Byte;

Begin
   Assign  (Archivo, Items [ItemActual].Archivo);
   ReWrite (Archivo);

   IF IOResult <> 0 Then
      Begin
         Mensaje (1, TRUE);
         Exit;
      End;

   WriteLn (Archivo, Nombre);
   WriteLn (Archivo, Separador);

   For Contador := 1 to TotalC do
      IF SeleccionC [Contador] Then
		   WriteLn (Archivo, DatosC [Contador]);

   WriteLn (Archivo, Separador);

   For Contador := 1 to TotalC do
      IF SeleccionA [Contador] Then
         WriteLn (Archivo, DatosA [Contador]);

   Close (Archivo);
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Crear.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Crear;
Var
   DatosC     : ^T_Vector;
   DatosA     : ^T_Vector;
   SeleccionC : ^T_Seleccion;
   SeleccionA : ^T_Seleccion;
   TotalC     : Byte;
   TotalA     : Byte;
   Dev        : Byte;
   Nombre     : String;
   Contador   : Byte;

Label
   Salida;

Begin
   New (DatosC);
   New (DatosA);
   New (SeleccionC);
   New (SeleccionA);

   FillChar (DatosA^, SizeOf (T_Vector), 0);
   FillChar (DatosC^, SizeOf (T_Vector), 0);
   FillChar (SeleccionC^, SizeOf (T_Seleccion), 1);
   FillChar (SeleccionA^, SizeOf (T_Seleccion), 1);

   Move (Pointer (@Boton3)^, Ptr (VSeg, 3520)^, 622);
   Delay (300);
   Move (Pointer (@Boton0)^, Ptr (VSeg, 3520)^, 622);

   PantallaAbajo;
   Proc1 := NoHaceNada;
   Move (Pointer (@PCrear)^, Ptr (VSeg, 0)^, 4000);

   Color (1, 3); RowCol (2, 56, 'Editando: C:\CONFIG.SYS');
   CargarDatosArchivo ('C:\CONFIG.SYS', DatosC^, TotalC);
   IF not Seleccionar (SeleccionC^, DatosC^, TotalC) then Goto Salida;

   Color (1, 3); RowCol (2, 54, 'Editando: C:\AUTOEXEC.BAT');
   CargarDatosArchivo ('C:\AUTOEXEC.BAT', DatosA^, TotalA);
   IF not Seleccionar (SeleccionA^, DatosA^, TotalA) then Goto Salida;

   Nombre := '';
   Mensaje (3, FALSE);
   Color (15, 8); RowCol (4, 64,  ' Nombre ? ');
   Dev := Intro (MaximoNombre, 6, 59, Nombre);

   IF (Dev <> 0) or (Nombre = '') then Goto Salida;

   For Contador := Total DownTo ItemActual DO
      Items [Contador + 1].Nombre := Items [Contador].Nombre;

   Inc (Total);

   InsertarArchivo;
   Items [ItemActual].Nombre  := Nombre;

   GrabarDatosArchivo
	(Nombre, SeleccionC^, SeleccionA^, DatosC^, DatosA^, TotalC, TotalA);

Salida:
   Color (7, 0);
   PantallaArriba;
   Proc1 := MostrarHora;

   Dispose (DatosC);
   Dispose (DatosA);
   Dispose (SeleccionC);
   Dispose (SeleccionA);
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Borrar.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Borrar;
Var
   Contador : Byte;

Begin
   IF Total = 0 Then Exit;
   Move (Pointer (@Boton4)^, Ptr (VSeg, 3520)^, 622);
	Delay(300);

   BorrarArchivo;

   For Contador := ItemActual To Total DO
      Items [Contador].Nombre := Items [Contador + 1].Nombre;

   Items [Total].Nombre := '';

	Dec (Total);
   IF ItemActual > Total Then ItemActual := Total;

   Move (Pointer (@Boton0)^, Ptr (VSeg, 3520)^, 622);
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Opciones.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Opciones;
Const
   Texto : Array [1..2] of String = (' Confirmaciones al bootear ', ' Directorio de trabajo     ');
Var
   Dev        : Byte;
	Lugar      : Byte;
   Contador   : Byte;
	Pantalla   : T_Pantalla;
   Archivo    : File;
	ArchivoCfg : File of T_DOpciones;
   DAnterior  : String;

Begin
   DAnterior := DOpciones.Directorio;
   IF DOpciones.Directorio = RutaSR Then DOpciones.Directorio := '';

   Lee (1, 1, 25, 80, Pantalla);
   Move (Pointer (@Boton5)^, Ptr (VSeg, 3520)^, 622);

	Mensaje (4, FALSE);

   Assign  (ArchivoCfg, RutaSR + 'SR.CFG');
   Rewrite (ArchivoCfg);

   Lugar := 1;

 	Repeat
		For Contador := 1 to 2 do
         Begin
            IF Contador = Lugar Then Color (1, 7) else Color (1, 3);
            RowCol (10 + Contador, 39, Texto [Contador]);
         End;

     	Color (1, 3);
		IF DOpciones.Confirmacion Then
         RowCol (11, 70, 'SI')
      else
         RowCol (11, 70, 'NO');

		IF (DOpciones.Directorio = '') Then
         RowCol (12, 68, 'Defecto')
      else
         RowCol (12, 68, 'C:\....');

		Especial := LeeTecla (Tec);

      IF Especial Then
      	Case Tec Of
         	#72: Lugar := 1;
         	#80: Lugar := 2;
         End
      else
         Case Tec of
         	#27: 	Begin
                     Write (ArchivoCfg, DOpciones);
                     Close (ArchivoCfg);

                     IF DOpciones.Directorio = '' Then DOpciones.Directorio := RutaSR;

                     IF DAnterior <> DOpciones.Directorio Then
                        Begin
                           For Contador := 1 TO Maximo DO
                              Items [Contador].Archivo := DOpciones.Directorio + 'config' + NumAStr (Contador, 2) + '.sr';

                           For Contador := 1 to Total DO
                              Begin
                                 Assign (Archivo, DAnterior + 'config' + NumAStr (Contador, 2) + '.sr');
                                 Rename (Archivo, Items [Contador].Archivo);
                              End;
                        End;

						   Escribe (1, 1, 25, 80, Pantalla);
						  	Exit;
                 	End;
            #13: 	Begin
            			IF Lugar = 1 Then
                     	Invertir (DOpciones.Confirmacion)
                     else
                        Begin
                           IF DOpciones.Directorio <> '' Then
									   DOpciones.Directorio := ''
                           else
                              Begin
										   RowCol (12, 68, '      ');
                                 RowCol (14, 38, ' C:\'); Tab (76);

                        			Dev := Intro (34, 14, 42, DOpciones.Directorio);
                                 DOpciones.Directorio := 'C:\' + DOpciones.Directorio;
                                 Color (7, 0); GotoXY (38,14); ClrEOL;

                                 IF Rigth (DOpciones.Directorio, 1) = '\' Then
                                    BackSpace (DOpciones.Directorio);

                                 IF NOT Existe (DOpciones.Directorio) Then
                                    Begin
                                 		DOpciones.Directorio := '';
                                    	Mensaje (5, TRUE);
                                    End
                                 else
                                    DOpciones.Directorio := DOpciones.Directorio + '\';
                              End;
                        End;
            	  	End;
         End
   Until	FALSE;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Menu.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Menu;
Begin
   ItemActual := 1;

   Repeat
      ImprimeItems;

      Especial := LeeTecla (Tec);

      IF Especial Then
         Case Tec Of
	         #80: IF (ItemActual <> Total) and (Total <> 0) Then Inc (ItemActual);
            #72: IF ItemActual <> 1 Then Dec (ItemActual);
	         #71: ItemActual := 1;
	         #79: ItemActual := Total;
            #59: Ayuda;
				#82,
            #60: Agregar;
            #61: Crear;
            #83,
            #62: Borrar;
            #63: Opciones;
         End
      else
         Case Tec Of
            #27: Exit;
            #13: EjecutarConfig (ItemActual, DOpciones.Confirmacion);
            '0'..'9', 'A'..'D':
				   Begin
                  ItemActual := BaseADec (Tec, 16) + 1;
                  ImprimeItems;
				      EjecutarConfig (ItemActual, DOpciones.Confirmacion);
               End;
         End;
   Until FALSE;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .VerParametros.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure VerParametros;
Var
   NroConfig : Byte;

Begin
   IF ParamCount <> 1 Then Exit;

   IF Pos ('?', ParamStr(1)) <> 0 Then
	   Begin
			WriteLn('┌─────────────────────────────────────────────────────────────┐');
			WriteLn('│                   S U P E R     R E S E T                   │');
			WriteLn('├─────────────────────────────────────────────────────────────┤');
			WriteLn('│                                                             │');
			WriteLn('│  Sintaxis de uso:                                           │');
			WriteLn('│                                                             │');
			WriteLn('│  SR  [configuración]  [?]                                   │');
			WriteLn('│                                                             │');
			WriteLn('│  configuración   Representa la configuración a ejecutar, y  │');
			WriteLn('│                  puede ser cualquiera de éstos caracteres:  │');
			WriteLn('│                  0,1,2,3,4,5,6,7,8,9,A,B,C,D.               │');
			WriteLn('│                                                             │');
			WriteLn('│  ?   Despliega la página de ayuda que usted está mirando.   │');
			WriteLn('│                                                             │');
			WriteLn('└─────────────────────────────────────────────────────────────┘');
         Halt;
		End;

   IF Pos (UCase (ParamStr (1)), '0123456789ABCD') <> 0 Then
      NroConfig := Pos (UCase (ParamStr (1)), '0123456789ABCD')
   else
      Exit;

   EjecutarConfig (NroConfig + 100, FALSE);   { 100 = no bootear y mostrar }
                                              { mensaje }
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .Principal.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Principal;
Var
   ArchivoCfg : File of T_DOpciones;

Begin
   FillChar (Items, SizeOf (Items), 0);
   Proc1 := MostrarHora;

   RutaSR                 := VerRutaSR;
   DOpciones.Confirmacion := TRUE;
   DOpciones.Directorio   := RutaSR;

   Assign (ArchivoCfg, RutaSR + 'SR.CFG');
   IF Existe (RutaSR + 'SR.CFG') Then
   	Begin
         Reset (ArchivoCfg);
      	Read (ArchivoCfg, DOpciones);
      End;

   IF DOpciones.Directorio = '' Then DOpciones.Directorio := RutaSR;

   TomarDatos;
   VerParametros;
   DibujarPantalla;
   Menu;
   BrilloOff;
   CursorOn;
   Cls;
End;


{╒════════════════════════════════════════════════════════════════════════╕}
{│▒▒▒▌                           .Inicio.                             ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
BEGIN
   Principal;
END.

