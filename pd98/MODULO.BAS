Attribute VB_Name = "Module1"
Option Explicit

Public Type T_RegClave
   ID As Long
   Clave As Long
End Type


Public Type T_DatosChance    'Para el archivo chance.dat
   G As Integer
   p As Integer
   n As Integer
   Tag As String * 9
   Gs(0 To 36) As Integer
End Type

Global DatosChance(1 To 1323) As T_DatosChance

Global Registrada As Boolean

Sub CargarLibroChance()
   Dim n
   Dim ItemX As ListItem
   
   For n = 1 To 1323
      Set ItemX = frmRuleta.lstChance.ListItems.Add(, , Str$(n))
      ItemX.SubItems(1) = Str$(DatosChance(n).G)
      ItemX.SubItems(2) = Str$(DatosChance(n).p)
      ItemX.SubItems(3) = Str$(DatosChance(n).n)
      ItemX.SubItems(4) = Str$(DatosChance(n).G + DatosChance(n).n)
      If n <> 1 Then ItemX.SubItems(5) = Format(DatosChance(n).G * 100 / 37, "##.00") + "%"
      ItemX.Tag = DatosChance(n).Tag
   Next n
End Sub
Function chkRegistrada()
   On Error GoTo HuboError
   
   Dim Dato As T_RegClave
      
   chkRegistrada = False
   
   Open "pd.dat" For Input As #1
   Close #1
   
   Open "pd.dat" For Random As #1 Len = Len(Dato)
      Get #1, 1, Dato
   Close #1
   
   
   If Int(Dato.ID * 2 / 3 + 1500) = Dato.Clave Then chkRegistrada = True

HuboError:
   On Error GoTo 0
   Exit Function
End Function

Sub Main()
   Registrada = chkRegistrada()
   
   frmInicio.Show 1
  
   frmPrincipal.Show
   
   If Not Registrada Then
      frmRegistrar.Show
   Else
      frmPrincipal.Caption = " Plata Dulce 98'"
   End If
End Sub

