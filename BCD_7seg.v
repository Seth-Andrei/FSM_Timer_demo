/*=================================
	BCD to 7-segment Decoder
===================================
Description:
This is a binary coded decimal(BCD)
to 7-Segment Decoder with 
active-high output for driving 
common-cathode LEDs.

Design Engineer:
Felixander B. Doloso
Seth Andrei V. Gedalanga

date:
15 Jan 2026
*/
module BCD_7seg(leds,bcd);
//ports and nets
 input[3:0]bcd;
 output reg[0:6]leds;

//BCD decoder
 always @(bcd) begin
  case(bcd)   //abcdefg
   4'd0:leds=7'b1111110^7'b1111111;
   4'd1:leds=7'b0110000^7'b1111111;
   4'd2:leds=7'b1101101^7'b1111111;
   4'd3:leds=7'b1111001^7'b1111111;
   4'd4:leds=7'b0110011^7'b1111111;
   4'd5:leds=7'b1011011^7'b1111111;
   4'd6:leds=7'b1011111^7'b1111111;
   4'd7:leds=7'b1110000^7'b1111111;
   4'd8:leds=7'b1111111^7'b1111111;
   4'd9:leds=7'b1110010^7'b1111111;
   default:leds=7'b0000001;
  endcase
 end
endmodule
