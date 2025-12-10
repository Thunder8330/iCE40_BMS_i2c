library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity clk_validation is
	generic(
		GNSS_T_MIN:					integer range 0 to 8000000;
		GNSS_T_MAX:					integer range 0 to 8000000;
		GNSS_TIME_OUT:				integer range 0 to 8000000;
		GNSS_VALID_PERIOD:			integer range 0 to 100;		
		LOC_CLK_T_MIN:				integer range 0 to 8000000;
		LOC_CLK_T_MAX:				integer range 0 to 8000000;
		LOC_CLK_TIME_OUT:			integer range 0 to 8000000;
		LOC_CLK_VALID_PERIOD:		integer range 0 to 100		
		);
	port(
		-- Entity clock domain
		rst_i				: in std_logic;
		clk_i				: in STD_LOGIC;
		
		-- GNSS O/O
		gnss_pps_i 			: in std_logic;	  
		gnss_date_lat_i		: in std_logic;
		current_gnss_date_i	: in std_logic_vector(31 downto 0);		
		
		-- Local clock I/O
		loc_clk_i			: in std_logic;

		-- Output status register
		
		clock_status_o		: out std_logic_vector(7 downto 0);
		
		test1 				: out std_logic;
		test2 				: out std_logic
		);
end clk_validation;

architecture rtl of clk_validation is

component CLOCK_STATUS_CHECK is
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
end component;

component gnss_status_check is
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
end component;

begin

GNSS_STATUS_CHECK_inst: gnss_status_check
generic map(
	GNSS_T_MIN,GNSS_T_MAX,GNSS_TIME_OUT,GNSS_VALID_PERIOD
	)
port map(
	rst_i,clk_i,gnss_pps_i,gnss_date_lat_i,current_gnss_date_i,
	clk_i,clock_status_o(0),
	test1,test2
	);
	
SEASCAN_STATUS_CHECK_inst: CLOCK_STATUS_CHECK
generic map(
	LOC_CLK_T_MIN,LOC_CLK_T_MAX,LOC_CLK_TIME_OUT,LOC_CLK_VALID_PERIOD
	)
port map(
	clk_i,loc_clk_i,
	clk_i,clock_status_o(1)
	);
	
clock_status_o(7 downto 2) <= (others => '0');
	

end rtl;
