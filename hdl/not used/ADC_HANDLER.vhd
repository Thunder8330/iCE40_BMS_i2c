library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity ADC_HANDLER is
	port(
		clk_i	: 			in STD_LOGIC;
        rst_i   :           in std_logic;
        
        -- ADC data output
        adc_data_en_o       : out std_logic;
        adc_data_value_o    : out std_logic_vector(31 downto 0);
        adc_tmr_i           : in std_logic_vector(15 downto 0);
	 
		-- test
		test1		: out std_logic;
		test2		: out std_logic;
		test3		: out std_logic;
		test4		: out std_logic	
		);
end ADC_HANDLER;

architecture rtl of ADC_HANDLER is

--ADC

signal adc_cnt_r : integer range 0 to 1000000;
signal adc_data_value_r : unsigned(31 downto 0);


begin


  
process(clk_i,rst_i)
begin
    if rst_i = '0' then
        adc_cnt_r <= 0;
        adc_data_en_o <= '0';
        adc_data_value_r <= x"00000000";
    elsif rising_edge(clk_i) then
        if adc_cnt_r = to_integer(unsigned(adc_tmr_i)) then
            adc_cnt_r <= 0;
            adc_data_en_o <= '1';
            adc_data_value_o <= std_logic_vector(adc_data_value_r(15 downto 0) & adc_data_value_r(31 downto 16));
            --adc_data_value_r(15 downto 0) <= adc_data_value_r(15 downto 0) + x"0001";
            --adc_data_value_r(31 downto 16) <= adc_data_value_r(31 downto 16) + x"0001";
            adc_data_value_r <= adc_data_value_r + x"00000001";
        else
            adc_cnt_r <= adc_cnt_r + 1;
            adc_data_en_o <= '0';
        end if;
    end if;
end process ;
	
end rtl;
