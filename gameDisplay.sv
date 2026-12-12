module gameDisplay #(
    parameter ColorMode = 0 
) (
    input  logic CLK, 
	 input  logic RST,
	 input logic gameWon,
    input  logic [3:0] KEY,
	 input logic [15:0] redPos, grnPos, bluePos, yelPos, // which rows are lit in each bank
    output logic [15:0][15:0] RedPixels,
    output logic [15:0][15:0] GrnPixels,
    output logic [15:0][15:0] BluPixels 
);


	always_comb begin
		// KEY[0] - RESET
		if (RST) begin
			RedPixels = '0;
         GrnPixels = '0;
         BluPixels = '0;
		end
		
		else if (gameWon) begin
			RedPixels = '0;
			GrnPixels = '0;
			BluPixels = '0;
			
			// Display WIN! in white (rows 4-11)
//			RedPixels[4]  = 16'b1000101110100101;
//			RedPixels[5]  = 16'b1000100100110101;
//			RedPixels[6]  = 16'b1000100100110101;
//			RedPixels[7]  = 16'b1010100100101101;
//			RedPixels[8]  = 16'b1010100100101101;
//			RedPixels[9]  = 16'b1010100100100101;
//			RedPixels[10] = 16'b1101100100100100;
//			RedPixels[11] = 16'b1000101110100101;
			
			RedPixels[4]  = 16'b1010010111010001;
			RedPixels[5]  = 16'b1010110010010001;
			RedPixels[6]  = 16'b1010110010010001;
			RedPixels[7]  = 16'b1011010010010101;
			RedPixels[8]  = 16'b1011010010010101;
			RedPixels[9]  = 16'b1010010010010101;
			RedPixels[10] = 16'b0010010010011011;
			RedPixels[11] = 16'b1010010111010001;
			
			GrnPixels = RedPixels;
			BluPixels = RedPixels;
		end
		  
		else begin
			RedPixels = '0;
			GrnPixels = '0;
			BluPixels = '0;
			
			// target position (R11-13) = white
			RedPixels[11] = 16'b1111111111111111;
			GrnPixels[11] = 16'b1111111111111111;
			BluPixels[11] = 16'b1111111111111111;
			RedPixels[12] = 16'b1111111111111111;
			GrnPixels[12] = 16'b1111111111111111;
			BluPixels[12] = 16'b1111111111111111;
			RedPixels[13] = 16'b1111111111111111;
			GrnPixels[13] = 16'b1111111111111111;
			BluPixels[13] = 16'b1111111111111111;
			
			
			// bank0 = red
			for (int i = 0; i < 16; i++) begin
				if (redPos[i]) begin
					RedPixels[i][3:0] = 4'b1111;
					GrnPixels[i][3:0] = 4'b0000;
					BluPixels[i][3:0] = 4'b0000;
				end
			end
			
			
			// bank1 = green
			for (int i = 0; i < 16; i++) begin
				if (grnPos[i]) begin
					RedPixels[i][7:4] = 4'b0000;
					GrnPixels[i][7:4] = 4'b1111;
					BluPixels[i][7:4] = 4'b0000;
				end
			end
			
			
			// bank2 = blue
			for (int i = 0; i < 16; i++) begin
				if (bluePos[i]) begin
					RedPixels[i][11:8] = 4'b0000;
					GrnPixels[i][11:8] = 4'b0000;
					BluPixels[i][11:8] = 4'b1111;
				end
			end

			
			// bank3 = yellow
			for (int i = 0; i < 16; i++) begin
				if (yelPos[i]) begin
					RedPixels[i][15:12] = 4'b1111;
					GrnPixels[i][15:12] = 4'b1111;
					BluPixels[i][15:12] = 4'b0000;
				end
			end
			
		end
	end
endmodule
		  	  