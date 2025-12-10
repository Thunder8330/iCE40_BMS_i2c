library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity gnss_status_check is
	generic(
		T_MIN:				integer range 0 to 8000000;
		T_MAX:				integer range 0 to 8000000;
		TIME_OUT:			integer range 0 to 8000000;
		VALID_PERIOD:		integer range 0 to 100
		);
	port(
		-- Entity clock domain
		rst_i	: 			in STD_LOGIC;		
		clk_i	: 			in STD_LOGIC;
		signal_i:			in std_logic;
		gnss_date_lat_i		: in std_logic;
		current_gnss_date_i	: in std_logic_vector(31 downto 0);			
		
		-- Clock out domain
		clk_out_i:			in std_logic;
		signal_status_o:	out std_logic;
		
		test1 				: out std_logic;
		test2 				: out std_logic
		
		);
end gnss_status_check;

architecture rtl of gnss_status_check is

type fsm_state_t is (
    STARTUP_s,
	WAIT_PPS_s,
	WAIT_DATE_s
);

signal state_r : fsm_state_t;

signal signal_r : std_logic_vector(7 downto 0);
signal signal_rising_en_r : std_logic;

signal signal_status_r : std_logic;

signal signal_cnt_r : integer range 0 to 8000000; 

signal signal_status_lat : std_logic_vector(3 downto 0);

signal signal_valid_period_r: integer range 0 to 100;

signal current_gnss_date_r : unsigned(31 downto 0);			

begin
 
process(clk_i,rst_i)
begin
	if rst_i = '0' then
		test2 <= '0';
		signal_status_r <= '0';	
		state_r <= STARTUP_s;
	elsif rising_edge(clk_i) then
		if gnss_date_lat_i = '1' then
			test2 <= not(test2);
		end if;
		-- Latch input signal
		signal_r <= signal_r(6 downto 0) & signal_i;
		
		if signal_r(7 downto 2) = "000111" then -- rising edge
			signal_rising_en_r <= '1';
		else
			signal_rising_en_r <= '0';
		end if;		
		
		case state_r is
			when STARTUP_s =>
				-- init registers
				test1 <= '0';
				signal_status_r <= '0';		
				signal_valid_period_r <= 0;
				signal_cnt_r <= 0;	
				-- Wait for PPS
				state_r <= WAIT_PPS_s;
				
			when WAIT_PPS_s =>
				test1 <= '1';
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
					state_r <= WAIT_DATE_s;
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
				
			when WAIT_DATE_s =>
				test1 <= '0';
				if (gnss_date_lat_i = '1') then
					-- New date received
					-- Latch it
					current_gnss_date_r <= unsigned(current_gnss_date_i);
					if ((current_gnss_date_r + 1) /= unsigned(current_gnss_date_i)) then
						-- New date is not prev+1, reset status
						signal_status_r <= '0';		
						signal_valid_period_r <= 0;
						signal_cnt_r <= 0;
						-- test2 <='1';						
					else
						-- Date received is okay.
						-- Nothing to do.
					end if;
					state_r <= WAIT_PPS_s;
				else
					if (signal_rising_en_r = '1') then	-- rising edge found on PPS
						-- PPS received before date, no date sent.
						-- Reset status invalid
						signal_status_r <= '0';		
						signal_valid_period_r <= 0;
						signal_cnt_r <= 0;
						state_r <= WAIT_PPS_s;
						-- test2 <='1';
					else
						-- test2 <='0';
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
			
		end case;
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
