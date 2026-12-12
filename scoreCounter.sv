module scoreCounter (clk, reset, score, hit, partialHit, miss);
	input logic clk, reset;
	input logic [3:0] hit, partialHit, miss; // hit = +2, partialHit = +1, miss = -2 //4 bits bc one bit for each bank
	output logic [3:0] score;	// 4 bits bc 15 possible pts (2^4 = 16 combinations)
	integer total; // temp variable to calculate new score
	
	always_ff @(posedge clk) begin
		if(reset)
			score <= 4'b0000;
			
		else begin
			//use temp to calculate the combined score change from all four banks before updating score once. 
			//If we directly updated score using nonblocking assignments inside the loop, 
			//multiple score changes during the same clock cycle could overwrite each other.
			total = score;
			
			// this works bc it checks each bank individually while the old code only checked whether
			// any bank had a hit/partialHit/miss.
			// for ex hit is a 4 bit signal, and if u had hit = 4'b0011, u should get +4pts but
			//old code only checks whether hit is nonzero. It doesn't count how many bits are 1,
			// hence it would only give +2 
			for (int i = 0; i < 4; i++) begin
				if (hit[i])
					total = total + 2; // use = bc we want total to update rn so that each iteration of the loop uses the newly calculated value
					
				else if (partialHit[i])
					total = total + 1;
					
				else if (miss[i])
					total = total - 2;
			end
			
			// keep score between 0 and 15
			if (total > 15)
				score <= 4'd15;
				
			else if (total < 0)
				score <= 4'd0;
				
			else
				score <= total;
		end
	end
endmodule

module scoreCounter_testbench();
	logic clk, reset;
	logic [3:0] hit, partialHit, miss; // hit = +2, partialHit = +1, miss = -2
	logic [3:0] score;
	
	scoreCounter dut (.clk, .reset, .hit, .partialHit, .miss, .score);
	
	// Set up a simulated clock.	
	parameter CLOCK_PERIOD=100;	
	initial begin	
		clk <= 0;	
		forever #(CLOCK_PERIOD/2) clk <= ~clk;	// Forever toggle the clock
	end	

		
	// Test the design.
	initial begin
		hit <= 4'd0; partialHit <= 4'd0; miss <= 4'd0;
		reset <= 1; 				repeat(1) @(posedge clk); // Always reset FSMs at start	
		reset <= 0; 				repeat(1) @(posedge clk);
		
		// test hit
		hit <= 4'b0001;			repeat(1) @(posedge clk); // score should be +2 for bank0
		hit <= 4'd0;				repeat(1) @(posedge clk); // stop adding pts
		
		// test partial hit
		partialHit <= 4'b0010;	repeat(1) @(posedge clk); // score +3 rn (+1 on bank1)
		partialHit <= 4'd0;		repeat(1) @(posedge clk); // stop adding pts
		
		// test miss
		miss <= 4'b0100;			repeat(1) @(posedge clk); // score should be +1 (-2 from bank2)
		miss <= 4'd0;				repeat(1) @(posedge clk); // stop subtracting pts
		
		// test miss when score is < 2
		miss <= 4'b0100;			repeat(1) @(posedge clk); // score should be 0 (-2 from bank2)
		miss <= 4'd0;				repeat(1) @(posedge clk);
		
		// test max score of 15
		hit <= 4'b1000;			repeat(8) @(posedge clk); // score should stop at 15
		hit <= 4'd0;				repeat(1) @(posedge clk);
		
		// test partialHit when score is already 15
		partialHit <= 4'b0001; 	repeat(1) @(posedge clk); // score should stay 15
		partialHit <= 4'd0;   	repeat(1) @(posedge clk);
		
		reset <= 1; 				repeat(1) @(posedge clk);	
		reset <= 0; 				repeat(1) @(posedge clk);
		
		// test two hits at the same time
		hit <= 4'b0011;			repeat(1) @(posedge clk); // bank0 and bank1 hit so score = 4
		hit <= 4'd0;				repeat(1) @(posedge clk);
		
		// test two partial hits at the same time
		partialHit <= 4'b1100;	repeat(1) @(posedge clk); // bank2 and bank3 partial hit so score = 6
		partialHit <= 4'd0;		repeat(1) @(posedge clk);
		
		// test two misses at the same time
		miss <= 4'b0011;			repeat(1) @(posedge clk); // bank0 and bank1 miss so score = 2
		miss <= 4'd0;				repeat(1) @(posedge clk);
		
		// test hit and miss at the same time
		hit <= 4'b0001; miss <= 4'b0010;	repeat(1) @(posedge clk); // score should stay at 2
		hit <= 4'd0; miss <= 4'd0;			repeat(1) @(posedge clk);
		
		$stop; // End the simulation.	
	end
endmodule
				
	