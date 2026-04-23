// project     : dp_bram
// date        : 23.04.2026
// author      : siarhei baldzenka
// e-mail      : sbaldzenka@proton.me
// description : https://github.com/sbaldzenka/dp_bram/dp_bram_verilog

`timescale 1ns/100ps

module dp_bram
#(
    parameter ADDR_WIDTH = 4,
    parameter DATA_WIDTH = 8
)
(
    // port a interface
    input  wire                  i_clk_a,
    input  wire                  i_we_a,
    input  wire [ADDR_WIDTH-1:0] i_addr_a,
    input  wire [DATA_WIDTH-1:0] i_data_a,
    output reg  [DATA_WIDTH-1:0] o_data_a,
    // port b interface
    input  wire                  i_clk_b,
    input  wire                  i_we_b,
    input  wire [ADDR_WIDTH-1:0] i_addr_b,
    input  wire [DATA_WIDTH-1:0] i_data_b,
    output reg  [DATA_WIDTH-1:0] o_data_b
);

    // signals
    reg [DATA_WIDTH-1:0] mem [2**ADDR_WIDTH-1:0];

    // write to port A
    always@(posedge i_clk_a) begin
        if (i_we_a) begin
            mem[i_addr_a] <= i_data_a;
        end
    end

    // read from port A
    always@(posedge i_clk_a) begin
        o_data_a <= mem[i_addr_a];
    end

    // write to port B
    always@(posedge i_clk_b) begin
        if (i_we_b) begin
            mem[i_addr_b] <= i_data_b;
        end
    end

    // read from port B
    always@(posedge i_clk_a) begin
        o_data_b <= mem[i_addr_b];
    end

endmodule