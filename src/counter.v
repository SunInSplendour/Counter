module counter (
  input wire clk,
  input wire rst,
  input wire ena,

  output reg [7:0] cnt
);

always @(posedge clk)
  if(rst)      cnt <= 0;
  else if(ena) cnt <= cnt + 1;

  
endmodule