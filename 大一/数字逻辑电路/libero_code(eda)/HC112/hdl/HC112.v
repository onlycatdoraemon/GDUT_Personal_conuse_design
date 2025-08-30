// HC112.v
module HC112(S_N1,S_N2,R_N1,R_N2,Clk1,Clk2,J1,J2,K1,K2,Q1,Q2,Q_N1,Q_N2);
input S_N1,S_N2,R_N1,R_N2,Clk1,Clk2,J1,J2,K1,K2;
output reg Q1,Q2;
output wire Q_N1,Q_N2;

assign Q_N1=~Q1;
assign Q_N2=~Q2;

always@(negedge Clk1)
    begin
        if(S_N1==0&&R_N1==1)
            Q1<=1;
        else if(S_N1==1&&R_N1==0)
            Q1<=0;
        else if(S_N1==0&&R_N1==0)
            Q1<=1;
        else
            case({J1,K1})
              2'b00:Q1<=Q1;
              2'b10:Q1<=0;
              2'b01:Q1<=1;
              2'b11:Q1<=~Q1;
            endcase
    end

always@(negedge Clk2)
    begin
        if(S_N2==0&&R_N2==1)
            Q2<=1;
        else if(S_N2==1&&R_N2==0)
            Q2<=0;
        else if(S_N2==0&&R_N2==0)
            Q2<=1;
        else
            case({J2,K2})
              2'b00:Q2<=Q2;
              2'b10:Q2<=0;
              2'b01:Q2<=1;
              2'b11:Q2<=~Q2;
            endcase
    end

endmodule

