///find sequence of 1010

//verilog -->input datatype wire o/p-->reg
//sv--> logic

module fsm_1010 (clk,rst,din,fsm_out);

input logic clk;
input logic rst;
input logic din;

output logic fsm_out;


//parameter --->is nothing but reg -->by default the width will 32 bits
parameter IDLE=4'h1;
parameter S1=4'h2;
parameter S2=4'h3;
parameter S3=4'h4;


reg [31:0] present_state;
reg [31:0] next_state;


///what is = blocking <=non blocking
//what is FF is Latch
//----------------------------------------------------
always@(posedge clk or negedge rst)
 begin
   if(rst==0)
    begin
     present_state<=IDLE;
    end
  else
   begin
    present_state<=  next_state;
   end
 end

////----------------------------------------------------------
always@(din,  present_state)
 begin
   case(present_state )
     IDLE: begin    
		if(din == 0)
                 begin
                   present_state=IDLE;
                 end
               else
                 begin
		   next_state=S1 ;
                 end
           end
      S1: begin
	       if(din == 0)
                 begin
                  next_state=S2 ;
                 end
               else
                 begin
		    present_state=S1 ;
                 end

          end
	S2: begin
	     if(din==0)
                 begin
                   present_state=S2;
                   
                 end
               else
                 begin
		  next_state=S3; 
                 end

            end
	S3: begin
               	if(din ==0 )
                 begin
                   next_state=S2;  
                 end
               else
                 begin
		   next_state=S1; 
                 end

            end
        default: begin
                 next_state = IDLE;
                 end


   endcase
  end

assign fsm_out = (present_state==S3) && (din==0)? 1:0;
   //    y=s?1:0
     






endmodule

