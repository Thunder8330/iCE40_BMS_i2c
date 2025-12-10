library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity CLK_100Mto200K is
	port(
		clk_i	: 			in STD_LOGIC;
		rst_i:				in STD_LOGIC;
		clk_p_en_o:		out STD_LOGIC;
		clk_n_en_o : 	out STD_LOGIC
		);
end CLK_100Mto200K;

architecture rtl of CLK_100Mto200K is

signal cmpt_r : integer range 0 to 199; -- Clok speed is 20MHz/50 = 400 kHz

begin
	process(clk_i,rst_i)
	begin
	if rst_i = '1' then
		cmpt_r <= 0;
		clk_p_en_o <= '0';
		clk_n_en_o <= '0';
	elsif rising_edge(clk_i) then
		cmpt_r <= cmpt_r + 1;
		if cmpt_r = 0 then
			clk_p_en_o <= '1';
		elsif cmpt_r = 32 then
			clk_n_en_o <= '1';
		elsif cmpt_r = 63 then
			cmpt_r <= 0;
		else
			clk_p_en_o <= '0';
			clk_n_en_o <= '0';
		end if;
	end if;
	end process;
end rtl;
