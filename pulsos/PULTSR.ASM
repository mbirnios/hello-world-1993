;==============================================================================
; Programa: PulTSR
; Autor   : Mariano Nicolás Birnios
;==============================================================================

MODEL TINY              ; Modelo de memoria TINY, todo en el mismo segmento

.CODE

	ORG 100h

InicioResidente LABEL BYTE

InicioPrograma : Jmp Cargar

StackSize equ 512

ViejaInt08 label dword            ;
ViejaInt08Off dw 0                ;   08 - Rutina principal
ViejaInt08Seg dw 0                ;

ViejaInt13 label dword            ;
ViejaInt13Off dw 0                ;   13 - Prevencion, discos
ViejaInt13Seg dw 0                ;

ViejaInt1B label dword            ;
ViejaInt1BOff dw 0                ;   1B - Prevencion, Ctrl+C
ViejaInt1BSeg dw 0                ;

ViejaInt1C label dword            ;
ViejaInt1COff dw 0                ;   1C - Prevencion, con IRET
ViejaInt1CSeg dw 0                ;

ViejaInt23 label dword            ;
ViejaInt23Off dw 0                ;   23 - Prevencion, Ctrl+C
ViejaInt23Seg dw 0                ;

;ViejaInt21 label dword
;ViejaInt21Off dw 0
;ViejaInt21Seg dw 0

ViejaInt24 label dword            ;
ViejaInt24Off dw 0                ;   24 - Errores Criticos
ViejaInt24Seg dw 0                ;

ViejaInt28 label dword            ;
ViejaInt28Off dw 0                ;   28 - Deteccion de activacion
ViejaInt28Seg dw 0                ;

ViejaInt50 label dword            ;
ViejaInt50Off dw 0                ;   50 - Cargado en memoria?
ViejaInt50Seg dw 0                ;

MiPSP           dw ?    ; PSP de mi programa
SuPSP           dw ?    ; PSP del programa interrumpido
MiDTA           dD ?    ; DTA de mi programa
SuDTA           dD ?    ; DTA del programa interrumpido
MiSS            dw ?    ; SS de mi programa
MiSP            dw ?    ; SP de mi programa
SuSS            dw ?    ; SS del programa interrumpido
SuSP            dw ?    ; SP del programa interrumpido
ViejoCtrlBreak  db ?    ; Estado del viejo CTRL+Break chek
InDosOff        dw ?    ; Offset del InDos flag
InDosSeg        dw ?    ; Segmento del InDos flag
CritErrOff      dw ?    ; OffSet del CritErr flag
CritErrSeg      dw ?    ; Segmento del CritErr flag

TsrMode         db 0    ; Bits de varios significados
EnInt08  equ 1 SHL 0    ; Int que es llamada por el timer
EnInt13  equ 1 SHL 1    ; Ints de disco del BIOS
EnInt28  equ 1 SHL 2    ; En la interrupcion 28
En28Call equ 1 SHL 3    ; ----------------------
EnPopup  equ 1 SHL 4    ; En rutina de popup ?
InDosClr equ 1 SHL 5    ; InDos = 0 en PopUp

EstabaConectado db 0    ; Estaba conectado ??
Ruta db 128 dup (0)     ; Ruta del archivo
Port dw ?               ; Port del MODEM

;===========================================================================
; .NuevaInt08.: La nueva RSI de mi programa
;===========================================================================
NuevaInt08 PROC
	assume DS:nothing, ES:nothing, SS:nothing

	pushf                     ; Simular INT08
	cli
	call ViejaInt08           ; Llamar TSR cargados antes

	push ax
	push dx

	; ---------- Chequear para no RE-ENTRAR =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=

	sti                       ; Habilitar ints
	test TsrMode, EnInt08     ; Estabamos por aca ?
	jnz  Fin08                ; Entonces no re-entrar
	or   TsrMode, EnInt08     ; Activar un flag de que estamos aca


	; ---------- Ver se debe hacer PopUp =-=-=-=--=-=-=-=-=-=-=-=-=-=-=-=-=-=

;	mov dx, Port              ; Port del MODEM
;   add dx, 6                 ; Apunta a +6 del MSR
;	in AL, DX                 ; AL = Port
;	and AL, 80h               ; Verificar bit 7
;
;	cmp cs:[EstabaConectado], al
;	je Fin08
;	mov EstabaConectado, al

   mov dx, 60h
   in al, dx
   cmp al, 1                  ; Si no es ESC, sale
   jne Fin08                  ; Finaliza

	; ---------- Chequear si es seguro hacer PopUp -=-=-=-=-=-=-=-=-=-=-=-=-=

	CALL TestearSeguridad
	Jc Fin08                     ; si NO es seguro, abandonar

	or  TsrMode, EnPopup         ; Decir que vamos a PopUp
	and TsrMode,not EnInt08      ; Decir que salimos de Int08

	CALL PrepararPopUP           ; Prepara y hace PopUp

	or  TsrMode, EnInt08         ; Decir que volvimos a Int08

Fin08:                          ; Sale restaurando el Stack
	and TsrMode, not EnInt08     ; Decir que nos vamos de PopUp
	pop dx                       ; Estos registros se usaron antes
	pop ax
	iret
NuevaInt08 ENDP

;===========================================================================
; .NuevaInt50.: La nueva RSI de la int 50 para verificar si ya estaba en mem
;===========================================================================
NuevaInt50 PROC
	cli
	cmp ax, 0FFFFh
	je MiFuncion
	iret

MiFuncion:
	mov ax, 01234h
	iret
NuevaInt50 ENDp

;==============================================================================
; .NuevaInt21.: Filtrar llamadas peligrosas
;==============================================================================
;NuevaInt21 PROC      ;----------------------- far
;  pushf                      ; Guardar los flag que vienen
;  sti
;
;  test TsrMode, InPopup      ; Estamos en Popup ?
;  jz GoDos21                 ; NO, entonces no preocuparse
;  test TsrMode, InDosClr     ; Pila de consola sin haces nada
;  jnz GoDos21                ; YES, entonces fancy then
;
;GoDos21:
;   popf                     ; Recuperar los flags originales
;  cli                      ;
;  jmp ViejaInt21           ;
;NuevaInt21 ENDp

;===========================================================================
; .NuevaInt28.: RSI 28 para controlar el InDos flag y el CritErr flag
;===========================================================================
NuevaInt28 PROC far
	assume DS:nothing, ES:nothing, SS:nothing

	pushf
	cli                     ; Llamar TSR cargados antes que el nuestro
	call ViejaInt28         ;

	push ax
	push dx

	sti
	test TsrMode, EnInt08 OR EnInt28 OR En28Call OR EnPopup
	jnz Fin28                                                   ; Salir
	or TsrMode, EnInt28                                         ; Flag!

;	mov dx, Port              ; Port del MODEM
;   add dx, 6                 ; Apunta al +6 del MSR
;	in AL, DX                 ; AL = Port
;	and AL, 80h               ; Verificar bit 7

;	cmp cs:[EstabaConectado], al
;	je Fin28
;	mov EstabaConectado, al

   mov dx, 60h
   in al, dx
   cmp al, 1                  ; Si no es ESC, sale
   jne Fin28                  ; Finaliza

	; ---------- Chequear si es seguro hacer PopUp -=-=-=-=-=-=-=-=-=-=-=-=-=

	CALL TestearSeguridad
	Jc Fin28                     ; si NO es seguro, abandonar

	or  TsrMode, EnPopup         ; Decir que vamos a PopUp
	and TsrMode, not EnInt28     ; Decir que salimos de Int28

	CALL PrepararPopUP           ; Prepara y hace PopUp

	or  TsrMode, EnInt28         ; Decir que volvimos a Int28
	and TsrMode, not EnPopup     ; Decir que nos vamos de PopUp

Fin28:
	and TsrMode, not EnInt28      ; Flag Off!
	pop dx
	pop ax
	iret
NuevaInt28 ENDp

;==============================================================================
; .NuevaInt13.: Setear flag para decir que estamos en INT13H
;==============================================================================
NuevaInt13 PROC far
	assume DS:nothing, ES:nothing, SS:nothing
	pushf                    ;
	or TsrMode, EnInt13      ; Entramos en Int13
	popf                     ;

	pushf                    ; Simular una INT 13h
	cli                      ;
	call ViejaInt13          ;

	pushf                    ;
	and TsrMode, not EnInt13 ; Dejamos INT 13h
	popf

	ret   2                  ; Sacar los flags del Stack
NuevaInt13 ENDp

;==============================================================================
; .NuevaInt24.: Manejo seguro de errores
;==============================================================================
NuevaInt24 PROC far
	assume DS:nothing, ES:nothing, SS:nothing
	xor al,al               ; Ignorar error
	iret
NuevaInt24 ENDp

;==============================================================================
; .TestearSeguridad.: Testea todo lo necesario para ver si se puede activar
;==============================================================================
TestearSeguridad PROC
	push  ax       ; Salvar los registros que
	push  bx       ; voy a usar
	push  ds

	test  TsrMode, EnInt13 OR En28Call
	jnz   NoEsSeguro

; ------------ CHECK THE 8259A PIC ISR REGISTER FOR NON-EOIed HW INTs

	mov   al, 00001011b    ; tell 8259A we want the ISR
	out   20h,al           ; 8259A command reg
	nop
	nop
	nop                    ; now, ISR should be ready
	in al, 20h             ; AL=mask of active INTs
	or al, al              ; test all (IRQ0 *did* EOI)
	jnz NoEsSeguro         ; jump if active INTs

	; Asegurarme de que DOS no fue interrumpido

	mov ds, InDosSeg
	mov bx, InDosOff
	mov al, byte ptr ds:[bx]  ; AL = InDos Flag

	mov ds, CritErrSeg        ; DS:BX Critical Error
	mov bx, CritErrOff

	or al, byte ptr [bx]   ; Estan los dos a 0 ?
	jz SiEsSeguro          ; SI, DOS no hace nada
	test TsrMode, EnInt28  ; Ver si estaba en Int28
	jz NoEsSeguro          ; NO, no estaba ahi, esta haciendo algo
	cmp al,1               ; SI, una InDos solamente ?
	ja NoEsSeguro          ; NO, mas de una

SiEsSeguro:
	clc                    ; Carry Flag a 0, todo OK
	pop   ds               ; Recuperar registros usados
	pop   bx
	pop   ax
	ret

NoEsSeguro:
	stc                    ; Carry Flag a 1, no se puede
	pop   ds               ; Recuperar registros usados
	pop   bx
	pop   ax
	ret
TestearSeguridad ENDp

;===========================================================================
; .ProcIRET.: Un IRET seguro en algunas interrupciones
;===========================================================================
ProcIRET: IRET

;===========================================================================
; .PrepararPopUp.: Prepara al sistema para la rutina POPUP
;===========================================================================
PrepararPopUp PROC

	mov SuSS, SS       ; Salvar la direccion actual del Stack
	mov SuSP, SP

	cli                
	mov SS, MiSS       ; Asignar la nuestra
	mov SP, MiSP
	sti

	push  ax
	push  bx
	push  cx
	push  dx           ; Salvar TODOS los registros para poder
	push  bp           ; trabajar tranquilos
	push  si
	push  di
	push  ds
	push  es

	mov ax, cs
	mov ds, ax             ; DS = CS

   ; Cambiar el valor del INDOS flag para POPUP

		or TsrMode, InDosClr       ; Asumir que InDos = 0
		mov es, InDosSeg           ; ES:[SI] = InDos
		mov si, InDosOff
		cmp byte ptr es:[si],1     ; InDos seteado ? ( > 2 imposible)
		jb InDosSaved              ; NO - saltar si DOS limpio
		and TsrMode,not InDosClr   ; Limpiar flag para Popup InDos

InDosSaved:

	mov ax, 3302h              ; Apagar el chequeo del Ctrl+Break
	xor dl, dl                 ; DL = 0, para no chequear
	int 21h                    ; current level in DL
	mov ViejoCtrlBreak,dl      ; Salvar el estado anterior

; ------------ Salvar vectores del usuario

	mov ax, 0351Bh                           ; Int BIOS Ctrl+Break
	int 21h                                  ; ES:BX = Direccion
	mov WORD PTR cs : [ViejaInt1B], bx       ; Segmento vieja rutina
	mov WORD PTR cs : [ViejaInt1B + 2], es   ; OffSet vieja rutina

	mov ax, 03523h                           ; Int DOS  Ctrl+Break
	int 21h                                  ; ES:BX = Direccion
	mov WORD PTR cs : [ViejaInt23], bx       ; Segmento vieja rutina
	mov WORD PTR cs : [ViejaInt23 + 2], es   ; OffSet vieja rutina

	mov ax, 03524h                           ; Int DOS  Ctrl+Break
	int 21h                                  ; ES:BX = Direccion
	mov WORD PTR cs : [ViejaInt24], bx       ; Segmento vieja rutina
	mov WORD PTR cs : [ViejaInt24 + 2], es   ; OffSet vieja rutina

	mov dx, offset ProcIRET                  ; DS:DX = IRET
	mov ax, 0251Bh                           ; Setear 1B y 23h
	int 21h
	mov ax, 02523h
	int 21h

	mov dx, offset NuevaInt24         ; Ahora, el manejo de Errores Criticos
	mov ax, 2524h                     ; apunta a mi rutina segura
	int 21h                           ;

	mov ah, 2fh                              ; Obtener la DTA actual del DOS
	int 21h                                  ; y guardarla
	mov WORD PTR cs : [SuDTA], es            ; Segmento DTA
	mov WORD PTR cs : [SuDTA + 2], bx        ; OffSet DTA

	push ds            ; Guardar por un momento DS
	lds dx, MiDTA      ; DS:DX = Direccion de mi DTA
	mov ah, 1ah        ; Setear DTA via DOS
	int 21h            ;
	pop ds             ; Recuperar DS

	mov ax,5100h       ; Tomar el PSP del DOS
	int 21h            ;
	mov SuPSP, bx      ; Guardarlo

	mov bx, MiPSP      ; Meter nuestro PSP
	mov ax, 5000h      ;
	int 21h            ;

; ------------

	CALL Popup       ; por fin, llamar a PopUp

; ------------

	mov bx, SuPSP      ; Recuperar el PSP
	mov ax, 5000h      ;
	int 21h            ;

	push ds            ; Salvar DS por un momento
	lds dx, SuDTA      ; DS:DX DTA salvado
	mov ah, 1ah        ; Setearlo
	int 21h            ;
	pop ds             ; Recuperar DS

;---------------------- Restaurar vectores salvados

	push  ds              ; Salvar DS por un momento
	assume ds:nothing

	lds dx, ViejaInt1B    ; BIOS Ctrl+Break handler
	mov ax, 251Bh
	int 21h

	lds dx, ViejaInt23    ; DOS Ctrl-Break handler
	mov ax, 2523h
	int 21h

	lds dx, ViejaInt24    ; DOS Critical Error Handler
	mov ax, 2524h
	int 21h

	pop ds                ; Recuperar DS
;  assume ds : Cseg

	mov ax, 3301h            ; Recuperar Viejo chequeo de CTRL+C
	mov dl, ViejoCtrlBreak   ;
	int 21h                  ;

	or TsrMode, InDosClr

	pop es
	pop ds
	pop di                ; Recuperar TODOS los registros salvados
	pop si
	pop bp
	pop dx
	pop cx
	pop bx
	pop ax
	assume ds:nothing

	cli                ; Recuperar la direccion del Stack Salvada
	mov ss, SuSS       ;
	mov sp, SuSP       ;
	sti                ;

	ret               ; Volver
PrepararPopUp ENDp

Handle    dw ?    ; Handle del archivo
Dia       db 0    ; Dia (Lunes, martes, etc)
NroDia    db 0    ; Numero de dia
Mes       db 0    ; Mes
Ano       dw 0    ; Año
Hora      db 0    ; Hora
Minutos   db 0    ; Minutos
Segundos  db 0    ; Segundos

;===========================================================================
; .PopUp.: Hace mi rutina
;===========================================================================
PopUp PROC
	; Primero intentar abrir el archivo

	mov ah, 03Dh            ; Abrir archivo
	mov al, 1               ; Modo = Escritura
   mov dx, offset Ruta     ; OffSet del nombre del archivo
	int 21h

	jc CrearArchivo        ; Si no existe, ir a CrearArchivo
	mov Handle, ax         ; Cargar el datos en Handle

GrabarEnArchivo:
	mov ah, 02ah          ; Averiguar fecha
	int 21h
	mov Dia, AL           ; Cargar los datos en las variables
	mov NroDia, DL
	mov Mes, DH
	mov Ano, CX

	mov ah, 02ch          ; Averiguar hora
	int 21h
	mov Hora, CH          ; Cargar los datos en las variables
	mov Minutos, CL
	mov Segundos, DH

	mov ah, 042h          ; Situarse al final del archivo
	mov al, 2             ; Moverse desde el final
	mov bx, handle        ; Handle
	xor cx, cx
	xor dx, dx            ; Desplazarse 0 posiciones
	int 21h

	mov ah, 040h          ; Grabar datos en el archivo
	mov bx, Handle        ; Handle
	mov cx, 8             ; Cantidad de bytes de la fecha y hora
	mov dx, offset Dia    ; OffSet donde empezar
	int 21h

	mov ah, 03eh          ; Cerrar archivo
	mov bx, handle
	int 21h

	ret

CrearArchivo:
	mov ah, 03ch                ; Crear Archivo
	xor cx, cx                  ; Atributos Normal
	mov dx, offset Ruta         ; Ruta + \PULSOS.DAT
	int 21h

   jc ErrorDeArchivo           ; Si no puede crear, no hace nada

	mov Handle, ax              ; Grabo el Handle en su variable
	jmp GrabarEnArchivo         ; Vuelve a GrabarEnArchivo

ErrorDeArchivo:
   ret
PopUp ENDp

;===========================================================================
;===========================================================================
;===========================================================================
;===========================================================================
;===========================================================================

FinResidente LABEL BYTE

MsgErrorSint    db 'Error de Sintaxis!!', 13, 10, 'Ejecute "Pultsr" para ver ayuda', 13, 10, '$'
MsgRutaNoExiste db 'La ruta ingresada no existe!!', 13, 10, '$'
MsgYaEstaba     db 'Pulsos TSR ya esta residente', 13, 10, '$'
MsgCargoBien    db 'Pulsos TSR se cargo correctamente', 13, 10, '$'
MsgCargoMal     db 'Pulsos TSR NO HA SIDO CARGADO EN MEMORIA', 13, 10, '$'
MsgConectado    db 'Estado del modem: CONECTADO', 13, 10, '$'
MsgNoConectado  db 'Estado del modem: NO CONECTADO', 13, 10, '$'

MsgAyuda1      db 'Pulsos TSR  Utilidad para controlar las llamadas del MODEM', 13, 10, 13, 10
MsgAyuda2      db 'Forma de uso:    ', 13, 10, 13, 10
MsgAyuda3      db '       pultsr -p Direccion_Port_Modem -r Ruta_de_PULSOS', 13, 10, 13, 10
MsgAyuda4      db '       Direccion_Port_Modem: es la direccion del puerto en donde', 13, 10
MsgAyuda5      db '                             se encuentra instalado el MODEM.', 13, 10, 13, 10
MsgAyuda6      db '             Ruta_de_PULSOS: es la ruta donde se encuentra instalado el', 13, 10
MsgAyuda7      db '                             programa PULSOS.', 13, 10, 13, 10
MsgAyuda8      db '  Ejemplo:    pultsr -p 3e8 -r C:\PULSOS', 13, 10, 13, 10
MsgAyuda9      db ' Para más detalles vea el archivo Leame.txt ', 13, 10, 13, 10, '$'
NArchivo       db '\datos.pul', 0, 0, 0, 0

;===========================================================================
; .MuestraAyuda.: Muestra el mensaje de ayuda
;===========================================================================
MuestraAyuda PROC
	mov ah, 9
	mov dx, offset MsgAyuda1
	int 21h
	mov ax, 4c00h               ; Terminar
	int 21h
MuestraAyuda ENDp

;===========================================================================
; .ErrorDeSintaxis.: Muestra el msg de error de sintaxis
;===========================================================================
ErrorDeSintaxis PROC
	mov ah, 9
	mov dx, offset MsgErrorSint
	int 21h
	mov ax, 4c00h
	int 21h
ErrorDeSintaxis ENDp

;===========================================================================
; .Parametros.: Se fija y decide que hacer con los parametros
;===========================================================================
Parametros PROC
	mov cl, byte ptr es : [80h] ; Longitud de la linea de comandos
	cmp cl, 0                   ; Es cero ?
	je MuestraAyuda             ; No hay linea de comandos

	mov di, 81h                 ; Apunto a la cadena
	xor ch, ch                  ; CX = CL
	mov al, '-'                 ; -p (para el puerto)
	repne scasb
	jnz ErrorDeSintaxis         ; NO lo encontro: Error de sintaxis

	cmp byte ptr es : [di], 'p'
	jne ErrorDeSintaxis         ; NO lo encontro: Error de sintaxis

	inc di                       ; Apunta a la cadena despues de p
	CALL SacaCeros               ; Aumenta DI segun los ceros y espacios
	CALL CargarEnPort            ; Carga la linea refer. a el Port, en Port

   mov cl, byte ptr es : [80h] ; CL = Longitud
   mov di, 81h                 ; Apunto a la cadena
   xor ch, ch                  ; CX = CL
   mov al, '-'                 ; -r (para la ruta)

BuscandoRuta:
   repne scasb
   cmp cx, 0                   ; Se termino la cadena y todavia no
   je ErrorDeSintaxis          ; aparecio otro - para r ?

	cmp byte ptr es : [di], 'r' ; Chequear si es r, y si no es buscar el
   jne BuscandoRuta            ; siguiente guion

   inc di                      ; Apunta a la cadena despues de r
   CALL SacaCeros              ; Aumenta DI segun los ceros y espacios
   CALL CargarEnRuta           ; Carga la cadena correspondiente en ruta

   ret
Parametros ENDp

;===========================================================================
; .CargarEnRuta.: Pone en la var Ruta la cadena de ES:DI
;===========================================================================
CargarEnRuta PROC
   push ds

   mov ax, es                   ; Cargo en registros que puedo usar los
   mov bx, ds                   ; valores de segmento

   xchg ax, bx                  ; Cambia los valores de AX y BX

   mov es, ax                   ; Vuelvo a cargar los valores de segmento
   mov bx, ds                   ; que necesito

   mov si, di                   ; Ahora DS:SI, Ruta del PSP
   mov di, offset Ruta          ; Ahora ES:DI, variable ruta

   xor ah, ah                   ; AH = 0
   push si                      ; SI se va a alterar cuando cuente la long
                                ; y saque los ceros de la derecha

Repite13:                       ; Repetir incrementando AH, cuando
   inc ah                       ; no se encuentra el CR LF, que nos
   lodsb                        ; indica que ta termino la cadena
   cmp al, 13                   ; Comparo con ENTER
   je Sigue13                   ;
   cmp al, 32                   ; Comparo con ESPACIO
   je Sigue13                   ;
   jmp Repite13
Sigue13:

   dec ah                       ; AH = Longitud de la cadena
   pop si                       ; Restauro SI

   mov cl, ah                   ; Longitud maxima de la cadena
   xor ch, ch                   ; Ahora CX = Longitud de ruta
   rep movsb                    ; La copia en la variable Ruta

   pop ds                       ;
   CALL ChkRuta                 ; Verifica que la ruta exista

   mov si, offset NArchivo      ; Agrega la \ y el nombre del archivo
   mov cx, 11                   ;
   rep movsb                    ;
   ret
CargarEnRuta ENDp

;===========================================================================
; .CargarEnPort.: Pone en la var Port el valor de ES:DI (dword)
;===========================================================================
CargarEnPort PROC
	mov ax, 6521h         ; Convertir cadena a Mayusculas
	mov cx, 4             ; Longitud - 1
	mov dx, di            ; Puntero
	int 21h

Repite:
	dec cx
	cmp cx, 0                 ; Si ya paso los tres sigue...
	je YaPasoTodo
	cmp byte ptr es:[di], 57  ; Compara con el caracter ASCII 9
	jle Menor                 ; Si es menor o igual
	jmp Mayor                 ; Si es mayor

Menor:
	mov al, es:[di]
	sub al, 48
	mov es:[di], al
	inc di
	jmp Repite

Mayor:
	mov al, es:[di]
	sub al, 55
	mov es:[di], al
	inc di
	jmp Repite


YaPasoTodo:
	dec di                              ; Apunta al ultimo caracter
	mov al, byte ptr es:[di]
	dec di                              ; Apunta al ante ultimo caracter
	mov Bl, byte ptr es:[di]

	SHL Bl, 4
	or al, Bl                           ; AL, 2 nibbles correspondientes al
													; primer byte de la direccion
	dec di
	mov ah, byte ptr es:[di]            ; AX = Valor del Port

	mov Port, AX
   ret
CargarEnPort ENDp

;===========================================================================
; .SacaCeros.: Saca ceros o espacios a la izquierda de la cad. ES:DI
;===========================================================================
SacaCeros PROC
	dec di
BuscaCeros:
	inc di
	cmp byte ptr es : [di], 0
	je BuscaCeros
	cmp byte ptr es : [di], ' '
	je BuscaCeros
   ret
SacaCeros ENDp

;===========================================================================
; .ChkRuta.: Verifica que la ruta ingresada exista
;===========================================================================
ChkRuta PROC
	mov ax, 4300h               ; Obtener atributos
	mov dx, offset Ruta         ; Ruta + \PULSOS.DAT
	int 21h

   jc RutaNoExiste             ; Muestra mensaje y termina

   ret                         ; Vuelve...

RutaNoExiste:
	mov ah, 9
	mov dx, offset MsgRutaNoExiste
	int 21h
	mov ax, 4c00h               ; Terminar
	int 21h
ChkRuta ENDp

;===========================================================================
; .ChkInstalado.: Verifica si estaba instalado el TSR
;===========================================================================
ChkInstalado PROC
	mov ax, 0FFFFh             ; Verificar si estaba instalado
	int 50h                    ; Ejecuta la interrupcion que atrape
	cmp ax, 01234h             ; Compara con el valor que devuelve mi func.
   je MuestraStatus           ; Si estaba...
   ret
ChkInstalado ENDp

;===========================================================================
; .MuestraStatus.: Muestra el mensaje de 'Ya Instalado' con el status
;===========================================================================
MuestraStatus PROC
	mov ah, 9
	mov dx, offset MsgYaEstaba       ; Mensaje de que ya estaba cargado
	int 21h

   cmp cs:[EstabaConectado], 0      ; Compara con la variable
   je  MostrarNC                    ; Muestra NO CONECTADO
   jmp MostrarC                     ; Muestar CONECTADO

MostrarNC:
   mov dx, offset MsgNoConectado    ; Carga los offset correspondientes
   jmp MostrarMensaje               ;
MostrarC:                           ;
   mov dx, offset MsgConectado      ;

MostrarMensaje:                     ; Finalmente muestra el estado del
   mov ah, 9                        ; MODEM
   int 21h

	mov ax, 4c00h                    ; Finaliza
	int 21h
MuestraStatus ENDp

;===========================================================================
;---------------------------------------------------------------------------
; .Cargar.: Carga el TSR en memoria
;---------------------------------------------------------------------------
;===========================================================================
PROC Cargar
   CALL ChkInstalado              ; Verifica si esta instalado

   CALL Parametros                ; Verifica los parametros, si no hay...
                                  ; y si hay guarda todo en su lugar

	mov MiSP, FinResidente - InicioResidente + 100h + StackSize
	mov MiSS, cs                    ; SS es igual a CS

	mov ax,3550h                           ; 50
	int 21h                                ;
	mov ViejaInt50Off, bx                  ; Segmento vieja rutina
	mov ViejaInt50Seg, es                  ; OffSet vieja rutina

	mov ax,3508h                           ; 08
	int 21h                                ;
	mov ViejaInt08Off, bx                  ; Segmento vieja rutina
	mov ViejaInt08Seg, es                  ; OffSet vieja rutina

	mov ax,3513h                           ; 13
	int 21h                                ;
	mov ViejaInt13Off, bx                  ; Segmento vieja rutina
	mov ViejaInt13Seg, es                  ; OffSet vieja rutina

;  mov ax,3521h                           ; 21
;  int 21h                                ;
;  mov ViejaInt21Off, bx                  ; Segmento vieja rutina
;  mov ViejaInt21Seg, es                  ; OffSet vieja rutina

	mov ax,3528h                           ; 28
	int 21h                                ;
	mov ViejaInt28Off, bx                  ; Segmento vieja rutina
	mov ViejaInt28Seg, es                  ; OffSet vieja rutina

	mov ax,3524h                           ; 24
	int 21h                                ;
	mov ViejaInt24Off, bx                  ; Segmento vieja rutina
	mov ViejaInt24Seg, es                  ; OffSet vieja rutina

	mov ah, 34h             ; Devolver la direccion del InDos flag
	int 21h                 ;
	mov InDosSeg, es        ; Lo guarda en variables globales
	mov InDosOff, bx        ;
	dec bx                  ; Para que apunte al Critical Error Flag
	mov CritErrSeg, es      ; Lo guardo en vars globales
	mov CritErrOff, bx      ;

	mov ax, 5100h           ; Guardar la direccion de mi PSP
	int 21h                 ; para que la RSI la actualize
	mov MiPSP, bx

	mov ah,2fh                          ; Grabar la DTA
	int 21h                             ; ES:BX = DTA
	mov WORD PTR cs : [MiDTA], es       ; Segmento vieja rutina
	mov WORD PTR cs : [MiDTA + 2], bx   ; OffSet vieja rutina

	or TsrMode, InDosClr      ; Prevenir inseguras INTs 28s

	mov dx, offset ProcIRET   ; Prevenir CTRL+C, en el arreglo
	mov ax, 2523h             ;
	int 21h                   ;

 cli                                     ; Sin Interrupciones
	mov ax, 2550h
	mov dx, offset NuevaInt50
	int 21h

	mov ax, 2508h
	mov dx, offset NuevaInt08
	int 21h

	mov ax, 2513h
	mov dx, offset NuevaInt13
	int 21h

;  mov ax, 2521h
;  mov dx, offset NuevaInt21
;  int 21h

;  mov ax, 2524h
;  mov dx, offset NuevaInt24
;  int 21h

	mov ax, 2528h
	mov dx, offset NuevaInt28
	int 21h
 sti

 ;-------------------------------------------------------
 ;-------------------------------------------------------


	mov ah, 9                  ; Mensaje de que se cargo bien
	mov dx, offset MsgCargoBien
	int 21h

	mov ax, 3100h              ; Salir dejando parte del programa residente
	mov dx, (FinResidente - InicioResidente + StackSize + 15) SHR 4
	int 21h

	mov ah, 9                  ; Mensaje de que se cargo bien
	mov dx, offset MsgCargoMal
	int 21h

	mov ax, 4c00h              ; Terminar
	int 21h

Cargar ENDp
END InicioPrograma
