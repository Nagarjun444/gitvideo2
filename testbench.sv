module tb_fsm ();


logic tb_clk=1'b0;
logic tb_rst;
logic tb_din;

 logic tb_fsm_out;


///----integartion DUT
fsm_1010  dut_fsm(.clk(tb_clk),
                  .rst(tb_rst),
                  .din(tb_din),
                  .fsm_out(tb_fsm_out));


///clock generation

always 
begin
  forever #10 tb_clk=~tb_clk;
end


initial
 begin
   tb_rst=1'b0;
   #20;
   tb_rst =1'b1;
   #40;
   tb_din=1'b0;
  #10;
  tb_din=1'b1;
     #10;
  tb_din=1'b0;
#10;
  tb_din=1'b1;
#10;
  tb_din=1'b0;
#10;
  tb_din=1'b1;
#10;
  tb_din=1'b1;
    #10;
  tb_din=1'b1;
#10;
  tb_din=1'b0;
#10;
  tb_din=1'b1;
#10;
  tb_din=1'b0;


#100;

$finish();



  end




endmodule

