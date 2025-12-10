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
	
-- Phy signals
	spi_cs_i		: in std_logic;
	spi_sclk_i		: in std_logic;
	spi_sdi_i		: in std_logic;		  
	spi_sdo_o		: out std_logic;			  	  
	

-- debug
	test1 : out std_logic;
	test2 : out std_logic;
	test3 : out std_logic;
	test4 : out std_logic	
   );
end SPI_handler;


architecture rtl of SPI_handler is

component Two_port_SRAM_32x8bits is
    port(
        WD : in std_logic_vector(7 downto 0);
        RD : out std_logic_vector(7 downto 0);
        WEN : in std_logic;
        REN : in std_logic;
        WADDR:   in std_logic_vector(3 downto 0);
        RADDR:   in std_logic_vector(3 downto 0);
        RWCLK   : in std_logic;
        RESET   : in std_logic
        );  
end component;


	
signal sram_rdata_r : std_logic_vector(7 downto 0);
signal sram_wdata_r : std_logic_vector(7 downto 0);
signal sram_ren_r 	: std_logic;
signal sram_wen_r 	: std_logic;
signal sram_addr_r 	: std_logic_vector(4 downto 0);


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


	
signal spi_data_en_r : std_logic;
signal spi_busy_r	 : std_logic;

type sm_state_t is (
	STARTUP_s,
	IDLE_s,
	WAIT_ADDR_s,
	LATCH_ADDR_s,
	WRITE_DATA_s,
	READ_DATA_s
	);
	
	
signal state_r : sm_state_t;

begin

Two_port_SRAM_32x8bits_inst : Two_port_SRAM_32x8bits
port map(
	sram_wdata_r,sram_rdata_r,sram_wen_r,sram_ren_r,
	sram_addr_r(3 downto 0),sram_addr_r(3 downto 0),
	clk_i,rst_i
	);

SPI_SLAVE_inst : SPI_SLAVE
port map(
	clk_i,rst_i,
	spi_cs_i,spi_sclk_i,spi_sdi_i,spi_sdo_o,
	sram_rdata_r,sram_wdata_r,
	spi_data_en_r,
	spi_busy_r,
	open,open,open,open
	);

process(rst_i,Clk_i)
begin
	if rst_i = '0' then
		state_r <= STARTUP_s;
		
	elsif rising_edge(Clk_i) then
	
		case state_r is
			when STARTUP_s =>
				state_r <= IDLE_s;
				sram_wen_r <= '0';
				sram_ren_r <= '0';
				
			when IDLE_s =>
				if spi_busy_r = '1' then
					-- SPI reception begin
					state_r <= WAIT_ADDR_s;
				else
					sram_wen_r <= '0';
					sram_ren_r <= '0';				
				end if;
				
			when WAIT_ADDR_s =>
				if spi_data_en_r = '1' then
					-- address received, latch to register.
					sram_addr_r <= '0' & sram_wdata_r(3 downto 0);			
					if sram_wdata_r(7) = '1' then
						state_r <= WRITE_DATA_s;
					else
						state_r <= READ_DATA_s;
						sram_ren_r <= '1';
					end if;
				end if;

			when LATCH_ADDR_s =>

				
				
			when WRITE_DATA_s =>
				if spi_data_en_r = '1' and sram_addr_r(4) = '0' then
					sram_wen_r <= '1';
				elsif sram_wen_r = '1' then
					sram_addr_r <= std_logic_vector(unsigned(sram_addr_r) + 1);
					sram_wen_r <= '0';
				end if;
				if spi_busy_r = '0' then
					state_r <= IDLE_s;
				end if;
			
			when READ_DATA_s =>
				if spi_data_en_r = '1' and sram_addr_r(4) = '0' then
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
