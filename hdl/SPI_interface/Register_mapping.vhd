library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity Register_mapping is
    port(
	-- Access
        WD 						: in std_logic_vector(7 downto 0);
        RD 						: out std_logic_vector(7 downto 0);
        WEN 					: in std_logic;
        REN 					: in std_logic;
        ADDR					: in std_logic_vector(4 downto 0);
        RWCLK   				: in std_logic;
		
		mem_latch_i				: in std_logic;
		
	-- Register in
		gnss_flag_reg_i				: in std_logic_vector(7 downto 0);
		local_time_flag_reg_i		: in std_logic_vector(7 downto 0);
		local_current_date_sec_i	: in std_logic_vector(31 downto 0);
		local_current_date_usec_i	: in std_logic_vector(31 downto 0);
		local_sync_date_i			: in std_logic_vector(31 downto 0);
		local_time_offset_i			: in std_logic_vector(31 downto 0);
		local_clock_drift_i			: in std_logic_vector(15 downto 0);
		clock_drift_countdown_i		: in std_logic_vector(7 downto 0);
		
		lead_second_data_i			: in std_logic_vector(15 downto 0);
		
	
	-- Register out
		resync_reg_o			: out std_logic_vector(7 downto 0);
		local_alarm_date_o		: out std_logic_vector(31 downto 0)
	
        ); 
end Register_mapping;

architecture rtl of Register_mapping is

constant chip_id_c 			: std_logic_vector(7 downto 0) := x"90";

constant chip_id_addr_c					: integer := 16#00#;
constant gnss_flag_addr_c				: integer := 16#01#;
constant local_time_flag_addr_c			: integer := 16#02#;
constant local_current_date_sec_addr_c	: integer := 16#08#;
constant local_current_date_usec_addr_c	: integer := 16#04#;
constant local_sync_date_addr_c			: integer := 16#0C#;
constant local_time_offset_addr_c		: integer := 16#10#;
constant local_clock_drift_addr_c		: integer := 16#14#;
constant clock_drift_countdown_addr_c	: integer := 16#16#;
constant lead_second_data_addr_c		: integer := 16#18#;
constant resync_reg_addr_c				: integer := 16#1B#;
constant local_alarm_date_addr_c		: integer := 16#1C#;


signal gnss_flag_reg_r			: std_logic_vector(7 downto 0);
signal local_time_flag_reg_r	: std_logic_vector(7 downto 0);

type mem_t is array (0 to 31) of std_logic_vector(7 downto 0);
  
signal mem_r : mem_t;

signal mem_addr : integer range 0 to 31;

signal wr_acc : std_logic;

begin

wr_acc <= '1' when unsigned(ADDR) > 24 else '0';

process(RWCLK)
begin
	if rising_edge(RWCLK) then
		-- mem_addr <= to_integer(unsigned(ADDR));
		if mem_latch_i = '1' then
			mem_r(chip_id_addr_c) <= chip_id_c;
			mem_r(gnss_flag_addr_c) <= gnss_flag_reg_i;
			mem_r(local_time_flag_addr_c) <= local_time_flag_reg_i;

			mem_r(local_current_date_sec_addr_c) 	<= local_current_date_sec_i(31 downto 24);
			mem_r(local_current_date_sec_addr_c+1) 	<= local_current_date_sec_i(23 downto 16);
			mem_r(local_current_date_sec_addr_c+2) 	<= local_current_date_sec_i(15 downto 8);
			mem_r(local_current_date_sec_addr_c+3) 	<= local_current_date_sec_i(7 downto 0);
			
			mem_r(local_current_date_usec_addr_c) 	<= local_current_date_usec_i(31 downto 24);
			mem_r(local_current_date_usec_addr_c+1) <= local_current_date_usec_i(23 downto 16);
			mem_r(local_current_date_usec_addr_c+2) <= local_current_date_usec_i(15 downto 8);
			mem_r(local_current_date_usec_addr_c+3) <= local_current_date_usec_i(7 downto 0);

			mem_r(local_sync_date_addr_c) 		<= local_sync_date_i(31 downto 24);
			mem_r(local_sync_date_addr_c+1) 	<= local_sync_date_i(23 downto 16);
			mem_r(local_sync_date_addr_c+2) 	<= local_sync_date_i(15 downto 8);
			mem_r(local_sync_date_addr_c+3) 	<= local_sync_date_i(7 downto 0);

			mem_r(local_time_offset_addr_c) 	<= local_time_offset_i(31 downto 24);
			mem_r(local_time_offset_addr_c+1) 	<= local_time_offset_i(23 downto 16);
			mem_r(local_time_offset_addr_c+2) 	<= local_time_offset_i(15 downto 8);
			mem_r(local_time_offset_addr_c+3) 	<= local_time_offset_i(7 downto 0);	
			
			mem_r(local_clock_drift_addr_c) 	<= local_clock_drift_i(15 downto 8);	
			mem_r(local_clock_drift_addr_c+1) 	<= local_clock_drift_i(7 downto 0);	
			
			mem_r(clock_drift_countdown_addr_c) <= clock_drift_countdown_i(7 downto 0);	
			mem_r(lead_second_data_addr_c)		<= lead_second_data_i(15 downto 8);
			mem_r(lead_second_data_addr_c+1)	<= lead_second_data_i(7 downto 0);
			
			
			RD <= x"00";
		elsif (REN = '1') then
			-- case ADDR is
				-- when "00000" => RD <= chip_id_c;
				-- when "00001" => RD <= gnss_flag_reg_i;
				-- when "00010" => RD <= local_time_flag_reg_i;
				-- when others  => RD <= x"FF";
			-- end case;
			RD <= mem_r(to_integer(unsigned(ADDR)));
		elsif ((WEN = '1') and (wr_acc = '1')) then
			mem_r(to_integer(unsigned(ADDR))) <= WD;
			RD <= x"00";
		else
		end if;
	end if;
end process;

end rtl;