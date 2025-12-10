library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity Local_clock_drift is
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
end Local_clock_drift;

architecture rtl of Local_clock_drift is

signal sec_drift : signed(32 downto 0);
signal usec_drift : signed(31 downto 0);
signal compute_drift_en_r : std_logic;

signal max_sec_drift_r : integer range 0 to 100;

begin
process(clk_i,rst_i)
begin
	if rst_i = '0' then
		compute_drift_en_r  <= '0';
	elsif rising_edge(clk_i) then
		if gnss_rising_en_i = '1' then								
			-- Update drift measurment
			if (sync_status_i = '1') then
				if current_gnss_date_status_i = '0' then
					-- No valid date received from GNSS. set as NCD
					usec_drift_o <= x"7FFFFFFD";
				else
					sec_drift <= signed('0' & current_gnss_date_i) - signed('0' & current_local_date_i);
					usec_drift <= - to_signed(local_pps_cnt_i,32);
					max_sec_drift_r <= 10;
					compute_drift_en_r <= '1';
				end if;
				
			else
				sec_drift <= '0' & x"7FFFFFFF";
				usec_drift <= x"7FFFFFFF";
			end if;
			
			-- Latch current drift (< 1 second)
			drift_1s_cnt_o <= std_logic_vector(sec_drift(15 downto 0));
		end if;
		
		if (compute_drift_en_r = '1') then
		
			if (max_sec_drift_r = 0) then
				usec_drift_o <= x"7FFFFFFE";				
				compute_drift_en_r <= '0';
			elsif  (sec_drift = to_signed(0,32)) then
				compute_drift_en_r <= '0';
				-- test1 <= '1';			
				usec_drift_o <= signed(usec_drift);
			else
				max_sec_drift_r <= max_sec_drift_r - 1;
				if (sec_drift(32) = '0') then			
					usec_drift <= usec_drift + to_signed(CLK_PERIOD_PER_PPS,32); 	-- Add 1 second
					sec_drift <= sec_drift - 1;
				else
					usec_drift <= usec_drift - to_signed(CLK_PERIOD_PER_PPS,32); 	-- remove 1 second
					sec_drift <= sec_drift + 1;
				end if;
			end if;
		else
			-- test1 <= '0';			
		end if;
	end if;
end process;
	
test1 <= compute_drift_en_r;
end rtl;
