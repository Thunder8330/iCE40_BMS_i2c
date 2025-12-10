library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CRC_CHECK is
  port (
	 -- I/O signals to the external SD card.
	 clk_i		  : in std_logic;
	 clk_en_i	  : in std_logic;
   rst_i      : in std_logic;
   data_i     : in std_logic_vector(3 downto 0);
	 crc_i      : in std_logic_vector(3 downto 0);
	 match_o    : out std_logic
	 );
end CRC_CHECK;

architecture rtl of CRC_CHECK is

begin

process(clk_i,rst_i)
	begin
  if rst_i = '1' then
    match_o <= '1';
  elsif falling_edge(clk_i) then
		if data_i /= crc_i then
      match_o <= '0';
		end if;
	end if;

end process;
end architecture;
