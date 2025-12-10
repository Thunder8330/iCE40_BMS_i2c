library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity CLOCK_STATUS_CHECK is
	generic(
		T_MIN:				integer range 0 to 8000000;
		T_MAX:				integer range 0 to 8000000;
		TIME_OUT:			integer range 0 to 8000000;
		VALID_PERIOD:		integer range 0 to 100
		);
	port(
		-- Entity clock domain
		clk_i	: 			in STD_LOGIC;
		signal_i:			in std_logic;
		
		-- Clock out domain
		clk_out_i:			in std_logic;
		signal_status_o:	out std_logic
		
		);
end CLOCK_STATUS_CHECK;

architecture rtl of CLOCK_STATUS_CHECK is

signal signal_r : std_logic_vector(7 downto 0);
signal signal_rising_en_r : std_logic;

signal signal_status_r : std_logic;

signal signal_cnt_r : integer range 0 to 8000000; 

signal signal_status_lat : std_logic_vector(3 downto 0);

signal signal_valid_period_r: integer range 0 to 100;

begin
 
process(clk_i)
begin
	if rising_edge(clk_i) then
		-- Latch input signal
		signal_r <= signal_r(6 downto 0) & signal_i;
		
		if signal_r(7 downto 2) = "000111" then -- rising edge
			signal_rising_en_r <= '1';
		else
			signal_rising_en_r <= '0';
		end if;		
		
    	-- Check signal status
		if (signal_rising_en_r = '1') then	-- rising edge found
			if ((signal_cnt_r > T_MIN) and (signal_cnt_r < T_MAX)) then
				-- Signal is inside period boundary
				-- Check if enough periode elapsed to validate
				if (signal_valid_period_r < VALID_PERIOD) then
					-- No, increase valid counter, still invalid
					signal_valid_period_r <= signal_valid_period_r + 1;
					signal_status_r <= '0';										
				else
					-- Yes, valid flag set
					signal_status_r <= '1';		
				end if;								
			else
				-- Rising edge with period out of bound
				-- set invalid flag
				signal_valid_period_r <= 0;
			end if;
			-- reset period counter
			signal_cnt_r <= 0;		
		else
			-- No rising edge, check for timeout
			if (signal_cnt_r > TIME_OUT) then
				signal_cnt_r <= 0;
				signal_status_r <= '0';
				signal_valid_period_r <= 0;
			else
				-- Increase period counter
				signal_cnt_r <= signal_cnt_r + 1;
			end if;				
		end if;
    end if;
end process ;

process(clk_out_i)
begin
	if rising_edge(clk_out_i) then
		signal_status_lat <= signal_status_lat(2 downto 0) & signal_status_r;
	end if;
end process;

signal_status_o <= signal_status_lat(3);
	
end rtl;
