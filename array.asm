.model stack
.stack 100h
.data

array DB 5 ?,?,?,?,?
msg DB 'Largest : $'


.code

main Proc
    
    mov ax,@data
    mov ds,ax
    
    lea si,array
    
    mov [si],4
    
    mov dl,[si]
    add dl,48
    mov ah,2
    int 21h   
    
    inc si
    
    
    mov [si],9
    
    mov dl,[si]
    add dl,48
    mov ah,2
    int 21h   
    
    inc si 
    
    mov [si],6
    
    mov dl,[si]
    add dl,48
    mov ah,2
    int 21h   
    
    inc si
           
    mov [si],8
    
    mov dl,[si]
    add dl,48
    mov ah,2
    int 21h   
    
   mov ah,4ch
   int 21h
   
   main endp
end main


