@ECHO Off
IF Exist *.bak Del *.bak
IF EXIST *.TPU Del *.Tpu
IF Exist *.EXE del *.exe
IF Exist *.$$$ del *.$$$
IF Exist *.tmp del *.tmp
copy . c:\mnb\backups\easyfile\register
CLS