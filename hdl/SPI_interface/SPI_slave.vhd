library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


-- Send/receive data on spi bus.
-- No protocol, raw data transfer
entity SPI_SLAVE is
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
end SPI_SLAVE;


architecture rtl of SPI_SLAVE is

type sm_state_t is (
	STARTUP_s,
	IDLE_s,
	WAIT_CLK_RISING_EDGE_s,
	WAIT_CLK_FALLING_EDGE_s,
	LOAD_NEXT_WORD_s
	);
	
	
signal state_r : sm_state_t;

signal bit_cnt_r : integer range 0 to 32;

signal spi_sclk_r : std_logic_vector(2 downto 0);
signal spi_sdi_r : std_logic_vector(2 downto 0);
signal spi_cs_r : std_logic_vector(2 downto 0);
signal spi_data_i_r : std_logic_vector(7 downto 0);
signal spi_data_o_r : std_logic_vector(7 downto 0);


begin

spi_sdo_o <= spi_data_o_r(7);
-- spi_sdo_o <= spi_sclk_r(2);

process(rst_i,Clk_i)
begin
	if rst_i = '0' then
		spi_busy_o <= '0';
		state_r <= STARTUP_s;
		spi_data_o <= (others => '0');
		spi_data_en_o <= '0';
		spi_data_o_r(7) <= '0';
		
	elsif rising_edge(Clk_i) then
		-- Latch input
		spi_sclk_r <= spi_sclk_r(1 downto 0) & spi_sclk_i;
		spi_sdi_r <= spi_sdi_r(1 downto 0) & spi_sdi_i;
		spi_cs_r <= spi_cs_r(1 downto 0) & spi_cs_i;
	
		case state_r is
			when STARTUP_s =>
				spi_busy_o <= '0';
				state_r <= IDLE_s;
			
			when IDLE_s =>
				-- Wait for master access (check cs pin)
				if spi_cs_r(2) = '0' then
					-- Access start
					bit_cnt_r <= 7;
					spi_data_o_r <= x"00";
					spi_busy_o <= '1';
					state_r <= WAIT_CLK_RISING_EDGE_s;
				else
					-- Wait 
					spi_data_o_r(7) <= '0';
					spi_data_en_o <= '0';
					spi_busy_o <= '0';
				end if;

			when WAIT_CLK_RISING_EDGE_s =>
				if spi_sclk_r(2 downto 1) = "01" then
					-- rising edge detected
					-- latch sdi
					spi_data_i_r <= spi_data_i_r(6 downto 0) & spi_sdi_r(2);				
					if bit_cnt_r = 0 then
						-- Full N bits word received, load next
						spi_data_en_o <= '1';
						spi_data_o <= spi_data_i_r(6 downto 0) & spi_sdi_r(2);
						bit_cnt_r <= 3;		
						state_r <= LOAD_NEXT_WORD_s;					
					else
						spi_data_o_r(7 downto 1) <= spi_data_o_r(6 downto 0);										
						bit_cnt_r <= bit_cnt_r - 1;	
						state_r <= WAIT_CLK_RISING_EDGE_s;
					end if;
				elsif spi_cs_r(2) = '1' then 
					state_r <= IDLE_s;
				end if;


			when WAIT_CLK_FALLING_EDGE_s =>
				if spi_sclk_r(2 downto 1) = "10" then
					-- falling edge detected
					-- shift sdo				
					state_r <= WAIT_CLK_RISING_EDGE_s;
				elsif spi_cs_r(2) = '1' then 
					state_r <= IDLE_s;
				end if;			
			
			when LOAD_NEXT_WORD_s =>
				spi_data_en_o <= '0';
				if bit_cnt_r = 0 then
					bit_cnt_r <= 7;			
					spi_data_o_r <= spi_data_i;		
					state_r <= WAIT_CLK_RISING_EDGE_s;				
				else
					bit_cnt_r <= bit_cnt_r - 1;	
				end if;

				
		end case;
	end if;
end process;


end architecture;
