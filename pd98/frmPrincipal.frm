VERSION 5.00
Object = "{C1A8AF28-1257-101B-8FB0-0020AF039CA3}#1.1#0"; "MCI32.OCX"
Begin VB.Form frmPrincipal 
   Appearance      =   0  'Flat
   AutoRedraw      =   -1  'True
   BackColor       =   &H00000000&
   BorderStyle     =   1  'Fixed Single
   Caption         =   " Plata Dulce 98' (VERSION NO REGISTRADA)"
   ClientHeight    =   6795
   ClientLeft      =   45
   ClientTop       =   330
   ClientWidth     =   9480
   DrawMode        =   1  'Blackness
   FillStyle       =   0  'Solid
   Icon            =   "frmPrincipal.frx":0000
   LinkTopic       =   "Form1"
   MaxButton       =   0   'False
   MinButton       =   0   'False
   Moveable        =   0   'False
   Picture         =   "frmPrincipal.frx":030A
   ScaleHeight     =   6795
   ScaleWidth      =   9480
   StartUpPosition =   2  'CenterScreen
   WindowState     =   2  'Maximized
   Begin VB.CheckBox chkSonidos 
      BackColor       =   &H00000000&
      Caption         =   "Sonidos"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   7920
      TabIndex        =   4
      Top             =   1680
      Value           =   1  'Checked
      Width           =   1335
   End
   Begin VB.CheckBox chkMusica 
      BackColor       =   &H00000000&
      Caption         =   "Musica MIDI"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FFFFFF&
      Height          =   255
      Left            =   7920
      TabIndex        =   3
      Top             =   2040
      Value           =   1  'Checked
      Width           =   1335
   End
   Begin VB.CommandButton cmdAcerca 
      Height          =   1845
      Left            =   5880
      Picture         =   "frmPrincipal.frx":1D5AF
      Style           =   1  'Graphical
      TabIndex        =   0
      Top             =   4920
      Width           =   3435
   End
   Begin VB.CommandButton cmdDoblaje 
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   13.5
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   2415
      Left            =   600
      Picture         =   "frmPrincipal.frx":20E2D
      Style           =   1  'Graphical
      TabIndex        =   2
      Top             =   3150
      Width           =   1695
   End
   Begin VB.CommandButton cmdRuleta 
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   13.5
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1695
      Left            =   600
      MaskColor       =   &H80000005&
      Picture         =   "frmPrincipal.frx":22110
      Style           =   1  'Graphical
      TabIndex        =   1
      Top             =   1320
      UseMaskColor    =   -1  'True
      Width           =   1695
   End
   Begin MCI.MMControl Midi 
      Height          =   495
      Left            =   0
      TabIndex        =   5
      Top             =   0
      Visible         =   0   'False
      Width           =   3540
      _ExtentX        =   6244
      _ExtentY        =   873
      _Version        =   327680
      PrevEnabled     =   -1  'True
      NextEnabled     =   -1  'True
      PlayEnabled     =   -1  'True
      PauseEnabled    =   -1  'True
      BackEnabled     =   -1  'True
      StepEnabled     =   -1  'True
      StopEnabled     =   -1  'True
      RecordEnabled   =   -1  'True
      EjectEnabled    =   -1  'True
      AutoEnable      =   0   'False
      Enabled         =   0   'False
      DeviceType      =   ""
      FileName        =   "musica.mid"
   End
End
Attribute VB_Name = "frmPrincipal"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Option Explicit

Private Sub chkMusica_Click()
   If chkMusica.Value = 0 Then
      Midi.Command = "Stop"
      Midi.Command = "Close"
   Else
      Midi.Command = "Open"
      Midi.Command = "Play"
   End If
End Sub


Private Sub chkSonidos_Click()
   If chkSonidos.Value = 1 Then
      frmRuleta.TiraRuleta.Volume = 1000
   Else
      frmRuleta.TiraRuleta.Volume = 0
   End If
End Sub


Private Sub cmdAcerca_Click()
   cmdAcerca.Visible = False
   cmdRuleta.Visible = False
   cmdDoblaje.Visible = False
   chkMusica.Visible = False
   chkSonidos.Visible = False
   
   frmAcerca.Show 1
End Sub

Private Sub cmdDoblaje_Click()
   frmDoblaje.Show
End Sub

Private Sub cmdRuleta_Click()
   frmRuleta.Show
End Sub

Private Sub Form_Unload(Cancel As Integer)
   End
End Sub

Private Sub Midi_Done(NotifyCode As Integer)
   frmPrincipal.Midi.Command = "PLAY"
End Sub


