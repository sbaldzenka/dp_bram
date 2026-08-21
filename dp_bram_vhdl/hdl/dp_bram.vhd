-- ---------------------------------------------------------------------------------------
--
-- MIT License
--
-- Copyright (c) 2026 Siarhei Baldzenka
--
-- Permission is hereby granted, free of charge, to any person obtaining a copy
-- of this software and associated documentation files (the "Software"), to deal
-- in the Software without restriction, including without limitation the rights
-- to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
-- copies of the Software, and to permit persons to whom the Software is
-- furnished to do so, subject to the following conditions:
--
-- The above copyright notice and this permission notice shall be included in all
-- copies or substantial portions of the Software.
-- 
-- THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
-- IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
-- FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
-- AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
-- LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
-- OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
--
-- ---------------------------------------------------------------------------------------
--
-- project     : dp_bram
-- version     : 1.0
-- date        : 10.09.2024
-- author      : siarhei baldzenka
-- e-mail      : sbaldzenka@proton.me
-- description : https://github.com/sbaldzenka/dp_bram
--
-- ---------------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.std_logic_textio.all;
use std.textio.all;

entity dp_bram is
generic
(
    ADDR_WIDTH : integer := 4;
    DATA_WIDTH : integer := 8;
    MEM_FILE   : string  := "path_to_mem_file/file.mem"
);
port
(
    -- port a interface
    i_clk_a   : in  std_logic;
    i_we_a    : in  std_logic;
    i_addr_a  : in  std_logic_vector(ADDR_WIDTH-1 downto 0);
    i_data_a  : in  std_logic_vector(DATA_WIDTH-1 downto 0);
    o_data_a  : out std_logic_vector(DATA_WIDTH-1 downto 0);
    -- port b interface
    i_clk_b   : in  std_logic;
    i_we_b    : in  std_logic;
    i_addr_b  : in  std_logic_vector(ADDR_WIDTH-1 downto 0);
    i_data_b  : in  std_logic_vector(DATA_WIDTH-1 downto 0);
    o_data_b  : out std_logic_vector(DATA_WIDTH-1 downto 0)
);
end dp_bram;

architecture rtl of dp_bram is

    -- types
    type mem_array is array(0 to (2**ADDR_WIDTH) - 1) of std_logic_vector(DATA_WIDTH - 1 downto 0);

    -- functions
    impure function init_mem_from_file (file_name : in string) return mem_array is
        FILE     init_mem_file  : text is in file_name;
        variable file_name_line : line;
        variable memory         : mem_array := (others => (others => '0'));
    begin
        if (file_name /= "") then
            for index in mem_array'range loop
                readline (init_mem_file, file_name_line);
                read (file_name_line, memory(index));
            end loop;
        end if;

        return memory;
    end function;

    -- variables
    shared variable mem : mem_array := init_mem_from_file(MEM_FILE);

begin

    WRITE_A: process(i_clk_a)
    begin
        if rising_edge(i_clk_a) then
            if (i_we_a = '1') then
                mem(to_integer(unsigned(i_addr_a))) := i_data_a;
            end if;
        end if;
    end process;

    WRITE_B: process(i_clk_b)
    begin
        if rising_edge(i_clk_b) then
            if (i_we_b = '1') then
                mem(to_integer(unsigned(i_addr_b))) := i_data_b;
            end if;
        end if;
    end process;

    READ_A: process(i_clk_a)
    begin
        if rising_edge(i_clk_a) then
            o_data_a <= mem(to_integer(unsigned(i_addr_a)));
        end if;
    end process;

    READ_B: process(i_clk_b)
    begin
        if rising_edge(i_clk_b) then
            o_data_b <= mem(to_integer(unsigned(i_addr_b)));
        end if;
    end process;

end rtl;