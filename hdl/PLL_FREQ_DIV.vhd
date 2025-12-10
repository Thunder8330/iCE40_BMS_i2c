library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity PLL_FREQ_DIV is
	generic(
		PLL_DIV:			integer range 0 to 4000 := 2048;	-- Ftyp 512, Fmin : 461, Fmax : 563
		PPS_OUT_FREQ:		integer range 0 to 8000000 := 4000000
		);
	port(
		-- Entity clock domain
		clk_i	: 			in STD_LOGIC;
		rst_i	: 			in STD_LOGIC;
		
		sync_i	:			in std_logic;
						
		clk_out_1hz_o:		out std_logic;
		clk_out_1hz_cnt_o:	out integer range 0 to 8000000;
		
		pll_out_o:			out std_logic;
		pll_out_cnt_o: 		out integer range 0 to 4000	
		);
end PLL_FREQ_DIV;

architecture rtl of PLL_FREQ_DIV is

constant SIGNAL_LATCH_LAG_C:integer range 0 to 8000000 := 34;	-- prev 46 Lag clock cycle linked to PPS latch, never use 0

signal out_pll_cnt_r : integer range 0 to 4000;

signal out_1hz_cnt_r : integer range 0 to 8000000;

signal out_freq_1hz: std_logic;

signal sync_lat_r : std_logic_vector(1 downto 0);
signal sync_r : std_logic;

begin

clk_out_1hz_o <= out_freq_1hz;
clk_out_1hz_cnt_o <= out_1hz_cnt_r;



-- PLL output signal generation
process(clk_i)
begin
    if rising_edge(clk_i) then
		if out_pll_cnt_r >= (PLL_DIV-1) then
			out_pll_cnt_r <= 0;
			pll_out_o <= '1';
		else
			if out_pll_cnt_r = (PLL_DIV/2-1) then
				pll_out_o <= '0';
			end if;
			out_pll_cnt_r <= out_pll_cnt_r + 1;
		end if;
	end if;
end process;

pll_out_cnt_o <= out_pll_cnt_r;

-- Local clock signal generation (based on pll input)
process(clk_i,rst_i)
begin
    if rst_i = '0' then
		out_1hz_cnt_r <= 0;			
		out_freq_1hz <= '0';	
		sync_r <= '0';		
    elsif rising_edge(clk_i) then
		-- Latch input signal
		sync_lat_r <= sync_lat_r(0) & sync_i;
		-- find rising edge
		if sync_lat_r = "01" then -- rising edge	
			out_1hz_cnt_r <= 3;								-- Starting latching cycle compensation. Do not change, linked to internal counters
			out_freq_1hz <= '1';
		else				
			if out_1hz_cnt_r = (PPS_OUT_FREQ-1) then
				out_1hz_cnt_r <= 0;					
			else	
				if out_1hz_cnt_r = (PPS_OUT_FREQ-1-SIGNAL_LATCH_LAG_C) then		-- Lag can be updated for initial delay compensation.
					out_freq_1hz <= '1';
				elsif out_1hz_cnt_r = (PPS_OUT_FREQ/10-1-SIGNAL_LATCH_LAG_C) then
					out_freq_1hz <= '0';
				end if;
				out_1hz_cnt_r <= out_1hz_cnt_r + 1;
			end if;										
		end if;
   end if;
end process;

end rtl;
