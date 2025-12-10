library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity CLK_100Mto12M5 is
	port(
		clk_i	: 			in STD_LOGIC;
		rst_i:				in STD_LOGIC;
		clk_p_en_o:		out STD_LOGIC;
		clk_n_en_o : 	out STD_LOGIC
		);
end CLK_100Mto12M5;

architecture rtl of CLK_100Mto12M5 is

signal cmpt_r : integer range 0 to 15; -- Set to 5 MHz (20/4)


begin
with cmpt_r select
	clk_p_en_o <= '1' when 0,
					'0' when others;

with cmpt_r select
	clk_n_en_o <= '1' when 1,				-- 4
					'0' when others;

	process(clk_i,rst_i)
	begin
	if rst_i = '1' then
		cmpt_r <= 0;
	elsif rising_edge(clk_i) then
		cmpt_r <= cmpt_r + 1;
		if cmpt_r = 1 then						--7
			cmpt_r <= 0;
		end if;
	end if;
	end process;
end rtl;
