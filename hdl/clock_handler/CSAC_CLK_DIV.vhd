library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity CSAC_CLK_DIV is
	port(
		-- Entity clock domain
		clk_i	: 			in STD_LOGIC;
		rst_i	: 			in STD_LOGIC;
						
		clk_o	:			out std_logic
		);
end CSAC_CLK_DIV;

architecture rtl of CSAC_CLK_DIV is

signal clk_cnt_r : unsigned(3 downto 0);


begin

-- PLL output signal generation
process(clk_i,rst_i)
begin
	if rst_i = '0' then
		clk_cnt_r <= (others => '0');
    elsif rising_edge(clk_i) then
		clk_cnt_r <= clk_cnt_r + 1;
	end if;
end process;

clk_o <= clk_cnt_r(1);

end rtl;
