VERSION 5.00
Begin VB.Form frmInicio 
   BorderStyle     =   0  'None
   Caption         =   "Form1"
   ClientHeight    =   2250
   ClientLeft      =   0
   ClientTop       =   0
   ClientWidth     =   5250
   LinkTopic       =   "Form1"
   MaxButton       =   0   'False
   MinButton       =   0   'False
   MousePointer    =   11  'Hourglass
   Picture         =   "frmInicio.frx":0000
   ScaleHeight     =   2250
   ScaleWidth      =   5250
   ShowInTaskbar   =   0   'False
   StartUpPosition =   2  'CenterScreen
   Begin VB.Timer Timer1 
      Left            =   0
      Top             =   0
   End
End
Attribute VB_Name = "frmInicio"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Option Explicit

Private Sub Form_Load()
   frmPrincipal.Midi.Command = "Open"
   frmPrincipal.Midi.Command = "PLAY"
End Sub

Private Sub Form_Paint()
  ' Cargo ahora el libro de chance
   
   Dim n As Integer
   
   Open "chance.dat" For Random As #1 Len = Len(DatosChance(1))
   
   For n = 1 To 1323
      Get #1, n, DatosChance(n)
   Next n
   
   Close #1
   
   CargarLibroChance
   
   Timer1.Interval = 1000
End Sub


Private Sub Timer1_Timer()
   Unload Me
End Sub


