module clk_gen(
    output reg clk,
    output reg rstn,
    output reg buton
);

initial begin 
    clk=0;
    rstn=1;
    buton =1;
    #1 rstn = 0; 
    #10 buton =0;
    #10 rstn = 1; 
    #100 buton=1;
    #1000000 buton =0;
end    
always #10 clk = !clk;





endmodule