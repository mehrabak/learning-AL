.model small
.stack 100h
.data

.code
MAIN PROC
    MOV AL, 2
    MOV BL, 3
    CALL ADD_NUM
    
    MOV AH, 4CH
    INT 21H 
MAIN ENDP
     
ADD_NUM PROC
    ADD AL, BL
    ADD AL, '0' 
    
    MOV DL, al
    MOV AH, 2
    INT 21H
    
    RET
ADD_NUM ENDP   
   
END MAIN
