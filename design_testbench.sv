module design_tb;

reg tb_clk;
reg tb_reset;
reg tb_enable;
reg [3:0] tb_count;

up_counter_10 dut(.clk(tb_clk),
		   .reset(tb_reset),
                   .enable(tb_enable),
                   .count(tb_count));
always #10 tb_clk=~tb_clk;


initial
  begin
    tb_clk=1'b0;
     tb_reset=1'b0;
#10;
tb_reset=1'b1;
tb_enable=1'b0;
#100;
tb_enable=1'b1;
#100;
#100;
#100;
$finish();
   end




endmodule
