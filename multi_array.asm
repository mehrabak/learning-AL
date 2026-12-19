
.model small              
.stack 100h              
.data
                     
numbers DB 5, 8, 3, 11, 9, 22    
msg DB 'Largest: $'

.code                    
main PROC
                   
    MOV AX, @data        
    MOV DS, AX            
   
    LEA SI,numbers
   
    MOV BL,[SI]
   
    INC SI
   
    MOV CX,5
   
    find_max:
   
    MOV AL,[SI]
   
    CMP BL,AL
   
    JAE not_larger
   
    MOV BL,AL
   
    not_larger:
   
    INC SI
    LOOP find_max
   
    LEA DX, msg
    MOV AH,9
    INT 21h
   
    MOV AL,BL
    AAM
   
    MOV BX,AX
   
    MOV DL,BH
    ADD DL,48
    MOV AH,2
    INT 21h
   
    MOV DL,BL
    ADD DL,48
    MOV AH,2
    INT 21h        
    MOV AH, 4ch          
    INT 21h
                   
    main ENDP                
END main

