@ECHO Off
IF Exist *.bak Del *.bak
IF EXIST *.TPU Del *.Tpu
IF Exist *.EXE del *.exe
IF Exist *.$$$ del *.$$$
copy . c:\mnb\backups\easyfile\ef_ver
CLS