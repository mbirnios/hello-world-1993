VERSION 5.00
Begin VB.Form frmEstadios 
   BorderStyle     =   0  'None
   Caption         =   "Estadios"
   ClientHeight    =   7200
   ClientLeft      =   0
   ClientTop       =   0
   ClientWidth     =   9600
   LinkTopic       =   "Form1"
   Picture         =   "frmEstadios.frx":0000
   ScaleHeight     =   7200
   ScaleWidth      =   9600
   ShowInTaskbar   =   0   'False
   StartUpPosition =   2  'CenterScreen
   Begin VB.Label lblClub 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "Racing de Lens"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   12
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0000FFFF&
      Height          =   300
      Left            =   7320
      TabIndex        =   3
      Top             =   5805
      Width           =   1890
   End
   Begin VB.Label lblRemodelacion 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "$ 17.000.000"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   12
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0000FFFF&
      Height          =   300
      Left            =   7320
      TabIndex        =   2
      Top             =   5400
      Width           =   1590
   End
   Begin VB.Label lblCapacidad 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "36.500"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   12
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0000FFFF&
      Height          =   300
      Left            =   7320
      TabIndex        =   1
      Top             =   4980
      Width           =   840
   End
   Begin VB.Label lblNombre 
      AutoSize        =   -1  'True
      BackStyle       =   0  'Transparent
      Caption         =   "Félix Bollaret"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   12
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0000FFFF&
      Height          =   300
      Left            =   7320
      TabIndex        =   0
      Top             =   4605
      Width           =   1575
   End
   Begin VB.Image imgEstToul 
      Height          =   1635
      Left            =   5880
      Picture         =   "frmEstadios.frx":1F763
      Top             =   2400
      Visible         =   0   'False
      Width           =   2490
   End
   Begin VB.Image imgEstStEtienne 
      Height          =   1545
      Left            =   5880
      Picture         =   "frmEstadios.frx":236F9
      Top             =   2400
      Visible         =   0   'False
      Width           =   2460
   End
   Begin VB.Image imgEstStDenis 
      Height          =   1710
      Left            =   5880
      Picture         =   "frmEstadios.frx":2734B
      Top             =   2400
      Visible         =   0   'False
      Width           =   2625
   End
   Begin VB.Image imgEstParis 
      Height          =   1845
      Left            =   5880
      Picture         =   "frmEstadios.frx":2AA66
      Top             =   2400
      Visible         =   0   'False
      Width           =   2610
   End
   Begin VB.Image imgEstMont 
      Height          =   1545
      Left            =   5880
      Picture         =   "frmEstadios.frx":30854
      Top             =   2400
      Visible         =   0   'False
      Width           =   2475
   End
   Begin VB.Image imgEstNantes 
      Height          =   1545
      Left            =   5880
      Picture         =   "frmEstadios.frx":3436F
      Top             =   2400
      Visible         =   0   'False
      Width           =   2430
   End
   Begin VB.Image imgEstMarselle 
      Height          =   1530
      Left            =   5880
      Picture         =   "frmEstadios.frx":37BA2
      Top             =   2400
      Visible         =   0   'False
      Width           =   2490
   End
   Begin VB.Image imgEstLyon 
      Height          =   1395
      Left            =   5880
      Picture         =   "frmEstadios.frx":3BEAB
      Top             =   2400
      Visible         =   0   'False
      Width           =   2445
   End
   Begin VB.Image imgEstLens 
      Height          =   1545
      Left            =   5880
      Picture         =   "frmEstadios.frx":3F28E
      Top             =   2400
      Width           =   2460
   End
   Begin VB.Image imgEstBrod 
      Height          =   1545
      Left            =   5880
      Picture         =   "frmEstadios.frx":433E8
      Top             =   2400
      Visible         =   0   'False
      Width           =   2430
   End
   Begin VB.Image btnSalir 
      Height          =   375
      Left            =   9000
      Top             =   6840
      Width           =   615
   End
   Begin VB.Image btnLensMasc 
      Height          =   495
      Left            =   2235
      Top             =   2400
      Width           =   495
   End
   Begin VB.Image btnStDenisMasc 
      Height          =   255
      Left            =   2595
      Top             =   3030
      Width           =   1095
   End
   Begin VB.Image btnNantesMasc 
      Height          =   255
      Left            =   1350
      Top             =   4125
      Width           =   975
   End
   Begin VB.Image btnBrodMasc 
      Height          =   255
      Left            =   1530
      Top             =   4830
      Width           =   1215
   End
   Begin VB.Image btnParisMasc 
      Height          =   255
      Left            =   2370
      Top             =   3300
      Width           =   735
   End
   Begin VB.Image btnMontMasc 
      Height          =   495
      Left            =   2430
      Top             =   5550
      Width           =   975
   End
   Begin VB.Image btnStEtienneMasc 
      Height          =   375
      Left            =   2940
      Top             =   5100
      Width           =   1095
   End
   Begin VB.Image btnMarselleMasc 
      Height          =   495
      Left            =   3405
      Top             =   5685
      Width           =   855
   End
   Begin VB.Image btnToulMasc 
      Height          =   495
      Left            =   1530
      Top             =   5790
      Width           =   855
   End
   Begin VB.Image btnLyonMasc 
      Height          =   255
      Left            =   3045
      Top             =   4620
      Width           =   855
   End
   Begin VB.Image btnToul 
      Height          =   255
      Left            =   2010
      Picture         =   "frmEstadios.frx":47BC7
      Top             =   5790
      Visible         =   0   'False
      Width           =   255
   End
   Begin VB.Image btnMarselle 
      Height          =   255
      Left            =   3650
      Picture         =   "frmEstadios.frx":47E6F
      Top             =   5920
      Visible         =   0   'False
      Width           =   255
   End
   Begin VB.Image btnMont 
      Height          =   255
      Left            =   2790
      Picture         =   "frmEstadios.frx":4812A
      Top             =   5790
      Visible         =   0   'False
      Width           =   255
   End
   Begin VB.Image btnSTEtienne 
      Height          =   255
      Left            =   2940
      Picture         =   "frmEstadios.frx":483D4
      Top             =   5100
      Visible         =   0   'False
      Width           =   255
   End
   Begin VB.Image btnBrod 
      Height          =   255
      Left            =   1530
      Picture         =   "frmEstadios.frx":48689
      Top             =   4830
      Visible         =   0   'False
      Width           =   255
   End
   Begin VB.Image btnLyon 
      Height          =   255
      Left            =   3050
      Picture         =   "frmEstadios.frx":4893A
      Top             =   4620
      Visible         =   0   'False
      Width           =   255
   End
   Begin VB.Image btnParis 
      Height          =   255
      Left            =   2370
      Picture         =   "frmEstadios.frx":48BF4
      Top             =   3300
      Visible         =   0   'False
      Width           =   255
   End
   Begin VB.Image btnStDenis 
      Height          =   255
      Left            =   2600
      Picture         =   "frmEstadios.frx":48E9D
      Top             =   3030
      Visible         =   0   'False
      Width           =   255
   End
   Begin VB.Image btnNantes 
      Height          =   255
      Left            =   1350
      Picture         =   "frmEstadios.frx":49163
      Top             =   4120
      Visible         =   0   'False
      Width           =   255
   End
   Begin VB.Image btnLens 
      Height          =   255
      Left            =   2360
      Picture         =   "frmEstadios.frx":4958C
      Top             =   2400
      Width           =   255
   End
End
Attribute VB_Name = "frmEstadios"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Option Explicit

Private Sub btnBrodMasc_Click()
   btnToul.Visible = False
   btnMarselle.Visible = False
   btnParis.Visible = False
   btnLens.Visible = False
   btnLyon.Visible = False
   btnSTEtienne.Visible = False
   btnStDenis.Visible = False
   btnNantes.Visible = False
   btnMont.Visible = False
   
   btnBrod.Visible = True

   imgEstToul.Visible = False
   imgEstMarselle.Visible = False
   imgEstParis.Visible = False
   imgEstLens.Visible = False
   imgEstLyon.Visible = False
   imgEstStEtienne.Visible = False
   imgEstStDenis.Visible = False
   imgEstNantes.Visible = False
   imgEstMont.Visible = False
   
   imgEstBrod.Visible = True
   
   lblNombre = "Parc Lescure"
   lblCapacidad = "36.500"
   lblRemodelacion = "$ 9.000.000"
   lblClub = "Brodeaux"
End Sub


Private Sub btnLensMasc_Click()
   btnToul.Visible = False
   btnMarselle.Visible = False
   btnParis.Visible = False
   btnLyon.Visible = False
   btnSTEtienne.Visible = False
   btnStDenis.Visible = False
   btnNantes.Visible = False
   btnMont.Visible = False
   btnBrod.Visible = False
   
   btnLens.Visible = True
   
   imgEstToul.Visible = False
   imgEstMarselle.Visible = False
   imgEstParis.Visible = False
   imgEstLyon.Visible = False
   imgEstStEtienne.Visible = False
   imgEstStDenis.Visible = False
   imgEstNantes.Visible = False
   imgEstMont.Visible = False
   imgEstBrod.Visible = False
   
   imgEstLens.Visible = True
   
   lblNombre = "Félix Bollaret"
   lblCapacidad = "36.500"
   lblRemodelacion = "$ 17.000.000"
   lblClub = "Racing de Lens"
End Sub


Private Sub btnLyonMasc_Click()
   btnToul.Visible = False
   btnMarselle.Visible = False
   btnParis.Visible = False
   btnLens.Visible = False
   btnSTEtienne.Visible = False
   btnStDenis.Visible = False
   btnNantes.Visible = False
   btnMont.Visible = False
   btnBrod.Visible = False
   
   btnLyon.Visible = True
   
   imgEstToul.Visible = False
   imgEstMarselle.Visible = False
   imgEstParis.Visible = False
   imgEstLens.Visible = False
   imgEstStEtienne.Visible = False
   imgEstStDenis.Visible = False
   imgEstNantes.Visible = False
   imgEstMont.Visible = False
   imgEstBrod.Visible = False
   
   imgEstLyon.Visible = True

   lblNombre = "Gerland"
   lblCapacidad = "32.000"
   lblRemodelacion = "$ 15.000.000"
   lblClub = "Lyon"
End Sub


Private Sub btnMarselleMasc_Click()
   btnToul.Visible = False
   btnLens.Visible = False
   btnParis.Visible = False
   btnLyon.Visible = False
   btnSTEtienne.Visible = False
   btnStDenis.Visible = False
   btnNantes.Visible = False
   btnMont.Visible = False
   btnBrod.Visible = False
   
   btnMarselle.Visible = True
   
   imgEstToul.Visible = False
   imgEstLens.Visible = False
   imgEstParis.Visible = False
   imgEstLyon.Visible = False
   imgEstStEtienne.Visible = False
   imgEstStDenis.Visible = False
   imgEstNantes.Visible = False
   imgEstMont.Visible = False
   imgEstBrod.Visible = False
   
   imgEstMarselle.Visible = True
   
   lblNombre = "Del Velódromo"
   lblCapacidad = "60.000"
   lblRemodelacion = "$ 44.000.000"
   lblClub = "Olimpyque"
End Sub


Private Sub btnMontMasc_Click()
   btnToul.Visible = False
   btnMarselle.Visible = False
   btnParis.Visible = False
   btnLyon.Visible = False
   btnSTEtienne.Visible = False
   btnStDenis.Visible = False
   btnNantes.Visible = False
   btnLens.Visible = False
   btnBrod.Visible = False
   
   btnMont.Visible = True

   imgEstToul.Visible = False
   imgEstMarselle.Visible = False
   imgEstParis.Visible = False
   imgEstLyon.Visible = False
   imgEstStEtienne.Visible = False
   imgEstStDenis.Visible = False
   imgEstNantes.Visible = False
   imgEstLens.Visible = False
   imgEstBrod.Visible = False
   
   imgEstMont.Visible = True
   
   lblNombre = "La Mosson"
   lblCapacidad = "35.500"
   lblRemodelacion = "$ 19.000.000"
   lblClub = "Montpellier Hérault"
End Sub


Private Sub btnNantesMasc_Click()
   btnToul.Visible = False
   btnMarselle.Visible = False
   btnParis.Visible = False
   btnLyon.Visible = False
   btnSTEtienne.Visible = False
   btnStDenis.Visible = False
   btnLens.Visible = False
   btnMont.Visible = False
   btnBrod.Visible = False
   
   btnNantes.Visible = True

   imgEstToul.Visible = False
   imgEstMarselle.Visible = False
   imgEstParis.Visible = False
   imgEstLyon.Visible = False
   imgEstStEtienne.Visible = False
   imgEstStDenis.Visible = False
   imgEstLens.Visible = False
   imgEstMont.Visible = False
   imgEstBrod.Visible = False
   
   imgEstNantes.Visible = True
   
   lblNombre = "La Beaujoire"
   lblCapacidad = "40.000"
   lblRemodelacion = "$ 7.750.000"
   lblClub = "Nantes"
End Sub


Private Sub btnParisMasc_Click()
   btnToul.Visible = False
   btnMarselle.Visible = False
   btnLens.Visible = False
   btnLyon.Visible = False
   btnSTEtienne.Visible = False
   btnStDenis.Visible = False
   btnNantes.Visible = False
   btnMont.Visible = False
   btnBrod.Visible = False
   
   btnParis.Visible = True
   
   imgEstToul.Visible = False
   imgEstMarselle.Visible = False
   imgEstNantes.Visible = False
   imgEstLyon.Visible = False
   imgEstStEtienne.Visible = False
   imgEstStDenis.Visible = False
   imgEstLens.Visible = False
   imgEstMont.Visible = False
   imgEstBrod.Visible = False
   
   imgEstParis.Visible = True
   
   lblNombre = "Parc des Princes"
   lblCapacidad = "48.725"
   lblRemodelacion = "$ 7.750.000"
   lblClub = "Paris St. Germain"
End Sub

Private Sub btnSalir_Click()
   frmEstadios.Hide
End Sub

Private Sub btnStDenisMasc_Click()
   btnToul.Visible = False
   btnMarselle.Visible = False
   btnParis.Visible = False
   btnLyon.Visible = False
   btnSTEtienne.Visible = False
   btnLens.Visible = False
   btnNantes.Visible = False
   btnMont.Visible = False
   btnBrod.Visible = False
   
   btnStDenis.Visible = True

   imgEstToul.Visible = False
   imgEstMarselle.Visible = False
   imgEstParis.Visible = False
   imgEstLyon.Visible = False
   imgEstStEtienne.Visible = False
   imgEstLens.Visible = False
   imgEstNantes.Visible = False
   imgEstMont.Visible = False
   imgEstBrod.Visible = False
   
   imgEstStDenis.Visible = True
   
   lblNombre = "Stade de France"
   lblCapacidad = "80.000"
   lblRemodelacion = "$ 470.000.000"
   lblClub = "Estadio nuevo"
End Sub


Private Sub btnStEtienneMasc_Click()
   btnToul.Visible = False
   btnMarselle.Visible = False
   btnParis.Visible = False
   btnLyon.Visible = False
   btnLens.Visible = False
   btnStDenis.Visible = False
   btnNantes.Visible = False
   btnMont.Visible = False
   btnBrod.Visible = False
   
   btnSTEtienne.Visible = True

   imgEstToul.Visible = False
   imgEstMarselle.Visible = False
   imgEstParis.Visible = False
   imgEstLyon.Visible = False
   imgEstLens.Visible = False
   imgEstStDenis.Visible = False
   imgEstNantes.Visible = False
   imgEstMont.Visible = False
   imgEstBrod.Visible = False
   
   imgEstStEtienne.Visible = True
   
   lblNombre = "Geoffroy Guichard"
   lblCapacidad = "36.000"
   lblRemodelacion = "$ 11.500.000"
   lblClub = "Saint Etienne"
End Sub


Private Sub btnToulMasc_Click()
   btnLens.Visible = False
   btnMarselle.Visible = False
   btnParis.Visible = False
   btnLyon.Visible = False
   btnSTEtienne.Visible = False
   btnStDenis.Visible = False
   btnNantes.Visible = False
   btnMont.Visible = False
   btnBrod.Visible = False
   
   btnToul.Visible = True

   imgEstLens.Visible = False
   imgEstMarselle.Visible = False
   imgEstParis.Visible = False
   imgEstLyon.Visible = False
   imgEstStEtienne.Visible = False
   imgEstStDenis.Visible = False
   imgEstNantes.Visible = False
   imgEstMont.Visible = False
   imgEstBrod.Visible = False
   
   imgEstToul.Visible = True
   
   lblNombre = "Municipal"
   lblCapacidad = "37.000"
   lblRemodelacion = "$ 14.000.000"
   lblClub = "Tolouse F.C."
End Sub


