int count_s;
int count_w;
int lane1[]={15,3,20}; //south     red-yellow-green
int lane2[]={12,3,23}; //west       green-yellow-red
int emergency=0;
#define wait 100





void en_west() {
    portc = 0;
    portd = 0;

    count_s = lane1[1];
    count_w = lane2[1];

    portd.b5 = 1; //west->yellow
    portc.b5 = 1; // south->yellow

    while (count_w >= 0 || count_s >= 0) {

        if (count_s >= 0) {
            porta = count_s % 10;
            portd = (portd & 0xF0) | (count_s / 10);
            count_s--;
        }

        if (count_w >= 0) {
            portc = (portc & 0xF0) | (count_w % 10);    //portc & 1111 0000  | (3/10) 0000 00010
            portb = count_w / 10;
            count_w--;
        }

        delay_ms(wait);
    }
   while(1){
    portd.b5 = 0;
    portc.b5 = 0;
    portc.b6 = 1;  //west->green
    portd.b4 = 1;  //south->red
    if(portb.b5==0)break;                        //if it changed from west to south break and enter the south function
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
            portd = (portd & 0xF0) | (count_s / 10);          //portd & 1111 0000  | (3/10) 0000 00010
            count_s--;
        }

        if (count_w >= 0) {
            portc = (portc & 0xF0) | (count_w % 10);      //portc & 1111 0000  | (3/10) 0000 00010
            portb = count_w / 10;
            count_w--;
        }

        delay_ms(wait);
      }
   while(1){
    portd.b5 = 0;
    portc.b5 = 0;
    portc.b4=1;      // west->red
    portd.b6=1;      //south->green
    if(portb.b5==1)break;   //if it changed from south to west break and enter the west function
    }

}

void interrupt() {
   if (INTCON.RBIF) {

      if (PORTB.B4 == 1) {
        emergency = 1;
      }
      INTCON.RBIF = 0; // Clear interrupt flag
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
    INTCON.RBIE = 1;   // Enable RB4-RB7 interrupt-on-change
    INTCON.GIE = 1;    // Enable global interrupts
    INTCON.RBIF = 0;   // Clear interrupt flag initially
    
  while(1){
     if(emergency==1){
          if(portb.b5==1){
              en_west();
          } else{
             en_south();
          }
     }else{
   // first case
    count_s = lane1[0]; //red seconds     15sec
    count_w = lane2[0]; //green west seconds    12sec


    portd.b4 = 1;  // South red ON
    portc.b6 = 1;  // West Green ON

    while (count_s >= 0) {
           if (emergency == 1) break;

         if (count_w >= 0) {
        if (count_w == 0) {
            portc.b6 = 0;  //close leds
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





        delay_ms(wait);
    }
     portc.b5=0;    //close leds
     portd.b4=0;     //close leds


    //2nd case

    portd.b5 = 1;
    portc.b4=1;


    count_s = lane1[1];
    count_w = lane2[2];

    while ( count_w >= 0) {
      if (emergency == 1) break;
        if (count_s >= 0) {
           if (count_s== 0) {
            portd.b5 = 0;    //close leds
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

        delay_ms(wait);
    }
    portd.b6 = 0;     //close leds
    portc.b4 = 0;     //close leds

    //3rd case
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
        delay_ms(wait);
      }
      portd.b5 = 0;   //close leds
    portc.b5 = 0;}    //close leds
  }


}