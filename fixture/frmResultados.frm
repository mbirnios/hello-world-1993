VERSION 5.00
Begin VB.Form frmResultados 
   AutoRedraw      =   -1  'True
   BorderStyle     =   0  'None
   Caption         =   "Resultados"
   ClientHeight    =   7200
   ClientLeft      =   0
   ClientTop       =   0
   ClientWidth     =   9600
   LinkTopic       =   "Form1"
   MaxButton       =   0   'False
   MinButton       =   0   'False
   Picture         =   "frmResultados.frx":0000
   ScaleHeight     =   7200
   ScaleWidth      =   9600
   ShowInTaskbar   =   0   'False
   StartUpPosition =   2  'CenterScreen
   Begin VB.TextBox txtGoles 
      Height          =   285
      Index           =   14
      Left            =   2160
      TabIndex        =   14
      Top             =   4440
      Visible         =   0   'False
      Width           =   375
   End
   Begin VB.TextBox txtGoles 
      Height          =   285
      Index           =   13
      Left            =   1680
      TabIndex        =   13
      Top             =   4440
      Visible         =   0   'False
      Width           =   375
   End
   Begin VB.TextBox txtGoles 
      Height          =   285
      Index           =   1
      Left            =   1680
      TabIndex        =   0
      Top             =   2280
      Width           =   375
   End
   Begin VB.TextBox txtGoles 
      Height          =   285
      Index           =   5
      Left            =   1680
      TabIndex        =   4
      Top             =   3000
      Width           =   375
   End
   Begin VB.TextBox txtGoles 
      Height          =   285
      Index           =   6
      Left            =   2160
      TabIndex        =   5
      Top             =   3000
      Width           =   375
   End
   Begin VB.TextBox txtGoles 
      Height          =   285
      Index           =   10
      Left            =   2160
      TabIndex        =   9
      Top             =   3720
      Width           =   375
   End
   Begin VB.TextBox txtGoles 
      Height          =   285
      Index           =   11
      Left            =   1680
      TabIndex        =   10
      Top             =   4080
      Width           =   375
   End
   Begin VB.TextBox txtGoles 
      Height          =   285
      Index           =   12
      Left            =   2160
      TabIndex        =   12
      Top             =   4080
      Width           =   375
   End
   Begin VB.TextBox txtGoles 
      Height          =   285
      Index           =   2
      Left            =   2160
      TabIndex        =   1
      Top             =   2280
      Width           =   375
   End
   Begin VB.TextBox txtGoles 
      Height          =   285
      Index           =   3
      Left            =   1680
      TabIndex        =   2
      Top             =   2640
      Width           =   375
   End
   Begin VB.TextBox txtGoles 
      Height          =   285
      Index           =   8
      Left            =   2160
      TabIndex        =   7
      Top             =   3360
      Width           =   375
   End
   Begin VB.TextBox txtGoles 
      Height          =   285
      Index           =   7
      Left            =   1680
      TabIndex        =   6
      Top             =   3360
      Width           =   375
   End
   Begin VB.TextBox txtGoles 
      Height          =   285
      Index           =   9
      Left            =   1680
      TabIndex        =   8
      Top             =   3720
      Width           =   375
   End
   Begin VB.TextBox txtGoles 
      Height          =   285
      Index           =   4
      Left            =   2160
      TabIndex        =   3
      Top             =   2640
      Width           =   375
   End
   Begin VB.TextBox txtGoles 
      Height          =   285
      Index           =   15
      Left            =   1680
      TabIndex        =   15
      Top             =   4800
      Visible         =   0   'False
      Width           =   375
   End
   Begin VB.TextBox txtGoles 
      Height          =   285
      Index           =   16
      Left            =   2160
      TabIndex        =   16
      Top             =   4800
      Visible         =   0   'False
      Width           =   375
   End
   Begin VB.Label MsgEmpate 
      BackStyle       =   0  'Transparent
      Caption         =   "Label MsgEmpate"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0000FFFF&
      Height          =   2160
      Left            =   7200
      TabIndex        =   103
      Top             =   3960
      Visible         =   0   'False
      Width           =   2175
   End
   Begin VB.Shape shpEmpate 
      BackColor       =   &H00808080&
      BorderColor     =   &H00E0E0E0&
      DrawMode        =   5  'Not Copy Pen
      FillColor       =   &H00008080&
      FillStyle       =   0  'Solid
      Height          =   2415
      Left            =   7080
      Top             =   3840
      Visible         =   0   'False
      Width           =   2415
   End
   Begin VB.Label lblCampeon 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "ARGENTINA"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0FFFF&
      Height          =   555
      Left            =   3360
      TabIndex        =   102
      Top             =   4800
      Width           =   1425
   End
   Begin VB.Image imgCopa 
      Height          =   2070
      Left            =   2250
      Picture         =   "frmResultados.frx":1FDA1
      Top             =   3850
      Visible         =   0   'False
      Width           =   840
   End
   Begin VB.Label lblInstancia 
      Alignment       =   1  'Right Justify
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "Octavos de final"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   24
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080FF80&
      Height          =   555
      Left            =   3585
      TabIndex        =   101
      Top             =   1440
      Width           =   3690
   End
   Begin VB.Label Titulos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "EQUIPO"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   8
      Left            =   480
      TabIndex        =   100
      Top             =   4800
      Width           =   615
   End
   Begin VB.Label lblTabla 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "Label1"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FFFFFF&
      Height          =   240
      Index           =   4
      Left            =   600
      TabIndex        =   59
      Top             =   5880
      Width           =   615
   End
   Begin VB.Label lblTabla 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "Label1"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FFFFFF&
      Height          =   240
      Index           =   3
      Left            =   600
      TabIndex        =   58
      Top             =   5640
      Width           =   615
   End
   Begin VB.Label lblTabla 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "Label1"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FFFFFF&
      Height          =   240
      Index           =   2
      Left            =   600
      TabIndex        =   57
      Top             =   5400
      Width           =   615
   End
   Begin VB.Label lblTabla 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "Label1"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FFFFFF&
      Height          =   240
      Index           =   1
      Left            =   600
      TabIndex        =   56
      Top             =   5160
      Width           =   615
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   2
      Left            =   5880
      TabIndex        =   99
      Top             =   5400
      Width           =   90
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   3
      Left            =   5880
      TabIndex        =   98
      Top             =   5640
      Width           =   90
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   4
      Left            =   5880
      TabIndex        =   97
      Top             =   5880
      Width           =   90
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   1
      Left            =   5880
      TabIndex        =   96
      Top             =   5160
      Width           =   90
   End
   Begin VB.Label Titulos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "Dif. G"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   7
      Left            =   5880
      TabIndex        =   95
      Top             =   4800
      Width           =   405
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   4
      Left            =   5520
      TabIndex        =   94
      Top             =   5880
      Width           =   90
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   3
      Left            =   5520
      TabIndex        =   93
      Top             =   5640
      Width           =   90
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   2
      Left            =   5520
      TabIndex        =   92
      Top             =   5400
      Width           =   90
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   1
      Left            =   5520
      TabIndex        =   91
      Top             =   5160
      Width           =   90
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   4
      Left            =   5160
      TabIndex        =   90
      Top             =   5880
      Width           =   90
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   3
      Left            =   5160
      TabIndex        =   89
      Top             =   5640
      Width           =   90
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   2
      Left            =   5160
      TabIndex        =   88
      Top             =   5400
      Width           =   90
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   1
      Left            =   5160
      TabIndex        =   87
      Top             =   5160
      Width           =   90
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   4
      Left            =   4800
      TabIndex        =   86
      Top             =   5880
      Width           =   90
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   3
      Left            =   4800
      TabIndex        =   85
      Top             =   5640
      Width           =   90
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   2
      Left            =   4800
      TabIndex        =   84
      Top             =   5400
      Width           =   90
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   1
      Left            =   4800
      TabIndex        =   83
      Top             =   5160
      Width           =   90
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   4
      Left            =   4440
      TabIndex        =   82
      Top             =   5880
      Width           =   90
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   3
      Left            =   4440
      TabIndex        =   81
      Top             =   5640
      Width           =   90
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   2
      Left            =   4440
      TabIndex        =   80
      Top             =   5400
      Width           =   90
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   1
      Left            =   4440
      TabIndex        =   79
      Top             =   5160
      Width           =   90
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   4
      Left            =   4080
      TabIndex        =   78
      Top             =   5880
      Width           =   90
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   3
      Left            =   4080
      TabIndex        =   77
      Top             =   5640
      Width           =   90
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   2
      Left            =   4080
      TabIndex        =   76
      Top             =   5400
      Width           =   90
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   1
      Left            =   4080
      TabIndex        =   75
      Top             =   5160
      Width           =   90
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   4
      Left            =   3600
      TabIndex        =   74
      Top             =   5880
      Width           =   90
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   3
      Left            =   3600
      TabIndex        =   73
      Top             =   5640
      Width           =   90
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   2
      Left            =   3600
      TabIndex        =   72
      Top             =   5400
      Width           =   90
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   1
      Left            =   3600
      TabIndex        =   71
      Top             =   5160
      Width           =   90
   End
   Begin VB.Label lblPuntos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FFFFFF&
      Height          =   240
      Index           =   4
      Left            =   2640
      TabIndex        =   70
      Top             =   5880
      Width           =   105
   End
   Begin VB.Label lblPuntos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FFFFFF&
      Height          =   240
      Index           =   3
      Left            =   2640
      TabIndex        =   69
      Top             =   5640
      Width           =   105
   End
   Begin VB.Label lblPuntos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FFFFFF&
      Height          =   240
      Index           =   2
      Left            =   2640
      TabIndex        =   68
      Top             =   5400
      Width           =   105
   End
   Begin VB.Label lblPuntos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FFFFFF&
      Height          =   240
      Index           =   1
      Left            =   2640
      TabIndex        =   67
      Top             =   5160
      Width           =   105
   End
   Begin VB.Label Titulos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "GC"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   6
      Left            =   5520
      TabIndex        =   66
      Top             =   4800
      Width           =   225
   End
   Begin VB.Label Titulos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "GF"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   5
      Left            =   5160
      TabIndex        =   65
      Top             =   4800
      Width           =   210
   End
   Begin VB.Label Titulos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "E"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   9
      Left            =   4800
      TabIndex        =   64
      Top             =   4800
      Width           =   105
   End
   Begin VB.Label Titulos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "P"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   4
      Left            =   4440
      TabIndex        =   63
      Top             =   4800
      Width           =   105
   End
   Begin VB.Label Titulos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "G"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   3
      Left            =   4080
      TabIndex        =   62
      Top             =   4800
      Width           =   120
   End
   Begin VB.Label Titulos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "PJ"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   2
      Left            =   3600
      TabIndex        =   61
      Top             =   4800
      Width           =   180
   End
   Begin VB.Label Titulos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "PUNTOS"
      ForeColor       =   &H00FFFFFF&
      Height          =   195
      Index           =   1
      Left            =   2640
      TabIndex        =   60
      Top             =   4800
      Width           =   675
   End
   Begin VB.Line Line2 
      BorderColor     =   &H00E0E0E0&
      X1              =   2400
      X2              =   2400
      Y1              =   4680
      Y2              =   6240
   End
   Begin VB.Line Line1 
      BorderColor     =   &H00E0E0E0&
      X1              =   360
      X2              =   6480
      Y1              =   5040
      Y2              =   5040
   End
   Begin VB.Label Dia 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   270
      Index           =   8
      Left            =   4560
      TabIndex        =   53
      Top             =   4800
      Visible         =   0   'False
      Width           =   735
   End
   Begin VB.Label Dia 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   270
      Index           =   7
      Left            =   4560
      TabIndex        =   52
      Top             =   4440
      Visible         =   0   'False
      Width           =   735
   End
   Begin VB.Label Lugar 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H80000008&
      Height          =   270
      Index           =   8
      Left            =   5640
      TabIndex        =   51
      Top             =   4800
      Visible         =   0   'False
      Width           =   735
   End
   Begin VB.Label Lugar 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H80000008&
      Height          =   270
      Index           =   7
      Left            =   5640
      TabIndex        =   50
      Top             =   4440
      Visible         =   0   'False
      Width           =   735
   End
   Begin VB.Label Lugar 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H80000008&
      Height          =   270
      Index           =   1
      Left            =   5640
      TabIndex        =   49
      Top             =   2280
      Width           =   735
   End
   Begin VB.Label Lugar 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H80000008&
      Height          =   270
      Index           =   2
      Left            =   5640
      TabIndex        =   48
      Top             =   2640
      Width           =   735
   End
   Begin VB.Label Lugar 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H80000008&
      Height          =   270
      Index           =   3
      Left            =   5640
      TabIndex        =   47
      Top             =   3000
      Width           =   735
   End
   Begin VB.Label Lugar 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H80000008&
      Height          =   270
      Index           =   4
      Left            =   5640
      TabIndex        =   46
      Top             =   3360
      Width           =   735
   End
   Begin VB.Label Lugar 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H80000008&
      Height          =   270
      Index           =   5
      Left            =   5640
      TabIndex        =   45
      Top             =   3720
      Width           =   735
   End
   Begin VB.Label Lugar 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H80000008&
      Height          =   270
      Index           =   6
      Left            =   5640
      TabIndex        =   44
      Top             =   4080
      Width           =   735
   End
   Begin VB.Label Dia 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   270
      Index           =   1
      Left            =   4560
      TabIndex        =   43
      Top             =   2280
      Width           =   735
   End
   Begin VB.Label Dia 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   270
      Index           =   2
      Left            =   4560
      TabIndex        =   42
      Top             =   2640
      Width           =   735
   End
   Begin VB.Label Dia 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   270
      Index           =   3
      Left            =   4560
      TabIndex        =   41
      Top             =   3000
      Width           =   735
   End
   Begin VB.Label Dia 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   270
      Index           =   4
      Left            =   4560
      TabIndex        =   40
      Top             =   3360
      Width           =   735
   End
   Begin VB.Label Dia 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   270
      Index           =   5
      Left            =   4560
      TabIndex        =   39
      Top             =   3720
      Width           =   735
   End
   Begin VB.Label Dia 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   270
      Index           =   6
      Left            =   4560
      TabIndex        =   38
      Top             =   4080
      Width           =   735
   End
   Begin VB.Label Hora 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00008000&
      Height          =   270
      Index           =   1
      Left            =   5040
      TabIndex        =   37
      Top             =   2280
      Width           =   735
   End
   Begin VB.Label Hora 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00008000&
      Height          =   270
      Index           =   2
      Left            =   5040
      TabIndex        =   36
      Top             =   2640
      Width           =   735
   End
   Begin VB.Label Hora 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00008000&
      Height          =   270
      Index           =   3
      Left            =   5040
      TabIndex        =   35
      Top             =   3000
      Width           =   735
   End
   Begin VB.Label Hora 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00008000&
      Height          =   270
      Index           =   4
      Left            =   5040
      TabIndex        =   34
      Top             =   3360
      Width           =   735
   End
   Begin VB.Label Hora 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00008000&
      Height          =   270
      Index           =   5
      Left            =   5040
      TabIndex        =   33
      Top             =   3720
      Width           =   735
   End
   Begin VB.Label Hora 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00008000&
      Height          =   270
      Index           =   6
      Left            =   5040
      TabIndex        =   32
      Top             =   4080
      Width           =   735
   End
   Begin VB.Label Equipo2 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00800000&
      Height          =   270
      Index           =   8
      Left            =   2640
      TabIndex        =   31
      Top             =   4800
      Visible         =   0   'False
      Width           =   735
   End
   Begin VB.Label Equipo2 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C00000&
      Height          =   270
      Index           =   7
      Left            =   2640
      TabIndex        =   30
      Top             =   4440
      Visible         =   0   'False
      Width           =   735
   End
   Begin VB.Label Equipo1 
      Alignment       =   1  'Right Justify
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C00000&
      Height          =   270
      Index           =   8
      Left            =   840
      TabIndex        =   29
      Top             =   4800
      Visible         =   0   'False
      Width           =   735
   End
   Begin VB.Label Equipo1 
      Alignment       =   1  'Right Justify
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C00000&
      Height          =   270
      Index           =   7
      Left            =   840
      TabIndex        =   28
      Top             =   4440
      Visible         =   0   'False
      Width           =   735
   End
   Begin VB.Label Equipo2 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C00000&
      Height          =   270
      Index           =   6
      Left            =   2640
      TabIndex        =   27
      Top             =   4080
      Width           =   735
   End
   Begin VB.Label Equipo2 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C00000&
      Height          =   270
      Index           =   5
      Left            =   2640
      TabIndex        =   26
      Top             =   3720
      Width           =   735
   End
   Begin VB.Label Equipo2 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C00000&
      Height          =   270
      Index           =   4
      Left            =   2640
      TabIndex        =   25
      Top             =   3360
      Width           =   735
   End
   Begin VB.Label Equipo2 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C00000&
      Height          =   270
      Index           =   3
      Left            =   2640
      TabIndex        =   24
      Top             =   3000
      Width           =   735
   End
   Begin VB.Label Equipo2 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C00000&
      Height          =   270
      Index           =   2
      Left            =   2640
      TabIndex        =   23
      Top             =   2640
      Width           =   735
   End
   Begin VB.Label Equipo2 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C00000&
      Height          =   270
      Index           =   1
      Left            =   2640
      TabIndex        =   22
      Top             =   2280
      Width           =   735
   End
   Begin VB.Label Equipo1 
      Alignment       =   1  'Right Justify
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C00000&
      Height          =   270
      Index           =   6
      Left            =   840
      TabIndex        =   21
      Top             =   4080
      Width           =   735
   End
   Begin VB.Label Equipo1 
      Alignment       =   1  'Right Justify
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C00000&
      Height          =   270
      Index           =   5
      Left            =   840
      TabIndex        =   20
      Top             =   3720
      Width           =   735
   End
   Begin VB.Label Equipo1 
      Alignment       =   1  'Right Justify
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C00000&
      Height          =   270
      Index           =   4
      Left            =   840
      TabIndex        =   19
      Top             =   3360
      Width           =   735
   End
   Begin VB.Label Equipo1 
      Alignment       =   1  'Right Justify
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C00000&
      Height          =   270
      Index           =   3
      Left            =   840
      TabIndex        =   18
      Top             =   3000
      Width           =   735
   End
   Begin VB.Label Equipo1 
      Alignment       =   1  'Right Justify
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C00000&
      Height          =   270
      Index           =   2
      Left            =   840
      TabIndex        =   17
      Top             =   2640
      Width           =   735
   End
   Begin VB.Label Equipo1 
      Alignment       =   1  'Right Justify
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C00000&
      Height          =   270
      Index           =   1
      Left            =   840
      TabIndex        =   11
      Top             =   2280
      Width           =   735
   End
   Begin VB.Image btnSalirMasc 
      Height          =   375
      Left            =   8880
      Top             =   2040
      Width           =   735
   End
   Begin VB.Image btnFinalMasc 
      Height          =   570
      Left            =   7970
      Top             =   6560
      Width           =   1425
   End
   Begin VB.Image btnOctavosMasc 
      Height          =   570
      Left            =   1780
      Top             =   6560
      Width           =   1425
   End
   Begin VB.Image btnCuartosMasc 
      Height          =   570
      Left            =   3330
      Top             =   6560
      Width           =   1425
   End
   Begin VB.Image btnSemiMasc 
      Height          =   570
      Left            =   4880
      Top             =   6560
      Width           =   1425
   End
   Begin VB.Image btnTerceroMasc 
      Height          =   570
      Left            =   6420
      Top             =   6560
      Width           =   1425
   End
   Begin VB.Image btnOctavos 
      Height          =   570
      Left            =   1780
      Picture         =   "frmResultados.frx":21AA0
      Top             =   6560
      Visible         =   0   'False
      Width           =   1425
   End
   Begin VB.Image btnCuartos 
      Height          =   570
      Left            =   3330
      Picture         =   "frmResultados.frx":224B8
      Top             =   6560
      Visible         =   0   'False
      Width           =   1425
   End
   Begin VB.Image btnSemi 
      Height          =   570
      Left            =   4880
      Picture         =   "frmResultados.frx":22F0F
      Top             =   6555
      Visible         =   0   'False
      Width           =   1425
   End
   Begin VB.Image btnFinal 
      Height          =   570
      Left            =   7970
      Picture         =   "frmResultados.frx":23839
      Top             =   6555
      Visible         =   0   'False
      Width           =   1425
   End
   Begin VB.Image btnTercero 
      Height          =   570
      Left            =   6420
      Picture         =   "frmResultados.frx":241B9
      Top             =   6560
      Visible         =   0   'False
      Width           =   1425
   End
   Begin VB.Image btnGruposMasc 
      Height          =   570
      Left            =   240
      Top             =   6560
      Width           =   1425
   End
   Begin VB.Image btnGrupos 
      Height          =   570
      Left            =   240
      Picture         =   "frmResultados.frx":24B91
      Top             =   6560
      Visible         =   0   'False
      Width           =   1425
   End
   Begin VB.Image btnBMasc 
      Height          =   675
      Left            =   1120
      Top             =   1390
      Width           =   675
   End
   Begin VB.Image btnCMasc 
      Height          =   675
      Left            =   2020
      Top             =   1390
      Width           =   675
   End
   Begin VB.Image btnDMasc 
      Height          =   675
      Left            =   2920
      Top             =   1390
      Width           =   675
   End
   Begin VB.Image btnEMasc 
      Height          =   675
      Left            =   3820
      Top             =   1390
      Width           =   675
   End
   Begin VB.Image btnFMasc 
      Height          =   675
      Left            =   4720
      Top             =   1390
      Width           =   675
   End
   Begin VB.Image btnGMasc 
      Height          =   675
      Left            =   5620
      Top             =   1390
      Width           =   675
   End
   Begin VB.Image btnHMasc 
      Height          =   675
      Left            =   6520
      Top             =   1390
      Width           =   675
   End
   Begin VB.Image btnH 
      Height          =   675
      Left            =   6520
      Picture         =   "frmResultados.frx":25644
      Top             =   1390
      Visible         =   0   'False
      Width           =   675
   End
   Begin VB.Image btnB 
      Height          =   675
      Left            =   1120
      Picture         =   "frmResultados.frx":25BC6
      Top             =   1390
      Visible         =   0   'False
      Width           =   675
   End
   Begin VB.Image btnC 
      Height          =   675
      Left            =   2020
      Picture         =   "frmResultados.frx":26184
      Top             =   1390
      Visible         =   0   'False
      Width           =   675
   End
   Begin VB.Image btnD 
      Height          =   675
      Left            =   2920
      Picture         =   "frmResultados.frx":26931
      Top             =   1390
      Visible         =   0   'False
      Width           =   675
   End
   Begin VB.Image btnE 
      Height          =   675
      Left            =   3820
      Picture         =   "frmResultados.frx":27096
      Top             =   1390
      Visible         =   0   'False
      Width           =   675
   End
   Begin VB.Image btnF 
      Height          =   675
      Left            =   4720
      Picture         =   "frmResultados.frx":275F1
      Top             =   1390
      Visible         =   0   'False
      Width           =   675
   End
   Begin VB.Image btnG 
      Height          =   675
      Left            =   5620
      Picture         =   "frmResultados.frx":27DC7
      Top             =   1390
      Visible         =   0   'False
      Width           =   675
   End
   Begin VB.Image btnA 
      Height          =   675
      Left            =   220
      Picture         =   "frmResultados.frx":28612
      Top             =   1390
      Visible         =   0   'False
      Width           =   675
   End
   Begin VB.Image btnAMasc 
      Height          =   675
      Left            =   220
      Top             =   1390
      Width           =   675
   End
   Begin VB.Image btnLetras 
      Height          =   675
      Left            =   220
      Picture         =   "frmResultados.frx":28D7A
      Top             =   1390
      Visible         =   0   'False
      Width           =   6975
   End
   Begin VB.Label Hora 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00008000&
      Height          =   270
      Index           =   7
      Left            =   5040
      TabIndex        =   54
      Top             =   4440
      Visible         =   0   'False
      Width           =   735
   End
   Begin VB.Label Hora 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
      Caption         =   " Label1 "
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00008000&
      Height          =   270
      Index           =   8
      Left            =   5040
      TabIndex        =   55
      Top             =   4800
      Visible         =   0   'False
      Width           =   735
   End
   Begin VB.Image imgTabla 
      Height          =   1575
      Left            =   360
      Picture         =   "frmResultados.frx":2BEB9
      Top             =   4680
      Width           =   6135
   End
End
Attribute VB_Name = "frmResultados"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Option Explicit


Const a = 1           'Constantes con las letras
Const B = 2
Const C = 3
Const D = 4
Const E = 5
Const F = 6
Const G = 7
Const H = 8

' Para el txtGoles (saber en que esta)

Const I_Grupos = 1
Const I_Octavos = 2
Const I_Cuartos = 3
Const I_Semi = 4
Const I_Tercero = 5
Const I_Final = 6

Dim Instancia As Integer
Dim DefEmpates As Integer
Dim Empate As Integer

Function Gano(E1 As Integer, E2 As Integer)
   Dim i   As Integer    'Contador
   Dim pE1 As Integer    'Equipo 1 del partido
   Dim pE2 As Integer    'Equipo 2 del partido
   Dim G1  As Integer    'Goles del equipo 1
   Dim G2  As Integer    'Goles del equipo 2
      
   Gano = False
   
   For i = 1 To 6
      pE1 = Grupo(NGrupo).Partido(i).Equipo(1)
      pE2 = Grupo(NGrupo).Partido(i).Equipo(2)
      G1 = Grupo(NGrupo).Partido(i).Goles(1)
      G2 = Grupo(NGrupo).Partido(i).Goles(2)
      
      'Calculo las dos posibilidades (puede ser Equipo 1 o 2 del partido)
      If ((pE1 = E1) And (pE2 = E2)) Then
         If txtGoles(i * 2 - 1) > txtGoles(i * 2) Then Gano = True
      End If
      
      If ((pE2 = E1) And (pE1 = E2)) Then
         If txtGoles(i * 2) > txtGoles(i * 2 - 1) Then Gano = True
      End If
   Next i
End Function

Private Function Mejor(E1 As Integer, E2 As Integer)
   'Me dice si un equipo es mejor que otro REALMENTE en la tabla
   
   Mejor = True
   
   If Tabla(NGrupo, E2).PTS = Tabla(NGrupo, E1).PTS Then
      If Tabla(NGrupo, E2).DG = Tabla(NGrupo, E1).DG Then
         If Tabla(NGrupo, E2).GF = Tabla(NGrupo, E1).GF Then
            If Not Gano(Tabla(NGrupo, E1).Equipo, Tabla(NGrupo, E2).Equipo) Then
               If Not Gano(Tabla(NGrupo, E2).Equipo, Tabla(NGrupo, E1).Equipo) Then
                  Mejor = False
               End If
            End If
         End If
      End If
   End If
End Function
Private Sub MostrarTabla()
   'Muestro los datos en pantalla
   
   Dim i As Integer
   
   For i = 1 To 4
      lblPuntos(i) = Tabla(NGrupo, i).PTS
      lblPJ(i) = Tabla(NGrupo, i).PJ
      lblG(i) = Tabla(NGrupo, i).G
      lblP(i) = Tabla(NGrupo, i).P
      lblE(i) = Tabla(NGrupo, i).E
      lblGF(i) = Tabla(NGrupo, i).GF
      lblGC(i) = Tabla(NGrupo, i).GC
      lblDG(i) = Tabla(NGrupo, i).DG
      lblTabla(i) = Grupo(NGrupo).Equipo(Tabla(NGrupo, i).Equipo)
      If Tabla(NGrupo, i).Clasif Then lblTabla(i).ForeColor = QBColor(14) Else lblTabla(i).ForeColor = QBColor(15)
   Next i
End Sub

Private Sub OcultarLetras()
   Dim i As Integer
   
   btnA.Visible = False
   btnB.Visible = False
   btnC.Visible = False
   btnD.Visible = False
   btnE.Visible = False
   btnF.Visible = False
   btnG.Visible = False
   btnH.Visible = False
   
   
   For i = 1 To 4
      lblTabla(i).Visible = False
      lblPuntos(i).Visible = False
      lblPJ(i).Visible = False
      lblG(i).Visible = False
      lblP(i).Visible = False
      lblE(i).Visible = False
      lblGF(i).Visible = False
      lblGC(i).Visible = False
      lblDG(i).Visible = False
   Next i
   
   For i = 1 To 9
      Titulos(i).Visible = False
   Next i
   
   Line1.Visible = False
   Line2.Visible = False
   imgTabla.Visible = False
End Sub

Private Sub OrdenarTabla()
   'Ordena la tabla con los siguietes lineamientos
   'Primero los PUNTOS
   'Despues la  DIFERENCIA de GOL
   'Despues los GOLES A FAVOR
   'Despues el  GANADOR del partido entre los que igualan
   
   Dim i As Integer
   Dim j As Integer
   
   For i = 1 To 3
      For j = 3 To i Step -1
         If Tabla(NGrupo, j + 1).PTS > Tabla(NGrupo, j).PTS Then
            Cambiar Tabla(NGrupo, j + 1), Tabla(NGrupo, j)
         Else
            If Tabla(NGrupo, j + 1).PTS = Tabla(NGrupo, j).PTS Then
               If Tabla(NGrupo, j + 1).DG > Tabla(NGrupo, j).DG Then
                  Cambiar Tabla(NGrupo, j + 1), Tabla(NGrupo, j)
               Else
                  If Tabla(NGrupo, j + 1).DG = Tabla(NGrupo, j).DG Then
                     If Tabla(NGrupo, j + 1).GF > Tabla(NGrupo, j).GF Then
                        Cambiar Tabla(NGrupo, j + 1), Tabla(NGrupo, j)
                     Else
                        If Tabla(NGrupo, j + 1).GF = Tabla(NGrupo, j).GF Then
                           If Gano(Tabla(NGrupo, j + 1).Equipo, Tabla(NGrupo, j).Equipo) Then
                              Cambiar Tabla(NGrupo, j + 1), Tabla(NGrupo, j)
                           End If
                        End If
                     End If
                  End If
               End If
            End If
         End If
      Next j
   Next i
End Sub
Private Sub ReiniciarPartidosCuartos(NroOctavos As Integer)
   Dim i As Integer
   
   For i = 1 To 4
      If (Cuartos(i).Puesto(1).ElimNro = NroOctavos) Or (Cuartos(i).Puesto(2).ElimNro = NroOctavos) Then
         Cuartos(i).Equipo(1) = 0
         Cuartos(i).Equipo(2) = 0
         Cuartos(i).Ganador = 0
         Cuartos(i).Jugado = False
         
         ReiniciarPartidosSemi (i)
      End If
   Next i
End Sub

Private Sub ReiniciarPartidosFinales()
   Tercero.Ganador = 0
   Tercero.Equipo(1) = 0
   Tercero.Equipo(2) = 0
   Tercero.Jugado = False
         
   Final.Ganador = 0
   Final.Equipo(1) = 0
   Final.Equipo(2) = 0
   Final.Jugado = False
End Sub

Private Sub ReiniciarPartidosOctavos()
   Dim i As Integer
   
   For i = 1 To 8
      If (Octavos(i).Puesto(1).Grupo = NGrupo) Or (Octavos(i).Puesto(2).Grupo = NGrupo) Then
         Octavos(i).Ganador = 0
         Octavos(i).Equipo(1) = 0
         Octavos(i).Equipo(2) = 0
         Octavos(i).Jugado = False
         
         ReiniciarPartidosCuartos i
      End If
   Next i
End Sub
Private Sub ReiniciarPartidosSemi(NroCuartos As Integer)
   Dim i As Integer
   
   For i = 1 To 2
      If (Semi(i).Puesto(1).ElimNro = NroCuartos) Or (Semi(i).Puesto(2).ElimNro = NroCuartos) Then
         Semi(i).Ganador = 0
         Semi(i).Equipo(1) = 0
         Semi(i).Equipo(2) = 0
         Semi(i).Jugado = False
         
         ReiniciarPartidosFinales
      End If
   Next i
End Sub
Public Sub VerCampeon()
   lblCampeon.Visible = True
   If Final.Ganador <> 0 Then lblCampeon = Final.Nombre(Final.Ganador) Else lblCampeon = ""
End Sub

Public Sub VerPartidos(n As Integer)
   'Pone o quita de la pantalla el campo para otro partido
   Dim i As Integer
   
   For i = 1 To n
      Equipo1(i).Visible = True
      Equipo2(i).Visible = True
      Lugar(i).Visible = True
      Dia(i).Visible = True
      Hora(i).Visible = True
      txtGoles(i * 2 - 1).Visible = True
      txtGoles(i * 2).Visible = True
   Next i
   
   For i = n + 1 To 8
      Equipo1(i).Visible = False
      Equipo2(i).Visible = False
      Lugar(i).Visible = False
      Dia(i).Visible = False
      Hora(i).Visible = False
      txtGoles(i * 2 - 1).Visible = False
      txtGoles(i * 2).Visible = False
   Next i
End Sub

Private Sub btnAMasc_Click()
   If DefEmpates <> 0 Then
      Beep
      Exit Sub
   End If
   
   btnB.Visible = False
   btnC.Visible = False
   btnD.Visible = False
   btnE.Visible = False
   btnF.Visible = False
   btnG.Visible = False
   btnH.Visible = False
   
   btnA.Visible = True
   
   NGrupo = a
   CargarDatosGrupo
End Sub

Private Sub btnBMasc_Click()
   If DefEmpates <> 0 Then
      Beep
      Exit Sub
   End If
   
   btnA.Visible = False
   btnC.Visible = False
   btnD.Visible = False
   btnE.Visible = False
   btnF.Visible = False
   btnG.Visible = False
   btnH.Visible = False
   
   btnB.Visible = True
   
   NGrupo = B
   CargarDatosGrupo
End Sub


Private Sub btnCMasc_Click()
   If DefEmpates <> 0 Then
      Beep
      Exit Sub
   End If
   
   btnA.Visible = False
   btnB.Visible = False
   btnD.Visible = False
   btnE.Visible = False
   btnF.Visible = False
   btnG.Visible = False
   btnH.Visible = False
   
   btnC.Visible = True
   
   NGrupo = C
   CargarDatosGrupo
End Sub


Private Sub btnCuartosMasc_Click()
   If DefEmpates <> 0 Then
      Beep
      Exit Sub
   End If
   
   Instancia = I_Cuartos
   
   imgCopa.Visible = False
   lblCampeon.Visible = False
   btnGrupos.Visible = False
   btnOctavos.Visible = False
   btnSemi.Visible = False
   btnTercero.Visible = False
   btnFinal.Visible = False
   
   btnCuartos.Visible = True
   btnLetras.Visible = False
   
   OcultarLetras
   lblInstancia = "Cuartos de final"

   VerPartidos 4
   
   CargarDatosOctavos
   CargarDatosCuartos
   MostrarDatosCuartos
End Sub

Private Sub btnDMasc_Click()
   If DefEmpates <> 0 Then
      Beep
      Exit Sub
   End If
   
   btnA.Visible = False
   btnB.Visible = False
   btnC.Visible = False
   btnE.Visible = False
   btnF.Visible = False
   btnG.Visible = False
   btnH.Visible = False
   
   btnD.Visible = True

   NGrupo = D
   CargarDatosGrupo
End Sub

Private Sub btnEMasc_Click()
   If DefEmpates <> 0 Then
      Beep
      Exit Sub
   End If
   
   btnA.Visible = False
   btnB.Visible = False
   btnC.Visible = False
   btnD.Visible = False
   btnF.Visible = False
   btnG.Visible = False
   btnH.Visible = False
   
   btnE.Visible = True

   NGrupo = E
   CargarDatosGrupo
End Sub

Private Sub btnFinalMasc_Click()
   If DefEmpates <> 0 Then
      Beep
      Exit Sub
   End If
   
   Instancia = I_Final
   
   btnGrupos.Visible = False
   btnOctavos.Visible = False
   btnCuartos.Visible = False
   btnSemi.Visible = False
   btnTercero.Visible = False
   
   btnFinal.Visible = True
   btnLetras.Visible = False

   OcultarLetras
   lblInstancia = "FINAL"
   
   VerPartidos 1
   
   imgCopa.Visible = True
   VerCampeon
   
   CargarDatosOctavos
   CargarDatosCuartos
   CargarDatosSemi
   CargarDatosFinal
   MostrarDatosFinal
End Sub


Private Sub btnFMasc_Click()
   If DefEmpates <> 0 Then
      Beep
      Exit Sub
   End If
   
   btnA.Visible = False
   btnB.Visible = False
   btnC.Visible = False
   btnD.Visible = False
   btnE.Visible = False
   btnG.Visible = False
   btnH.Visible = False
   
   btnF.Visible = True
   
   NGrupo = F
   CargarDatosGrupo
End Sub


Private Sub btnGMasc_Click()
   If DefEmpates <> 0 Then
      Beep
      Exit Sub
   End If
   
   btnA.Visible = False
   btnB.Visible = False
   btnC.Visible = False
   btnD.Visible = False
   btnE.Visible = False
   btnF.Visible = False
   btnH.Visible = False
   
   btnG.Visible = True

   NGrupo = G
   CargarDatosGrupo
End Sub

Private Sub btnGruposMasc_Click()
   If DefEmpates <> 0 Then
      Beep
      Exit Sub
   End If
   
  Instancia = I_Grupos
  lblInstancia = ""
   
   Dim i
   
   imgCopa.Visible = False
   lblCampeon.Visible = False
   btnOctavos.Visible = False
   btnCuartos.Visible = False
   btnSemi.Visible = False
   btnTercero.Visible = False
   btnFinal.Visible = False
   
   btnGrupos.Visible = True
   btnLetras.Visible = True
   
   Select Case NGrupo
      Case 1: btnA.Visible = True
      Case 2: btnB.Visible = True
      Case 3: btnC.Visible = True
      Case 4: btnD.Visible = True
      Case 5: btnE.Visible = True
      Case 6: btnF.Visible = True
      Case 7: btnG.Visible = True
      Case 8: btnH.Visible = True
   End Select
   
   For i = 1 To 4
      lblTabla(i).Visible = True
      lblPuntos(i).Visible = True
      lblPJ(i).Visible = True
      lblG(i).Visible = True
      lblP(i).Visible = True
      lblE(i).Visible = True
      lblGF(i).Visible = True
      lblGC(i).Visible = True
      lblDG(i).Visible = True
   Next i
   
   For i = 1 To 9
      Titulos(i).Visible = True
   Next i
   
   Line1.Visible = True
   Line2.Visible = True
   imgTabla.Visible = True
   
   VerPartidos 6
   CargarDatosGrupo
End Sub

Private Sub btnHMasc_Click()
   If DefEmpates <> 0 Then
      Beep
      Exit Sub
   End If
   
   btnA.Visible = False
   btnB.Visible = False
   btnC.Visible = False
   btnD.Visible = False
   btnE.Visible = False
   btnF.Visible = False
   btnG.Visible = False
   
   btnH.Visible = True
   
   NGrupo = H
   CargarDatosGrupo
End Sub

Private Sub btnOctavosMasc_Click()
   If DefEmpates <> 0 Then
      Beep
      Exit Sub
   End If
   
   Instancia = I_Octavos
   
   imgCopa.Visible = False
   lblCampeon.Visible = False
   btnGrupos.Visible = False
   btnCuartos.Visible = False
   btnSemi.Visible = False
   btnTercero.Visible = False
   btnFinal.Visible = False
   
   btnOctavos.Visible = True
   btnLetras.Visible = False

   OcultarLetras
   lblInstancia = "Octavos de final"
   
   VerPartidos 8
   
   CargarDatosOctavos
   MostrarDatosOctavos
End Sub


Private Sub btnSalirMasc_Click()
   If DefEmpates <> 0 Then
      Beep
      Exit Sub
   End If
   
   GrabarDatosArchivo
   frmResultados.Hide
End Sub

Private Sub btnSemiMasc_Click()
   If DefEmpates <> 0 Then
      Beep
      Exit Sub
   End If
   
   Instancia = I_Semi
   
   imgCopa.Visible = False
   lblCampeon.Visible = False
   btnGrupos.Visible = False
   btnOctavos.Visible = False
   btnCuartos.Visible = False
   btnTercero.Visible = False
   btnFinal.Visible = False
   
   btnSemi.Visible = True
   btnLetras.Visible = False

   OcultarLetras
   lblInstancia = "Semifinales"
   
   VerPartidos 2
   
   CargarDatosOctavos
   CargarDatosCuartos
   CargarDatosSemi
   MostrarDatosSemi
End Sub

Private Sub MostrarDatosSemi()
   'Pongo los datos en la pantalla
   Dim i As Integer
   
   For i = 1 To 2
      Lugar(i) = " " + Semi(i).Lugar + " "
      Dia(i) = " " + Semi(i).Dia + " "
      Hora(i) = " " + Semi(i).Hora + " "
      Equipo1(i) = " " + RTrim$(Semi(i).Nombre(1)) + " "
      Equipo2(i) = " " + RTrim$(Semi(i).Nombre(2)) + " "
   
      txtGoles(i * 2 - 1).Text = ""
      txtGoles(i * 2).Text = ""
      Equipo1(i).ForeColor = Azul
      Equipo2(i).ForeColor = Azul
      
      If (Semi(i).Equipo(1) <> 0) And (Semi(i).Equipo(2) <> 0) Then
         HabilitarPartido i
         
         If Semi(i).Jugado Then
            txtGoles(i * 2 - 1).Text = Semi(i).Goles(1)
            txtGoles(i * 2).Text = Semi(i).Goles(2)
            
            If Semi(i).Ganador = 1 Then
              Equipo1(i).ForeColor = Rojo
            Else
              Equipo2(i).ForeColor = Rojo
            End If
         End If
      Else
         DesHabilitarPartido i
      End If
   Next i
End Sub

Private Sub btnTerceroMasc_Click()
   If DefEmpates <> 0 Then
      Beep
      Exit Sub
   End If
   
   Instancia = I_Tercero
   
   imgCopa.Visible = False
   lblCampeon.Visible = False
   btnGrupos.Visible = False
   btnOctavos.Visible = False
   btnCuartos.Visible = False
   btnSemi.Visible = False
   btnFinal.Visible = False
   
   btnTercero.Visible = True
   btnLetras.Visible = False

   OcultarLetras
   lblInstancia = "Tercer puesto"
   
   VerPartidos 1
   
   CargarDatosOctavos
   CargarDatosCuartos
   CargarDatosSemi
   CargarDatosTercero
   MostrarDatosTercero
End Sub

Private Sub MostrarDatosTercero()
   'Pongo los datos en la pantalla
   Lugar(1) = " " + Tercero.Lugar + " "
   Dia(1) = " " + Tercero.Dia + " "
   Hora(1) = " " + Tercero.Hora + " "
   Equipo1(1) = " " + RTrim$(Tercero.Nombre(1)) + " "
   Equipo2(1) = " " + RTrim$(Tercero.Nombre(2)) + " "
   
   txtGoles(1).Text = ""
   txtGoles(2).Text = ""
   Equipo1(1).ForeColor = Azul
   Equipo2(1).ForeColor = Azul
      
   If (Tercero.Equipo(1) <> 0) And (Tercero.Equipo(2) <> 0) Then
      HabilitarPartido 1
         
      If Tercero.Jugado Then
         txtGoles(1).Text = Tercero.Goles(1)
         txtGoles(2).Text = Tercero.Goles(2)
            
         If Tercero.Ganador = 1 Then
            Equipo1(1).ForeColor = Rojo
         Else
            Equipo2(1).ForeColor = Rojo
         End If
      End If
   Else
      DesHabilitarPartido 1
   End If
End Sub

Private Sub MostrarDatosFinal()
   'Pongo los datos en la pantalla
   Lugar(1) = " " + Final.Lugar + " "
   Dia(1) = " " + Final.Dia + " "
   Hora(1) = " " + Final.Hora + " "
   Equipo1(1) = " " + RTrim$(Final.Nombre(1)) + " "
   Equipo2(1) = " " + RTrim$(Final.Nombre(2)) + " "
   
   txtGoles(1).Text = ""
   txtGoles(2).Text = ""
   Equipo1(1).ForeColor = Azul
   Equipo2(1).ForeColor = Azul
      
   If (Final.Equipo(1) <> 0) And (Final.Equipo(2) <> 0) Then
      HabilitarPartido 1
         
      If Final.Jugado Then
         txtGoles(1).Text = Final.Goles(1)
         txtGoles(2).Text = Final.Goles(2)
            
         If Final.Ganador = 1 Then
            Equipo1(1).ForeColor = Rojo
         Else
            Equipo2(1).ForeColor = Rojo
         End If
      End If
   Else
      DesHabilitarPartido 1
   End If
   
   VerCampeon    'Muestro el campeon
End Sub

Private Sub Form_Deactivate()
   frmMenu.imgCreditos.Visible = True
End Sub

Private Sub Form_Load()
   NGrupo = a
   Instancia = I_Grupos
   
   CargarDatosGrupo
   
   btnGruposMasc_Click
End Sub

Public Sub CargarDatosGrupo()
   Dim i As Integer
   
   'Cargo los goles que ya anotaron
   
   For i = 1 To 12
      txtGoles(i) = ""
   Next i
      
   'Habilito y deshabilito la entrada de resultados para determinados
   'partidos. Tambien vuelvo a mostrar el resultado.
   
   For i = 6 To 1 Step -1
      If Grupo(NGrupo).Partido(i).Goles(1) <> -1 Then
         txtGoles(i * 2 - 1) = Grupo(NGrupo).Partido(i).Goles(1)
         txtGoles(i * 2) = Grupo(NGrupo).Partido(i).Goles(2)
      End If
   Next i
   
   
   For i = 1 To 6
      Equipo1(i) = " " + RTrim$(Grupo(NGrupo).Equipo(Grupo(NGrupo).Partido(i).Equipo(1))) + " "
      Equipo2(i) = " " + RTrim$(Grupo(NGrupo).Equipo(Grupo(NGrupo).Partido(i).Equipo(2))) + " "
      
      Equipo1(i).ForeColor = Azul
      Equipo2(i).ForeColor = Azul
        
      Lugar(i) = " " + Grupo(NGrupo).Partido(i).Lugar + " "
      Dia(i) = " " + Grupo(NGrupo).Partido(i).Dia + " "
      Hora(i) = " " + Grupo(NGrupo).Partido(i).Hora + " "
      HabilitarPartido i
   Next i
   
   ActualizarTabla
End Sub

Private Sub ActualizarTabla()
   Dim i, PosTabla1, PosTabla2            'Posicion en la tabla de los equipos
                                          'ya clasificados
                                          
   CalcularTabla                          'Calulo todo
   OrdenarTabla                           'Ordeno de primero a ultimo
   
   'Chequeo por empates si no se habia hecho antes o si hubo una modificacion
   'Si se jugaron los 6, y ya se calcularon los empates, pongo los ya
   'clasificados arriba
   
   If Grupo(NGrupo).PJugados = 6 Then
      If Not Grupo(NGrupo).DefEmpate Then
         Empates
         
         If DefEmpates = 0 Then
            Grupo(NGrupo).Clasifs(1) = Tabla(NGrupo, 1).Equipo
            Grupo(NGrupo).Clasifs(2) = Tabla(NGrupo, 2).Equipo
         End If
      Else
         For i = 1 To 4
            If Tabla(NGrupo, i).Equipo = Grupo(NGrupo).Clasifs(1) Then PosTabla1 = i
            If Tabla(NGrupo, i).Equipo = Grupo(NGrupo).Clasifs(2) Then PosTabla2 = i
         Next i
         
         Cambiar Tabla(NGrupo, 1), Tabla(NGrupo, PosTabla1)
         Cambiar Tabla(NGrupo, 2), Tabla(NGrupo, PosTabla2)
         
         Tabla(NGrupo, 1).Clasif = True
         Tabla(NGrupo, 2).Clasif = True
      End If
   End If
   
   MostrarTabla                           'Muestro la tabla en pantalla
End Sub

Private Sub CalcularTabla()
   'Calcula todos los valores de la tabla
   
   Dim i  As Integer    'Contador
   Dim E1 As Integer    'Numero equipo 1
   Dim E2 As Integer    'Numero equipo 2
   Dim G1 As Integer    'Goles equipo 1
   Dim G2 As Integer    'Goles equipo 2
   
   
   'Inicializar la tabla de este grupo
   
   For i = 1 To 4
      Tabla(NGrupo, i).Equipo = i
      Tabla(NGrupo, i).PTS = 0
      Tabla(NGrupo, i).PJ = 0
      Tabla(NGrupo, i).G = 0
      Tabla(NGrupo, i).P = 0
      Tabla(NGrupo, i).E = 0
      Tabla(NGrupo, i).GF = 0
      Tabla(NGrupo, i).GC = 0
      Tabla(NGrupo, i).DG = 0
      Tabla(NGrupo, i).Clasif = False
   Next i
   
   'Cargo los datos en la tabla
   
   For i = 1 To 6
      'Cargo los equipos y goles de cada uno
      E1 = Grupo(NGrupo).Partido(i).Equipo(1)
      E2 = Grupo(NGrupo).Partido(i).Equipo(2)
      G1 = Val(txtGoles(i * 2 - 1))
      G2 = Val(txtGoles(i * 2))
      
      If Grupo(NGrupo).Partido(i).Jugado Then
         Tabla(NGrupo, E1).PJ = Tabla(NGrupo, E1).PJ + 1
         Tabla(NGrupo, E2).PJ = Tabla(NGrupo, E2).PJ + 1
         
         'Gano el primero
         If G1 > G2 Then
            Tabla(NGrupo, E1).G = Tabla(NGrupo, E1).G + 1
            Tabla(NGrupo, E2).P = Tabla(NGrupo, E2).P + 1
            Tabla(NGrupo, E1).PTS = Tabla(NGrupo, E1).PTS + 3
         End If
         
         'Gano el segundo
         If G1 < G2 Then
            Tabla(NGrupo, E1).P = Tabla(NGrupo, E1).P + 1
            Tabla(NGrupo, E2).G = Tabla(NGrupo, E2).G + 1
            Tabla(NGrupo, E2).PTS = Tabla(NGrupo, E2).PTS + 3
         End If
         
         'Empate
         If G1 = G2 Then
            Tabla(NGrupo, E1).E = Tabla(NGrupo, E1).E + 1
            Tabla(NGrupo, E2).E = Tabla(NGrupo, E2).E + 1
            Tabla(NGrupo, E1).PTS = Tabla(NGrupo, E1).PTS + 1
            Tabla(NGrupo, E2).PTS = Tabla(NGrupo, E2).PTS + 1
         End If
         
         Tabla(NGrupo, E1).GF = Tabla(NGrupo, E1).GF + G1
         Tabla(NGrupo, E1).GC = Tabla(NGrupo, E1).GC + G2
         Tabla(NGrupo, E2).GF = Tabla(NGrupo, E2).GF + G2
         Tabla(NGrupo, E2).GC = Tabla(NGrupo, E2).GC + G1
         
         Tabla(NGrupo, E1).DG = Tabla(NGrupo, E1).GF - Tabla(NGrupo, E1).GC
         Tabla(NGrupo, E2).DG = Tabla(NGrupo, E2).GF - Tabla(NGrupo, E2).GC
         
         Grupo(NGrupo).Partido(i).Goles(1) = G1
         Grupo(NGrupo).Partido(i).Goles(2) = G2
      End If
   Next i
End Sub
Private Sub Cambiar(a As T_Tabla, B As T_Tabla)
   Dim Aux As T_Tabla
   
   Aux = a
   a = B
   B = Aux
End Sub
Private Sub Empates()
   Dim i As Integer
   
   Empate = 0
   'Chequeo empates con el primer puesto
   
   If Mejor(1, 2) Then
      Tabla(NGrupo, 1).Clasif = True      'No hay empate, el 1er va
                                          
      'Chequeo empates con el segundo puesto
      
      If Mejor(2, 3) Then                 'Segundo solo, clasifica
         Tabla(NGrupo, 2).Clasif = True
      Else
         If Mejor(2, 4) Then              'Empate entre el 2do y 3ro
            Empate = 23
         Else
            Empate = 234                  'Empate entre los 3 ultimos
         End If
      End If
   Else
      If Mejor(1, 3) Then                    'Hay empate entre el 1er y
         Tabla(NGrupo, 1).Clasif = True      'el 2do, los dos van
         Tabla(NGrupo, 2).Clasif = True
         Empate = 12
      Else
         If Mejor(1, 4) Then               'Hay empate entre los 3
            Empate = 123                   'primeros
         Else
            Empate = 1234                     'Hay empate entre los 4
         End If                               'primeros
      End If
   End If
   
   Select Case Empate
      Case 0: Exit Sub
      Case Else
         MsgEmpate.Visible = True
         shpEmpate.Visible = True
         
         Select Case Empate
            Case 12:   DefEmpates = 1: MsgEmpate = "Hay empate entre el 1er y 2do puesto, defina manualmente (con un CLIC en la tabla) el equipo que clasifica en el 1er puesto."
            Case 23:   DefEmpates = 1: MsgEmpate = "Hay empate entre el 2do y 3er puesto, defina manualmente (con un CLIC en la tabla) el equipo que clasifica a los octavos de final."
            Case 234:  DefEmpates = 1: MsgEmpate = "Hay empate entre los últimos 3 puestos, defina manualmente (con un CLIC en la tabla) el equipo que clasifica a los octavos de final."
            Case 123:  DefEmpates = 2: MsgEmpate = "Hay empate entre los primeros 3 puestos, defina manualmente (con dos CLICs tabla) los equipos (en orden) que clasifican a los octavos de final."
            Case 1234: DefEmpates = 2: MsgEmpate = "Hay empate entre TODOS los equipos! defina manualmente (con dos CLIC tabla) los equipos (en orden) que clasifican a los octavos de final."
         End Select
   End Select
End Sub
Private Sub MostrarDatosOctavos()
   'Muestro los datos de los octavos en su Form
   Dim i As Integer
   
   For i = 1 To 8
      'Pongo los datos en la pantalla
      Lugar(i) = " " + Octavos(i).Lugar + " "
      Dia(i) = " " + Octavos(i).Dia + " "
      Hora(i) = " " + Octavos(i).Hora + " "
      Equipo1(i) = " " + RTrim$(Octavos(i).Nombre(1)) + " "
      Equipo2(i) = " " + RTrim$(Octavos(i).Nombre(2)) + " "
      
      txtGoles(i * 2 - 1).Text = ""
      txtGoles(i * 2).Text = ""
      Equipo1(i).ForeColor = Azul
      Equipo2(i).ForeColor = Azul
      
      If (Octavos(i).Equipo(1) <> 0) And (Octavos(i).Equipo(2) <> 0) Then
         HabilitarPartido i
         
         If Octavos(i).Jugado Then
            txtGoles(i * 2 - 1).Text = Octavos(i).Goles(1)
            txtGoles(i * 2).Text = Octavos(i).Goles(2)
            
            If Octavos(i).Ganador = 1 Then
              Equipo1(i).ForeColor = Rojo
            Else
              Equipo2(i).ForeColor = Rojo
            End If
         End If
      Else
         DesHabilitarPartido i
      End If
   Next i
End Sub

Private Sub MostrarDatosCuartos()
   'Pongo los datos en la pantalla
   Dim i As Integer
   
   For i = 1 To 4
      Lugar(i) = " " + Cuartos(i).Lugar + " "
      Dia(i) = " " + Cuartos(i).Dia + " "
      Hora(i) = " " + Cuartos(i).Hora + " "
      Equipo1(i) = " " + RTrim$(Cuartos(i).Nombre(1)) + " "
      Equipo2(i) = " " + RTrim$(Cuartos(i).Nombre(2)) + " "
      
      txtGoles(i * 2 - 1).Text = ""
      txtGoles(i * 2).Text = ""
      Equipo1(i).ForeColor = Azul
      Equipo2(i).ForeColor = Azul
      
      If (Cuartos(i).Equipo(1) <> 0) And (Cuartos(i).Equipo(2) <> 0) Then
         HabilitarPartido i
         
         If Cuartos(i).Jugado Then
            txtGoles(i * 2 - 1).Text = Cuartos(i).Goles(1)
            txtGoles(i * 2).Text = Cuartos(i).Goles(2)
            
            If Cuartos(i).Ganador = 1 Then
              Equipo1(i).ForeColor = Rojo
            Else
              Equipo2(i).ForeColor = Rojo
            End If
         End If
      Else
         DesHabilitarPartido i
      End If
   Next i
End Sub

Private Sub lblTabla_Click(Index As Integer)
   If (Tabla(NGrupo, Index).Clasif <> True) And (Empate <> 12) Then
      Select Case DefEmpates
         Case 1
            Tabla(NGrupo, Index).Clasif = True
            Cambiar Tabla(NGrupo, Index), Tabla(NGrupo, 2)
            
            'Saco el modo para definir empates, y el mensaje
            DefEmpates = 0
            shpEmpate.Visible = False
            MsgEmpate.Visible = False
            
            'Defino en la tabla los ya clasificados
            Grupo(NGrupo).DefEmpate = True
            Grupo(NGrupo).Clasifs(1) = Tabla(NGrupo, 1).Equipo
            Grupo(NGrupo).Clasifs(2) = Tabla(NGrupo, 2).Equipo
         Case 2
            Tabla(NGrupo, Index).Clasif = True
            Cambiar Tabla(NGrupo, Index), Tabla(NGrupo, 1)
            DefEmpates = 1
      End Select
      
      MostrarTabla
   Else
      If (Empate = 12) And (Tabla(NGrupo, Index).Clasif = True) Then
         Cambiar Tabla(NGrupo, Index), Tabla(NGrupo, 1)
         
         'Saco el modo para definir empates, y el mensaje
         DefEmpates = 0
         shpEmpate.Visible = False
         MsgEmpate.Visible = False
            
         'Defino en la tabla los ya clasificados
         Grupo(NGrupo).Clasifs(1) = Tabla(NGrupo, 1).Equipo
         Grupo(NGrupo).Clasifs(2) = Tabla(NGrupo, 2).Equipo
         Grupo(NGrupo).DefEmpate = True
         
         MostrarTabla
      Else
         Beep
      End If
   End If
End Sub

Private Sub txtGoles_GotFocus(Index As Integer)
   If DefEmpates <> 0 Then
      Beep
   End If
End Sub

Private Sub txtGoles_KeyPress(Index As Integer, KeyAscii As Integer)
   If DefEmpates <> 0 Then
      Beep
      Exit Sub
   End If
   
   Select Case Instancia
      Case I_Grupos
         If (KeyAscii = 13) And (txtGoles(Index).Text <> "") Then
            If (Index Mod 2 = 0) Then
               If (txtGoles(Index - 1) <> "") And (txtGoles(Index) <> "") Then
               
                  SendKeys ("{Tab}")
                  KeyAscii = 0
               
                  If Grupo(NGrupo).Partido(Index / 2).Jugado Then
                     Grupo(NGrupo).DefEmpate = False
                     ReiniciarPartidosOctavos
                  Else
                     'Si no es el ultimo, incremento los partidos jugados
                     If Grupo(NGrupo).PJugados < 6 Then
                        Grupo(NGrupo).PJugados = Grupo(NGrupo).PJugados + 1
                     End If
                     
                     'Marco como jugado el partido
                     Grupo(NGrupo).Partido(Index / 2).Jugado = True
                  End If
                  
                  ActualizarTabla
               End If
            Else
               SendKeys ("{Tab}")
               KeyAscii = 0
            End If
         End If
   
      Case I_Octavos
         If (KeyAscii = 13) And (txtGoles(Index).Text <> "") Then
            'Si hace ENTER en el segundo equipo, verifico que haya ingresado
            'los dos campos de goles
            
            If (Index Mod 2 = 0) Then
               If (txtGoles(Index).Text <> "") And (txtGoles(Index - 1).Text <> "") Then
                  'Si hizo un cambio, repercute en todo lo sucesivo
                  If Octavos(Index / 2).Jugado Then ReiniciarPartidosCuartos Index / 2
                  
                  'Cargo los goles de los equipos en el vector
                  Octavos(Index / 2).Goles(1) = Val(txtGoles((Index / 2) * 2 - 1))
                  Octavos(Index / 2).Goles(2) = Val(txtGoles((Index / 2) * 2))
                  
                  'Me fijo cual es el ganador, y si no pregunto por los penales
                  AnalizarGanador Octavos(Index / 2)
                  
                  Octavos(Index / 2).Jugado = True
                  
                  'Ya tengo el certero ganador, lo resalto en la pantalla
                  If Octavos(Index / 2).Ganador = 1 Then
                     Equipo1((Index / 2)).ForeColor = Rojo
                     Equipo2((Index / 2)).ForeColor = Azul
                  Else
                     Equipo2((Index / 2)).ForeColor = Rojo
                     Equipo1((Index / 2)).ForeColor = Azul
                  End If
                  
                  SendKeys ("{Tab}")
                  KeyAscii = 0
               End If
            Else
               SendKeys ("{Tab}")
               KeyAscii = 0
            End If
         End If
      Case I_Cuartos
         If (KeyAscii = 13) And (txtGoles(Index).Text <> "") Then
            'Si hace ENTER en el segundo equipo, verifico que haya ingresado
            'los dos campos de goles
         
            If (Index Mod 2 = 0) Then
               If (txtGoles(Index).Text <> "") And (txtGoles(Index - 1).Text <> "") Then
                  'Si hizo un cambio, repercute en todo lo sucesivo
                  If Cuartos(Index / 2).Jugado Then ReiniciarPartidosSemi Index / 2
                  
                  'Cargo los goles de los equipos en el vector
                  Cuartos(Index / 2).Goles(1) = Val(txtGoles((Index / 2) * 2 - 1))
                  Cuartos(Index / 2).Goles(2) = Val(txtGoles((Index / 2) * 2))
                  
                  'Me fijo cual es el ganador, y si no pregunto por los penales
                  AnalizarGanador Cuartos(Index / 2)
                  
                  Cuartos(Index / 2).Jugado = True
                  'Ya tengo el certero ganador, lo resalto en la pantalla
                  If Cuartos(Index / 2).Ganador = 1 Then
                     Equipo1((Index / 2)).ForeColor = Rojo
                     Equipo2((Index / 2)).ForeColor = Azul
                  Else
                     Equipo2((Index / 2)).ForeColor = Rojo
                     Equipo1((Index / 2)).ForeColor = Azul
                  End If
                  
                  SendKeys ("{Tab}")
                  KeyAscii = 0
               End If
            Else
               SendKeys ("{Tab}")
               KeyAscii = 0
            End If
         End If
      
   Case I_Semi
         If (KeyAscii = 13) And (txtGoles(Index).Text <> "") Then
            'Si hace ENTER en el segundo equipo, verifico que haya ingresado
            'los dos campos de goles
            
            If (Index Mod 2 = 0) Then
               If (txtGoles(Index).Text <> "") And (txtGoles(Index - 1).Text <> "") Then
                  'Si hizo un cambio, repercute en todo lo sucesivo
                  If Semi(Index / 2).Jugado Then ReiniciarPartidosFinales
                  
                  'Cargo los goles de los equipos en el vector
                  Semi(Index / 2).Goles(1) = Val(txtGoles((Index / 2) * 2 - 1))
                  Semi(Index / 2).Goles(2) = Val(txtGoles((Index / 2) * 2))
                  
                  'Me fijo cual es el ganador, y si no pregunto por los penales
                  AnalizarGanador Semi(Index / 2)
                  
                  Semi(Index / 2).Jugado = True
                  
                  'Ya tengo el certero ganador, lo resalto en la pantalla
                  If Semi(Index / 2).Ganador = 1 Then
                     Equipo1((Index / 2)).ForeColor = Rojo
                     Equipo2((Index / 2)).ForeColor = Azul
                  Else
                     Equipo2((Index / 2)).ForeColor = Rojo
                     Equipo1((Index / 2)).ForeColor = Azul
                  End If
            
                  SendKeys ("{Tab}")
                  KeyAscii = 0
               End If
            Else
               SendKeys ("{Tab}")
               KeyAscii = 0
            End If
         End If
      
   Case I_Tercero
         If (KeyAscii = 13) And (txtGoles(Index).Text <> "") Then
            'Si hace ENTER en el segundo equipo, verifico que haya ingresado
            'los dos campos de goles
      
            If (Index Mod 2 = 0) Then
               If (txtGoles(Index).Text <> "") And (txtGoles(Index - 1).Text <> "") Then
                  'Cargo los goles de los equipos en el vector
                  Tercero.Goles(1) = Val(txtGoles(1))
                  Tercero.Goles(2) = Val(txtGoles(2))
                  
                  'Me fijo cual es el ganador, y si no pregunto por los penales
                  AnalizarGanador Tercero
                  
                  Tercero.Jugado = True
                  
                  'Ya tengo el certero ganador, lo resalto en la pantalla
                  If Tercero.Ganador = 1 Then
                     Equipo1(1).ForeColor = Rojo
                     Equipo2(1).ForeColor = Azul
                  Else
                     Equipo2(1).ForeColor = Rojo
                     Equipo1(1).ForeColor = Azul
                  End If
                  
                  SendKeys ("{Tab}")
                  KeyAscii = 0
               End If
            Else
               SendKeys ("{Tab}")
               KeyAscii = 0
            End If
         End If
   
   Case I_Final
         If (KeyAscii = 13) And (txtGoles(Index).Text <> "") Then
            'Si hace ENTER en el segundo equipo, verifico que haya ingresado
            'los dos campos de goles
            
            If (Index Mod 2 = 0) Then
               If (txtGoles(Index).Text <> "") And (txtGoles(Index - 1).Text <> "") Then
                  'Cargo los goles de los equipos en el vector
                  Final.Goles(1) = Val(txtGoles(1))
                  Final.Goles(2) = Val(txtGoles(2))
            
                  'Me fijo cual es el ganador, y si no pregunto por los penales
                  AnalizarGanador Final
                  
                  Final.Jugado = True
                  VerCampeon            'Muestro el campeon
                  
                  'Ya tengo el certero ganador, lo resalto en la pantalla
                  If Final.Ganador = 1 Then
                     Equipo1(1).ForeColor = Rojo
                     Equipo2(1).ForeColor = Azul
                  Else
                     Equipo2(1).ForeColor = Rojo
                     Equipo1(1).ForeColor = Azul
                  End If
                  
                  SendKeys ("{Tab}")
                  KeyAscii = 0
               End If
            Else
               SendKeys ("{Tab}")
               KeyAscii = 0
            End If
         End If
   End Select
End Sub


