VERSION 5.00
Begin VB.Form frmRegistrar 
   Caption         =   "Plata Dulce 98' (VERSION NO REGISTRADA)"
   ClientHeight    =   6795
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   9480
   Icon            =   "frmRegistrar.frx":0000
   LinkTopic       =   "Form1"
   MaxButton       =   0   'False
   MinButton       =   0   'False
   ScaleHeight     =   6795
   ScaleWidth      =   9480
   StartUpPosition =   2  'CenterScreen
   WindowState     =   2  'Maximized
   Begin VB.TextBox Text2 
      Appearance      =   0  'Flat
      BackColor       =   &H00C0C0C0&
      BorderStyle     =   0  'None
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
      Height          =   255
      Left            =   3720
      TabIndex        =   10
      Text            =   "$10"
      Top             =   840
      Width           =   375
   End
   Begin VB.TextBox Text1 
      BackColor       =   &H00C0C0C0&
      Height          =   5175
      Left            =   4800
      Locked          =   -1  'True
      MultiLine       =   -1  'True
      ScrollBars      =   2  'Vertical
      TabIndex        =   9
      Text            =   "frmRegistrar.frx":030A
      Top             =   240
      Width           =   4695
   End
   Begin VB.Frame Frame1 
      Caption         =   " Registrándose "
      Enabled         =   0   'False
      Height          =   2535
      Left            =   120
      TabIndex        =   4
      Top             =   2880
      Width           =   4335
      Begin VB.TextBox txtClave 
         Enabled         =   0   'False
         Height          =   285
         Left            =   1440
         TabIndex        =   1
         Top             =   840
         Width           =   855
      End
      Begin VB.Label lblMensaje 
         Caption         =   "Ingrese aquí la clave que le fue asignada en este mismo momento, telefónicamente por los autores."
         Enabled         =   0   'False
         Height          =   855
         Left            =   240
         TabIndex        =   8
         Top             =   1440
         Width           =   3975
      End
      Begin VB.Label Label3 
         AutoSize        =   -1  'True
         Caption         =   "Clave............:"
         Enabled         =   0   'False
         Height          =   195
         Left            =   240
         TabIndex        =   7
         Top             =   840
         Width           =   990
      End
      Begin VB.Label lblID 
         AutoSize        =   -1  'True
         Enabled         =   0   'False
         Height          =   195
         Left            =   1440
         TabIndex        =   6
         Top             =   480
         Width           =   45
      End
      Begin VB.Label Label1 
         AutoSize        =   -1  'True
         Caption         =   "Identificación:"
         Enabled         =   0   'False
         Height          =   195
         Left            =   240
         TabIndex        =   5
         Top             =   480
         Width           =   990
      End
   End
   Begin VB.CommandButton cmdSeguir 
      Caption         =   "Seguir"
      Height          =   495
      Left            =   8280
      TabIndex        =   3
      Top             =   6000
      Width           =   1215
   End
   Begin VB.CommandButton cmdRegistrarse 
      Caption         =   "REGISTRARSE"
      Height          =   495
      Left            =   120
      TabIndex        =   2
      Top             =   6000
      Width           =   2295
   End
   Begin VB.TextBox txtTexto 
      Alignment       =   2  'Center
      BackColor       =   &H00C0C0C0&
      Height          =   2415
      Left            =   120
      Locked          =   -1  'True
      MultiLine       =   -1  'True
      TabIndex        =   0
      Text            =   "frmRegistrar.frx":0719
      Top             =   240
      Width           =   4335
   End
   Begin VB.Line Line1 
      X1              =   0
      X2              =   9480
      Y1              =   5760
      Y2              =   5760
   End
End
Attribute VB_Name = "frmRegistrar"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Option Explicit

Private Sub HacerRegistracion()
   Dim Dato As T_RegClave
   
   Dato.ID = Val(lblID)
   Dato.Clave = Val(txtClave)
   
   Open "pd.dat" For Random As #1 Len = Len(Dato)
      Put #1, 1, Dato
   Close #1
   
   Registrada = True
   frmPrincipal.Caption = " Plata Dulve 98'"
End Sub

Sub IngresarClave()
   Randomize Timer
   lblID.Caption = Int(Rnd * 1000000) + 100
   
   cmdRegistrarse.Caption = "Aceptar"
End Sub


Private Sub Registrarse()
   Label1.Enabled = True
   Label3.Enabled = True
   lblMensaje.Enabled = True
   lblID.Enabled = True
   txtClave.Enabled = True
   
   Frame1.Enabled = True
   IngresarClave
End Sub


Private Sub cmdRegistrarse_Click()
   Select Case cmdRegistrarse.Caption
      Case "REGISTRARSE":
         Registrarse
      Case "Aceptar"
         ChkIngreso
  End Select
End Sub


Private Sub cmdSeguir_Click()
   Unload Me
End Sub


Private Sub ChkIngreso()
   Dim ID As Long
   Dim Clave As Long
   
   ID = Val(lblID.Caption)
   Clave = Val(txtClave.Text)
   
   If Clave = Int(ID * 2 / 3 + 1500) Then
      HacerRegistracion
      lblMensaje = "Bravo!! Usted ya esta registrado!!"
   Else
      lblMensaje = "CLAVE INVALIDA!!!!"
   End If
      
   txtClave.Enabled = False
   cmdRegistrarse.Enabled = False
End Sub

Private Sub txtClave_KeyPress(KeyAscii As Integer)
   If KeyAscii = 13 Then
      KeyAscii = 0
      ChkIngreso
   End If
End Sub


