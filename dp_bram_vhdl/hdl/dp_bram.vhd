-- project     : dp_bram
-- date        : 10.09.2024
-- author      : siarhei baldzenka
-- e-mail      : sbaldzenka@proton.me
-- description : https://github.com/sbaldzenka/dp_bram/dp_bram_vhdl

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity dp_bram is
generic
(
    ADDR_WIDTH : integer := 4;
    DATA_WIDTH : integer := 8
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
    type mem_array is array(2**ADDR_WIDTH-1 downto 0) of std_logic_vector(DATA_WIDTH-1 downto 0);

    -- variables
    shared variable mem : mem_array;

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