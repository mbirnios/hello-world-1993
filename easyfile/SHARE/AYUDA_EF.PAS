Unit Ayuda_EF;

Interface

Uses Procedim, Crt, Dos, Globales, Teclado, Unidad;

Procedure Ayuda;
Procedure AcercaDe;
Procedure Contenido;
Function  Indice : Integer;

Implementation

Type T_TextoAyuda = Array [1..43] of String;
Var
	Op    : Byte;
	MHora : Boolean;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                       .ListadoAyuda.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function ListadoAyuda (Texto : T_TextoAyuda; Pagina : Integer; Titulo : String; T : Integer) : Byte;
Var
	Opcion     : Array [1..3] Of String[15];
	Especial   : Boolean;
	Tec        : Char;
	P, U, R, A : Integer;
	MaxR, MinR : Integer;
	Ren        : Byte;

Begin
	ProcF1    := NoHaceNada;
	Opcion[1] := '[ Siguiente ]';
	Opcion[2] := '[ Anterior ]';
	Opcion[3] := '[ Indice ]';

	IF Pagina <> 0 Then
			IF T > 1000 Then                        { Es CONTENIDO }
				Begin
					T := T - 1000;
					RowCol (4, 25, 1, 3, 'Página ');
					Color (11, 3); Write (Pagina);
					Color (0, 3); Write (': ');
					Color (14, 3); Write (Titulo); Tab (69);
					Opcion[1] := ''; Opcion[2] := ''; Opcion[3] := '';
				End
			else
				Begin                                { Es AYUDA COMUN }
					RowCol (4, 21, 1, 3, 'Página ');
					Color (11, 3); Write (Pagina);
					Color (0, 3); Write (': ');
					Color (14, 3); Write (Titulo); Tab (69);
				End
		else
			Begin;
				Opcion[1] := ''; Opcion[2] := ''; Opcion[3] := '';
			End;

	MinR := 6;
	MaxR := 16;
	P    := 1;
	U    := MaxR - MinR + 1;
	A    := 1;
	R    := MinR;

	IF U > T Then
		Begin
			U := T;
			For Cont := MinR TO MaxR DO
				Begin; GotoXY (10, Cont); Tab (71); End;
		End;

	Repeat
		Barra (A, T, 0);
		For Cont := 1 TO 3 DO
			Begin
				IF Cont = Op Then RowCol (18, -2+Cont * 18, 7, 0, Opcion [Cont]);
				IF Cont <>Op Then RowCol (18, -2+Cont * 18, 0, 3, Opcion [Cont]);
			End;

		Ren := 0;
		For Cont := P TO U DO
			Begin
				IF Cont = A Then
					RowCol (MinR + Ren, 10, 0, 7, Texto [Cont])
				else
					RowCol (MinR + Ren, 10, 0, 3, Texto [Cont]);
				Inc (Ren);
			End;

		Especial := DevTecla (Tec);

		IF Especial Then
			Case Tec of
				#80: Abajo  (A, T, R, MinR, MaxR, P, U);
				#72: Arriba (A, T, R, MinR, MaxR, P, U);
				#71: Home   (A, T, R, MinR, MaxR, P, U);
				#79: TecEnd (A, T, R, MinR, MaxR, P, U);
				#73: PgUp   (A, T, R, MinR, MaxR, P, U);
				#81: PgDn   (A, T, R, MinR, MaxR, P, U);
				#77: Inc (Op);
				#75: Dec (Op);
			End
		else
			Case Tec of
				#13: IF Pagina = 0 Then
						  Begin
							  ListadoAyuda := A;
							  Exit;
						  End
					  else
						  Begin
							  ListadoAyuda := Op;
							  Exit;
						  End;
			End;

		IF Op > 3 Then Op := 1;
		IF Op < 1 Then Op := 3;

	Until Tec = #27;
	ListadoAyuda := 27;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Ayuda.                             ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Ayuda;
Var
	Texto  : T_TextoAyuda;
	Maximo : Byte;
	Titulo : String;
	DevLis : Byte;

Begin
   IF Pagina = 0 Then Exit;
	IF Addr (Proc2) = Addr (MuestraHora) Then
		Begin
			Proc2 := NoHaceNada;
			MHora := TRUE;
		End
	else
		MHora := FALSE;

	SalvaCursor;
	Cursor (NO);

	Op     := 1;
	DevLis := 0;

	Ventana (4, 8, 19, 71, 0, 3, 'Ayuda');
	RowCol  (17, 8, 0, 3, '╟──────────────────────────────────────────────────────────────');
	RowCol  (3, 19, 0, 3, '┌─────────────────────────────────────────────────┐');
	RowCol  (4, 19, 0, 3, '╡                                                 ╞');
	RowCol  (5, 19, 0, 3, '┴─────────────────────────────────────────────────┴');

	Repeat
		Case DevLis Of
			1: IF Pagina <> 26 Then Inc (Pagina);
			2: IF Pagina <>  1 Then Dec (Pagina);
			3: Pagina := Indice;
		End;

		Case Pagina Of
			1: Begin
					Maximo    := 35;
					Titulo    := 'El Entorno de Easy∙File v1.5';
					Texto[01] := ' Bienvenido a Easy∙File !!                                  ';
					Texto[02] := ' Bueno, ahora usted se encuentra en el entorno principal de ';
					Texto[03] := ' EF (EF = EasyFile). Desde aquí se puede acceder a las fun_ ';
					Texto[04] := ' ciones principales del programa, ya sea por medio del Menú ';
					Texto[05] := ' o por los "Métodos abreviados".                            ';
					Texto[06] := '                                                            ';
					Texto[07] := ' En la parte inferior de la pantalla se encuentra la BARRA  ';
					Texto[08] := ' de Funciones. Allí figuran los comandos más usados del EF, ';
					Texto[09] := ' como Copiar, Borrar, etc.                                  ';
					Texto[10] := ' El Menú se puede ubicar en la parte superior del la panta_ ';
					Texto[11] := ' lla, y se accede a este por medio de la tecla [ESC].       ';
					Texto[12] := '                                                            ';
					Texto[13] := ' Mientras, usted deambulará por los Sub-Directorios de su   ';
					Texto[14] := ' disco rígido o disquette. Para desplazarse deberá usar las ';
					Texto[15] := ' teclas (Ya familiares) [] [] [PgUp] [PgDn] [Home] [End]. ';
					Texto[16] := ' El muy famoso [ENTER] se usa para ejecutar otros programas ';
					Texto[17] := ' (De extensión .EXE .COM .BAT), o para salir y entrar de    ';
					Texto[18] := ' Sub-Directorios.                                           ';
					Texto[19] := '                                                            ';
					Texto[20] := ' Easy∙File soporta hasta 4 Paneles. Cada panel se maneja de ';
					Texto[21] := ' forma totalmente independiente. Para cambiar de un panel a ';
					Texto[22] := ' otro se pulsa [TAB].                                       ';
					Texto[23] := '                                                            ';
					Texto[24] := ' Ahora bien, para ver en detalle cada una de las funciones  ';
					Texto[25] := ' del Easy∙File, puede ir al Indice Temático, o  bien, desde ';
					Texto[26] := ' cualquier punto del programa puede pulsar [F1], y aparece_ ';
					Texto[27] := ' rá en pantalla Ayuda sobre el función que esta ejecutando. ';
					Texto[28] := '                                                            ';
					Texto[29] := ' Si quiere ayuda  o información de otro  tipo, presione     ';
					Texto[30] := ' [CTRL] + [F1] (Mientras [CTRL] se sostiene presionado se   ';
					Texto[31] := ' pulsa [F1]). Allí podrá acceder a otros temas como:        ';
					Texto[32] := ' Requerimientos, Teclas rápidas, Notas de el Autor sobre el ';
					Texto[33] := ' orígen de este Software (ARGENTINA), Registración, Agrade_ ';
					Texto[34] := ' cimientos especiales, etc.                                 ';
					Texto[35] := '                                                            ';
				End;
			2: Begin
					Maximo    := 19;
					Titulo    := 'Cambiando la Ruta de un Panel';
					Texto[01] := ' Básicamente existen dos formas para cambiar la Ruta de un  ';
					Texto[02] := ' Panel. Una (Muy sencilla y útil) es ir navegando por los   ';
					Texto[03] := ' Sub-Directorios y con [ENTER] ir entrando en los lugares   ';
					Texto[04] := ' de interés. Pero hay otra forma que puede resultar un      ';
					Texto[05] := ' poco más fácil (o no) para ciertas ocasiones:              ';
					Texto[06] := ' Usar la función CAMBIAR RUTA.                              ';
					Texto[07] := '                                                            ';
					Texto[08] := ' Ubicación en Menú: Paneles/Ruta                            ';
					Texto[09] := ' Tecla rápida     : [CTRL] + [R]                            ';
					Texto[10] := '                                                            ';
					Texto[11] := ' Lo único que debe hacer es introducir el nombre del Direc_ ';
					Texto[12] := ' torio al cual acceder. Por ejemplo: "C:\JUEGOS".           ';
					Texto[13] := ' Simple verdad ?                                            ';
					Texto[14] := '                                                            ';
					Texto[15] := ' Pero todavía queda una función aún más sencilla que sirve  ';
					Texto[16] := ' para acceder al directorio raíz. Para esto se  pulsa desde ';
					Texto[17] := ' cualquier Sub-Directorio: [CTRL] + [\], y automaticamente  ';
					Texto[18] := ' quedamos en el directorio principal de la unidad actual.   ';
					Texto[19] := '                                                            ';
				End;
			3: Begin
					Maximo    := 22;
					Titulo    := 'Fijando el orden de los archivos';
					Texto[01] := ' En los listados de cada Panel o Ventana, se puede elegir   ';
					Texto[02] := ' una forma de ordenamiento diferente para localizar más rá_ ';
					Texto[03] := ' pido los archivos. Para esto usamos la función ORDEN:      ';
					Texto[04] := '                                                            ';
					Texto[05] := ' Ubicación en Menú: Paneles/Orden                           ';
					Texto[06] := ' Tecla rápida     : [CTRL] + [O]                            ';
					Texto[07] := '                                                            ';
					Texto[08] := ' Allí solo debemos seleccionar un tipo de ordenación, usan_ ';
					Texto[09] := ' do [] [] para elegir y [ENTER] para confirmar. Como verá ';
					Texto[10] := ' existen 4 tipos de ordenación:                             ';
					Texto[11] := '                                                            ';
					Texto[12] := '            ∙ Por Nombre                                    ';
					Texto[13] := '            ∙ Por Extensión                                 ';
					Texto[14] := '            ∙ Por Tamaño                                    ';
					Texto[15] := '            ∙ Por Fecha y Hora                              ';
					Texto[16] := '                                                            ';
					Texto[17] := ' Y también Desordenado (o sea tal cual se lee del Directo_  ';
					Texto[18] := ' rio).                                                      ';
					Texto[19] := ' Cabe aclarar que los archivos se ordenan virtualmente para ';
					Texto[20] := ' presentarse en el listado, es decir que no modifican su    ';
					Texto[21] := ' verdadera posición en el Disco rígido o Disquette.         ';
					Texto[22] := '                                                            ';
				End;
			4: Begin
					Maximo    := 31;
					Titulo    := 'Definiendo los Filtros';
					Texto[01] := ' Con la función FILTRAR es posible hacer que en un listado  ';
					Texto[02] := ' sólo se visualicen los archivos deseados. Un ejemplo muy   ';
					Texto[03] := ' común es que, en un directorio de muchos archivos, quere_  ';
					Texto[04] := ' mos ubicar los archivos ejecutables, enctonces usamos esta ';
					Texto[05] := ' función.                                                   ';
					Texto[06] := '                                                            ';
					Texto[07] := ' Ubicación en Menú: Paneles/Filtrar                         ';
					Texto[08] := ' Tecla rápida     : [CTRL] + [F]                            ';
					Texto[09] := '                                                            ';
					Texto[10] := ' Aparecerá un cuadro con diferentes clases de archivos:     ';
					Texto[11] := ' Ejecutables, Gráficos, Textos, Sonido, etc. Al lado de     ';
					Texto[12] := ' cada tipo se detallan las Extensiones a buscar, por ejem_  ';
					Texto[13] := ' plo: para los archivos Ejecutables .EXE .COM .BAT.         ';
					Texto[14] := '                                                            ';
					Texto[15] := ' Para desplazarnos usamos [] [] y [ENTER] para confirmar. ';
					Texto[16] := '                                                            ';
					Texto[17] := ' La ultima opción, Personalizado, nos permite Filtrar los   ';
					Texto[18] := ' archivos con el patrón indicado en el campo de abajo. Por  ';
					Texto[19] := ' ejemplo: *.EF, *bm?.com, etc.                              ';
					Texto[20] := '                                                            ';
					Texto[21] := ' Cuando seleccionemos el Filtro, podremos apreciar en el    ';
					Texto[22] := ' listado sus consecuencias: Generalmente aparecen menos ar_ ';
					Texto[23] := ' chivos, pero obviamente de más importancia.                ';
					Texto[24] := '                                                            ';
					Texto[25] := ' Para volver al modo normal seleccionamos [*.*] (Todos los  ';
					Texto[26] := ' archivos).                                                 ';
					Texto[27] := '                                                            ';
					Texto[28] := ' Es de importancia aclarar que siempre se listan los Sub-   ';
					Texto[29] := ' Directorios (Si no sólo se podría estar en el directorio   ';
					Texto[30] := ' actual).                                                   ';
					Texto[31] := '                                                            ';
				End;
			5: Begin
					Maximo    := 11;
					Titulo    := 'Cambiando la Unidad de Disco';
					Texto[01] := ' Ubicación en menú: Paneles/Unidad                          ';
					Texto[02] := ' Tecla rápida     : [CTRL] + [U]                            ';
					Texto[03] := '                                                            ';
					Texto[04] := ' Esta función sirve para cambiar la Unidad de Disco actual. ';
					Texto[05] := ' Simplemente, después de llamarla, debemos pulsar la tecla  ';
					Texto[06] := ' de la Unidad a la cual queremos aceeder (Sin presionar la  ';
					Texto[07] := ' tecla [ENTER] luego).                                      ';
					Texto[08] := '                                                            ';
					Texto[09] := ' Tanto si la unidad no se encuentra preparada, o si esta es ';
					Texto[10] := ' inválida, aparecerá un mensaje indicando el error.         ';
					Texto[11] := '                                                            ';
				End;
			6: Begin
					Maximo    := 31;
					Titulo    := 'Viendo Archivos con Ef_Ver v1.0';
					Texto[01] := ' Esta es otra utilidad de Easy ∙ File, que sirve para poder ';
					Texto[02] := ' ver archivos de todo tipo. Básicamente la ayuda está en    ';
					Texto[03] := ' incluída en el visualizador, pero igualmente voy a aclarar ';
					Texto[04] := ' lo más importante.                                         ';
					Texto[05] := '                                                            ';
					Texto[06] := ' Ubicación en Menú: Archivos/Ver                            ';
					Texto[07] := ' Tecla rápida     : [F2]                                    ';
					Texto[08] := '                                                            ';
					Texto[09] := ' Para moverse dentro de los datos, se usan las mismas te_   ';
					Texto[10] := ' clas que para desplazarse en los listados de archivos de   ';
					Texto[11] := ' EF (Solo que aquí también se usan las flechas [] para ir  ';
					Texto[12] := ' hacia los costados).                                       ';
					Texto[13] := '                                                            ';
					Texto[14] := ' Pueden verse los archivos de tres modos diferentes:        ';
					Texto[15] := '                                                            ';
					Texto[16] := '   ∙ Texto        ∙ Normal        ∙ Hexadecimal             ';
					Texto[17] := '                                                            ';
					Texto[18] := ' Para cambiar entre uno y otro usamos [F2].                 ';
					Texto[19] := ' Cabe aclarar que para cada tipo de archivo hay un modo que ';
					Texto[20] := ' es el indicado, por ejemplo para los archivos de texto,    ';
					Texto[21] := ' el modo texto.                                             ';
					Texto[22] := '                                                            ';
					Texto[23] := ' El modo Normal presenta todos los caracteres alineados, y  ';
					Texto[24] := ' sirve, por ejemplo para ver archivos Ejecutables.          ';
					Texto[25] := ' El modo Hexadecimal permite ver archivos, con todos los    ';
					Texto[26] := ' caracteres alineados, y a la izquierda el código ASCII de  ';
					Texto[27] := ' cada uno.                                                  ';
					Texto[28] := '                                                            ';
					Texto[29] := ' Ef_Ver v1.0 también posee una función para Buscar Texto,   ';
					Texto[30] := ' y cabe aclarar que esta sólo funciona en ese Modo.         ';
					Texto[31] := '                                                            ';
				End;
			7: Begin
					Maximo    := 31;
					Titulo    := 'Editando archivos';
					Texto[01] := ' Ubicación en Menú: Archivos/Editar                         ';
					Texto[02] := ' Tecla rápida     : [F3]                                    ';
					Texto[03] := '                                                            ';
					Texto[04] := ' Bueno, aquí no hay mucho que explicar, básicamente es lo   ';
					Texto[05] := ' mismo que Ver Archivos, con una diferencia: La aplicación  ';
					Texto[06] := ' para Ver Archivos viene incluída en el Easy ∙ File, pero   ';
					Texto[07] := ' la de Edición no.                                          ';
					Texto[08] := '                                                            ';
					Texto[09] := ' ¿ Por qué ?                                                ';
					Texto[10] := '                                                            ';
					Texto[11] := ' Pos 2 razones. La primera es que la mayoría de usuarios de ';
					Texto[12] := ' PC ya tienen sus programas predilectos, es decir que ya    ';
					Texto[13] := ' estan familiarizados con el mismo Editor y otras aplica_   ';
					Texto[14] := ' ciones. Por eso Easy ∙ File le da la posibilidad de usar   ';
					Texto[15] := ' el Editor con el que ya esté acostumbrado.                 ';
					Texto[16] := '                                                            ';
					Texto[17] := ' La segunda razón es que, la elaboración de un Editor demo_ ';
					Texto[18] := ' ra mucho tiempo si se quiere hacer bien, y realmente para  ';
					Texto[19] := ' hacer una simple pantalla de edición comparada con las     ';
					Texto[20] := ' exelentes aplicaciones de ahora, no vale la pena. Pero eso ';
					Texto[21] := ' no quiere decir que en versiones posteriores, no se inclu_ ';
					Texto[22] := ' ya un editor propio, pero cabe aclarar que siempre se le   ';
					Texto[23] := ' dará al usuario la posibilidad de elegir.                  ';
					Texto[24] := '                                                            ';
					Texto[25] := ' Ahora bien, para usar la Función EDITAR, ya debe estar de_ ';
					Texto[26] := ' finido previamente un editor. Para esto dirijase al Menú:  ';
					Texto[27] := ' Opciones/Editor.                                           ';
					Texto[28] := '                                                            ';
					Texto[29] := ' Para más detalles valla a la página 19: "Seleccionando un  ';
					Texto[30] := ' Editor externo".                                           ';
					Texto[31] := '                                                            ';
				End;
			8: Begin
					Maximo    := 33;
					Titulo    := 'Moviendo Archivos';
					Texto[01] := ' Ubicación en Menú: Archivos/Mover                          ';
					Texto[02] := ' Tecla rápida     : [F4]                                    ';
					Texto[03] := '                                                            ';
					Texto[04] := ' Esta función sirve para Mover un archivo de un lugar a o_  ';
					Texto[05] := ' tro. Equivale a Renombrar un archivo, pero no el nombre de ';
					Texto[06] := ' éste, sino la ruta.                                        ';
					Texto[07] := '                                                            ';
					Texto[08] := ' Una vez que presionemos [F4], podremos ingresar la Ruta a  ';
					Texto[09] := ' la cual Mover manualmente, o sino podemos usar la tecla    ';
					Texto[10] := ' [TAB] para usar la Ruta de otro panel. Paso a explicar.    ';
					Texto[11] := '                                                            ';
					Texto[12] := ' Generalmente, cuando se usa Easy ∙ File, en modo de 2 Pa_  ';
					Texto[13] := ' neles o más, se hace con la intención de cambiar rápido de ';
					Texto[14] := ' ruta y evitar tener que ingresar Paths (Paths = Rutas)     ';
					Texto[15] := ' demasiado largos. Por ejemplo: Supongamos que estamos u_   ';
					Texto[16] := ' sando EF en modo de 2 Paneles, y queremos Mover un archivo ';
					Texto[17] := ' "C:\" a "C:\JUEGOS\AUTOS\PISTAS\NIVELES", entonces sólo    ';
					Texto[18] := ' bastaría con pulsar [F4] (En "C:\" claro!) y [TAB] para    ';
					Texto[19] := ' informar a EF que se copiará en la ruta del segundo panel, ';
					Texto[20] := ' por que la ruta del segundo panel estaría en "C:\JUEG...". ';
					Texto[21] := '                                                            ';
					Texto[22] := ' De otra forma habría que ingresar toda la ruta larga en    ';
					Texto[23] := ' forma manual.                                              ';
					Texto[24] := '                                                            ';
					Texto[25] := ' Luego pulsamos [ENTER] para empezar a Mover.               ';
					Texto[26] := '                                                            ';
					Texto[27] := ' Pero hay algo importante que alcarar.                      ';
					Texto[28] := ' No se puede Mover un  archivo  entre 2 Unidades diferen_   ';
					Texto[29] := ' tes. Por ejemplo estaría mal intentar renombrar un archivo ';
					Texto[30] := ' de "C:\" a "A:\". Esto es muy simple, no se le puede cam_  ';
					Texto[31] := ' biar su nombre como si estuviese dentro de la misma uni_   ';
					Texto[32] := ' dad, sino que hay que copiarlo, y borrarlo después.        ';
					Texto[33] := '                                                            ';
				End;
			9: Begin
					Maximo    := 8;
					Titulo    := 'Copiando Archivos';
					Texto[01] := ' Ubicación en Menú: Archivos/Copiar                         ';
					Texto[02] := ' Tecla rápida     : [F5]                                    ';
					Texto[03] := '                                                            ';
					Texto[04] := ' Esta función sirve para Copiar un archivo a cualquier ubi_ ';
					Texto[05] := ' cación (Contrariamente a lo que sucede con mover).         ';
					Texto[06] := '                                                            ';
					Texto[07] := ' El funcionamiento es el mismo que el de Mover.             ';
					Texto[08] := '                                                            ';
				End;
		  10: Begin
					Maximo    := 10;
					Titulo    := 'ReNombrando archivos ';
					Texto[01] := ' Ubicación en Menú: Archivos/Renombrar                      ';
					Texto[02] := ' Tecla rápida     : [F6]                                    ';
					Texto[03] := '                                                            ';
					Texto[04] := ' Esta utilidad sirve para cambiar el nombre de un archivo,  ';
					Texto[05] := ' (Sólo el nombre, no su ubicación como en Mover).           ';
					Texto[06] := '                                                            ';
					Texto[07] := ' Es realmente sencillo, sólo pulsa [F6], y aparecerá el     ';
					Texto[08] := ' cuadrito con el nombre que tiene, y un campo para ingresar ';
					Texto[09] := ' el nuevo. Sólo escríbalo.                                  ';
					Texto[10] := '                                                            ';
				End;
		  11: Begin
					Maximo    := 9;
					Titulo    := 'Creando Sub-Directorios';
					Texto[01] := ' Ubicación en Menú: Archivos/Crear Sub-Directorios          ';
					Texto[02] := ' Tecla rápida     : [F7]                                    ';
					Texto[03] := '                                                            ';
					Texto[04] := ' Esta utilidad se usa para crear un Sub-Directorio en la    ';
					Texto[05] := ' unidad actual. Sólo debemos ingresarlo en el Campo que nos ';
					Texto[06] := ' da la función.                                             ';
					Texto[07] := ' Si no se especifica una ruta se creará en el directorio    ';
					Texto[08] := ' actual.                                                    ';
					Texto[09] := '                                                            ';
				End;
		  12: Begin
					Maximo    := 10;
					Titulo    := 'Borrando archivos ';
					Texto[01] := ' Ubicación en Menú: Archivos/Borrar                         ';
					Texto[02] := ' Tecla rápida     : [F8]                                    ';
					Texto[03] := '                                                            ';
					Texto[04] := ' Como el nombre lo indica, esta función se usa para borrar. ';
					Texto[05] := ' Solo debemos situarnos sobre el archivos deseado, y luego  ';
					Texto[06] := ' con [F8] borrarlo.                                         ';
					Texto[07] := '                                                            ';
					Texto[08] := ' Si es un directorio, al confirmar la operación se borrará  ';
					Texto[09] := ' este con todos sus Sub-Directorios.                        ';
					Texto[10] := '                                                            ';
				End;
		  13: Begin
					Maximo    := 13;
					Titulo    := 'Atributos de un archivos';
					Texto[01] := ' Esta utilidad sirve para cambiar los atributos de un ar_   ';
					Texto[02] := ' chivo.                                                     ';
					Texto[03] := '                                                            ';
					Texto[04] := ' Ubicación en Menú: Comandos/Cambiar Atributos              ';
					Texto[05] := ' Tecla rápida     : [CTRL] + [A]                            ';
					Texto[06] := '                                                            ';
					Texto[07] := ' Una ves allí, desplazándonos con los cursores, podemos     ';
					Texto[08] := ' activar o desactivar los atributos con la [BARRA].         ';
					Texto[09] := '                                                            ';
					Texto[10] := ' Cabe aclarar que cuando en esta operación hay archivos se_ ';
					Texto[11] := ' leccionados (Con la tecla [INSERT]), se activan o desacti_ ';
					Texto[12] := ' van los atributos grupalmente.                             ';
					Texto[13] := '                                                            ';
				End;
		  14: Begin
					Maximo    := 33;
					Titulo    := 'Buscando archivos';
					Texto[01] := ' Esta función es de gran utilidad. Permite buscar uno o más ';
					Texto[02] := ' archivos en la Unidad actual. Su funcionamiento es simple. ';
					Texto[03] := '                                                            ';
					Texto[04] := ' Ubicación en Menú: Comandos/Buscar Archivos                ';
					Texto[05] := ' Tecla rápida     : [CTRL] + [B]                            ';
					Texto[06] := '                                                            ';
					Texto[07] := ' Una vez allí, ingresamos el patrón de los archivos a bus_  ';
					Texto[08] := ' car (Por ejemplo: *.gif), y luego pulsamos [ENTER]. El     ';
					Texto[09] := ' sistema demorará un poco según la cantidad de Directorios  ';
					Texto[10] := ' y Archivos que hayan en la Unidad donde buscar.            ';
					Texto[11] := '                                                            ';
					Texto[12] := ' Luego aparecerá un listado con los nombres de archivos que ';
					Texto[13] := ' se encontraron. Se supone que el usuario quería encontrar  ';
					Texto[14] := ' esos archivos para luego hacer algo con ellos. Asi que si  ';
					Texto[15] := ' pulsamos [ENTER] sobre alguno de los archivos encontrados, ';
					Texto[16] := ' automaticamente iremos hasta donde se encuentra.           ';
					Texto[17] := '                                                            ';
					Texto[18] := ' Pero eso no es todo. Existe otro método de búsqueda, que   ';
					Texto[19] := ' sirve para usar directamente en los listados.              ';
					Texto[20] := ' Se usa así:                                                ';
					Texto[21] := '                                                            ';
					Texto[22] := ' Por ejemplo, estamos en un directorio con muchos archivos, ';
					Texto[23] := ' y queremos ubicar el archivo "cargar.bat", en vez de andar ';
					Texto[24] := ' subiendo y bajando con los cursores, pulsamos:             ';
					Texto[25] := '                                                            ';
					Texto[26] := ' [ALT] + [C] (de "C"argar.bat), y si todavía no aparece,    ';
					Texto[27] := ' seguimos ingresando el nombre en el campo que apareció.    ';
					Texto[28] := ' O sea que la sintaxis sería:                               ';
					Texto[29] := '                                                            ';
					Texto[30] := '             [ALT] + [LETRAS DEL ARCHIVO A BUSCAR]          ';
					Texto[31] := '                                                            ';
					Texto[32] := ' Y quedaremos sobre el archivo deseado.                     ';
					Texto[33] := '                                                            ';
				End;
		  15: Begin
					Maximo    := 14;
					Titulo    := 'Comparando archivos';
					Texto[01] := ' Esta función nos sirve para comprobar cuando dos archivos  ';
					Texto[02] := ' son idénticos, ya que compara Byte a Byte ambos archivos.  ';
					Texto[03] := '                                                            ';
					Texto[04] := ' Ubicación en Menú: Comandos/Comparar Archivos              ';
					Texto[05] := ' Tecla rápida     : [CTRL] + [C]                            ';
					Texto[06] := '                                                            ';
					Texto[07] := ' Cuando llamaemos a Comparar, e ingresemos los nombres ne_  ';
					Texto[08] := ' sesario, comenzara la comparación. Sólo deje que esta ter_ ';
					Texto[09] := ' mine para saber el resultado, pero en cuanto haya  una di_ ';
					Texto[10] := ' ferencia, el sistema le avisará y cortará el proceso.      ';
					Texto[11] := '                                                            ';
					Texto[12] := ' Si los tamaños de archivos son diferentes, no se hará la   ';
					Texto[13] := ' comparación.                                               ';
					Texto[14] := '                                                            ';
				End;
		  16: Begin
					Maximo    := 15;
					Titulo    := 'Seleccionando y Deseleccionado';
					Texto[01] := ' Esta función nos sirve de gran utilidad. Es un complemento ';
					Texto[02] := ' para muchas otras funciones. Por ejemplo: Si cuando se e_  ';
					Texto[03] := ' jecuta el comando Copiar hay archivos insertados, estos    ';
					Texto[04] := ' son los que se copia. Esta es realmente una buena manera   ';
					Texto[05] := ' selección.                                                 ';
					Texto[06] := '                                                            ';
					Texto[07] := ' Ubicación en Menú: Comandos/Seleccionar Archivos           ';
					Texto[08] := ' Tecla rápida     : [+]                                     ';
					Texto[09] := ' Ubicación en Menú: Comandos/Deseleccionar Archivos         ';
					Texto[10] := ' Tecla rápida     : [-]                                     ';
					Texto[11] := '                                                            ';
					Texto[12] := ' Para seleccionar o deseleccionar un sólo archivos podemos  ';
					Texto[13] := ' usar la tecla [INSERT], lo cual hace las cosas aún más fá_ ';
					Texto[14] := ' ciles.                                                     ';
					Texto[15] := '                                                            ';
				End;
		  17: Begin
					Maximo    := 10;
					Titulo    := 'Invirtiendo selección';
					Texto[01] := ' Esto se usa para invertir la selección hecha (Ya sea con   ';
					Texto[02] := ' [INSERT] o con SELECCIONAR).                               ';
					Texto[03] := '                                                            ';
					Texto[04] := ' Ubicación en Menú: Comandos/Invertir                       ';
					Texto[05] := ' Tecla rápida     : [*] (Gris)                              ';
					Texto[06] := '                                                            ';
					Texto[07] := ' Es muy útil. Supongamos que queremos seleccionar todos los ';
					Texto[08] := ' archivos menos uno. Entonces seleccionamos ese con la te_  ';
					Texto[09] := ' cla [INSERT] y luego invertimos con  [*]                   ';
					Texto[10] := '                                                            ';
				End;
		  18: Begin
					Maximo    := 16;
					Titulo    := 'Cambiando el Nº de Paneles';
					Texto[01] := ' Esta función, que usará para configurar el EF a gusto, es  ';
					Texto[02] := ' como todas las otras, muy simple.                          ';
					Texto[03] := '                                                            ';
					Texto[04] := ' Ubicación en Menú: Opciones/Número de Paneles              ';
					Texto[05] := ' Tecla rápida     : [ALT] + [F1]                            ';
					Texto[06] := '                                                            ';
					Texto[07] := ' Sólo debemos pulsar en Nº de Paneles que queremos, hasta 4 ';
					Texto[08] := ' claro. Cada modo, 1, 2, 3 o 4, le servirá para un uso di_  ';
					Texto[09] := ' ferente.                                                   ';
					Texto[10] := '                                                            ';
					Texto[11] := ' Por ejemplo, quizás 4 Paneles le resulten engorrosos para  ';
					Texto[12] := ' navegar por los Directorios, pero es una opción muy útil   ';
					Texto[13] := ' en el momento de hacer trabajos con varias unidades.       ';
					Texto[14] := ' Usted, después de ver cada modo, podrá decidir cuál le re_ ';
					Texto[15] := ' sultara más provechoso para su trabajo.                    ';
					Texto[16] := '                                                            ';
				End;
		  19: Begin
					Maximo    := 19;
					Titulo    := 'Viendo y Cambiando Fecha y Hora';
					Texto[01] := ' Esta atrasado el reloj del sistema ??                      ';
					Texto[02] := ' No se preocupe, aquí tiene esta función para ponerlo en    ';
					Texto[03] := ' hora.                                                      ';
					Texto[04] := '                                                            ';
					Texto[05] := ' Ubicación en Menú: Opciones/Fecha∙Hora                     ';
					Texto[06] := ' Tecla rápida     : [ALT] + [F2]                            ';
					Texto[07] := '                                                            ';
					Texto[08] := ' Allí podremos solo ver la Fecha y Hora sin hacer nada, o   ';
					Texto[09] := ' si queremos la podemos cambiar, pulsando [ENTER]           ';
					Texto[10] := '                                                            ';
					Texto[11] := ' Si pulsamos [ENTER] para cambiarlo, tendremos que ingresar ';
					Texto[12] := ' una nueva Fecha y Hora (Desde el año hasta los segundos).  ';
					Texto[13] := '                                                            ';
					Texto[14] := ' Por ahí le parece feo tener que ingresar tantos valores,   ';
					Texto[15] := ' si solo quiere cambiar por ejemplo los Minutos. No se pre_ ';
					Texto[16] := ' ocupe, el valor de la Fecha y Hora actual ya estará ingre_ ';
					Texto[17] := ' sado, y si por ejemplo no queremos cambiar el año, sólo    ';
					Texto[18] := ' pulsamos [ENTER] y vamos al ítem siguiente.                ';
					Texto[19] := '                                                            ';
				End;
		  20: Begin
					Maximo    := 11;
					Titulo    := 'Viendo la pantalla del DOS';
					Texto[01] := ' Supongamos que corremos un programa desde el EF. Cuando el ';
					Texto[02] := ' programa termina deja un mensaje, pero no lo podemos ver   ';
					Texto[03] := ' porque ya esta la pantalla del EF. Entonces ahí, entra en  ';
					Texto[04] := ' uso esta función.                                          ';
					Texto[05] := '                                                            ';
					Texto[06] := ' Ubicación en Menú: Opciones/Pantalla DOS                   ';
					Texto[07] := ' Tecla rápida     : [ALT] + [F3]                            ';
					Texto[08] := '                                                            ';
					Texto[09] := ' Allí podremos ver absolutamente todo lo que quedó en la    ';
					Texto[10] := ' pantalla de trabajo del DOS.                               ';
					Texto[11] := '                                                            ';
				End;
		  21: Begin
					Maximo    := 14;
					Titulo    := 'Seleccionando un Editor Externo';
					Texto[01] := ' Como dice en la página 7 (Editando archivos), se necesita  ';
					Texto[02] := ' seleccionar un Editor para los archivos. Esta es la fun_   ';
					Texto[03] := ' ción indicada para eso.                                    ';
					Texto[04] := '                                                            ';
					Texto[05] := ' Ubicación en Menú: Opciones/Editor                         ';
					Texto[06] := ' Tecla rápida     : No tiene (Se debe acceder desde Menú)   ';
					Texto[07] := '                                                            ';
					Texto[08] := ' Tendremos que ingresar el nombre del archivo ejecutable    ';
					Texto[09] := ' completo, y la ruta donde se encuentra. Por ejemplo:       ';
					Texto[10] := '                                                            ';
					Texto[11] := ' "C:\DOS\edit.com"                                          ';
					Texto[12] := '  └─────┘└──────┘                                           ';
					Texto[13] := '   RUTA   NOMBRE                                            ';
					Texto[14] := '                                                            ';
				End;
		  22: Begin
					Maximo    := 21;
					Titulo    := 'Configurando y activando el PP';
					Texto[01] := ' Desde ahora PP = Protector de Pantallas.                   ';
					Texto[02] := ' El Protector de Pantallas sirve para cuidar su monitor. Es ';
					Texto[03] := ' casi imprescindible tener uno cargado en memoria. Pero no  ';
					Texto[04] := ' se preocupe que EF ya trae uno incluído.                   ';
					Texto[05] := '                                                            ';
					Texto[06] := ' Ubicación en Menú: Opciones/Protector de Pantallas         ';
					Texto[07] := ' Tecla rápida     : No tiene.                               ';
					Texto[08] := '                                                            ';
					Texto[09] := ' Esta opción le servirá para configurar el PP, ingresando   ';
					Texto[10] := ' la cantidad de minutos que deben pasar sin que se toque    ';
					Texto[11] := ' una tecla para que se active. Le recomiendo 1 o 2.         ';
					Texto[12] := '                                                            ';
					Texto[13] := ' Supongamos que usted ya sabe que se va a ir, pero no sabe  ';
					Texto[14] := ' si vuelve en 2 minutos o en una hora. Entonces use:        ';
					Texto[15] := '                                                            ';
					Texto[16] := ' Ubicación en Menú: Opciones/Activar PP                     ';
					Texto[17] := ' Tecla rápida     : [ALT] + [F10]                           ';
					Texto[18] := '                                                            ';
					Texto[19] := ' Entonces el PP se activará de inmediato. Pruebelo la 1era  ';
					Texto[20] := ' vez para conocerlo.                                        ';
					Texto[21] := '                                                            ';
				End;
		  23: Begin
					Maximo    := 14;
					Titulo    := 'Grabando la Configuración de EF';
					Texto[01] := ' Esto lo utilizará al principio de tener EF. Sirve para     ';
					Texto[02] := ' guardar todos los parámetros que usted definió usando las  ';
					Texto[03] := ' opciones anteriormente descriptas.                         ';
					Texto[04] := '                                                            ';
					Texto[05] := ' Ubicación en Menú: Opciones/Grabar Configuración           ';
					Texto[06] := ' Tecla rápida     : [ALT] + [F4]                            ';
					Texto[07] := '                                                            ';
					Texto[08] := ' Pro ejemplo, la 1era vez que usá EF, decide ponerlo en mo_ ';
					Texto[09] := ' do de 3 Paneles, con el PP en 2 minutos, y los 3 Paneles   ';
					Texto[10] := ' situados en el directorio raíz de su disco rígido.         ';
					Texto[11] := '                                                            ';
					Texto[12] := ' Entonces es cuando usa esta función para que cada vez que  ';
					Texto[13] := ' EF arranque, se inicializen los valores de ese modo.       ';
					Texto[14] := '                                                            ';
				End;
		  24: Begin
					Maximo    := 12;
					Titulo    := 'Viendo los Códigos ASCII';
					Texto[01] := ' Esta función es de utilidad para ese momento en que no se  ';
					Texto[02] := ' puede acordar con que era que se hacía ese caracter "º", o ';
					Texto[03] := ' cualquier otro.                                            ';
					Texto[04] := '                                                            ';
					Texto[06] := ' Ubicación en Menú: Opciones/Códigos ASCII                  ';
					Texto[07] := ' Tecla rápida     : [ALT] + [F5]                            ';
					Texto[08] := '                                                            ';
					Texto[09] := ' Una vez allí use [ESC] para salir, o la [BARRA] para cam_  ';
					Texto[10] := ' biar entre los códigos normales (1..128) y extendidos (129 ';
					Texto[11] := ' ..255)                                                     ';
					Texto[12] := '                                                            ';
				End;
		  25: Begin
					Maximo    := 6;
					Titulo    := 'Usando la Calculadora Ef_Calc';
					Texto[01] := ' Esta es una calculadora muy útil en muchos aspectos. Desde ';
					Texto[02] := ' una común y sencilla cuenta, hasta ver el valor de un Có_  ';
					Texto[03] := ' digo ASCII de Hexadecimal.                                 ';
					Texto[04] := '                                                            ';
					Texto[05] := ' Ubicación en Menú: Opciones/Grabar Configuración           ';
					Texto[06] := ' Tecla rápida     : [ALT] + [F6]                            ';
				End;
			26: Begin;
					 Contenido;
					 Pagina := 0;
					 DevLis := 27;
				 End;
			27: Begin
					 DevLis := 27;
					 Pagina := 0;
				 End;
		End;

		IF Pagina <> 0 Then DevLis := ListadoAyuda (Texto, Pagina, Titulo, Maximo);
	Until DevLis = 27;

	LimpiarVentana;
	RecuperaCursor;
	IF MHora Then Proc2 := MuestraHora;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                            .Indice.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Function Indice : Integer;
Var
	Texto : T_TextoAyuda;
	Dev   : Integer;

Begin
	Texto[01] := '  1 -=- El entorno de Easy∙File v1.5                        ';
	Texto[02] := '  2 -=- Cambiando la Ruta de un Panel                       ';
	Texto[03] := '  3 -=- Fijando el orden de los archivos en los listados    ';
	Texto[04] := '  4 -=- Definiendo los Filtros para los listados            ';
	Texto[05] := '  5 -=- Cambiando la Unidad de Disco de un Panel            ';
	Texto[06] := '  6 -=- Viendo archivos con EF_Ver v1.0                     ';
	Texto[07] := '  7 -=- Editando archivos                                   ';
	Texto[08] := '  8 -=- Moviendo archivos dentro de una Unidad              ';
	Texto[09] := '  9 -=- Copiando archivos/directorios                       ';
	Texto[10] := ' 10 -=- Renombrando archivos/directorios                    ';
	Texto[11] := ' 11 -=- Creando Sub-Directorios                             ';
	Texto[12] := ' 12 -=- Borrando archivos/directorios                       ';
	Texto[13] := ' 13 -=- Cambiando Atributos de un Archivo                   ';
	Texto[14] := ' 14 -=- Buscando archivos                                   ';
	Texto[15] := ' 15 -=- Comparando archivos                                 ';
	Texto[16] := ' 16 -=- Seleccionando y Desseleccionando                    ';
	Texto[17] := ' 17 -=- Invietiendo selección                               ';
	Texto[18] := ' 18 -=- Cambiando el número de Paneles                      ';
	Texto[19] := ' 19 -=- Viendo y modificando la Fecha/Hora del Sistema      ';
	Texto[20] := ' 20 -=- Viendo la pantalla del DOS                          ';
	Texto[21] := ' 21 -=- Seleccionando un Editor externo                     ';
	Texto[22] := ' 22 -=- Configurando y Activando el Protector de Pantallas  ';
	Texto[23] := ' 23 -=- Grabando la Configuración                           ';
	Texto[24] := ' 24 -=- Viendo la Tabla de Códigos ASCII                    ';
	Texto[25] := ' 25 -=- Usando la calculadora EF_Calc v1.0                  ';
	Texto[26] := ' 26 -=- Contenido de Ayuda                                  ';

	LimpiarVentana;
	Ventana (4, 8, 19, 71, 0, 3, 'Indice');
	RowCol  (17, 8, 0, 3, '╟──────────────────────────────────────────────────────────────');
	RowCol  (18, 8, 0, 3, '║ Pulse [ENTER] para acceder a un ítem. ');
	Dev := ListadoAyuda (Texto, 0, '', 26);
	Op  := 1;

	IF (Dev <> 26) and (Dev <> 27) Then
		Begin
			LimpiarVentana;
			Ventana (4, 8, 19, 71, 0, 3, 'Ayuda');
			RowCol  (17, 8, 0, 3, '╟──────────────────────────────────────────────────────────────');
			RowCol  (3, 19, 0, 3, '┌─────────────────────────────────────────────────┐');
			RowCol  (4, 19, 0, 3, '╡                                                 ╞');
			RowCol  (5, 19, 0, 3, '┴─────────────────────────────────────────────────┴');
		End;
	Indice := Dev;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .AcercaDe.                            ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure AcercaDe;
Begin
	Ventana (4, 10, 19, 70, 0, 3, ' Acerda de ...');

	RowCol  (6,  12, 14, 3, 'Easy∙File v1.5 VERSION SHAREWARE');
	RowCol  (8,  12, 0,  3, 'Autor... Mariano Nicolás Birnios');
	RowCol  (9,  12, 0,  3, 'Fecha... Jueves 18 de Enero de 1996');
	RowCol  (10, 12, 0,  3, 'Hora.... 3:44:41');
	RowCol  (11, 12, 0,  3, 'Origen.. ARGENTINA');
	RowCol  (13, 12, 0,  3, 'Esta versión de EF esta dedicada a toda mi familia y ami_');
	RowCol  (14, 12, 0,  3, 'gos, pero especialmente a mi Abuelo BENITO.');
	RowCol  (15, 12, 0,  3, 'Agradezco  inmensamente a  todos aquellos  que de  alguna');
	RowCol  (16, 12, 0,  3, 'forma (quizás sin saberlo) ayudaron a que yo  pueda hacer');
	RowCol  (17, 12, 0,  3, 'este programa. Muchas gracias !');
	RowCol  (18, 12, 0,  3, '                                     El autor, yo.');

	Pause;
	LBuffer;
	LimpiarVentana;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{│▒▒▒▌                          .Contenido.                           ▐▒▒▒│}
{│░░▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░│}
{╘════════════════════════════════════════════════════════════════════════╛}
Procedure Contenido;
Var
	Texto  : T_TextoAyuda;
	NCont  : Byte;
	Maximo : Byte;
	Titulo : String;
Begin
	Ventana (4, 8, 19, 71, 0, 3, 'Contenido');

	Repeat
		Texto[01] := ' -=- Requerimientos                                      ';
		Texto[02] := ' -=- Limitaciones                                        ';
		Texto[03] := ' -=- Nota a los autores de Soft/Share de Argentina       ';
		Texto[04] := ' -=- Agradecimientos especiales                          ';
		Texto[05] := ' -=- Registración a Easy ∙ File                          ';
		Texto[06] := ' -=- Notas del autor (Yo)                                ';

		RowCol  (3, 23, 0, 3, '                                                 ');
		RowCol  (4, 22, 0, 3, '╞════════════════════════════════════════════════');
		RowCol  (5, 23, 0, 3, '────────────────────────────────────────────────');
		RowCol  (17, 8, 0, 3, '╟──────────────────────────────────────────────────────────────');
		RowCol  (18, 8, 0, 3, '║ Pulse [ENTER] para acceder a un ítem.                        ');
		NCont := ListadoAyuda (Texto, 0, '', 6);
		Op    := 1;

		IF NCont = 27 Then
			Begin
				LimpiarVentana;
				RecuperaCursor;
				IF MHora Then Proc2 := MuestraHora;
				Exit;
			End;

		RowCol  (17, 8, 0, 3, '╟──────────────────────────────────────────────────────────────');
		RowCol  (3, 23, 0, 3, '┌──────────────────────────────────────────────┐');
		RowCol  (4, 23, 0, 3, '╡                                              ╞');
		RowCol  (5, 23, 0, 3, '┴──────────────────────────────────────────────┴');

		Case NCont of
			1: Begin
					Maximo    := 18;
					Titulo    := 'Requerimientos';
					Texto[01] := ' Muy pocos.                                              ';
					Texto[02] := '                                                         ';
					Texto[03] := ' ∙ PC o compatible con DOS                               ';
					Texto[04] := ' ∙ Cualquier Monitor con Modo de 80x25                   ';
					Texto[05] := ' ∙ 350 KBytes de espacio en disco                        ';
					Texto[06] := ' ∙ Disco rígido recomendado                              ';
					Texto[07] := ' ∙ 450 KBytes de Memoria Convencional libres para correr ';
					Texto[08] := '   bien (Funciona con menos  memoria pero  tiende a tra_ ';
					Texto[09] := '   barse).                                                ';
					Texto[10] := '                                                         ';
					Texto[11] := ' De todas maneras no se asegura su funcionamiento o no,  ';
					Texto[12] := ' en otro tipo de PCs. El Easy ∙ File fue desarrollado y  ';
					Texto[13] := ' probado en:                                             ';
					Texto[14] := '                                                         ';
					Texto[15] := ' ∙ PC 486 DX                                             ';
					Texto[16] := ' ∙ Monitor VGA                                           ';
					Texto[17] := ' ∙ Mucho espacio libre en disco                          ';
					Texto[18] := ' ∙ Disco rígido                                          ';
					Texto[19] := ' ∙ Más de 500 KBytes de memoria convencional libre       ';
					Texto[20] := '                                                         ';
				End;
			2: Begin
					Maximo    := 6;
					Titulo    := 'Limitaciones';
					Texto[01] := ' Muy pocas también                                       ';
					Texto[02] := '                                                         ';
					Texto[03] := ' ∙ EF soporta hasta 4 Paneles.                           ';
					Texto[04] := ' ∙ El Máximo de archivos de un Directorio: 650           ';
					Texto[05] := ' ∙ El EF_Ver v1.0 no soporta busqueda en Modo Normal     ';
					Texto[06] := '   y Hexadecimal                                         ';
				End;
			3: Begin
					Maximo    := 25;
					Titulo    := 'Nota a los autores de ...';
					Texto[01] := ' La computación en Argentina está creciendo. Pero falta  ';
					Texto[02] := ' mucho en varios aspectos. Por ejemplo, el del desarro_  ';
					Texto[03] := ' llo de Software o Shareware.                            ';
					Texto[04] := '                                                         ';
					Texto[05] := ' A todos aquellos que en este momento están desarrollan_ ';
					Texto[06] := ' do algo, les digo que no se frustren al ver programas   ';
					Texto[07] := ' de otros lados que son  mejores que  los suyos,  porque ';
					Texto[08] := ' ellos también tuvieron un principio.                    ';
					Texto[09] := '                                                         ';
					Texto[10] := ' Yo mismo, al ver que otros programas similares (Muy co_ ';
					Texto[11] := ' nocidos) tenían quizás mil cosas mejores que el EF, me  ';
					Texto[12] := ' frustraba y quería abandonar el proyecto. Pero ahora    ';
					Texto[13] := ' que lo terminé, estoy orgulloso de mi obra.             ';
					Texto[14] := '                                                         ';
					Texto[15] := ' Además ahora, que ya logré algo, tengo el camino más a_ ';
					Texto[16] := ' bierto para ponerme a la par de esos otros programas.   ';
					Texto[17] := '                                                         ';
					Texto[18] := ' Y finalmente para aquellos que no están desarrollando   ';
					Texto[19] := ' nada porque piensan que no pueden competir, Anímense y  ';
					Texto[20] := ' háganlo! Que por algo se empieza !                      ';
					Texto[21] := '                                                         ';
					Texto[22] := '                           Mariano Nicolás Birnios       ';
					Texto[23] := '                                                         ';
					Texto[24] := '                                          10/01/96       ';
					Texto[25] := '                                                         ';
				End;
			4: Begin
					Maximo    := 14;
					Titulo    := 'Agradecimientos especiales';
					Texto[01] := ' Agradezco a todos los que ayudaron, dando sus críticas  ';
					Texto[02] := ' y opiniones, de buena fé.                               ';
					Texto[03] := ' Entre los que conozco y puedo nombrar estan:            ';
					Texto[04] := '                                                         ';
					Texto[05] := '  ∙ Mi hermano Baltazar                                  ';
					Texto[06] := '  ∙ Mis primos Fabián y Silvia                           ';
					Texto[07] := '  ∙ Mis amigos Beto, Martín y Diego                      ';
					Texto[08] := '  ∙ Y por adelantado a todos los usuarios de BBS que me  ';
					Texto[09] := '    darán su opinión.                                    ';
					Texto[10] := '                                                         ';
					Texto[11] := ' Cuando alguien me avise de un Bug, o me envíe sus suge_ ';
					Texto[12] := ' rencias e ideas, se lo voy agradecer y quedará grabado  ';
					Texto[13] := ' aquí.                                                   ';
					Texto[14] := '                                                         ';
				End;
			5: Begin
					Maximo    := 42;
					Titulo    := 'Registración a EF';
					Texto[01] := ' Easy ∙ File v1.5 es Shareware. Este es un concepto que  ';
					Texto[02] := ' quiere decir Compartir. Mi programa llega a ustedes en  ';
					Texto[03] := ' forma gratis (O con un precio muy chico), para que lo   ';
					Texto[04] := ' prueben y usen.                                         ';
					Texto[05] := '                                                         ';
					Texto[06] := ' Se supone que si les gusto, y desean guardarlo, deben   ';
					Texto[07] := ' pagar una registración al mismo.                        ';
					Texto[08] := '                                                         ';
					Texto[09] := ' No se asuste, EF no es caro. Hasta puede ser muy bara_  ';
					Texto[10] := ' to. El precio de la registración es de 10 pesos.        ';
					Texto[11] := '                                                         ';
					Texto[12] := ' Ahora bien, usted dirá:                                 ';
					Texto[13] := '                                                         ';
					Texto[14] := '   ∙ Y para que me debo registrar ?                      ';
					Texto[15] := '   ∙ Que ventajas obtengo ?                              ';
					Texto[16] := '                                                         ';
					Texto[17] := ' Cuando se registre se le enviará un disquette (En el    ';
					Texto[18] := ' formato que usted especifique) con la versión original  ';
					Texto[19] := ' del programa, además tendra otros beneficios:           ';
					Texto[20] := '                                                         ';
					Texto[21] := '   ∙ Actualizaciones de versión por un precio módico.    ';
					Texto[22] := '   ∙ Obviamente no aparecerá el cartelito de la entrada. ';
					Texto[23] := '   ∙ Estara contriubuyendo al desarrollo del Software en ';
					Texto[24] := '     Argentina.                                          ';
					Texto[25] := '   ∙ Se le dará el programa en un disquette (3½ o 5¼),   ';
					Texto[26] := '     que podrá utilizar de resguardo.                    ';
					Texto[27] := '   ∙ Tendrá soporte telefónico ante cualquier problema   ';
					Texto[28] := '     conmigo.                                            ';
					Texto[29] := '                                                         ';
					Texto[30] := ' De todas maneras si no desea registrarse puede usar EF, ';
					Texto[31] := ' (Versión Shareware), pero claro que todo tipo de aporte ';
					Texto[32] := ' será bienvenido, ya sea de 1 peso, o contribuciones al  ';
					Texto[33] := ' desarrollo del programa (Críticas y Sugerencias).       ';
					Texto[34] := '                                                         ';
					Texto[35] := ' Para registrarse imprima (o copie a mano) el archivo    ';
					Texto[36] := ' registro.txt y envíelo a la siguiente dirección:        ';
					Texto[37] := '                                                         ';
					Texto[38] := '    Mariano Nicolás Birnios                              ';
					Texto[39] := '    San Juan 2190                                        ';
					Texto[40] := '    Capital Federal (1232)                               ';
					Texto[41] := '    República Argentina                                  ';
					Texto[42] := '                                                         ';
				End;
			6: Begin
					Maximo    := 9;
					Titulo    := 'Notas del autor (Yo)';
					Texto[01] := ' Easy ∙ File está hecho con mucho esfuerzo, trabajo y    ';
					Texto[02] := ' amor. Por eso espero que les guste y que lo usen.       ';
					Texto[03] := '                                                         ';
					Texto[04] := ' Sin más, me despido hasta la próxima versión de EF ...  ';
					Texto[05] := '                                                         ';
					Texto[06] := '                         Mariano Nicolás Birnios         ';
					Texto[07] := '                                                         ';
					Texto[08] := '                                           11/01/96      ';
					Texto[09] := '                                                         ';
				End;
		End;

	   RowCol  (18, 8, 0, 3, '║ Pulse [ESC] para salir, o [ENTER] para volver ');
	Until ListadoAyuda (Texto, NCont, Titulo, Maximo + 1000) = 27;

	LimpiarVentana;
	RecuperaCursor;
	IF MHora Then Proc2 := MuestraHora;
End;

{╒════════════════════════════════════════════════════════════════════════╕}
{│▒▒▒▌                Cuerpo Principal del Programa                   ▐▒▒▒│}
{╘════════════════════════════════════════════════════════════════════════╛}
Begin
End.
