Uses Dos;

Const Cant = 100;

Type T_Registro = Record
   Nombre    : String [17];      {--------------------}
   Apellido  : String [17];      {--------------------}
   Empresa   : String [15];      {---------------}
   Direccion : String [30];      {------------------------------}
   CPostal   : String [4];       {----}
   Localidad : String [15];      {---------------}
   WWWEMail  : String [45];      {---------------------------------------...}
   Coment    : String [45];      {---------------------------------------...}

   Telefono1 : String [13];      {---/----/----}
	Telefono2 : String [13];      {---/----/----}
   Fax       : String [8];       {---/----}
   Celular   : String [8];       {---/----}
   RadioM    : String [8];       {---/----}
   ClaveRM   : String [7];       {-------}
   Cumple    : String [5];       {--/--/--}
End;

Var
   F : File of T_Registro;
   R : T_Registro;
   C : Integer;

Begin
   Assign (F, 'base1.ad');
   ReWrite (F);

   FillChar (R, Sizeof (R), 0);
   R.Nombre := 'Ramos Prop';
   Write (F, R);


   R.Nombre     := '1111111111111111111111111111111111111111111111111';
   R.Apellido   := '1111111111111111111111111111111111111111111111111';
   R.Empresa    := '1111111111111111111111111111111111111111111111111';
   R.Direccion  := '1111111111111111111111111111111111111111111111111';
   R.Telefono1  := '1111111111111111111111111111111111111111111111111';
   R.Telefono2  := '1111111111111111111111111111111111111111111111111';
   R.WWWEMail   := '1111111111111111111111111111111111111111111111111';
   R.CPostal    := '1111';
   Write (F, R);

   For C := 1 to Cant do
      Begin
         FillChar (R, SizeOf (R), 0);

         Str (C, R.Nombre);       R.Nombre := R.Nombre + 'NNNNNNNNN';
         Str (C, R.Apellido);   R.Apellido := R.Apellido + 'AAAAAAAA';
         Str (C, R.Direccion); R.Direccion := R.Direccion + 'DDDDDDD';
         Str (C, R.Telefono1); R.Telefono1 := R.Telefono1 + 'TTTTT1';
         Str (C, R.Telefono2); R.Telefono2 := R.Telefono2 + 'TTTTT2';
         Str (C, R.Empresa);     R.Empresa := R.Empresa + 'EEEEEEE';
         Str (C, R.WWWEmail);   R.WWWEmail := R.WWWEmail + 'WWWWWWWW';
         Str (C, R.CPostal);   R.CPostal := R.CPostal + 'CCCC';
         Write (F, R);
      End;

   Close (F);
End.