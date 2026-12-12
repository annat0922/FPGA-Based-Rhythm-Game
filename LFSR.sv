module LFSR #(parameter timer = 50000000) (clk, reset, out);
	input logic clk, reset;
	output logic [3:0] out; // has to be 3 bits
	logic comb;
	logic [25:0] count; // 26 is the min number of bits needed to represent 50M
	
	assign comb = ~(out[0] ^ out[1]); // xnor gate
	
//	always_ff @(posedge clk) begin
//		if (reset)
//			out <= 4'd0;
//		else begin
//			out[2:0] <= out[3:1];
//			out[3] <= comb;
//		end
//	end

	always_ff @(posedge clk) begin
		if (reset) begin
			out <= 4'd0;
			count <= 26'd0;
		end
		
		else if (count == timer - 1) begin // timer starts at 0
			count <= 26'd0; // restart counter
			out[2:0] <= out[3:1]; // shifts all the stored bits one position to the right
			out[3] <= comb;		// places the XNOR result into the leftmost DFF
		end
		
		else begin
			count <= count + 26'd1;
		end
	end		
endmodule
 
module LFSR_testbench();
	logic clk, reset;
	logic [3:0]out;
	logic [25:0]count;
	
	LFSR #(.timer(20)) dut (.clk, .reset, .out);
	
	// Set up a simulated clock.	
	parameter CLOCK_PERIOD=100;	
	initial begin	
		clk <= 0;	
		forever #(CLOCK_PERIOD/2) clk <= ~clk;	// Forever toggle the clock
	end
	
	// Test the design
	initial begin
		reset <= 1; repeat(2) @(posedge clk); // Always reset FSMs at start; at 0000000000
		reset <= 0; repeat(1) @(posedge clk);
		
		repeat(500) @(posedge clk);
		
		$stop; // End the simulation.	
	end
endmodule
		
