Uses Dos;

Const Cant = 25;

Type T_Diaria = Record
   Tarea : String [30];
   Fecha : String [15];
   Hora  : String [5];
End;

Var
   F : File of T_Diaria;
   R : T_Diaria;
   C : Integer;

Begin
   R.Tarea := 'pinga';
   R.Fecha := '     26/05/97';

   Assign (F, 'base1.dia');
   ReWrite (F);

   For C := 1 to Cant do
      Begin
         Str (C, R.Tarea);
         Str (C, R.Fecha);
         Str (C, R.Hora);
         Write (F, R);
      End;

   Close (F);
End.
