{$I-}
{$M 60000, 0, 655360}
{ EASY∙FILE, por Mariano Nicolás Birnios
  Este proyecto fue empezado el:
  Sábado 18 de Marzo de 1995, a las
  4 Horas, 32 Minutos y 50 Segundos.
  MNB - Sistemas }

Program Entorno;

{ Procedim Varios, como Left, Rigth }
{ Menus    Manejo de los menues }
{ Unidad   Todas las rutinas principales }
{ IntroPas Rutinas para la introduccion de datos por teclado }
{ Teclado  Rutinas para el uso de las teclas }
{ Tree     Manejo de árboles de directorios }
{ Globales Solo Declaraciones de variables para evitar Circ. Unit. Ref }
{ ASCII1   Pantalla de ASCII normales }
{ ASCII2   Pantalla de ASCII extendidos }
{ EF_PP    Protector de Pantallas }

Uses Dos, Crt, Procedim, Unidad, IntroPas, TEclado, Globales, Ef_PP, Tree, Ayuda_EF, Break;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                           .Listado.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Listado : Boolean;
Var
   Pri, Ult, Actual : Integer;
   MinR, MaxR, Ren  : Integer;
   Total            : Integer;
   Tec              : Char;
   Especial         : Boolean;
   Directorio       : String;

Begin
   TDAtos (Ren, MinR, MaxR, Actual, Pri, Ult, Total);

   Listado   := FALSE;
   DebeSalir := FALSE;
   SVars     := TRUE;
   Cambio    := TRUE;

   Directorio := Pa[Pact].Path;
   IF EnUnidad (Directorio) Then Directorio := '\';

   CHDIR (Directorio);                 { Me situo en el dir actual }
   MuestraLineaComandos;               { Imprimo la linea de comandos }
   Barra (Actual, Total, PAct);        { Imprimo la barra de scrool Vert. }

   Repeat
      IniEnTD   := TRUE;
      ProcF1    := Ayuda;
      Pagina    := 0;
      PanActPri := Pact;
      NError    := 0;
      Error     := FALSE;

      IF (Tec = #82) AND (Especial) Then
   		Begin
				Insertar (Actual, Total, Ren, MinR, MaxR, Pri, Ult);
  				Imprime (Pact, Actual, Pri, Ult);
   			Barra (Actual, Total, PAct);
            Cambio := FALSE;

            IF SigueInsert Then
             	Repeat
               	Insertar (Actual, Total, Ren, MinR, MaxR, Pri, Ult);
		  				Imprime (Pact, Actual, Pri, Ult);
   					Barra (Actual, Total, PAct);
                	Delay (15);
               Until Port [$60] = 210;
         End;

      IF Cambio Then                { Si hubo un cambio de posicion }
  	      Begin                      { del cursor hacer . . . }
     			Imprime (Pact, Actual, Pri, Ult);
      		Barra (Actual, Total, PAct);
  	         Cambio := FALSE;
     	   End;

{      Color (15, 0);
      GotoXY (1, 1); Write ('P: ', Pri, ' U: ',Ult, ' R: ',Ren, '   ');
      GotoXY (1, 2); Write ('A: ', Actual, ' T: ', Total, '      ');
}
      CargaTotI;
      LocateLC;

		Especial := DevTecla (Tec);        { Lee una tecla del teclado }

      EntDir   := DefEntDir;
      SalDir   := DefSalDir;
      ProcArc  := DefProcArc;
      Terminar := FALSE;

      Cursor (NO);

      IF (Especial = FALSE) and (Tec = #27) Then Especial := Menu (Tec);
      IF (Especial = TRUE)  and (Tec > #15) and (Tec < #51) Then
         Begin
			 	SaveVars (Ren, Actual, Pri, Ult);
            Alt_Principal (Especial, Tec);
		      TDAtos (Ren, MinR, MaxR, Actual, Pri, Ult, Total);
         End;

      IF Especial THEN
	      Case Tec Of
            #59: Begin; Pagina := 1; Ayuda; End;
            #94: Contenido;
	         #60: Begin
				        SaveVars (Ren, Actual, Pri, Ult);
						  EjecutarAr (RutaEF + '\ef_ver.exe', Ar^[Actual, Pact].N + ' ' + RutaEF);
                 	  DebeSalir := TRUE; SVars := FALSE;
                 End;
	         #61: Begin
				        SaveVars (Ren, Actual, Pri, Ult);
            	  	  Editar (Ar^[Actual, Pact].N);
                 	  DebeSalir := TRUE; SVars := FALSE;
				     End;
				#62: Begin;
				        SaveVars (Ren, Actual, Pri, Ult);
                    Mover (Ar^[Actual, Pact].N, Insertados(Pact));
                    TDAtos (Ren, MinR, MaxR, Actual, Pri, Ult, Total);
                    Cambio := TRUE;
				     End;
	         #63: Copiar (Ar^[Actual, Pact].N, Insertados(Pact));
	         #64: ReNombrar (Ar^[Actual, Pact].N);
	         #65: CrearDir;
	         #66: Begin;
				        SaveVars (Ren, Actual, Pri, Ult);
						  BorrarFile (Ar^[Actual, Pact].N, Insertados(Pact));
                    TDAtos (Ren, MinR, MaxR, Actual, Pri, Ult, Total);
                    Cambio := TRUE;
				     End;

	         #104: Begin; SaveVars (Ren, Actual, Pri, Ult); CambiarNumPaneles; End;
	         #105: Hora;
	         #106: VerPantallaDOS;
	         #107: Begin
							SaveVars (Ren, Actual, Pri, Ult);
							GrabaConfig (Ar^[Actual, Pact].N);
                     TDAtos (Ren, MinR, MaxR, Actual, Pri, Ult, Total);
                  End;
            #108: TablaASCII;
	         #109: Begin
							SaveVars (Ren, Actual, Pri, Ult);
							EjecutarAr (RutaEF + '\ef_calc.exe','');
                  	DebeSalir := TRUE; SVars := FALSE;
            	   End;

	         #113: Begin; PP_UTec := Timer (0, 0, 0, 0) - 60 * 60; PP; End;

	         #80: Abajo  (Actual, Total, Ren, MinR, MaxR, Pri, Ult);
	         #72: Arriba (Actual, Total, Ren, MinR, MaxR, Pri, Ult);
	         #71: Home   (Actual, Total, Ren, MinR, MaxR, Pri, Ult);
	         #79: TecEnd (Actual, Total, Ren, MinR, MaxR, Pri, Ult);
	         #73: PgUp   (Actual, Total, Ren, MinR, MaxR, Pri, Ult);
	         #81: PgDn   (Actual, Total, Ren, MinR, MaxR, Pri, Ult);
	         #77:; #75:;
	      End

	   else
   	   Case Tec Of
            #200: Editor;
            #201: PPConfig;
            #202: AcercaDe;
            #28: VaARaiz;
            #3 : Comparar (Ar^[Actual, Pact].N);
            #6 : Filtrar;
      	   #1 : Begin;
                    SaveVars (Ren, Actual, Pri, Ult);
			           CambiarAtributos (Actual, Total);
                 End;
	         #18: CambiarRuta;
   	      #15: CambiarOrden;
      	   #21: CambiarDrive (Pact);
         	#2 : Begin
                    SaveVars (Ren, Actual, Pri, Ult);
						  BuscarArchivos;
						  TDAtos (Ren, MinR, MaxR, Actual, Pri, Ult, Total);
                    Cambio := TRUE;
                 End;
	         #43: Selecciona (Total);
	         #45: DeSelecciona (Total);
	         #42: Invierte (Total);
	         #9:  Begin
		             IF NumPaneles <> 1 Then
		             	 Begin
								 SaveVars (Ren, Actual, Pri, Ult);
                         HaceTab (Actual);
                         Exit;
                      End;
                  End;
	         #13: Begin;
					     SaveVars (Ren, Actual, Pri, Ult);
						  Enter (Actual);
					     SVars := FALSE; DebeSalir := TRUE;
					  End;
            #10: AgregaLC (Ar^[Actual, Pact].N);
            #0:;
         else
         	AgregaAComandosDOS (Tec);
         End;

      IF DebeSalir = TRUE Then
		   Begin
            IF SVars Then SaveVars (Ren, Actual, Pri, Ult);
			   Exit;
         End;

   Until (Tec = #67) AND (Especial);
   Listado := TRUE;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Init.                              ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Init;
Begin
   New (Ar);
   New (Pant);
   New (PanDOS);
   New (Vent);
   BreakOff;

   LeePantallaDOS;

   If ParamStr (1) = '■■EasyFilev1.0■■' Then
 	   Begin
			RutaEF := ParamStr(2);
      	PrimeraVez := TRUE;
      End;

   If ParamStr (1) = '■■EasyFilev1.0■■VieneDeBucle■■' Then
 	   Begin
			RutaEF := ParamStr(2);
      	PrimeraVez := FALSE;
      End;

   If (ParamStr (1) <> '■■EasyFilev1.0■■') and (ParamStr(1) <> '■■EasyFilev1.0■■VieneDeBucle■■') Then
   	Begin
			WriteLn ('Ejecute el archivo EF.EXE ... ');
         Halt(0);
      End;

   IF ParamStr (3) = '■■ArPanDos■■' Then CargaArPanDos;

   Proc1   := PP;
   ProcF1  := Ayuda;
   ProcD   := ActualizaPPTimer;
   PP_UTec := Timer (0, 0, 0, 0);

   IniEnTD     := TRUE;
   NomEditor   := '';
	ComandoDOS  := '';
   NumPaneles  := 1;
   PP_Tiempo   := 1;
	Sel         := '*.*';
	Pact        := 1;
	PanActPri   := Pact;

   FOR Cont := 1 TO 4 DO
      Inicializa (Cont);

   LeeConfig;

   FOR Cont := 1 TO NumPaneles DO
	   CargarDatosV (Cont);

   Cursor (NO);
   Cont := 0;
   Color (7, 0);
   Cls;

   CargarDatosMenu;
   CargarDatos;

   ClrFs;
   ClrAlt;

   IF Existe (RutaEF + '\Ejecuta.tmp') Then CargaDeArchivos;

   CargaPaneles  (1, NumPaneles);          { Carga paneles sin nada }
   TodosListados (1, NumPaneles, FALSE);   { Carga los listados leyendo }
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .SaleEF.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure SaleEF;
Begin
   Dispose (Ar);
   Cls;
   WriteLn ('Muchas gracias por usar EasyFile... Software de ARGENTINA !');
   Cursor (SI);
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│▒▒▒▌                Cuerpo Principal del Programa                   ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
BEGIN
   Init;

   IF PrimeraVez Then
      Begin
      	CuadritoEF;
   		CuadritoShare;
      End;

	Repeat
   Until Listado;

   SaleEF;
End.