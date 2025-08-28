`timescale 1ns/1ps

module up_counter_10 (clk,reset,enable,count);

input clk,reset,enable;
output reg [3:0] count;


//en-->0 count-->0
//
always@(posedge clk or negedge reset)
 begin
    if(!reset)
     begin
       count<=4'b0;
     end
    else
     begin
       if(enable==0)
        begin
         count<=4'b0;
        end       
      else
        begin
         if(count == 4'd10)
          begin
           count<=4'b0;
          end
         else
           begin
            // counter<=counter;
            count<=count+1'b1;

           end
        end
     end
  end
endmodule
