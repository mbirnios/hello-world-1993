VERSION 5.00
Begin VB.Form frmEmpate 
   BackColor       =   &H00808080&
   BorderStyle     =   1  'Fixed Single
   Caption         =   "Empate"
   ClientHeight    =   2055
   ClientLeft      =   45
   ClientTop       =   330
   ClientWidth     =   4260
   ControlBox      =   0   'False
   LinkTopic       =   "Form1"
   MaxButton       =   0   'False
   MinButton       =   0   'False
   ScaleHeight     =   2055
   ScaleWidth      =   4260
   StartUpPosition =   2  'CenterScreen
   Begin VB.CommandButton cmdAceptar 
      Caption         =   "Aceptar"
      Height          =   375
      Left            =   1440
      TabIndex        =   3
      Top             =   1560
      Width           =   1335
   End
   Begin VB.TextBox txtPenales 
      Height          =   285
      Index           =   2
      Left            =   2168
      TabIndex        =   2
      Top             =   1005
      Width           =   375
   End
   Begin VB.TextBox txtPenales 
      Height          =   285
      Index           =   1
      Left            =   1688
      TabIndex        =   1
      Top             =   1005
      Width           =   375
   End
   Begin VB.Label Label3 
      BackStyle       =   0  'Transparent
      Caption         =   "Hubo un empate entre estos dos equipos, por favor  defina el resultado  por penales manualmente."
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
      Height          =   735
      Left            =   240
      TabIndex        =   0
      Top             =   120
      Width           =   3735
   End
   Begin VB.Label lblEquipo 
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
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
      ForeColor       =   &H80000008&
      Height          =   270
      Index           =   2
      Left            =   2655
      TabIndex        =   4
      Top             =   1005
      Width           =   645
   End
   Begin VB.Label lblEquipo 
      Alignment       =   1  'Right Justify
      Appearance      =   0  'Flat
      AutoSize        =   -1  'True
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   1  'Fixed Single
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
      ForeColor       =   &H80000008&
      Height          =   270
      Index           =   1
      Left            =   975
      TabIndex        =   5
      Top             =   1005
      Width           =   645
   End
End
Attribute VB_Name = "frmEmpate"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Option Explicit

Private Sub Command1_Click()

End Sub

Private Sub cmdAceptar_Click()
   If (txtPenales(1) <> "") And (txtPenales(2)) <> "" Then
      'Si son iguales, (es un boludo)
      If Val(txtPenales(1)) = Val(txtPenales(2)) Then
         Beep
         Exit Sub
      End If
      
      Penales1 = Val(txtPenales(1))
      Penales2 = Val(txtPenales(2))
      Unload Me
   Else
      Beep
   End If
End Sub

Private Sub Form_Load()
   lblEquipo(1) = " " + EEmpate1 + " "
   lblEquipo(2) = " " + EEmpate2 + " "
End Sub

Private Sub txtPenales_KeyPress(Index As Integer, KeyAscii As Integer)
   If KeyAscii = 13 Then
      SendKeys ("{Tab}")
      KeyAscii = 0
   End If
End Sub


