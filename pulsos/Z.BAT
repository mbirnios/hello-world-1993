@ECHO Off
IF Exist *.bak Del *.bak
IF EXIST *.TPU Del *.Tpu
IF Exist *.$$$ del *.$$$
IF Exist *.tmp del *.tmp
IF Exist *.exe del *.exe
copy . c:\mnb\backups\pulsos
CLS