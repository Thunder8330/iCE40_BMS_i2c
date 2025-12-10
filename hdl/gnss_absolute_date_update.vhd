library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity gnss_absolute_date_update is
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
end gnss_absolute_date_update;

architecture rtl of gnss_absolute_date_update is

signal gnss_date_status_r : std_logic;
signal gnss_pps_r : std_logic_vector(7 downto 0);
signal gnss_rising_en_r: std_logic;

type fsm_state_t is (
    STARTUP_s,
	IDLE_s,
	WAIT_GNSS_PPS_s
);

signal state_r : fsm_state_t;

begin
gnss_date_status_o <= gnss_date_status_r;

process(clk_i,rst_i)
begin
	if rst_i = '0' then
		gnss_date_status_r <= '0';
		gnss_date_o <= (others =>'0');
		gnss_rising_en_r <= '0';
		state_r <= STARTUP_s;
	elsif rising_edge(clk_i) then
		-- Latch input signal
		gnss_pps_r <= gnss_pps_r(6 downto 0) & gnss_pps_i;
		-- find rising edge
		if gnss_pps_r(7 downto 2) = "000011" then -- TODO Latching of date shall be controlled better way
			gnss_rising_en_r <= '1';
		else
			gnss_rising_en_r <= '0';
		end if;	
		
		case state_r is
		
			when STARTUP_s =>
				gnss_date_status_r <= '0';
				gnss_date_o <= (others =>'0');
				-- Wait for gnss pps to start
				if gnss_rising_en_r = '1' then
					state_r <= IDLE_s;
				end if;
				
			when IDLE_s =>
				-- Wait for software gnss absolute date update.
				-- Received
				if gnss_date_update_i = '1' then
					-- regular behavour, go next state
					state_r <= WAIT_GNSS_PPS_s;
				end if;
				if gnss_rising_en_r = '1' then
					-- No absolute date update, wrong behaviour, still waiting for date update
					gnss_date_status_r <= '0';
					gnss_date_o <= (others =>'0');
				end if;
					
			when WAIT_GNSS_PPS_s =>
				-- Wait for gnss pps to continue
				if gnss_rising_en_r = '1' then
					-- Received, valid absolute date (1 received between 2 gnss pps)
					gnss_date_status_r <= '1';
					gnss_date_o <= gnss_date_value_i;
					state_r <= IDLE_s;
				end if;				
				if gnss_date_update_i = '1' then
					-- 2 consecutive date received, wrong behaviour, restart fsm
					gnss_date_status_r <= '0';
					gnss_date_o <= (others =>'0');
					state_r <= STARTUP_s;
				end if;				
		end case;
	end if;
end process;
	
end rtl;
