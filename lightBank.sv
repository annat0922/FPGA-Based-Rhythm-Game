module lightBank (clk, reset, pos, hit, partialHit, miss, S, P);
	input logic clk, reset;
	input logic S, P;	// S = start a new falling light, P = button press from userInput
	output logic [15:0] pos; // 16 positions
	output logic hit, partialHit, miss;
	
	enum {none, R0, R1, R2, R3, R4, R5, R6, R7, R8, R9, R10, R11, R12, R13, R14, R15} ps, ns;
	
	// Next state logic
	always_comb begin
		case(ps)
			none:		if (S == 1 & P == 0)		ns = R0;
						else							ns = none;
			
			R0:		if (P == 0)					ns = R1;
						else							ns = none;
			
			R1:		if (P == 0)					ns = R2;
						else							ns = none;
						
			R2:		if (P == 0)					ns = R3;
						else							ns = none;
						
			R3:		if (P == 0)					ns = R4;
						else							ns = none;
						
			R4:		if (P == 0)					ns = R5;
						else							ns = none;
						
			R5:		if (P == 0)					ns = R6;
						else							ns = none;
						
			R6:		if (P == 0)					ns = R7;
						else							ns = none;
						
			R7:		if (P == 0)					ns = R8;
						else							ns = none;
			
			R8:		if (P == 0)					ns = R9;
						else							ns = none;
						
			R9:		if (P == 0)					ns = R10;
						else							ns = none;
						
			R10:		if (P == 0)					ns = R11;
						else							ns = none;
						
			R11:		if (P == 0)					ns = R12;
						else							ns = none;
						
			R12:		if (P == 0)					ns = R13;
						else							ns = none;
						
			R13:		if (P == 0)					ns = R14;
						else							ns = none;
			
			R14:		if (P == 0)					ns = R15;
						else							ns = none;
						
			R15:										ns = none;
			
			default: 								ns = none;
		endcase
	end
	
	// output logic
	always_comb begin
		case(ps)
			none:	begin
				pos = 16'd0;
				hit = 0;
				partialHit = 0;
				miss = P;	// depends on whether button was pressed or not
			end
			
			R0: begin
				pos = 16'd0;
				pos[2:0] = 3'b111;
				hit = 0;
				partialHit = 0;
				miss = P;
			end
			
			R1: begin
				pos = 16'd0;
				pos[3:1] = 3'b111;
				hit = 0;
				partialHit = 0;
				miss = P;
			end
			
			R2: begin
				pos = 16'd0;
				pos[4:2] = 3'b111;
				hit = 0;
				partialHit = 0;
				miss = P;
			end
			
			R3: begin
				pos = 16'd0;
				pos[5:3] = 3'b111;
				hit = 0;
				partialHit = 0;
				miss = P;
			end
			
			R4: begin
				pos = 16'd0;
				pos[6:4] = 3'b111;
				hit = 0;
				partialHit = 0;
				miss = P;
			end
			
			R5: begin
				pos = 16'd0;
				pos[7:5] = 3'b111;
				hit = 0;
				partialHit = 0;
				miss = P;
			end
			
			R6: begin
				pos = 16'd0;
				pos[8:6] = 3'b111;
				hit = 0;
				partialHit = 0;
				miss = P;
			end
			
			R7: begin
				pos = 16'd0;
				pos[9:7] = 3'b111;
				hit = 0;
				partialHit = 0;
				miss = P;
			end
			
			R8: begin
				pos = 16'd0;
				pos[10:8] = 3'b111;
				hit = 0;
				partialHit = 0;
				miss = P;
			end
			
			R9: begin
				pos = 16'd0;
				pos[11:9] = 3'b111;
				hit = 0;
				partialHit = 0;
				miss = P;
			end
			
			R10: begin
				pos = 16'd0;
				pos[12:10] = 3'b111;
				hit = 0;
				partialHit = P;
				miss = 0;
			end
			
			R11: begin
				pos = 16'd0;
				pos[13:11] = 3'b111;
				hit = P;
				partialHit = 0;
				miss = 0;
			end
			
			R12: begin
				pos = 16'd0;
				pos[14:12] = 3'b111;
				hit = 0;
				partialHit = P;
				miss = 0;
			end
			
			R13: begin
				pos = 16'd0;
				pos[15:13] = 3'b111;
				hit = 0;
				partialHit = 0;
				miss = P;
			end
			
			R14: begin
				pos = 16'd0;
				pos[15:14] = 2'b11;
				hit = 0;
				partialHit = 0;
				miss = P;
			end
			
			R15: begin
				pos = 16'd0;
				pos[15] = 1'b1;
				hit = 0;
				partialHit = 0;
				miss = 1;
			end
			
			default: begin
				pos = 16'd0;
				hit = 0;
				partialHit = 0;
				miss = 0;
			end
		endcase
	end
				
	always_ff @(posedge clk) begin	
		if (reset)
			ps <= none;
		else
			ps <= ns;
	end
endmodule

module lightBank_testbench();
	logic clk, reset;
	logic S, P;	// S = start a new falling light, P = button press from userInput
	logic [15:0] pos; // 16 positions
	logic hit, partialHit, miss;
	
	lightBank dut (.clk, .reset, .S, .P, .pos, .hit, .partialHit, .miss);
	
	// Set up a simulated clock.	
	parameter CLOCK_PERIOD=100;	
	initial begin	
		clk <= 0;	
		forever #(CLOCK_PERIOD/2) clk <= ~clk;	// Forever toggle the clock
	end	

		
	// Test the design.
	initial begin
		S <= 0; P <= 0;
		reset <= 1; 		repeat(1) @(posedge clk); // Always reset FSMs at start	
		reset <= 0; 		repeat(1) @(posedge clk);
		
		// test cylcing through whole thing
		S <= 0; P <= 0;	repeat(6) @(posedge clk); // test the none state self loop
		S <= 1; P <= 0;	repeat(1) @(posedge clk); // fsm moves from none to R0
		S <= 0; P <= 0;	repeat(16) @(posedge clk);	// cycles through the rest (R1 - R15)
		
		// test pressing button in none state/no light
		S <= 0; P <= 0;	repeat(6) @(posedge clk);
		S <= 0; P <= 1;	repeat(1) @(posedge clk);
		S <= 0; P <= 0; repeat(1) @(posedge clk); // release button
		
		// test hit
		S <= 1; P <= 0;	repeat(1) @(posedge clk); // start at R0
		S <= 0; P <= 0;	repeat(11) @(posedge clk); // stop at R11
		S <= 0; P <= 1;	repeat(1) @(posedge clk); // press at R11, should be a hit (+2)
		
		// test partialHit at R12
		S <= 1; P <= 0;	repeat(1) @(posedge clk); // start at R0
		S <= 0; P <= 0;	repeat(12) @(posedge clk); // stop at R12
		S <= 0; P <= 1;	repeat(1) @(posedge clk); // press at R12, should be a partialHit (+1)
		
		// test partialHit at R10
		S <= 1; P <= 0;	repeat(1) @(posedge clk); // start at R0
		S <= 0; P <= 0;	repeat(10) @(posedge clk); // stop at R10
		S <= 0; P <= 1;	repeat(1) @(posedge clk); // press at R10, should be a partialHit (+1)
		
		// test miss
		S <= 1; P <= 0;	repeat(1) @(posedge clk); // start at R0
		S <= 0; P <= 0;	repeat(14) @(posedge clk); // stop at R14
		S <= 0; P <= 1;	repeat(1) @(posedge clk); // press at R14, should be miss (-2)
		S <= 0; P <= 0; repeat(1) @(posedge clk); // release button
		
		$stop; // End the simulation.	
	end
endmodule
		
			
		