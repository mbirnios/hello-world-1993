Attribute VB_Name = "Modulo"
DefInt A-Z
Option Explicit
Option Base 1

Const NE = 15                           'Maximo de caracteres para el nombre del equipo
Global Const FondoOscuro = &H808080     'Fondo de la venatna
Global Const Azul = &HC00000
Global Const Rojo = &HFF
Global Const RojoO = &HC0

'T_Puesto: Guarda de adonde debe venir un equipo para estar en ese
'lugar, ya sea en octavos, cuartos, semi, tercero, o final.

Type T_Puesto
   Grupo    As Integer     'Numero de grupo del que debe venir
   Posicion As Integer     'Puesto necesario en el grupo para llegar
   ElimNro  As Integer     'Ganador del partido de Play-Off nro?
End Type


'T_Partido: Guarda todos los datos necesarios de un partido cualquiera

Type T_Partido
   Equipo(2)  As Integer       'Equipos que juegan
   Nombre(2)  As String * NE   'Nombre en string del equipo que juega
   Lugar      As String * 13   'Lugar del partido: Tolouse, Paris...
   Dia        As String * 4    'Dia
   Hora       As String * 5    'Hora
   Ganador    As Integer       'Numero de equipo ganador
   Puesto(2)  As T_Puesto      'Puesto del que debe venir
   Goles(2)   As Integer       'Goles de cada equipo
   Penales(2) As Integer       'Goles en penales (solo finales)
   Jugado     As Boolean       'Esta el partido jugado?
End Type


'T_Grupo: Guarda toda la informacion de los partidos de los grupos

Type T_Grupo
   PJugados   As Integer        'Partidos ya jugados del grupo
   Equipo(4)  As String * NE    'Equipos integrantes del grupo
   Partido(6) As T_Partido      'Datos de los partidos
   DefEmpate  As Boolean        'Se definieron los empates ya?
   Clasifs(2) As Integer        'Equipos que clasifican de c/grupo
End Type

'T_Tabla: Guarda la informacion de la tabla antes de mostrarla

Type T_Tabla
   Equipo As Integer             'Numero de equipo
   Clasif As Boolean             'Esta ya clasificado para los octavos?
   PTS    As Integer             'Puntos
   PJ     As Integer             'Partidos jugados
   G      As Integer             'Partidos ganados
   P      As Integer             'Partidos perdidos
   E      As Integer             'Partidos empatados
   GF     As Integer             'Goles a favor
   GC     As Integer             'Goles en contra
   DG     As Integer             'Diferencia de gol
End Type

'Para las estadisticas
Public Type T_EstatEquipo
   PJ As Integer
   G  As Integer
   P  As Integer
   E  As Integer
   GF As Integer
   GC As Integer
   DG As Integer
   PenSI As Integer
   PenNO As Integer
End Type

Global Tabla(8, 4) As T_Tabla
Global Grupo(8) As T_Grupo
Global Octavos(8) As T_Partido
Global Cuartos(4) As T_Partido
Global Semi(2) As T_Partido
Global Tercero As T_Partido
Global Final As T_Partido
Global NGrupo As Integer     'Numero de grupo actual

Global Const a = 1       'Constantes con los nombres de los grupos
Global Const B = 2
Global Const C = 3
Global Const D = 4
Global Const E = 5
Global Const F = 6
Global Const G = 7
Global Const H = 8

Global LetraGrupo(8) As String * 1 'Letras de c/grupo (A,B,C...)

Global Penales1, Penales2        'Para el frmEmpate de una de las finales
Global EEmpate1 As String * NE   'Equipos que empatan
Global EEmpate2 As String * NE   'Equipos que empatan
Global SinNombre As String * NE  'Cadena vacia para chequear resultados puestos
Global PriSeg(2) As String * 3   'Cadena 1ro o 2do


Declare Function sndplaysound Lib "winmm.dll" Alias "sndPlaySoundA" (ByVal lpszSoundName As String, ByVal uFlags As Long) As Long
Declare Function sndStopSound Lib "winmm.dll" Alias "sndPlaySoundA" (ByVal lpszSoundName As Long, ByVal uFlags As Long) As Long

' Constants para Sonido
Const SND_SYNC = (0)
Const SND_ASYNC = (1)
Const SND_NODEFAULT = (2)
Const SND_MEMORY = (4)
Const SND_LOOP = (8)
Const SND_NOSTOP = (16)

Public Sub AnalizarGanador(Partido As T_Partido)
   'Analiza el ganador entre dos equipo que disputan una final, en la
   'que no se puede empatar
   
   
   If Partido.Goles(1) > Partido.Goles(2) Then      'Si gano el 1...
      Partido.Ganador = 1
   Else
      If Partido.Goles(2) > Partido.Goles(1) Then   'Si gaon el 2...
         Partido.Ganador = 2
      Else                                  'Hubo empate
         EEmpate1 = Partido.Nombre(1)       'Paso los datos de los equipos
         EEmpate2 = Partido.Nombre(2)       'al form empate.
         
         frmEmpate.Show 1                   'Ingresa los datos
          
         Partido.Penales(1) = Penales1      'Guardo el resultado por
         Partido.Penales(2) = Penales2      'penales
         
         If Penales1 > Penales2 Then        'Defino el ganador por
            Partido.Ganador = 1             'penales
         Else
            Partido.Ganador = 2
         End If
      End If
   End If
End Sub


Private Sub CargarDatos()
   Dim i As Integer
   Dim j As Integer
   
   'Letras de los grupos
   
   For i = 1 To 8
      LetraGrupo(i) = Chr$(64 + i)
   Next i
       
   PriSeg(1) = "1ro"
   PriSeg(2) = "2do"
   
   'Goles de los partidos
   
   For i = 1 To 8
      For j = 1 To 6
         Grupo(i).Partido(j).Goles(1) = -1
         Grupo(i).Partido(j).Goles(2) = -1
      Next j
   Next i
   
   
   'Partidos de los grupos
   
   '==========
   ' Grupo "A"
   '==========
   Grupo(a).Equipo(1) = "Brasil"
   Grupo(a).Equipo(2) = "Escocia"
   Grupo(a).Equipo(3) = "Marruecos"
   Grupo(a).Equipo(4) = "Noruega"
   
   Grupo(a).Partido(1).Equipo(1) = 1
   Grupo(a).Partido(1).Equipo(2) = 2
   Grupo(a).Partido(1).Lugar = "Paris"
   Grupo(a).Partido(1).Dia = "10/6"
   Grupo(a).Partido(1).Hora = "12:30 hs"
   
   Grupo(a).Partido(2).Equipo(1) = 3
   Grupo(a).Partido(2).Equipo(2) = 4
   Grupo(a).Partido(2).Lugar = "Montpellier"
   Grupo(a).Partido(2).Dia = "10/6"
   Grupo(a).Partido(2).Hora = "16:00 hs"
   
   Grupo(a).Partido(3).Equipo(1) = 2
   Grupo(a).Partido(3).Equipo(2) = 4
   Grupo(a).Partido(3).Lugar = "Burdeos"
   Grupo(a).Partido(3).Dia = "16/6"
   Grupo(a).Partido(3).Hora = "12:30 hs"
   
   Grupo(a).Partido(4).Equipo(1) = 1
   Grupo(a).Partido(4).Equipo(2) = 3
   Grupo(a).Partido(4).Lugar = "Nantes"
   Grupo(a).Partido(4).Dia = "16/6"
   Grupo(a).Partido(4).Hora = "16:00 hs"
   
   Grupo(a).Partido(5).Equipo(1) = 1
   Grupo(a).Partido(5).Equipo(2) = 4
   Grupo(a).Partido(5).Lugar = "Marsella"
   Grupo(a).Partido(5).Dia = "23/6"
   Grupo(a).Partido(5).Hora = "16:00 hs"
   
   Grupo(a).Partido(6).Equipo(1) = 2
   Grupo(a).Partido(6).Equipo(2) = 3
   Grupo(a).Partido(6).Lugar = "Saint Ettiene"
   Grupo(a).Partido(6).Dia = "23/6"
   Grupo(a).Partido(6).Hora = "16:00 hs"

   '==========
   ' Grupo "B"
   '==========
   
   Grupo(B).Equipo(1) = "Italia"
   Grupo(B).Equipo(2) = "Chile"
   Grupo(B).Equipo(3) = "Camerún"
   Grupo(B).Equipo(4) = "Austria"
   
   Grupo(B).Partido(1).Equipo(1) = 3
   Grupo(B).Partido(1).Equipo(2) = 4
   Grupo(B).Partido(1).Lugar = "Burdeos"
   Grupo(B).Partido(1).Dia = "11/6"
   Grupo(B).Partido(1).Hora = "12:30"

   Grupo(B).Partido(2).Equipo(1) = 1
   Grupo(B).Partido(2).Equipo(2) = 2
   Grupo(B).Partido(2).Lugar = "Tolouse"
   Grupo(B).Partido(2).Dia = "11/6"
   Grupo(B).Partido(2).Hora = "16:00"

   Grupo(B).Partido(3).Equipo(1) = 2
   Grupo(B).Partido(3).Equipo(2) = 4
   Grupo(B).Partido(3).Lugar = "Saint Etienne"
   Grupo(B).Partido(3).Dia = "17/6"
   Grupo(B).Partido(3).Hora = "12:30"

   Grupo(B).Partido(4).Equipo(1) = 1
   Grupo(B).Partido(4).Equipo(2) = 3
   Grupo(B).Partido(4).Lugar = "Montpellier"
   Grupo(B).Partido(4).Dia = "17/6"
   Grupo(B).Partido(4).Hora = "16:00"

   Grupo(B).Partido(5).Equipo(1) = 1
   Grupo(B).Partido(5).Equipo(2) = 4
   Grupo(B).Partido(5).Lugar = "Paris"
   Grupo(B).Partido(5).Dia = "23/6"
   Grupo(B).Partido(5).Hora = "11:00"

   Grupo(B).Partido(6).Equipo(1) = 2
   Grupo(B).Partido(6).Equipo(2) = 3
   Grupo(B).Partido(6).Lugar = "Nantes"
   Grupo(B).Partido(6).Dia = "23/6"
   Grupo(B).Partido(6).Hora = "11:00"


   '==========
   ' Grupo "C"
   '==========
   
   Grupo(C).Equipo(1) = "Francia"
   Grupo(C).Equipo(2) = "Sudáfrica"
   Grupo(C).Equipo(3) = "A. Saudita"
   Grupo(C).Equipo(4) = "Dinamarca"
   
   Grupo(C).Partido(1).Equipo(1) = 3
   Grupo(C).Partido(1).Equipo(2) = 4
   Grupo(C).Partido(1).Lugar = "Lens"
   Grupo(C).Partido(1).Dia = "12/6"
   Grupo(C).Partido(1).Hora = "12:30"

   Grupo(C).Partido(2).Equipo(1) = 1
   Grupo(C).Partido(2).Equipo(2) = 2
   Grupo(C).Partido(2).Lugar = "Marsella"
   Grupo(C).Partido(2).Dia = "12/6"
   Grupo(C).Partido(2).Hora = "16:00"

   Grupo(C).Partido(3).Equipo(1) = 2
   Grupo(C).Partido(3).Equipo(2) = 4
   Grupo(C).Partido(3).Lugar = "Tolouse"
   Grupo(C).Partido(3).Dia = "18/6"
   Grupo(C).Partido(3).Hora = "12:30"

   Grupo(C).Partido(4).Equipo(1) = 1
   Grupo(C).Partido(4).Equipo(2) = 3
   Grupo(C).Partido(4).Lugar = "Paris"
   Grupo(C).Partido(4).Dia = "18/6"
   Grupo(C).Partido(4).Hora = "16:00"

   Grupo(C).Partido(5).Equipo(1) = 1
   Grupo(C).Partido(5).Equipo(2) = 4
   Grupo(C).Partido(5).Lugar = "Lyon"
   Grupo(C).Partido(5).Dia = "24/6"
   Grupo(C).Partido(5).Hora = "11:00"

   Grupo(C).Partido(6).Equipo(1) = 3
   Grupo(C).Partido(6).Equipo(2) = 2
   Grupo(C).Partido(6).Lugar = "Burdeos"
   Grupo(C).Partido(6).Dia = "24/6"
   Grupo(C).Partido(6).Hora = "11:00"



   '==========
   ' Grupo "D"
   '==========
   
   Grupo(D).Equipo(1) = "España"
   Grupo(D).Equipo(2) = "Nigeria"
   Grupo(D).Equipo(3) = "Paraguay"
   Grupo(D).Equipo(4) = "Bulgaria"
   
   Grupo(D).Partido(1).Equipo(1) = 3
   Grupo(D).Partido(1).Equipo(2) = 4
   Grupo(D).Partido(1).Lugar = "Montpellier"
   Grupo(D).Partido(1).Dia = "12/6"
   Grupo(D).Partido(1).Hora = "9:30"

   Grupo(D).Partido(2).Equipo(1) = 1
   Grupo(D).Partido(2).Equipo(2) = 2
   Grupo(D).Partido(2).Lugar = "Nantes"
   Grupo(D).Partido(2).Dia = "13/6"
   Grupo(D).Partido(2).Hora = "9:30"

   Grupo(D).Partido(3).Equipo(1) = 2
   Grupo(D).Partido(3).Equipo(2) = 4
   Grupo(D).Partido(3).Lugar = "Paris"
   Grupo(D).Partido(3).Dia = "19/6"
   Grupo(D).Partido(3).Hora = "12:30"

   Grupo(D).Partido(4).Equipo(1) = 1
   Grupo(D).Partido(4).Equipo(2) = 3
   Grupo(D).Partido(4).Lugar = "Saint Etienne"
   Grupo(D).Partido(4).Dia = "19/6"
   Grupo(D).Partido(4).Hora = "16:00"

   Grupo(D).Partido(5).Equipo(1) = 1
   Grupo(D).Partido(5).Equipo(2) = 4
   Grupo(D).Partido(5).Lugar = "Lens"
   Grupo(D).Partido(5).Dia = "24"
   Grupo(D).Partido(5).Hora = "11:00"

   Grupo(D).Partido(6).Equipo(1) = 2
   Grupo(D).Partido(6).Equipo(2) = 3
   Grupo(D).Partido(6).Lugar = "Tolouse"
   Grupo(D).Partido(6).Dia = "24/6"
   Grupo(D).Partido(6).Hora = "11:00"


   '==========
   ' Grupo "E"
   '==========
   
   Grupo(E).Equipo(1) = "Holanda"
   Grupo(E).Equipo(2) = "Bélgica"
   Grupo(E).Equipo(3) = "Corea del Sur"
   Grupo(E).Equipo(4) = "México"
   
   Grupo(E).Partido(1).Equipo(1) = 3
   Grupo(E).Partido(1).Equipo(2) = 4
   Grupo(E).Partido(1).Lugar = "Lyon"
   Grupo(E).Partido(1).Dia = "13/6"
   Grupo(E).Partido(1).Hora = "12:30"

   Grupo(E).Partido(2).Equipo(1) = 1
   Grupo(E).Partido(2).Equipo(2) = 2
   Grupo(E).Partido(2).Lugar = "Paris"
   Grupo(E).Partido(2).Dia = "13/6"
   Grupo(E).Partido(2).Hora = "16:00"

   Grupo(E).Partido(3).Equipo(1) = 2
   Grupo(E).Partido(3).Equipo(2) = 4
   Grupo(E).Partido(3).Lugar = "Burdeos"
   Grupo(E).Partido(3).Dia = "20/6"
   Grupo(E).Partido(3).Hora = "9:30"

   Grupo(E).Partido(4).Equipo(1) = 1
   Grupo(E).Partido(4).Equipo(2) = 3
   Grupo(E).Partido(4).Lugar = "Marsella"
   Grupo(E).Partido(4).Dia = "20/6"
   Grupo(E).Partido(4).Hora = "16:00"

   Grupo(E).Partido(5).Equipo(1) = 1
   Grupo(E).Partido(5).Equipo(2) = 4
   Grupo(E).Partido(5).Lugar = "Saint Etienne"
   Grupo(E).Partido(5).Dia = "25/6"
   Grupo(E).Partido(5).Hora = "16:00"

   Grupo(E).Partido(6).Equipo(1) = 2
   Grupo(E).Partido(6).Equipo(2) = 3
   Grupo(E).Partido(6).Lugar = "Paris"
   Grupo(E).Partido(6).Dia = "25/6"
   Grupo(E).Partido(6).Hora = "16:00"

   
   '==========
   ' Grupo "F"
   '==========
   
   Grupo(F).Equipo(1) = "Alemania"
   Grupo(F).Equipo(2) = "EEUU"
   Grupo(F).Equipo(3) = "Yugoslavia"
   Grupo(F).Equipo(4) = "Irán"
   
   Grupo(F).Partido(1).Equipo(1) = 3
   Grupo(F).Partido(1).Equipo(2) = 4
   Grupo(F).Partido(1).Lugar = "Saint Etienne"
   Grupo(F).Partido(1).Dia = "14/6"
   Grupo(F).Partido(1).Hora = "9:30"

   Grupo(F).Partido(2).Equipo(1) = 1
   Grupo(F).Partido(2).Equipo(2) = 2
   Grupo(F).Partido(2).Lugar = "Paris"
   Grupo(F).Partido(2).Dia = "15/6"
   Grupo(F).Partido(2).Hora = "16:00"

   Grupo(F).Partido(3).Equipo(1) = 1
   Grupo(F).Partido(3).Equipo(2) = 3
   Grupo(F).Partido(3).Lugar = "Lens"
   Grupo(F).Partido(3).Dia = "21/6"
   Grupo(F).Partido(3).Hora = "12:30"

   Grupo(F).Partido(4).Equipo(1) = 2
   Grupo(F).Partido(4).Equipo(2) = 4
   Grupo(F).Partido(4).Lugar = "Lyon"
   Grupo(F).Partido(4).Dia = "21/6"
   Grupo(F).Partido(4).Hora = "16:00"

   Grupo(F).Partido(5).Equipo(1) = 1
   Grupo(F).Partido(5).Equipo(2) = 4
   Grupo(F).Partido(5).Lugar = "Montpellier"
   Grupo(F).Partido(5).Dia = "25/6"
   Grupo(F).Partido(5).Hora = "16:00"

   Grupo(F).Partido(6).Equipo(1) = 2
   Grupo(F).Partido(6).Equipo(2) = 3
   Grupo(F).Partido(6).Lugar = "Nantes"
   Grupo(F).Partido(6).Dia = "25"
   Grupo(F).Partido(6).Hora = "16:00"


   '==========
   ' Grupo "G"
   '==========
   
   Grupo(G).Equipo(1) = "Rumania"
   Grupo(G).Equipo(2) = "Colombia"
   Grupo(G).Equipo(3) = "Inglaterra"
   Grupo(G).Equipo(4) = "Túnez"
   
   Grupo(G).Partido(1).Equipo(1) = 3
   Grupo(G).Partido(1).Equipo(2) = 4
   Grupo(G).Partido(1).Lugar = "Marsella"
   Grupo(G).Partido(1).Dia = "15/6"
   Grupo(G).Partido(1).Hora = "9:30"

   Grupo(G).Partido(2).Equipo(1) = 1
   Grupo(G).Partido(2).Equipo(2) = 2
   Grupo(G).Partido(2).Lugar = "Lyon"
   Grupo(G).Partido(2).Dia = "15/6"
   Grupo(G).Partido(2).Hora = "12:30"

   Grupo(G).Partido(3).Equipo(1) = 2
   Grupo(G).Partido(3).Equipo(2) = 4
   Grupo(G).Partido(3).Lugar = "Montpellier"
   Grupo(G).Partido(3).Dia = "22/6"
   Grupo(G).Partido(3).Hora = "12:30"

   Grupo(G).Partido(4).Equipo(1) = 1
   Grupo(G).Partido(4).Equipo(2) = 3
   Grupo(G).Partido(4).Lugar = "Tolouse"
   Grupo(G).Partido(4).Dia = "22/6"
   Grupo(G).Partido(4).Hora = "16:00"

   Grupo(G).Partido(5).Equipo(1) = 1
   Grupo(G).Partido(5).Equipo(2) = 4
   Grupo(G).Partido(5).Lugar = "Paris"
   Grupo(G).Partido(5).Dia = "26/6"
   Grupo(G).Partido(5).Hora = "12:30"

   Grupo(G).Partido(6).Equipo(1) = 2
   Grupo(G).Partido(6).Equipo(2) = 3
   Grupo(G).Partido(6).Lugar = "Lens"
   Grupo(G).Partido(6).Dia = "26/6"
   Grupo(G).Partido(6).Hora = "12:30"



   '==========
   ' Grupo "H"
   '==========
   
   Grupo(H).Equipo(1) = "Argentina"
   Grupo(H).Equipo(2) = "Japón"
   Grupo(H).Equipo(3) = "Jamaica"
   Grupo(H).Equipo(4) = "Croacia"
   
   Grupo(H).Partido(1).Equipo(1) = 1
   Grupo(H).Partido(1).Equipo(2) = 2
   Grupo(H).Partido(1).Lugar = "Tolouse"
   Grupo(H).Partido(1).Dia = "14/6"
   Grupo(H).Partido(1).Hora = "11:30"

   Grupo(H).Partido(2).Equipo(1) = 3
   Grupo(H).Partido(2).Equipo(2) = 4
   Grupo(H).Partido(2).Lugar = "Lens"
   Grupo(H).Partido(2).Dia = "14/6"
   Grupo(H).Partido(2).Hora = "16:00"

   Grupo(H).Partido(3).Equipo(1) = 2
   Grupo(H).Partido(3).Equipo(2) = 4
   Grupo(H).Partido(3).Lugar = "Nantes"
   Grupo(H).Partido(3).Dia = "20/6"
   Grupo(H).Partido(3).Hora = "12:30"

   Grupo(H).Partido(4).Equipo(1) = 1
   Grupo(H).Partido(4).Equipo(2) = 3
   Grupo(H).Partido(4).Lugar = "Paris"
   Grupo(H).Partido(4).Dia = "21/6"
   Grupo(H).Partido(4).Hora = "9:30"

   Grupo(H).Partido(5).Equipo(1) = 2
   Grupo(H).Partido(5).Equipo(2) = 3
   Grupo(H).Partido(5).Lugar = "Lyon"
   Grupo(H).Partido(5).Dia = "26/6"
   Grupo(H).Partido(5).Hora = "12:30"

   Grupo(H).Partido(6).Equipo(1) = 1
   Grupo(H).Partido(6).Equipo(2) = 4
   Grupo(H).Partido(6).Lugar = "Burdeos"
   Grupo(H).Partido(6).Dia = "26/6"
   Grupo(H).Partido(6).Hora = "12:30"
   
   'Informacion de los octavos de final
   
   Octavos(1).Puesto(1).Grupo = B
   Octavos(1).Puesto(1).Posicion = 1
   Octavos(1).Puesto(2).Grupo = a
   Octavos(1).Puesto(2).Posicion = 2
   Octavos(1).Lugar = "Marsella"
   Octavos(1).Dia = "27/6"
   Octavos(1).Hora = "11:30"
   
   Octavos(2).Puesto(1).Grupo = a
   Octavos(2).Puesto(1).Posicion = 1
   Octavos(2).Puesto(2).Grupo = B
   Octavos(2).Puesto(2).Posicion = 2
   Octavos(2).Lugar = "Paris"
   Octavos(2).Dia = "27/6"
   Octavos(2).Hora = "16:00"
   
   Octavos(3).Puesto(1).Grupo = C
   Octavos(3).Puesto(1).Posicion = 1
   Octavos(3).Puesto(2).Grupo = D
   Octavos(3).Puesto(2).Posicion = 2
   Octavos(3).Lugar = "Lens"
   Octavos(3).Dia = "28/6"
   Octavos(3).Hora = "11:30"
   
   Octavos(4).Puesto(1).Grupo = D
   Octavos(4).Puesto(1).Posicion = 1
   Octavos(4).Puesto(2).Grupo = C
   Octavos(4).Puesto(2).Posicion = 2
   Octavos(4).Lugar = "Paris"
   Octavos(4).Dia = "28/6"
   Octavos(4).Hora = "16:00"
   
   Octavos(5).Puesto(1).Grupo = F
   Octavos(5).Puesto(1).Posicion = 1
   Octavos(5).Puesto(2).Grupo = E
   Octavos(5).Puesto(2).Posicion = 2
   Octavos(5).Lugar = "Montpellier"
   Octavos(5).Dia = "29/6"
   Octavos(5).Hora = "11:30"
   
   Octavos(6).Puesto(1).Grupo = E
   Octavos(6).Puesto(1).Posicion = 1
   Octavos(6).Puesto(2).Grupo = F
   Octavos(6).Puesto(2).Posicion = 2
   Octavos(6).Lugar = "Tolouse"
   Octavos(6).Dia = "29/6"
   Octavos(6).Hora = "16:00"
   
   Octavos(7).Puesto(1).Grupo = G
   Octavos(7).Puesto(1).Posicion = 1
   Octavos(7).Puesto(2).Grupo = H
   Octavos(7).Puesto(2).Posicion = 2
   Octavos(7).Lugar = "Burdeos"
   Octavos(7).Dia = "30/6"
   Octavos(7).Hora = "11:30"
   
   Octavos(8).Puesto(1).Grupo = H
   Octavos(8).Puesto(1).Posicion = 1
   Octavos(8).Puesto(2).Grupo = G
   Octavos(8).Puesto(2).Posicion = 2
   Octavos(8).Lugar = "Saint Etienne"
   Octavos(8).Dia = "30/6"
   Octavos(8).Hora = "16:00"
   
   
   Cuartos(1).Puesto(1).ElimNro = 1
   Cuartos(1).Puesto(2).ElimNro = 3
   Cuartos(1).Lugar = "Paris"
   Cuartos(1).Dia = "3/7"
   Cuartos(1).Hora = "11:30"
   
   Cuartos(2).Puesto(1).ElimNro = 2
   Cuartos(2).Puesto(2).ElimNro = 4
   Cuartos(2).Lugar = "Nantes"
   Cuartos(2).Dia = "3/7"
   Cuartos(2).Hora = "16:00"
   
   Cuartos(3).Puesto(1).ElimNro = 5
   Cuartos(3).Puesto(2).ElimNro = 7
   Cuartos(3).Lugar = "Lyon"
   Cuartos(3).Dia = "4/7"
   Cuartos(3).Hora = "16:00"
   
   Cuartos(4).Puesto(1).ElimNro = 6
   Cuartos(4).Puesto(2).ElimNro = 8
   Cuartos(4).Lugar = "Marsella"
   Cuartos(4).Dia = "4/7"
   Cuartos(4).Hora = "11:30"
   
   Semi(1).Puesto(1).ElimNro = 1
   Semi(1).Puesto(2).ElimNro = 3
   Semi(1).Lugar = "Paris"
   Semi(1).Dia = "8/7"
   Semi(1).Hora = "16:00"
   
   Semi(2).Puesto(1).ElimNro = 2
   Semi(2).Puesto(2).ElimNro = 4
   Semi(2).Lugar = "Marsella"
   Semi(2).Dia = "7/7"
   Semi(2).Hora = "16:00"
   
   Tercero.Puesto(1).ElimNro = 1
   Tercero.Puesto(2).ElimNro = 2
   Tercero.Lugar = "Paris"
   Tercero.Dia = "11/7"
   Tercero.Hora = "16:00"

   Final.Puesto(1).ElimNro = 1
   Final.Puesto(2).ElimNro = 2
   Final.Lugar = "Paris"
   Final.Dia = "12/7"
   Final.Hora = "16:00"
End Sub

Public Sub CargarDatosArchivo()
   Dim P As Integer
   
   Open "grupos.dat" For Random As #1 Len = Len(Grupo(1))
      If LOF(1) <> 6672 Then
         Close #1
         Exit Sub
      End If
      
      For NGrupo = 1 To 8
         Get #1, , Grupo(NGrupo)
         frmResultados.CargarDatosGrupo
      Next NGrupo
   Close #1
   
   NGrupo = a
   frmResultados.CargarDatosGrupo
   
   Open "finales.dat" For Random As #1 Len = Len(Octavos(1))
      If LOF(1) <> 1712 Then
         Close #1
         Exit Sub
      End If
      
      For P = 1 To 8
         Get #1, , Octavos(P)
      Next P
      
      For P = 1 To 4
         Get #1, , Cuartos(P)
      Next P
      
      For P = 1 To 2
         Get #1, , Semi(P)
      Next P
      
      Get #1, , Tercero
      Get #1, , Final
   Close #1
End Sub
Public Sub CargarDatosOctavos()
   'Cargo en pantalla y en el vector todos los datos de los octavos de
   'final.
   Dim i As Integer
   
   For i = 1 To 8
      'En vector
      If Grupo(Octavos(i).Puesto(1).Grupo).PJugados = 6 Then
         Octavos(i).Nombre(1) = Grupo(Octavos(i).Puesto(1).Grupo).Equipo(Tabla(Octavos(i).Puesto(1).Grupo, Octavos(i).Puesto(1).Posicion).Equipo)
         Octavos(i).Equipo(1) = Tabla(Octavos(i).Puesto(1).Grupo, Octavos(i).Puesto(1).Posicion).Equipo
      End If
      
      If Grupo(Octavos(i).Puesto(2).Grupo).PJugados = 6 Then
         Octavos(i).Nombre(2) = Grupo(Octavos(i).Puesto(2).Grupo).Equipo(Tabla(Octavos(i).Puesto(2).Grupo, Octavos(i).Puesto(2).Posicion).Equipo)
         Octavos(i).Equipo(2) = Tabla(Octavos(i).Puesto(2).Grupo, Octavos(i).Puesto(2).Posicion).Equipo
      End If
      
      If (Octavos(i).Nombre(1) = SinNombre) Or (Octavos(i).Nombre(2) = SinNombre) Then
         DesHabilitarPartido i
      End If
      
      If Octavos(i).Equipo(1) = 0 Then Octavos(i).Nombre(1) = PriSeg(Octavos(i).Puesto(1).Posicion) + " Grupo " + LetraGrupo(Octavos(i).Puesto(1).Grupo)
      If Octavos(i).Equipo(2) = 0 Then Octavos(i).Nombre(2) = PriSeg(Octavos(i).Puesto(2).Posicion) + " Grupo " + LetraGrupo(Octavos(i).Puesto(2).Grupo)
   Next i
End Sub


Public Sub CargarDatosCuartos()
   'Cargo en pantalla y en el vector todos los datos de los cuartos de
   'final.
   Dim i As Integer
   
   For i = 1 To 4
      'En vector
      Cuartos(i).Nombre(1) = Octavos(Cuartos(i).Puesto(1).ElimNro).Nombre(Octavos(Cuartos(i).Puesto(1).ElimNro).Ganador)
      Cuartos(i).Nombre(2) = Octavos(Cuartos(i).Puesto(2).ElimNro).Nombre(Octavos(Cuartos(i).Puesto(2).ElimNro).Ganador)
      Cuartos(i).Equipo(1) = Octavos(Cuartos(i).Puesto(1).ElimNro).Ganador
      Cuartos(i).Equipo(2) = Octavos(Cuartos(i).Puesto(2).ElimNro).Ganador
      
      If Cuartos(i).Equipo(1) = 0 Then Cuartos(i).Nombre(1) = "Octavos " + Format$(Cuartos(i).Puesto(1).ElimNro)
      If Cuartos(i).Equipo(2) = 0 Then Cuartos(i).Nombre(2) = "Octavos " + Format$(Cuartos(i).Puesto(2).ElimNro)
   Next i
End Sub

Public Sub CargarDatosSemi()
   'Cargo en pantalla y en el vector todos los datos de la Semifinales
   Dim i As Integer
   
   For i = 1 To 2
      'En vector
      Semi(i).Nombre(1) = Cuartos(Semi(i).Puesto(1).ElimNro).Nombre(Cuartos(Semi(i).Puesto(1).ElimNro).Ganador)
      Semi(i).Nombre(2) = Cuartos(Semi(i).Puesto(2).ElimNro).Nombre(Cuartos(Semi(i).Puesto(2).ElimNro).Ganador)
      Semi(i).Equipo(1) = Cuartos(Cuartos(i).Puesto(1).ElimNro).Ganador
      Semi(i).Equipo(2) = Cuartos(Cuartos(i).Puesto(2).ElimNro).Ganador
      
      If Semi(i).Equipo(1) = 0 Then Semi(i).Nombre(1) = "Cuartos " + Format$(Semi(i).Puesto(1).ElimNro)
      If Semi(i).Equipo(2) = 0 Then Semi(i).Nombre(2) = "Cuartos " + Format$(Semi(i).Puesto(2).ElimNro)
   Next i
End Sub

Public Sub CargarDatosTercero()
   'Cargo en pantalla y en el vector todos los datos del tercer puesto
   Dim i As Integer
   Dim Ganador1, Ganador2
   
   Ganador1 = Semi(1).Ganador
   Ganador2 = Semi(2).Ganador
   
   'En vector, selecciono el perdedor
   
   If Ganador1 = 1 Then
      Tercero.Nombre(1) = Semi(Tercero.Puesto(1).ElimNro).Nombre(2)
      Tercero.Equipo(1) = 2
   ElseIf Ganador1 = 2 Then
      Tercero.Nombre(1) = Semi(Tercero.Puesto(1).ElimNro).Nombre(1)
      Tercero.Equipo(1) = 1
   End If
   
   If Ganador2 = 1 Then
      Tercero.Nombre(2) = Semi(Tercero.Puesto(2).ElimNro).Nombre(2)
      Tercero.Equipo(2) = 2
   ElseIf Ganador2 = 2 Then
      Tercero.Equipo(2) = 1
      Tercero.Nombre(2) = Semi(Tercero.Puesto(2).ElimNro).Nombre(1)
   End If
   
   'Si no se jugo, pongo el puesto necesario para llegar alli
   If Tercero.Equipo(1) = 0 Then Tercero.Nombre(1) = "Perd. Semi " + Format$(Tercero.Puesto(1).ElimNro)
   If Tercero.Equipo(2) = 0 Then Tercero.Nombre(2) = "Perd. Semi " + Format$(Tercero.Puesto(2).ElimNro)
End Sub

Public Sub CargarDatosFinal()
   'Cargo en pantalla y en el vector todos los datos de la final
   Dim i As Integer
   
   'En vector
   Final.Nombre(1) = Semi(Final.Puesto(1).ElimNro).Nombre(Semi(Final.Puesto(1).ElimNro).Ganador)
   Final.Nombre(2) = Semi(Final.Puesto(2).ElimNro).Nombre(Semi(Final.Puesto(2).ElimNro).Ganador)
   Final.Equipo(1) = Semi(Final.Puesto(1).ElimNro).Ganador
   Final.Equipo(2) = Semi(Final.Puesto(2).ElimNro).Ganador
   
   If Final.Equipo(1) = 0 Then Final.Nombre(1) = "Semifinal " + Format$(Final.Puesto(1).ElimNro)
   If Final.Equipo(2) = 0 Then Final.Nombre(2) = "Semifinal " + Format$(Final.Puesto(2).ElimNro)
End Sub

Public Sub DesHabilitarPartido(NroPartido As Integer)
   frmResultados.txtGoles(NroPartido * 2 - 1).Enabled = False
   frmResultados.txtGoles(NroPartido * 2).Enabled = False
   frmResultados.txtGoles(NroPartido * 2 - 1).BackColor = &HC0C0C0
   frmResultados.txtGoles(NroPartido * 2).BackColor = &HC0C0C0
End Sub


Public Sub GrabarDatosArchivo()
   Dim G, P As Integer
   
   Open "grupos.dat" For Random As #1 Len = Len(Grupo(1))
      For G = 1 To 8
         Put #1, , Grupo(G)
      Next G
   Close #1
   
   Open "finales.dat" For Random As #1 Len = Len(Octavos(1))
      For P = 1 To 8
         Put #1, , Octavos(P)
      Next P
      
      For P = 1 To 4
         Put #1, , Cuartos(P)
      Next P
      
      For P = 1 To 2
         Put #1, , Semi(P)
      Next P
      
      Put #1, , Tercero
      Put #1, , Final
   Close #1
End Sub

Public Sub HabilitarPartido(NroPartido As Integer)
   frmResultados.txtGoles(NroPartido * 2 - 1).Enabled = True
   frmResultados.txtGoles(NroPartido * 2).Enabled = True
   frmResultados.txtGoles(NroPartido * 2 - 1).BackColor = vbWindowBackground
   frmResultados.txtGoles(NroPartido * 2).BackColor = vbWindowBackground
End Sub

Sub Main()
   CargarDatos
   CargarDatosArchivo
   
   Load frmMenu
   Load frmResultados
   
   Musica
   
   Load frmFixture
   Load frmEstadisticas
   Load frmEstadios
   
   frmInicio.Hide
   
   frmFondo.Show
   frmMenu.Show
End Sub


Public Sub Musica()
   Dim rc
   
   rc = sndplaysound("musica.dat", SND_NODEFAULT + SND_ASYNC + SND_LOOP)
End Sub


