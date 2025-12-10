library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity crc16_calc is
  port (
	 -- I/O signals to the external SD card.
	 clk_i		  : in std_logic;
	 clk_en		  : in std_logic;
   data_i       : in std_logic;
	 reset		  : in std_logic;
	 data_crc_i   : in std_logic;
	 crc_out		  : out std_logic
	 );
end crc16_calc;

architecture rtl of crc16_calc is

signal current_crc : std_logic_vector(15 downto 0);
signal lat_data_crc_i : std_logic;

begin

crc_out <= current_crc(15);
process(clk_i,reset)
	begin
  if reset = '1' then
		current_crc <= x"0000";
	elsif falling_edge(clk_i) then
		lat_data_crc_i <= data_crc_i;
		if data_crc_i = '0' then
			if lat_data_crc_i = '1' then
				current_crc(0) <= '1';
			end if;
			current_crc(15 downto 1) <= current_crc(14 downto 0);
			-- Output crc
		else
			-- compute crc
			current_crc(0) <= data_i xor current_crc(15);
      current_crc(4 downto 1) <= current_crc(3 downto 0);
			current_crc(5) <= current_crc(4) xor (data_i xor current_crc(15));
      current_crc(11 downto 6) <= current_crc(10 downto 5);
      current_crc(12) <= current_crc(11) xor (data_i xor current_crc(15));
      current_crc(15 downto 13) <= current_crc(14 downto 12);
		end if;
	end if;

end process;
end architecture;
