VERSION 5.00
Begin VB.Form Form1 
   Caption         =   "Generador de archivo CHANCE.DAT"
   ClientHeight    =   3195
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   4680
   LinkTopic       =   "Form1"
   ScaleHeight     =   3195
   ScaleWidth      =   4680
   StartUpPosition =   3  'Windows Default
   Begin VB.CommandButton Command1 
      Caption         =   "Generar CHANCE.DAT"
      Height          =   855
      Left            =   1440
      Style           =   1  'Graphical
      TabIndex        =   0
      Top             =   1200
      Width           =   1575
   End
End
Attribute VB_Name = "Form1"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Option Explicit
DefInt A-Z

Private Type T_DatosChance    'Para el archivo chance.dat
   G As Integer
   P As Integer
   N As Integer
   Tag As String * 9
   Gs(0 To 36) As Integer
End Type

Private Type T_DocCol
   DC(1 To 3) As Boolean
End Type
   

Dim DatosChance(1 To 1323) As T_DatosChance
   

Private Sub CalcularApuesta(c As String, ByRef Dato As T_DatosChance)
   Dim Nro
   
   Dim Doc As T_DocCol
   Dim Col As T_DocCol
   Dim Menor As Boolean
   Dim Mayor As Boolean
   Dim Rojo As Boolean
   Dim Negro As Boolean
   Dim Impar As Boolean
   Dim Par As Boolean
   
   Doc.DC(1) = (Mid$(c, 1, 1) = "X")
   Doc.DC(2) = (Mid$(c, 2, 1) = "X")
   Doc.DC(3) = (Mid$(c, 3, 1) = "X")
   
   Col.DC(1) = (Mid$(c, 4, 1) = "X")
   Col.DC(2) = (Mid$(c, 5, 1) = "X")
   Col.DC(3) = (Mid$(c, 6, 1) = "X")
   
   Menor = (Mid$(c, 7, 1) = "<")
   Mayor = (Mid$(c, 7, 1) = ">")
   
   Rojo = (Mid$(c, 8, 1) = "R")
   Negro = (Mid$(c, 8, 1) = "N")
   
   Impar = (Mid$(c, 9, 1) = "I")
   Par = (Mid$(c, 9, 1) = "P")

   For Nro = 0 To 36
      Dato.Gs(Nro) = Ganancia(Nro, Doc, Col, Menor, Mayor, Rojo, Negro, Impar, Par)
      
      Select Case Dato.Gs(Nro)
         Case Is > 0: Dato.G = Dato.G + 1
         Case Is < 0: Dato.P = Dato.P + 1
         Case Is = 0: Dato.N = Dato.N + 1
      End Select
   Next Nro
   
   Dato.Tag = c
End Sub


Private Function Ganancia(Nro, Doc As T_DocCol, Col As T_DocCol, Men As Boolean, May As Boolean, Roj As Boolean, Neg As Boolean, Ipa As Boolean, Par As Boolean)
   Dim FA, G
   
   If Doc.DC(1) Then FA = FA + 1
   If Doc.DC(2) Then FA = FA + 1
   If Doc.DC(3) Then FA = FA + 1
   If Col.DC(1) Then FA = FA + 1
   If Col.DC(2) Then FA = FA + 1
   If Col.DC(3) Then FA = FA + 1
   If Men Then FA = FA + 1
   If May Then FA = FA + 1
   If Roj Then FA = FA + 1
   If Neg Then FA = FA + 1
   If Ipa Then FA = FA + 1
   If Par Then FA = FA + 1
   
   Select Case Nro
      Case 0
         G = 0
      Case 1
         If Doc.DC(1) Then G = G + 3
         If Col.DC(1) Then G = G + 3
         If Men Then G = G + 2
         If Roj Then G = G + 2
         If Ipa Then G = G + 2
      Case 2
         If Doc.DC(1) Then G = G + 3
         If Col.DC(2) Then G = G + 3
         If Men Then G = G + 2
         If Neg Then G = G + 2
         If Par Then G = G + 2
      Case 3
         If Doc.DC(1) Then G = G + 3
         If Col.DC(3) Then G = G + 3
         If Men Then G = G + 2
         If Roj Then G = G + 2
         If Ipa Then G = G + 2
      Case 4
         If Doc.DC(1) Then G = G + 3
         If Col.DC(1) Then G = G + 3
         If Men Then G = G + 2
         If Neg Then G = G + 2
         If Par Then G = G + 2
      Case 5
         If Doc.DC(1) Then G = G + 3
         If Col.DC(2) Then G = G + 3
         If Men Then G = G + 2
         If Roj Then G = G + 2
         If Ipa Then G = G + 2
      Case 6
         If Doc.DC(1) Then G = G + 3
         If Col.DC(3) Then G = G + 3
         If Men Then G = G + 2
         If Neg Then G = G + 2
         If Par Then G = G + 2
      Case 7
         If Doc.DC(1) Then G = G + 3
         If Col.DC(1) Then G = G + 3
         If Men Then G = G + 2
         If Roj Then G = G + 2
         If Ipa Then G = G + 2
      Case 8
         If Doc.DC(1) Then G = G + 3
         If Col.DC(2) Then G = G + 3
         If Men Then G = G + 2
         If Neg Then G = G + 2
         If Par Then G = G + 2
      Case 9
         If Doc.DC(1) Then G = G + 3
         If Col.DC(3) Then G = G + 3
         If Men Then G = G + 2
         If Roj Then G = G + 2
         If Ipa Then G = G + 2
      Case 10
         If Doc.DC(1) Then G = G + 3
         If Col.DC(1) Then G = G + 3
         If Men Then G = G + 2
         If Neg Then G = G + 2
         If Par Then G = G + 2
      Case 11
         If Doc.DC(1) Then G = G + 3
         If Col.DC(2) Then G = G + 3
         If Men Then G = G + 2
         If Neg Then G = G + 2
         If Ipa Then G = G + 2
      Case 12
         If Doc.DC(1) Then G = G + 3
         If Col.DC(3) Then G = G + 3
         If Men Then G = G + 2
         If Roj Then G = G + 2
         If Par Then G = G + 2
      Case 13
         If Doc.DC(2) Then G = G + 3
         If Col.DC(1) Then G = G + 3
         If Men Then G = G + 2
         If Neg Then G = G + 2
         If Ipa Then G = G + 2
      Case 14
         If Doc.DC(2) Then G = G + 3
         If Col.DC(2) Then G = G + 3
         If Men Then G = G + 2
         If Roj Then G = G + 2
         If Par Then G = G + 2
      Case 15
         If Doc.DC(2) Then G = G + 3
         If Col.DC(3) Then G = G + 3
         If Men Then G = G + 2
         If Neg Then G = G + 2
         If Ipa Then G = G + 2
      Case 16
         If Doc.DC(2) Then G = G + 3
         If Col.DC(1) Then G = G + 3
         If Men Then G = G + 2
         If Roj Then G = G + 2
         If Par Then G = G + 2
      Case 17
         If Doc.DC(2) Then G = G + 3
         If Col.DC(2) Then G = G + 3
         If Men Then G = G + 2
         If Neg Then G = G + 2
         If Ipa Then G = G + 2
      Case 18
         If Doc.DC(2) Then G = G + 3
         If Col.DC(3) Then G = G + 3
         If Men Then G = G + 2
         If Roj Then G = G + 2
         If Par Then G = G + 2
      Case 19
         If Doc.DC(2) Then G = G + 3
         If Col.DC(1) Then G = G + 3
         If May Then G = G + 2
         If Roj Then G = G + 2
         If Ipa Then G = G + 2
      Case 20
         If Doc.DC(2) Then G = G + 3
         If Col.DC(2) Then G = G + 3
         If May Then G = G + 2
         If Neg Then G = G + 2
         If Par Then G = G + 2
      Case 21
         If Doc.DC(2) Then G = G + 3
         If Col.DC(3) Then G = G + 3
         If May Then G = G + 2
         If Roj Then G = G + 2
         If Ipa Then G = G + 2
      Case 22
         If Doc.DC(2) Then G = G + 3
         If Col.DC(1) Then G = G + 3
         If May Then G = G + 2
         If Neg Then G = G + 2
         If Par Then G = G + 2
      Case 23
         If Doc.DC(2) Then G = G + 3
         If Col.DC(2) Then G = G + 3
         If May Then G = G + 2
         If Roj Then G = G + 2
         If Ipa Then G = G + 2
      Case 24
         If Doc.DC(2) Then G = G + 3
         If Col.DC(3) Then G = G + 3
         If May Then G = G + 2
         If Neg Then G = G + 2
         If Par Then G = G + 2
      Case 25
         If Doc.DC(3) Then G = G + 3
         If Col.DC(1) Then G = G + 3
         If May Then G = G + 2
         If Roj Then G = G + 2
         If Ipa Then G = G + 2
      Case 26
         If Doc.DC(3) Then G = G + 3
         If Col.DC(2) Then G = G + 3
         If May Then G = G + 2
         If Neg Then G = G + 2
         If Par Then G = G + 2
      Case 27
         If Doc.DC(3) Then G = G + 3
         If Col.DC(3) Then G = G + 3
         If May Then G = G + 2
         If Roj Then G = G + 2
         If Ipa Then G = G + 2
      Case 28
         If Doc.DC(3) Then G = G + 3
         If Col.DC(1) Then G = G + 3
         If May Then G = G + 2
         If Neg Then G = G + 2
         If Par Then G = G + 2
      Case 29
         If Doc.DC(3) Then G = G + 3
         If Col.DC(2) Then G = G + 3
         If May Then G = G + 2
         If Neg Then G = G + 2
         If Ipa Then G = G + 2
      Case 30
         If Doc.DC(3) Then G = G + 3
         If Col.DC(3) Then G = G + 3
         If May Then G = G + 2
         If Roj Then G = G + 2
         If Par Then G = G + 2
      Case 31
         If Doc.DC(3) Then G = G + 3
         If Col.DC(1) Then G = G + 3
         If May Then G = G + 2
         If Neg Then G = G + 2
         If Ipa Then G = G + 2
      Case 32
         If Doc.DC(3) Then G = G + 3
         If Col.DC(2) Then G = G + 3
         If May Then G = G + 2
         If Roj Then G = G + 2
         If Par Then G = G + 2
      Case 33
         If Doc.DC(3) Then G = G + 3
         If Col.DC(3) Then G = G + 3
         If May Then G = G + 2
         If Neg Then G = G + 2
         If Ipa Then G = G + 2
      Case 34
         If Doc.DC(3) Then G = G + 3
         If Col.DC(1) Then G = G + 3
         If May Then G = G + 2
         If Neg Then G = G + 2
         If Par Then G = G + 2
      Case 35
         If Doc.DC(3) Then G = G + 3
         If Col.DC(2) Then G = G + 3
         If May Then G = G + 2
         If Roj Then G = G + 2
         If Ipa Then G = G + 2
      Case 36
         If Doc.DC(3) Then G = G + 3
         If Col.DC(3) Then G = G + 3
         If May Then G = G + 2
         If Roj Then G = G + 2
         If Par Then G = G + 2
   End Select
   
   Ganancia = G - FA
End Function


Private Sub Command1_Click()
   Dim i, n1, n2, n3, n4, n5
   Dim c As String
   
   i = Len(DatosChance(1))
   i = 0
   
   Open "chance.dat" For Random As #1 Len = Len(DatosChance(1))
      For n1 = 1 To 7
         For n2 = 1 To 7
            For n3 = 1 To 3
               For n4 = 1 To 3
                  For n5 = 1 To 3
                     i = i + 1
                     c = ""
                     
                     Select Case n1
                        Case 1: c = c + "..."
                        Case 2: c = c + "X.."
                        Case 3: c = c + ".X."
                        Case 4: c = c + "..X"
                        Case 5: c = c + "XX."
                        Case 6: c = c + ".XX"
                        Case 7: c = c + "X.X"
                     End Select
                     
                     Select Case n2
                        Case 1: c = c + "..."
                        Case 2: c = c + "X.."
                        Case 3: c = c + ".X."
                        Case 4: c = c + "..X"
                        Case 5: c = c + "XX."
                        Case 6: c = c + ".XX"
                        Case 7: c = c + "X.X"
                     End Select
                     
                     Select Case n3
                        Case 1: c = c + "."
                        Case 2: c = c + "<"
                        Case 3: c = c + ">"
                     End Select
                     
                     Select Case n4
                        Case 1: c = c + "."
                        Case 2: c = c + "R"
                        Case 3: c = c + "N"
                     End Select
                     
                     Select Case n5
                        Case 1: c = c + "."
                        Case 2: c = c + "I"
                        Case 3: c = c + "P"
                     End Select
                     
                     DatosChance(i).P = 0
                     DatosChance(i).G = 0
                     DatosChance(i).N = 0
                     
                     CalcularApuesta c, DatosChance(i)
                     
                     Put #1, i, DatosChance(i)
                  Next n5
               Next n4
            Next n3
         Next n2
      Next n1
   Close #1
   
   Command1.Caption = "Listo!"
End Sub



