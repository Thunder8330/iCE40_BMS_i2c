library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity Local_clock_handler is
	generic(
		PLL_DIV				: integer range 0 to 4000 := 2048;	-- Ftyp 512, Fmin : 461, Fmax : 563	
		CLK_PERIOD_PER_PPS	: integer range 0 to 8000000
		);
	port(
		-- Entity clock domain
		rst_i				: in std_logic;
		clk_i				: in STD_LOGIC;
		
		-- GNSS O/O
		gnss_pps_i 			: in std_logic;	  
		
		
		-- Seascan I/O
		pll_i				: in std_logic;
		pll_o				: out std_logic;
		ref_clk_o			: out std_logic;
		pps_loc_o 			: out std_logic;
		
		-- CPU Control register
		sync_req_en_i		: in std_logic;
		gnss_validity_i		: in std_logic;		
		local_clk_validity_i: in std_logic;		
		time_local_lat_o	: out unsigned(31 downto 0);
		local_clk_sync_o	: out std_logic;
		local_clk_cnt_o		: out integer range 0 to 8000000;
		rel_cnt_o			: out std_logic_vector(15 downto 0);
		
		gnss_date_lat_i		: in std_logic;
		current_gnss_date_i	: in std_logic_vector(31 downto 0);
		absolute_start_date_o: out std_logic_vector(31 downto 0);
		
		drift_1s_cnt_o		: out std_logic_vector(15 downto 0);
		usec_drift_o		: out signed(31 downto 0);
		
		drift_rst_i			: in std_logic;
		drift_start_i		: in std_logic;
		drift_busy_o		: out std_logic;
		
		drift_progress_o	: out std_logic_vector(15 downto 0);
		current_drift_o		: out signed(15 downto 0);		
		
		test1 				: out std_logic;
		test2 				: out std_logic
		);
end Local_clock_handler;

architecture rtl of Local_clock_handler is

component PLL_FREQ_DIV is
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
end component;

component Local_pps_gen is
	generic(
		CLK_PERIOD_PER_PPS:				integer range 0 to 8000000 := 4000000
		);
	port(
		-- Entity clock domain
		rst_i:				in std_logic;
		clk_i	: 			in STD_LOGIC;
		sync_req_i:			in std_logic;
		gnss_pps_i:			in std_logic;
		current_gnss_date_i:in std_logic_vector(31 downto 0);	
		gnss_validity_i	:	in std_logic;		
		local_clk_validity_i: in std_logic;				
		
		sync_status_o:		out std_logic;
		gnss_rising_en_o:	out std_logic;
		local_pps_cnt_i:	in integer range 0 to 8000000;
		current_local_date_o:out unsigned(31 downto 0);
		sync_start_date_msb_o:out std_logic_vector(15 downto 0);
		sync_start_date_lsb_o:out std_logic_vector(15 downto 0);
		
		rel_cnt_o:			out std_logic_vector(15 downto 0)	
		);
end component;

component gnss_absolute_date_update is
	port(
		-- Entity clock domain
		rst_i:				in std_logic;
		clk_i	: 			in STD_LOGIC;
		
		gnss_pps_i:			in std_logic;
		gnss_date_update_i: in std_logic;
		gnss_date_value_i:	in std_logic_vector(31 downto 0);

		gnss_date_o:		out std_logic_vector(31 downto 0);
		gnss_date_status_o:	out std_logic
		);
end component;

component Local_clock_drift is
	generic(
		CLK_PERIOD_PER_PPS:				integer range 0 to 8000000
		);
	port(
		-- Entity clock domain
		rst_i:				in std_logic;
		clk_i	: 			in STD_LOGIC;
		
		gnss_rising_en_i:	in std_logic;		
		local_pps_cnt_i:	in integer range 0 to 8000000;
		
		sync_status_i:		in std_logic;		

		current_gnss_date_status_i: in std_logic;		
		current_gnss_date_i:in std_logic_vector(31 downto 0);		

		current_local_date_i:in unsigned(31 downto 0);
		drift_1s_cnt_o:		out std_logic_vector(15 downto 0);
		usec_drift_o:		out signed(31 downto 0);
		
		test1 : out std_logic;
		test2 : out std_logic
		);
end component;

component CLOCK_SHIFT_CALC is
	generic(
		CLK_PERIOD_PER_PPS:				integer range 0 to 8000000
		);
	port(
		clk_i	: 			in STD_LOGIC;
        rst_i   :           in std_logic;
        
        pll_cnt_i:			in integer range 0 to 8000000;
		pll_i :				in std_logic;
		pps_i :				in std_logic;
		
		start_i:			in std_logic;
		busy_o:				out std_logic;
		
		drift_progress_o:	out std_logic_vector(15 downto 0);
		current_drift_o:	out signed(15 downto 0);
	 
		-- test
		test1		: out std_logic;
		test2		: out std_logic;
		test3		: out std_logic;
		test4		: out std_logic	
		);
end component;

component Vector_32bit_averaging is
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
end component;

component CSAC_CLK_DIV is
	port(
		-- Entity clock domain
		clk_i	: 			in STD_LOGIC;
		rst_i	: 			in STD_LOGIC;
						
		clk_o	:			out std_logic
		);
end component;

signal local_clk_sync_r 			: std_logic;
signal pps_loc_r					: std_logic;	
signal clk_out_pps_cnt_r			: integer range 0 to 8000000;
signal gnss_latched_date_r 			: std_logic_vector(31 downto 0);
signal gnss_date_status_r 			: std_logic;
signal gnss_rising_en_r				: std_logic;
signal time_local_lat_r				: unsigned (31 downto 0);

signal usec_drift_raw_r 			: signed(31 downto 0);

signal ref_clk_r					: std_logic;

begin


Vector_32bit_averaging_inst : Vector_32bit_averaging
port map(
	rst_i,clk_i,
	gnss_date_lat_i,gnss_validity_i,local_clk_validity_i,
	usec_drift_raw_r,usec_drift_o
	);
	
local_clk_sync_o <= local_clk_sync_r;
local_clk_cnt_o <= clk_out_pps_cnt_r;
time_local_lat_o <= time_local_lat_r;
pps_loc_o <= pps_loc_r;

CSAC_CLK_DIV_inst : CSAC_CLK_DIV
port map(
	pll_i,rst_i,
	ref_clk_r
);

ref_clk_o <= ref_clk_r;

PLL_FREQ_DIV_inst :PLL_FREQ_DIV
generic map(
	PLL_DIV,
	CLK_PERIOD_PER_PPS
	)
port map(
	ref_clk_r,rst_i,local_clk_sync_r,
	pps_loc_r,clk_out_pps_cnt_r,
	pll_o,open
	);
	
Local_pps_gen_inst : Local_pps_gen
generic map(
	CLK_PERIOD_PER_PPS
	)
port map(
	rst_i,ref_clk_r,
	sync_req_en_i,gnss_pps_i,current_gnss_date_i,gnss_validity_i,local_clk_validity_i,
	local_clk_sync_r,gnss_rising_en_r,clk_out_pps_cnt_r,time_local_lat_r,
	absolute_start_date_o(31 downto 16),absolute_start_date_o(15 downto 0),
	rel_cnt_o
	);
	
gnss_absolute_date_update_inst: gnss_absolute_date_update
port map(
	rst_i,clk_i,
	gnss_pps_i,gnss_date_lat_i,current_gnss_date_i,
	gnss_latched_date_r,gnss_date_status_r
	);

Local_clock_drift_inst : Local_clock_drift
generic map(
	CLK_PERIOD_PER_PPS
	)
port map(
	rst_i,ref_clk_r,
	gnss_rising_en_r,clk_out_pps_cnt_r,
	local_clk_sync_r,
	gnss_validity_i,current_gnss_date_i,
	time_local_lat_r,drift_1s_cnt_o,usec_drift_raw_r,
	open,open
	);	

CLOCK_SHIFT_CALC_inst:CLOCK_SHIFT_CALC
generic map(
	CLK_PERIOD_PER_PPS
	)
port map(
	ref_clk_r,drift_rst_i,
	clk_out_pps_cnt_r,pps_loc_r,gnss_pps_i,
	drift_start_i,drift_busy_o,
	drift_progress_o,current_drift_o,
	open,open,open,open
	
);
	

end rtl;
