library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


-- Send/receive data on spi bus.
-- No protocol, raw data transfer
entity SPI_handler is
   port (
-- Common signals  
    Clk_i       : in  std_logic;
	rst_i 		: in  std_logic;
	
-- CM4 Phy signals
	cm4_spi_cs_i		: in std_logic;
	cm4_spi_sclk_i		: in std_logic;
	cm4_spi_sdi_i		: in std_logic;		  
	cm4_spi_sdo_o		: out std_logic;	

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
	local_alarm_date_o		: out std_logic_vector(31 downto 0);
	

-- debug
	test1 : out std_logic;
	test2 : out std_logic;
	test3 : out std_logic;
	test4 : out std_logic	
   );
end SPI_handler;

architecture rtl of SPI_handler is

component Register_mapping is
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
end component;


	
signal sram_rdata_r : std_logic_vector(7 downto 0);
signal sram_wdata_r : std_logic_vector(7 downto 0);
signal sram_ren_r 	: std_logic;
signal sram_wen_r 	: std_logic;
signal sram_addr_r 	: std_logic_vector(5 downto 0);

signal mem_latch_r : std_logic;


component SPI_SLAVE is
   port (
-- Common signals  
    Clk_i       : in  std_logic;
	rst_i 		: in  std_logic;
	
-- Phy signals
	spi_cs_i		: in std_logic;
	spi_sclk_i		: in std_logic;
	spi_sdi_i		: in std_logic;		  
	spi_sdo_o		: out std_logic;		  	  
	
-- Interface
	spi_data_i			: in std_logic_vector(7 downto 0);
	spi_data_o			: out std_logic_vector(7 downto 0);
	-- spi_add_o			: out std_logic_vector(6 downto 0);
	spi_data_en_o		: out std_logic;
	-- spi_rw_o			: out std_logic;
	spi_busy_o			: out std_logic;
	
-- debug
	test1 : out std_logic;
	test2 : out std_logic;
	test3 : out std_logic;
	test4 : out std_logic	
   );
end component;


	
signal spi_data_en_r 	: std_logic;
signal spi_busy_r	 	: std_logic;
signal rw_r				: std_logic;
signal spi_sdo_r 		: std_logic;

type sm_state_t is (
	STARTUP_s,
	IDLE_s,
	WAIT_ADDR_s,
	WRITE_DATA_s,
	READ_DATA_s
	);
	
	
signal state_r : sm_state_t;

begin

Register_mapping_inst : Register_mapping
port map(
	sram_wdata_r,sram_rdata_r,sram_wen_r,sram_ren_r,
	sram_addr_r(4 downto 0),
	clk_i,
	mem_latch_r,
	gnss_flag_reg_i,local_time_flag_reg_i,local_current_date_sec_i,local_current_date_usec_i,local_sync_date_i,local_time_offset_i,local_clock_drift_i,clock_drift_countdown_i,
	lead_second_data_i,
	resync_reg_o,local_alarm_date_o
	);

SPI_SLAVE_inst : SPI_SLAVE
port map(
	clk_i,rst_i,
	cm4_spi_cs_i,cm4_spi_sclk_i,cm4_spi_sdi_i,cm4_spi_sdo_o,
	sram_rdata_r,sram_wdata_r,
	spi_data_en_r,
	spi_busy_r,
	open,open,open,open
	);

-- spi_sdo_o <= spi_sdo_r when (rw_r = '0') else '0';

process(rst_i,Clk_i)
begin
	if rst_i = '0' then
		state_r <= STARTUP_s;
		mem_latch_r <= '0';	
		rw_r <= '0';
	elsif rising_edge(Clk_i) then
	
		case state_r is
			when STARTUP_s =>
				state_r <= IDLE_s;
				sram_wen_r <= '0';
				sram_ren_r <= '0';
				mem_latch_r <= '0';	
				
			when IDLE_s =>
				if spi_busy_r = '1' then
					-- SPI reception begin
					mem_latch_r <= '1';					
					state_r <= WAIT_ADDR_s;
				else
					sram_wen_r <= '0';
					sram_ren_r <= '0';		
					test1 <= '0';					
				end if;
				
			when WAIT_ADDR_s =>
				mem_latch_r <= '0';								
				if spi_data_en_r = '1' then
					-- address received, latch to register.
					sram_addr_r <= '0' & "00000";--sram_wdata_r(4 downto 0);
					rw_r <= sram_wdata_r(7);
					if sram_wdata_r(7) = '1' then
						state_r <= WRITE_DATA_s;
						test1 <= '1';
					else
						state_r <= READ_DATA_s;
						sram_ren_r <= '1';
					end if;
				end if;			
				
			when WRITE_DATA_s =>
				if spi_data_en_r = '1' and sram_addr_r(5) = '0' then
					sram_wen_r <= '1';
				elsif sram_wen_r = '1' then
					sram_addr_r <= std_logic_vector(unsigned(sram_addr_r) + 1);
					sram_wen_r <= '0';
				end if;
				if spi_busy_r = '0' then
					state_r <= IDLE_s;
				end if;
			
			when READ_DATA_s =>
				if spi_data_en_r = '1' and sram_addr_r(5) = '0' then
					sram_ren_r <= '1';
				elsif sram_ren_r = '1' then
					sram_addr_r <= std_logic_vector(unsigned(sram_addr_r) + 1);
					sram_ren_r <= '0';
				end if;
				if spi_busy_r = '0' then
					state_r <= IDLE_s;
				end if;
				

							
		end case;
	end if;
end process;


end architecture;
