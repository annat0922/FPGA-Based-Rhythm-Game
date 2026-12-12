module userInput (clk, reset, P, out);
	input logic clk, reset, P; // P = 1 when button pressed
	output logic out;
	
	// A = pressed, B = not pressed
	enum {A, B} ps, ns;
	
	// Next state logic
	always_comb begin
		case(ps)
			A:		if (P == 1)		ns = A;
					else				ns = B;
			
			B:		if (P == 0)		ns = B;
					else				ns = A;
			default: 				ns = B;
		endcase
	end
	
	// output logic
	always_comb begin
		case(ps)
			A: 	out = 0;
			
			B: 	if (P == 1)		
						out = 1;
					else				
					out = 0;
		
		endcase
	end
	
	// DFFs	
	always_ff @(posedge clk) begin	
		if (reset)	
			ps <= B;	
		else	
			ps <= ns;
	end
endmodule

module userInput_testbench();
	logic clk, reset, P;
	logic out;
	
	userInput dut (.clk, .reset, .P, .out);
	
	// Set up a simulated clock.	
	parameter CLOCK_PERIOD=100;	
	initial begin	
		clk <= 0;	
		forever #(CLOCK_PERIOD/2) clk <= ~clk;	// Forever toggle the clock
	end	

		
	// Test the design.
	initial begin
		P <= 0;
		reset <= 1; repeat(1) @(posedge clk); // Always reset FSMs at start	
		reset <= 0; repeat(1) @(posedge clk);
		
		P <= 0; 		repeat(4) @(posedge clk); // button unpressed
		P <= 1; 		repeat(4) @(posedge clk); // button pressed and held
		P <= 0; 		repeat(2) @(posedge clk); // button unpressed
		P <= 1; 		repeat(4) @(posedge clk); // button pressed
		
		$stop; // End the simulation.	
	end
endmodule	

		