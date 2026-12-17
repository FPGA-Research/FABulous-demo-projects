`default_nettype none

module counter (
    input wire rst,
    input wire en,
    output reg [9:0] count
);
    wire clk;
    (* keep *) Global_Clock clk_i (.CLK(clk));

    always @(posedge clk)
        if (en)
            if (rst) count <= 0;
            else count <= count + 1'b1;
endmodule
`resetall
