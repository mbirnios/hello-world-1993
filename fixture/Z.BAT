@ECHO Off
IF Exist *.bak Del *.bak
IF EXIST *.TPU Del *.Tpu
IF Exist *.$$$ del *.$$$
IF Exist *.tmp del *.tmp
copy . c:\mnb\backups\fixture\completa
CLS