library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

 
entity FLASH_MEM_LOADER is
   port (
-- Common signals  
    clk_i       : in  std_logic;
	rst_i 		: in  std_logic;

	-- Bootloader switch 
	bootld_start_i	: in std_logic; -- Start bootloader when '0';		
	
-- Control signals
	busy_o 		: out std_logic;
	start_en_i	: in std_logic;
	
-- SPI Phy signals
	spi_cs_o	: out std_logic;
	spi_sclk_o	: out std_logic;
	spi_sdi_i	: in std_logic;		  
	spi_sdo_o	: out std_logic;		  	  
	
-- Interface with Ram memory
	mem_clk_cycle_i	: in std_logic;
	mem_wren_o		: out std_logic;
	mem_addr_o		: out std_logic_vector(15 downto 0);
	mem_data_o		: out std_logic_vector(15 downto 0);
	
-- debug
	test1 : out std_logic;
	test2 : out std_logic;
	test3 : out std_logic;
	test4 : out std_logic	
   );
end FLASH_MEM_LOADER;


architecture rtl of FLASH_MEM_LOADER is

component AFE_SPI is
	generic(
    g_CLKS_PER_BIT : integer := 2
    );
   port (
-- Common signals  
   Clk_i       : in  std_logic;
	rst_i 		: in  std_logic;
	
-- Phy signals
	afe_cs_o		: out std_logic;
	afe_sclk_o	: out std_logic;
	afe_sdi_i	: in std_logic;		  
	afe_sdo_o	: out std_logic;		  	  
	
-- Interface
	spi_data_i			: in std_logic_vector(15 downto 0);
	spi_data_o			: out std_logic_vector(15 downto 0);
	spi_rw_req_i		: in std_logic;
	spi_busy_o			: out std_logic;
	
-- debug
	test1 : out std_logic;
	test2 : out std_logic;
	test3 : out std_logic;
	test4 : out std_logic	
   );
end component;

type sm_state_t is (
	STARTUP_s,
	IDLE_s,
	SEND_BOOT_CMD_MSB_s,
    SEND_BOOT_CMD_LSB_s,
	GET_BOOT_NEW_WORD_s,
	
	WAIT_CMD_COMPLETED_s,
	SEND_TO_SPI_s,
	WRITE_MEM_s,
	WAIT_MEM_WRITE_END_s,
	END_s
	);
	
	
signal state_r : sm_state_t;
signal rtn_state_r : sm_state_t;

signal mem_addr_r			:  std_logic_vector(14 downto 0);

signal spi_datai_r			:  std_logic_vector(15 downto 0);
signal spi_datao_r			:  std_logic_vector(15 downto 0);
signal spi_rw_req_r		:  std_logic;
signal spi_busy_r			:  std_logic;

signal addr_sent_r : std_logic;

signal dword_cnt_r : unsigned(11 downto 0);


begin

mem_addr_o <= mem_addr_r & '0';

SPI_DRIVER_inst: AFE_SPI
generic map(
	1
	)
port map(
	clk_i,rst_i,
	open,spi_sclk_o,spi_sdi_i,spi_sdo_o,
	spi_datai_r,spi_datao_r,spi_rw_req_r,spi_busy_r,
	open,open,open,open
	);
	
process(rst_i,Clk_i)
begin
	if rst_i = '0' then
		busy_o <= '1';
		mem_wren_o <= '0';
		spi_rw_req_r <= '0';
		spi_cs_o <= '1';
		state_r <= STARTUP_s;
	elsif rising_edge(Clk_i) then
		case state_r is
			when STARTUP_s =>
				busy_o <= '1';
				
				state_r <= IDLE_s;
			
			when IDLE_s =>
				--if start_en_i = '1' then
					state_r <= SEND_BOOT_CMD_MSB_s;
					busy_o <= '1';
					spi_cs_o <= '0';
				--else
				--end if;
				
			when SEND_BOOT_CMD_MSB_s =>
				addr_sent_r <= '0';
				--dword_cnt_r <= x"400";
				mem_addr_r <= x"000" & "000";
				if bootld_start_i = '0' then
					spi_datai_r <= x"0300";--x"03000000" msb load
				else
					spi_datai_r <= x"0304";--x"03040006" msb load
				end if;
				spi_rw_req_r <= '1';
				state_r <= SEND_TO_SPI_s;
				rtn_state_r <= SEND_BOOT_CMD_LSB_s;

			when SEND_BOOT_CMD_LSB_s =>
				addr_sent_r <= '0';
				if bootld_start_i = '0' then
					spi_datai_r <= x"0000";--x"03000000" lsb load
				else
					spi_datai_r <= x"0006";--x"03040006" lsb load
				end if;
				spi_rw_req_r <= '1';
				state_r <= SEND_TO_SPI_s;
				rtn_state_r <= GET_BOOT_NEW_WORD_s;			
			
			
			when GET_BOOT_NEW_WORD_s =>
				if (mem_addr_r = x"0E0" & "000" ) then -- Issue with last word TODO
					spi_cs_o <= '1';
					state_r <= END_s;--SEND_APP_CMD_s; -- Useless to load app directly ?
				else
					--dword_cnt_r <= dword_cnt_r - 1;
					spi_datai_r <= x"0000";
					spi_rw_req_r <= '1';
					state_r <= SEND_TO_SPI_s;
					rtn_state_r <= GET_BOOT_NEW_WORD_s;		
				end if;		
			
			
			when SEND_TO_SPI_s =>
				if spi_busy_r = '1' then
					spi_rw_req_r <= '0';
					state_r <= WAIT_CMD_COMPLETED_s;
				end if;
				
			when WAIT_CMD_COMPLETED_s =>
				if spi_busy_r = '0' then
					if (addr_sent_r = '1') then
						state_r <= WRITE_MEM_s;
					else
						addr_sent_r <= '1';
						state_r <= rtn_state_r;
					end if;
				end if; 
				
				
			when WRITE_MEM_s =>
				if mem_clk_cycle_i = '0' then
					mem_wren_o <= '1';
					mem_data_o <= spi_datao_r;
					state_r <= WAIT_MEM_WRITE_END_s;
				end if;
				
			when WAIT_MEM_WRITE_END_s =>
				if mem_clk_cycle_i = '0' then
					mem_wren_o <= '0';
					mem_addr_r(13 downto 0) <= std_logic_vector(unsigned(mem_addr_r(13 downto 0)) +1);
					state_r <= rtn_state_r;
				end if;
				
			when others =>
				spi_cs_o <= '1';
				busy_o <= '0';
				
		end case;
	end if;
end process;


end architecture;
