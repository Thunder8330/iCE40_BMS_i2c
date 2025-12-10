library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
--use ieee.numeric_std.all;

entity SD_CMD_LOW_LEVEL_DRIVER is
	port(
		clk_i					: in std_logic;
		rst_i  				: in STD_LOGIC;
		clk_sd_p_en_i	: in STD_LOGIC;
		clk_sd_n_en_i	: in STD_LOGIC;
		-- Internal interface
		-- Command control
		cmd_en_i  		:	in  std_logic;
		cmd_busy_o  	:	out std_logic;
		-- command data in
		cmd_id_i			:	in  std_logic_vector(5 downto 0);
		cmd_argument_i:	in  std_logic_vector(31 downto 0);
		-- command data out
		response_o		:	out std_logic_vector(31 downto 0);
		cid_csd_reg_o	:	out std_logic_vector(126 downto 0);
		error_o				: out std_logic;
		sd_nbusy_i 		: in  std_logic;

		cmd_io        : inout   std_logic;

		test1		      : out std_logic;
		test2		      : out std_logic;
		test3		      : out std_logic;
		test4		      : out std_logic
		);
end SD_CMD_LOW_LEVEL_DRIVER;

architecture rtl of SD_CMD_LOW_LEVEL_DRIVER is
component crc7_calc is
  port (
	 -- I/O signals to the external SD card.
	 clk_i		  : in std_logic;
	 clk_en		  : in std_logic;
   data_i     : in std_logic;
	 reset		  : in std_logic;
	 data_crc_i : in std_logic;
	 crc_out		: out std_logic
	 );
 end component;


type sd_driver_state_t is (
    STARTUP_s,
    IDLE_s,
		SEND_ACK_s,
    SEND_CMD_BIT_s,
		SEND_CRC7_s,
		CHECK_RESP_REQUIRED_s,
		GET_RESPONSE_s,
		SHIFT_RESPONSE_s,
		WAIT_GAP_s,
		TIME_OUT_s
	);

constant CMD0_C          	: std_logic_vector(5 downto 0) := "000000";
constant CMD2_C          	: std_logic_vector(5 downto 0) := "000010";
constant CMD4_C          	: std_logic_vector(5 downto 0) := "000100";
constant CMD9_C          	: std_logic_vector(5 downto 0) := "001001";
constant CMD10_C          : std_logic_vector(5 downto 0) := "001010";
constant CMD15_C          : std_logic_vector(5 downto 0) := "001111";



signal state_r : sd_driver_state_t;

signal tx_cmd_r : std_logic_vector(39 downto 0);

signal reset_crc_r : std_logic;
signal data_crc_en_r : std_logic;

signal bitcnt_r : integer range 0 to 135;

signal cmd_en_r : std_logic;
signal cmd_data_crc_en_r: std_logic;
signal cmd_out_r : std_logic;
signal cmd_data_r : std_logic;
signal cmd_crc_r : std_logic;

signal cmpt_r : integer range 0 to 500;

signal response_r : std_logic_vector(135 downto 0);

signal no_resp_flag_r : std_logic;
signal long_resp_flag_r : std_logic;

signal resp_time_out_cnt : integer range 0 to 500000;

signal cmd_i_r : std_logic;

begin
CRC7_CALC_inst : crc7_calc port map(clk_i,clk_sd_n_en_i,cmd_data_r,reset_crc_r,data_crc_en_r,cmd_crc_r);

with cmd_data_crc_en_r select
	cmd_out_r <= 	cmd_data_r 	when '0',
								cmd_crc_r		when '1';

with cmd_en_r select	-- Sortir ce signal
	cmd_io <= 'Z'				when '0',
						cmd_out_r when '1';

test4 <= cmd_i_r;
test2 <= cmd_i_r;

response_o <= response_r(39 downto 8);
-- TODO cid_csd_reg_o <= response_r(39 downto 8);
--test4 <= cmd_en_i;
	process(clk_i,rst_i)
	begin
	if rst_i = '1' then
		reset_crc_r <= '1';
		data_crc_en_r <= '0';
		cmd_data_crc_en_r <= '0';
		cmd_en_r <= '0';
        cmpt_r <= 0;
		cmd_busy_o <= '1';
		error_o <= '0';
		response_r <= (others => '0');
		state_r <= STARTUP_s;
	elsif rising_edge(clk_i) then
		cmd_i_r <= cmd_io;
	elsif falling_edge(clk_i) then
		case state_r is
			when STARTUP_s =>
				cmd_data_r <= '1';
				cmd_busy_o <= '1';
				error_o <= '0';
				cmd_en_r <= '0';
				no_resp_flag_r <= '0';
				long_resp_flag_r <= '0';
				if cmpt_r = 80 then
					state_r <= IDLE_s;
				else
					cmpt_r <= cmpt_r + 1;
				end if;

			when IDLE_s =>
				if cmd_en_i = '1' Then
					error_o <= '0';
					tx_cmd_r <= "01" & cmd_id_i & cmd_argument_i;
					cmd_busy_o <= '1';
					resp_time_out_cnt <= 500;
					reset_crc_r <= '1';
					if (((cmd_id_i xor CMD0_c) = "000000") or ((cmd_id_i xor CMD4_c) = "000000") or ((cmd_id_i xor CMD15_c) = "000000")) Then
						no_resp_flag_r <= '1';
					elsif (((cmd_id_i xor CMD2_c) = "000000") or ((cmd_id_i xor CMD9_c) = "000000") or ((cmd_id_i xor CMD10_c) = "000000")) then
						long_resp_flag_r <= '1';
					end if;
					state_r <= SEND_ACK_s;
				else
					no_resp_flag_r <= '0';
					long_resp_flag_r <= '0';
					cmd_busy_o <= '0';
					cmd_en_r <= '0';
				end if;

			when SEND_ACK_s =>
				if cmd_en_i = '0' Then
					bitcnt_r <= 47;
					cmd_data_r <= tx_cmd_r(39);
					tx_cmd_r <= tx_cmd_r(38 downto 0) & '1';
					reset_crc_r <= '0';
					data_crc_en_r <= '1';
					cmd_data_crc_en_r <= '0';
					cmd_en_r <= '1';
					state_r <= SEND_CMD_BIT_s;
				end if;

				when SEND_CMD_BIT_s =>
					if bitcnt_r /= 8 Then
						cmd_data_r <= tx_cmd_r(39);
						tx_cmd_r <= tx_cmd_r(38 downto 0) & '1';
						bitcnt_r <= bitcnt_r - 1;
					else
						data_crc_en_r <= '0';
						cmd_data_crc_en_r <= '1';
						state_r <= SEND_CRC7_s;
					end if;

					when SEND_CRC7_s =>
						if bitcnt_r /= 0 Then
							bitcnt_r <= bitcnt_r - 1;
						else
							cmd_data_crc_en_r <= '0';
							cmd_data_r <= '1';
							state_r <= CHECK_RESP_REQUIRED_s;
						end if;

					when CHECK_RESP_REQUIRED_s =>
						cmd_en_r <= '0';
						if no_resp_flag_r = '1' then
							-- No answer expected
							bitcnt_r <= 16;
							state_r <= WAIT_GAP_s;
						elsif long_resp_flag_r = '1' then
							-- 136 bit lenght answer expected
							bitcnt_r <= 135;
							state_r <= GET_RESPONSE_s;
						else
							-- 48 bit lenght answer expected
							bitcnt_r <= 47;
							state_r <= GET_RESPONSE_s;
						end if;

					when GET_RESPONSE_s =>
						if cmd_i_r = '0' Then
							-- Response begin
							resp_time_out_cnt <= 500; -- reset time-out
							response_r(0) <= cmd_i_r;
							state_r <= SHIFT_RESPONSE_s;
						else
							resp_time_out_cnt <= resp_time_out_cnt - 1;
							if resp_time_out_cnt = 0 Then
								state_r <= TIME_OUT_s;
							end if;
						end if;

					when SHIFT_RESPONSE_s =>
						if bitcnt_r = 0 then
							error_o <= '0';
							bitcnt_r <= 16;
							state_r <= WAIT_GAP_s;
						else
							bitcnt_r <= bitcnt_r - 1;
							response_r <= response_r(134 downto 0) & cmd_i_r;
						end if;

					when WAIT_GAP_s =>
					if ((bitcnt_r = 0) and (sd_nbusy_i = '1')) then
						error_o <= '0';
						state_r <= IDLE_s;
					else
						bitcnt_r <= bitcnt_r - 1;
					end if;

					when TIME_OUT_s =>
						error_o <= '1';
						state_r <= IDLE_s;


			when others =>
		end case;
	end if;
	end process;

end rtl;
