Uses Dos, Crt;

Const
  C_PortAddr : Array[1..4] Of Word = ($03F8,$02F8,$03E8,$02E8);
  C_PortInt : Array[1..4] Of Byte = (4,3,4,3);

  C_IER = 1;                           { 8250 register offsets }
  C_IIR = 2;
  C_LCR = 3;
  C_MCR = 4;
  C_LSR = 5;
  C_MSR = 6;
  C_SCR = 7;



{****************************************************************************}
{*                                                                          *}
{*  Function DCDStat(ComPort:Byte) : Boolean                                *}
{*                                                                          *}
{*  ComPort:Byte  ->  Port # to use (1 - C_MaxCom)                          *}
{*                    Call ignored if out-of-range                          *}
{*                                                                          *}
{*  Returns the status of the Data Carrier Detect (DCD) line from the rem-  *}
{*  ote device, typically a modem.  When asserted (DCDStat returns TRUE),   *}
{*  the modem indicates that it has successfuly linked with another modem   *}
{*  device at another site.                                                 *}
{*                                                                          *}
{****************************************************************************}

Function DCDStat(ComPort:Byte) : Boolean;

Begin
  If (ComPort<1) Or (ComPort> 4) Then
    DCDStat := False
  Else
    DCDStat := (Port [C_PortAddr[ComPort] + C_MSR] And $80) > 0;
End;

Begin
   ClrScr;
	IF DCDStat (3) Then
      WriteLn ('Estado de la comunicacion: CONNECTED')
   else
      WriteLn ('Estado de la comunicacion: NO CARRIER');
End.