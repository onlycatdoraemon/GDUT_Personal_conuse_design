
module HC161( MR_N,Clk,CEP,CET,PE_N,D,Q,TC );
input MR_N,Clk,CEP,CET,PE_N;
input [3:0]D;
output [3:0]Q,TC;
reg [3:0]Q,TC;
always@(posedge Clk)
    begin
        if(~MR_N)
            begin
                Q<=4'b0000;
                TC<=0;
            end
        else if(~PE_N)
            Q<=D;
        else
            casex({CEP,CET})
                2'b11:begin Q<=Q+1;TC<=(Q==4'b1111); end
                2'b0x:Q<=Q;
                2'bx0:begin Q<=Q;TC<=0; end
            endcase
    end
endmodule

