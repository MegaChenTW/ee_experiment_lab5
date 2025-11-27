module led_decoder(
    input [7:0] din,      // 8-bit Input Variable 'x'
    output [13:0] dout    // 14-bit Output (Common Anode)
);

    // --- 1. Linear Transformation (y = -0.3811x + 70.191) ---
    reg [7:0] value_to_display; // This is 'y'
    reg signed [15:0] calc;     // High precision container for calculation

    always @(*) begin
        // Formula: (70.191 * 256) - (x * 0.3811 * 256)
        // We use integer constants: 17969 and 98
        calc = 17969 - (din * 98);

        // Logic to handle negative results or underflow
        if (calc < 0) 
            value_to_display = 8'd0; // Clamp to 0 if result is negative
        else
            value_to_display = calc[15:8]; // Divide by 256 by taking upper 8 bits
    end

    // --- 2. Hex Decoding Function (Common Anode 0=ON) ---
    function [6:0] segment_logic;
        input [3:0] val;
        begin
            case (val)
                //                         gfedcba
                4'h0: segment_logic = 7'b1000000; // 0
                4'h1: segment_logic = 7'b1111001; // 1
                4'h2: segment_logic = 7'b0100100; // 2
                4'h3: segment_logic = 7'b0110000; // 3
                4'h4: segment_logic = 7'b0011001; // 4
                4'h5: segment_logic = 7'b0010010; // 5
                4'h6: segment_logic = 7'b0000010; // 6
                4'h7: segment_logic = 7'b1111000; // 7
                4'h8: segment_logic = 7'b0000000; // 8
                4'h9: segment_logic = 7'b0010000; // 9
                4'hA: segment_logic = 7'b0001000; // A
                4'hB: segment_logic = 7'b0000011; // b
                4'hC: segment_logic = 7'b1000110; // C
                4'hD: segment_logic = 7'b0100001; // d
                4'hE: segment_logic = 7'b0000110; // E
                4'hF: segment_logic = 7'b0001110; // F
                default: segment_logic = 7'b1111111; // Off
            endcase
        end
    endfunction

    // --- 3. Output Assignments ---
    // We connect the TRANSFORMED value (value_to_display) to the segments
    
    // Left Digit (Upper nibble of y)
    assign dout[13:7] = segment_logic(value_to_display[7:4]); 
    
    // Right Digit (Lower nibble of y)
    assign dout[6:0]  = segment_logic(value_to_display[3:0]);

endmodule