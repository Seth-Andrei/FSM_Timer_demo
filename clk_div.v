/*
================================

	Clock Divider

================================
Description:


This module takes 50MHZ clock input
and divide it to produce 1Hz clock output



Design Engineers:
Felixander B. Doloso
Seth Andrei V. Gedalanga


*/


module clk_div(clk_out,clk_led,clk_in);
// ports 
input      clk_in;
output reg clk_out = 1'b0;
output reg clk_led = 1'b0;

//1s @50Mhz
parameter integer TICKS_500MS = 25_000_000;// number of ticks 
reg [24:0] tick_cnt = 25'b0; // count 0..24_999_999

always@(posedge clk_in) begin
   if (tick_cnt==TICKS_500MS-1) begin
  clk_out <= ~clk_out;
  clk_led <= ~clk_led;
  tick_cnt <= 25'b0;


 end
 else tick_cnt <= tick_cnt + 25'b1;


end

endmodule