module LED_test #(
    parameter ColorMode = 0 
) (
    input  logic CLK, 
	 input  logic RST,
    input  logic [3:0] KEY,
    output logic [15:0][15:0] RedPixels,
    output logic [15:0][15:0] GrnPixels,
    output logic [15:0][15:0] BluPixels 
);

    always_comb begin
        // KEY0 - RESET
        if (RST) begin
            RedPixels = '0;
            GrnPixels = '0;
            BluPixels = '0;
        end

        // KEY1 - 'W' LOGO
        else if (~KEY[1]) begin            
            RedPixels = '1;

            BluPixels[0]  = 16'b1110000000000111;
            BluPixels[1]  = 16'b1110000000000111;
            BluPixels[2]  = 16'b1110000000000111;
            BluPixels[3]  = 16'b1110000000000111;
            BluPixels[4]  = 16'b0111000000001110;
            BluPixels[5]  = 16'b0111000000001110;
            BluPixels[6]  = 16'b0111000000001110;
            BluPixels[7]  = 16'b0111000000001110;
            BluPixels[8]  = 16'b0011100110011100;
            BluPixels[9]  = 16'b0011100110011100;
            BluPixels[10] = 16'b0011101111011100;
            BluPixels[11] = 16'b0011101111011100;
            BluPixels[12] = 16'b0001111001111000;
            BluPixels[13] = 16'b0001111001111000;
            BluPixels[14] = 16'b0000110000110000;
            BluPixels[15] = 16'b0000110000110000;

            GrnPixels = ~BluPixels;
        end

        // KEY2 - HUSKY
        else if (~KEY[2]) begin
            RedPixels[0]  = 16'b0000000000000000;
            RedPixels[1]  = 16'b0001000000001000;
            RedPixels[2]  = 16'b0011100000011100;
            RedPixels[3]  = 16'b0011100000011100;
            RedPixels[4]  = 16'b0011001111001100;
            RedPixels[5]  = 16'b0010011111100100;
            RedPixels[6]  = 16'b0000111111110000;
            RedPixels[7]  = 16'b0001100110011000;
            RedPixels[8]  = 16'b0011100110011100;
            RedPixels[9]  = 16'b0011111111111100;
            RedPixels[10] = 16'b0111111001111110;
            RedPixels[11] = 16'b0111011001101110;
            RedPixels[12] = 16'b0011001111001100;
            RedPixels[13] = 16'b0001100110011000;
            RedPixels[14] = 16'b0001111001111000;
            RedPixels[15] = 16'b0000111111110000;

            GrnPixels[0]  = 16'b1100111111110011;
            GrnPixels[1]  = 16'b1101011111101011;
            GrnPixels[2]  = 16'b1010101111010101;
            GrnPixels[3]  = 16'b1010000000000101;
            GrnPixels[4]  = 16'b1010001111000101;
            GrnPixels[5]  = 16'b1010011111100101;
            GrnPixels[6]  = 16'b1100111111110011;
            GrnPixels[7]  = 16'b1001100110011001;
            GrnPixels[8]  = 16'b1011100110011101;
            GrnPixels[9]  = 16'b0011111111111100;
            GrnPixels[10] = 16'b0111111001111110;
            GrnPixels[11] = 16'b0111011001101110;
            GrnPixels[12] = 16'b1011001001001101;
            GrnPixels[13] = 16'b1001100000011001;
            GrnPixels[14] = 16'b1100111001110011;
            GrnPixels[15] = 16'b1100000110000011;

            BluPixels[0]  = 16'b1100111111110011;
            BluPixels[1]  = 16'b1101011111101011;
            BluPixels[2]  = 16'b1011101111011101;
            BluPixels[3]  = 16'b1011100000011101;
            BluPixels[4]  = 16'b1011001111001101;
            BluPixels[5]  = 16'b1010011111100101;
            BluPixels[6]  = 16'b1100111111110011;
            BluPixels[7]  = 16'b1001110111011001;
            BluPixels[8]  = 16'b1011111111111101;
            BluPixels[9]  = 16'b0011111111111100;
            BluPixels[10] = 16'b0111111001111110;
            BluPixels[11] = 16'b0111011001101110;
            BluPixels[12] = 16'b1011001111001101;
            BluPixels[13] = 16'b1001100110011001;
            BluPixels[14] = 16'b1100111001110011;
            BluPixels[15] = 16'b1100000000000011;
        end

        // KEY3 - 'THE MOUNTAIN IS OUT'
        else if (~KEY[3]) begin 
            RedPixels[0]  = 16'b0000000000000000;
            RedPixels[1]  = 16'b0000000000000000;
            RedPixels[2]  = 16'b0000001100000000;
            RedPixels[3]  = 16'b0000111110000000;
            RedPixels[4]  = 16'b0011111111000000;
            RedPixels[5]  = 16'b0111111111110000;
            RedPixels[6]  = 16'b1111111111111100;
            RedPixels[7]  = 16'b1111111111111110;
            RedPixels[8]  = 16'b1111111111111111;
            RedPixels[9]  = 16'b1111111111111111;
            RedPixels[10] = 16'b1011111111111111;
            RedPixels[11] = 16'b0001001110111101;
            RedPixels[12] = 16'b0100100000001000;
            RedPixels[13] = 16'b0000000000010001;
            RedPixels[14] = 16'b1000001000000000;
            RedPixels[15] = 16'b0001000001000100;

            GrnPixels[0]  = 16'b0000000000000000;
            GrnPixels[1]  = 16'b0000000000000000;
            GrnPixels[2]  = 16'b0000001100000000;
            GrnPixels[3]  = 16'b0000111110000000;
            GrnPixels[4]  = 16'b0011011011000000;
            GrnPixels[5]  = 16'b0110010010110000;
            GrnPixels[6]  = 16'b0010100100101100;
            GrnPixels[7]  = 16'b0001001101000110;
            GrnPixels[8]  = 16'b0011011010011101;
            GrnPixels[9]  = 16'b0100000000010000;
            GrnPixels[10] = 16'b0100000000000000;
            GrnPixels[11] = 16'b1110110011000010;
            GrnPixels[12] = 16'b1111111111110111;
            GrnPixels[13] = 16'b1111111111111111;
            GrnPixels[14] = 16'b1111111111111111;
            GrnPixels[15] = 16'b1111111111111111;

            BluPixels[0]  = 16'b1111111111111111;
            BluPixels[1]  = 16'b1111111111111111;
            BluPixels[2]  = 16'b1111111111111111;
            BluPixels[3]  = 16'b1111111111111111;
            BluPixels[4]  = 16'b1111111111111111;
            BluPixels[5]  = 16'b1111111111111111;
            BluPixels[6]  = 16'b1111111111111111;
            BluPixels[7]  = 16'b1111111111111111;
            BluPixels[8]  = 16'b1111111111111111;
            BluPixels[9]  = 16'b0111111111111111;
            BluPixels[10] = 16'b0001101110111101;
            BluPixels[11] = 16'b0100100101011000;
            BluPixels[12] = 16'b0010010010010001;
            BluPixels[13] = 16'b1000101000100010;
            BluPixels[14] = 16'b0101010101010101;
            BluPixels[15] = 16'b1010001010101000;
        end

        // DEFAULT - COLOR PATTERN
        else begin
            RedPixels[0]  = 16'b1111111110000000;
            RedPixels[1]  = 16'b1111111100000000;
            RedPixels[2]  = 16'b1111000000000000;
            RedPixels[3]  = 16'b1111100000000000;
            RedPixels[4]  = 16'b1111110000000000;
            RedPixels[5]  = 16'b1111111000000000;
            RedPixels[6]  = 16'b1111111100000000;
            RedPixels[7]  = 16'b1111111110000000;
            RedPixels[8]  = 16'b1011111111000000;
            RedPixels[9]  = 16'b0011111111100000;
            RedPixels[10] = 16'b0011111111110000;
            RedPixels[11] = 16'b0011111111111000;
            RedPixels[12] = 16'b0011111111111100;
            RedPixels[13] = 16'b0011111111111100;
            RedPixels[14] = 16'b0000000000000000;
            RedPixels[15] = 16'b0000000000000000;

            GrnPixels[0]  = 16'b0000000000000000;
            GrnPixels[1]  = 16'b0000000000000000;
            GrnPixels[2]  = 16'b0011111111111100;
            GrnPixels[3]  = 16'b0011111111111100;
            GrnPixels[4]  = 16'b0001111111111100;
            GrnPixels[5]  = 16'b0000111111111100;
            GrnPixels[6]  = 16'b0000011111111100;
            GrnPixels[7]  = 16'b0000001111111101;
            GrnPixels[8]  = 16'b0000000111111111;
            GrnPixels[9]  = 16'b0000000011111111;
            GrnPixels[10] = 16'b0000000001111111;
            GrnPixels[11] = 16'b0000000000111111;
            GrnPixels[12] = 16'b0000000000011111;
            GrnPixels[13] = 16'b0000000000001111;
            GrnPixels[14] = 16'b0000000011111111;
            GrnPixels[15] = 16'b0000000111111111;

            BluPixels[0]  = 16'b0000000001111111; 
            BluPixels[1]  = 16'b0000000011111111;
            BluPixels[2]  = 16'b0000111111111111;
            BluPixels[3]  = 16'b0000011111111111;
            BluPixels[4]  = 16'b0010001111111111;
            BluPixels[5]  = 16'b0011000111111111;
            BluPixels[6]  = 16'b0011100011111111;
            BluPixels[7]  = 16'b0011110111111110;
            BluPixels[8]  = 16'b0111111110111100;
            BluPixels[9]  = 16'b1111111100011100;
            BluPixels[10] = 16'b1111111110001100;
            BluPixels[11] = 16'b1111111111000100;
            BluPixels[12] = 16'b1111111111100000;
            BluPixels[13] = 16'b1111111111110000;
            BluPixels[14] = 16'b1111111100000000;
            BluPixels[15] = 16'b1111111000000000;
        end
    end

endmodule