library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity test_top is
	port(
		clk_i	: 			in STD_LOGIC;
        rst_i   :           in std_logic;
		
		start_i:			in std_logic;
		busy_o:				out std_logic;
	 
		-- test
		test1		: out std_logic;
		test2		: out std_logic;
		test3		: out std_logic;
		test4		: out std_logic	
		);
end test_top;

architecture rtl of test_top is

component CLOCK_SHIFT_CALC is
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
end component;

signal pll_2khz_r : std_logic;
signal pps_r : std_logic;

signal pll_2khz_cnt_r : integer range 0 to 500;
signal pps_cnt_r : integer range 0 to 100000;

signal current_drift_r : signed(15 downto 0);


begin
CLOCK_SHIFT_CALC_inst:CLOCK_SHIFT_CALC
port map(
	clk_i,rst_i,
	pll_2khz_cnt_r,pll_2khz_r,pps_r,
	start_i,busy_o,
	current_drift_r,
	open,open,open,open
	
);
  
process(clk_i,rst_i)
begin
	if rst_i = '0' then
		pll_2khz_r <= '0';
		pps_r <= '0';
		pll_2khz_cnt_r <= 0;
		pps_cnt_r <= 79;
	elsif rising_edge(clk_i) then
		if pll_2khz_cnt_r = 499 then
			pll_2khz_r <= '1';
			pll_2khz_cnt_r <= 0;
		elsif pll_2khz_cnt_r = 249 then
			pll_2khz_r <= '0';
			pll_2khz_cnt_r <= pll_2khz_cnt_r + 1;
		else
			pll_2khz_cnt_r <= pll_2khz_cnt_r + 1;
		end if;
		if pps_cnt_r = 99999 then
			pps_r <= '1';
			pps_cnt_r <= 0;
		elsif pps_cnt_r = 49999 then
			pps_r <= '0';
			pps_cnt_r <= pps_cnt_r + 1;
		else
			pps_cnt_r <= pps_cnt_r + 1;
		end if;		
		
	end if;

end process ;
	
end rtl;
