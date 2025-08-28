module tb;
 int array[9] = '{4,7,2,5,7,1,6,3,1};

int res[$];

initial
  begin
  res=array.min();
  $display("min :%p",res);
  end



endmodule
