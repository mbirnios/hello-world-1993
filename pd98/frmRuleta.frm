VERSION 5.00
Object = "{288F1520-FAC4-11CE-B16F-00AA0060D93D}#1.0#0"; "MCIWNDX.OCX"
Object = "{6B7E6392-850A-101B-AFC0-4210102A8DA7}#1.1#0"; "COMCTL32.OCX"
Begin VB.Form frmRuleta 
   AutoRedraw      =   -1  'True
   BackColor       =   &H00C0C0C0&
   BorderStyle     =   1  'Fixed Single
   Caption         =   "Plata Dulce 98'  (Ruleta Virtual)"
   ClientHeight    =   6825
   ClientLeft      =   45
   ClientTop       =   330
   ClientWidth     =   9510
   Icon            =   "frmRuleta.frx":0000
   LinkTopic       =   "Form1"
   MaxButton       =   0   'False
   MinButton       =   0   'False
   ScaleHeight     =   6825
   ScaleWidth      =   9510
   StartUpPosition =   2  'CenterScreen
   WindowState     =   2  'Maximized
   Begin VB.Frame AyudaFrame 
      Caption         =   " Ayuda de la Ruleta Virtual "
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
      Height          =   6855
      Left            =   0
      TabIndex        =   22
      Top             =   0
      Visible         =   0   'False
      Width           =   9600
      Begin VB.CommandButton cmdARegresar 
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
         Picture         =   "frmRuleta.frx":030A
         Style           =   1  'Graphical
         TabIndex        =   26
         Top             =   5520
         Width           =   2535
      End
      Begin VB.PictureBox Picture1 
         Appearance      =   0  'Flat
         AutoSize        =   -1  'True
         BackColor       =   &H80000005&
         BorderStyle     =   0  'None
         ForeColor       =   &H80000008&
         Height          =   2040
         Left            =   3480
         Picture         =   "frmRuleta.frx":074C
         ScaleHeight     =   2040
         ScaleWidth      =   2400
         TabIndex        =   25
         Top             =   4440
         Width           =   2400
      End
      Begin VB.PictureBox Picture2 
         Appearance      =   0  'Flat
         AutoSize        =   -1  'True
         BackColor       =   &H80000005&
         BorderStyle     =   0  'None
         ForeColor       =   &H80000008&
         Height          =   1905
         Left            =   600
         Picture         =   "frmRuleta.frx":0F2D
         ScaleHeight     =   1905
         ScaleWidth      =   2400
         TabIndex        =   24
         Top             =   4560
         Width           =   2400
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
         TabIndex        =   27
         TabStop         =   0   'False
         Text            =   "frmRuleta.frx":1D11
         Top             =   360
         Width           =   8655
      End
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
         TabIndex        =   23
         Text            =   "frmRuleta.frx":271D
         Top             =   360
         Visible         =   0   'False
         Width           =   1695
      End
   End
   Begin VB.Frame frmLeyenda 
      Caption         =   " Leyenda "
      ForeColor       =   &H00C000C0&
      Height          =   2295
      Left            =   6720
      TabIndex        =   13
      Top             =   3480
      Visible         =   0   'False
      Width           =   2535
      Begin VB.Label Label3 
         Caption         =   "Fichas que se ganan o pierden"
         Height          =   435
         Index           =   1
         Left            =   960
         TabIndex        =   20
         Top             =   1800
         Width           =   1185
      End
      Begin VB.Label Label4 
         AutoSize        =   -1  'True
         BackStyle       =   0  'Transparent
         Caption         =   "X"
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   8.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00FFFFFF&
         Height          =   195
         Index           =   3
         Left            =   450
         TabIndex        =   19
         Top             =   1920
         Width           =   135
      End
      Begin VB.Label Label4 
         AutoSize        =   -1  'True
         BackStyle       =   0  'Transparent
         Caption         =   "X"
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   8.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00FFFFFF&
         Height          =   195
         Index           =   1
         Left            =   450
         TabIndex        =   18
         Top             =   990
         Width           =   135
      End
      Begin VB.Label Label4 
         AutoSize        =   -1  'True
         BackStyle       =   0  'Transparent
         Caption         =   "X"
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   8.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00FFFFFF&
         Height          =   195
         Index           =   0
         Left            =   450
         TabIndex        =   17
         Top             =   510
         Width           =   135
      End
      Begin VB.Shape Shape1 
         BorderColor     =   &H00FFFFFF&
         FillColor       =   &H00800000&
         FillStyle       =   0  'Solid
         Height          =   300
         Index           =   2
         Left            =   360
         Shape           =   3  'Circle
         Top             =   1420
         Width           =   300
      End
      Begin VB.Shape Shape1 
         BorderColor     =   &H000000FF&
         FillColor       =   &H00800000&
         FillStyle       =   0  'Solid
         Height          =   300
         Index           =   1
         Left            =   360
         Shape           =   3  'Circle
         Top             =   940
         Width           =   300
      End
      Begin VB.Shape Shape1 
         BorderColor     =   &H0000FFFF&
         FillColor       =   &H00800000&
         FillStyle       =   0  'Solid
         Height          =   300
         Index           =   0
         Left            =   360
         Shape           =   3  'Circle
         Top             =   460
         Width           =   300
      End
      Begin VB.Label Label3 
         AutoSize        =   -1  'True
         Caption         =   "Número Neutro"
         Height          =   195
         Index           =   0
         Left            =   960
         TabIndex        =   16
         Top             =   1440
         Width           =   1080
      End
      Begin VB.Label Label2 
         AutoSize        =   -1  'True
         Caption         =   "Número Perdedor"
         Height          =   195
         Left            =   960
         TabIndex        =   15
         Top             =   960
         Width           =   1245
      End
      Begin VB.Label Label1 
         AutoSize        =   -1  'True
         Caption         =   "Número Ganador"
         Height          =   195
         Left            =   960
         TabIndex        =   14
         Top             =   480
         Width           =   1215
      End
      Begin VB.Line Line4 
         BorderColor     =   &H00800000&
         X1              =   0
         X2              =   2520
         Y1              =   240
         Y2              =   240
      End
   End
   Begin VB.PictureBox picCaricat 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H80000005&
      BorderStyle     =   0  'None
      ForeColor       =   &H80000008&
      Height          =   2355
      Left            =   6840
      Picture         =   "frmRuleta.frx":2F77
      ScaleHeight     =   2355
      ScaleWidth      =   2355
      TabIndex        =   7
      Top             =   3480
      Width           =   2355
   End
   Begin VB.CommandButton cmdRegresar 
      Caption         =   "Regresar"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   495
      Left            =   8160
      TabIndex        =   5
      ToolTipText     =   " Regresa al menú principal "
      Top             =   6000
      Width           =   1335
   End
   Begin VB.CommandButton cmdAyuda 
      Caption         =   "Ayuda !"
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
      Left            =   6720
      Style           =   1  'Graphical
      TabIndex        =   4
      ToolTipText     =   " Pantalla de ayuda "
      Top             =   6000
      Width           =   1095
   End
   Begin VB.CommandButton cmdRepetir 
      Caption         =   "Repetir última jugada"
      Height          =   495
      Left            =   1800
      Style           =   1  'Graphical
      TabIndex        =   3
      ToolTipText     =   " Hace la misma apuesta que antes "
      Top             =   6000
      Width           =   1335
   End
   Begin VB.CommandButton cmdChance 
      Caption         =   "Libro de Jugadas de Chance"
      Height          =   495
      Left            =   5040
      Style           =   1  'Graphical
      TabIndex        =   2
      ToolTipText     =   " Permite evaluar y usar una combinación de chance "
      Top             =   6000
      Width           =   1455
   End
   Begin VB.CommandButton cmdDetalles 
      Caption         =   "Detalles de la Jugada"
      Height          =   495
      Left            =   3360
      Style           =   1  'Graphical
      TabIndex        =   1
      ToolTipText     =   " Ingresa a una pantalla con datos más detallados acerca de la jugada "
      Top             =   6000
      Width           =   1455
   End
   Begin VB.CommandButton cmdNuevo 
      Caption         =   "Comenzar de Nuevo"
      Height          =   495
      Left            =   120
      Style           =   1  'Graphical
      TabIndex        =   0
      ToolTipText     =   " Reinicia todos los valores, y comienza a jugar de nuevo "
      Top             =   6000
      Width           =   1455
   End
   Begin VB.PictureBox picRuleta 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H80000005&
      BorderStyle     =   0  'None
      FillColor       =   &H00800000&
      FillStyle       =   0  'Solid
      BeginProperty Font 
         Name            =   "MS Serif"
         Size            =   6.75
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FFFFFF&
      Height          =   3450
      Left            =   0
      Picture         =   "frmRuleta.frx":3750
      ScaleHeight     =   3450
      ScaleWidth      =   9600
      TabIndex        =   8
      Top             =   0
      Width           =   9600
      Begin VB.CommandButton cmdTirar 
         BackColor       =   &H00C0C0C0&
         Caption         =   "Tirar"
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         Height          =   375
         Left            =   600
         Style           =   1  'Graphical
         TabIndex        =   10
         Top             =   2880
         Width           =   855
      End
      Begin MCIWndX.MCIWnd TiraRuleta 
         Height          =   255
         Left            =   210
         TabIndex        =   9
         Top             =   900
         Width           =   255
         _Version        =   65536
         _ExtentX        =   450
         _ExtentY        =   450
         _StockProps     =   96
         Enabled         =   0   'False
         AutosizeMovie   =   0   'False
         DefaultContextMenuEnabled=   0   'False
         Filename        =   "ruleta.tir"
         Menu            =   0   'False
         Playbar         =   0   'False
         Record          =   0   'False
         Repeat          =   0   'False
         WantExtendedError=   -1  'True
         WantExtendedMode=   -1  'True
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   300
         Index           =   161
         Left            =   9120
         Top             =   1330
         Width           =   300
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   300
         Index           =   160
         Left            =   9130
         Top             =   1850
         Width           =   300
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   430
         Index           =   161
         Left            =   0
         Top             =   0
         Visible         =   0   'False
         Width           =   430
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   430
         Index           =   160
         Left            =   0
         Top             =   0
         Visible         =   0   'False
         Width           =   430
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   430
         Index           =   159
         Left            =   0
         Top             =   0
         Visible         =   0   'False
         Width           =   430
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   300
         Index           =   159
         Left            =   3430
         Top             =   2955
         Width           =   300
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   300
         Index           =   158
         Left            =   2870
         Top             =   2955
         Width           =   300
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   157
         Left            =   8000
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   156
         Left            =   7480
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   155
         Left            =   6970
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   154
         Left            =   6480
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   153
         Left            =   5950
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   152
         Left            =   5450
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   151
         Left            =   4930
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   150
         Left            =   4430
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   149
         Left            =   3920
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   148
         Left            =   3410
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   147
         Left            =   2880
         Top             =   2400
         Width           =   255
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   430
         Index           =   158
         Left            =   0
         Top             =   0
         Visible         =   0   'False
         Width           =   430
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   405
         Index           =   157
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   405
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   405
         Index           =   156
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   405
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   405
         Index           =   155
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   405
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   405
         Index           =   154
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   405
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   405
         Index           =   153
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   405
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   405
         Index           =   152
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   405
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   405
         Index           =   151
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   405
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   405
         Index           =   150
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   405
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   405
         Index           =   149
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   405
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   405
         Index           =   148
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   405
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   405
         Index           =   147
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   405
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   405
         Index           =   146
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   405
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   405
         Index           =   0
         Left            =   2880
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   405
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   146
         Left            =   2390
         Top             =   840
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   0
         Left            =   3360
         Top             =   0
         Width           =   255
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   405
         Index           =   145
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   405
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   144
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   143
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   142
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   141
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   140
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   139
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   138
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   137
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   136
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   135
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   134
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   133
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   132
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   131
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   130
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   129
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   128
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   127
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   126
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   125
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   124
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   123
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   122
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   121
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   120
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   119
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   118
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   117
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   116
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   115
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   114
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   113
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   112
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   111
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   110
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   460
         Index           =   109
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   460
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   108
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   107
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   106
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   105
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   104
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   103
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   102
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   101
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   100
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   99
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   98
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   97
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   96
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   95
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   94
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   93
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   92
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   91
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   90
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   89
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   88
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   87
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   86
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   85
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   84
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   83
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   82
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   81
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   80
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   79
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   78
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   77
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   76
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   75
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   74
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   73
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   72
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   71
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   70
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   69
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   68
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   67
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   66
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   65
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   64
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   63
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   62
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   61
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   60
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   59
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   58
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   57
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   56
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   55
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   54
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   53
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   52
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   51
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   50
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   49
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   48
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   47
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   46
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   45
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   44
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   43
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   42
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   41
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   40
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   39
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   38
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   37
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   36
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   35
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   34
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   33
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   32
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   31
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   30
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   29
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   28
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   27
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   26
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   25
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   24
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   23
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   22
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   21
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   20
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   19
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   18
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   17
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   16
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   15
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   14
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   400
         Index           =   13
         Left            =   0
         Shape           =   2  'Oval
         Top             =   0
         Visible         =   0   'False
         Width           =   400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   500
         Index           =   12
         Left            =   0
         Top             =   0
         Visible         =   0   'False
         Width           =   1400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   495
         Index           =   11
         Left            =   0
         Top             =   0
         Visible         =   0   'False
         Width           =   1395
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   500
         Index           =   10
         Left            =   0
         Top             =   0
         Visible         =   0   'False
         Width           =   1400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   500
         Index           =   9
         Left            =   0
         Top             =   0
         Visible         =   0   'False
         Width           =   1400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   500
         Index           =   8
         Left            =   0
         Top             =   0
         Visible         =   0   'False
         Width           =   1400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   500
         Index           =   7
         Left            =   0
         Top             =   0
         Visible         =   0   'False
         Width           =   1400
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   430
         Index           =   6
         Left            =   0
         Top             =   0
         Visible         =   0   'False
         Width           =   430
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   430
         Index           =   5
         Left            =   0
         Top             =   0
         Visible         =   0   'False
         Width           =   430
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   430
         Index           =   4
         Left            =   0
         Top             =   0
         Visible         =   0   'False
         Width           =   430
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   430
         Index           =   3
         Left            =   0
         Top             =   0
         Visible         =   0   'False
         Width           =   430
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   430
         Index           =   2
         Left            =   0
         Top             =   0
         Visible         =   0   'False
         Width           =   430
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   145
         Left            =   8250
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   144
         Left            =   8250
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   143
         Left            =   8250
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   142
         Left            =   7740
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   141
         Left            =   7740
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   140
         Left            =   7740
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   139
         Left            =   7230
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   138
         Left            =   7230
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   137
         Left            =   7230
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   136
         Left            =   6720
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   135
         Left            =   6720
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   134
         Left            =   6720
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   133
         Left            =   6210
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   132
         Left            =   6210
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   131
         Left            =   6210
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   130
         Left            =   5700
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   129
         Left            =   5700
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   128
         Left            =   5700
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   127
         Left            =   5190
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   126
         Left            =   5190
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   125
         Left            =   5190
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   124
         Left            =   4680
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   123
         Left            =   4680
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   122
         Left            =   4680
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   121
         Left            =   4170
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   120
         Left            =   4170
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   119
         Left            =   4170
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   118
         Left            =   3660
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   117
         Left            =   3660
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   116
         Left            =   3660
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   115
         Left            =   3150
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   114
         Left            =   3120
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   113
         Left            =   3150
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   112
         Left            =   2640
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   111
         Left            =   2640
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   110
         Left            =   2640
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   405
         Index           =   109
         Left            =   2050
         Top             =   1530
         Width           =   405
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   108
         Left            =   8250
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   107
         Left            =   7740
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   106
         Left            =   7200
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   105
         Left            =   6720
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   104
         Left            =   6210
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   103
         Left            =   5700
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   102
         Left            =   5190
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   101
         Left            =   4680
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   100
         Left            =   4170
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   99
         Left            =   3660
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   98
         Left            =   3150
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   97
         Left            =   2640
         Top             =   2400
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   96
         Left            =   8000
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   95
         Left            =   8000
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   94
         Left            =   7480
         Top             =   1320
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   93
         Left            =   7480
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   92
         Left            =   6970
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   91
         Left            =   6970
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   90
         Left            =   6480
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   89
         Left            =   6480
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   88
         Left            =   5950
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   87
         Left            =   5950
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   86
         Left            =   5450
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   85
         Left            =   5450
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   84
         Left            =   4930
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   83
         Left            =   4930
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   82
         Left            =   4430
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   81
         Left            =   4430
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   80
         Left            =   3920
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   79
         Left            =   3920
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   78
         Left            =   3410
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   77
         Left            =   3410
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   76
         Left            =   2880
         Top             =   1335
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   75
         Left            =   2890
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   74
         Left            =   2390
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   73
         Left            =   2390
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   72
         Left            =   8250
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   71
         Left            =   8250
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   70
         Left            =   7740
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   69
         Left            =   7740
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   68
         Left            =   7200
         Top             =   1335
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   67
         Left            =   7230
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   66
         Left            =   6720
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   65
         Left            =   6720
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   64
         Left            =   6210
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   63
         Left            =   6210
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   62
         Left            =   5700
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   61
         Left            =   5700
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   60
         Left            =   5190
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   59
         Left            =   5160
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   58
         Left            =   4680
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   57
         Left            =   4680
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   56
         Left            =   4170
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   55
         Left            =   4170
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   54
         Left            =   3660
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   53
         Left            =   3660
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   52
         Left            =   3150
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   51
         Left            =   3150
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   50
         Left            =   2640
         Top             =   1340
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   49
         Left            =   2640
         Top             =   1860
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   48
         Left            =   8000
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   47
         Left            =   8000
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   46
         Left            =   8000
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   45
         Left            =   7480
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   44
         Left            =   7480
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   43
         Left            =   7480
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   42
         Left            =   6960
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   41
         Left            =   6970
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   40
         Left            =   6970
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   39
         Left            =   6460
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   38
         Left            =   6460
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   37
         Left            =   6480
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   36
         Left            =   5950
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   35
         Left            =   5950
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   34
         Left            =   5950
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   33
         Left            =   5450
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   32
         Left            =   5450
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   31
         Left            =   5450
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   30
         Left            =   4930
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   29
         Left            =   4930
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   28
         Left            =   4930
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   27
         Left            =   4430
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   26
         Left            =   4430
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   25
         Left            =   4430
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   24
         Left            =   3920
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   23
         Left            =   3920
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   22
         Left            =   3920
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   21
         Left            =   3410
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   20
         Left            =   3410
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   19
         Left            =   3410
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   18
         Left            =   2890
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   17
         Left            =   2890
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   16
         Left            =   2890
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   15
         Left            =   2390
         Top             =   1080
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   14
         Left            =   2390
         Top             =   1590
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   255
         Index           =   13
         Left            =   2390
         Top             =   2100
         Width           =   255
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   550
         Index           =   12
         Left            =   7150
         Top             =   150
         Width           =   1455
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   550
         Index           =   11
         Left            =   5610
         Top             =   150
         Width           =   1455
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   550
         Index           =   10
         Left            =   4080
         Top             =   150
         Width           =   1455
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   550
         Index           =   9
         Left            =   7150
         Top             =   2750
         Width           =   1455
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   550
         Index           =   8
         Left            =   5610
         Top             =   2750
         Width           =   1450
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   555
         Index           =   7
         Left            =   4080
         Top             =   2760
         Width           =   1455
      End
      Begin VB.Shape shpApuesta 
         BackColor       =   &H00000000&
         BorderStyle     =   6  'Inside Solid
         DrawMode        =   12  'Nop
         FillColor       =   &H0080FFFF&
         FillStyle       =   0  'Solid
         Height          =   430
         Index           =   1
         Left            =   0
         Top             =   0
         Visible         =   0   'False
         Width           =   430
      End
      Begin VB.Label lblNumero 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00008000&
         BackStyle       =   0  'Transparent
         Caption         =   "22"
         BeginProperty Font 
            Name            =   "MS Sans Serif"
            Size            =   24
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H008080FF&
         Height          =   585
         Left            =   705
         TabIndex        =   11
         Top             =   1400
         Width           =   645
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   300
         Index           =   1
         Left            =   2610
         Top             =   2960
         Width           =   300
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   300
         Index           =   4
         Left            =   9130
         Top             =   2080
         Width           =   300
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   300
         Index           =   6
         Left            =   9130
         Top             =   1060
         Width           =   300
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   300
         Index           =   3
         Left            =   3630
         Top             =   2960
         Width           =   300
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   300
         Index           =   2
         Left            =   3130
         Top             =   2960
         Width           =   300
      End
      Begin VB.Image Grilla 
         Appearance      =   0  'Flat
         Height          =   300
         Index           =   5
         Left            =   9130
         Top             =   1570
         Width           =   300
      End
      Begin VB.Shape shpApostador 
         BackColor       =   &H0000FFFF&
         BorderColor     =   &H00C0C000&
         BorderStyle     =   6  'Inside Solid
         BorderWidth     =   2
         DrawMode        =   12  'Nop
         FillColor       =   &H00FF00FF&
         Height          =   405
         Left            =   2040
         Shape           =   3  'Circle
         Top             =   0
         Visible         =   0   'False
         Width           =   405
      End
      Begin VB.Shape Shape2 
         BorderColor     =   &H00FFFFFF&
         FillColor       =   &H00008000&
         FillStyle       =   0  'Solid
         Height          =   670
         Left            =   670
         Shape           =   3  'Circle
         Top             =   1330
         Width           =   670
      End
   End
   Begin ComctlLib.ListView lstChance 
      Height          =   2295
      Left            =   120
      TabIndex        =   21
      Top             =   3480
      Visible         =   0   'False
      Width           =   6375
      _ExtentX        =   11245
      _ExtentY        =   4048
      View            =   3
      LabelEdit       =   1
      LabelWrap       =   0   'False
      HideSelection   =   -1  'True
      _Version        =   327680
      ForeColor       =   -2147483640
      BackColor       =   -2147483643
      BorderStyle     =   1
      Appearance      =   1
      MouseIcon       =   "frmRuleta.frx":88B1
      NumItems        =   6
      BeginProperty ColumnHeader(1) {0713E8C7-850A-101B-AFC0-4210102A8DA7} 
         Key             =   ""
         Object.Tag             =   ""
         Text            =   "Jugada"
         Object.Width           =   882
      EndProperty
      BeginProperty ColumnHeader(2) {0713E8C7-850A-101B-AFC0-4210102A8DA7} 
         SubItemIndex    =   1
         Key             =   ""
         Object.Tag             =   ""
         Text            =   "Ganadores"
         Object.Width           =   1235
      EndProperty
      BeginProperty ColumnHeader(3) {0713E8C7-850A-101B-AFC0-4210102A8DA7} 
         SubItemIndex    =   2
         Key             =   ""
         Object.Tag             =   ""
         Text            =   "Perdedores"
         Object.Width           =   1235
      EndProperty
      BeginProperty ColumnHeader(4) {0713E8C7-850A-101B-AFC0-4210102A8DA7} 
         SubItemIndex    =   3
         Key             =   ""
         Object.Tag             =   ""
         Text            =   "Neutros"
         Object.Width           =   970
      EndProperty
      BeginProperty ColumnHeader(5) {0713E8C7-850A-101B-AFC0-4210102A8DA7} 
         SubItemIndex    =   4
         Key             =   ""
         Object.Tag             =   ""
         Text            =   "NO Perdedores"
         Object.Width           =   1764
      EndProperty
      BeginProperty ColumnHeader(6) {0713E8C7-850A-101B-AFC0-4210102A8DA7} 
         SubItemIndex    =   5
         Key             =   ""
         Object.Tag             =   ""
         Text            =   "% Ganador"
         Object.Width           =   1499
      EndProperty
   End
   Begin VB.Frame Frame1 
      BackColor       =   &H00C0C0C0&
      Caption         =   " Datos de la Jugada "
      ForeColor       =   &H00FF0000&
      Height          =   2295
      Left            =   120
      TabIndex        =   28
      Top             =   3480
      Width           =   6375
      Begin VB.Line Line1 
         X1              =   0
         X2              =   6360
         Y1              =   240
         Y2              =   240
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Números Ganadores"
         Height          =   195
         Index           =   0
         Left            =   120
         TabIndex        =   50
         Top             =   840
         Width           =   1455
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Números Perdedores"
         Height          =   195
         Index           =   1
         Left            =   120
         TabIndex        =   49
         Top             =   1080
         Width           =   1485
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Números Neutros"
         Height          =   195
         Index           =   2
         Left            =   120
         TabIndex        =   48
         Top             =   1320
         Width           =   1230
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Números NO perdedores"
         Height          =   195
         Index           =   3
         Left            =   120
         TabIndex        =   47
         Top             =   1560
         Width           =   1755
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Porcentaje ganador"
         Height          =   195
         Index           =   4
         Left            =   120
         TabIndex        =   46
         Top             =   1920
         Width           =   1395
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Máximo que puede ganar"
         Height          =   195
         Index           =   6
         Left            =   3000
         TabIndex        =   45
         Top             =   480
         Width           =   1800
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Jugadas positivas"
         Height          =   195
         Index           =   8
         Left            =   3000
         TabIndex        =   44
         Top             =   1320
         Width           =   1260
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Jugadas negativas"
         Height          =   195
         Index           =   9
         Left            =   3000
         TabIndex        =   43
         Top             =   1560
         Width           =   1335
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Máximo que puede perder"
         Height          =   195
         Index           =   7
         Left            =   3000
         TabIndex        =   42
         Top             =   720
         Width           =   1845
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Estado financiero (en fichas)"
         Height          =   195
         Index           =   10
         Left            =   3000
         TabIndex        =   41
         Top             =   1920
         Width           =   2010
      End
      Begin VB.Label lblEFinanciero 
         AutoSize        =   -1  'True
         Caption         =   "--"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H000000C0&
         Height          =   240
         Left            =   5400
         TabIndex        =   40
         Top             =   1920
         Width           =   120
      End
      Begin VB.Label lblFichasApostadas 
         AutoSize        =   -1  'True
         Caption         =   "0"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00000000&
         Height          =   240
         Left            =   2280
         TabIndex        =   39
         Top             =   480
         Width           =   105
      End
      Begin VB.Label lblNGanadores 
         AutoSize        =   -1  'True
         Caption         =   "--"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00FFFFFF&
         Height          =   240
         Left            =   2280
         TabIndex        =   38
         Top             =   840
         Width           =   120
      End
      Begin VB.Label lblNPerdedores 
         AutoSize        =   -1  'True
         Caption         =   "--"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H000000C0&
         Height          =   240
         Left            =   2280
         TabIndex        =   37
         Top             =   1080
         Width           =   120
      End
      Begin VB.Label lblNNeutros 
         AutoSize        =   -1  'True
         Caption         =   "--"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00800000&
         Height          =   240
         Left            =   2280
         TabIndex        =   36
         Top             =   1320
         Width           =   120
      End
      Begin VB.Label lblNNPerdedores 
         AutoSize        =   -1  'True
         Caption         =   "--"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00FF0000&
         Height          =   240
         Left            =   2280
         TabIndex        =   35
         Top             =   1560
         Width           =   120
      End
      Begin VB.Label lblPGanador 
         AutoSize        =   -1  'True
         Caption         =   "--"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00808000&
         Height          =   240
         Left            =   2280
         TabIndex        =   34
         Top             =   1920
         Width           =   120
      End
      Begin VB.Label lblMGanancia 
         AutoSize        =   -1  'True
         Caption         =   "--"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00008000&
         Height          =   240
         Left            =   5400
         TabIndex        =   33
         Top             =   480
         Width           =   120
      End
      Begin VB.Label lblMPerdida 
         AutoSize        =   -1  'True
         Caption         =   "--"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H000000C0&
         Height          =   240
         Left            =   5400
         TabIndex        =   32
         Top             =   720
         Width           =   120
      End
      Begin VB.Label lblJPositivas 
         AutoSize        =   -1  'True
         Caption         =   "--"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H000040C0&
         Height          =   240
         Left            =   5400
         TabIndex        =   31
         Top             =   1320
         Width           =   120
      End
      Begin VB.Label lblJNegativas 
         AutoSize        =   -1  'True
         Caption         =   "--"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   9.75
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H00C000C0&
         Height          =   240
         Left            =   5400
         TabIndex        =   30
         Top             =   1560
         Width           =   120
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   "Fichas apostadas"
         Height          =   195
         Index           =   5
         Left            =   120
         TabIndex        =   29
         Top             =   480
         Width           =   1245
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   ".....................:"
         Height          =   195
         Index           =   11
         Left            =   1200
         TabIndex        =   51
         Top             =   840
         Width           =   990
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   ".....................:"
         Height          =   195
         Index           =   14
         Left            =   1200
         TabIndex        =   56
         Top             =   480
         Width           =   990
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   ".....................:"
         Height          =   195
         Index           =   18
         Left            =   1200
         TabIndex        =   52
         Top             =   1080
         Width           =   990
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   ".....................:"
         Height          =   195
         Index           =   17
         Left            =   1200
         TabIndex        =   53
         Top             =   1320
         Width           =   990
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   ".....................:"
         Height          =   195
         Index           =   16
         Left            =   1200
         TabIndex        =   54
         Top             =   1560
         Width           =   990
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   ".....................:"
         Height          =   195
         Index           =   15
         Left            =   1200
         TabIndex        =   55
         Top             =   1920
         Width           =   990
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   ".....................:"
         Height          =   195
         Index           =   12
         Left            =   4320
         TabIndex        =   57
         Top             =   720
         Width           =   990
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   ".....................:"
         Height          =   195
         Index           =   13
         Left            =   4320
         TabIndex        =   58
         Top             =   480
         Width           =   990
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   ".............................:"
         Height          =   195
         Index           =   21
         Left            =   3960
         TabIndex        =   61
         Top             =   1320
         Width           =   1350
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   ".....................:"
         Height          =   195
         Index           =   20
         Left            =   4320
         TabIndex        =   60
         Top             =   1560
         Width           =   990
      End
      Begin VB.Label lblTitOutPut 
         AutoSize        =   -1  'True
         Caption         =   ".....................:"
         Height          =   195
         Index           =   19
         Left            =   4320
         TabIndex        =   59
         Top             =   1920
         Width           =   990
      End
   End
   Begin VB.Label lblPaga 
      Alignment       =   1  'Right Justify
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00000080&
      Height          =   195
      Left            =   4320
      TabIndex        =   12
      Top             =   6660
      Width           =   5190
   End
   Begin VB.Label lblAyuda 
      AutoSize        =   -1  'True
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
      Left            =   120
      TabIndex        =   6
      Top             =   6660
      Width           =   75
   End
   Begin VB.Line Line3 
      BorderColor     =   &H00800000&
      X1              =   0
      X2              =   9600
      Y1              =   6600
      Y2              =   6600
   End
   Begin VB.Line Line2 
      BorderColor     =   &H00800000&
      X1              =   0
      X2              =   9600
      Y1              =   5880
      Y2              =   5880
   End
End
Attribute VB_Name = "frmRuleta"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
DefInt A-Z
Option Explicit

Private Type T_shpApuesta       'Para repetir jugada anterior
   Left As Integer
   Top As Integer
   Tag As String
   Visible As Boolean
End Type

Dim AyudaDef As String                 'Que ayuda se muestra en cualquier lado

Dim FichasApostadas
Dim Color(0 To 36) As Long             'El color de los numeros en array
Dim Ganancias(0 To 36) As Single       'Las ganancias que produce c/nro

Dim Anterior(1 To 161) As T_shpApuesta 'Los datos de la jugada anterior
Dim FAAnt As Integer                   'Fichas Apostadas anteriormente
Dim JugadaAnterior As String           'Para el libro de chance, que
Dim cmdRepetirAnt As Boolean           'Estado del boton anterior
                                       'haga nueva jugada si cambia

Dim TextoAyudaRuleta As String       'Ayuda de la ruleta

Const MaxPosibil = 161              'Cantidad de apuestas posibles
Const MaxApuesta = 10               'Maximo de fichas a apostar

Const Mas = 1                       ' Apostar mas o menos
Const Menos = 2                     ' Coincide con button 1 y 2 del mouse


Private Declare Function SendMessage Lib "user32" Alias "SendMessageA" (ByVal hwnd As Long, ByVal Msg As Long, ByVal wParam As Long, ByVal lParam As Long) As Long

Private Const LVM_FIRST = &H1000
Private Const LVM_SETEXTENDEDLISTVIEWSTYLE = LVM_FIRST + 54
Private Const LVM_GETEXTENDEDLISTVIEWSTYLE = LVM_FIRST + 55
Private Const LVS_FULLROWSELECT = &H20
Private Sub Apostar(nroApuesta, MasoMenos)
   'Si pulso el boton izquierdo, aumenta la apuesta en 1
   'Si pulso el boton derecho, decrece en 1
   
   Select Case MasoMenos
      Case 1:
         'Muestro la fichas en la ruleta
         
         shpApuesta(nroApuesta).Top = Grilla(nroApuesta).Top + Grilla(nroApuesta).Height / 2 - shpApuesta(nroApuesta).Height / 2
         shpApuesta(nroApuesta).Left = Grilla(nroApuesta).Left + Grilla(nroApuesta).Width / 2 - shpApuesta(nroApuesta).Width / 2
         shpApuesta(nroApuesta).Visible = True
         
         'Aumento la cantidad de fichas hecha a esa apuesta, en la
         'propiedad .Tag, y aumento la cantidad total de fichas apostadas
         
         If Val(shpApuesta(nroApuesta).Tag) < MaxApuesta Then
            shpApuesta(nroApuesta).Tag = Str$(Val(shpApuesta(nroApuesta).Tag) + 1)
            FichasApostadas = FichasApostadas + 1
         End If
      
      Case 2:
         'Decremento la cantidad de fichas apostadas a esa apuesta, y el
         'total de fichas apostadas
         
         If Val(shpApuesta(nroApuesta).Tag) > 0 Then
            shpApuesta(nroApuesta).Tag = Str$(Val(shpApuesta(nroApuesta).Tag) - 1)
            FichasApostadas = FichasApostadas - 1
         End If
         
         'Si no tiene una ficha apostada, no se muestra en pantalla
         If Val(shpApuesta(nroApuesta).Tag) = 0 Then shpApuesta(nroApuesta).Visible = False
   
   End Select
   
   'Le doy un borde distinto (mas grueso o fino) para distinguir la
   'cantidad de fichas puestas en un numero.
   
   
   Select Case Val(shpApuesta(nroApuesta).Tag)
      Case 1
         shpApuesta(nroApuesta).BorderWidth = 2
         shpApuesta(nroApuesta).BorderColor = QBColor(0)
      Case 2
         shpApuesta(nroApuesta).BorderWidth = 2
         shpApuesta(nroApuesta).BorderColor = QBColor(12)
      Case 3
         shpApuesta(nroApuesta).BorderWidth = 2
         shpApuesta(nroApuesta).BorderColor = QBColor(13)
      Case 4
         shpApuesta(nroApuesta).BorderWidth = 2
         shpApuesta(nroApuesta).BorderColor = QBColor(9)
      Case 5
         shpApuesta(nroApuesta).BorderWidth = 2
         shpApuesta(nroApuesta).BorderColor = QBColor(5)
      Case 6
         shpApuesta(nroApuesta).BorderWidth = 4
         shpApuesta(nroApuesta).BorderColor = QBColor(0)
      Case 7
         shpApuesta(nroApuesta).BorderWidth = 4
         shpApuesta(nroApuesta).BorderColor = QBColor(12)
      Case 8
         shpApuesta(nroApuesta).BorderWidth = 4
         shpApuesta(nroApuesta).BorderColor = QBColor(13)
      Case 9
         shpApuesta(nroApuesta).BorderWidth = 4
         shpApuesta(nroApuesta).BorderColor = QBColor(9)
      Case 10
         shpApuesta(nroApuesta).BorderWidth = 4
         shpApuesta(nroApuesta).BorderColor = QBColor(5)
   End Select
   
   'Actualizo la pantalla de estadisticas con los nuevos datos
   
   Actualizar
   
   If FichasApostadas > 0 Then cmdDetalles.Enabled = True Else cmdDetalles.Enabled = False
End Sub

Private Sub ListViewFullSelect(pcList As Control, bTurnOn As Boolean)

    'Then run the following code after you've set up your ListView:
    Dim iStyle As Long
    Dim iResult As Long

    iStyle = SendMessage(pcList.hwnd, LVM_GETEXTENDEDLISTVIEWSTYLE, 0, 0)
    
    If bTurnOn Then
        iStyle = iStyle Or LVS_FULLROWSELECT
    Else
        iStyle = iStyle And (Not LVS_FULLROWSELECT)
    End If
    
    iResult = SendMessage(pcList.hwnd, LVM_SETEXTENDEDLISTVIEWSTYLE, 0, iStyle)

End Sub

Private Sub Actualizar()
   lblMGanancia = "--"                  'Para que siempre se actualize
                                        '(aun cuando decrece)
   
   If FichasApostadas = 0 Then          'Si no aposto, estado inicial
      lblFichasApostadas = "0"
      lblNGanadores = "--"
      lblNPerdedores = "--"
      lblNNeutros = "--"
      lblNNPerdedores = "--"
      lblPGanador = "--"
      lblMPerdida = "--"
      Exit Sub
   End If
   
   Dim G As Single               'Variable de paso para luego ponerlas
   Dim NG As Integer             'en las etiquetas
   Dim NP As Integer
   Dim NN As Integer
   Dim NNP As Integer
   
   'Numero 0
   G = 0
   G = G + Val(shpApuesta(109).Tag) * 36
   G = G + Val(shpApuesta(13).Tag) * 18
   G = G + Val(shpApuesta(14).Tag) * 18
   G = G + Val(shpApuesta(15).Tag) * 18
   G = G + Val(shpApuesta(146).Tag) * 9
   G = G + Val(shpApuesta(73).Tag) * 12
   G = G + Val(shpApuesta(74).Tag) * 12
   CalcularGanancia 0, G, NG, NP, NN, NNP

   
   'Numero 1
   G = 0
   G = G + Val(shpApuesta(110).Tag) * 36
   G = G + Val(shpApuesta(13).Tag) * 18
   G = G + Val(shpApuesta(49).Tag) * 18
   G = G + Val(shpApuesta(16).Tag) * 18
   G = G + Val(shpApuesta(97).Tag) * 12
   G = G + Val(shpApuesta(73).Tag) * 12
   G = G + Val(shpApuesta(75).Tag) * 9
   G = G + Val(shpApuesta(146).Tag) * 9
   G = G + Val(shpApuesta(147).Tag) * 6
   G = G + Val(shpApuesta(1).Tag) * 3
   G = G + Val(shpApuesta(4).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   CalcularGanancia 1, G, NG, NP, NN, NNP
   
   'Numero 2
   G = 0
   G = G + Val(shpApuesta(111).Tag) * 36
   G = G + Val(shpApuesta(14).Tag) * 18
   G = G + Val(shpApuesta(49).Tag) * 18
   G = G + Val(shpApuesta(17).Tag) * 18
   G = G + Val(shpApuesta(50).Tag) * 18
   G = G + Val(shpApuesta(97).Tag) * 12
   G = G + Val(shpApuesta(73).Tag) * 12
   G = G + Val(shpApuesta(74).Tag) * 12
   G = G + Val(shpApuesta(146).Tag) * 9
   G = G + Val(shpApuesta(76).Tag) * 9
   G = G + Val(shpApuesta(75).Tag) * 9
   G = G + Val(shpApuesta(147).Tag) * 6
   G = G + Val(shpApuesta(1).Tag) * 3
   G = G + Val(shpApuesta(5).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 2, G, NG, NP, NN, NNP
   
   'Numero 3
   G = 0
   G = G + Val(shpApuesta(112).Tag) * 36
   G = G + Val(shpApuesta(50).Tag) * 18
   G = G + Val(shpApuesta(18).Tag) * 18
   G = G + Val(shpApuesta(15).Tag) * 18
   G = G + Val(shpApuesta(97).Tag) * 12
   G = G + Val(shpApuesta(74).Tag) * 12
   G = G + Val(shpApuesta(146).Tag) * 9
   G = G + Val(shpApuesta(76).Tag) * 9
   G = G + Val(shpApuesta(147).Tag) * 6
   G = G + Val(shpApuesta(1).Tag) * 3
   G = G + Val(shpApuesta(6).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 3, G, NG, NP, NN, NNP
   
   'Numero 4
   G = 0
   G = G + Val(shpApuesta(113).Tag) * 36
   G = G + Val(shpApuesta(16).Tag) * 18
   G = G + Val(shpApuesta(51).Tag) * 18
   G = G + Val(shpApuesta(19).Tag) * 18
   G = G + Val(shpApuesta(98).Tag) * 12
   G = G + Val(shpApuesta(75).Tag) * 9
   G = G + Val(shpApuesta(77).Tag) * 9
   G = G + Val(shpApuesta(147).Tag) * 6
   G = G + Val(shpApuesta(148).Tag) * 6
   G = G + Val(shpApuesta(1).Tag) * 3
   G = G + Val(shpApuesta(4).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   CalcularGanancia 4, G, NG, NP, NN, NNP
   
   'Numero 5
   G = 0
   G = G + Val(shpApuesta(114).Tag) * 36
   G = G + Val(shpApuesta(51).Tag) * 18
   G = G + Val(shpApuesta(17).Tag) * 18
   G = G + Val(shpApuesta(52).Tag) * 18
   G = G + Val(shpApuesta(20).Tag) * 18
   G = G + Val(shpApuesta(98).Tag) * 12
   G = G + Val(shpApuesta(75).Tag) * 9
   G = G + Val(shpApuesta(76).Tag) * 9
   G = G + Val(shpApuesta(77).Tag) * 9
   G = G + Val(shpApuesta(78).Tag) * 9
   G = G + Val(shpApuesta(147).Tag) * 6
   G = G + Val(shpApuesta(148).Tag) * 6
   G = G + Val(shpApuesta(1).Tag) * 3
   G = G + Val(shpApuesta(5).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 5, G, NG, NP, NN, NNP
   
   
   'Numero 6
   G = 0
   G = G + Val(shpApuesta(115).Tag) * 36
   G = G + Val(shpApuesta(52).Tag) * 18
   G = G + Val(shpApuesta(18).Tag) * 18
   G = G + Val(shpApuesta(21).Tag) * 18
   G = G + Val(shpApuesta(98).Tag) * 12
   G = G + Val(shpApuesta(76).Tag) * 9
   G = G + Val(shpApuesta(78).Tag) * 9
   G = G + Val(shpApuesta(147).Tag) * 6
   G = G + Val(shpApuesta(148).Tag) * 6
   G = G + Val(shpApuesta(1).Tag) * 3
   G = G + Val(shpApuesta(6).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 6, G, NG, NP, NN, NNP
   
   'Numero 7
   G = 0
   G = G + Val(shpApuesta(116).Tag) * 36
   G = G + Val(shpApuesta(19).Tag) * 18
   G = G + Val(shpApuesta(22).Tag) * 18
   G = G + Val(shpApuesta(53).Tag) * 18
   G = G + Val(shpApuesta(99).Tag) * 12
   G = G + Val(shpApuesta(77).Tag) * 9
   G = G + Val(shpApuesta(79).Tag) * 9
   G = G + Val(shpApuesta(148).Tag) * 6
   G = G + Val(shpApuesta(149).Tag) * 6
   G = G + Val(shpApuesta(1).Tag) * 3
   G = G + Val(shpApuesta(4).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   CalcularGanancia 7, G, NG, NP, NN, NNP
   
   
   'Numero 8
   G = 0
   G = G + Val(shpApuesta(117).Tag) * 36
   G = G + Val(shpApuesta(20).Tag) * 18
   G = G + Val(shpApuesta(23).Tag) * 18
   G = G + Val(shpApuesta(53).Tag) * 18
   G = G + Val(shpApuesta(54).Tag) * 18
   G = G + Val(shpApuesta(99).Tag) * 12
   G = G + Val(shpApuesta(77).Tag) * 9
   G = G + Val(shpApuesta(78).Tag) * 9
   G = G + Val(shpApuesta(79).Tag) * 9
   G = G + Val(shpApuesta(80).Tag) * 9
   G = G + Val(shpApuesta(148).Tag) * 6
   G = G + Val(shpApuesta(149).Tag) * 6
   G = G + Val(shpApuesta(1).Tag) * 3
   G = G + Val(shpApuesta(5).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 8, G, NG, NP, NN, NNP
   
   'Numero 9
   G = 0
   G = G + Val(shpApuesta(118).Tag) * 36
   G = G + Val(shpApuesta(21).Tag) * 18
   G = G + Val(shpApuesta(24).Tag) * 18
   G = G + Val(shpApuesta(54).Tag) * 18
   G = G + Val(shpApuesta(99).Tag) * 12
   G = G + Val(shpApuesta(78).Tag) * 9
   G = G + Val(shpApuesta(80).Tag) * 9
   G = G + Val(shpApuesta(148).Tag) * 6
   G = G + Val(shpApuesta(149).Tag) * 6
   G = G + Val(shpApuesta(1).Tag) * 3
   G = G + Val(shpApuesta(6).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 9, G, NG, NP, NN, NNP
   
   'Numero 10
   G = 0
   G = G + Val(shpApuesta(119).Tag) * 36
   G = G + Val(shpApuesta(22).Tag) * 18
   G = G + Val(shpApuesta(55).Tag) * 18
   G = G + Val(shpApuesta(25).Tag) * 18
   G = G + Val(shpApuesta(100).Tag) * 12
   G = G + Val(shpApuesta(79).Tag) * 9
   G = G + Val(shpApuesta(81).Tag) * 9
   G = G + Val(shpApuesta(149).Tag) * 6
   G = G + Val(shpApuesta(150).Tag) * 6
   G = G + Val(shpApuesta(1).Tag) * 3
   G = G + Val(shpApuesta(4).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   CalcularGanancia 10, G, NG, NP, NN, NNP
   
   'Numero 11
   G = 0
   G = G + Val(shpApuesta(120).Tag) * 36
   G = G + Val(shpApuesta(23).Tag) * 18
   G = G + Val(shpApuesta(55).Tag) * 18
   G = G + Val(shpApuesta(56).Tag) * 18
   G = G + Val(shpApuesta(26).Tag) * 18
   G = G + Val(shpApuesta(100).Tag) * 12
   G = G + Val(shpApuesta(79).Tag) * 9
   G = G + Val(shpApuesta(80).Tag) * 9
   G = G + Val(shpApuesta(81).Tag) * 9
   G = G + Val(shpApuesta(82).Tag) * 9
   G = G + Val(shpApuesta(149).Tag) * 6
   G = G + Val(shpApuesta(150).Tag) * 6
   G = G + Val(shpApuesta(1).Tag) * 3
   G = G + Val(shpApuesta(5).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 11, G, NG, NP, NN, NNP
   
   
   'Numero 12
   G = 0
   G = G + Val(shpApuesta(121).Tag) * 36
   G = G + Val(shpApuesta(24).Tag) * 18
   G = G + Val(shpApuesta(27).Tag) * 18
   G = G + Val(shpApuesta(56).Tag) * 18
   G = G + Val(shpApuesta(100).Tag) * 12
   G = G + Val(shpApuesta(80).Tag) * 9
   G = G + Val(shpApuesta(82).Tag) * 9
   G = G + Val(shpApuesta(149).Tag) * 6
   G = G + Val(shpApuesta(150).Tag) * 6
   G = G + Val(shpApuesta(1).Tag) * 3
   G = G + Val(shpApuesta(6).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 12, G, NG, NP, NN, NNP
   
   'Numero 13
   G = 0
   G = G + Val(shpApuesta(122).Tag) * 36
   G = G + Val(shpApuesta(25).Tag) * 18
   G = G + Val(shpApuesta(28).Tag) * 18
   G = G + Val(shpApuesta(57).Tag) * 18
   G = G + Val(shpApuesta(101).Tag) * 12
   G = G + Val(shpApuesta(81).Tag) * 9
   G = G + Val(shpApuesta(83).Tag) * 9
   G = G + Val(shpApuesta(150).Tag) * 6
   G = G + Val(shpApuesta(151).Tag) * 6
   G = G + Val(shpApuesta(2).Tag) * 3
   G = G + Val(shpApuesta(4).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   CalcularGanancia 13, G, NG, NP, NN, NNP
   
   'Numero 14
   G = 0
   G = G + Val(shpApuesta(123).Tag) * 36
   G = G + Val(shpApuesta(57).Tag) * 18
   G = G + Val(shpApuesta(58).Tag) * 18
   G = G + Val(shpApuesta(26).Tag) * 18
   G = G + Val(shpApuesta(29).Tag) * 18
   G = G + Val(shpApuesta(101).Tag) * 12
   G = G + Val(shpApuesta(81).Tag) * 9
   G = G + Val(shpApuesta(82).Tag) * 9
   G = G + Val(shpApuesta(83).Tag) * 9
   G = G + Val(shpApuesta(84).Tag) * 9
   G = G + Val(shpApuesta(150).Tag) * 6
   G = G + Val(shpApuesta(151).Tag) * 6
   G = G + Val(shpApuesta(2).Tag) * 3
   G = G + Val(shpApuesta(5).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 14, G, NG, NP, NN, NNP
   
   
   'Numero 15
   G = 0
   G = G + Val(shpApuesta(124).Tag) * 36
   G = G + Val(shpApuesta(27).Tag) * 18
   G = G + Val(shpApuesta(30).Tag) * 18
   G = G + Val(shpApuesta(58).Tag) * 18
   G = G + Val(shpApuesta(101).Tag) * 12
   G = G + Val(shpApuesta(82).Tag) * 9
   G = G + Val(shpApuesta(84).Tag) * 9
   G = G + Val(shpApuesta(150).Tag) * 6
   G = G + Val(shpApuesta(151).Tag) * 6
   G = G + Val(shpApuesta(2).Tag) * 3
   G = G + Val(shpApuesta(6).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 15, G, NG, NP, NN, NNP
      
   'Numero 16
   G = 0
   G = G + Val(shpApuesta(125).Tag) * 36
   G = G + Val(shpApuesta(28).Tag) * 18
   G = G + Val(shpApuesta(31).Tag) * 18
   G = G + Val(shpApuesta(59).Tag) * 18
   G = G + Val(shpApuesta(102).Tag) * 12
   G = G + Val(shpApuesta(83).Tag) * 9
   G = G + Val(shpApuesta(85).Tag) * 9
   G = G + Val(shpApuesta(151).Tag) * 6
   G = G + Val(shpApuesta(152).Tag) * 6
   G = G + Val(shpApuesta(2).Tag) * 3
   G = G + Val(shpApuesta(4).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   CalcularGanancia 16, G, NG, NP, NN, NNP
   
   'Numero 17
   G = 0
   G = G + Val(shpApuesta(126).Tag) * 36
   G = G + Val(shpApuesta(29).Tag) * 18
   G = G + Val(shpApuesta(32).Tag) * 18
   G = G + Val(shpApuesta(59).Tag) * 18
   G = G + Val(shpApuesta(60).Tag) * 18
   G = G + Val(shpApuesta(102).Tag) * 12
   G = G + Val(shpApuesta(83).Tag) * 9
   G = G + Val(shpApuesta(84).Tag) * 9
   G = G + Val(shpApuesta(85).Tag) * 9
   G = G + Val(shpApuesta(86).Tag) * 9
   G = G + Val(shpApuesta(151).Tag) * 6
   G = G + Val(shpApuesta(152).Tag) * 6
   G = G + Val(shpApuesta(2).Tag) * 3
   G = G + Val(shpApuesta(5).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 17, G, NG, NP, NN, NNP
   
   
   'Numero 18
   G = 0
   G = G + Val(shpApuesta(127).Tag) * 36
   G = G + Val(shpApuesta(30).Tag) * 18
   G = G + Val(shpApuesta(33).Tag) * 18
   G = G + Val(shpApuesta(60).Tag) * 18
   G = G + Val(shpApuesta(102).Tag) * 12
   G = G + Val(shpApuesta(84).Tag) * 9
   G = G + Val(shpApuesta(86).Tag) * 9
   G = G + Val(shpApuesta(151).Tag) * 6
   G = G + Val(shpApuesta(152).Tag) * 6
   G = G + Val(shpApuesta(2).Tag) * 3
   G = G + Val(shpApuesta(6).Tag) * 3
   G = G + Val(shpApuesta(7).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 18, G, NG, NP, NN, NNP
   
   
   'Numero 19
   G = 0
   G = G + Val(shpApuesta(128).Tag) * 36
   G = G + Val(shpApuesta(31).Tag) * 18
   G = G + Val(shpApuesta(34).Tag) * 18
   G = G + Val(shpApuesta(61).Tag) * 18
   G = G + Val(shpApuesta(103).Tag) * 12
   G = G + Val(shpApuesta(85).Tag) * 9
   G = G + Val(shpApuesta(87).Tag) * 9
   G = G + Val(shpApuesta(152).Tag) * 6
   G = G + Val(shpApuesta(153).Tag) * 6
   G = G + Val(shpApuesta(2).Tag) * 3
   G = G + Val(shpApuesta(4).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   CalcularGanancia 19, G, NG, NP, NN, NNP
   
   'Numero 20
   G = 0
   G = G + Val(shpApuesta(129).Tag) * 36
   G = G + Val(shpApuesta(32).Tag) * 18
   G = G + Val(shpApuesta(35).Tag) * 18
   G = G + Val(shpApuesta(62).Tag) * 18
   G = G + Val(shpApuesta(61).Tag) * 18
   G = G + Val(shpApuesta(103).Tag) * 12
   G = G + Val(shpApuesta(85).Tag) * 9
   G = G + Val(shpApuesta(86).Tag) * 9
   G = G + Val(shpApuesta(87).Tag) * 9
   G = G + Val(shpApuesta(88).Tag) * 9
   G = G + Val(shpApuesta(152).Tag) * 6
   G = G + Val(shpApuesta(153).Tag) * 6
   G = G + Val(shpApuesta(2).Tag) * 3
   G = G + Val(shpApuesta(5).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 20, G, NG, NP, NN, NNP
   
   'Numero 21
   G = 0
   G = G + Val(shpApuesta(130).Tag) * 36
   G = G + Val(shpApuesta(33).Tag) * 18
   G = G + Val(shpApuesta(36).Tag) * 18
   G = G + Val(shpApuesta(62).Tag) * 18
   G = G + Val(shpApuesta(103).Tag) * 12
   G = G + Val(shpApuesta(86).Tag) * 9
   G = G + Val(shpApuesta(88).Tag) * 9
   G = G + Val(shpApuesta(152).Tag) * 6
   G = G + Val(shpApuesta(153).Tag) * 6
   G = G + Val(shpApuesta(2).Tag) * 3
   G = G + Val(shpApuesta(6).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 21, G, NG, NP, NN, NNP
   
   'Numero 22
   G = 0
   G = G + Val(shpApuesta(131).Tag) * 36
   G = G + Val(shpApuesta(34).Tag) * 18
   G = G + Val(shpApuesta(37).Tag) * 18
   G = G + Val(shpApuesta(63).Tag) * 18
   G = G + Val(shpApuesta(104).Tag) * 12
   G = G + Val(shpApuesta(87).Tag) * 9
   G = G + Val(shpApuesta(89).Tag) * 9
   G = G + Val(shpApuesta(153).Tag) * 6
   G = G + Val(shpApuesta(154).Tag) * 6
   G = G + Val(shpApuesta(2).Tag) * 3
   G = G + Val(shpApuesta(4).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   CalcularGanancia 22, G, NG, NP, NN, NNP
   
   'Numero 23
   G = 0
   G = G + Val(shpApuesta(132).Tag) * 36
   G = G + Val(shpApuesta(35).Tag) * 18
   G = G + Val(shpApuesta(38).Tag) * 18
   G = G + Val(shpApuesta(63).Tag) * 18
   G = G + Val(shpApuesta(64).Tag) * 18
   G = G + Val(shpApuesta(104).Tag) * 12
   G = G + Val(shpApuesta(87).Tag) * 9
   G = G + Val(shpApuesta(88).Tag) * 9
   G = G + Val(shpApuesta(89).Tag) * 9
   G = G + Val(shpApuesta(90).Tag) * 9
   G = G + Val(shpApuesta(153).Tag) * 6
   G = G + Val(shpApuesta(154).Tag) * 6
   G = G + Val(shpApuesta(2).Tag) * 3
   G = G + Val(shpApuesta(5).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 23, G, NG, NP, NN, NNP
   
   'Numero 24
   G = 0
   G = G + Val(shpApuesta(133).Tag) * 36
   G = G + Val(shpApuesta(36).Tag) * 18
   G = G + Val(shpApuesta(39).Tag) * 18
   G = G + Val(shpApuesta(64).Tag) * 18
   G = G + Val(shpApuesta(104).Tag) * 12
   G = G + Val(shpApuesta(88).Tag) * 9
   G = G + Val(shpApuesta(90).Tag) * 9
   G = G + Val(shpApuesta(153).Tag) * 6
   G = G + Val(shpApuesta(154).Tag) * 6
   G = G + Val(shpApuesta(2).Tag) * 3
   G = G + Val(shpApuesta(6).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(158).Tag) * 1.5
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 24, G, NG, NP, NN, NNP
   
   'Numero 25
   G = 0
   G = G + Val(shpApuesta(134).Tag) * 36
   G = G + Val(shpApuesta(37).Tag) * 18
   G = G + Val(shpApuesta(40).Tag) * 18
   G = G + Val(shpApuesta(65).Tag) * 18
   G = G + Val(shpApuesta(105).Tag) * 12
   G = G + Val(shpApuesta(89).Tag) * 9
   G = G + Val(shpApuesta(91).Tag) * 9
   G = G + Val(shpApuesta(154).Tag) * 6
   G = G + Val(shpApuesta(155).Tag) * 6
   G = G + Val(shpApuesta(3).Tag) * 3
   G = G + Val(shpApuesta(4).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   CalcularGanancia 25, G, NG, NP, NN, NNP
   
   
   'Numero 26
   G = 0
   G = G + Val(shpApuesta(135).Tag) * 36
   G = G + Val(shpApuesta(38).Tag) * 18
   G = G + Val(shpApuesta(41).Tag) * 18
   G = G + Val(shpApuesta(65).Tag) * 18
   G = G + Val(shpApuesta(66).Tag) * 18
   G = G + Val(shpApuesta(105).Tag) * 12
   G = G + Val(shpApuesta(89).Tag) * 9
   G = G + Val(shpApuesta(90).Tag) * 9
   G = G + Val(shpApuesta(91).Tag) * 9
   G = G + Val(shpApuesta(92).Tag) * 9
   G = G + Val(shpApuesta(154).Tag) * 6
   G = G + Val(shpApuesta(155).Tag) * 6
   G = G + Val(shpApuesta(3).Tag) * 3
   G = G + Val(shpApuesta(5).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 26, G, NG, NP, NN, NNP
   
   'Numero 27
   G = 0
   G = G + Val(shpApuesta(136).Tag) * 36
   G = G + Val(shpApuesta(39).Tag) * 18
   G = G + Val(shpApuesta(42).Tag) * 18
   G = G + Val(shpApuesta(66).Tag) * 18
   G = G + Val(shpApuesta(105).Tag) * 12
   G = G + Val(shpApuesta(90).Tag) * 9
   G = G + Val(shpApuesta(92).Tag) * 9
   G = G + Val(shpApuesta(154).Tag) * 6
   G = G + Val(shpApuesta(155).Tag) * 6
   G = G + Val(shpApuesta(3).Tag) * 3
   G = G + Val(shpApuesta(6).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 27, G, NG, NP, NN, NNP
   
   'Numero 28
   G = 0
   G = G + Val(shpApuesta(137).Tag) * 36
   G = G + Val(shpApuesta(40).Tag) * 18
   G = G + Val(shpApuesta(43).Tag) * 18
   G = G + Val(shpApuesta(67).Tag) * 18
   G = G + Val(shpApuesta(106).Tag) * 12
   G = G + Val(shpApuesta(91).Tag) * 9
   G = G + Val(shpApuesta(93).Tag) * 9
   G = G + Val(shpApuesta(155).Tag) * 6
   G = G + Val(shpApuesta(156).Tag) * 6
   G = G + Val(shpApuesta(3).Tag) * 3
   G = G + Val(shpApuesta(4).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   CalcularGanancia 28, G, NG, NP, NN, NNP
   
   'Numero 29
   G = 0
   G = G + Val(shpApuesta(138).Tag) * 36
   G = G + Val(shpApuesta(41).Tag) * 18
   G = G + Val(shpApuesta(44).Tag) * 18
   G = G + Val(shpApuesta(67).Tag) * 18
   G = G + Val(shpApuesta(68).Tag) * 18
   G = G + Val(shpApuesta(106).Tag) * 12
   G = G + Val(shpApuesta(91).Tag) * 9
   G = G + Val(shpApuesta(92).Tag) * 9
   G = G + Val(shpApuesta(93).Tag) * 9
   G = G + Val(shpApuesta(94).Tag) * 9
   G = G + Val(shpApuesta(155).Tag) * 6
   G = G + Val(shpApuesta(156).Tag) * 6
   G = G + Val(shpApuesta(3).Tag) * 3
   G = G + Val(shpApuesta(5).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 29, G, NG, NP, NN, NNP
   
   
   'Numero 30
   G = 0
   G = G + Val(shpApuesta(139).Tag) * 36
   G = G + Val(shpApuesta(42).Tag) * 18
   G = G + Val(shpApuesta(45).Tag) * 18
   G = G + Val(shpApuesta(68).Tag) * 18
   G = G + Val(shpApuesta(106).Tag) * 12
   G = G + Val(shpApuesta(92).Tag) * 9
   G = G + Val(shpApuesta(94).Tag) * 9
   G = G + Val(shpApuesta(155).Tag) * 6
   G = G + Val(shpApuesta(156).Tag) * 6
   G = G + Val(shpApuesta(3).Tag) * 3
   G = G + Val(shpApuesta(6).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 30, G, NG, NP, NN, NNP
   
   'Numero 31
   G = 0
   G = G + Val(shpApuesta(140).Tag) * 36
   G = G + Val(shpApuesta(43).Tag) * 18
   G = G + Val(shpApuesta(46).Tag) * 18
   G = G + Val(shpApuesta(69).Tag) * 18
   G = G + Val(shpApuesta(107).Tag) * 12
   G = G + Val(shpApuesta(93).Tag) * 9
   G = G + Val(shpApuesta(95).Tag) * 9
   G = G + Val(shpApuesta(156).Tag) * 6
   G = G + Val(shpApuesta(157).Tag) * 6
   G = G + Val(shpApuesta(3).Tag) * 3
   G = G + Val(shpApuesta(4).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   CalcularGanancia 31, G, NG, NP, NN, NNP
   
   'Numero 32
   G = 0
   G = G + Val(shpApuesta(141).Tag) * 36
   G = G + Val(shpApuesta(44).Tag) * 18
   G = G + Val(shpApuesta(47).Tag) * 18
   G = G + Val(shpApuesta(69).Tag) * 18
   G = G + Val(shpApuesta(70).Tag) * 18
   G = G + Val(shpApuesta(107).Tag) * 12
   G = G + Val(shpApuesta(93).Tag) * 9
   G = G + Val(shpApuesta(94).Tag) * 9
   G = G + Val(shpApuesta(95).Tag) * 9
   G = G + Val(shpApuesta(96).Tag) * 9
   G = G + Val(shpApuesta(156).Tag) * 6
   G = G + Val(shpApuesta(157).Tag) * 6
   G = G + Val(shpApuesta(3).Tag) * 3
   G = G + Val(shpApuesta(5).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 32, G, NG, NP, NN, NNP
   
   'Numero 33
   G = 0
   G = G + Val(shpApuesta(142).Tag) * 36
   G = G + Val(shpApuesta(45).Tag) * 18
   G = G + Val(shpApuesta(48).Tag) * 18
   G = G + Val(shpApuesta(70).Tag) * 18
   G = G + Val(shpApuesta(107).Tag) * 12
   G = G + Val(shpApuesta(94).Tag) * 9
   G = G + Val(shpApuesta(96).Tag) * 9
   G = G + Val(shpApuesta(156).Tag) * 6
   G = G + Val(shpApuesta(157).Tag) * 6
   G = G + Val(shpApuesta(3).Tag) * 3
   G = G + Val(shpApuesta(6).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 33, G, NG, NP, NN, NNP
   
   
   'Numero 34
   G = 0
   G = G + Val(shpApuesta(143).Tag) * 36
   G = G + Val(shpApuesta(46).Tag) * 18
   G = G + Val(shpApuesta(71).Tag) * 18
   G = G + Val(shpApuesta(108).Tag) * 12
   G = G + Val(shpApuesta(95).Tag) * 9
   G = G + Val(shpApuesta(157).Tag) * 6
   G = G + Val(shpApuesta(3).Tag) * 3
   G = G + Val(shpApuesta(4).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   CalcularGanancia 34, G, NG, NP, NN, NNP

   'Numero 35
   G = 0
   G = G + Val(shpApuesta(144).Tag) * 36
   G = G + Val(shpApuesta(47).Tag) * 18
   G = G + Val(shpApuesta(71).Tag) * 18
   G = G + Val(shpApuesta(72).Tag) * 18
   G = G + Val(shpApuesta(108).Tag) * 12
   G = G + Val(shpApuesta(95).Tag) * 9
   G = G + Val(shpApuesta(96).Tag) * 9
   G = G + Val(shpApuesta(157).Tag) * 6
   G = G + Val(shpApuesta(3).Tag) * 3
   G = G + Val(shpApuesta(5).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(11).Tag) * 2
   G = G + Val(shpApuesta(9).Tag) * 2
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(160).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 35, G, NG, NP, NN, NNP
   
   'Numero 36
   G = 0
   G = G + Val(shpApuesta(145).Tag) * 36
   G = G + Val(shpApuesta(48).Tag) * 18
   G = G + Val(shpApuesta(72).Tag) * 18
   G = G + Val(shpApuesta(108).Tag) * 12
   G = G + Val(shpApuesta(96).Tag) * 9
   G = G + Val(shpApuesta(157).Tag) * 6
   G = G + Val(shpApuesta(3).Tag) * 3
   G = G + Val(shpApuesta(6).Tag) * 3
   G = G + Val(shpApuesta(10).Tag) * 2
   G = G + Val(shpApuesta(8).Tag) * 2
   G = G + Val(shpApuesta(12).Tag) * 2
   G = G + Val(shpApuesta(159).Tag) * 1.5
   G = G + Val(shpApuesta(161).Tag) * 1.5
   CalcularGanancia 36, G, NG, NP, NN, NNP
   
   
   
   '*****************************************
   'Finalmente poner los datos en la pantalla
   '*****************************************
   
   lblFichasApostadas = FichasApostadas
   lblNGanadores = NG
   lblNPerdedores = NP
   lblNNeutros = NN
   lblNNPerdedores = NNP
   
   Dim n As Integer
   For n = 0 To 36
      If Ganancias(n) > Val(lblMGanancia) Then lblMGanancia = Ganancias(n)
      If Ganancias(n) < Val(lblMPerdida) Then lblMPerdida = Ganancias(n)
   Next n
   
   lblMPerdida = Abs(lblMPerdida)
   lblPGanador = SinPunto(Format(NG * 100 / 37, "##.00") + "%")
End Sub

Private Sub CalcularGanancia(n, G As Single, NG, NP, NN, NNP)
   G = G - FichasApostadas
   Ganancias(n) = G
   
   If G > 0 Then NG = NG + 1
   If G < 0 Then NP = NP + 1
   If G = 0 Then NN = NN + 1
   If G >= 0 Then NNP = NNP + 1
End Sub


Private Sub MostrarNombreJugada(Index As Integer)
   Select Case Index
      Case 1: lblAyuda = "Primera docena (1 - 12)"
      Case 2: lblAyuda = "Segunda docena (13 - 24)"
      Case 3: lblAyuda = "Tercera docena (25 - 36)"
      Case 4: lblAyuda = "Primera columna"
      Case 5: lblAyuda = "Segunda columna"
      Case 6: lblAyuda = "Tercera columna"
      Case 7: lblAyuda = "Números Menores (1 - 18)"
      Case 8: lblAyuda = "Números Rojos"
      Case 9: lblAyuda = "Números Impares"
      Case 10: lblAyuda = "Números Mayores (19 - 36)"
      Case 11: lblAyuda = "Números Negros"
      Case 12: lblAyuda = "Números Pares"
      Case 13: lblAyuda = "SemiPleno (0, 1)"
      Case 14: lblAyuda = "SemiPleno (0, 2)"
      Case 15: lblAyuda = "SemiPleno (0, 3)"
      Case 16: lblAyuda = "SemiPleno (1, 4)"
      Case 17: lblAyuda = "SemiPleno (2, 5)"
      Case 18: lblAyuda = "SemiPleno (3, 6)"
      Case 19: lblAyuda = "SemiPleno (4, 7)"
      Case 20: lblAyuda = "SemiPleno (5, 8)"
      Case 21: lblAyuda = "SemiPleno (6, 9)"
      Case 22: lblAyuda = "SemiPleno (7, 10)"
      Case 23: lblAyuda = "SemiPleno (8, 11)"
      Case 24: lblAyuda = "SemiPleno (9, 12)"
      Case 25: lblAyuda = "SemiPleno (10, 13)"
      Case 26: lblAyuda = "SemiPleno (11, 14)"
      Case 27: lblAyuda = "SemiPleno (12, 15)"
      Case 28: lblAyuda = "SemiPleno (13, 16)"
      Case 29: lblAyuda = "SemiPleno (14, 17)"
      Case 30: lblAyuda = "SemiPleno (15, 18)"
      Case 31: lblAyuda = "SemiPleno (16, 19)"
      Case 32: lblAyuda = "SemiPleno (17, 20)"
      Case 33: lblAyuda = "SemiPleno (18, 21)"
      Case 34: lblAyuda = "SemiPleno (19, 22)"
      Case 35: lblAyuda = "SemiPleno (20, 23)"
      Case 36: lblAyuda = "SemiPleno (21, 24)"
      Case 37: lblAyuda = "SemiPleno (22, 25)"
      Case 38: lblAyuda = "SemiPleno (23, 26)"
      Case 39: lblAyuda = "SemiPleno (24, 27)"
      Case 40: lblAyuda = "SemiPleno (25, 28)"
      Case 41: lblAyuda = "SemiPleno (26, 29)"
      Case 42: lblAyuda = "SemiPleno (27, 30)"
      Case 43: lblAyuda = "SemiPleno (28, 31)"
      Case 44: lblAyuda = "SemiPleno (29, 32)"
      Case 45: lblAyuda = "SemiPleno (30, 33)"
      Case 46: lblAyuda = "SemiPleno (31, 34)"
      Case 47: lblAyuda = "SemiPleno (32, 35)"
      Case 48: lblAyuda = "SemiPleno (33, 36)"
      Case 49: lblAyuda = "SemiPleno (1, 2)"
      Case 50: lblAyuda = "SemiPleno (2, 3)"
      Case 51: lblAyuda = "SemiPleno (4, 5)"
      Case 52: lblAyuda = "SemiPleno (5, 6)"
      Case 53: lblAyuda = "SemiPleno (7, 8)"
      Case 54: lblAyuda = "SemiPleno (8, 9)"
      Case 55: lblAyuda = "SemiPleno (10, 11)"
      Case 56: lblAyuda = "SemiPleno (11, 12)"
      Case 57: lblAyuda = "SemiPleno (13, 14)"
      Case 58: lblAyuda = "SemiPleno (14, 15)"
      Case 59: lblAyuda = "SemiPleno (16, 17)"
      Case 60: lblAyuda = "SemiPleno (17, 18)"
      Case 61: lblAyuda = "SemiPleno (19, 20)"
      Case 62: lblAyuda = "SemiPleno (20, 21)"
      Case 63: lblAyuda = "SemiPleno (22, 23)"
      Case 64: lblAyuda = "SemiPleno (23, 24)"
      Case 65: lblAyuda = "SemiPleno (25, 26)"
      Case 66: lblAyuda = "SemiPleno (26, 27)"
      Case 67: lblAyuda = "SemiPleno (28, 29)"
      Case 68: lblAyuda = "SemiPleno (29, 30)"
      Case 69: lblAyuda = "SemiPleno (31, 32)"
      Case 70: lblAyuda = "SemiPleno (32, 33)"
      Case 71: lblAyuda = "SemiPleno (34, 35)"
      Case 72: lblAyuda = "SemiPleno (35, 36)"
      Case 73: lblAyuda = "Calle (0, 1, 2)"
      Case 74: lblAyuda = "Calle (0, 2, 3)"
      Case 75: lblAyuda = "Cuadro (1, 2, 4, 5)"
      Case 76: lblAyuda = "Cuadro (2, 3, 5, 6)"
      Case 77: lblAyuda = "Cuadro (4, 5, 7, 8)"
      Case 78: lblAyuda = "Cuadro (5, 6, 8, 9)"
      Case 79: lblAyuda = "Cuadro (7, 8, 10, 11)"
      Case 80: lblAyuda = "Cuadro (8, 9, 11, 12)"
      Case 81: lblAyuda = "Cuadro (10, 11, 13, 14)"
      Case 82: lblAyuda = "Cuadro (11, 12, 14, 15)"
      Case 83: lblAyuda = "Cuadro (13, 14, 16, 17)"
      Case 84: lblAyuda = "Cuadro (14, 15, 17, 18)"
      Case 85: lblAyuda = "Cuadro (16, 17, 19, 20)"
      Case 86: lblAyuda = "Cuadro (17, 18, 20, 21)"
      Case 87: lblAyuda = "Cuadro (19, 20, 22, 23)"
      Case 88: lblAyuda = "Cuadro (20, 21, 23, 24)"
      Case 89: lblAyuda = "Cuadro (22, 23, 25, 26)"
      Case 90: lblAyuda = "Cuadro (23, 24, 26, 27)"
      Case 91: lblAyuda = "Cuadro (25, 26, 28, 29)"
      Case 92: lblAyuda = "Cuadro (26, 27, 29, 30)"
      Case 93: lblAyuda = "Cuadro (28, 29, 31, 32)"
      Case 94: lblAyuda = "Cuadro (29, 30, 32, 33)"
      Case 95: lblAyuda = "Cuadro (31, 32, 34, 35)"
      Case 96: lblAyuda = "Cuadro (32, 33, 35, 36)"
      Case 97: lblAyuda = "Calle (1, 2, 3)"
      Case 98: lblAyuda = "Calle (4, 5, 6)"
      Case 99: lblAyuda = "Calle (7, 8, 9)"
      Case 100: lblAyuda = "Calle (10, 11, 12)"
      Case 101: lblAyuda = "Calle (13, 14, 15)"
      Case 102: lblAyuda = "Calle (16, 17, 18)"
      Case 103: lblAyuda = "Calle (19, 20, 21)"
      Case 104: lblAyuda = "Calle (22, 23, 24)"
      Case 105: lblAyuda = "Calle (25, 26, 27)"
      Case 106: lblAyuda = "Calle (28, 29, 30)"
      Case 107: lblAyuda = "Calle (31, 32, 33)"
      Case 108: lblAyuda = "Calle (34, 35, 36)"
      Case 109: lblAyuda = "Pleno al 0"
      Case 110: lblAyuda = "Pleno al 1"
      Case 111: lblAyuda = "Pleno al 2"
      Case 112: lblAyuda = "Pleno al 3"
      Case 113: lblAyuda = "Pleno al 4"
      Case 114: lblAyuda = "Pleno al 5"
      Case 115: lblAyuda = "Pleno al 6"
      Case 116: lblAyuda = "Pleno al 7"
      Case 117: lblAyuda = "Pleno al 8"
      Case 118: lblAyuda = "Pleno al 9"
      Case 119: lblAyuda = "Pleno al 10"
      Case 120: lblAyuda = "Pleno al 11"
      Case 121: lblAyuda = "Pleno al 12"
      Case 122: lblAyuda = "Pleno al 13"
      Case 123: lblAyuda = "Pleno al 14"
      Case 124: lblAyuda = "Pleno al 15"
      Case 125: lblAyuda = "Pleno al 16"
      Case 126: lblAyuda = "Pleno al 17"
      Case 127: lblAyuda = "Pleno al 18"
      Case 128: lblAyuda = "Pleno al 19"
      Case 129: lblAyuda = "Pleno al 20"
      Case 130: lblAyuda = "Pleno al 21"
      Case 131: lblAyuda = "Pleno al 22"
      Case 132: lblAyuda = "Pleno al 23"
      Case 133: lblAyuda = "Pleno al 24"
      Case 134: lblAyuda = "Pleno al 25"
      Case 135: lblAyuda = "Pleno al 26"
      Case 136: lblAyuda = "Pleno al 27"
      Case 137: lblAyuda = "Pleno al 28"
      Case 138: lblAyuda = "Pleno al 29"
      Case 139: lblAyuda = "Pleno al 30"
      Case 140: lblAyuda = "Pleno al 31"
      Case 141: lblAyuda = "Pleno al 32"
      Case 142: lblAyuda = "Pleno al 33"
      Case 143: lblAyuda = "Pleno al 34"
      Case 144: lblAyuda = "Pleno al 35"
      Case 145: lblAyuda = "Pleno al 36"
      Case 146: lblAyuda = "Cuadro (0, 1, 2, 3)"
      Case 147: lblAyuda = "Línea (1 - 6)"
      Case 148: lblAyuda = "Línea (4 - 9)"
      Case 149: lblAyuda = "Línea (7 - 12)"
      Case 150: lblAyuda = "Línea (10 - 15)"
      Case 151: lblAyuda = "Línea (13 - 18)"
      Case 152: lblAyuda = "Línea (16 - 21)"
      Case 153: lblAyuda = "Línea (19 - 24)"
      Case 154: lblAyuda = "Línea (22 - 27)"
      Case 155: lblAyuda = "Línea (25 - 30)"
      Case 156: lblAyuda = "Línea (28 - 33)"
      Case 157: lblAyuda = "Línea (31 - 36)"
      Case 158: lblAyuda = "Primera y Segunda docena 'a caballo' (1 - 24)"
      Case 159: lblAyuda = "Segunda y Tercera docena 'a caballo' (13 - 36)"
      Case 160: lblAyuda = "Primera y Segunda columna 'a caballo'"
      Case 161: lblAyuda = "Segunda y Tercera columna 'a caballo'"
   End Select
End Sub

Private Sub MostrarPaga(Index As Integer)
   Select Case Index
      Case 1 To 6: lblPaga = "Paga 2 veces lo apostado, más la apuesta"
      Case 7 To 12: lblPaga = "Duplica la postura"
      Case 13 To 72: lblPaga = "Paga 17 veces la postura, más la apuesta"
      Case 73, 74, 97 To 108: lblPaga = "Paga 11 veces la postura, más lo apostado"
      Case 75 To 96, 146: lblPaga = "Paga 8 veces la postura, más la apuesta"
      Case 109 To 145: lblPaga = "Paga 35 veces la postura, más lo apostado"
      Case 147 To 157: lblPaga = "Paga 5 veces la postura, más lo apostado"
      Case 158 To 161: lblPaga = "Cobra la mitad de lo apostado, más la apuesta"
   End Select
End Sub

Private Sub SalvarJugada()
   Dim n
   
   For n = 1 To MaxPosibil
      Anterior(n).Tag = shpApuesta(n).Tag
      Anterior(n).Left = shpApuesta(n).Left
      Anterior(n).Top = shpApuesta(n).Top
      Anterior(n).Visible = shpApuesta(n).Visible
   Next n
   
   FAAnt = FichasApostadas
End Sub
Function SinPunto(Cadena As String) As String
   SinPunto = Cadena
   If Right$(Cadena, 1) = "," Then SinPunto = (Left$(Cadena, Len(Cadena) - 1))
End Function
Private Sub NuevaJugada()
   Dim n
   
   FichasApostadas = 0
   lblFichasApostadas = 0
   lblFichasApostadas = "0"
   lblNGanadores = "--"
   lblNPerdedores = "--"
   lblNNeutros = "--"
   lblNNPerdedores = "--"
   lblPGanador = "--"
   lblMGanancia = "--"
   lblMPerdida = "--"
   
   For n = 1 To MaxPosibil
      shpApuesta(n).Visible = False
      shpApuesta(n).Tag = ""
   Next
  
   For n = 0 To 36
      Ganancias(n) = 0
   Next n
   
   cmdDetalles.Enabled = False
End Sub

Private Sub cmdARegresar_Click()
   AyudaFrame.Visible = False
End Sub

Private Sub cmdAyuda_Click()
   AyudaFrame.Visible = True
End Sub

Private Sub cmdChance_Click()
   'Si ya vino al libro de chance, ahora se va, y
   'uso NuevaJugada para vaciar todo
   
   If cmdChance.Caption = "Salir del libro" Then
      cmdChance.Caption = "Libro de jugadas de Chance"
      cmdTirar.Enabled = True
      cmdRepetir.FontBold = False
      cmdRepetir.Caption = "Repetir la última jugada"
      cmdNuevo.Enabled = True
      cmdRepetir.Enabled = cmdRepetirAnt
      lstChance.Visible = False
      NuevaJugada
      AyudaDef = "Haga su apuesta con el mouse en la ruleta."
      Exit Sub
   End If
   
   'Si viene al libro de chance de lo original anterior
   'preparo los botones
   
   On Error GoTo HuboError
   
   cmdTirar.Enabled = False
   cmdRepetirAnt = cmdRepetir.Enabled        'Ojo, para ver
   cmdRepetir.Caption = "Usar jugada"        'si habia antes
   cmdRepetir.FontBold = True                'una jugada anterior
   cmdRepetir.Enabled = True                 'o no
   cmdNuevo.Enabled = False
   cmdChance.Caption = "Salir del libro"
   
   lstChance.Visible = True
   lstChance.SetFocus
   Set lstChance.SelectedItem = lstChance.ListItems(1)
   AyudaDef = "Haga click en los títulos para ordenar."
   lblAyuda = AyudaDef

   On Error GoTo 0
   Exit Sub
   
HuboError:
   CargarLibroChance
   Resume
End Sub

Private Sub cmdDetalles_Click()
   'Si todavia no vino a detalles...
   'en cualquier situacion
   
   If Not cmdDetalles.Caption = "Volver al modo normal" Then
      Dim n As Integer
      Dim c As Long        'Color para el borde
      
      For n = 0 To 36
         If Ganancias(n) > 0 Then c = QBColor(14)
         If Ganancias(n) = 0 Then c = QBColor(15)
         If Ganancias(n) < 0 Then c = QBColor(12)
         
         picRuleta.Circle (Grilla(109 + n).Left, Grilla(109 + n).Top), 135, c
         
         Select Case Len(Mid$(Str$(Ganancias(n)), 2, 5))
            Case 1: picRuleta.CurrentX = picRuleta.CurrentX - 70
            Case 2: picRuleta.CurrentX = picRuleta.CurrentX - 100
            Case 3: picRuleta.CurrentX = picRuleta.CurrentX - 130
         End Select
         
         picRuleta.CurrentY = picRuleta.CurrentY - 80
         If Ganancias(n) <> 0 Then picRuleta.Print Str$(Abs(Ganancias(n)))
      Next n
      
      cmdDetalles.Caption = "Volver al modo normal"
      cmdNuevo.Enabled = False
      cmdChance.Enabled = False
      cmdTirar.Enabled = False
      picCaricat.Visible = False
      frmLeyenda.Visible = True
      
      'Ojo, solo guardo el estado, si viene del principio, no
      'si estaba en el libro de chance, porque lo que a mi me
      'interesa es el estado ORIGINAL primero
      
      If Not lstChance.Visible Then cmdRepetirAnt = cmdRepetir.Enabled
      cmdRepetir.Enabled = False
   Else
      'Si ya vino, ahora se va...
      'en cualquier situacion
      
      cmdDetalles.Caption = "Detalles de la Jugada"
      cmdChance.Enabled = True
      picRuleta.Cls
      picCaricat.Visible = True
      frmLeyenda.Visible = False
      cmdRepetir.Enabled = True
      
      'Si estaba en Libro de Chances, vuelve el control a este
      
      If lstChance.Visible Then
         lstChance.SetFocus
      Else                            'Si no, restaura completamente
         cmdNuevo.Enabled = True      'los botones originales
         cmdTirar.Enabled = True
         cmdRepetir.Enabled = cmdRepetirAnt  'Restauro, porque
      End If                                 'ahora si vuelve al
   End If                                    'principio
End Sub
Private Sub cmdNuevo_Click()
   NuevaJugada                          'Aparte de la jugada actual,
   lblJPositivas = "--"                 'inicializa los datos de las
   lblJNegativas = "--"                 'jugadas progresivas
   lblEFinanciero = "--"
   TiraRuleta.Position = 0
   TiraRuleta.Visible = True            'Para tapar al numnero anterior
End Sub

Private Sub cmdRegresar_Click()
   Unload Me
End Sub

Private Sub cmdRepetir_Click()
   'Si estaba en el libro de chance, restaura todo OK, pero
   'no uso NuevaJugada, para que use la seleccionada
   
   If cmdRepetir.Caption = "Usar jugada" Then
      cmdChance.Caption = "Libro de jugadas de Chance"
      cmdTirar.Enabled = True
      cmdRepetir.FontBold = False
      cmdRepetir.Caption = "Repetir la última jugada"
      cmdNuevo.Enabled = True
      cmdRepetir.Enabled = cmdRepetirAnt
      lstChance.Visible = False
      Exit Sub
   End If
   
   'En el estado normal,
   'si ya hizo repetir ultima jugada, le
   'doy la posibilidad de tirar mas rapido
   'aqui con este boton, y restauro
   
   If cmdRepetir.Caption = "Tirar" Then
      cmdTirar_Click
      cmdRepetir.Caption = "Repetir última Jugada"
      Exit Sub
   End If
   
   'Por fin, si ahora toco Repetir en verdad
   
   Dim n
   For n = 1 To MaxPosibil
      shpApuesta(n).Tag = Anterior(n).Tag
      shpApuesta(n).Visible = Anterior(n).Visible
      shpApuesta(n).Left = Anterior(n).Left
      shpApuesta(n).Top = Anterior(n).Top
   Next n
   
   FichasApostadas = FAAnt
   
   Actualizar
   cmdRepetir.Caption = "Tirar"
End Sub

Private Sub cmdTirar_Click()
   'Tira la ruleta!!!
   Randomize Timer
   
   lblAyuda.Caption = "NO VA MÁS !!!"
   lblNumero = Int((36 * Rnd))
   lblNumero.ForeColor = Color(Val(lblNumero))
   
   TiraRuleta.Visible = True         '
   TiraRuleta.Position = 0           ' Ejecuto el .AVI
   TiraRuleta.Command = "Play"       '
   
   ' Que no siga hasta que no pare la ruleta
   
   Do
   Loop Until TiraRuleta.Position = TiraRuleta.End
   
   TiraRuleta.Visible = False        ' Oculto el .AVI
   
   ' Actualizo las variables de estadistivas progresivas
   
   If Ganancias(lblNumero) > 0 Then lblJPositivas = Str$(Val(lblJPositivas) + 1)
   If Ganancias(lblNumero) < 0 Then lblJNegativas = Str$(Val(lblJNegativas) + 1)
   
   lblEFinanciero = Str$(Val(lblEFinanciero) + Ganancias(lblNumero))
   
   'Con rojo si es negativo o verde si es positivo
   
   If lblEFinanciero > 0 Then
      lblEFinanciero.ForeColor = QBColor(2)
   Else
      lblEFinanciero.ForeColor = QBColor(4)
      If lblEFinanciero < 0 Then lblEFinanciero = "-- " + Mid$(lblEFinanciero, 2, 10)
   End If
   
   cmdRepetir.Enabled = True
   
   SalvarJugada
   NuevaJugada
   
   lblAyuda = AyudaDef
End Sub


Private Sub Form_Load()
   Color(0) = QBColor(15)
   Color(1) = &H8080FF
   Color(3) = &H8080FF
   Color(5) = &H8080FF
   Color(7) = &H8080FF
   Color(9) = &H8080FF
   Color(12) = &H8080FF
   Color(14) = &H8080FF
   Color(16) = &H8080FF
   Color(18) = &H8080FF
   Color(19) = &H8080FF
   Color(21) = &H8080FF
   Color(23) = &H8080FF
   Color(25) = &H8080FF
   Color(27) = &H8080FF
   Color(30) = &H8080FF
   Color(32) = &H8080FF
   Color(34) = &H8080FF
   Color(36) = &H8080FF
   
   
   'Inicializo la mesa
   
   NuevaJugada
   cmdRepetir.Enabled = False
   ListViewFullSelect lstChance, True
   
   AyudaDef = "Haga su apuesta con el mouse en la ruleta."
   lblAyuda = AyudaDef
End Sub
Private Sub Form_MouseMove(Button As Integer, Shift As Integer, X As Single, Y As Single)
   shpApostador.Visible = False
   shpApostador.Top = 0
   shpApostador.Left = 0
   
   lblAyuda = AyudaDef
   lblPaga = ""
End Sub

Private Sub Frame1_MouseMove(Button As Integer, Shift As Integer, X As Single, Y As Single)
   shpApostador.Visible = False
   shpApostador.Top = 0
   shpApostador.Left = 0
   
   lblAyuda = AyudaDef
   lblPaga = ""
End Sub

Private Sub Grilla_MouseDown(Index As Integer, Button As Integer, Shift As Integer, X As Single, Y As Single)
   'Esta en la pantalla de detalles
   If Not cmdTirar.Enabled Then Exit Sub
   
   Call Apostar(Index, Button)
End Sub


Private Sub Grilla_MouseMove(Index As Integer, Button As Integer, Shift As Integer, X As Single, Y As Single)
   'Esta en la pantalla de detalles
   If Not cmdTirar.Enabled Then Exit Sub
   
   If (Grilla(Index).Top = shpApostador.Top) And (Grilla(Index).Left = shpApostador.Left) Then Exit Sub
   shpApostador.Top = Grilla(Index).Top
   shpApostador.Left = Grilla(Index).Left
   shpApostador.Width = Grilla(Index).Width
   shpApostador.Height = Grilla(Index).Height
   shpApostador.Shape = shpApuesta(Index).Shape
   shpApostador.Visible = True
   
   MostrarNombreJugada (Index)
   MostrarPaga (Index)
End Sub

Private Sub lstChance_Click()
   Dim Jugada As String
   
   Dim Doc(1 To 3) As Boolean
   Dim Col(1 To 3) As Boolean
   Dim Negeo As Boolean
   Dim Rojo As Boolean
   Dim Negro As Boolean
   Dim Mayor As Boolean
   Dim Menor As Boolean
   Dim Par As Boolean
   Dim Impar As Boolean
   
   Set lstChance.SelectedItem = lstChance.ListItems(lstChance.SelectedItem.Index)
   Jugada = lstChance.SelectedItem.Tag
   
   If Jugada <> JugadaAnterior Then NuevaJugada
   JugadaAnterior = Jugada
   
   'If Jugada <> JugadaAnterior Then NuevaJugada
   'JugadaAnterior = Jugada
   
   Doc(1) = (Mid$(Jugada, 1, 1) = "X")
   Doc(2) = (Mid$(Jugada, 2, 1) = "X")
   Doc(3) = (Mid$(Jugada, 3, 1) = "X")
   Col(1) = (Mid$(Jugada, 4, 1) = "X")
   Col(2) = (Mid$(Jugada, 5, 1) = "X")
   Col(3) = (Mid$(Jugada, 6, 1) = "X")
   Menor = (Mid$(Jugada, 7, 1) = "<")
   Mayor = (Mid$(Jugada, 7, 1) = ">")
   Rojo = (Mid$(Jugada, 8, 1) = "R")
   Negro = (Mid$(Jugada, 8, 1) = "N")
   Impar = (Mid$(Jugada, 9, 1) = "I")
   Par = (Mid$(Jugada, 9, 1) = "P")
      

   'Apuesto a las docenas (si hay)
   
   If Doc(1) Then Call Apostar(1, Mas)
   If Doc(2) Then Call Apostar(2, Mas)
   If Doc(3) Then Call Apostar(3, Mas)
   
   If Menor Then Call Apostar(7, Mas)
   If Mayor Then Call Apostar(10, Mas)
   If Rojo Then Call Apostar(8, Mas)
   If Negro Then Call Apostar(11, Mas)
   If Impar Then Call Apostar(9, Mas)
   If Par Then Call Apostar(12, Mas)
End Sub

Private Sub lstChance_ColumnClick(ByVal ColumnHeader As ComctlLib.ColumnHeader)
   
   lstChance.Sorted = True
   lstChance.SortKey = ColumnHeader.Index - 1
End Sub


Public Sub lstChance_ItemClick(ByVal Item As ComctlLib.ListItem)
End Sub

Private Sub picCaricat_MouseMove(Button As Integer, Shift As Integer, X As Single, Y As Single)
   'Esta en la pantalla de detalles
   If Not cmdTirar.Enabled Then Exit Sub
   
   shpApostador.Visible = False
   shpApostador.Top = 0
   shpApostador.Left = 0
   
   lblAyuda = AyudaDef
   lblPaga = ""
End Sub


Private Sub picRuleta_MouseMove(Button As Integer, Shift As Integer, X As Single, Y As Single)
   If Not cmdTirar.Enabled Then Exit Sub
   shpApostador.Visible = False
   shpApostador.Top = 0
   shpApostador.Left = 0
   
   lblAyuda = AyudaDef
   lblPaga = ""
End Sub

