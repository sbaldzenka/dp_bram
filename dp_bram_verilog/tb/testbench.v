// project     : dp_bram
// date        : 23.04.2026
// author      : siarhei baldzenka
// e-mail      : sbaldzenka@proton.me
// description : https://github.com/sbaldzenka/dp_bram/dp_bram_verilog

`timescale 1ns/100ps

module testbench
#(
    parameter CLK_A_PERIOD = 10.000, // 100 MHz
    parameter CLK_B_PERIOD = 20.000, // 50 MHz
    parameter ADDR_WIDTH   = 4,
    parameter DATA_WIDTH   = 8
);

    // variables
    integer i;
    integer index;

    // signals
    reg                   clk_a;
    reg                   we_a;
    reg  [ADDR_WIDTH-1:0] addr_a;
    reg  [DATA_WIDTH-1:0] data_a_in;
    wire [DATA_WIDTH-1:0] data_a_out;
    reg                   clk_b;
    reg                   we_b;
    reg  [ADDR_WIDTH-1:0] addr_b;
    reg  [DATA_WIDTH-1:0] data_b_in;
    wire [DATA_WIDTH-1:0] data_b_out;

    initial begin
        clk_a = 1'b0;
        clk_b = 1'b0;
    end

    always #(CLK_A_PERIOD/2) clk_a = ~clk_a;
    always #(CLK_B_PERIOD/2) clk_b = ~clk_b;

    initial begin
        we_a      = 1'b0;
        addr_a    = 'b0;
        data_a_in = 'b0;
        we_b      = 1'b0;
        addr_b    = 'b0;
        data_b_in = 'b0;

        for (i = 0; i < 2; i = i + 1) begin
            #1000;
            @(negedge clk_a);
            for (index = 0; index < (2**ADDR_WIDTH); index = index + 1) begin
                we_a      = 1'b1;
                #CLK_A_PERIOD;
                addr_a    = addr_a + 1'b1;
                data_a_in = data_a_in + 1'b1;
            end

            we_a = 1'b0;

            #1000;
            @(negedge clk_a);
            for (index = 0; index < (2**ADDR_WIDTH); index = index + 1) begin
                #CLK_A_PERIOD;
                addr_a = addr_a + 1'b1;
            end
        end

        for (i = 0; i < 2; i = i + 1) begin
            #1000;
            @(negedge clk_b);
            for (index = 0; index < (2**ADDR_WIDTH); index = index + 1) begin
                #CLK_B_PERIOD;
                addr_b = addr_b + 1'b1;
            end

            #1000;
            @(negedge clk_b);
            for (index = 0; index < (2**ADDR_WIDTH); index = index + 1) begin
                we_b      = 1'b1;
                #CLK_B_PERIOD;
                addr_b    = addr_b + 1'b1;
                data_b_in = data_b_in + 1'b1;
            end

            we_b = 1'b0;
        end
    end

    defparam DUT_inst.ADDR_WIDTH = ADDR_WIDTH;
    defparam DUT_inst.DATA_WIDTH = DATA_WIDTH;

    dp_bram DUT_inst
    (
        .i_clk_a  ( clk_a      ),
        .i_we_a   ( we_a       ),
        .i_addr_a ( addr_a     ),
        .i_data_a ( data_a_in  ),
        .o_data_a ( data_a_out ),
        .i_clk_b  ( clk_b      ),
        .i_we_b   ( we_b       ),
        .i_addr_b ( addr_b     ),
        .i_data_b ( data_b_in  ),
        .o_data_b ( data_b_out )
    );

endmodule