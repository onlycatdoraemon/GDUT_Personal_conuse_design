// HC194.v
module HC194(MR_N,S,Clk,DSR,DSL,D,Q);
input MR_N,Clk,DSR,DSL;
input [1:0]S;
input [3:0]D;
output reg[3:0]Q;

always@(posedge Clk)
    begin
            if(MR_N==1)
                case(S)
                    2'b00:Q<=Q;
                    2'b01:Q<={Q[2:0],DSR};
                    2'b10:Q<={DSL,Q[3:1]};
                    2'b11:Q<=D;
                    default:Q<=Q;
                endcase
            else
                Q<=4'b0000;
    end
endmodule