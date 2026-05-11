/*====================================
				FSM_TIMER_DEMO
======================================
DESCRIPTION:

DESIGN ENGINEER:
	SETH ANDREI V. GEDALANGA

DATE:
	MAY 11, 2026


------------------------------------*/

module fsm_timer_demo(out, timer, state, clk, ovr, rst_n, t);
	//ports
	input 				t;
	input 				rst_n;
	input					clk;
	input					ovr;
	output reg			out;
	output reg	[3:0]	state;
	output 				timer;
	
	
	//state
	localparam [3:0]S0 = 4'b0000;
	localparam [3:0]S1 = 4'b0001;
	localparam [3:0]S2 = 4'b0010;
	localparam [3:0]S3 = 4'b0011;
	reg [2:0]pre; //present state
	reg [2:0]nxt; //next state
	wire clk;

	//input block
	always @(t,pre) begin
		case(pre)
			S0:nxt = (t==2)? S1:S0;//Shifts to S1 if in = 1
			S1:nxt = (t==3)? S2:S0;//Shifts to S2 if in = 1
			S2:nxt = (t==2)? S2:S3;//Shifts to S3 if in = 0
			S3:nxt = ovr? S3:S0;//Shifts to S4 if in = 1
			default:nxt = S0;
		endcase //end of case
	end //end of always @(t,pre)
	
	//sequential block
	always @(posedge clk, negedge rst_n) begin
		if(!rst_n) pre = S0;
		else pre = nxt;
	end //end of always@(posedge clk, negedge rst_n)
	
	//Check timer + state
	always @(posedge clk) begin
		case(state)
			S0: begin
				if (t == 2) state <= S1;
				else begin
					state <= S0;
					t <= t + 1;
				end //end of else
			end //end of S0
			
			S1: begin
				if (t == 3) state <= S2;
				else begin
					state <= S1;
					t <= t + 1;
				end //end of else
			end //end of S1
			
			S2: begin
				if (t == 2) state <= S0;
				else begin
					state <= S2;
					t <= t + 1;
				end //end of else
			end //end of S2
			default: begin 
				state <= S0;
				t = 1'b0;
			end //end of default
		endcase //end of case(state)
	end //end of always @(posedge clk)
	assign timer = t;
	
	//output block
	always@(pre)begin
		case (pre)
			S0:begin	
					out = 0;
					state = S0;
				end //end of S0
			S1:begin	
					out = 1;
					state = S1;
				end //end of S1
			S2:begin	
					out = 0;
					state = S2;
				end //end of S2
			S3:begin	
					out = 0;
					state = S3;
				end //end of S3
			default:begin	
					out = 0;
					state = S0;
				end //end of default
		endcase //end of case
	 end //end of always@(pre)
endmodule