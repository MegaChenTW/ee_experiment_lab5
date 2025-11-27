module DFF8(clk_10,cstate,nstate);

input clk_10;                           //輸入為clk_10
input [7:0] nstate;                     //輸入為8位元nstate
output reg [7:0] cstate;                //輸出為8位元cstate
always @ (posedge clk_10)               //在clk_10正緣觸發時動作
	begin
		cstate <= nstate;                // nstate的值存入cstate
	end
endmodule
