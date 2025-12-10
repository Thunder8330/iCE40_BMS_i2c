library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
--use ieee.numeric_std.all;

entity SD_LL_DRIVER is
	port(
		clk_i				: in std_logic;
		rst_i  				: in STD_LOGIC;
		
		sd_clk_sel_i		: in std_logic;
		
		cmd_en_i            : in std_logic;
		cmd_id_i            : in std_logic_vector(5 downto 0);
		cmd_argument_i      : in std_logic_vector(31 downto 0);
		
		cmd_busy_o          : out std_logic;
		cmd_error_o         : out std_logic;
		response_o          : out std_logic_vector(31 downto 0);		
		
		data_rx_en_i		: in std_logic;
		data_tx_en_i		: in std_logic;
		data_busy_o			: out std_logic;

		-- Interface to DMA
		sd_data_o			: out std_logic_vector(7 downto 0);
		sd_data_rd_en_o	    : out std_logic;
		
		sd_data_i			: in std_logic_vector(7 downto 0);
		sd_data_wr_en_i	    : in std_logic;	
		sd_data_ack_o		: out std_logic;
		
		-- SD Phy		
		sd_clk_o			: out std_logic;
		cmd_io        		: inout std_logic;		
		sd_dat_io			: inout std_logic_vector(3 downto 0);	

		test1		      	: out std_logic;
		test2		      	: out std_logic;
		test3		      	: out std_logic;
		test4		      	: out std_logic
		);
end SD_LL_DRIVER;

architecture rtl of SD_LL_DRIVER is
component CLK_SD_GEN is
  	port(
      clk_i					: in STD_LOGIC;
  		rst_i				: in STD_LOGIC;
  		clk_sel_i			: in STD_LOGIC;
  		clk_sd_o			: out STD_LOGIC;
  		clk_sd_p_en_o		: out STD_LOGIC;
  		clk_sd_n_en_o		: out STD_LOGIC
	);
end component;

component SD_CMD_LOW_LEVEL_DRIVER is
   port(
		clk_i				: in std_logic;
		rst_i  				: in STD_LOGIC;
		clk_sd_p_en_i		: in STD_LOGIC;
		clk_sd_n_en_i		: in STD_LOGIC;
		-- Internal interface
		-- Command control
		cmd_en_i  			: in  std_logic;
		cmd_busy_o  		: out std_logic;
		-- command data in
		cmd_id_i				: in  std_logic_vector(5 downto 0);
		cmd_argument_i		: in  std_logic_vector(31 downto 0);
		-- command data out
		response_o			: out std_logic_vector(31 downto 0);
		cid_csd_reg_o		: out std_logic_vector(126 downto 0);
		error_o				: out std_logic;
		sd_nbusy_i 			: in  std_logic;

		cmd_io        		: inout   std_logic;

		test1		      	: out std_logic;
		test2		      	: out std_logic;
		test3		      	: out std_logic;
		test4		      	: out std_logic
   );
end component;

component SD_LOW_LEVEL_DATA_DRIVER is
 port(
	clk_i					: in std_logic;
	rst_i  				: in STD_LOGIC;
	clk_sd_p_en_i	: in STD_LOGIC;
	clk_sd_n_en_i	: in STD_LOGIC;

	-- SD low level driver control
	data_rx_en_i  : in std_logic;
	data_tx_en_i  : in std_logic;
	busy_o        : out std_logic;
	error_o       : out std_logic;
	sd_nbusy_o 		: out std_logic;

	dat_io	  	  : inout   std_logic_vector(3 downto 0);

	-- Data output (Sent by the Card)
	data_out_o    : out std_logic_vector(7 downto 0);
	data_en_o     : out std_logic;

	-- Data input (Sent to the Card)
	data_in_i     : in std_logic_vector(7 downto 0);
	data_en_i     : in std_logic;
	  data_i_ack_o	: out std_logic;
		data_end_of_blk_o	: out std_logic;

	init_en_i			: in std_logic;

	test1		      : out std_logic;
	  test2		      : out std_logic;
	  test3		      : out std_logic;
	  test4		      : out std_logic
	);
end component;


signal sd_clk_r         : std_logic;

-- Low level SD card interface
-- Common signals

signal cid_csd_reg_r    : std_logic_vector(126 downto 0);

signal sd_nbusy_r       : std_logic;
signal ll_error_r           : std_logic;

signal data_busy_r       : std_logic;
signal cmd_busy_r       : std_logic;
signal cmd_error_r       : std_logic;
signal data_tx_en_r       : std_logic;
signal data_rx_en_r       : std_logic;
signal cmd_en_r         : std_logic;
	

begin

--test2 <= data_read_en_r;
--test3 <= sd_clk_r;

sd_clk_o <= sd_clk_r;


	CLK_SD_GEN_inst : CLK_SD_GEN
	port map(
	  clk_i,rst_i,
	  sd_clk_sel_i,sd_clk_r,
	  open,open
	);
	
	SD_CMD_LOW_LEVEL_DRIVER_inst: SD_CMD_LOW_LEVEL_DRIVER
	port map(
	  sd_clk_r,rst_i,'0','0',
	  cmd_en_r, cmd_busy_r,
	  cmd_id_i,cmd_argument_i,
	  response_o,cid_csd_reg_r,cmd_error_r,sd_nbusy_r,
	  cmd_io,
	  open,test2,open,test4
	);
	
	SD_LOW_LEVEL_DATA_DRIVER_inst : SD_LOW_LEVEL_DATA_DRIVER
	port map(
	  sd_clk_r,rst_i,'0','0',
	  data_rx_en_r,data_tx_en_r,data_busy_r,ll_error_r,sd_nbusy_r,
	  sd_dat_io,
	  sd_data_o,sd_data_rd_en_o,
	  sd_data_i,sd_data_wr_en_i,sd_data_ack_o,open, --
	  '0',
	  open,open,test3,open
	);


process(sd_clk_r,rst_i)
begin
    if rst_i = '1' then
        data_busy_o <= '0';
        cmd_busy_o <= '0';
        data_tx_en_r <= '0';
        data_rx_en_r <= '0';
        cmd_error_o <= '0';
        cmd_en_r <= '0';
    elsif rising_edge(sd_clk_r) then
        data_busy_o <= data_busy_r;
        cmd_busy_o <= cmd_busy_r;
        cmd_error_o <= cmd_error_r;
        data_tx_en_r <= data_tx_en_i;
        data_rx_en_r <= data_rx_en_i;
        cmd_en_r <= cmd_en_i;
    end if;
end process;
end rtl;
