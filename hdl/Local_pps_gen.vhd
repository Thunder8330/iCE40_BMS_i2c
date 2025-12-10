library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity Local_pps_gen is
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
end Local_pps_gen;

architecture rtl of Local_pps_gen is

signal gnss_pps_r : std_logic_vector(7 downto 0);
signal gnss_rising_en_r: std_logic;
signal local_clk_sync_r : std_logic;

signal current_local_date_r : unsigned(31 downto 0);



signal sec_drift : signed(31 downto 0);
signal usec_drift : signed(31 downto 0);
signal usec_lat : unsigned(15 downto 0);
signal compute_drift_en_r : std_logic;

signal rel_cnt_r : unsigned(15 downto 0);

signal max_sec_drift_r : integer range 0 to 100;

begin

process(clk_i,rst_i)
begin
	if rst_i = '0' then
		local_clk_sync_r <= '0';	
		sync_start_date_msb_o <= (others => '0');
		sync_start_date_lsb_o <= (others => '0');
		rel_cnt_r <= (others => '0');
	elsif rising_edge(clk_i) then
		-- Latch input signal
		gnss_pps_r <= gnss_pps_r(6 downto 0) & gnss_pps_i;
		-- find rising edge
		if ((gnss_pps_r(7 downto 2) = "000111") and (gnss_validity_i = '1')) then -- rising edge
			gnss_rising_en_r <= '1';
			rel_cnt_r <= rel_cnt_r + 1;
		else
			gnss_rising_en_r <= '0';
		end if;			
	
		if ((sync_req_i = '1') and (local_clk_sync_r = '0') and (gnss_validity_i = '1') and (local_clk_validity_i = '1') and (gnss_rising_en_r = '1')) then	-- Is sync pending and pps rising edge
			local_clk_sync_r <= '1';
			current_local_date_r <= unsigned(current_gnss_date_i);
			sync_start_date_msb_o <= current_gnss_date_i(31 downto 16);
			sync_start_date_lsb_o <= current_gnss_date_i(15 downto 0);
		else
			-- Local clock is active, update
			if local_pps_cnt_i = (CLK_PERIOD_PER_PPS-1) then
				current_local_date_r <= current_local_date_r + 1;
			end if;
			if (local_clk_sync_r = '0') then
				sync_start_date_msb_o <= (others => '0');
				sync_start_date_lsb_o <= (others => '0');			
			end if;
		end if;
	end if;
end process;

gnss_rising_en_o <= gnss_rising_en_r;
sync_status_o <= local_clk_sync_r;	
current_local_date_o <= current_local_date_r;
rel_cnt_o <= std_logic_vector(rel_cnt_r);
	
end rtl;
