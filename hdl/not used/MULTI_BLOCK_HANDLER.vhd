library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity MULTI_BLOCK_HANDLER is
	port(
		clk_i	: 			in STD_LOGIC;
        rst_i   :           in std_logic;
        
        data_rx_en_i    : in std_logic;
        data_rx_en_o    : out std_logic;

        data_tx_en_i    : in std_logic;
        data_tx_en_o    : out std_logic;

        cmd_en_i        : in std_logic;
        cmd_busy_i     : in std_logic;

        multi_block_running_o : out std_logic;

        user_reg7_i     : in std_logic_vector(15 downto 0);
        data_busy_i     : in std_logic;
	 
		-- test
		test1		: out std_logic;
		test2		: out std_logic;
		test3		: out std_logic;
		test4		: out std_logic	
		);
end MULTI_BLOCK_HANDLER;

architecture rtl of MULTI_BLOCK_HANDLER is

    type block_state_t is (
        STARTUP_s,
        IDLE_s,
        WAIT_READ_BUSY_s,
        WAIT_WRITE_BUSY_s,
        MULTI_BLOCK_READ_s,
        MULTI_READ_WAIT_BUSY_s,
        MULTI_BLOCK_WRITE_s,
        MULTI_WRITE_WAIT_BUSY_s,
        SINGLE_BLOCK_READ_s,
        SINGLE_BLOCK_WRITE_s
        

    );

    signal block_state_r : block_state_t;

    signal multi_block_cnt_r : unsigned(15 downto 0);


begin

block_handle: process(clk_i,rst_i)
begin
    if rst_i = '0' then
        data_rx_en_o <= '0';
        multi_block_running_o <= '0';
        block_state_r <= STARTUP_s;
    elsif rising_edge(clk_i) then

        case block_state_r is

            when STARTUP_s =>
                data_rx_en_o <= '0';
                multi_block_running_o <= '0';
                block_state_r <= IDLE_s;

            when IDLE_s =>
                if (data_rx_en_i = '1') then
                    data_rx_en_o <= '1';
                    multi_block_cnt_r <= unsigned(user_reg7_i);
                    if user_reg7_i(15 downto 1) = x"000" & "000" then
                        -- Single block read
                        block_state_r <= SINGLE_BLOCK_READ_s;
                    else
                        multi_block_running_o <= '1';
                        block_state_r <= WAIT_READ_BUSY_s;
                    end if;
                elsif ((data_tx_en_i = '1') and (cmd_en_i = '0') and (cmd_busy_i = '0')) then
                    data_tx_en_o <= '1';
                    multi_block_cnt_r <= unsigned(user_reg7_i);
                    if user_reg7_i(15 downto 1) = x"000" & "000" then
                        -- Single block write
                        block_state_r <= SINGLE_BLOCK_WRITE_s;
                    else
                        multi_block_running_o <= '1';
                        block_state_r <= WAIT_WRITE_BUSY_s;
                    end if;                    
                else
                    multi_block_running_o <= '0';
                    data_rx_en_o <= '0';
                    data_tx_en_o <= '0';
                end if;

            when WAIT_READ_BUSY_s =>
                data_rx_en_o <= data_rx_en_i;  
                if data_busy_i = '1' then
                    multi_block_cnt_r <= multi_block_cnt_r - 1;
                    block_state_r <= MULTI_BLOCK_READ_s;
                end if;

            when MULTI_BLOCK_READ_s =>
                -- Wait end of data transfert
                if data_busy_i = '0' then
                    if multi_block_cnt_r = x"0000" then
                        block_state_r <= IDLE_s;
                    else
                        data_rx_en_o <= '1';
                        block_state_r <= MULTI_READ_WAIT_BUSY_s;
                    end if; 
                else
                    data_rx_en_o <= '0';  
                end if;

            when MULTI_READ_WAIT_BUSY_s =>
                if data_busy_i = '1' then
                    multi_block_cnt_r <= multi_block_cnt_r - 1;
                    block_state_r <= MULTI_BLOCK_READ_s;
                    data_rx_en_o <= '0';
                end if;  

            when WAIT_WRITE_BUSY_s =>
                data_tx_en_o <= data_tx_en_i;  
                if data_busy_i = '1' then
                    multi_block_cnt_r <= multi_block_cnt_r - 1;
                    block_state_r <= MULTI_BLOCK_WRITE_s;
                end if;

            when MULTI_BLOCK_WRITE_s =>
                -- Wait end of data transfert
                if data_busy_i = '0' then
                    if multi_block_cnt_r = x"0000" then
                        block_state_r <= IDLE_s;
                    else
                        data_tx_en_o <= '1';
                        block_state_r <= MULTI_WRITE_WAIT_BUSY_s;
                    end if; 
                else
                    data_tx_en_o <= '0';  
                end if;

            when MULTI_WRITE_WAIT_BUSY_s =>
                if data_busy_i = '1' then
                    multi_block_cnt_r <= multi_block_cnt_r - 1;
                    block_state_r <= MULTI_BLOCK_WRITE_s;
                    data_tx_en_o <= '0';
                end if; 
          
            when SINGLE_BLOCK_READ_s =>
                if (data_tx_en_i = '0') then
                    data_tx_en_o <= '0';  
                    block_state_r <= IDLE_s;
                end if;
      
            when SINGLE_BLOCK_WRITE_s =>
                if (data_rx_en_i = '0') then
                    data_rx_en_o <= '0';  
                    block_state_r <= IDLE_s;
                end if;
        end case;
    end if;
end process;
	
end rtl;
