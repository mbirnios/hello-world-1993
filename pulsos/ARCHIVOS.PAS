{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░ Unit      : Archivos                                              ░▓▓▓}
{▓▓▓░ Autor     : Mariano Nicolas Birnios                               ░▓▓▓}
{▓▓▓░ Contenido : Manejos de archivos.                                  ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
{▓▓▓┌───────────────────────────────────────────────────────────────────┐▓▓▓}
{▓▓▓░                   Explicacion de los Procedimientos               ░▓▓▓}
{▓▓▓░───────────────────────────────────────────────────────────────────░▓▓▓}
{▓▓▓░ TArchivo      : Devuelve el tamanio de un archivo.                ░▓▓▓}
{▓▓▓░ Existe        : Se fija si el archivo o directorio pasado existe. ░▓▓▓}
{▓▓▓░ EsDirectorio  : Es directorio la entrada especificada ?           ░▓▓▓}
{▓▓▓░ EsArchivo     : Es archivo la entrada especificada ?              ░▓▓▓}
{▓▓▓░ EsSoloLectura : Es Solo Lectura ?                                 ░▓▓▓}
{▓▓▓░ EsOculto      : Es Oculto ?                                       ░▓▓▓}
{▓▓▓░ EsSistema     : Es Sistema ?                                      ░▓▓▓}
{▓▓▓░ EArchivo      : Devuelve la extension del archivo de la ruta.     ░▓▓▓}
{▓▓▓░ NArchivo      : Devuelve el nombre del archivo de la ruta.        ░▓▓▓}
{▓▓▓░ RArchivo      : Devuelve la ruta del archivo, sin el nombre.      ░▓▓▓}
{▓▓▓░ FormatoFecha  : Devuelve un string de fecha (De un "PackedDate"). ░▓▓▓}
{▓▓▓░ FormatoHora   : Devuelve un string de hora (De un "PackedTime").  ░▓▓▓}
{▓▓▓░ SalvarAttr    : Salva los Attr de un archivo y los pone a 0.      ░▓▓▓}
{▓▓▓░ RecuperarAttr : Recupera los Attr salvados. (Ver los Procs).      ░▓▓▓}
{▓▓▓└───────────────────────────────────────────────────────────────────┘▓▓▓}
{▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓}
Unit Archivos;

Interface

Uses Dos;

Function  TArchivo      (Archivo : PathStr) : LongInt;
Function  Existe        (Archivo : PathStr) : Boolean;
Function  EsDirectorio  (Archivo : PathStr) : Boolean;
Function  EsArchivo     (Archivo : PathStr) : Boolean;
Function  EsSoloLectura (Archivo : PathStr) : Boolean;
Function  EsOculto      (Archivo : PathStr) : Boolean;
Function  EsSistema     (Archivo : PathStr) : Boolean;
Function  EArchivo      (Archivo : PathStr) : String;
Function  RArchivo      (Archivo : PathStr) : String;
Function  NArchivo      (Archivo : PathStr) : String;
Function  FormatoFecha  (Fecha   : LongInt) : String;
Function  FormatoHora   (Hora    : LongInt) : String;
Procedure SalvarAttr    (Archivo : PathStr);
Procedure RecuperaAttr  (Archivo : PathStr);

Implementation

Type T_AttrSalvados = Array [1..20] Of Word;
Var
   AttrSalvados : ^T_AttrSalvados;
   ContadorAttr : Byte;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .EsDirectorio.                         ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function EsDirectorio (Archivo : PathStr) : Boolean;
Var
   Attr : Word;
Begin
   EsDirectorio := FALSE;
   GetFAttr (Archivo, Attr);
   IF Directory AND Attr <> 0 Then EsDirectorio := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .EsArchivo.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function EsArchivo (Archivo : PathStr) : Boolean;
Var
   Attr : Word;
Begin
   EsArchivo := FALSE;
   GetFAttr (Archivo, Attr);
   IF Archive AND Attr <> 0 Then EsArchivo := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .EsSoloLectura.                        ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function EsSoloLectura (Archivo : PathStr) : Boolean;
Var
   Attr : Word;
Begin
   EsSololectura := FALSE;
   GetFAttr (Archivo, Attr);
   IF ReadOnly AND Attr <> 0 Then EsSoloLectura := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .EsOculto.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function EsOculto (Archivo : PathStr) : Boolean;
Var
   Attr : Word;
Begin
   EsOculto := FALSE;
   GetFAttr (Archivo, Attr);
   IF Hidden AND Attr <> 0 Then EsOculto := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .EsSistema.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function EsSistema (Archivo : PathStr) : Boolean;
Var
   Attr : Word;
Begin
   EsSistema := FALSE;
   GetFAttr (Archivo, Attr);
   IF SysFile AND Attr <> 0 Then EsSistema := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Existe.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Existe (Archivo : PathStr): Boolean;
Var
   Arch : File;
   Attr : Word;
Begin
   IF Archivo = '' Then Exit;

   Assign (Arch, Archivo);
   GetFAttr (Arch, Attr);

   Existe := (DOSError = 0) and (IOResult = 0);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .TArchivo.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function TArchivo (Archivo : PathStr) : LongInt;
Var
	Arch : File Of Byte;
   Attr : Word;
Begin
	Assign (Arch, Archivo);

   GetFAttr (Arch, Attr);          { Grabo los atributos y los pongo a 0 }
   SetFAttr (Arch, 0);             { para usar reset sin problemas       }

   Reset (Arch);
   TArchivo := FileSize (Arch);
   Close (Arch);

   SetFAttr (Arch, Attr);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .NArchivo.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function NArchivo (Archivo : PathStr) : String;
Var
	Contador : Byte;
Begin
   NArchivo := '';

	For Contador := Length (Archivo) DownTo 1 DO
      IF Archivo [Contador] = '\' Then
      	Begin
			   NArchivo := Copy (Archivo, Contador + 1, 12);
				Exit;
         End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .RArchivo.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function RArchivo (Archivo : PathStr) : String;
Var
	Contador : Byte;
   Cadena   : PathStr;
Begin
   RArchivo := '';

	For Contador := Length (Archivo) DownTo 1 DO
      IF Archivo [Contador] = '\' Then
      	Begin
			   Cadena := Copy (Archivo, 1, Contador - 1);
            IF Length (Cadena) = 2 Then Cadena := Cadena + '\';
            RArchivo := Cadena;

				Exit;
         End;
End;
{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .EArchivo.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function EArchivo (Archivo : PathStr) : String;
Var
	Contador : Byte;
Begin
   EArchivo := '';

	For Contador := Length (Archivo) DownTo 1 DO
      IF Archivo [Contador] = '.' Then
      	Begin
			   EArchivo := Copy (Archivo, Contador + 1, 3);
				Exit;
         End;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .SalvarAttr.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SalvarAttr (Archivo : PathStr);
Var
   Arch : File;
Begin
   { Estas dos funciones se necesitan porque la orden Reset, no abre   }
   { un archivo por ejemplo de Solo Lectura. Lo que pasa es que no se  }
   { da cuenta de que quizas solo lo abrimos para leerlo y no para     }
   { escribir. Este proc. graba los atributos del archivo en un vector }
   { "privado", y lleva un contador. Al grabar, borra los atributos y  }
   { la orden Reset puede usarse sin problemas.                        }

   Inc (ContadorAttr);

   Assign (Arch, Archivo);
	GetFAttr (Arch, AttrSalvados^[ContadorAttr]);

   SetFAttr (Arch, 0);     { Limpia los atributos del archivo }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .RecuperaAttr.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure RecuperaAttr (Archivo : PathStr);
Var
   Arch : File;
Begin
   Assign (Arch, Archivo);
	SetFAttr (Arch, AttrSalvados^[ContadorAttr]);
   Dec (ContadorAttr);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                        .FormatoFecha.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function FormatoFecha (Fecha : LongInt) : String;
Var
   DatosFecha : DateTime;
   Anio       : String[4];
   Mes        : String[2];
   Dia        : String[2];

Begin
   UnPackTime (Fecha, DatosFecha);

   Str (DatosFecha.Day,   Dia);
	Str (DatosFecha.Month, Mes);
	Str (DatosFecha.Year, Anio);

   Anio := Copy (Anio, 3, 2);

   IF Length (Dia) = 1 then Dia := '0' + Dia;
	IF Length (Mes) = 1 then Mes := '0' + Mes;

   FormatoFecha := Dia  + '/' + Mes + '/' + Anio;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                         .FormatoHora.                          ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function FormatoHora (Hora : LongInt) : String;
Var
   DatosHora : DateTime;
   Horas     : String[2];
	Minutos   : String[2];

Begin
   UnPackTime (Hora, DatosHora);

	Str (DatosHora.Hour, Horas);
	Str (DatosHora.Min,  Minutos);

	IF Length (Horas)   = 1 then Horas   := '0' + Horas;
	IF Length (Minutos) = 1 then Minutos := '0' + Minutos;

   FormatoHora := Horas + ':' + Minutos;
End;
End.