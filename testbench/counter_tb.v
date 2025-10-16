module counter_tb;

  //Ports
  reg  clk;
  reg  rst;
  reg  ena;
  wire [7:0] cnt;

  counter  counter_inst (
    .clk(clk),
    .rst(rst),
    .ena(ena),
    .cnt(cnt)
  );

  always #5  clk = ! clk ;

  initial begin
    clk = 0;
    rst = 1;
    ena = 0;

    #100;
    rst = 0;

    #100;
    ena = 1;

    #300;
    ena = 0;

    #100;
    rst = 1;


  end

endmodule