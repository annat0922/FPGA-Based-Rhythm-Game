// Top-level module that defines the I/Os for the DE1-SoC board.
module DE1_SoC (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, SW, LEDR, GPIO_1, RST, CLOCK_50);
    output logic [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
    output logic [9:0]  LEDR;
    input  logic [3:0]  KEY;
    input  logic [9:0]  SW;
    output logic [35:0] GPIO_1;
	 output logic RST;
    input logic CLOCK_50;

    // Turn off HEX displays
    assign HEX2 = '1;
    assign HEX3 = '1;
    assign HEX4 = '1;
    assign HEX5 = '1;
   
    /* System base clock: Set to 97.7 kHz (50 MHz / 2**(8+1)).
    ========================================================================== */
    logic [31:0] clk;
    logic SYSTEM_CLOCK;
	 logic gameClk;
	  
    clock_divider divider (.clock(CLOCK_50), .divided_clocks(clk));
     
    assign SYSTEM_CLOCK = clk[7]; // 97.7 kHz clock signal
	
	 always_comb begin
		if (SW[0])
			gameClk = clk[23]; // easy
			
		else if (SW[1])
			gameClk = clk[21]; // medium
			
		else if (SW[2])
			gameClk = clk[20]; // hard
		
		else
			gameClk = clk[23]; // default to easy mode
	 end
   
    /* If you notice flickering, set SYSTEM_CLOCK faster.
       However, this may reduce the brightness of the LED board. */
	 
	 
	 // instantiate each bank
	 logic [15:0] redPos, bluePos, grnPos, yelPos;
	 logic [3:0] hit, partialHit, miss;
	 logic S0, S1, S2, S3; // start signal for each bank
	 logic P0, P1, P2, P3; // button press for each bank (kinda like R and L in lab 6)
	 
	 // bank0 = red
	 lightBank bank0 (.clk(gameClk), .reset(RST), .S(S0), .P(P0), .pos(redPos), .hit(hit[0]), .partialHit(partialHit[0]), .miss(miss[0]));
	 // bank1 = green
	 lightBank bank1 (.clk(gameClk), .reset(RST), .S(S1), .P(P1), .pos(grnPos), .hit(hit[1]), .partialHit(partialHit[1]), .miss(miss[1])); 
	 // bank2 = blue
	 lightBank bank2 (.clk(gameClk), .reset(RST), .S(S2), .P(P2), .pos(bluePos), .hit(hit[2]), .partialHit(partialHit[2]), .miss(miss[2]));
	 // bank3 = yellow
	 lightBank bank3 (.clk(gameClk), .reset(RST), .S(S3), .P(P3), .pos(yelPos), .hit(hit[3]), .partialHit(partialHit[3]), .miss(miss[3]));
	 
	 //modelsim
	 // bank0 = red
//	 lightBank bank0 (.clk(CLOCK_50), .reset(RST), .S(S0), .P(P0), .pos(redPos), .hit(hit[0]), .partialHit(partialHit[0]), .miss(miss[0]));
//	 // bank1 = green
//	 lightBank bank1 (.clk(CLOCK_50), .reset(RST), .S(S1), .P(P1), .pos(grnPos), .hit(hit[1]), .partialHit(partialHit[1]), .miss(miss[1])); 
//	 // bank2 = blue
//	 lightBank bank2 (.clk(CLOCK_50), .reset(RST), .S(S2), .P(P2), .pos(bluePos), .hit(hit[2]), .partialHit(partialHit[2]), .miss(miss[2]));
//	 // bank3 = yellow
//	 lightBank bank3 (.clk(CLOCK_50), .reset(RST), .S(S3), .P(P3), .pos(yelPos), .hit(hit[3]), .partialHit(partialHit[3]), .miss(miss[3]));
//	 
	 
	 
	 
	 // Set up FSM inputs and outputs for userInput.	
	logic [3:0]P; // 4-bits for key0-3
	assign P = KEY[3:0];	// input is KEY[3] & KEY[0]
	
	
	// 2 dffs per input 
	logic [1:0] P0_sync, P1_sync, P2_sync, P3_sync;
	always_ff @(posedge CLOCK_50) begin	
		//DFFS for KEY[0]
		P0_sync[0] <= P[0]; // first dff: input is key0 button press
		P0_sync[1] <= P0_sync[0]; // second dff: captures val of first dff
		
		// DFFs for KEY[1]
		P1_sync[0] <= P[1]; // first dff: input is key0 button press
		P1_sync[1] <= P1_sync[0]; // second dff: captures val of first dff
		
		// DFFs for KEY[2]
		P2_sync[0] <= P[2]; // first dff: input is key0 button press
		P2_sync[1] <= P2_sync[0]; // second dff: captures val of first dff
		
		//DFFS for KEY[3]
		P3_sync[0] <= P[3]; //first dff: input is key3 button press
		P3_sync[1] <= P3_sync[0]; // second dff: input is first dff
	end
	
	
	userInput u0 (.clk(gameClk), .reset(RST), .P(~P0_sync[1]), .out(P3)); // invert input bc board is active low and i want press = 1
	userInput u1 (.clk(gameClk), .reset(RST), .P(~P1_sync[1]), .out(P2));
	userInput u2 (.clk(gameClk), .reset(RST), .P(~P2_sync[1]), .out(P1));
	userInput u3 (.clk(gameClk), .reset(RST), .P(~P3_sync[1]), .out(P0));
	
	//modelsim
//	userInput u0 (.clk(CLOCK_50), .reset(RST), .P(~P0_sync[1]), .out(P3)); // invert input bc board is active low and i want press = 1
//	userInput u1 (.clk(CLOCK_50), .reset(RST), .P(~P1_sync[1]), .out(P2));
//	userInput u2 (.clk(CLOCK_50), .reset(RST), .P(~P2_sync[1]), .out(P1));
//	userInput u3 (.clk(CLOCK_50), .reset(RST), .P(~P3_sync[1]), .out(P0));
//	 
	 
	 // connect the lfsr to each bank
	 logic [3:0] lfsrOut; // 4-bits, each bit represents 1 bank. ex: 1001 means bank3 and bank0 move
	 LFSR randGen (.clk(CLOCK_50), .reset(RST), .out(lfsrOut));
	 
	 //modelsim
	 //LFSR #(.timer(20)) randGen (.clk(CLOCK_50), .reset(RST), .out(lfsrOut));
	 
	 assign S0 = lfsrOut[0];
	 assign S1 = lfsrOut[1];
	 assign S2 = lfsrOut[2];
	 assign S3 = lfsrOut[3];
	 
	 
	 // connect scoreCounter
	 logic [3:0] score;
	 scoreCounter counter (.clk(gameClk), .reset(RST), .hit, .partialHit, .miss, .score);
	 
	 //modelsim
	 //scoreCounter counter (.clk(CLOCK_50), .reset(RST), .hit, .partialHit, .miss, .score);
	 
	 // stop the game when player reaches 15 pts to display win screen
	 logic gameWon;
	 // dff bc we want game to remember that player won even if score changes afterward
	 // tried to just do this before: assign gameWon = (score == 4'd15) but msg would disappear
	 // if score dropped below 15
	 always_ff @(posedge CLOCK_50) begin 
		if (RST)
			gameWon <= 0;
		else if (score == 4'd15)
			gameWon <= 1;
	 end
	 
	 // display score on hex0 and hex1
	 logic [3:0] ones, tens;
	 assign ones = score % 10; // gives remainder bc of the modulo
	 assign tens = score / 10; // gives no remainder
	 seg7 display1 (.bcd(ones), .invertLEDS(HEX0)); 
	 seg7 display2 (.bcd(tens), .invertLEDS(HEX1));
	
	 
	
	 
	 
    /* LED board driver: 16 x 16 arrays representing each LED color.
    ========================================================================== */
    logic [15:0][15:0]RedPixels; 
    logic [15:0][15:0]GrnPixels;
    logic [15:0][15:0]BluPixels;
	 
    // Reset - toggle this on startup
    assign RST = SW[9];
   
    /* Master Color Mode: Change this value to switch between Red/Green (0) and RGB (1).
       Both the Driver and test will adjust based on this parameter.
    ========================================================================== */
    localparam BOARD_COLOR_MODE = 1;
   
    /* Standard LED Driver instantiation - set once and 'forget it'. 
       See LED_Driver.sv for more info. Do not modify unless you know what you are doing! 
       Remember, changing parameters in this top-level overwrite that of LED_Driver.sv
    ========================================================================== */
    LEDDriver #(
        .FREQDIV(0), 
        .ColorMode(BOARD_COLOR_MODE) 
    ) Driver (
        .CLK(SYSTEM_CLOCK), 
        .RST(RST), 
        .EnableCount(1'b1), 
        .RedPixels(RedPixels), 
        .GrnPixels(GrnPixels), 
        .BluPixels(BluPixels),
        .GPIO_1(GPIO_1)
    );
   
    /* LED board test submodule - paints the board with a static pattern.
       Replace with your own code driving the LEDs.
      
       KEY0    : Reset		
       KEY1    : 'W' Logo
       KEY2    : Husky
       KEY3    : 'The Mountain is Out'
       Default : Color Pattern
    ========================================================================== */
    gameDisplay #(
        .ColorMode(BOARD_COLOR_MODE)
    ) test (
        .CLK(SYSTEM_CLOCK),
        .KEY(KEY),
		  .RST(RST),
		  .gameWon(gameWon),
		  .redPos(redPos),
		  .grnPos(grnPos),
		  .bluePos(bluePos),
		  .yelPos(yelPos),
        .RedPixels(RedPixels), 
        .GrnPixels(GrnPixels), 
        .BluPixels(BluPixels)
   );

endmodule

module DE1_SoC_testbench();
	logic [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	logic [9:0]  LEDR;
	logic [3:0]  KEY; // input
	logic [9:0]  SW; // input
	logic [35:0] GPIO_1;
	logic RST;
	logic CLOCK_50;
	
	DE1_SoC dut (.HEX0, .HEX1, .HEX2, .HEX3, .HEX4, .HEX5, .LEDR, .KEY, .SW, .GPIO_1, .RST, .CLOCK_50);
	
	// Set up a simulated clock.	
	parameter CLOCK_PERIOD=100;	
	initial begin	
		CLOCK_50 <= 0;	
		forever #(CLOCK_PERIOD/2) CLOCK_50 <= ~CLOCK_50;	// Forever toggle the clock
	end	

		
	// Test the design.
	initial begin
		KEY <= 4'b1111; SW <= 10'd0; // buttons are active low so 1 = not pressed
		SW[9] <= 1; 		repeat(2) @(posedge CLOCK_50); // Always reset FSMs at start	
		SW[9] <= 0; 		repeat(2) @(posedge CLOCK_50);
		
		// test red button (KEY[3])
		KEY[3] <= 0;		repeat(10) @(posedge CLOCK_50); // press key3 for 10 cycles
		KEY[3] <= 1;		repeat(10) @(posedge CLOCK_50); // release
		
		// test green button (KEY[2])
		KEY[2] <= 0;		repeat(10) @(posedge CLOCK_50); // press key2 for 10 cycles
		KEY[2] <= 1;		repeat(10) @(posedge CLOCK_50); // release
		
		// test blue button (KEY[1])
		KEY[1] <= 0;		repeat(10) @(posedge CLOCK_50); // press key1 for 10 cycles
		KEY[1] <= 1;		repeat(10) @(posedge CLOCK_50); // release
		
		// test yellow button (KEY[0])
		KEY[0] <= 0;		repeat(10) @(posedge CLOCK_50); // press key0 for 10 cycles
		KEY[0] <= 1;		repeat(10) @(posedge CLOCK_50); // release
		
		$stop; // End the simulation.
	end
endmodule

