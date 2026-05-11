// top level design for fsm_timer_demo
 module top_seq_1101_nonoverlapping(out, clk_in, clk_led, leds, rst_n, in);
 input 				in;
 output 				clk_led;
 input 				rst_n;
 input				clk_in;
 output 			   out;
 output	[0:6]		leds;
 wire 	[3:0]		state;
 wire 				clk_w;

//nets

// clk divider instance
clk_div #(.PERIOD_OUT(3)) clk_div_inst(
.clk_out 	(clk_w),
.clk_led 	(clk_led),
.clk_in 	   (clk_in)
);

//seq1101 instance
seq_1101 seq_1101_inst (
.out 	(out),
.clk	(clk_w), 
.state 	(state), 
.rst_n 	(rst_n), 
.in 	(in)
);

//bcd
BCD_7seg BCD_7seg_inst(
.leds(leds),
.bcd(state)
);
endmodule