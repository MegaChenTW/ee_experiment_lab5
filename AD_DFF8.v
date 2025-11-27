module AD_DFF8(clk_50k,data_in,en,data_out);

input clk_50k,en;                     //輸入為clk_50與en
input [7:0] data_in;                  //輸入為8位元的 data_in
output reg [7:0] data_out;            //輸出為8位元的 data_out

always @ (posedge clk_50k)           
	begin
		if (en == 1)                  
			data_out <= data_in;     
		else
			data_out <= data_out;   
	end
endmodule
