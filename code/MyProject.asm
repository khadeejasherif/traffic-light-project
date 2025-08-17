
_en_west:

;MyProject.c,12 :: 		void en_west() {
;MyProject.c,13 :: 		portc = 0;
	CLRF       PORTC+0
;MyProject.c,14 :: 		portd = 0;
	CLRF       PORTD+0
;MyProject.c,16 :: 		count_s = lane1[1];
	MOVF       _lane1+2, 0
	MOVWF      _count_s+0
	MOVF       _lane1+3, 0
	MOVWF      _count_s+1
;MyProject.c,17 :: 		count_w = lane2[1];
	MOVF       _lane2+2, 0
	MOVWF      _count_w+0
	MOVF       _lane2+3, 0
	MOVWF      _count_w+1
;MyProject.c,19 :: 		portd.b5 = 1; //west->yellow
	BSF        PORTD+0, 5
;MyProject.c,20 :: 		portc.b5 = 1; // south->yellow
	BSF        PORTC+0, 5
;MyProject.c,22 :: 		while (count_w >= 0 || count_s >= 0) {
L_en_west0:
	MOVLW      128
	XORWF      _count_w+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__en_west48
	MOVLW      0
	SUBWF      _count_w+0, 0
L__en_west48:
	BTFSC      STATUS+0, 0
	GOTO       L__en_west46
	MOVLW      128
	XORWF      _count_s+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__en_west49
	MOVLW      0
	SUBWF      _count_s+0, 0
L__en_west49:
	BTFSC      STATUS+0, 0
	GOTO       L__en_west46
	GOTO       L_en_west1
L__en_west46:
;MyProject.c,24 :: 		if (count_s >= 0) {
	MOVLW      128
	XORWF      _count_s+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__en_west50
	MOVLW      0
	SUBWF      _count_s+0, 0
L__en_west50:
	BTFSS      STATUS+0, 0
	GOTO       L_en_west4
;MyProject.c,25 :: 		porta = count_s % 10;
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_s+0, 0
	MOVWF      R0+0
	MOVF       _count_s+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
	MOVF       R0+0, 0
	MOVWF      PORTA+0
;MyProject.c,26 :: 		portd = (portd & 0xF0) | (count_s / 10);
	MOVLW      240
	ANDWF      PORTD+0, 0
	MOVWF      FLOC__en_west+0
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_s+0, 0
	MOVWF      R0+0
	MOVF       _count_s+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R0+0, 0
	IORWF      FLOC__en_west+0, 0
	MOVWF      PORTD+0
;MyProject.c,27 :: 		count_s--;
	MOVLW      1
	SUBWF      _count_s+0, 1
	BTFSS      STATUS+0, 0
	DECF       _count_s+1, 1
;MyProject.c,28 :: 		}
L_en_west4:
;MyProject.c,30 :: 		if (count_w >= 0) {
	MOVLW      128
	XORWF      _count_w+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__en_west51
	MOVLW      0
	SUBWF      _count_w+0, 0
L__en_west51:
	BTFSS      STATUS+0, 0
	GOTO       L_en_west5
;MyProject.c,31 :: 		portc = (portc & 0xF0) | (count_w % 10);    //portc & 1111 0000  | (3/10) 0000 00010
	MOVLW      240
	ANDWF      PORTC+0, 0
	MOVWF      FLOC__en_west+0
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_w+0, 0
	MOVWF      R0+0
	MOVF       _count_w+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
	MOVF       R0+0, 0
	IORWF      FLOC__en_west+0, 0
	MOVWF      PORTC+0
;MyProject.c,32 :: 		portb = count_w / 10;
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_w+0, 0
	MOVWF      R0+0
	MOVF       _count_w+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R0+0, 0
	MOVWF      PORTB+0
;MyProject.c,33 :: 		count_w--;
	MOVLW      1
	SUBWF      _count_w+0, 1
	BTFSS      STATUS+0, 0
	DECF       _count_w+1, 1
;MyProject.c,34 :: 		}
L_en_west5:
;MyProject.c,36 :: 		delay_ms(wait);
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_en_west6:
	DECFSZ     R13+0, 1
	GOTO       L_en_west6
	DECFSZ     R12+0, 1
	GOTO       L_en_west6
	DECFSZ     R11+0, 1
	GOTO       L_en_west6
	NOP
;MyProject.c,37 :: 		}
	GOTO       L_en_west0
L_en_west1:
;MyProject.c,38 :: 		while(1){
L_en_west7:
;MyProject.c,39 :: 		portd.b5 = 0;
	BCF        PORTD+0, 5
;MyProject.c,40 :: 		portc.b5 = 0;
	BCF        PORTC+0, 5
;MyProject.c,41 :: 		portc.b6 = 1;  //west->green
	BSF        PORTC+0, 6
;MyProject.c,42 :: 		portd.b4 = 1;  //south->red
	BSF        PORTD+0, 4
;MyProject.c,43 :: 		if(portb.b5==0)break;                        //if it changed from west to south break and enter the south function
	BTFSC      PORTB+0, 5
	GOTO       L_en_west9
	GOTO       L_en_west8
L_en_west9:
;MyProject.c,44 :: 		}
	GOTO       L_en_west7
L_en_west8:
;MyProject.c,45 :: 		}
L_end_en_west:
	RETURN
; end of _en_west

_en_south:

;MyProject.c,47 :: 		void en_south(){
;MyProject.c,48 :: 		portc=0;
	CLRF       PORTC+0
;MyProject.c,49 :: 		portd=0;
	CLRF       PORTD+0
;MyProject.c,50 :: 		count_s = lane1[1];
	MOVF       _lane1+2, 0
	MOVWF      _count_s+0
	MOVF       _lane1+3, 0
	MOVWF      _count_s+1
;MyProject.c,51 :: 		count_w = lane2[1];
	MOVF       _lane2+2, 0
	MOVWF      _count_w+0
	MOVF       _lane2+3, 0
	MOVWF      _count_w+1
;MyProject.c,52 :: 		portd.b5 = 1;
	BSF        PORTD+0, 5
;MyProject.c,53 :: 		portc.b5 = 1;
	BSF        PORTC+0, 5
;MyProject.c,54 :: 		while ( count_w >= 0) {
L_en_south10:
	MOVLW      128
	XORWF      _count_w+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__en_south53
	MOVLW      0
	SUBWF      _count_w+0, 0
L__en_south53:
	BTFSS      STATUS+0, 0
	GOTO       L_en_south11
;MyProject.c,56 :: 		if (count_s >= 0) {
	MOVLW      128
	XORWF      _count_s+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__en_south54
	MOVLW      0
	SUBWF      _count_s+0, 0
L__en_south54:
	BTFSS      STATUS+0, 0
	GOTO       L_en_south12
;MyProject.c,57 :: 		porta = count_s % 10;
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_s+0, 0
	MOVWF      R0+0
	MOVF       _count_s+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
	MOVF       R0+0, 0
	MOVWF      PORTA+0
;MyProject.c,58 :: 		portd = (portd & 0xF0) | (count_s / 10);          //portd & 1111 0000  | (3/10) 0000 00010
	MOVLW      240
	ANDWF      PORTD+0, 0
	MOVWF      FLOC__en_south+0
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_s+0, 0
	MOVWF      R0+0
	MOVF       _count_s+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R0+0, 0
	IORWF      FLOC__en_south+0, 0
	MOVWF      PORTD+0
;MyProject.c,59 :: 		count_s--;
	MOVLW      1
	SUBWF      _count_s+0, 1
	BTFSS      STATUS+0, 0
	DECF       _count_s+1, 1
;MyProject.c,60 :: 		}
L_en_south12:
;MyProject.c,62 :: 		if (count_w >= 0) {
	MOVLW      128
	XORWF      _count_w+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__en_south55
	MOVLW      0
	SUBWF      _count_w+0, 0
L__en_south55:
	BTFSS      STATUS+0, 0
	GOTO       L_en_south13
;MyProject.c,63 :: 		portc = (portc & 0xF0) | (count_w % 10);      //portc & 1111 0000  | (3/10) 0000 00010
	MOVLW      240
	ANDWF      PORTC+0, 0
	MOVWF      FLOC__en_south+0
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_w+0, 0
	MOVWF      R0+0
	MOVF       _count_w+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
	MOVF       R0+0, 0
	IORWF      FLOC__en_south+0, 0
	MOVWF      PORTC+0
;MyProject.c,64 :: 		portb = count_w / 10;
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_w+0, 0
	MOVWF      R0+0
	MOVF       _count_w+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R0+0, 0
	MOVWF      PORTB+0
;MyProject.c,65 :: 		count_w--;
	MOVLW      1
	SUBWF      _count_w+0, 1
	BTFSS      STATUS+0, 0
	DECF       _count_w+1, 1
;MyProject.c,66 :: 		}
L_en_south13:
;MyProject.c,68 :: 		delay_ms(wait);
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_en_south14:
	DECFSZ     R13+0, 1
	GOTO       L_en_south14
	DECFSZ     R12+0, 1
	GOTO       L_en_south14
	DECFSZ     R11+0, 1
	GOTO       L_en_south14
	NOP
;MyProject.c,69 :: 		}
	GOTO       L_en_south10
L_en_south11:
;MyProject.c,70 :: 		while(1){
L_en_south15:
;MyProject.c,71 :: 		portd.b5 = 0;
	BCF        PORTD+0, 5
;MyProject.c,72 :: 		portc.b5 = 0;
	BCF        PORTC+0, 5
;MyProject.c,73 :: 		portc.b4=1;      // west->red
	BSF        PORTC+0, 4
;MyProject.c,74 :: 		portd.b6=1;      //south->green
	BSF        PORTD+0, 6
;MyProject.c,75 :: 		if(portb.b5==1)break;   //if it changed from south to west break and enter the west function
	BTFSS      PORTB+0, 5
	GOTO       L_en_south17
	GOTO       L_en_south16
L_en_south17:
;MyProject.c,76 :: 		}
	GOTO       L_en_south15
L_en_south16:
;MyProject.c,78 :: 		}
L_end_en_south:
	RETURN
; end of _en_south

_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0

;MyProject.c,80 :: 		void interrupt() {
;MyProject.c,81 :: 		if (INTCON.RBIF) {
	BTFSS      INTCON+0, 0
	GOTO       L_interrupt18
;MyProject.c,83 :: 		if (PORTB.B4 == 1) {
	BTFSS      PORTB+0, 4
	GOTO       L_interrupt19
;MyProject.c,84 :: 		emergency = 1;
	MOVLW      1
	MOVWF      _emergency+0
	MOVLW      0
	MOVWF      _emergency+1
;MyProject.c,85 :: 		}
L_interrupt19:
;MyProject.c,86 :: 		INTCON.RBIF = 0; // Clear interrupt flag
	BCF        INTCON+0, 0
;MyProject.c,87 :: 		}
L_interrupt18:
;MyProject.c,88 :: 		}
L_end_interrupt:
L__interrupt57:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_main:

;MyProject.c,89 :: 		void main() {
;MyProject.c,90 :: 		adcon1 = 7;
	MOVLW      7
	MOVWF      ADCON1+0
;MyProject.c,92 :: 		trisa = 0;
	CLRF       TRISA+0
;MyProject.c,93 :: 		trisb = 0;
	CLRF       TRISB+0
;MyProject.c,94 :: 		trisc = 0;
	CLRF       TRISC+0
;MyProject.c,95 :: 		trisd = 0;
	CLRF       TRISD+0
;MyProject.c,97 :: 		porta = 0;
	CLRF       PORTA+0
;MyProject.c,98 :: 		portb = 0;
	CLRF       PORTB+0
;MyProject.c,99 :: 		portc = 0;
	CLRF       PORTC+0
;MyProject.c,100 :: 		portd = 0;
	CLRF       PORTD+0
;MyProject.c,101 :: 		trisb.b4=1;
	BSF        TRISB+0, 4
;MyProject.c,102 :: 		trisb.b5=1;
	BSF        TRISB+0, 5
;MyProject.c,103 :: 		INTCON.RBIE = 1;   // Enable RB4-RB7 interrupt-on-change
	BSF        INTCON+0, 3
;MyProject.c,104 :: 		INTCON.GIE = 1;    // Enable global interrupts
	BSF        INTCON+0, 7
;MyProject.c,105 :: 		INTCON.RBIF = 0;   // Clear interrupt flag initially
	BCF        INTCON+0, 0
;MyProject.c,107 :: 		while(1){
L_main20:
;MyProject.c,108 :: 		if(emergency==1){
	MOVLW      0
	XORWF      _emergency+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main59
	MOVLW      1
	XORWF      _emergency+0, 0
L__main59:
	BTFSS      STATUS+0, 2
	GOTO       L_main22
;MyProject.c,109 :: 		if(portb.b5==1){
	BTFSS      PORTB+0, 5
	GOTO       L_main23
;MyProject.c,110 :: 		en_west();
	CALL       _en_west+0
;MyProject.c,111 :: 		} else{
	GOTO       L_main24
L_main23:
;MyProject.c,112 :: 		en_south();
	CALL       _en_south+0
;MyProject.c,113 :: 		}
L_main24:
;MyProject.c,114 :: 		}else{
	GOTO       L_main25
L_main22:
;MyProject.c,116 :: 		count_s = lane1[0]; //red seconds     15sec
	MOVF       _lane1+0, 0
	MOVWF      _count_s+0
	MOVF       _lane1+1, 0
	MOVWF      _count_s+1
;MyProject.c,117 :: 		count_w = lane2[0]; //green west seconds    12sec
	MOVF       _lane2+0, 0
	MOVWF      _count_w+0
	MOVF       _lane2+1, 0
	MOVWF      _count_w+1
;MyProject.c,120 :: 		portd.b4 = 1;  // South red ON
	BSF        PORTD+0, 4
;MyProject.c,121 :: 		portc.b6 = 1;  // West Green ON
	BSF        PORTC+0, 6
;MyProject.c,123 :: 		while (count_s >= 0) {
L_main26:
	MOVLW      128
	XORWF      _count_s+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main60
	MOVLW      0
	SUBWF      _count_s+0, 0
L__main60:
	BTFSS      STATUS+0, 0
	GOTO       L_main27
;MyProject.c,124 :: 		if (emergency == 1) break;
	MOVLW      0
	XORWF      _emergency+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main61
	MOVLW      1
	XORWF      _emergency+0, 0
L__main61:
	BTFSS      STATUS+0, 2
	GOTO       L_main28
	GOTO       L_main27
L_main28:
;MyProject.c,126 :: 		if (count_w >= 0) {
	MOVLW      128
	XORWF      _count_w+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main62
	MOVLW      0
	SUBWF      _count_w+0, 0
L__main62:
	BTFSS      STATUS+0, 0
	GOTO       L_main29
;MyProject.c,127 :: 		if (count_w == 0) {
	MOVLW      0
	XORWF      _count_w+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main63
	MOVLW      0
	XORWF      _count_w+0, 0
L__main63:
	BTFSS      STATUS+0, 2
	GOTO       L_main30
;MyProject.c,128 :: 		portc.b6 = 0;
	BCF        PORTC+0, 6
;MyProject.c,129 :: 		portc.b5=1;
	BSF        PORTC+0, 5
;MyProject.c,130 :: 		count_w=count_s;
	MOVF       _count_s+0, 0
	MOVWF      _count_w+0
	MOVF       _count_s+1, 0
	MOVWF      _count_w+1
;MyProject.c,132 :: 		}
L_main30:
;MyProject.c,135 :: 		portc = (portc & 0xF0) | (count_w % 10);
	MOVLW      240
	ANDWF      PORTC+0, 0
	MOVWF      FLOC__main+0
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_w+0, 0
	MOVWF      R0+0
	MOVF       _count_w+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
	MOVF       R0+0, 0
	IORWF      FLOC__main+0, 0
	MOVWF      PORTC+0
;MyProject.c,136 :: 		portb = count_w / 10;
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_w+0, 0
	MOVWF      R0+0
	MOVF       _count_w+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R0+0, 0
	MOVWF      PORTB+0
;MyProject.c,137 :: 		count_w--;
	MOVLW      1
	SUBWF      _count_w+0, 1
	BTFSS      STATUS+0, 0
	DECF       _count_w+1, 1
;MyProject.c,138 :: 		}
L_main29:
;MyProject.c,141 :: 		if (count_s >= 0) {
	MOVLW      128
	XORWF      _count_s+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main64
	MOVLW      0
	SUBWF      _count_s+0, 0
L__main64:
	BTFSS      STATUS+0, 0
	GOTO       L_main31
;MyProject.c,142 :: 		porta = count_s % 10;
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_s+0, 0
	MOVWF      R0+0
	MOVF       _count_s+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
	MOVF       R0+0, 0
	MOVWF      PORTA+0
;MyProject.c,143 :: 		portd = (portd & 0xF0) | (count_s / 10);
	MOVLW      240
	ANDWF      PORTD+0, 0
	MOVWF      FLOC__main+0
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_s+0, 0
	MOVWF      R0+0
	MOVF       _count_s+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R0+0, 0
	IORWF      FLOC__main+0, 0
	MOVWF      PORTD+0
;MyProject.c,144 :: 		count_s--;
	MOVLW      1
	SUBWF      _count_s+0, 1
	BTFSS      STATUS+0, 0
	DECF       _count_s+1, 1
;MyProject.c,145 :: 		}
L_main31:
;MyProject.c,151 :: 		delay_ms(wait);
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_main32:
	DECFSZ     R13+0, 1
	GOTO       L_main32
	DECFSZ     R12+0, 1
	GOTO       L_main32
	DECFSZ     R11+0, 1
	GOTO       L_main32
	NOP
;MyProject.c,152 :: 		}
	GOTO       L_main26
L_main27:
;MyProject.c,153 :: 		portc.b5=0;
	BCF        PORTC+0, 5
;MyProject.c,154 :: 		portd.b4=0;
	BCF        PORTD+0, 4
;MyProject.c,159 :: 		portd.b5 = 1;
	BSF        PORTD+0, 5
;MyProject.c,160 :: 		portc.b4=1;
	BSF        PORTC+0, 4
;MyProject.c,163 :: 		count_s = lane1[1];
	MOVF       _lane1+2, 0
	MOVWF      _count_s+0
	MOVF       _lane1+3, 0
	MOVWF      _count_s+1
;MyProject.c,164 :: 		count_w = lane2[2];
	MOVF       _lane2+4, 0
	MOVWF      _count_w+0
	MOVF       _lane2+5, 0
	MOVWF      _count_w+1
;MyProject.c,166 :: 		while ( count_w >= 0) {
L_main33:
	MOVLW      128
	XORWF      _count_w+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main65
	MOVLW      0
	SUBWF      _count_w+0, 0
L__main65:
	BTFSS      STATUS+0, 0
	GOTO       L_main34
;MyProject.c,167 :: 		if (emergency == 1) break;
	MOVLW      0
	XORWF      _emergency+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main66
	MOVLW      1
	XORWF      _emergency+0, 0
L__main66:
	BTFSS      STATUS+0, 2
	GOTO       L_main35
	GOTO       L_main34
L_main35:
;MyProject.c,168 :: 		if (count_s >= 0) {
	MOVLW      128
	XORWF      _count_s+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main67
	MOVLW      0
	SUBWF      _count_s+0, 0
L__main67:
	BTFSS      STATUS+0, 0
	GOTO       L_main36
;MyProject.c,169 :: 		if (count_s== 0) {
	MOVLW      0
	XORWF      _count_s+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main68
	MOVLW      0
	XORWF      _count_s+0, 0
L__main68:
	BTFSS      STATUS+0, 2
	GOTO       L_main37
;MyProject.c,170 :: 		portd.b5 = 0;
	BCF        PORTD+0, 5
;MyProject.c,171 :: 		portd.B6=1;
	BSF        PORTD+0, 6
;MyProject.c,172 :: 		count_s=count_w;
	MOVF       _count_w+0, 0
	MOVWF      _count_s+0
	MOVF       _count_w+1, 0
	MOVWF      _count_s+1
;MyProject.c,173 :: 		}
L_main37:
;MyProject.c,174 :: 		porta = count_s % 10;
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_s+0, 0
	MOVWF      R0+0
	MOVF       _count_s+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
	MOVF       R0+0, 0
	MOVWF      PORTA+0
;MyProject.c,175 :: 		portd = (portd & 0xF0) | (count_s / 10);
	MOVLW      240
	ANDWF      PORTD+0, 0
	MOVWF      FLOC__main+0
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_s+0, 0
	MOVWF      R0+0
	MOVF       _count_s+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R0+0, 0
	IORWF      FLOC__main+0, 0
	MOVWF      PORTD+0
;MyProject.c,176 :: 		count_s--;
	MOVLW      1
	SUBWF      _count_s+0, 1
	BTFSS      STATUS+0, 0
	DECF       _count_s+1, 1
;MyProject.c,177 :: 		}
L_main36:
;MyProject.c,182 :: 		if (count_w >= 0) {
	MOVLW      128
	XORWF      _count_w+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main69
	MOVLW      0
	SUBWF      _count_w+0, 0
L__main69:
	BTFSS      STATUS+0, 0
	GOTO       L_main38
;MyProject.c,183 :: 		portc = (portc & 0xF0) | (count_w % 10);
	MOVLW      240
	ANDWF      PORTC+0, 0
	MOVWF      FLOC__main+0
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_w+0, 0
	MOVWF      R0+0
	MOVF       _count_w+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
	MOVF       R0+0, 0
	IORWF      FLOC__main+0, 0
	MOVWF      PORTC+0
;MyProject.c,184 :: 		portb = count_w / 10;
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_w+0, 0
	MOVWF      R0+0
	MOVF       _count_w+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R0+0, 0
	MOVWF      PORTB+0
;MyProject.c,185 :: 		count_w--;
	MOVLW      1
	SUBWF      _count_w+0, 1
	BTFSS      STATUS+0, 0
	DECF       _count_w+1, 1
;MyProject.c,186 :: 		}
L_main38:
;MyProject.c,188 :: 		delay_ms(wait);
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_main39:
	DECFSZ     R13+0, 1
	GOTO       L_main39
	DECFSZ     R12+0, 1
	GOTO       L_main39
	DECFSZ     R11+0, 1
	GOTO       L_main39
	NOP
;MyProject.c,189 :: 		}
	GOTO       L_main33
L_main34:
;MyProject.c,190 :: 		portd.b6 = 0;
	BCF        PORTD+0, 6
;MyProject.c,191 :: 		portc.b4 = 0;
	BCF        PORTC+0, 4
;MyProject.c,194 :: 		count_s = lane1[1];
	MOVF       _lane1+2, 0
	MOVWF      _count_s+0
	MOVF       _lane1+3, 0
	MOVWF      _count_s+1
;MyProject.c,195 :: 		count_w = lane2[1];
	MOVF       _lane2+2, 0
	MOVWF      _count_w+0
	MOVF       _lane2+3, 0
	MOVWF      _count_w+1
;MyProject.c,196 :: 		portd.b5 = 1;
	BSF        PORTD+0, 5
;MyProject.c,197 :: 		portc.b5 = 1;
	BSF        PORTC+0, 5
;MyProject.c,198 :: 		while ( count_w >= 0) {
L_main40:
	MOVLW      128
	XORWF      _count_w+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main70
	MOVLW      0
	SUBWF      _count_w+0, 0
L__main70:
	BTFSS      STATUS+0, 0
	GOTO       L_main41
;MyProject.c,199 :: 		if (emergency == 1) break;
	MOVLW      0
	XORWF      _emergency+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main71
	MOVLW      1
	XORWF      _emergency+0, 0
L__main71:
	BTFSS      STATUS+0, 2
	GOTO       L_main42
	GOTO       L_main41
L_main42:
;MyProject.c,200 :: 		if (count_s >= 0) {
	MOVLW      128
	XORWF      _count_s+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main72
	MOVLW      0
	SUBWF      _count_s+0, 0
L__main72:
	BTFSS      STATUS+0, 0
	GOTO       L_main43
;MyProject.c,201 :: 		porta = count_s % 10;
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_s+0, 0
	MOVWF      R0+0
	MOVF       _count_s+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
	MOVF       R0+0, 0
	MOVWF      PORTA+0
;MyProject.c,202 :: 		portd = (portd & 0xF0) | (count_s / 10);
	MOVLW      240
	ANDWF      PORTD+0, 0
	MOVWF      FLOC__main+0
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_s+0, 0
	MOVWF      R0+0
	MOVF       _count_s+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R0+0, 0
	IORWF      FLOC__main+0, 0
	MOVWF      PORTD+0
;MyProject.c,203 :: 		count_s--;
	MOVLW      1
	SUBWF      _count_s+0, 1
	BTFSS      STATUS+0, 0
	DECF       _count_s+1, 1
;MyProject.c,204 :: 		}
L_main43:
;MyProject.c,206 :: 		if (count_w >= 0) {
	MOVLW      128
	XORWF      _count_w+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main73
	MOVLW      0
	SUBWF      _count_w+0, 0
L__main73:
	BTFSS      STATUS+0, 0
	GOTO       L_main44
;MyProject.c,207 :: 		portc = (portc & 0xF0) | (count_w % 10);
	MOVLW      240
	ANDWF      PORTC+0, 0
	MOVWF      FLOC__main+0
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_w+0, 0
	MOVWF      R0+0
	MOVF       _count_w+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
	MOVF       R0+0, 0
	IORWF      FLOC__main+0, 0
	MOVWF      PORTC+0
;MyProject.c,208 :: 		portb = count_w / 10;
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _count_w+0, 0
	MOVWF      R0+0
	MOVF       _count_w+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R0+0, 0
	MOVWF      PORTB+0
;MyProject.c,209 :: 		count_w--;
	MOVLW      1
	SUBWF      _count_w+0, 1
	BTFSS      STATUS+0, 0
	DECF       _count_w+1, 1
;MyProject.c,210 :: 		}
L_main44:
;MyProject.c,211 :: 		delay_ms(wait);
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_main45:
	DECFSZ     R13+0, 1
	GOTO       L_main45
	DECFSZ     R12+0, 1
	GOTO       L_main45
	DECFSZ     R11+0, 1
	GOTO       L_main45
	NOP
;MyProject.c,212 :: 		}
	GOTO       L_main40
L_main41:
;MyProject.c,213 :: 		portd.b5 = 0;
	BCF        PORTD+0, 5
;MyProject.c,214 :: 		portc.b5 = 0;}
	BCF        PORTC+0, 5
L_main25:
;MyProject.c,215 :: 		}
	GOTO       L_main20
;MyProject.c,218 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
