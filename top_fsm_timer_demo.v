	// top level design for fsm_timer_demo
 module top_fsm_timer_demo(out,leds_state,leds_timer,clk_led,clk_in,ovr,rst_n);
	//ports
 input			ovr;
 input	     	clk_in;
 input        	rst_n;
 output       	out;
 output       	clk_led;
 output	[0:6]	leds_state;
 output	[0:6]	leds_timer;

 wire	[3:0]		state;
 wire	[3:0]		timer;
 wire			clk_w;



// clk divider instance
clk_div #(.PERIOD_OUT(3)) clk_div_inst(
.clk_out 	   (clk_w),
.clk_led 	   (clk_led),
.clk_in 	   (clk_in)
);

//seq1101 instance
fsm_timer_demo fsm_timer_demo_inst(
 .out(out), 
 .timer(timer), 
 .state(state), 
 .clk(clk_w), 
 .ovr(ovr), 
 .rst_n(rst_n)
 );


//bcd_7seg state instance
BCD_7seg BCD_7seg_state_inst(
.leds(leds),
.bcd(state)
);

//bcd_7sge timer instance
bcd_7seg bcd_7seg_timer_inst(
 .leds(leds_timer), 
 .bcd(timer)
 );
endmodule