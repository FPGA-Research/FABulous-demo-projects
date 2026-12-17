`default_nettype none

module sequential_12bit_en (
    input wire clk,
    input wire [11:0] io_in,
    output wire [11:0] io_out,
    output wire [11:0] io_oeb
);
    wire rst = io_in[0];
    wire en = io_in[1];
    reg [11:0] ctr;

    always @(posedge clk)
        if (en)
            if (rst) ctr <= 0;
            else ctr <= ctr + 1'b1;
        else ctr <= ctr;

    assign io_out = ctr;
    assign io_oeb = 12'd1;
endmodule
`resetall
