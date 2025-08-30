///////////////////////////////////////////////////////////
module mealymoore(reset,clk,d_in,d_out_mealy,d_out_moore);
input reset,clk;
input[1:0]d_in;
output wire [2:0]d_out_mealy,d_out_moore;

vend_mealy_reg tbmi1(reset,clk,d_in,d_out_mealy);
vend_moore_reg tbmo2(reset,clk,d_in,d_out_moore);

endmodule

///////////////////////////////////////////////////////////                             
///////////////////////////////////////////////////////////
module vend_mealy_reg(Reset,Clk,D_in,D_out_mealy);
input Clk,Reset;
input[1:0]D_in;
output reg[2:0]D_out_mealy;
reg[3:0] current_state, next_state;

parameter S0=4'b0001, S1=4'b0010, S2=4'b0100, S3=4'b1000; 

always @(posedge Clk or posedge Reset)
      begin
       if (Reset)
           current_state <=S0;
       else
           current_state <=next_state;
      end

always @(current_state or D_in)
      begin
           case(current_state)
            S0:begin
                 if(D_in[1]&D_in[0]) 
                   next_state<=S3; 
                 else if(D_in[1]) 
                   next_state<=S2; 
                 else if(D_in[0]) 
                   next_state<=S1;
                 else 
                   next_state<=S0;
               end
           S1:begin
                 if(D_in[1]&D_in[0]) 
                  next_state<=S0; 
                 else if(D_in[1]) 
                  next_state<=S3; 
                 else if(D_in[0]) 
                  next_state<=S2;
                 else
                  next_state<=S1;
             end
           S2:begin
                 if(D_in[1])
                   next_state<=S0;
                 else if(D_in[0])
                   next_state<=S3;
                 else
                   next_state<=S2;
              end
           S3:begin
               if(D_in[0]|D_in[1])
                 next_state<=S0;
               else
                 next_state<=S3;
              end
           default:next_state<=S0;
           endcase
      end

always @(current_state or D_in)
D_out_mealy[2] = (((current_state == S2) && (D_in[1] == 1)) || ((current_state == S3) && ((D_in[0] | D_in[1]) == 1)) || ((current_state == S1) && ((D_in[0] && D_in[1]) == 1)));

always @(posedge Clk or posedge Reset)
     begin
          if(Reset)
           D_out_mealy[1]=0;
          else
           D_out_mealy[1] = (((current_state == S2) && (D_in[1] == 1)) || ((current_state == S3) && ((D_in[0] | D_in[1]) == 1)) || ((current_state == S1) && ((D_in[0] && D_in[1]) == 1)));
     end

always @(posedge Clk or posedge Reset)
     begin
         if(Reset)
          D_out_mealy[0]=0;
         else
          D_out_mealy[0] = (((next_state == S2) && (D_in[1] == 1)) || ((next_state == S3) && ((D_in[0] | D_in[1]) == 1)) || ((next_state == S1) && ((D_in[0] && D_in[1]) == 1)));
     end
endmodule

///////////////////////////////////////////////////////////                             
///////////////////////////////////////////////////////////
module vend_moore_reg(Reset,Clk,D_in,D_out_moore);
input Clk,Reset;
input[1:0]D_in;
output reg[2:0]D_out_moore;
reg[4:0]current_state,next_state;
parameter S0=5'b00001,S1=5'b00010,S2=5'b00100,S3=5'b01000,S4=5'b10000;

always @(posedge Clk or posedge Reset)
    begin
         if(Reset)
            current_state<=S0;
         else
            current_state<=next_state;
    end

always @(current_state or D_in)
    begin
         case(current_state)
              S0:begin
               if(D_in[1]&D_in[0])
                next_state<=S3;
               else if(D_in[1])
                next_state<=S2;
               else if(D_in[0])
                next_state<=S1;
               else
                next_state<=S0;
              end
              S1:begin
               if(D_in[1]&D_in[0])
                next_state<=S4;
               else if (D_in[1])
                next_state<=S3;
                else if(D_in[0])
                next_state<=S2;
               else
                next_state<=S1;
              end
              S2:begin
               if(D_in[1])
                next_state<=S4;
               else if(D_in[0])
                next_state<=S3;
               else
                next_state<=S2;
              end
              S3:begin
               if (D_in[0]|D_in[1])
                next_state<=S4;
               else
                next_state<=S3;
              end
              S4:begin
               next_state<=S0;
              end
              default:next_state<=S0;
         endcase
    end

always @(current_state)
D_out_moore[0]=(current_state==S4); 

always @(posedge Clk or posedge Reset)
    begin
         if(Reset)
          D_out_moore[1]=0;
         else
          D_out_moore[1]=(current_state==S4);
    end

always @(posedge Clk or posedge Reset)
    begin
         if(Reset)
          D_out_moore[2]=0;
         else
         D_out_moore[2]=(next_state==S4);
    end

endmodule         

