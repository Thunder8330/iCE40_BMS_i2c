library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
--use ieee.numeric_std.all;

entity SD_LOW_LEVEL_DATA_DRIVER is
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
end SD_LOW_LEVEL_DATA_DRIVER;

architecture rtl of SD_LOW_LEVEL_DATA_DRIVER is
  component crc16_calc is
    port (
  	 -- I/O signals to the external SD card.
  	 clk_i		  : in std_logic;
  	 clk_en		  : in std_logic;
     data_i       : in std_logic;
  	 reset		  : in std_logic;
  	 data_crc_i   : in std_logic;
  	 crc_out		  : out std_logic
  	 );
  end component;

  component CRC_CHECK is
    port (
  	 -- I/O signals to the external SD card.
  	 clk_i		  : in std_logic;
  	 clk_en_i	  : in std_logic;
     rst_i      : in std_logic;
     data_i     : in std_logic_vector(3 downto 0);
  	 crc_i      : in std_logic_vector(3 downto 0);
  	 match_o    : out std_logic
  	 );
  end component;

type fsm_state_t is (
    STARTUP_s,
    IDLE_s,
    WAIT_FOR_DATA_s,
    GET_DATA_s,
		SEND_DATA_s,
		SEND_MSB_s,
		SEND_LSB_s,
		SEND_CRC_s,
    CHECK_CRC_s,
    WAIT_FOR_ACK_s,
		CHECK_CRC_STATUS_s,
		STATUS_RX_s,
		TIME_OUT_s
  );

signal state_r : fsm_state_t;
signal rtn_state_r : fsm_state_t;

signal reset_crc_r : std_logic;
signal data_crc_en_r : std_logic;
signal dat_crc_r : std_logic_vector(3 downto 0);
signal dat_crc_align_r : std_logic_vector(3 downto 0);

signal bitcnt_r : integer range 0 to 1040;

signal crc_match_r : std_logic;

signal dat_i_r : std_logic_vector(3 downto 0);
signal dat_o_r : std_logic_vector(3 downto 0);
signal dat_r : std_logic_vector(3 downto 0);

signal mux_dat_crc_sel_r : std_logic;
signal mux_dat_en_r :	std_logic;
signal data_r : std_logic_vector(7 downto 0);

signal nibble_cnt_r : integer range 0 to 1;

signal crc_status_r : std_logic_vector(2 downto 0);

signal error_r : std_logic;
signal resp_time_out_cnt : integer range 0 to 500000;

begin


CRC16_CALC_bit0 : crc16_calc port map(clk_i,clk_sd_n_en_i,dat_o_r(0),reset_crc_r,data_crc_en_r,dat_crc_r(0));
CRC16_CALC_bit1 : crc16_calc port map(clk_i,clk_sd_n_en_i,dat_o_r(1),reset_crc_r,data_crc_en_r,dat_crc_r(1));
CRC16_CALC_bit2 : crc16_calc port map(clk_i,clk_sd_n_en_i,dat_o_r(2),reset_crc_r,data_crc_en_r,dat_crc_r(2));
CRC16_CALC_bit3 : crc16_calc port map(clk_i,clk_sd_n_en_i,dat_o_r(3),reset_crc_r,data_crc_en_r,dat_crc_r(3));

CRC_CHECK_inst : CRC_CHECK port map(clk_i,not(data_crc_en_r),reset_crc_r,dat_i_r,dat_crc_align_r,crc_match_r);


with mux_dat_crc_sel_r select
	dat_r <=  dat_o_r     	when '0',
						dat_crc_r    	when '1';

with mux_dat_en_r select
	dat_io <= "ZZZZ"				when '0',
						dat_r     		when '1';

error_o <= error_r;

--test1 <= data_crc_en_r;
test3 <= dat_i_r(0);
test2 <= mux_dat_en_r;
--test3 <= data_crc_en_r;
test4 <= mux_dat_crc_sel_r;

	process(clk_i,rst_i)
	begin
	if rst_i = '1' then
		mux_dat_crc_sel_r <= '0';
		mux_dat_en_r <= '1';
		dat_o_r <= "1111";
    busy_o <= '0';
    reset_crc_r <= '1';
    data_crc_en_r <= '0';
		sd_nbusy_o <= '0';
		error_r <= '0';
		state_r <= STARTUP_s;
	elsif rising_edge(clk_i) then
    dat_i_r <= dat_io;
		sd_nbusy_o <= dat_i_r(0);
		dat_crc_align_r <= dat_crc_r;
	elsif falling_edge(clk_i) then
		case state_r is
			when STARTUP_s =>
				mux_dat_crc_sel_r <= '0';
				mux_dat_en_r <= '0';
				dat_o_r <= "1111";
        busy_o <= '0';
        error_r <= '0';
        reset_crc_r <= '1';
        data_crc_en_r <= '0';
        data_en_o <= '0';
        state_r <= IDLE_s;

	    when IDLE_s =>
				if init_en_i = '1' Then
					mux_dat_crc_sel_r <= '0';
					mux_dat_en_r <= '1';
					dat_o_r <= "1111";
				else
					mux_dat_crc_sel_r <= '0';
					mux_dat_en_r <= '0';
					dat_o_r <= x"0";
					if data_rx_en_i = '1' Then			-- Data line driver is reading data from the card
						busy_o <= '1';
                        error_r <= '0';
                        state_r <= WAIT_FOR_DATA_s;
                    elsif data_tx_en_i = '1' Then 			-- Data line driver is writing to the card
						busy_o <= '1';
                        error_r <= '0';
						dat_o_r <= "1111";
                        state_r <= SEND_DATA_s;
					else
						busy_o <= '0';
                    end if;
				end if;
				reset_crc_r <= '1';


			when SEND_DATA_s =>
				mux_dat_crc_sel_r <= '0';
				mux_dat_en_r <= '1';
				if data_en_i = '1' Then
					dat_o_r <= "0000";		-- Send start bit
					data_r <= data_in_i;	-- latch data to send
					data_i_ack_o <= '1';
					bitcnt_r <= 1040;
					state_r <= SEND_MSB_s;
				end if;

			when SEND_MSB_s =>
				reset_crc_r <= '0';
				data_crc_en_r <= '1';
				dat_o_r <= data_r(7 downto 4);
				bitcnt_r <= bitcnt_r - 1;
				state_r <= SEND_LSB_s;
					-- Data received, start sequence. 8 bit data shall be sent to card each 2 SD Card clock period
				data_i_ack_o <= '0';


			when SEND_LSB_s =>
				bitcnt_r <= bitcnt_r - 1;
				dat_o_r <= data_r(3 downto 0);
				if ((data_en_i = '1') and (bitcnt_r /= 17)) Then
					data_r <= data_in_i;	-- latch data to send
					data_i_ack_o <= '1';
					state_r <= SEND_MSB_s;
				else
					-- No more data, send crc
					state_r <= SEND_CRC_s;
				end if;

			when SEND_CRC_s =>
				data_crc_en_r <= '0';
				if bitcnt_r /= 0 then
					mux_dat_crc_sel_r <= '1';
                    bitcnt_r <= bitcnt_r - 1;
				else
					mux_dat_crc_sel_r <= '0';
					dat_o_r <= "1111";
					resp_time_out_cnt <= 500;
					state_r <= CHECK_CRC_STATUS_s;
				end if;

			when CHECK_CRC_STATUS_s =>
				mux_dat_en_r <= '0';
				reset_crc_r <= '1';
				if dat_i_r(0) = '0' Then
					bitcnt_r <= 3;
					state_r <= STATUS_RX_s;
				end if;
				resp_time_out_cnt <= resp_time_out_cnt - 1;
				if resp_time_out_cnt = 0 Then
					state_r <= TIME_OUT_s;
				end if;

			when STATUS_RX_s =>
				if bitcnt_r /= 0 then
					bitcnt_r <= bitcnt_r - 1;
					crc_status_r <= crc_status_r(1 downto 0) & dat_i_r(0);
				else
					if dat_i_r(0) ='1' Then
						if crc_status_r = "010" Then
							error_r <= '0';
						else
							error_r <= '1';
						end if;
						data_end_of_blk_o	<= '1';
						state_r <= WAIT_FOR_ACK_s;
					end if;
				end if;

	    when WAIT_FOR_DATA_s =>
	      data_en_o <= '0';
        if dat_i_r(0) = '0' Then
          state_r <= GET_DATA_s;
          reset_crc_r <= '0';
          data_crc_en_r <= '1';
          bitcnt_r <= 1040;
          nibble_cnt_r <= 1;
        end if;

	    when GET_DATA_s =>
        nibble_cnt_r <= nibble_cnt_r + 1;	-- Something to do to simplify
        if nibble_cnt_r = 0 Then
					data_out_o <= data_r(3 downto 0) & dat_i_r;
          data_en_o <= '1';
        else
           data_r(3 downto 0) <= dat_i_r;
          data_en_o <= '0';
        end if;
        if bitcnt_r /= 17 then
          bitcnt_r <= bitcnt_r - 1;
        else
          data_crc_en_r <= '0';
          state_r <= CHECK_CRC_s;
        end if;

	    when CHECK_CRC_s =>
				data_en_o <= '0';
        if bitcnt_r /= 0 then
          bitcnt_r <= bitcnt_r - 1;
        else
          if crc_match_r = '0' Then
            --error_r <= '1'; -- Error on CRC Read !!
          end if;
          reset_crc_r <= '1';
          data_crc_en_r <= '0';
          state_r <= WAIT_FOR_ACK_s;
        end if;

	    when WAIT_FOR_ACK_s =>
				data_end_of_blk_o	<= '0';
		    if dat_i_r(0) = '1' then
					mux_dat_crc_sel_r <= '0';
					mux_dat_en_r <= '0';
					reset_crc_r <= '1';
	        if ((data_rx_en_i = '0') and (data_tx_en_i = '0')) Then
	          state_r <= IDLE_s;
					elsif data_rx_en_i = '1' then
						state_r <= WAIT_FOR_DATA_s;
	        end if;
				end if;

				when TIME_OUT_s =>
					error_r <= '1';
					state_r <= IDLE_s;

			when others =>

		end case;

	end if;
	end process;

end rtl;
