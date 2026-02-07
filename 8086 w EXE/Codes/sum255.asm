TITLE to add numbers from 0 to 255 
 .MODEL SMALL 
 .STACK 32 
 .DATA
   SUM DB 3,2,?,?,?,?,?,?
 .CODE
MAIN PROC FAR
 MOV AX, @DATA
 MOV DS, AX

 MOV AX, 0A00H
 LEA DX, SUM
 INT 21H
	
 MOV AH,SUM[3]
 SUB AH, 30H

 MOV BX,10H
 MUL BX
 MOV AL,SUM[2]
 SUB AL, 30H

 ADD AH,AL
 MOV AL,AH
 MOV AH,00H
 MOV CX, AX
 ADD CX, 1H
 MOV BX, 2H		;0002 is stored in bx register
 MUL CX			;AX and CX are multiplied and result is stored in AX
 DIV BL			;division by 2
 MOV SUM[4],AH		;stores the sum in sum variable
 MOV SUM[5],AL

 MOV AX, 4C00H		
 INT 21H 		;terminates the program and returns the control to user
MAIN ENDP 
 END MAIN