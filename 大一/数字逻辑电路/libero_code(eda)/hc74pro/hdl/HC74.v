module HC74( S_N1,R_N1,Clk1,D1,Q1,Q_N1,S_N2,R_N2,Clk2,D2,Q2,Q_N2 );
input S_N1,R_N1,Clk1,D1,S_N2,R_N2,Clk2,D2;
output reg Q1,Q2;
output wire Q_N1,Q_N2;

assign Q_N1=~Q1;
assign Q_N2=~Q2;

    always@(posedge Clk1)
        begin
            if(S_N1==0&&R_N1==1)
            begin
                Q1<=1;
            end
            else if(S_N1==1&&R_N1==0)
            begin
                Q1<=0;
            end
            else if(S_N1==0&&R_N1==0)
            begin
                Q1<=1;
            end
            else
            begin
                Q1<=D1;
            end
        end

    always@(posedge Clk2)
        begin
            if(S_N2==0&&R_N2==1)
            begin
                Q2<=1;
            end
            else if(S_N2==1&&R_N2==0)
            begin
                Q2<=0;
            end
            else if(S_N2==0&&R_N2==0)
            begin
                Q2<=1;
            end
            else
            begin
                Q2<=D2;
            end
        end

endmodule


