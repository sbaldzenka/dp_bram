/*
---------------------------------------------------------------------------------------

MIT License

Copyright (c) 2026 Siarhei Baldzenka

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

---------------------------------------------------------------------------------------

project     : dp_bram
version     : 1.0
date        : 23.04.2026
author      : siarhei baldzenka
e-mail      : sbaldzenka@proton.me
description : https://github.com/sbaldzenka/dp_bram

---------------------------------------------------------------------------------------
*/

`timescale 1ns/100ps

module dp_bram
#(
    parameter ADDR_WIDTH = 4,
    parameter DATA_WIDTH = 8,
    parameter MEM_FILE   = "path_to_mem_file/file.mem"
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

    // load init file
    initial begin
        if (MEM_FILE != "") begin
            $readmemb(MEM_FILE, mem);
        end
    end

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