VERSION 5.00
Begin VB.Form frmAcerca 
   BorderStyle     =   1  'Fixed Single
   Caption         =   "Acerca de Plata Dulce 98'"
   ClientHeight    =   5070
   ClientLeft      =   45
   ClientTop       =   330
   ClientWidth     =   5775
   Icon            =   "frmAcerca.frx":0000
   KeyPreview      =   -1  'True
   LinkTopic       =   "Form1"
   MaxButton       =   0   'False
   MinButton       =   0   'False
   Picture         =   "frmAcerca.frx":030A
   ScaleHeight     =   5070
   ScaleWidth      =   5775
   StartUpPosition =   2  'CenterScreen
   Begin VB.PictureBox Picture1 
      Appearance      =   0  'Flat
      BackColor       =   &H00000000&
      ForeColor       =   &H80000008&
      Height          =   1550
      Left            =   3795
      Picture         =   "frmAcerca.frx":7383
      ScaleHeight     =   1515
      ScaleWidth      =   1515
      TabIndex        =   20
      Top             =   160
      Width           =   1550
      Begin VB.Shape Shape2 
         BorderColor     =   &H00C0FFFF&
         Height          =   1510
         Left            =   0
         Top             =   0
         Width           =   1520
      End
   End
   Begin VB.Label Label20 
      AutoSize        =   -1  'True
      Caption         =   "T"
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
      Left            =   2235
      TabIndex        =   19
      Top             =   3480
      Width           =   135
   End
   Begin VB.Label Label19 
      AutoSize        =   -1  'True
      Caption         =   "N"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0000FFFF&
      Height          =   195
      Left            =   2085
      TabIndex        =   18
      Top             =   3480
      Width           =   150
   End
   Begin VB.Label Label14 
      AutoSize        =   -1  'True
      Caption         =   "E"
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
      Left            =   1965
      TabIndex        =   17
      Top             =   3480
      Width           =   135
   End
   Begin VB.Line Line2 
      X1              =   360
      X2              =   5350
      Y1              =   2880
      Y2              =   2880
   End
   Begin VB.Label Label18 
      AutoSize        =   -1  'True
      Caption         =   "balmar@dynamo.com.ar"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00008080&
      Height          =   195
      Left            =   1560
      TabIndex        =   16
      Top             =   4080
      Width           =   2025
   End
   Begin VB.Label Label17 
      AutoSize        =   -1  'True
      Caption         =   "balmar@siscor.bibnal.edu.ar"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00008000&
      Height          =   195
      Left            =   1560
      TabIndex        =   15
      Top             =   4320
      Width           =   2415
   End
   Begin VB.Label Label16 
      AutoSize        =   -1  'True
      Caption         =   "308 - 3272"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000C0&
      Height          =   195
      Left            =   1560
      TabIndex        =   14
      Top             =   3840
      Width           =   930
   End
   Begin VB.Label Label15 
      AutoSize        =   -1  'True
      Caption         =   "INA"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808000&
      Height          =   195
      Left            =   2370
      TabIndex        =   13
      Top             =   3480
      Width           =   330
   End
   Begin VB.Label Label13 
      AutoSize        =   -1  'True
      Caption         =   "ARG"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00808000&
      Height          =   195
      Left            =   1560
      TabIndex        =   12
      Top             =   3480
      Width           =   405
   End
   Begin VB.Label Label12 
      AutoSize        =   -1  'True
      Caption         =   "CapitalFederal (1232)"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FF0000&
      Height          =   195
      Left            =   1560
      TabIndex        =   11
      Top             =   3240
      Width           =   1830
   End
   Begin VB.Label Label11 
      AutoSize        =   -1  'True
      Caption         =   "Av. San Juan 2190"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00800000&
      Height          =   195
      Left            =   1560
      TabIndex        =   10
      Top             =   3000
      Width           =   1635
   End
   Begin VB.Line Line1 
      X1              =   360
      X2              =   5350
      Y1              =   2520
      Y2              =   2520
   End
   Begin VB.Label Label10 
      AutoSize        =   -1  'True
      Caption         =   "E-Mail.........:"
      Height          =   195
      Left            =   480
      TabIndex        =   9
      Top             =   4080
      Width           =   885
   End
   Begin VB.Label Label9 
      AutoSize        =   -1  'True
      Caption         =   "País...........:"
      Height          =   195
      Left            =   480
      TabIndex        =   8
      Top             =   3480
      Width           =   870
   End
   Begin VB.Label Label8 
      AutoSize        =   -1  'True
      Caption         =   "Localidad...:"
      Height          =   195
      Left            =   480
      TabIndex        =   7
      Top             =   3240
      Width           =   870
   End
   Begin VB.Label Label7 
      AutoSize        =   -1  'True
      Caption         =   "Teléfono.....:"
      Height          =   195
      Left            =   480
      TabIndex        =   6
      Top             =   3840
      Width           =   900
   End
   Begin VB.Label Label6 
      AutoSize        =   -1  'True
      Caption         =   "Dirección...:"
      Height          =   195
      Left            =   480
      TabIndex        =   5
      Top             =   3000
      Width           =   855
   End
   Begin VB.Label Label5 
      AutoSize        =   -1  'True
      Caption         =   "Ultima revisión..................: 1/1/1998"
      Height          =   195
      Left            =   480
      TabIndex        =   4
      Top             =   2610
      Width           =   2610
   End
   Begin VB.Label Label4 
      AutoSize        =   -1  'True
      Caption         =   "Baltazar Benito Birnios (21)"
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
      Left            =   2520
      TabIndex        =   3
      Top             =   2280
      Width           =   2325
   End
   Begin VB.Label Label3 
      AutoSize        =   -1  'True
      Caption         =   "Gran colaboración............:"
      Height          =   195
      Left            =   480
      TabIndex        =   2
      Top             =   2280
      Width           =   1890
   End
   Begin VB.Label Label2 
      AutoSize        =   -1  'True
      Caption         =   "Mariano Nicolás Birnios (18)"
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
      Left            =   2520
      TabIndex        =   1
      Top             =   2040
      Width           =   2400
   End
   Begin VB.Label Label1 
      AutoSize        =   -1  'True
      Caption         =   "Idea general y producción: "
      Height          =   195
      Left            =   480
      TabIndex        =   0
      Top             =   2040
      Width           =   1935
   End
   Begin VB.Shape Shape1 
      BackColor       =   &H00C0C0C0&
      BorderWidth     =   2
      FillColor       =   &H00C0C0C0&
      FillStyle       =   0  'Solid
      Height          =   2895
      Left            =   360
      Top             =   1920
      Width           =   5010
   End
   Begin VB.Image Image1 
      Height          =   1650
      Left            =   360
      Picture         =   "frmAcerca.frx":8F94
      Top             =   120
      Width           =   3300
   End
End
Attribute VB_Name = "frmAcerca"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Option Explicit

Private Sub Form_KeyPress(KeyAscii As Integer)
   Unload Me
End Sub

Private Sub Form_Unload(Cancel As Integer)
   frmPrincipal.cmdAcerca.Visible = True
   frmPrincipal.cmdRuleta.Visible = True
   frmPrincipal.cmdDoblaje.Visible = True
   frmPrincipal.chkMusica.Visible = True
   frmPrincipal.chkSonidos.Visible = True
End Sub


