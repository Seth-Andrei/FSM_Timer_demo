/*====================================
		FSM_TIMER_DEMO
======================================
DESCRIPTION:

FSM WITH INTERNA TIMER BASED ON STATE DIAGRAM. 
TIMER COUNTS CLOCK CYCLES SPENT IN EACH STATE.

DESIGN ENGINEER:
	SETH ANDREI V. GEDALANGA

DATE:
	MAY 11, 2026


------------------------------------*/

module fsm_timer_demo(out, timer, state, clk, ovr, rst_n, timer);
	//ports
	
	input 				rst_n;
	input				clk;
	input				ovr;
	output reg			out;
	output reg	[3:0]		state;
	output 		[3:0]		timer;
	
	
	//state
	localparam [3:0]S0 = 4'b0000;
	localparam [3:0]S1 = 4'b0001;
	localparam [3:0]S2 = 4'b0010;
	localparam [3:0]S3 = 4'b0011;
	reg [3:0]pre; //present state
	reg [3:0]nxt; //next state
	reg [3:0] t;
	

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
		always @(posedge clk or negedge rst_n) begin
		if (!rst_n) begin
			state <= S0;
			t <= 4'b0000;
		end 
		else if (ovr) begin
			state <= S3;
			t <= 4'b0000;  
		end //end of else if (ovr)
		else begin
			case (state)
				S0: begin
					if (t == 4'b0010) begin
						state <= S1;
						t <= 4'b0000;  
					end //end of if (t == 4'b0010)
					else t <= t + 4'b0001;		
				end //end of S0
			 
				S1: begin
					if (t == 4'b0011) begin
						state <= S2; // Shift to S2
						t <= 4'b0000;
					end //end of if (t == 4'b0011)
					else t <= t + 4'b0001;
				end //end of S1
			 
				S2: begin
					if (t == 4'b0010) begin
						state <= S0; // Shift back to S0
						t <= 4'b0000;
					end //end of if (t == 4'b0010)
					else t <= t + 4'b0001;
				end //end of S2
			 
				S3: begin
					if (!ovr) begin
						state <= S0;
						t <= 4'b0000;
					end //end of if (!ovr)
				end //end of S3
			 
				default: begin
					state <= S0;
					t <= 4'b0000;
				end //end of default
			endcase
		end //end of else
	end //end of always @(posedge clk or negedge rst_n)

	//output block
	always @(pre) begin
	  case (pre)
		S0: out = 0;
		S1: out = 1;
		S2: out = 0;
		S3: out = 1;
		default: out = 0;
	  endcase
	end

	
	assign timer = t;
endmodule