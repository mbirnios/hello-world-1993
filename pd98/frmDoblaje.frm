VERSION 5.00
Begin VB.Form frmDoblaje 
   AutoRedraw      =   -1  'True
   BackColor       =   &H00C0C0C0&
   BorderStyle     =   1  'Fixed Single
   Caption         =   "Plata Dulce 98'  (Sistema de Doblaje)"
   ClientHeight    =   6825
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   9510
   ClipControls    =   0   'False
   Icon            =   "frmDoblaje.frx":0000
   LinkTopic       =   "Form1"
   MaxButton       =   0   'False
   MinButton       =   0   'False
   ScaleHeight     =   6825
   ScaleWidth      =   9510
   StartUpPosition =   2  'CenterScreen
   WindowState     =   2  'Maximized
   Begin VB.Frame DetallesFrame 
      Caption         =   " Detalles del Método "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00000080&
      Height          =   6615
      Index           =   0
      Left            =   240
      TabIndex        =   37
      Top             =   120
      Visible         =   0   'False
      Width           =   9135
      Begin VB.TextBox txtComo 
         Appearance      =   0  'Flat
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9.75
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   1125
         Left            =   240
         MultiLine       =   -1  'True
         ScrollBars      =   2  'Vertical
         TabIndex        =   44
         Text            =   "frmDoblaje.frx":030A
         Top             =   360
         Visible         =   0   'False
         Width           =   1695
      End
      Begin VB.PictureBox Picture2 
         Appearance      =   0  'Flat
         AutoSize        =   -1  'True
         BackColor       =   &H80000005&
         BorderStyle     =   0  'None
         ForeColor       =   &H80000008&
         Height          =   1905
         Left            =   600
         Picture         =   "frmDoblaje.frx":0B64
         ScaleHeight     =   1905
         ScaleWidth      =   2400
         TabIndex        =   43
         Top             =   4560
         Width           =   2400
      End
      Begin VB.PictureBox Picture1 
         Appearance      =   0  'Flat
         AutoSize        =   -1  'True
         BackColor       =   &H80000005&
         BorderStyle     =   0  'None
         ForeColor       =   &H80000008&
         Height          =   2040
         Left            =   3480
         Picture         =   "frmDoblaje.frx":1948
         ScaleHeight     =   2040
         ScaleWidth      =   2400
         TabIndex        =   42
         Top             =   4440
         Width           =   2400
      End
      Begin VB.CommandButton cmdDRegresar 
         Caption         =   "Regresar"
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   735
         Left            =   6360
         Picture         =   "frmDoblaje.frx":2129
         Style           =   1  'Graphical
         TabIndex        =   40
         Top             =   5640
         Width           =   2535
      End
      Begin VB.CommandButton cmdComo 
         Caption         =   "Como usar el método en el programa"
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   735
         Left            =   6360
         Style           =   1  'Graphical
         TabIndex        =   39
         Top             =   4680
         Width           =   2535
      End
      Begin VB.TextBox txtTexto 
         Appearance      =   0  'Flat
         BackColor       =   &H00808000&
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9.75
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00E0E0E0&
         Height          =   3975
         Left            =   240
         Locked          =   -1  'True
         MultiLine       =   -1  'True
         ScrollBars      =   2  'Vertical
         TabIndex        =   0
         TabStop         =   0   'False
         Text            =   "frmDoblaje.frx":256B
         Top             =   360
         Width           =   8655
      End
      Begin VB.CommandButton cmdCREgresar 
         Caption         =   "Regresar"
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   735
         Left            =   6360
         Picture         =   "frmDoblaje.frx":2FAB
         Style           =   1  'Graphical
         TabIndex        =   41
         Top             =   5640
         Width           =   2535
      End
   End
   Begin VB.CommandButton cmdDetalles 
      Caption         =   "Detalles del Método y Ayuda"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1095
      Left            =   7080
      Style           =   1  'Graphical
      TabIndex        =   10
      Top             =   1800
      Width           =   2175
   End
   Begin VB.Frame Frame 
      Caption         =   " Introduccion de Datos "
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   2775
      Index           =   1
      Left            =   240
      TabIndex        =   9
      Top             =   120
      Width           =   4215
      Begin VB.TextBox txtInput 
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   8.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   285
         Index           =   5
         Left            =   3000
         TabIndex        =   5
         Text            =   "0"
         Top             =   2400
         Width           =   855
      End
      Begin VB.TextBox txtInput 
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   8.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   285
         Index           =   4
         Left            =   3000
         TabIndex        =   4
         Text            =   "1"
         Top             =   2040
         Width           =   855
      End
      Begin VB.TextBox txtInput 
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   8.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   285
         Index           =   3
         Left            =   3000
         TabIndex        =   3
         Top             =   1200
         Width           =   855
      End
      Begin VB.TextBox txtInput 
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   8.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   285
         Index           =   2
         Left            =   3000
         TabIndex        =   2
         Top             =   720
         Width           =   855
      End
      Begin VB.TextBox txtInput 
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   8.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00000000&
         Height          =   285
         Index           =   1
         Left            =   3000
         TabIndex        =   1
         Top             =   360
         Width           =   855
      End
      Begin VB.Line Line2 
         X1              =   0
         X2              =   4200
         Y1              =   1800
         Y2              =   1800
      End
      Begin VB.Line Line1 
         X1              =   0
         X2              =   4200
         Y1              =   240
         Y2              =   240
      End
      Begin VB.Label lblInput 
         AutoSize        =   -1  'True
         Caption         =   "Máximo de inversión (0=Ilimitado)"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   8.25
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   210
         Index           =   5
         Left            =   240
         TabIndex        =   17
         Top             =   2400
         Width           =   2370
      End
      Begin VB.Label lblInput 
         AutoSize        =   -1  'True
         Caption         =   "Costo de cada posibilidad  (en $)"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   8.25
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   210
         Index           =   4
         Left            =   240
         TabIndex        =   16
         Top             =   2040
         Width           =   2370
      End
      Begin VB.Label lblInput 
         Caption         =   "Unidades que paga un acierto (Incluida la apostada)"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   465
         Index           =   3
         Left            =   240
         TabIndex        =   14
         Top             =   1200
         Width           =   2490
      End
      Begin VB.Label lblInput 
         AutoSize        =   -1  'True
         Caption         =   "Posibilidades cubiertas"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   225
         Index           =   1
         Left            =   240
         TabIndex        =   13
         Top             =   480
         Width           =   1950
      End
      Begin VB.Label lblInput 
         AutoSize        =   -1  'True
         Caption         =   "Total de Posibilidades"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   225
         Index           =   2
         Left            =   240
         TabIndex        =   12
         Top             =   840
         Width           =   1845
      End
   End
   Begin VB.Frame Frame 
      BackColor       =   &H00C0C0C0&
      Caption         =   " Estadísticas de esta jugada en particular "
      Enabled         =   0   'False
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   1575
      Index           =   3
      Left            =   4800
      TabIndex        =   15
      Top             =   120
      Width           =   4455
      Begin VB.Label lblEstadisticas 
         AutoSize        =   -1  'True
         BackColor       =   &H00C0C0C0&
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00808000&
         Height          =   240
         Index           =   3
         Left            =   3240
         TabIndex        =   36
         Top             =   1200
         Width           =   75
      End
      Begin VB.Label lblEstadisticas 
         AutoSize        =   -1  'True
         BackColor       =   &H00C0C0C0&
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00800000&
         Height          =   240
         Index           =   2
         Left            =   3240
         TabIndex        =   35
         Top             =   840
         Width           =   75
      End
      Begin VB.Label lblEstadisticas 
         AutoSize        =   -1  'True
         BackColor       =   &H00C0C0C0&
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00C00000&
         Height          =   240
         Index           =   1
         Left            =   3240
         TabIndex        =   34
         Top             =   480
         Width           =   75
      End
      Begin VB.Line Line3 
         X1              =   0
         X2              =   4440
         Y1              =   240
         Y2              =   240
      End
      Begin VB.Label lblTitEstadisticas 
         AutoSize        =   -1  'True
         Caption         =   "Máximo de Jugadas Posibles....:"
         Enabled         =   0   'False
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   9.75
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   240
         Index           =   3
         Left            =   240
         TabIndex        =   20
         Top             =   1200
         Width           =   2895
      End
      Begin VB.Label lblTitEstadisticas 
         AutoSize        =   -1  'True
         Caption         =   "Porcentaje Perdedor.....................:"
         Enabled         =   0   'False
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   9.75
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   240
         Index           =   2
         Left            =   240
         TabIndex        =   19
         Top             =   840
         Width           =   2865
      End
      Begin VB.Label lblTitEstadisticas 
         AutoSize        =   -1  'True
         Caption         =   "Poercentaje Ganador....................:"
         Enabled         =   0   'False
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   9.75
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   240
         Index           =   1
         Left            =   240
         TabIndex        =   18
         Top             =   480
         Width           =   2880
      End
   End
   Begin VB.CommandButton cmdNueva 
      Appearance      =   0  'Flat
      Caption         =   "Nueva Jugada"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   495
      Left            =   4800
      TabIndex        =   7
      Top             =   1800
      Width           =   2055
   End
   Begin VB.CommandButton cmdRegresar 
      Caption         =   "Regresar"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   495
      Left            =   4800
      TabIndex        =   8
      Top             =   2400
      Width           =   2055
   End
   Begin VB.Frame Frame 
      Caption         =   " Jugadas Progresivas "
      Enabled         =   0   'False
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   3495
      Index           =   2
      Left            =   240
      TabIndex        =   11
      Top             =   3120
      Width           =   5175
      Begin VB.CommandButton cmdAnterior 
         Enabled         =   0   'False
         Height          =   495
         Left            =   3000
         Picture         =   "frmDoblaje.frx":33ED
         Style           =   1  'Graphical
         TabIndex        =   38
         Top             =   0
         Width           =   855
      End
      Begin VB.CommandButton cmdSiguiente 
         BackColor       =   &H00C0C0C0&
         Enabled         =   0   'False
         Height          =   495
         Left            =   4080
         Picture         =   "frmDoblaje.frx":382F
         Style           =   1  'Graphical
         TabIndex        =   6
         Top             =   0
         Width           =   855
      End
      Begin VB.Label lblResultados 
         AutoSize        =   -1  'True
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00808000&
         Height          =   240
         Index           =   5
         Left            =   3240
         TabIndex        =   33
         Top             =   3120
         Width           =   75
      End
      Begin VB.Label lblResultados 
         AutoSize        =   -1  'True
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00FFFFFF&
         Height          =   240
         Index           =   4
         Left            =   3480
         TabIndex        =   32
         Top             =   2640
         Width           =   75
      End
      Begin VB.Label lblResultados 
         AutoSize        =   -1  'True
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H000000C0&
         Height          =   240
         Index           =   3
         Left            =   3480
         TabIndex        =   31
         Top             =   2160
         Width           =   75
      End
      Begin VB.Label lblResultados 
         AutoSize        =   -1  'True
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00800000&
         Height          =   240
         Index           =   2
         Left            =   3480
         TabIndex        =   30
         Top             =   1680
         Width           =   75
      End
      Begin VB.Label lblResultados 
         AutoSize        =   -1  'True
         BackColor       =   &H00C0C0C0&
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00C00000&
         Height          =   240
         Index           =   1
         Left            =   3480
         TabIndex        =   29
         Top             =   1200
         Width           =   75
      End
      Begin VB.Label lblOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Dinero necesario para la jugada....:    $"
         Enabled         =   0   'False
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   225
         Index           =   3
         Left            =   240
         TabIndex        =   28
         Top             =   1680
         Width           =   3165
      End
      Begin VB.Label lblNroJugada 
         Alignment       =   2  'Center
         AutoSize        =   -1  'True
         Enabled         =   0   'False
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   8.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   195
         Index           =   2
         Left            =   2200
         TabIndex        =   27
         Top             =   3120
         Width           =   105
      End
      Begin VB.Label lblNroJugada 
         Alignment       =   2  'Center
         BorderStyle     =   1  'Fixed Single
         Enabled         =   0   'False
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   24
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   615
         Index           =   1
         Left            =   1800
         TabIndex        =   26
         Top             =   360
         Width           =   735
      End
      Begin VB.Label lblOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Beneficio si gana en esta jugada....:    $"
         Enabled         =   0   'False
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   225
         Index           =   5
         Left            =   240
         TabIndex        =   24
         Top             =   2640
         Width           =   3210
      End
      Begin VB.Label lblOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Dinero Perdido antes de la jugada.:    $"
         Enabled         =   0   'False
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   225
         Index           =   4
         Left            =   240
         TabIndex        =   23
         Top             =   2160
         Width           =   3195
      End
      Begin VB.Label lblOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Apuesta...................................:   $"
         Enabled         =   0   'False
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9.75
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   240
         Index           =   2
         Left            =   240
         TabIndex        =   22
         Top             =   1200
         Width           =   3165
      End
      Begin VB.Label lblOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Jugada Número:"
         Enabled         =   0   'False
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9.75
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   240
         Index           =   1
         Left            =   240
         TabIndex        =   21
         Top             =   600
         Width           =   1410
      End
      Begin VB.Line Line4 
         X1              =   0
         X2              =   9000
         Y1              =   240
         Y2              =   240
      End
      Begin VB.Label lblOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Porcentaje ganador en      jugadas..:"
         Enabled         =   0   'False
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9
            Charset         =   0
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   225
         Index           =   6
         Left            =   240
         TabIndex        =   25
         Top             =   3120
         Width           =   2955
      End
   End
   Begin VB.Image Image1 
      Height          =   3945
      Left            =   5520
      Picture         =   "frmDoblaje.frx":3C71
      Top             =   2880
      Width           =   3960
   End
End
Attribute VB_Name = "frmDoblaje"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Option Explicit
Option Base 1
DefDbl A-Z

Dim Total As Integer        'Total de posibilidades a apostar
Dim Cubiertas As Integer    'Posibilidades apostadas
Dim Retribucion As Integer  'Unidades que paga cada acierto
Dim Costo As Single         'Costo de cada apuesta a una posibilidad
Dim Maximo As Double        'Maximo de dinero
Dim NroJugada As Integer    'Nro de jugada analizada actualmente
Dim MaxJugada As Integer    'Maximo nro de jugadas posibles
Dim TextoDetalles As String 'Texto de ayuda de detalles del metodo
Dim TextoComo As String     'Texto de como usar el metodo en el programa

Private Sub cmdAnterior_Click()
   If NroJugada <> 1 Then
      NroJugada = NroJugada - 1         'Jugada anterior si no es 0
      CalcularJugada (NroJugada)        'Calcula
      lblTitEstadisticas(3).ForeColor = 0
   End If
End Sub

Private Sub cmdDetalles_Click()
   Image1.Visible = False
   DetallesFrame(0).Visible = True
   txtTexto.Text = TextoDetalles
   cmdComo.SetFocus
End Sub

Private Sub cmdComo_Click()
    DetallesFrame(0).Caption = " Como usar el método en el programa "
    cmdComo.Visible = False
    cmdDRegresar.Visible = False
    txtTexto.Text = TextoComo
    cmdCREgresar.SetFocus
End Sub

Private Sub cmdDRegresar_Click()
   DetallesFrame(0).Visible = False
   Image1.Visible = True
End Sub
Private Sub cmdCRegresar_Click()
   DetallesFrame(0).Caption = " Detalles del método "
   cmdComo.Visible = True
   cmdDRegresar.Visible = True
   txtTexto.Text = TextoDetalles
   cmdDRegresar.SetFocus
End Sub

Private Sub cmdRegresar_Click()
   Unload Me
End Sub

Private Sub cmdSiguiente_Click()
   If NroJugada <> MaxJugada Then             'Si no es la ultima, si es
      NroJugada = NroJugada + 1               'ilimitado, MaxJugada = 0
      
      'Resalto que es la ultima jugada
      
      If NroJugada = MaxJugada Then
         lblTitEstadisticas(3).ForeColor = QBColor(14)
      End If
      
      'Si no la puede calcular
      
      If Not CalcularJugada(NroJugada) Then    'Si hubo OverFlow...
         NroJugada = NroJugada - 1             'Queda la jugada anterior
         MsgBox "Cálculo demasiado grande!!", vbOKOnly + vbExclamation, "¡¡ Error !!"
      End If
   Else
      Beep
   End If
End Sub

Private Sub cmdNueva_Click()
   Dim n As Integer
   
   For n = 1 To 3: lblTitEstadisticas(n).Enabled = True: Next n
   For n = 1 To 6: lblOutPut(n).Enabled = True: Next n
   For n = 1 To 5: txtInput(n).Text = "": Next n
   For n = 1 To 5: lblResultados(n) = "": Next n
   For n = 1 To 2: lblNroJugada(n) = "": Next n
   
   lblNroJugada(1).Enabled = False    'Fuera indicador de nro de jug.
   lblNroJugada(2).Enabled = False
   
   Frame(2).Enabled = False           'Deshabilito los frames con los
   Frame(3).Enabled = False           'datos de resultados
   cmdAnterior.Enabled = False        'Fuera los botones...
   cmdSiguiente.Enabled = False
   
   txtInput(4).Text = "1"             'Costo de cada jugada = 1
   txtInput(5).Text = "0"             'Maximo de inversion ilimitado
   txtInput(4).SelLength = 2          'Que este seleccionado...
   txtInput(5).SelLength = 2
 
   NroJugada = 1
   txtInput(1).SetFocus
End Sub

Private Sub Form_Load()
   TextoDetalles = txtTexto.Text
   TextoComo = txtComo.Text
   
   txtInput(4).SelLength = 2
   txtInput(5).SelLength = 2
   NroJugada = 1
End Sub

Private Sub txtInput_KeyPress(Index As Integer, KeyAscii As Integer)
   If (KeyAscii = 13) And (txtInput(Index).Text <> "") Then
      
      KeyAscii = 0                         '(sin Beep)
      
      Select Case Index
         Case 1, 2, 3
            If (Val(txtInput(Index).Text) > 1000) Or (Val(txtInput(Index).Text) < 1) Then
               MsgBox "Ingrese un número entero entre 1 - 1000.", vbOKOnly + vbExclamation, "¡¡ Error !!"
               txtInput(Index).Text = ""
            Else
               If Index = 2 Then txtInput(3).Text = Format$(txtInput(2))
               txtInput(3).SelLength = 4
               SendKeys "{Tab}"
            End If
         Case 4
            If (Val(txtInput(Index).Text) < 0.01) Or (Val(txtInput(Index).Text) > 1000) Then
               MsgBox "Ingrese un número entero entre 1 - 1000.", vbOKOnly + vbExclamation, "¡¡ Error !!"
               txtInput(Index).Text = ""
            Else
               SendKeys "{Tab}"
            End If
         Case 5
            SendKeys "{Tab}"                     '(al siguiente control)
         
            Cubiertas = Val(txtInput(1).Text)
            Total = Val(txtInput(2).Text)        'Asigno los valores de los
            Retribucion = Val(txtInput(3).Text)  'inputs a las variables
            Costo = Val(txtInput(4).Text)
            Maximo = Val(txtInput(5).Text)
            
            'Completo la primera pantalla de estadisticas
            
            lblEstadisticas(1) = Format(Cubiertas * 100 / Total, "##.00") + "%"
            lblEstadisticas(2) = Format(100 - (Cubiertas * 100 / Total), "##.00") + "%"
            lblEstadisticas(3) = AveriguarMaxJugada
            
            MaxJugada = Val(AveriguarMaxJugada)  'Calculo el maximo de jugadas
            If MaxJugada = 0 Then MaxJugada = 30 'Simplemente pongo limite
            
            HabilitarDatos                       'Habilito la pantalla de
            CalcularJugada (NroJugada)           'datos. Calculo 1a jugada
      End Select
   End If
End Sub

Private Sub HabilitarDatos()
   'Habilita todos los controles para presentar los resultados del
   'metodo ingresado por el usuario
   
   Dim n As Integer
   
   For n = 1 To 3: lblTitEstadisticas(n).Enabled = True: Next n
   For n = 1 To 6: lblOutPut(n).Enabled = True: Next n
   
   lblNroJugada(1).Enabled = True
   lblNroJugada(2).Enabled = True
   
   Frame(2).Enabled = True
   Frame(3).Enabled = True
   
   cmdAnterior.Enabled = True
   cmdSiguiente.Enabled = True
End Sub
Function Factorial(n As Integer) As Double
   Dim F As Double, j As Integer
   
   F = 1
   
   For j = 2 To n
      F = F * j
   Next j
   
   Factorial = F
End Function

Function Binomial(p As Single, n As Integer, r As Integer) As Single
   Dim nC As Double
   
   nC = Factorial(n) / (Factorial(r) * (Factorial(n - r)))
     
   Binomial = (nC * (p ^ r)) * ((1 - p) ^ (n - r))
End Function
Function Probabilidad() As Single
   Dim Acumulada As Single
   Dim i As Integer
   
   For i = 1 To NroJugada
      Acumulada = Acumulada + Binomial(Cubiertas / Total, NroJugada, i)
   Next i
   
   Probabilidad = Acumulada
End Function
Function SinPunto(Cadena As String) As String
   SinPunto = Cadena
   If Right$(Cadena, 1) = "," Then SinPunto = (Left$(Cadena, Len(Cadena) - 1))
End Function
Private Function CalcularJugada(NroJugada As Integer) As Boolean
   Dim Ap As Double         'Variables a mostrar en la pantalla
   Dim DN As Double
   Dim DP As Double
   Dim Be As Double
   Dim PG As Single
   
   On Error GoTo OverFlow
   
   Ap = 2 ^ (NroJugada - 1) * (Costo * Cubiertas)
   DN = AveriguarNecesario(NroJugada)
   DP = AveriguarNecesario(NroJugada - 1)
   Be = (2 ^ (NroJugada - 1) * Costo * Retribucion) - DP - Ap
   PG = Probabilidad() * 100
   
   lblNroJugada(1) = NroJugada
   lblNroJugada(2) = NroJugada
   
   lblResultados(1) = SinPunto(Format(Ap, "###,###,###,###0.##"))
   lblResultados(2) = SinPunto(Format(DN, "###,###,###,###0.##"))
   lblResultados(3) = SinPunto(Format(DP, "###,###,###,###0.##"))
   lblResultados(4) = SinPunto(Format(Be, "###,###,###,###0.##"))
   lblResultados(5) = SinPunto(Format(PG, "##.00") + "%")

   CalcularJugada = True
   Exit Function
   
OverFlow:
   On Error GoTo 0
   CalcularJugada = False
End Function

Private Function AveriguarNecesario(Jugada As Integer) As Double
   If Jugada = 0 Then Exit Function
   
   Dim n As Integer
   Dim Resultado As Double
   
   Do
      n = n + 1
      Resultado = Resultado + (2 ^ (n - 1)) * (Costo * Cubiertas)
   Loop Until n = Jugada
   
   AveriguarNecesario = Resultado
End Function

Private Function AveriguarMaxJugada() As String
   If Maximo = 0 Then
      AveriguarMaxJugada = "Ilimitadas"
      Exit Function
   End If
   
   Dim n As Integer
   Dim Necesario As Double
   
   Do
      n = n + 1
      Necesario = Necesario + (2 ^ (n - 1)) * (Costo * Cubiertas)
   Loop Until Necesario > Maximo
   
   AveriguarMaxJugada = Str$(n - 1)
End Function

