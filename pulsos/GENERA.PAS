Uses Dos, Crt;

Type T_Registro = Record
   Dia      : Byte;
   NroDia   : Byte;
   Mes      : Byte;
   Anio     : Word;
   Hora     : Byte;
   Minutos  : Byte;
   Segundos : Byte;
End;

Var
   Cont : Byte;
   Datos : Array [1..150] Of T_Registro;
   x:integer;
   a:file;

Begin
         Cont := 1;
         Datos [Cont].Dia := 5;
         Datos [Cont].Anio := 96;
         Datos [Cont].Mes := 11;
         Datos [Cont].NroDia := 14;
         Datos [Cont].Hora := 7;
         Datos [Cont].Minutos := 45;
         Datos [Cont].Segundos := 0;

         inc (Cont);
         Datos [Cont].Dia := 5;
         Datos [Cont].Anio := 96;
         Datos [Cont].Mes := 11;
         Datos [Cont].NroDia := 14;
         Datos [Cont].Hora := 9;
         Datos [Cont].Minutos := 47;
         Datos [Cont].Segundos := 0;

         inc (Cont);
         Datos [Cont].Dia := 4;
         Datos [Cont].Anio := 96;
         Datos [Cont].Mes := 11;
         Datos [Cont].NroDia := 21;
         Datos [Cont].Hora := 3;
         Datos [Cont].Minutos := 21;
         Datos [Cont].Segundos := 0;

         inc (Cont);
         Datos [Cont].Dia := 4;
         Datos [Cont].Anio := 96;
         Datos [Cont].Mes := 11;
         Datos [Cont].NroDia := 21;
         Datos [Cont].Hora := 3;
         Datos [Cont].Minutos := 59;
         Datos [Cont].Segundos := 0;

         inc (Cont);
         Datos [Cont].Dia := 3;
         Datos [Cont].Anio := 96;
         Datos [Cont].Mes := 12;
         Datos [Cont].NroDia := 14;
         Datos [Cont].Hora := 6;
         Datos [Cont].Minutos := 45;
         Datos [Cont].Segundos := 0;

         inc (Cont);
         Datos [Cont].Dia := 3;
         Datos [Cont].Anio := 96;
         Datos [Cont].Mes := 12;
         Datos [Cont].NroDia := 14;
         Datos [Cont].Hora := 8;
         Datos [Cont].Minutos := 45;
         Datos [Cont].Segundos := 0;

         inc (Cont);
         Datos [Cont].Dia := 2;
         Datos [Cont].Anio := 96;
         Datos [Cont].Mes := 12;
         Datos [Cont].NroDia := 21;
         Datos [Cont].Hora := 1;
         Datos [Cont].Minutos := 21;

         inc (Cont);
         Datos [Cont].Segundos := 0;
         Datos [Cont].Dia := 2;
         Datos [Cont].Anio := 96;
         Datos [Cont].Mes := 12;
         Datos [Cont].NroDia := 21;
         Datos [Cont].Hora := 2;
         Datos [Cont].Minutos := 26;
         Datos [Cont].Segundos := 0;

      Assign (A, 'datos.pul');
      ReWrite (A,1);
      BlockWrite (A, Datos, 8 *SizeOf (T_Registro), X);
      Close (A);
End.