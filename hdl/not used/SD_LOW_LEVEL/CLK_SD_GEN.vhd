library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity CLK_SD_GEN is
	port(
		clk_i	: 			in STD_LOGIC;
		rst_i:				in STD_LOGIC;
		clk_sel_i:		in STD_LOGIC;
		clk_sd_o:			out STD_LOGIC;
		clk_sd_p_en_o:out STD_LOGIC;
		clk_sd_n_en_o:out STD_LOGIC
		);
end CLK_SD_GEN;

architecture rtl of CLK_SD_GEN is

component CLK_100Mto12M5 is
port(
	clk_i	: 			in STD_LOGIC;
	rst_i:				in STD_LOGIC;
	clk_p_en_o:		out STD_LOGIC;
	clk_n_en_o : 	out STD_LOGIC
	);
end component;

component CLK_100Mto200K is
port(
	clk_i	: 			in STD_LOGIC;
	rst_i:				in STD_LOGIC;
	clk_p_en_o:		out STD_LOGIC;
	clk_n_en_o : 	out STD_LOGIC
	);
end component;

signal clk_p_hi_speed_r : std_logic;
signal clk_n_hi_speed_r : std_logic;

signal clk_p_low_speed_r : std_logic;
signal clk_n_low_speed_r : std_logic;

signal sd_clk_ls_r : std_logic;
signal sd_clk_hs_r : std_logic;

begin

	CLK_100Mto12M5_inst : CLK_100Mto12M5 port map(clk_i,rst_i,clk_p_hi_speed_r,clk_n_hi_speed_r);
	CLK_100Mto200K_inst : CLK_100Mto200K port map(clk_i,rst_i,clk_p_low_speed_r,clk_n_low_speed_r);

	with clk_sel_i select
	clk_sd_o <= sd_clk_ls_r     when '0',
				sd_clk_hs_r		when '1'; -- clk_i for max speed

	process(clk_i,rst_i)
	begin
	if rst_i = '1' then
		sd_clk_ls_r <= '0';
		sd_clk_hs_r <= '0';
		clk_sd_p_en_o <= '0';
		clk_sd_n_en_o <= '0';
	elsif rising_edge(clk_i) then
		case clk_sel_i is
			when '1' =>
				if clk_p_hi_speed_r = '1' then
					sd_clk_hs_r <= '1';
				end if;
				if clk_n_hi_speed_r = '1' then
					sd_clk_hs_r <= '0';
				end if;

			when others =>
				if clk_p_low_speed_r = '1' then
					sd_clk_ls_r <= '1';
				end if;
				if clk_n_low_speed_r = '1' then
					sd_clk_ls_r <= '0';
				end if;
		end case;
	end if;
	end process;
end rtl;
