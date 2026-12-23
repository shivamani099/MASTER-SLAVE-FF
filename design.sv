// Code your design here
module master_dff(input clk,rst,d,output reg q);

reg master;

always @(*) begin
    if (rst)
        master = 0;
    else if (clk)
        master = d;
end

always @(*) begin
    if (rst)
        q = 0;
    else if (!clk)
        q = master;
end

endmodule