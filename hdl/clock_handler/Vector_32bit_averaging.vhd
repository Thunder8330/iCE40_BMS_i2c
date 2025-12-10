library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity Vector_32bit_averaging is
	port(
		-- Entity clock domain
		rst_i:					in std_logic;
		clk_i	: 				in STD_LOGIC;
		
		gnss_validity_i	:		in std_logic;
		local_clk_validity_i: 	in std_logic;						
		
		status_i:				in std_logic;
		
		signal_data_i:			in signed(31 downto 0);
		signal_avg_o: 			out signed(31 downto 0)		
	

		);
end Vector_32bit_averaging;

architecture rtl of Vector_32bit_averaging is

constant DRIFT_NCD_C	: signed(31 downto 0) := x"7FFFFFFD";

signal cnt_r : integer range 0 to 15;

signal accum_r : signed(35 downto 0);

signal signal_data_i_r : signed(35 downto 0);

signal signal_valid_r : std_logic;

begin

signal_data_i_r <= (x"0" & signal_data_i) when (signal_data_i(31) = '0') else (x"F" & signal_data_i);

process(clk_i,rst_i)
begin
	if rst_i = '0' then
		cnt_r <= 0;
		signal_avg_o <= DRIFT_NCD_C;
		accum_r <= DRIFT_NCD_C & x"0";
	elsif rising_edge(clk_i) then
		signal_valid_r <= gnss_validity_i and local_clk_validity_i;
		if status_i = '0' then
			signal_avg_o <= DRIFT_NCD_C;
			accum_r <= DRIFT_NCD_C & x"0";			
			cnt_r <= 0;
		else
			if signal_valid_r = '1' then
				if cnt_r = 0 then
					signal_avg_o <= accum_r(35 downto 4);
					accum_r <= signal_data_i_r;
					cnt_r <= 1;
				else
					accum_r <= accum_r + signal_data_i_r;
					if cnt_r = 15 then
						cnt_r <= 0;
					else
						cnt_r <= cnt_r + 1;
					end if;
				end if;
			end if;
		end if;
	end if;
end process;

	
end rtl;
