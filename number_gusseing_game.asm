.MODEL SMALL
.STACK 100H

.data

secret db 6 
input db 10,13,"Guess the secret number: $"
msg_low db 10,13,"Number is lesser than secret number $"
msg_high db 10,13,"Number is greater than secret number $" 
msg_win db 10,13,"Congralatio! you wonnnn$" 
                                            
                                            
.code


main PROC
    
    mov ax,@Data
    mov DS,Ax
    
    
    Game_loop:
    
    lea DX,input
    mov ah,9
    int 21h 
    
    mov ah,1
    int 21h
    
    sub al,30h
    
    CMP al,secret
    
    JE Win
    JL Low
    JG High
    
    Low:
    lea DX,msg_low
    mov ah,9
    int 21h
    JMP Game_loop
     
    High:
    lea DX,msg_high
    mov ah,9
    int 21h
    JMP Game_loop 
    
    
    Win:
    lea DX,msg_win
    mov ah,9
    int 21h
    
    Mov ah,4ch
    int 21h
    

MAIN ENDP
END MAIN
        