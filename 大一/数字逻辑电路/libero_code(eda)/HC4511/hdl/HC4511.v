// HC4511.v
module HC4511(LE,BI_N,LT_N,D,L);
    input LE,BI_N,LT_N;
    input[3:0] D;
    output reg[6:0]L;
always @(D or LE or BI_N or LT_N)
    begin
        if(LE==0&&BI_N==1&&LT_N==1)
            begin
              case(D[3:0])
                4'b0000:L=7'b111_1110;
                4'b0001:L=7'b011_0000;
                4'b0010:L=7'b110_1101;
                4'b0011:L=7'b111_1001;
                4'b0100:L=7'b011_0011;
                4'b0101:L=7'b101_1011;
                4'b0110:L=7'b001_1111;
                4'b0111:L=7'b111_0000;
                4'b1000:L=7'b111_1111;
                4'b1011:L=7'b111_1011;
                default L=7'b000_0000;
              endcase
            end
        else if(LT_N==0)L=7'b111_1111;
        else if(BI_N==0&&LT_N==1)L=7'b000_0000;
        else L<=L;
    end
endmodule