VERSION 5.00
Begin VB.Form frmEstadisticas 
   BorderStyle     =   0  'None
   Caption         =   "Estadisticas"
   ClientHeight    =   7200
   ClientLeft      =   0
   ClientTop       =   0
   ClientWidth     =   9600
   LinkTopic       =   "Form1"
   Picture         =   "frmEstadisticas.frx":0000
   ScaleHeight     =   7200
   ScaleWidth      =   9600
   ShowInTaskbar   =   0   'False
   StartUpPosition =   2  'CenterScreen
   Begin VB.Image btnGF2Masc 
      Height          =   525
      Left            =   7920
      Top             =   2910
      Width           =   1425
   End
   Begin VB.Image btnGC2Masc 
      Height          =   525
      Left            =   7920
      Top             =   4230
      Width           =   1425
   End
   Begin VB.Image btnDG2Masc 
      Height          =   525
      Left            =   7920
      Top             =   5550
      Width           =   1425
   End
   Begin VB.Image btnDG1Masc 
      Height          =   525
      Left            =   7920
      Top             =   4890
      Width           =   1425
   End
   Begin VB.Image btnGC1Masc 
      Height          =   525
      Left            =   7920
      Top             =   3570
      Width           =   1425
   End
   Begin VB.Image btnGF1Masc 
      Height          =   525
      Left            =   7920
      Top             =   2250
      Width           =   1425
   End
   Begin VB.Image btnGC1 
      Height          =   525
      Left            =   7930
      Picture         =   "frmEstadisticas.frx":1BB77
      Top             =   3570
      Visible         =   0   'False
      Width           =   1425
   End
   Begin VB.Image btnDG2 
      Height          =   525
      Left            =   7930
      Picture         =   "frmEstadisticas.frx":1C365
      Top             =   5550
      Visible         =   0   'False
      Width           =   1425
   End
   Begin VB.Image btnGC2 
      Height          =   525
      Left            =   7930
      Picture         =   "frmEstadisticas.frx":1CBA2
      Top             =   4230
      Visible         =   0   'False
      Width           =   1425
   End
   Begin VB.Image btnDG1 
      Height          =   525
      Left            =   7930
      Picture         =   "frmEstadisticas.frx":1D383
      Top             =   4890
      Visible         =   0   'False
      Width           =   1425
   End
   Begin VB.Image btnGF2 
      Height          =   525
      Left            =   7930
      Picture         =   "frmEstadisticas.frx":1DBDD
      Top             =   2910
      Visible         =   0   'False
      Width           =   1425
   End
   Begin VB.Image btnGF1 
      Height          =   525
      Left            =   7930
      Picture         =   "frmEstadisticas.frx":1E3B5
      Top             =   2250
      Width           =   1425
   End
   Begin VB.Label lblTitulos 
      BackStyle       =   0  'Transparent
      Caption         =   "En SERIE de PENALES +/--"
      ForeColor       =   &H00C0FFFF&
      Height          =   375
      Index           =   8
      Left            =   6120
      TabIndex        =   327
      Top             =   1365
      Width           =   1065
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   32
      Left            =   6600
      TabIndex        =   326
      Top             =   6960
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   1
      Left            =   6600
      TabIndex        =   325
      Top             =   1920
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   2
      Left            =   6600
      TabIndex        =   324
      Top             =   2085
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   3
      Left            =   6600
      TabIndex        =   323
      Top             =   2265
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   4
      Left            =   6600
      TabIndex        =   322
      Top             =   2430
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   5
      Left            =   6600
      TabIndex        =   321
      Top             =   2595
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   6
      Left            =   6600
      TabIndex        =   320
      Top             =   2775
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   7
      Left            =   6600
      TabIndex        =   319
      Top             =   2940
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   8
      Left            =   6600
      TabIndex        =   318
      Top             =   3105
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   9
      Left            =   6600
      TabIndex        =   317
      Top             =   3270
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   10
      Left            =   6600
      TabIndex        =   316
      Top             =   3435
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   11
      Left            =   6600
      TabIndex        =   315
      Top             =   3600
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   12
      Left            =   6600
      TabIndex        =   314
      Top             =   3765
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   13
      Left            =   6600
      TabIndex        =   313
      Top             =   3915
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   14
      Left            =   6600
      TabIndex        =   312
      Top             =   4080
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   15
      Left            =   6600
      TabIndex        =   311
      Top             =   4245
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   16
      Left            =   6600
      TabIndex        =   310
      Top             =   4395
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   17
      Left            =   6600
      TabIndex        =   309
      Top             =   4560
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   18
      Left            =   6600
      TabIndex        =   308
      Top             =   4725
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   19
      Left            =   6600
      TabIndex        =   307
      Top             =   4875
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   20
      Left            =   6600
      TabIndex        =   306
      Top             =   5040
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   21
      Left            =   6600
      TabIndex        =   305
      Top             =   5205
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   22
      Left            =   6600
      TabIndex        =   304
      Top             =   5355
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   23
      Left            =   6600
      TabIndex        =   303
      Top             =   5520
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   24
      Left            =   6600
      TabIndex        =   302
      Top             =   5685
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   25
      Left            =   6600
      TabIndex        =   301
      Top             =   5835
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   26
      Left            =   6600
      TabIndex        =   300
      Top             =   6000
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   27
      Left            =   6600
      TabIndex        =   299
      Top             =   6165
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   28
      Left            =   6600
      TabIndex        =   298
      Top             =   6315
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   29
      Left            =   6600
      TabIndex        =   297
      Top             =   6480
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   30
      Left            =   6600
      TabIndex        =   296
      Top             =   6645
      Width           =   105
   End
   Begin VB.Label lblPenNo 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   31
      Left            =   6600
      TabIndex        =   295
      Top             =   6795
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   32
      Left            =   6120
      TabIndex        =   294
      Top             =   6960
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   1
      Left            =   6120
      TabIndex        =   293
      Top             =   1920
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   2
      Left            =   6120
      TabIndex        =   292
      Top             =   2085
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   3
      Left            =   6120
      TabIndex        =   291
      Top             =   2265
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   4
      Left            =   6120
      TabIndex        =   290
      Top             =   2430
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   5
      Left            =   6120
      TabIndex        =   289
      Top             =   2595
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   6
      Left            =   6120
      TabIndex        =   288
      Top             =   2775
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   7
      Left            =   6120
      TabIndex        =   287
      Top             =   2940
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   8
      Left            =   6120
      TabIndex        =   286
      Top             =   3105
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   9
      Left            =   6120
      TabIndex        =   285
      Top             =   3270
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   10
      Left            =   6120
      TabIndex        =   284
      Top             =   3435
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   11
      Left            =   6120
      TabIndex        =   283
      Top             =   3600
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   12
      Left            =   6120
      TabIndex        =   282
      Top             =   3765
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   13
      Left            =   6120
      TabIndex        =   281
      Top             =   3915
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   14
      Left            =   6120
      TabIndex        =   280
      Top             =   4080
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   15
      Left            =   6120
      TabIndex        =   279
      Top             =   4245
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   16
      Left            =   6120
      TabIndex        =   278
      Top             =   4395
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   17
      Left            =   6120
      TabIndex        =   277
      Top             =   4560
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   18
      Left            =   6120
      TabIndex        =   276
      Top             =   4725
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   19
      Left            =   6120
      TabIndex        =   275
      Top             =   4875
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   20
      Left            =   6120
      TabIndex        =   274
      Top             =   5040
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   21
      Left            =   6120
      TabIndex        =   273
      Top             =   5205
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   22
      Left            =   6120
      TabIndex        =   272
      Top             =   5355
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   23
      Left            =   6120
      TabIndex        =   271
      Top             =   5520
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   24
      Left            =   6120
      TabIndex        =   270
      Top             =   5685
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   25
      Left            =   6120
      TabIndex        =   269
      Top             =   5835
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   26
      Left            =   6120
      TabIndex        =   268
      Top             =   6000
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   27
      Left            =   6120
      TabIndex        =   267
      Top             =   6165
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   28
      Left            =   6120
      TabIndex        =   266
      Top             =   6315
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   29
      Left            =   6120
      TabIndex        =   265
      Top             =   6480
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   30
      Left            =   6120
      TabIndex        =   264
      Top             =   6645
      Width           =   105
   End
   Begin VB.Label lblPenSi 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   31
      Left            =   6120
      TabIndex        =   263
      Top             =   6795
      Width           =   105
   End
   Begin VB.Label lblTitulos 
      BackStyle       =   0  'Transparent
      Caption         =   "DIF. GOL"
      ForeColor       =   &H00C0FFFF&
      Height          =   375
      Index           =   7
      Left            =   5280
      TabIndex        =   262
      Top             =   1365
      Width           =   345
   End
   Begin VB.Label lblTitulos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "GC"
      ForeColor       =   &H00C0FFFF&
      Height          =   195
      Index           =   6
      Left            =   4800
      TabIndex        =   261
      Top             =   1560
      Width           =   225
   End
   Begin VB.Label lblTitulos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "GF"
      ForeColor       =   &H00C0FFFF&
      Height          =   195
      Index           =   5
      Left            =   4320
      TabIndex        =   260
      Top             =   1560
      Width           =   210
   End
   Begin VB.Label lblTitulos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "E"
      ForeColor       =   &H00C0FFFF&
      Height          =   195
      Index           =   4
      Left            =   3840
      TabIndex        =   259
      Top             =   1560
      Width           =   105
   End
   Begin VB.Label lblTitulos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "P"
      ForeColor       =   &H00C0FFFF&
      Height          =   195
      Index           =   3
      Left            =   3360
      TabIndex        =   258
      Top             =   1560
      Width           =   105
   End
   Begin VB.Label lblTitulos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "G"
      ForeColor       =   &H00C0FFFF&
      Height          =   195
      Index           =   2
      Left            =   2880
      TabIndex        =   257
      Top             =   1560
      Width           =   120
   End
   Begin VB.Label lblTitulos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "PJ"
      ForeColor       =   &H00C0FFFF&
      Height          =   195
      Index           =   1
      Left            =   2400
      TabIndex        =   256
      Top             =   1560
      Width           =   180
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   31
      Left            =   5280
      TabIndex        =   255
      Top             =   6795
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   30
      Left            =   5280
      TabIndex        =   254
      Top             =   6645
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   29
      Left            =   5280
      TabIndex        =   253
      Top             =   6480
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   28
      Left            =   5280
      TabIndex        =   252
      Top             =   6315
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   27
      Left            =   5280
      TabIndex        =   251
      Top             =   6165
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   26
      Left            =   5280
      TabIndex        =   250
      Top             =   6000
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   25
      Left            =   5280
      TabIndex        =   249
      Top             =   5835
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   24
      Left            =   5280
      TabIndex        =   248
      Top             =   5685
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   23
      Left            =   5280
      TabIndex        =   247
      Top             =   5520
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   22
      Left            =   5280
      TabIndex        =   246
      Top             =   5355
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   21
      Left            =   5280
      TabIndex        =   245
      Top             =   5205
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   20
      Left            =   5280
      TabIndex        =   244
      Top             =   5040
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   19
      Left            =   5280
      TabIndex        =   243
      Top             =   4875
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   18
      Left            =   5280
      TabIndex        =   242
      Top             =   4725
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   17
      Left            =   5280
      TabIndex        =   241
      Top             =   4560
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   16
      Left            =   5280
      TabIndex        =   240
      Top             =   4395
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   15
      Left            =   5280
      TabIndex        =   239
      Top             =   4245
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   14
      Left            =   5280
      TabIndex        =   238
      Top             =   4080
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   13
      Left            =   5280
      TabIndex        =   237
      Top             =   3915
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   12
      Left            =   5280
      TabIndex        =   236
      Top             =   3765
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   11
      Left            =   5280
      TabIndex        =   235
      Top             =   3600
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   10
      Left            =   5280
      TabIndex        =   234
      Top             =   3435
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   9
      Left            =   5280
      TabIndex        =   233
      Top             =   3270
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   8
      Left            =   5280
      TabIndex        =   232
      Top             =   3105
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   7
      Left            =   5280
      TabIndex        =   231
      Top             =   2940
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   6
      Left            =   5280
      TabIndex        =   230
      Top             =   2775
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   5
      Left            =   5280
      TabIndex        =   229
      Top             =   2595
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   4
      Left            =   5280
      TabIndex        =   228
      Top             =   2430
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   3
      Left            =   5280
      TabIndex        =   227
      Top             =   2280
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   2
      Left            =   5280
      TabIndex        =   226
      Top             =   2085
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   1
      Left            =   5280
      TabIndex        =   225
      Top             =   1920
      Width           =   105
   End
   Begin VB.Label lblDG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   32
      Left            =   5280
      TabIndex        =   224
      Top             =   6960
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   31
      Left            =   4800
      TabIndex        =   223
      Top             =   6795
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   30
      Left            =   4800
      TabIndex        =   222
      Top             =   6645
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   29
      Left            =   4800
      TabIndex        =   221
      Top             =   6480
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   28
      Left            =   4800
      TabIndex        =   220
      Top             =   6315
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   27
      Left            =   4800
      TabIndex        =   219
      Top             =   6165
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   26
      Left            =   4800
      TabIndex        =   218
      Top             =   6000
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   25
      Left            =   4800
      TabIndex        =   217
      Top             =   5835
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   24
      Left            =   4800
      TabIndex        =   216
      Top             =   5685
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   23
      Left            =   4800
      TabIndex        =   215
      Top             =   5520
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   22
      Left            =   4800
      TabIndex        =   214
      Top             =   5355
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   21
      Left            =   4800
      TabIndex        =   213
      Top             =   5205
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   20
      Left            =   4800
      TabIndex        =   212
      Top             =   5040
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   19
      Left            =   4800
      TabIndex        =   211
      Top             =   4875
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   18
      Left            =   4800
      TabIndex        =   210
      Top             =   4725
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   17
      Left            =   4800
      TabIndex        =   209
      Top             =   4560
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   16
      Left            =   4800
      TabIndex        =   208
      Top             =   4395
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   15
      Left            =   4800
      TabIndex        =   207
      Top             =   4245
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   14
      Left            =   4800
      TabIndex        =   206
      Top             =   4080
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   13
      Left            =   4800
      TabIndex        =   205
      Top             =   3915
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   12
      Left            =   4800
      TabIndex        =   204
      Top             =   3765
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   11
      Left            =   4800
      TabIndex        =   203
      Top             =   3600
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   10
      Left            =   4800
      TabIndex        =   202
      Top             =   3435
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   9
      Left            =   4800
      TabIndex        =   201
      Top             =   3270
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   8
      Left            =   4800
      TabIndex        =   200
      Top             =   3105
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   7
      Left            =   4800
      TabIndex        =   199
      Top             =   2940
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   6
      Left            =   4800
      TabIndex        =   198
      Top             =   2775
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   5
      Left            =   4800
      TabIndex        =   197
      Top             =   2595
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   4
      Left            =   4800
      TabIndex        =   196
      Top             =   2430
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   3
      Left            =   4800
      TabIndex        =   195
      Top             =   2265
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   2
      Left            =   4800
      TabIndex        =   194
      Top             =   2085
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   1
      Left            =   4800
      TabIndex        =   193
      Top             =   1920
      Width           =   105
   End
   Begin VB.Label lblGC 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   32
      Left            =   4800
      TabIndex        =   192
      Top             =   6960
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   31
      Left            =   4320
      TabIndex        =   191
      Top             =   6795
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   30
      Left            =   4320
      TabIndex        =   190
      Top             =   6645
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   29
      Left            =   4320
      TabIndex        =   189
      Top             =   6480
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   28
      Left            =   4320
      TabIndex        =   188
      Top             =   6315
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   27
      Left            =   4320
      TabIndex        =   187
      Top             =   6165
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   26
      Left            =   4320
      TabIndex        =   186
      Top             =   6000
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   25
      Left            =   4320
      TabIndex        =   185
      Top             =   5835
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   24
      Left            =   4320
      TabIndex        =   184
      Top             =   5685
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   23
      Left            =   4320
      TabIndex        =   183
      Top             =   5520
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   22
      Left            =   4320
      TabIndex        =   182
      Top             =   5355
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   21
      Left            =   4320
      TabIndex        =   181
      Top             =   5205
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   20
      Left            =   4320
      TabIndex        =   180
      Top             =   5040
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   19
      Left            =   4320
      TabIndex        =   179
      Top             =   4875
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   18
      Left            =   4320
      TabIndex        =   178
      Top             =   4725
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   17
      Left            =   4320
      TabIndex        =   177
      Top             =   4560
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   16
      Left            =   4320
      TabIndex        =   176
      Top             =   4395
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   15
      Left            =   4320
      TabIndex        =   175
      Top             =   4245
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   14
      Left            =   4320
      TabIndex        =   174
      Top             =   4080
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   13
      Left            =   4320
      TabIndex        =   173
      Top             =   3915
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   12
      Left            =   4320
      TabIndex        =   172
      Top             =   3765
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   11
      Left            =   4320
      TabIndex        =   171
      Top             =   3600
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   10
      Left            =   4320
      TabIndex        =   170
      Top             =   3435
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   9
      Left            =   4320
      TabIndex        =   169
      Top             =   3270
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   8
      Left            =   4320
      TabIndex        =   168
      Top             =   3105
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   7
      Left            =   4320
      TabIndex        =   167
      Top             =   2940
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   6
      Left            =   4320
      TabIndex        =   166
      Top             =   2775
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   5
      Left            =   4320
      TabIndex        =   165
      Top             =   2595
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   4
      Left            =   4320
      TabIndex        =   164
      Top             =   2430
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   3
      Left            =   4320
      TabIndex        =   163
      Top             =   2265
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   2
      Left            =   4320
      TabIndex        =   162
      Top             =   2085
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   1
      Left            =   4320
      TabIndex        =   161
      Top             =   1920
      Width           =   105
   End
   Begin VB.Label lblGF 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   32
      Left            =   4320
      TabIndex        =   160
      Top             =   6960
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   31
      Left            =   3840
      TabIndex        =   159
      Top             =   6795
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   30
      Left            =   3840
      TabIndex        =   158
      Top             =   6645
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   29
      Left            =   3840
      TabIndex        =   157
      Top             =   6480
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   28
      Left            =   3840
      TabIndex        =   156
      Top             =   6315
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   27
      Left            =   3840
      TabIndex        =   155
      Top             =   6165
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   26
      Left            =   3840
      TabIndex        =   154
      Top             =   6000
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   25
      Left            =   3840
      TabIndex        =   153
      Top             =   5835
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   24
      Left            =   3840
      TabIndex        =   152
      Top             =   5685
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   23
      Left            =   3840
      TabIndex        =   151
      Top             =   5520
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   22
      Left            =   3840
      TabIndex        =   150
      Top             =   5355
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   21
      Left            =   3840
      TabIndex        =   149
      Top             =   5205
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   20
      Left            =   3840
      TabIndex        =   148
      Top             =   5040
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   19
      Left            =   3840
      TabIndex        =   147
      Top             =   4875
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   18
      Left            =   3840
      TabIndex        =   146
      Top             =   4725
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   17
      Left            =   3840
      TabIndex        =   145
      Top             =   4560
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   16
      Left            =   3840
      TabIndex        =   144
      Top             =   4395
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   15
      Left            =   3840
      TabIndex        =   143
      Top             =   4245
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   14
      Left            =   3840
      TabIndex        =   142
      Top             =   4080
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   13
      Left            =   3840
      TabIndex        =   141
      Top             =   3915
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   12
      Left            =   3840
      TabIndex        =   140
      Top             =   3765
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   11
      Left            =   3840
      TabIndex        =   139
      Top             =   3600
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   10
      Left            =   3840
      TabIndex        =   138
      Top             =   3435
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   9
      Left            =   3840
      TabIndex        =   137
      Top             =   3270
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   8
      Left            =   3840
      TabIndex        =   136
      Top             =   3105
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   7
      Left            =   3840
      TabIndex        =   135
      Top             =   2940
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   6
      Left            =   3840
      TabIndex        =   134
      Top             =   2775
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   5
      Left            =   3840
      TabIndex        =   133
      Top             =   2595
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   4
      Left            =   3840
      TabIndex        =   132
      Top             =   2430
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   3
      Left            =   3840
      TabIndex        =   131
      Top             =   2265
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   2
      Left            =   3840
      TabIndex        =   130
      Top             =   2085
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   1
      Left            =   3840
      TabIndex        =   129
      Top             =   1920
      Width           =   105
   End
   Begin VB.Label lblE 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   32
      Left            =   3840
      TabIndex        =   128
      Top             =   6960
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   31
      Left            =   3360
      TabIndex        =   127
      Top             =   6795
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   30
      Left            =   3360
      TabIndex        =   126
      Top             =   6645
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   29
      Left            =   3360
      TabIndex        =   125
      Top             =   6480
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   28
      Left            =   3360
      TabIndex        =   124
      Top             =   6315
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   27
      Left            =   3360
      TabIndex        =   123
      Top             =   6165
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   26
      Left            =   3360
      TabIndex        =   122
      Top             =   6000
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   25
      Left            =   3360
      TabIndex        =   121
      Top             =   5835
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   24
      Left            =   3360
      TabIndex        =   120
      Top             =   5685
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   23
      Left            =   3360
      TabIndex        =   119
      Top             =   5520
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   22
      Left            =   3360
      TabIndex        =   118
      Top             =   5355
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   21
      Left            =   3360
      TabIndex        =   117
      Top             =   5205
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   20
      Left            =   3360
      TabIndex        =   116
      Top             =   5040
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   19
      Left            =   3360
      TabIndex        =   115
      Top             =   4875
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   18
      Left            =   3360
      TabIndex        =   114
      Top             =   4725
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   17
      Left            =   3360
      TabIndex        =   113
      Top             =   4560
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   16
      Left            =   3360
      TabIndex        =   112
      Top             =   4395
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   15
      Left            =   3360
      TabIndex        =   111
      Top             =   4245
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   14
      Left            =   3360
      TabIndex        =   110
      Top             =   4080
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   13
      Left            =   3360
      TabIndex        =   109
      Top             =   3915
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   12
      Left            =   3360
      TabIndex        =   108
      Top             =   3765
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   11
      Left            =   3360
      TabIndex        =   107
      Top             =   3600
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   10
      Left            =   3360
      TabIndex        =   106
      Top             =   3435
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   9
      Left            =   3360
      TabIndex        =   105
      Top             =   3270
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   8
      Left            =   3360
      TabIndex        =   104
      Top             =   3105
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   7
      Left            =   3360
      TabIndex        =   103
      Top             =   2940
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   6
      Left            =   3360
      TabIndex        =   102
      Top             =   2775
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   5
      Left            =   3360
      TabIndex        =   101
      Top             =   2595
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   4
      Left            =   3360
      TabIndex        =   100
      Top             =   2430
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   3
      Left            =   3360
      TabIndex        =   99
      Top             =   2265
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   2
      Left            =   3360
      TabIndex        =   98
      Top             =   2085
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   1
      Left            =   3360
      TabIndex        =   97
      Top             =   1920
      Width           =   105
   End
   Begin VB.Label lblP 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   32
      Left            =   3360
      TabIndex        =   96
      Top             =   6960
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   31
      Left            =   2880
      TabIndex        =   95
      Top             =   6795
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   30
      Left            =   2880
      TabIndex        =   94
      Top             =   6645
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   29
      Left            =   2880
      TabIndex        =   93
      Top             =   6480
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   28
      Left            =   2880
      TabIndex        =   92
      Top             =   6315
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   27
      Left            =   2880
      TabIndex        =   91
      Top             =   6165
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   26
      Left            =   2880
      TabIndex        =   90
      Top             =   6000
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   25
      Left            =   2880
      TabIndex        =   89
      Top             =   5835
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   24
      Left            =   2880
      TabIndex        =   88
      Top             =   5685
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   23
      Left            =   2880
      TabIndex        =   87
      Top             =   5520
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   22
      Left            =   2880
      TabIndex        =   86
      Top             =   5355
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   21
      Left            =   2880
      TabIndex        =   85
      Top             =   5205
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   20
      Left            =   2880
      TabIndex        =   84
      Top             =   5040
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   19
      Left            =   2880
      TabIndex        =   83
      Top             =   4875
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   18
      Left            =   2880
      TabIndex        =   82
      Top             =   4725
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   17
      Left            =   2880
      TabIndex        =   81
      Top             =   4560
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   16
      Left            =   2880
      TabIndex        =   80
      Top             =   4395
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   15
      Left            =   2880
      TabIndex        =   79
      Top             =   4245
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   14
      Left            =   2880
      TabIndex        =   78
      Top             =   4080
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   13
      Left            =   2880
      TabIndex        =   77
      Top             =   3915
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   12
      Left            =   2880
      TabIndex        =   76
      Top             =   3765
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   11
      Left            =   2880
      TabIndex        =   75
      Top             =   3600
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   10
      Left            =   2880
      TabIndex        =   74
      Top             =   3435
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   9
      Left            =   2880
      TabIndex        =   73
      Top             =   3270
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   8
      Left            =   2880
      TabIndex        =   72
      Top             =   3105
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   7
      Left            =   2880
      TabIndex        =   71
      Top             =   2940
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   6
      Left            =   2880
      TabIndex        =   70
      Top             =   2775
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   5
      Left            =   2880
      TabIndex        =   69
      Top             =   2595
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   4
      Left            =   2880
      TabIndex        =   68
      Top             =   2430
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   3
      Left            =   2880
      TabIndex        =   67
      Top             =   2265
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   2
      Left            =   2880
      TabIndex        =   66
      Top             =   2085
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   1
      Left            =   2880
      TabIndex        =   65
      Top             =   1920
      Width           =   105
   End
   Begin VB.Label lblG 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   32
      Left            =   2880
      TabIndex        =   64
      Top             =   6960
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   31
      Left            =   2400
      TabIndex        =   63
      Top             =   6795
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   30
      Left            =   2400
      TabIndex        =   62
      Top             =   6645
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   29
      Left            =   2400
      TabIndex        =   61
      Top             =   6480
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   28
      Left            =   2400
      TabIndex        =   60
      Top             =   6315
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   27
      Left            =   2400
      TabIndex        =   59
      Top             =   6165
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   26
      Left            =   2400
      TabIndex        =   58
      Top             =   6000
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   25
      Left            =   2400
      TabIndex        =   57
      Top             =   5835
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   24
      Left            =   2400
      TabIndex        =   56
      Top             =   5685
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   23
      Left            =   2400
      TabIndex        =   55
      Top             =   5520
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   22
      Left            =   2400
      TabIndex        =   54
      Top             =   5355
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   21
      Left            =   2400
      TabIndex        =   53
      Top             =   5205
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   20
      Left            =   2400
      TabIndex        =   52
      Top             =   5040
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   19
      Left            =   2400
      TabIndex        =   51
      Top             =   4875
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   18
      Left            =   2400
      TabIndex        =   50
      Top             =   4725
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   17
      Left            =   2400
      TabIndex        =   49
      Top             =   4560
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   16
      Left            =   2400
      TabIndex        =   48
      Top             =   4395
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   15
      Left            =   2400
      TabIndex        =   47
      Top             =   4245
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   14
      Left            =   2400
      TabIndex        =   46
      Top             =   4080
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   13
      Left            =   2400
      TabIndex        =   45
      Top             =   3915
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   12
      Left            =   2400
      TabIndex        =   44
      Top             =   3765
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   11
      Left            =   2400
      TabIndex        =   43
      Top             =   3600
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   10
      Left            =   2400
      TabIndex        =   42
      Top             =   3435
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   9
      Left            =   2400
      TabIndex        =   41
      Top             =   3270
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   8
      Left            =   2400
      TabIndex        =   40
      Top             =   3105
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   7
      Left            =   2400
      TabIndex        =   39
      Top             =   2940
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   6
      Left            =   2400
      TabIndex        =   38
      Top             =   2775
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   5
      Left            =   2400
      TabIndex        =   37
      Top             =   2595
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   4
      Left            =   2400
      TabIndex        =   36
      Top             =   2430
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   3
      Left            =   2400
      TabIndex        =   35
      Top             =   2265
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   2
      Left            =   2400
      TabIndex        =   34
      Top             =   2085
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   1
      Left            =   2400
      TabIndex        =   33
      Top             =   1920
      Width           =   105
   End
   Begin VB.Label lblPJ 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "0"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   32
      Left            =   2400
      TabIndex        =   32
      Top             =   6960
      Width           =   105
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "TUNEZ"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   31
      Left            =   240
      TabIndex        =   31
      Top             =   6795
      Width           =   555
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "SUDAFRICA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   30
      Left            =   240
      TabIndex        =   30
      Top             =   6645
      Width           =   975
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "RUMANIA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   29
      Left            =   240
      TabIndex        =   29
      Top             =   6480
      Width           =   795
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "PARAGUAY"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   28
      Left            =   240
      TabIndex        =   28
      Top             =   6315
      Width           =   945
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "NORUEGA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   27
      Left            =   240
      TabIndex        =   27
      Top             =   6165
      Width           =   825
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "NIGERIA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   26
      Left            =   240
      TabIndex        =   26
      Top             =   6000
      Width           =   690
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "MEXICO"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   25
      Left            =   240
      TabIndex        =   25
      Top             =   5835
      Width           =   660
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "MARRUECOS"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   24
      Left            =   240
      TabIndex        =   24
      Top             =   5685
      Width           =   1080
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "JAPON"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   23
      Left            =   240
      TabIndex        =   23
      Top             =   5520
      Width           =   585
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "JAMAICA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   22
      Left            =   240
      TabIndex        =   22
      Top             =   5355
      Width           =   780
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "ITALIA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   21
      Left            =   240
      TabIndex        =   21
      Top             =   5205
      Width           =   540
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "IRAN"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   20
      Left            =   240
      TabIndex        =   20
      Top             =   5040
      Width           =   420
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "INGLATERRA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   19
      Left            =   240
      TabIndex        =   19
      Top             =   4875
      Width           =   1080
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "HOLANDA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   18
      Left            =   240
      TabIndex        =   18
      Top             =   4725
      Width           =   825
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "FRANCIA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   17
      Left            =   240
      TabIndex        =   17
      Top             =   4560
      Width           =   765
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "ESPAÑA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   16
      Left            =   240
      TabIndex        =   16
      Top             =   4395
      Width           =   690
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "ESTADOS UNIDOS"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   15
      Left            =   240
      TabIndex        =   15
      Top             =   4245
      Width           =   1455
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "ESCOCIA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   14
      Left            =   240
      TabIndex        =   14
      Top             =   4080
      Width           =   750
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "DINAMARCA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   13
      Left            =   240
      TabIndex        =   13
      Top             =   3915
      Width           =   1050
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "CROACIA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   12
      Left            =   240
      TabIndex        =   12
      Top             =   3765
      Width           =   780
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "COREA DEL SUR"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   11
      Left            =   240
      TabIndex        =   11
      Top             =   3600
      Width           =   1335
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "COLOMBIA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   10
      Left            =   240
      TabIndex        =   10
      Top             =   3435
      Width           =   900
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "CHILE"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   9
      Left            =   240
      TabIndex        =   9
      Top             =   3270
      Width           =   495
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "CAMERUN"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   8
      Left            =   240
      TabIndex        =   8
      Top             =   3105
      Width           =   855
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "BULGARIA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   7
      Left            =   240
      TabIndex        =   7
      Top             =   2940
      Width           =   855
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "BRASIL"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   6
      Left            =   240
      TabIndex        =   6
      Top             =   2775
      Width           =   615
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "BELGICA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   5
      Left            =   240
      TabIndex        =   5
      Top             =   2595
      Width           =   735
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "ARGENTINA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   3
      Left            =   240
      TabIndex        =   4
      Top             =   2260
      Width           =   990
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "AUSTRIA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   4
      Left            =   240
      TabIndex        =   3
      Top             =   2430
      Width           =   735
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "ARABIA SAUDITA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   2
      Left            =   240
      TabIndex        =   2
      Top             =   2085
      Width           =   1425
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "ALEMANIA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C0E0FF&
      Height          =   165
      Index           =   1
      Left            =   240
      TabIndex        =   1
      Top             =   1920
      Width           =   885
   End
   Begin VB.Label lblEquipos 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "YUGOSLAVIA"
      BeginProperty Font 
         Name            =   "Small Fonts"
         Size            =   6.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0080C0FF&
      Height          =   165
      Index           =   32
      Left            =   240
      TabIndex        =   0
      Top             =   6960
      Width           =   1050
   End
   Begin VB.Image btnSalir 
      Height          =   375
      Left            =   9000
      Top             =   6840
      Width           =   615
   End
End
Attribute VB_Name = "frmEstadisticas"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Option Explicit

Dim Resaltados(32) As Integer      'Lista de los resaltados
Dim NResaltados    As Integer      'Nro de equipos resaltados

Public Sub MostrarDG1()
   Dim i As Integer             'Contador
   Dim n As Integer             'Numero de equipos goleadores
   Dim MaxGoles As Integer      'El que mas goles hizo
   
   For i = 1 To NResaltados
      If Resaltados(i) Mod 2 = 0 Then
         lblEquipos(Resaltados(i)).ForeColor = &H80C0FF
      Else
         lblEquipos(Resaltados(i)).ForeColor = &HC0E0FF
      End If
   Next i
   
   MaxGoles = -1000
   
   For i = 1 To 32
      If lblDG(i) = MaxGoles Then
         n = n + 1
         Resaltados(n) = i
      End If
      
      If lblDG(i) > MaxGoles Then
         MaxGoles = Val(lblDG(i))
         n = 1
         Resaltados(1) = i
      End If
      
   Next i
   
   NResaltados = n
   If NResaltados = 32 Then NResaltados = 0
   
   For i = 1 To NResaltados
      lblEquipos(Resaltados(i)).ForeColor = QBColor(14)
   Next i
End Sub

Public Sub MostrarDG2()
   Dim i As Integer             'Contador
   Dim n As Integer             'Numero de equipos goleadores
   Dim MinGoles As Integer      'El que mas goles hizo
   
   For i = 1 To NResaltados
      If Resaltados(i) Mod 2 = 0 Then
         lblEquipos(Resaltados(i)).ForeColor = &H80C0FF
      Else
         lblEquipos(Resaltados(i)).ForeColor = &HC0E0FF
      End If
   Next i
   
   MinGoles = 1000                 'Maximo absurdo
   
   For i = 1 To 32
      If lblDG(i) = MinGoles Then
         n = n + 1
         Resaltados(n) = i
      End If
      
      If lblDG(i) < MinGoles Then
         MinGoles = Val(lblDG(i))
         n = 1
         Resaltados(1) = i
      End If
   Next i
   
   NResaltados = n
   If NResaltados = 32 Then NResaltados = 0

   For i = 1 To NResaltados
      lblEquipos(Resaltados(i)).ForeColor = QBColor(14)
   Next i
End Sub


Public Sub MostrarGC1()
   Dim i As Integer             'Contador
   Dim n As Integer             'Numero de equipos goleadores
   Dim MaxGoles As Integer      'El que mas goles hizo
   
   For i = 1 To NResaltados
      If Resaltados(i) Mod 2 = 0 Then
         lblEquipos(Resaltados(i)).ForeColor = &H80C0FF
      Else
         lblEquipos(Resaltados(i)).ForeColor = &HC0E0FF
      End If
   Next i
   
   MaxGoles = -1
   
   For i = 1 To 32
      If lblGC(i) = MaxGoles Then
         n = n + 1
         Resaltados(n) = i
      End If
      
      If lblGC(i) > MaxGoles Then
         MaxGoles = Val(lblGC(i))
         n = 1
         Resaltados(1) = i
      End If
      
   Next i
   
   NResaltados = n
   If NResaltados = 32 Then NResaltados = 0
   
   For i = 1 To NResaltados
      lblEquipos(Resaltados(i)).ForeColor = QBColor(14)
   Next i
End Sub
Public Sub MostrarGC2()
   Dim i As Integer             'Contador
   Dim n As Integer             'Numero de equipos goleadores
   Dim MinGoles As Integer      'El que mas goles hizo
   
   For i = 1 To NResaltados
      If Resaltados(i) Mod 2 = 0 Then
         lblEquipos(Resaltados(i)).ForeColor = &H80C0FF
      Else
         lblEquipos(Resaltados(i)).ForeColor = &HC0E0FF
      End If
   Next i
   
   MinGoles = 1000                 'Maximo absurdo
   
   For i = 1 To 32
      If lblGC(i) = MinGoles Then
         n = n + 1
         Resaltados(n) = i
      End If
      
      If lblGC(i) < MinGoles Then
         MinGoles = Val(lblGC(i))
         n = 1
         Resaltados(1) = i
      End If
   Next i
   
   NResaltados = n
   If NResaltados = 32 Then NResaltados = 0
   
   For i = 1 To NResaltados
      lblEquipos(Resaltados(i)).ForeColor = QBColor(14)
   Next i
End Sub


Public Sub MostrarGF1()
   Dim i As Integer             'Contador
   Dim n As Integer             'Numero de equipos goleadores
   Dim MaxGoles As Integer      'El que mas goles hizo
   
   For i = 1 To NResaltados
      If Resaltados(i) Mod 2 = 0 Then
         lblEquipos(Resaltados(i)).ForeColor = &H80C0FF
      Else
         lblEquipos(Resaltados(i)).ForeColor = &HC0E0FF
      End If
   Next i
   
   MaxGoles = -1
   
   For i = 1 To 32
      If lblGF(i) = MaxGoles Then
         n = n + 1
         Resaltados(n) = i
      End If
      
      If lblGF(i) > MaxGoles Then
         MaxGoles = Val(lblGF(i))
         n = 1
         Resaltados(1) = i
      End If
      
   Next i
   
   NResaltados = n
   If NResaltados = 32 Then NResaltados = 0
   
   For i = 1 To NResaltados
      lblEquipos(Resaltados(i)).ForeColor = QBColor(14)
   Next i
End Sub

Public Sub CargarEstadisticas()
   Dim i As Integer
   Dim Equipo(32) As String
   Dim Grupo(32) As Integer
   Dim dev As T_EstatEquipo
   
   Equipo(1) = "Alemania"
   Grupo(1) = F
   Equipo(2) = "A. Saudita"
   Grupo(2) = C
   Equipo(3) = "Argentina"
   Grupo(3) = H
   Equipo(4) = "Austria"
   Grupo(4) = B
   Equipo(5) = "Bélgica"
   Grupo(5) = E
   Equipo(6) = "Brasil"
   Grupo(6) = a
   Equipo(7) = "Bulgaria"
   Grupo(7) = D
   Equipo(8) = "Camerún"
   Grupo(8) = B
   Equipo(9) = "Chile"
   Grupo(9) = B
   Equipo(10) = "Colombia"
   Grupo(10) = G
   Equipo(11) = "Corea del Sur"
   Grupo(11) = E
   Equipo(12) = "Croacia"
   Grupo(12) = H
   Equipo(13) = "Dinamarca"
   Grupo(13) = C
   Equipo(14) = "Escocia"
   Grupo(14) = a
   Equipo(15) = "EEUU"
   Grupo(15) = F
   Equipo(16) = "España"
   Grupo(16) = D
   Equipo(17) = "Francia"
   Grupo(17) = C
   Equipo(18) = "Holanda"
   Grupo(18) = E
   Equipo(19) = "Inglaterra"
   Grupo(19) = G
   Equipo(20) = "Irán"
   Grupo(20) = F
   Equipo(21) = "Italia"
   Grupo(21) = B
   Equipo(22) = "Jamaica"
   Grupo(22) = H
   Equipo(23) = "Japón"
   Grupo(23) = H
   Equipo(24) = "Marruecos"
   Grupo(24) = a
   Equipo(25) = "México"
   Grupo(25) = E
   Equipo(26) = "Nigeria"
   Grupo(26) = D
   Equipo(27) = "Noruega"
   Grupo(27) = a
   Equipo(28) = "Paraguay"
   Grupo(28) = D
   Equipo(29) = "Rumania"
   Grupo(29) = G
   Equipo(30) = "Sudáfrica"
   Grupo(30) = C
   Equipo(31) = "Túnez"
   Grupo(31) = G
   Equipo(32) = "Yugoslavia"
   Grupo(32) = F
   
   
   For i = 1 To 32
      EstatEquipo Equipo(i), Grupo(i), dev
      
      lblPJ(i).Caption = dev.PJ
      lblG(i).Caption = dev.G
      lblP(i).Caption = dev.P
      lblE(i).Caption = dev.E
      lblGF(i).Caption = dev.GF
      lblGC(i).Caption = dev.GC
      lblDG(i).Caption = dev.DG
      lblPenSi(i).Caption = dev.PenSI
      lblPenNo(i).Caption = dev.PenNO
   Next i
End Sub

Public Sub DGs()

End Sub

Public Sub Es()

End Sub
Public Sub GCs()

End Sub

Public Sub GFs()

End Sub

Public Sub Gs()

End Sub

Public Sub MostrarGF2()
   Dim i As Integer             'Contador
   Dim n As Integer             'Numero de equipos goleadores
   Dim MinGoles As Integer      'El que mas goles hizo
   
   For i = 1 To NResaltados
      If Resaltados(i) Mod 2 = 0 Then
         lblEquipos(Resaltados(i)).ForeColor = &H80C0FF
      Else
         lblEquipos(Resaltados(i)).ForeColor = &HC0E0FF
      End If
   Next i
   
   MinGoles = 1000                 'Maximo absurdo
   
   For i = 1 To 32
      If lblGF(i) = MinGoles Then
         n = n + 1
         Resaltados(n) = i
      End If
      
      If lblGF(i) < MinGoles Then
         MinGoles = Val(lblGF(i))
         n = 1
         Resaltados(1) = i
      End If
   Next i
   
   NResaltados = n
   If NResaltados = 32 Then NResaltados = 0
   
   For i = 1 To NResaltados
      lblEquipos(Resaltados(i)).ForeColor = QBColor(14)
   Next i
End Sub

Public Sub PenNO()

End Sub

Public Sub PenSI()

End Sub

Private Sub EstatEquipo(Equipo As String, NroGrupo As Integer, ByRef dev As T_EstatEquipo)
   Dim i As Integer
   Dim z As T_EstatEquipo
   
   dev = z
   'Primero averiguo en los grupos
   
   For i = 1 To 6
      If Grupo(NroGrupo).Partido(i).Jugado Then
         'Era el equipo numero 1
         If RTrim$(Grupo(NroGrupo).Equipo(Grupo(NroGrupo).Partido(i).Equipo(1))) = Equipo Then
            dev.PJ = dev.PJ + 1
            dev.GF = dev.GF + Grupo(NroGrupo).Partido(i).Goles(1)
            dev.GC = dev.GC + Grupo(NroGrupo).Partido(i).Goles(2)
            
            If Grupo(NroGrupo).Partido(i).Goles(1) > Grupo(NroGrupo).Partido(i).Goles(2) Then dev.G = dev.G + 1
            If Grupo(NroGrupo).Partido(i).Goles(1) < Grupo(NroGrupo).Partido(i).Goles(2) Then dev.P = dev.P + 1
            If Grupo(NroGrupo).Partido(i).Goles(1) = Grupo(NroGrupo).Partido(i).Goles(2) Then dev.E = dev.E + 1
         End If
         
         If RTrim$(Grupo(NroGrupo).Equipo(Grupo(NroGrupo).Partido(i).Equipo(2))) = Equipo Then
            dev.PJ = dev.PJ + 1
            dev.GF = dev.GF + Grupo(NroGrupo).Partido(i).Goles(2)
            dev.GC = dev.GC + Grupo(NroGrupo).Partido(i).Goles(1)
         
            If Grupo(NroGrupo).Partido(i).Goles(2) > Grupo(NroGrupo).Partido(i).Goles(1) Then dev.G = dev.G + 1
            If Grupo(NroGrupo).Partido(i).Goles(2) < Grupo(NroGrupo).Partido(i).Goles(1) Then dev.P = dev.P + 1
            If Grupo(NroGrupo).Partido(i).Goles(2) = Grupo(NroGrupo).Partido(i).Goles(1) Then dev.E = dev.E + 1
         End If
      End If
   Next i
   
   '================
   'Octavos de final
   '================
   
   For i = 1 To 8
      If Octavos(i).Jugado Then
         If RTrim$(Octavos(i).Nombre(1)) = Equipo Then
            dev.PJ = dev.PJ + 1
            dev.GF = dev.GF + Octavos(i).Goles(1)
            dev.GC = dev.GC + Octavos(i).Goles(2)
            dev.PenSI = dev.PenSI + Octavos(i).Penales(1)
            dev.PenNO = dev.PenNO + Octavos(i).Penales(2)
            
            If Octavos(i).Goles(1) > Octavos(i).Goles(2) Then dev.G = dev.G + 1
            If Octavos(i).Goles(1) < Octavos(i).Goles(2) Then dev.P = dev.P + 1
            If Octavos(i).Goles(1) = Octavos(i).Goles(2) Then
               If Octavos(i).Penales(1) > Octavos(i).Penales(2) Then
                  dev.G = dev.G + 1
               Else
                  dev.P = dev.P + 1
               End If
            End If
         End If
         
         If RTrim$(Octavos(i).Nombre(2)) = Equipo Then
            dev.PJ = dev.PJ + 1
            dev.GF = dev.GF + Octavos(i).Goles(2)
            dev.GC = dev.GC + Octavos(i).Goles(1)
            dev.PenSI = dev.PenSI + Octavos(i).Penales(2)
            dev.PenNO = dev.PenNO + Octavos(i).Penales(1)
            
            If Octavos(i).Goles(2) > Octavos(i).Goles(1) Then dev.G = dev.G + 1
            If Octavos(i).Goles(2) < Octavos(i).Goles(1) Then dev.P = dev.P + 1
            If Octavos(i).Goles(2) = Octavos(i).Goles(1) Then
               If Octavos(i).Penales(2) > Octavos(i).Penales(1) Then
                  dev.G = dev.G + 1
               Else
                  dev.P = dev.P + 1
               End If
            End If
         End If
      End If
   Next i
   
   '================
   'Cuartos de final
   '================
   
   For i = 1 To 4
      If Cuartos(i).Jugado Then
         If RTrim$(Cuartos(i).Nombre(1)) = Equipo Then
            dev.PJ = dev.PJ + 1
            dev.GF = dev.GF + Cuartos(i).Goles(1)
            dev.GC = dev.GC + Cuartos(i).Goles(2)
            dev.PenSI = dev.PenSI + Cuartos(i).Penales(1)
            dev.PenNO = dev.PenNO + Cuartos(i).Penales(2)
            
            If Cuartos(i).Goles(1) > Cuartos(i).Goles(2) Then dev.G = dev.G + 1
            If Cuartos(i).Goles(1) < Cuartos(i).Goles(2) Then dev.P = dev.P + 1
            If Cuartos(i).Goles(1) = Cuartos(i).Goles(2) Then
               If Cuartos(i).Penales(1) > Cuartos(i).Penales(2) Then
                  dev.G = dev.G + 1
               Else
                  dev.P = dev.P + 1
               End If
            End If
         End If
         
         If RTrim$(Cuartos(i).Nombre(2)) = Equipo Then
            dev.PJ = dev.PJ + 1
            dev.GF = dev.GF + Cuartos(i).Goles(2)
            dev.GC = dev.GC + Cuartos(i).Goles(1)
            dev.PenSI = dev.PenSI + Cuartos(i).Penales(2)
            dev.PenNO = dev.PenNO + Cuartos(i).Penales(1)
            
            If Cuartos(i).Goles(2) > Cuartos(i).Goles(1) Then dev.G = dev.G + 1
            If Cuartos(i).Goles(2) < Cuartos(i).Goles(1) Then dev.P = dev.P + 1
            If Cuartos(i).Goles(2) = Cuartos(i).Goles(1) Then
               If Cuartos(i).Penales(2) > Cuartos(i).Penales(1) Then
                  dev.G = dev.G + 1
               Else
                  dev.P = dev.P + 1
               End If
            End If
         End If
      End If
   Next i
   
   
   '===========
   'Semifinales
   '===========
   
   For i = 1 To 2
      If Semi(i).Jugado Then
         If RTrim$(Semi(i).Nombre(1)) = Equipo Then
            dev.PJ = dev.PJ + 1
            dev.GF = dev.GF + Semi(i).Goles(1)
            dev.GC = dev.GC + Semi(i).Goles(2)
            dev.PenSI = dev.PenSI + Semi(i).Penales(1)
            dev.PenNO = dev.PenNO + Semi(i).Penales(2)
            
            If Semi(i).Goles(1) > Semi(i).Goles(2) Then dev.G = dev.G + 1
            If Semi(i).Goles(1) < Semi(i).Goles(2) Then dev.P = dev.P + 1
            If Semi(i).Goles(1) = Semi(i).Goles(2) Then
               If Semi(i).Penales(1) > Semi(i).Penales(2) Then
                  dev.G = dev.G + 1
               Else
                  dev.P = dev.P + 1
               End If
            End If
         End If
         
         If RTrim$(Semi(i).Nombre(2)) = Equipo Then
            dev.PJ = dev.PJ + 1
            dev.GF = dev.GF + Semi(i).Goles(2)
            dev.GC = dev.GC + Semi(i).Goles(1)
            dev.PenSI = dev.PenSI + Semi(i).Penales(2)
            dev.PenNO = dev.PenNO + Semi(i).Penales(1)
            
            If Semi(i).Goles(2) > Semi(i).Goles(1) Then dev.G = dev.G + 1
            If Semi(i).Goles(2) < Semi(i).Goles(1) Then dev.P = dev.P + 1
            If Semi(i).Goles(2) = Semi(i).Goles(1) Then
               If Semi(i).Penales(2) > Semi(i).Penales(1) Then
                  dev.G = dev.G + 1
               Else
                  dev.P = dev.P + 1
               End If
            End If
         End If
      End If
   Next i
   
   '=============
   'Tercer puesto
   '=============
   
   If Tercero.Jugado Then
      If RTrim$(Tercero.Nombre(1)) = Equipo Then
         dev.PJ = dev.PJ + 1
         dev.GF = dev.GF + Tercero.Goles(1)
         dev.GC = dev.GC + Tercero.Goles(2)
         dev.PenSI = dev.PenSI + Tercero.Penales(1)
         dev.PenNO = dev.PenNO + Tercero.Penales(2)
            
         If Tercero.Goles(1) > Tercero.Goles(2) Then dev.G = dev.G + 1
         If Tercero.Goles(1) < Tercero.Goles(2) Then dev.P = dev.P + 1
         If Tercero.Goles(1) = Tercero.Goles(2) Then
            If Tercero.Penales(1) > Tercero.Penales(2) Then
               dev.G = dev.G + 1
            Else
               dev.P = dev.P + 1
            End If
         End If
      End If
         
      If RTrim$(Tercero.Nombre(2)) = Equipo Then
         dev.PJ = dev.PJ + 1
         dev.GF = dev.GF + Tercero.Goles(2)
         dev.GC = dev.GC + Tercero.Goles(1)
         dev.PenSI = dev.PenSI + Tercero.Penales(2)
         dev.PenNO = dev.PenNO + Tercero.Penales(1)
            
         If Tercero.Goles(2) > Tercero.Goles(1) Then dev.G = dev.G + 1
         If Tercero.Goles(2) < Tercero.Goles(1) Then dev.P = dev.P + 1
         If Tercero.Goles(2) = Tercero.Goles(1) Then
            If Tercero.Penales(2) > Tercero.Penales(1) Then
               dev.G = dev.G + 1
            Else
               dev.P = dev.P + 1
            End If
         End If
      End If
   End If
   
   '=============
   'FINAL
   '=============
   
   If Final.Jugado Then
      If RTrim$(Final.Nombre(1)) = Equipo Then
         dev.PJ = dev.PJ + 1
         dev.GF = dev.GF + Final.Goles(1)
         dev.GC = dev.GC + Final.Goles(2)
         dev.PenSI = dev.PenSI + Final.Penales(1)
         dev.PenNO = dev.PenNO + Final.Penales(2)
            
         If Final.Goles(1) > Final.Goles(2) Then dev.G = dev.G + 1
         If Final.Goles(1) < Final.Goles(2) Then dev.P = dev.P + 1
         If Final.Goles(1) = Final.Goles(2) Then
            If Final.Penales(1) > Final.Penales(2) Then
               dev.G = dev.G + 1
            Else
               dev.P = dev.P + 1
            End If
         End If
      End If
         
      If RTrim$(Final.Nombre(2)) = Equipo Then
         dev.PJ = dev.PJ + 1
         dev.GF = dev.GF + Final.Goles(2)
         dev.GC = dev.GC + Final.Goles(1)
         dev.PenSI = dev.PenSI + Final.Penales(2)
         dev.PenNO = dev.PenNO + Final.Penales(1)
            
         If Final.Goles(2) > Final.Goles(1) Then dev.G = dev.G + 1
         If Final.Goles(2) < Final.Goles(1) Then dev.P = dev.P + 1
         If Final.Goles(2) = Final.Goles(1) Then
            If Final.Penales(2) > Final.Penales(1) Then
               dev.G = dev.G + 1
            Else
               dev.P = dev.P + 1
            End If
         End If
      End If
   End If
   
   dev.DG = dev.GF - dev.GC
End Sub
Public Sub Ps()

End Sub
Private Sub btnDG1Masc_Click()
   btnGF1.Visible = False
   btnGF2.Visible = False
   btnGC1.Visible = False
   btnGC2.Visible = False
   btnDG2.Visible = False
   
   btnDG1.Visible = True
   
   DoEvents
   
   MostrarDG1
End Sub

Private Sub btnDG2Masc_Click()
   btnGF1.Visible = False
   btnGF2.Visible = False
   btnGC1.Visible = False
   btnGC2.Visible = False
   btnDG1.Visible = False
   
   btnDG2.Visible = True
   
   DoEvents
   
   MostrarDG2
End Sub

Private Sub btnGC1Masc_Click()
   btnGF1.Visible = False
   btnGF2.Visible = False
   btnGC2.Visible = False
   btnDG1.Visible = False
   btnDG2.Visible = False
   
   btnGC1.Visible = True
   
   DoEvents
   
   MostrarGC1
End Sub


Private Sub btnGC2Masc_Click()
   btnGF1.Visible = False
   btnGF2.Visible = False
   btnGC1.Visible = False
   btnDG1.Visible = False
   btnDG2.Visible = False
   
   btnGC2.Visible = True
      
   DoEvents
   
   MostrarGC2
End Sub

Private Sub btnGF1Masc_Click()
   btnGF2.Visible = False
   btnGC1.Visible = False
   btnGC2.Visible = False
   btnDG1.Visible = False
   btnDG2.Visible = False
   
   btnGF1.Visible = True
   
   DoEvents
   
   MostrarGF1
End Sub

Private Sub btnGF2Masc_Click()
   btnGF1.Visible = False
   btnGC1.Visible = False
   btnGC2.Visible = False
   btnDG1.Visible = False
   btnDG2.Visible = False
   
   btnGF2.Visible = True
   
   DoEvents
   
   MostrarGF2
End Sub


Private Sub btnSalir_Click()
   frmEstadisticas.Hide
End Sub

Private Sub Form_Activate()
   btnGF2.Visible = False
   btnGC1.Visible = False
   btnGC2.Visible = False
   btnDG1.Visible = False
   btnDG2.Visible = False
   
   btnGF1.Visible = True
   
   MostrarGF1
End Sub

