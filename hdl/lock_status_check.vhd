library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity CLOCK_STATUS_CHECK is
	port(
		clk_i	: 			in STD_LOGIC;
        rst_i   :           in std_logic;
        
        pll_cnt_i:			in integer range 0 to 500;
		pll_2khz_i :		in std_logic;
		pps_i :				in std_logic;
		
		start_i:			in std_logic;
		busy_o:				out std_logic;
		
		current_drift_o:	out signed(15 downto 0);
	 
		-- test
		test1		: out std_logic;
		test2		: out std_logic;
		test3		: out std_logic;
		test4		: out std_logic	
		);
end CLOCK_STATUS_CHECK;

architecture rtl of CLOCK_STATUS_CHECK is

constant DRIFT_MEAS_PERIOD_C : signed(15 downto 0) := to_signed(1000,16);	-- quantity of PPS that last measure
constant PLL_2KHZ_PERIOD_C : signed(15 downto 0) := to_signed(500,16);	-- quantity of measure clock per 2khz period
constant MEASURE_PERIOD_c:	unsigned(23 downto 0) := to_unsigned(2000*1000,24);	-- quantity of 2khz period per measure

signal pll_2khz_cnt_r : unsigned(23 downto 0);
signal pll_offset_r : signed(15 downto 0);
signal meas_cnt_r : integer range 0 to 1000;

signal prev_2khz_state_r : std_logic;
signal prev_pps_r : std_logic;
signal pll_2khz_rising_en_r : std_logic;
signal pps_rising_en_r : std_logic;
signal pll_2khz_r : std_logic_vector(7 downto 0);
signal pps_r : std_logic_vector(7 downto 0);

signal pll_cnt_r : signed(15 downto 0);

type fsm_state_t is (
    STARTUP_s,
	IDLE_s,
	WAIT_PPS_s,
    WAIT_START_OFFSET_s,
    WAIT_MEAS_PERIOD_OVER_s,
	WAIT_END_OFFSET_s,
	DRIFT_CALC_s
);

signal state_r : fsm_state_t;

begin
 
process(clk_i,rst_i)
begin
    if rst_i = '0' then
       state_r <= STARTUP_s;
    elsif rising_edge(clk_i) then
		pll_cnt_r <= to_signed(pll_cnt_i,16);
		-- Generate enable on rising edge of pll_2khz
		pll_2khz_r(0) <= pll_2khz_i;
		pll_2khz_r(7 downto 1) <= pll_2khz_r(6 downto 0);
		if pll_2khz_r(7 downto 2) = "000111" then -- rising edge
			pll_2khz_rising_en_r <= '1';
		else
			pll_2khz_rising_en_r <= '0';
		end if;
		-- Generate enable on rising edge of pps
		pps_r(0) <= pps_i;
		pps_r(7 downto 1) <= pps_r(6 downto 0);
		if pps_r(7 downto 2) = "000111" then -- rising edge
			pps_rising_en_r <= '1';
		else
			pps_rising_en_r <= '0';
		end if;
        case state_r is
			when STARTUP_s =>
				busy_o <= '1';
				state_r <= IDLE_s;
			
			when IDLE_s =>
				if start_i = '1' then
					busy_o <= '1';
					pll_2khz_cnt_r <= (others => '0');				
					state_r <= WAIT_PPS_s;
				else
					busy_o <= '0';
				end if;
				
			when WAIT_PPS_s =>
				if pps_rising_en_r = '1' then
					pll_offset_r <= PLL_2KHZ_PERIOD_C - pll_cnt_r;				
					state_r <= WAIT_START_OFFSET_s;
				end if;
			
			when WAIT_START_OFFSET_s =>
				if (pll_2khz_rising_en_r = '1') then -- rising edge
					meas_cnt_r <= 1;
					state_r <= WAIT_MEAS_PERIOD_OVER_s;
				end if;
			
			when WAIT_MEAS_PERIOD_OVER_s =>
				if (pps_rising_en_r = '1') then -- rising edge			
					if meas_cnt_r < DRIFT_MEAS_PERIOD_C then
						meas_cnt_r <= meas_cnt_r + 1;
						if (pll_2khz_rising_en_r = '1') then -- rising edge
							pll_2khz_cnt_r <= pll_2khz_cnt_r +1;
						end if;						
					else
						meas_cnt_r <= meas_cnt_r + 1;
						state_r <= WAIT_END_OFFSET_s ;
						pll_offset_r <= pll_offset_r + pll_cnt_r;						
					end if;
				else
					if (pll_2khz_rising_en_r = '1') then -- rising edge
						pll_2khz_cnt_r <= pll_2khz_cnt_r +1;
					end if;
				end if;
				
			when WAIT_END_OFFSET_s =>
				if (pll_2khz_rising_en_r = '1') then -- rising edge
					state_r <= DRIFT_CALC_s;
				end if;				
				
			when DRIFT_CALC_s =>
				if (pll_2khz_rising_en_r = '1') then -- rising edge
					-- 2khz x 1000 sec => 1e6 period. Goal to reach
					if pll_2khz_cnt_r < MEASURE_PERIOD_c then		-- too fast x"1E8480"
						pll_offset_r <= pll_offset_r - PLL_2KHZ_PERIOD_C;  -- x"01F4"
						pll_2khz_cnt_r <= pll_2khz_cnt_r + to_unsigned(1,24);
						test1 <= '1';
					elsif pll_2khz_cnt_r > MEASURE_PERIOD_c then   -- too slow
						pll_offset_r <= pll_offset_r + PLL_2KHZ_PERIOD_C;  -- x"01F4"
						pll_2khz_cnt_r <= pll_2khz_cnt_r - to_unsigned(1,24);
						test1 <= '1';
					else
						--end of calculation, result is expressed as : (ref clock - local clock) in period of pll_cnt_i (here 1 us)
						current_drift_o <= pll_offset_r(15 downto 0);
						state_r <= IDLE_s;
					end if;
				else
					test1 <= '0';
				end if;
				
			
				
			when others =>
			
		end case;
			
    end if;
end process ;
	
end rtl;
