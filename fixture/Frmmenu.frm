VERSION 5.00
Begin VB.Form frmMenu 
   BorderStyle     =   0  'None
   Caption         =   "Form1"
   ClientHeight    =   7200
   ClientLeft      =   0
   ClientTop       =   0
   ClientWidth     =   9600
   LinkTopic       =   "Form1"
   Picture         =   "Frmmenu.frx":0000
   ScaleHeight     =   7200
   ScaleWidth      =   9600
   ShowInTaskbar   =   0   'False
   StartUpPosition =   2  'CenterScreen
   Begin VB.PictureBox picOpcion4 
      Appearance      =   0  'Flat
      BackColor       =   &H80000005&
      BorderStyle     =   0  'None
      ForeColor       =   &H80000008&
      Height          =   3645
      Left            =   5490
      Picture         =   "Frmmenu.frx":20977
      ScaleHeight     =   3645
      ScaleWidth      =   3975
      TabIndex        =   3
      Top             =   2150
      Visible         =   0   'False
      Width           =   3975
   End
   Begin VB.PictureBox picOpcion3 
      Appearance      =   0  'Flat
      BackColor       =   &H80000005&
      BorderStyle     =   0  'None
      ForeColor       =   &H80000008&
      Height          =   3645
      Left            =   5490
      Picture         =   "Frmmenu.frx":28D8C
      ScaleHeight     =   3645
      ScaleWidth      =   3975
      TabIndex        =   2
      Top             =   2150
      Visible         =   0   'False
      Width           =   3975
   End
   Begin VB.PictureBox picOpcion2 
      Appearance      =   0  'Flat
      BackColor       =   &H80000005&
      BorderStyle     =   0  'None
      ForeColor       =   &H80000008&
      Height          =   3645
      Left            =   5490
      Picture         =   "Frmmenu.frx":31219
      ScaleHeight     =   3645
      ScaleWidth      =   3975
      TabIndex        =   1
      Top             =   2150
      Visible         =   0   'False
      Width           =   3975
   End
   Begin VB.PictureBox picOpcion1 
      Appearance      =   0  'Flat
      BackColor       =   &H80000005&
      BorderStyle     =   0  'None
      ForeColor       =   &H80000008&
      Height          =   3645
      Left            =   5490
      Picture         =   "Frmmenu.frx":39A4D
      ScaleHeight     =   3645
      ScaleWidth      =   3975
      TabIndex        =   0
      Top             =   2150
      Width           =   3975
   End
   Begin VB.Image imgCreditos 
      Height          =   4950
      Left            =   5110
      Picture         =   "Frmmenu.frx":4282A
      Top             =   1260
      Visible         =   0   'False
      Width           =   4485
   End
   Begin VB.Image btnCreditos 
      Height          =   855
      Left            =   6480
      Top             =   6360
      Width           =   3135
   End
   Begin VB.Image btnSalirMasc 
      Height          =   675
      Left            =   0
      Top             =   6420
      Width           =   1980
   End
   Begin VB.Image btnSalir 
      Height          =   675
      Left            =   0
      Picture         =   "Frmmenu.frx":4E59B
      Top             =   6420
      Visible         =   0   'False
      Width           =   1980
   End
   Begin VB.Image btnEstadiosMasc 
      Height          =   795
      Left            =   0
      Top             =   4680
      Width           =   4575
   End
   Begin VB.Image btnEstadios 
      Height          =   675
      Left            =   0
      Picture         =   "Frmmenu.frx":4F81B
      Top             =   4800
      Visible         =   0   'False
      Width           =   4575
   End
   Begin VB.Image btnEstadisticasMasc 
      Height          =   915
      Left            =   0
      Top             =   3780
      Width           =   4575
   End
   Begin VB.Image btnEstadisticas 
      Height          =   675
      Left            =   0
      Picture         =   "Frmmenu.frx":51E7A
      Top             =   3900
      Visible         =   0   'False
      Width           =   4575
   End
   Begin VB.Image btnResultadosMasc 
      Height          =   915
      Left            =   0
      Top             =   2880
      Width           =   4575
   End
   Begin VB.Image btnResultados 
      Height          =   675
      Left            =   0
      Picture         =   "Frmmenu.frx":5442D
      Top             =   3000
      Visible         =   0   'False
      Width           =   4575
   End
   Begin VB.Image btnFixtureMasc 
      Height          =   795
      Left            =   0
      Top             =   2100
      Width           =   4575
   End
   Begin VB.Image btnFixture 
      Height          =   675
      Left            =   0
      Picture         =   "Frmmenu.frx":569BC
      Top             =   2100
      Visible         =   0   'False
      Width           =   4575
   End
End
Attribute VB_Name = "frmMenu"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
DefInt A-Z
Option Explicit
Option Base 1


Private Sub btnCreditos_MouseMove(Button As Integer, Shift As Integer, X As Single, Y As Single)
   imgCreditos.Visible = True
End Sub


Private Sub btnEstadiosMasc_Click()
   picOpcion4.Visible = False
   frmEstadios.Show
End Sub

Private Sub btnEstadiosMasc_MouseMove(Button As Integer, Shift As Integer, X As Single, Y As Single)
   btnFixture.Visible = False
   btnResultados.Visible = False
   btnEstadisticas.Visible = False
   btnSalir.Visible = False
   btnEstadios.Visible = True
   
   imgCreditos.Visible = False
   picOpcion1.Visible = False
   picOpcion2.Visible = False
   picOpcion3.Visible = False
   
   picOpcion4.Visible = True
End Sub


Private Sub btnEstadisticasMasc_Click()
   picOpcion3.Visible = False
   frmEstadisticas.CargarEstadisticas
   frmEstadisticas.Show
End Sub

Private Sub btnEstadisticasMasc_MouseMove(Button As Integer, Shift As Integer, X As Single, Y As Single)
   btnFixture.Visible = False
   btnResultados.Visible = False
   btnEstadios.Visible = False
   btnSalir.Visible = False
   btnEstadisticas.Visible = True
   
   imgCreditos.Visible = False
   picOpcion1.Visible = False
   picOpcion2.Visible = False
   picOpcion4.Visible = False
   
   picOpcion3.Visible = True
End Sub

Private Sub btnFixtureMasc_Click()
   picOpcion1.Visible = False
   frmFixture.Show
End Sub

Private Sub btnFixtureMasc_MouseMove(Button As Integer, Shift As Integer, X As Single, Y As Single)
   btnResultados.Visible = False
   btnEstadisticas.Visible = False
   btnEstadios.Visible = False
   btnSalir.Visible = False
   btnFixture.Visible = True
   
   imgCreditos.Visible = False
   picOpcion2.Visible = False
   picOpcion3.Visible = False
   picOpcion4.Visible = False
   
   picOpcion1.Visible = True
End Sub


Private Sub btnResultadosMasc_Click()
   picOpcion2.Visible = False
   frmResultados.Show
End Sub

Private Sub btnResultadosMasc_MouseMove(Button As Integer, Shift As Integer, X As Single, Y As Single)
   btnFixture.Visible = False
   btnEstadisticas.Visible = False
   btnEstadios.Visible = False
   btnSalir.Visible = False
   btnResultados.Visible = True
   
   imgCreditos.Visible = False
   picOpcion1.Visible = False
   picOpcion3.Visible = False
   picOpcion4.Visible = False
   
   picOpcion2.Visible = True
End Sub



Private Sub btnSalirMasc_Click()
   Dim rc
   
   rc = sndStopSound(0, 0)
   End
End Sub

Private Sub btnSalirMasc_MouseMove(Button As Integer, Shift As Integer, X As Single, Y As Single)
   btnFixture.Visible = False
   btnResultados.Visible = False
   btnEstadisticas.Visible = False
   btnEstadios.Visible = False
   btnSalir.Visible = True
End Sub

Private Sub Form_MouseMove(Button As Integer, Shift As Integer, X As Single, Y As Single)
   imgCreditos.Visible = False
   
   btnFixture.Visible = False
   btnResultados.Visible = False
   btnEstadisticas.Visible = False
   btnEstadios.Visible = False
   btnSalir.Visible = False
   
   picOpcion1.Visible = False
   picOpcion2.Visible = False
   picOpcion3.Visible = False
   picOpcion4.Visible = False
End Sub


