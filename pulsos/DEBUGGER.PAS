	mov ax, Port

	;mov al, byte ptr ds:[Port+1]
	mov ah, 0Fh

	push ds
	mov ds, segpant

	mov byte ptr ds:[2000], al
	mov byte ptr ds:[2001], ah
	pop ds
	mov ax, 4c00h
	int 21h


;   mov bh, 0
;   mov bl, 15
;   mov cx, 80h
;   mov dh, 10
;   mov dl, 10

;   mov bp, offset Ruta
;   mov ax, ds
;   mov es, ax
;   mov ax, 0
;   mov ah, 13h
;
;   int 10h


;   mov ax, 4c00h
;	int 21h
