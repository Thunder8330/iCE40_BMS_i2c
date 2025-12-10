library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

 
entity AFE_SPI is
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
end AFE_SPI;


architecture rtl of AFE_SPI is

type sm_state_t is (
	STARTUP_s,
	IDLE_s,
	CS_ACTIVE_s,
	SEND_ADDR_s,
	SEND_DATA_s,
	
	SEND_BIT_s,
	RECEIVE_BIT_s,
	END_COM_s,
	
	RELEASE_CS_s,
	
	CLK_PULSE_HIGH_s,
	CLK_PULSE_LOW_s,
	WAIT_HALF_PERIOD_s,
    WAIT_CYCLE_s
	);
	
	
signal state_r : sm_state_t;
signal rtn_state_r : sm_state_t;
signal save_state_r : sm_state_t;

--signal r_Clk_Count : integer range 0 to g_CLKS_PER_BIT+1 := 0;

signal bit_cnt_r : integer range 0 to 16;
signal spi_tx_reg_r : std_logic_vector(15 downto 0);

signal tx_en_r : std_logic;

signal tx_rx_cmd_r : std_logic;


begin
	
process(rst_i,Clk_i)
begin
	if rst_i = '0' then
		spi_busy_o <= '0';
		state_r <= STARTUP_s;
		afe_cs_o <= '1';
		afe_sclk_o <= '0';
		afe_sdo_o <= '0';
		--spi_data_o <= x"0000";
		
	elsif rising_edge(Clk_i) then
		case state_r is
			when STARTUP_s =>
				spi_busy_o <= '0';
				afe_sclk_o <= '0';
				state_r <= IDLE_s;
			
			when IDLE_s =>
				if spi_rw_req_i = '1' then
					tx_rx_cmd_r <= '1';
				-- tells TX controller is busy
					spi_busy_o <= '1';
				-- Latch input data
					spi_tx_reg_r <= spi_data_i;
				-- Activate CS
					afe_cs_o <= '0';
--					r_Clk_Count <= g_CLKS_PER_BIT;
					state_r <= SEND_DATA_s;
				else
					afe_sclk_o <= '0';
					spi_busy_o <= '0';
				end if;


			when SEND_DATA_s =>
				bit_cnt_r <= 16;
				state_r <= CLK_PULSE_LOW_s;
				save_state_r <= END_COM_s;			
			
			when END_COM_s =>
				state_r <= RELEASE_CS_s;	
					
			when RELEASE_CS_s =>		
				afe_cs_o <= '1';
				state_r <= IDLE_s;

			when SEND_BIT_s =>


			when CLK_PULSE_LOW_s =>	
				if bit_cnt_r = 0 then
					afe_sclk_o <= '0';
					spi_data_o <= spi_tx_reg_r;
					state_r <= RELEASE_CS_s;
				else
					afe_sclk_o <= '0';
					bit_cnt_r <= bit_cnt_r - 1;
					afe_sdo_o <= spi_tx_reg_r(15);
--					r_Clk_Count <= g_CLKS_PER_BIT;
					state_r <= CLK_PULSE_HIGH_s;--WAIT_HALF_PERIOD_s;
					rtn_state_r <= CLK_PULSE_HIGH_s;					
				end if;		
			
			when CLK_PULSE_HIGH_s =>
				afe_sclk_o <= '1';
				spi_tx_reg_r <= spi_tx_reg_r(14 downto 0) & afe_sdi_i;	
--				r_Clk_Count <= g_CLKS_PER_BIT;
				state_r <= CLK_PULSE_LOW_s;--WAIT_HALF_PERIOD_s;
--				rtn_state_r <= CLK_PULSE_LOW_s;
				
			when WAIT_HALF_PERIOD_s =>
                state_r <= WAIT_CYCLE_s;
            
            when WAIT_CYCLE_s =>
                state_r <= rtn_state_r;

--				if r_Clk_Count = 0 then
--					state_r <= rtn_state_r;
--				else
--					r_Clk_Count <= r_Clk_Count - 1;
--				end if;
				
			when others =>
				state_r <= IDLE_s;
				
		end case;
	end if;
end process;


end architecture;
