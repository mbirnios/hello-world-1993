VERSION 5.00
Begin VB.Form frmFixture 
   BorderStyle     =   0  'None
   Caption         =   "Form1"
   ClientHeight    =   7200
   ClientLeft      =   0
   ClientTop       =   0
   ClientWidth     =   9600
   LinkTopic       =   "Form1"
   Picture         =   "frmFixture.frx":0000
   ScaleHeight     =   7200
   ScaleWidth      =   9600
   ShowInTaskbar   =   0   'False
   StartUpPosition =   2  'CenterScreen
   Begin VB.Label lblCampeon 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "CAMPEON"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00404040&
      Height          =   165
      Left            =   7800
      TabIndex        =   30
      Top             =   4650
      Visible         =   0   'False
      Width           =   870
   End
   Begin VB.Label lblFinal 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "FINAL"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   150
      Index           =   2
      Left            =   6030
      TabIndex        =   29
      Top             =   4780
      Visible         =   0   'False
      Width           =   435
   End
   Begin VB.Label lblFinal 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "FINAL"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   150
      Index           =   1
      Left            =   6030
      TabIndex        =   28
      Top             =   4500
      Visible         =   0   'False
      Width           =   435
   End
   Begin VB.Label lblSemi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "SEMI"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   150
      Index           =   4
      Left            =   4140
      TabIndex        =   27
      Top             =   5940
      Visible         =   0   'False
      Width           =   375
   End
   Begin VB.Label lblSemi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "SEMI"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   150
      Index           =   3
      Left            =   4140
      TabIndex        =   26
      Top             =   5660
      Visible         =   0   'False
      Width           =   375
   End
   Begin VB.Label lblSemi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "SEMI"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   150
      Index           =   2
      Left            =   4140
      TabIndex        =   25
      Top             =   3600
      Visible         =   0   'False
      Width           =   375
   End
   Begin VB.Label lblSemi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "SEMI"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   150
      Index           =   1
      Left            =   4140
      TabIndex        =   24
      Top             =   3310
      Visible         =   0   'False
      Width           =   375
   End
   Begin VB.Label lblCuartos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "CUARTOS"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   150
      Index           =   8
      Left            =   2300
      TabIndex        =   23
      Top             =   6530
      Visible         =   0   'False
      Width           =   720
   End
   Begin VB.Label lblCuartos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "CUARTOS"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   150
      Index           =   7
      Left            =   2300
      TabIndex        =   22
      Top             =   6240
      Visible         =   0   'False
      Width           =   720
   End
   Begin VB.Label lblCuartos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "CUARTOS"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   150
      Index           =   6
      Left            =   2300
      TabIndex        =   21
      Top             =   5360
      Visible         =   0   'False
      Width           =   720
   End
   Begin VB.Label lblCuartos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "CUARTOS"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   150
      Index           =   5
      Left            =   2300
      TabIndex        =   20
      Top             =   5070
      Visible         =   0   'False
      Width           =   720
   End
   Begin VB.Label lblCuartos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "CUARTOS"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   150
      Index           =   4
      Left            =   2300
      TabIndex        =   19
      Top             =   4180
      Visible         =   0   'False
      Width           =   720
   End
   Begin VB.Label lblCuartos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "CUARTOS"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   150
      Index           =   3
      Left            =   2300
      TabIndex        =   18
      Top             =   3900
      Visible         =   0   'False
      Width           =   720
   End
   Begin VB.Label lblCuartos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "CUARTOS"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   150
      Index           =   2
      Left            =   2300
      TabIndex        =   17
      Top             =   3020
      Visible         =   0   'False
      Width           =   720
   End
   Begin VB.Label lblCuartos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "CUARTOS"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   150
      Index           =   1
      Left            =   2300
      TabIndex        =   16
      Top             =   2730
      Visible         =   0   'False
      Width           =   720
   End
   Begin VB.Label lblOctavos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "2do GRUPO 'G'"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808080&
      Height          =   150
      Index           =   16
      Left            =   450
      TabIndex        =   15
      Top             =   6810
      Visible         =   0   'False
      Width           =   1080
   End
   Begin VB.Label lblOctavos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "1ro GRUPO 'H'"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808080&
      Height          =   150
      Index           =   15
      Left            =   450
      TabIndex        =   14
      Top             =   6540
      Visible         =   0   'False
      Width           =   1035
   End
   Begin VB.Label lblOctavos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "2do GRUPO 'F'"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808080&
      Height          =   150
      Index           =   14
      Left            =   450
      TabIndex        =   13
      Top             =   6225
      Visible         =   0   'False
      Width           =   1065
   End
   Begin VB.Label lblOctavos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "1ro GRUPO 'E'"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808080&
      Height          =   150
      Index           =   13
      Left            =   450
      TabIndex        =   12
      Top             =   5955
      Visible         =   0   'False
      Width           =   1035
   End
   Begin VB.Label lblOctavos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "2do GRUPO 'C'"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808080&
      Height          =   150
      Index           =   12
      Left            =   450
      TabIndex        =   11
      Top             =   5640
      Visible         =   0   'False
      Width           =   1080
   End
   Begin VB.Label lblOctavos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "1ro GRUPO 'D'"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808080&
      Height          =   150
      Index           =   11
      Left            =   450
      TabIndex        =   10
      Top             =   5370
      Visible         =   0   'False
      Width           =   1050
   End
   Begin VB.Label lblOctavos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "2do GRUPO 'B'"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808080&
      Height          =   150
      Index           =   10
      Left            =   450
      TabIndex        =   9
      Top             =   5055
      Visible         =   0   'False
      Width           =   1080
   End
   Begin VB.Label lblOctavos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "1ro GRUPO 'A''"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808080&
      Height          =   150
      Index           =   9
      Left            =   450
      TabIndex        =   8
      Top             =   4785
      Visible         =   0   'False
      Width           =   1095
   End
   Begin VB.Label lblOctavos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "2do GRUPO 'H'"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808080&
      Height          =   150
      Index           =   8
      Left            =   450
      TabIndex        =   7
      Top             =   4470
      Visible         =   0   'False
      Width           =   1065
   End
   Begin VB.Label lblOctavos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "1ro GRUPO 'G'"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808080&
      Height          =   150
      Index           =   7
      Left            =   450
      TabIndex        =   6
      Top             =   4200
      Visible         =   0   'False
      Width           =   1050
   End
   Begin VB.Label lblOctavos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "2do GRUPO 'E'"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808080&
      Height          =   150
      Index           =   6
      Left            =   450
      TabIndex        =   5
      Top             =   3885
      Visible         =   0   'False
      Width           =   1065
   End
   Begin VB.Label lblOctavos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "1ro GRUPO 'F'"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808080&
      Height          =   150
      Index           =   5
      Left            =   450
      TabIndex        =   4
      Top             =   3615
      Visible         =   0   'False
      Width           =   1035
   End
   Begin VB.Label lblOctavos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "2do GRUPO 'D'"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808080&
      Height          =   150
      Index           =   4
      Left            =   450
      TabIndex        =   3
      Top             =   3300
      Visible         =   0   'False
      Width           =   1080
   End
   Begin VB.Label lblOctavos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "1ro GRUPO 'C'"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808080&
      Height          =   150
      Index           =   3
      Left            =   450
      TabIndex        =   2
      Top             =   3030
      Visible         =   0   'False
      Width           =   1050
   End
   Begin VB.Label lblOctavos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "2do GRUPO 'A'"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808080&
      Height          =   150
      Index           =   2
      Left            =   450
      TabIndex        =   1
      Top             =   2715
      Visible         =   0   'False
      Width           =   1080
   End
   Begin VB.Label lblOctavos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "1ro GRUPO 'B'"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808080&
      Height          =   150
      Index           =   1
      Left            =   450
      TabIndex        =   0
      Top             =   2445
      Visible         =   0   'False
      Width           =   1050
   End
   Begin VB.Image btnSalir 
      Height          =   375
      Left            =   8880
      Top             =   6840
      Width           =   615
   End
   Begin VB.Image imgFondoF 
      Height          =   5055
      Left            =   0
      Picture         =   "frmFixture.frx":1FF41
      Top             =   2160
      Visible         =   0   'False
      Width           =   9480
   End
   Begin VB.Image btnFinalesMasc 
      Height          =   660
      Left            =   3370
      Top             =   1480
      Width           =   2865
   End
   Begin VB.Image btnGruposMasc 
      Height          =   660
      Left            =   60
      Top             =   1480
      Width           =   2865
   End
   Begin VB.Image btnFinales 
      Height          =   660
      Left            =   3370
      Picture         =   "frmFixture.frx":34098
      Top             =   1480
      Visible         =   0   'False
      Width           =   2865
   End
   Begin VB.Image btnGrupos 
      Height          =   660
      Left            =   60
      Picture         =   "frmFixture.frx":35A19
      Top             =   1480
      Width           =   2865
   End
End
Attribute VB_Name = "frmFixture"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Option Explicit

Public Sub CargarFixture()
   If Grupo(B).PJugados = 6 Then lblOctavos(1) = UCase$(Grupo(B).Equipo(Tabla(B, 1).Equipo)): lblOctavos(1).ForeColor = RojoO
   If Grupo(a).PJugados = 6 Then lblOctavos(2) = UCase$(Grupo(a).Equipo(Tabla(a, 2).Equipo)): lblOctavos(2).ForeColor = RojoO

   If Grupo(C).PJugados = 6 Then lblOctavos(3) = UCase$(Grupo(C).Equipo(Tabla(C, 1).Equipo)): lblOctavos(3).ForeColor = RojoO
   If Grupo(D).PJugados = 6 Then lblOctavos(4) = UCase$(Grupo(D).Equipo(Tabla(D, 2).Equipo)): lblOctavos(4).ForeColor = RojoO

   If Grupo(F).PJugados = 6 Then lblOctavos(5) = UCase$(Grupo(F).Equipo(Tabla(F, 1).Equipo)): lblOctavos(5).ForeColor = RojoO
   If Grupo(E).PJugados = 6 Then lblOctavos(6) = UCase$(Grupo(E).Equipo(Tabla(E, 2).Equipo)): lblOctavos(6).ForeColor = RojoO

   If Grupo(G).PJugados = 6 Then lblOctavos(7) = UCase$(Grupo(G).Equipo(Tabla(G, 1).Equipo)): lblOctavos(7).ForeColor = RojoO
   If Grupo(H).PJugados = 6 Then lblOctavos(8) = UCase$(Grupo(H).Equipo(Tabla(H, 2).Equipo)): lblOctavos(8).ForeColor = RojoO

   If Grupo(a).PJugados = 6 Then lblOctavos(9) = UCase$(Grupo(a).Equipo(Tabla(a, 1).Equipo)): lblOctavos(9).ForeColor = RojoO
   If Grupo(B).PJugados = 6 Then lblOctavos(10) = UCase$(Grupo(B).Equipo(Tabla(B, 2).Equipo)): lblOctavos(10).ForeColor = RojoO

   If Grupo(D).PJugados = 6 Then lblOctavos(11) = UCase$(Grupo(D).Equipo(Tabla(D, 1).Equipo)): lblOctavos(11).ForeColor = RojoO
   If Grupo(C).PJugados = 6 Then lblOctavos(12) = UCase$(Grupo(C).Equipo(Tabla(C, 2).Equipo)): lblOctavos(12).ForeColor = RojoO

   If Grupo(E).PJugados = 6 Then lblOctavos(13) = UCase$(Grupo(E).Equipo(Tabla(E, 1).Equipo)): lblOctavos(13).ForeColor = RojoO
   If Grupo(F).PJugados = 6 Then lblOctavos(14) = UCase$(Grupo(F).Equipo(Tabla(F, 2).Equipo)): lblOctavos(14).ForeColor = RojoO

   If Grupo(H).PJugados = 6 Then lblOctavos(15) = UCase$(Grupo(H).Equipo(Tabla(H, 1).Equipo)): lblOctavos(15).ForeColor = RojoO
   If Grupo(G).PJugados = 6 Then lblOctavos(16) = UCase$(Grupo(G).Equipo(Tabla(G, 2).Equipo)): lblOctavos(16).ForeColor = RojoO
   
   lblCuartos(1) = UCase$(Octavos(1).Nombre(Octavos(1).Ganador))
   lblCuartos(2) = UCase$(Octavos(3).Nombre(Octavos(3).Ganador))
   lblCuartos(3) = UCase$(Octavos(5).Nombre(Octavos(5).Ganador))
   lblCuartos(4) = UCase$(Octavos(7).Nombre(Octavos(7).Ganador))
   lblCuartos(5) = UCase$(Octavos(2).Nombre(Octavos(2).Ganador))
   lblCuartos(6) = UCase$(Octavos(4).Nombre(Octavos(4).Ganador))
   lblCuartos(7) = UCase$(Octavos(6).Nombre(Octavos(6).Ganador))
   lblCuartos(8) = UCase$(Octavos(8).Nombre(Octavos(8).Ganador))
   
   lblSemi(1) = UCase$(Cuartos(1).Nombre(Cuartos(1).Ganador))
   lblSemi(2) = UCase$(Cuartos(3).Nombre(Cuartos(3).Ganador))
   lblSemi(3) = UCase$(Cuartos(2).Nombre(Cuartos(2).Ganador))
   lblSemi(4) = UCase$(Cuartos(4).Nombre(Cuartos(4).Ganador))

   lblFinal(1) = UCase$(Semi(1).Nombre(Semi(1).Ganador))
   lblFinal(2) = UCase$(Semi(2).Nombre(Semi(2).Ganador))
   
   lblCampeon = UCase$(Final.Nombre(Final.Ganador))
End Sub

Private Sub btnFinalesMasc_Click()
   Dim i As Integer
   
   btnGrupos.Visible = False
   btnFinales.Visible = True
   imgFondoF.Visible = True
   
   CargarFixture
   
   For i = 1 To 16
      lblOctavos(i).Visible = True
   Next i
   
   For i = 1 To 8
      lblCuartos(i).Visible = True
   Next i
   
   For i = 1 To 4
      lblSemi(i).Visible = True
   Next i
   
   For i = 1 To 2
      lblFinal(i).Visible = True
   Next i
   
   lblCampeon.Visible = True
End Sub

Private Sub btnGruposMasc_Click()
   Dim i As Integer
   
   btnFinales.Visible = False
   btnGrupos.Visible = True
   imgFondoF.Visible = False
   
   For i = 1 To 16
      lblOctavos(i).Visible = False
   Next i
   
   For i = 1 To 8
      lblCuartos(i).Visible = False
   Next i
   
   For i = 1 To 4
      lblSemi(i).Visible = False
   Next i
   
   For i = 1 To 2
      lblFinal(i).Visible = False
   Next i
   
   lblCampeon.Visible = False
End Sub

Private Sub btnSalir_Click()
   Dim i As Integer
   
   imgFondoF.Visible = False
   
   For i = 1 To 16
      lblOctavos(i).Visible = False
   Next i
   
   For i = 1 To 8
      lblCuartos(i).Visible = False
   Next i
   
   For i = 1 To 4
      lblSemi(i).Visible = False
   Next i
   
   For i = 1 To 2
      lblFinal(i).Visible = False
   Next i
   
   lblCampeon.Visible = False
   
   frmFixture.Hide
End Sub

Private Sub Form_Activate()
   btnFinales.Visible = False
   btnGrupos.Visible = True
End Sub


