#line 1 "C:/Desktop/embeded/flasher/MyProject.c"
int count_s;
int count_w;
int lane1[]={15,3,20};
int lane2[]={12,3,23};
int emergency=0;






void en_west() {
 portc = 0;
 portd = 0;

 count_s = lane1[1];
 count_w = lane2[1];

 portd.b5 = 1;
 portc.b5 = 1;

 while (count_w >= 0 || count_s >= 0) {

 if (count_s >= 0) {
 porta = count_s % 10;
 portd = (portd & 0xF0) | (count_s / 10);
 count_s--;
 }

 if (count_w >= 0) {
 portc = (portc & 0xF0) | (count_w % 10);
 portb = count_w / 10;
 count_w--;
 }

 delay_ms( 100 );
 }
 while(1){
 portd.b5 = 0;
 portc.b5 = 0;
 portc.b6 = 1;
 portd.b4 = 1;
 if(portb.b5==0)break;
 }
}

void en_south(){
portc=0;
portd=0;
 count_s = lane1[1];
 count_w = lane2[1];
 portd.b5 = 1;
 portc.b5 = 1;
 while ( count_w >= 0) {

 if (count_s >= 0) {
 porta = count_s % 10;
 portd = (portd & 0xF0) | (count_s / 10);
 count_s--;
 }

 if (count_w >= 0) {
 portc = (portc & 0xF0) | (count_w % 10);
 portb = count_w / 10;
 count_w--;
 }

 delay_ms( 100 );
 }
 while(1){
 portd.b5 = 0;
 portc.b5 = 0;
 portc.b4=1;
 portd.b6=1;
 if(portb.b5==1)break;
 }

}

void interrupt() {
 if (INTCON.RBIF) {

 if (PORTB.B4 == 1) {
 emergency = 1;
 }
 INTCON.RBIF = 0;
 }
}
void main() {
 adcon1 = 7;

 trisa = 0;
 trisb = 0;
 trisc = 0;
 trisd = 0;

 porta = 0;
 portb = 0;
 portc = 0;
 portd = 0;
 trisb.b4=1;
 trisb.b5=1;
 INTCON.RBIE = 1;
 INTCON.GIE = 1;
 INTCON.RBIF = 0;

 while(1){
 if(emergency==1){
 if(portb.b5==1){
 en_west();
 } else{
 en_south();
 }
 }else{

 count_s = lane1[0];
 count_w = lane2[0];


 portd.b4 = 1;
 portc.b6 = 1;

 while (count_s >= 0) {
 if (emergency == 1) break;

 if (count_w >= 0) {
 if (count_w == 0) {
 portc.b6 = 0;
 portc.b5=1;
 count_w=count_s;

 }


 portc = (portc & 0xF0) | (count_w % 10);
 portb = count_w / 10;
 count_w--;
 }


 if (count_s >= 0) {
 porta = count_s % 10;
 portd = (portd & 0xF0) | (count_s / 10);
 count_s--;
 }





 delay_ms( 100 );
 }
 portc.b5=0;
 portd.b4=0;




 portd.b5 = 1;
 portc.b4=1;


 count_s = lane1[1];
 count_w = lane2[2];

 while ( count_w >= 0) {
 if (emergency == 1) break;
 if (count_s >= 0) {
 if (count_s== 0) {
 portd.b5 = 0;
 portd.B6=1;
 count_s=count_w;
 }
 porta = count_s % 10;
 portd = (portd & 0xF0) | (count_s / 10);
 count_s--;
 }




 if (count_w >= 0) {
 portc = (portc & 0xF0) | (count_w % 10);
 portb = count_w / 10;
 count_w--;
 }

 delay_ms( 100 );
 }
 portd.b6 = 0;
 portc.b4 = 0;


 count_s = lane1[1];
 count_w = lane2[1];
 portd.b5 = 1;
 portc.b5 = 1;
 while ( count_w >= 0) {
 if (emergency == 1) break;
 if (count_s >= 0) {
 porta = count_s % 10;
 portd = (portd & 0xF0) | (count_s / 10);
 count_s--;
 }

 if (count_w >= 0) {
 portc = (portc & 0xF0) | (count_w % 10);
 portb = count_w / 10;
 count_w--;
 }
 delay_ms( 100 );
 }
 portd.b5 = 0;
 portc.b5 = 0;}
 }


}
