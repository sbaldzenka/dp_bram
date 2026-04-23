-- project     : dp_bram
-- date        : 11.09.2024
-- author      : siarhei baldzenka
-- e-mail      : sbaldzenka@proton.me
-- description : https://github.com/sbaldzenka/dp_bram/dp_bram_vhdl

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
use ieee.math_real.all;
use ieee.numeric_std.all;

entity testbench is
generic
(
    CLK_A_PERIOD : time    := 10.000 ns; -- 100 MHz
    CLK_B_PERIOD : time    := 20.000 ns; -- 50 MHz
    ADDR_WIDTH   : integer := 4;
    DATA_WIDTH   : integer := 8
);
end testbench;

architecture behavioral of testbench is

    component dp_bram is
    generic
    (
        ADDR_WIDTH : integer;
        DATA_WIDTH : integer
    );
    port
    (
        i_clk_a   : in  std_logic;
        i_we_a    : in  std_logic;
        i_addr_a  : in  std_logic_vector(ADDR_WIDTH-1 downto 0);
        i_data_a  : in  std_logic_vector(DATA_WIDTH-1 downto 0);
        o_data_a  : out std_logic_vector(DATA_WIDTH-1 downto 0);
        i_clk_b   : in  std_logic;
        i_we_b    : in  std_logic;
        i_addr_b  : in  std_logic_vector(ADDR_WIDTH-1 downto 0);
        i_data_b  : in  std_logic_vector(DATA_WIDTH-1 downto 0);
        o_data_b  : out std_logic_vector(DATA_WIDTH-1 downto 0)
    );
    end component;

    -- signals
    signal clk_a      : std_logic := '0';
    signal we_a       : std_logic;
    signal addr_a     : std_logic_vector(ADDR_WIDTH-1 downto 0);
    signal data_in_a  : std_logic_vector(DATA_WIDTH-1 downto 0);
    signal data_out_a : std_logic_vector(DATA_WIDTH-1 downto 0);
    signal clk_b      : std_logic := '0';
    signal we_b       : std_logic;
    signal addr_b     : std_logic_vector(ADDR_WIDTH-1 downto 0);
    signal data_in_b  : std_logic_vector(DATA_WIDTH-1 downto 0);
    signal data_out_b : std_logic_vector(DATA_WIDTH-1 downto 0);

begin

    CLOCK_A_GENERATOR: process
    begin
        clk_a <= not clk_a;
        wait for (CLK_A_PERIOD/2);
    end process;

    CLOCK_B_GENERATOR: process
    begin
        clk_b <= not clk_b;
        wait for (CLK_B_PERIOD/2);
    end process;

    RW_DATA: process
    begin
        we_a      <= '0';
        addr_a    <= (others => '0');
        data_in_a <= (others => '0');
        we_b      <= '0';
        addr_b    <= (others => '0');
        data_in_b <= (others => '1');
        wait for 100 us;
        wait until falling_edge(clk_a);
        we_a      <= '1';

        for index in 0 to (2**ADDR_WIDTH-1) loop
            wait for CLK_A_PERIOD;
            addr_a    <= addr_a + '1';
            data_in_a <= data_in_a + '1';
        end loop;

        we_a      <= '0';
        addr_a    <= (others => '0');
        wait for 100 us;
        wait until falling_edge(clk_a);

        for index in 0 to (2**ADDR_WIDTH-1) loop
            wait for CLK_A_PERIOD;
            addr_a <= addr_a + '1';
        end loop;

        wait for 100 us;
        wait until falling_edge(clk_b);
        we_b      <= '1';

        for index in 0 to (2**ADDR_WIDTH-1) loop
            wait for CLK_B_PERIOD;
            addr_b    <= addr_b + '1';
            data_in_b <= data_in_b - '1';
        end loop;

        we_b      <= '0';
        addr_b    <= (others => '0');
        wait for 100 us;
        wait until falling_edge(clk_b);

        for index in 0 to (2**ADDR_WIDTH-1) loop
            wait for CLK_B_PERIOD;
            addr_b <= addr_b + '1';
        end loop;

        addr_a    <= (others => '0');
        wait for 100 us;
        wait until falling_edge(clk_a);

        for index in 0 to (2**ADDR_WIDTH-1) loop
            wait for CLK_A_PERIOD;
            addr_a <= addr_a + '1';
        end loop;

        wait;
    end process;

    DUT_inst: dp_bram
    generic map
    (
        ADDR_WIDTH => ADDR_WIDTH,
        DATA_WIDTH => DATA_WIDTH
    )
    port map
    (
        i_clk_a  => clk_a,
        i_we_a   => we_a,
        i_addr_a => addr_a,
        i_data_a => data_in_a,
        o_data_a => data_out_a,
        i_clk_b  => clk_b,
        i_we_b   => we_b,
        i_addr_b => addr_b,
        i_data_b => data_in_b,
        o_data_b => data_out_b
    );

end behavioral;