library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity SD_TO_MEMORY_INTERFACE is
	port(
		sd_ref_clk_i	: 			in STD_LOGIC;
		cfu_rst_i:				in STD_LOGIC;
        clk_cycle_i         : in std_logic;

        -- SD LL control
        sd_tx_en_i          : in std_logic;

            -- Mem Bus data control
        sd_data_wr_en_o     : out std_logic;
        sd_data_rd_en_o     : out std_logic;
            -- Mem bus data
        sd_data_i			: in std_logic_vector(15 downto 0);	 
        sd_data_o			: out std_logic_vector(15 downto 0);

        -- SD Card bus data
        sd_data_en_o        : out std_logic;
        sd_data_en_i        : in std_logic;
        sd_data_busy_i      : in std_logic;
        sd_data_in_i        : in std_logic_vector(7 downto 0);
        sd_data_in_o        : out std_logic_vector(7 downto 0);
        sd_data_ack_i:      in std_logic;

        -- Dma address control
        dma_addr_o          : out std_logic_vector(17 downto 0);
		dma_start_en_i:		in STD_LOGIC;
        dma_start_addr_i:   in std_logic_vector(17 downto 0);
        fifo_access_en_i    :in std_logic;

        -- ADC data input
        adc_data_en_i       : in std_logic;
        adc_data_value_i    : in std_logic_vector(31 downto 0);
        adc_fifo_active_i   : in std_logic;
        adc_fifo_afull_o    : out std_logic;
        adc_start_addr_i    : in std_logic_vector(17 downto 0);
        adc_fifo_level_o    : out std_logic_vector(9 downto 0);
	 
		-- test
		test1		: out std_logic;
		test2		: out std_logic;
		test3		: out std_logic;
		test4		: out std_logic	
		);
end SD_TO_MEMORY_INTERFACE;

architecture rtl of SD_TO_MEMORY_INTERFACE is

component fifo_in16x32_out32x16 is
port(
    DATA    : in std_logic_vector(31 downto 0);
    Q       : out std_logic_vector(15 downto 0);
    WE      : in std_logic;
    RE      : in std_logic;
    WCLOCK  : in std_logic;
    RCLOCK  : in std_logic;
    FULL    : out std_logic;
    EMPTY   : out std_logic;
    RESET   : in std_logic
);
end component;

signal dma_start_en_lat 	: std_logic;
signal sd_data_ack_lat_r    : std_logic;
signal dma_addr_r           : std_logic_vector(17 downto 0);
signal sd_data_in_nibble_count_r : integer range 0 to 3;
signal mem_req_word_r	: std_logic;
signal mem_word_ack_r	: std_logic;

signal mem_data_lat_r	: std_logic_vector(31 downto 0);
signal mem_data_r	    : std_logic_vector(31 downto 0);

signal data_en_lat_r : std_logic;

signal fifo_level_r : integer range 0 to 3;

--ADC

signal adc_data_lat : std_logic_vector(31 downto 0);
signal adc_data_pending_r : std_logic;

signal adc_data_value_r : std_logic_vector(15 downto 0);
signal adc_dma_active_r : std_logic;

type adc_state_t is (
    STARTUP_s,
    IDLE_s,
    LATENCY_CYCLE_s,
    SAVE_FIFO_DATA_s,
    WRITE_SMPL_s
);

signal adc_state_r : adc_state_t;

type fsm_mem_rd_state_t is (
    IDLE_s,
    LATENCY_CYCLE_s,
    SAVE_WORD_s,
    SAVE_2WORD_s

);

signal mem_state_r : fsm_mem_rd_state_t;

type fsm_sd_hdl_state_t is (
    IDLE_s,
    LOAD_1ST_WORD_s,
    WAIT_MEM_RDY_s,
    LOAD_NEXT_WORD_s,
    WAIT_LSB_s
);

signal sd_state_r : fsm_sd_hdl_state_t;
signal adc_addr_r : std_logic_vector(17 downto 0);
signal sd_data_r : std_logic_vector(7 downto 0);

signal dword_cnt_r : integer range 0 to 128;

signal adc_addr_new_r : std_logic_vector(17 downto 0);

signal fifo_last_addr_r : std_logic;

signal fifo_msb_rd_addr_r : std_logic_vector(8 downto 0);
signal cpu_msb_rd_addr_r : std_logic_vector(8 downto 0);

signal dma_addr_carry_r : std_logic;

signal next_dma_addr_r : std_logic_vector(17 downto 0);
signal next_cpu_msb_rd_addr_r : std_logic_vector(8 downto 0);

signal reading_phase_r : std_logic;

signal adc_fifo_full_r : std_logic;

signal adc_fifo_sign_r : std_logic;

signal adc_fifo_level_r: std_logic_vector(9 downto 0);
signal adc_carried_level_r : unsigned(9 downto 0);

signal adc_smpl_fifo_full_r : std_logic;
signal adc_smpl_fifo_empty_r : std_logic;

signal adc_data_out_r : std_logic_vector(15 downto 0);
signal adc_data_out_lat_r : std_logic_vector(15 downto 0);
signal adc_en_out_r : std_logic;

signal fifo_latency_cycle_r : std_logic;

signal mem_access_free_r : std_logic;

signal end_of_sector_r : std_logic;

begin

end_of_sector_r <= '1' when dword_cnt_r = 128 else '0';

adc_addr_new_r <= std_logic_vector(unsigned(adc_addr_r(17 downto 1)) + 1) & "0" when fifo_last_addr_r = '0' else "10" & x"0000";
fifo_last_addr_r <= '1' when adc_addr_r = "11" & x"FFFE" else '0';
dma_addr_carry_r <= '1' when dma_addr_r(8 downto 1) = "1" & x"FF" else '0';
next_dma_addr_r <= std_logic_vector(unsigned(dma_addr_r(17 downto 1)) + 1) & "0";
next_cpu_msb_rd_addr_r <= std_logic_vector(unsigned(cpu_msb_rd_addr_r) + 1); 
adc_fifo_full_r <= '1' when (fifo_msb_rd_addr_r = adc_addr_new_r) else '0';

adc_fifo_sign_r <= '0' when adc_addr_r(17 downto 9) >= fifo_msb_rd_addr_r(8 downto 0) else '1'; -- Quantity of bit depend on total memory size and address !!

adc_carried_level_r <= unsigned("0" & adc_addr_r(17 downto 9)) + ("01" & x"00") when adc_fifo_sign_r = '1' else unsigned("0" & adc_addr_r(17 downto 9));

adc_fifo_level_r <= std_logic_vector(adc_carried_level_r - ('0' & unsigned(fifo_msb_rd_addr_r(8 downto 0))));


adc_fifo_afull_o <= '1' when adc_fifo_level_r(7 downto 6) = "11" else '0'; -- 3/4 full, 0xC0 sector

adc_fifo_level_o <= adc_fifo_level_r;

test1 <= adc_fifo_full_r;
--test1 <= adc_fifo_sign_r;
--test2 <= '1' when adc_fifo_level_r(8 downto 8) = "1" else '0';      -- adc fifo full

test2 <= '1' when adc_fifo_level_r(7 downto 6) = "11" else '0'; -- 3/4 full, 0xC0 sector;
test4 <= adc_smpl_fifo_full_r;


fifo_in16x32_out32x16_inst: fifo_in16x32_out32x16
port map(
    adc_data_value_i,adc_data_out_r,
    adc_data_en_i,adc_en_out_r,
    sd_ref_clk_i,sd_ref_clk_i,
    adc_smpl_fifo_full_r,adc_smpl_fifo_empty_r,
    cfu_rst_i
);


  sd_access: process(sd_ref_clk_i)
  begin
		if rising_edge(sd_ref_clk_i) then
            if cfu_rst_i = '1' then
                -- reset
                sd_data_in_nibble_count_r <= 0;
                sd_data_en_o <= '0';
                sd_data_wr_en_o <= '0';
                sd_data_rd_en_o <= '0';
                mem_req_word_r <= '0';
                mem_word_ack_r <= '0';
                adc_data_pending_r <= '0';
                adc_dma_active_r <= '0';
                fifo_msb_rd_addr_r <= "10" & x"0" & "000" ;

                adc_en_out_r <= '0';
                mem_access_free_r <= '0';

                sd_state_r <= IDLE_s;
                mem_state_r <= IDLE_s;
                adc_state_r <= IDLE_s;
            else
                -- ADC sample in state machine
                case adc_state_r is

                    when IDLE_s =>
                        if adc_smpl_fifo_empty_r = '0' then
                            -- fifo not empty, ask new data
                            adc_en_out_r <= '1';
                            adc_state_r <= LATENCY_CYCLE_s;
                        end if;
                        if clk_cycle_i = '0' then
                            sd_data_wr_en_o <= '0';
                        end if;

                    when LATENCY_CYCLE_s =>
                        adc_en_out_r <= '0';
                        if clk_cycle_i = '0' then
                            sd_data_wr_en_o <= '0';
                        end if;
                        adc_state_r <= SAVE_FIFO_DATA_s;
    
                    when SAVE_FIFO_DATA_s =>
                        --adc_data_out_lat_r <= adc_data_out_r;
                        adc_state_r <= WRITE_SMPL_s;

                    when WRITE_SMPL_s =>
                        if ((mem_access_free_r = '1') and (clk_cycle_i = '0') and not((reading_phase_r = '1') and (data_en_lat_r = '0') and (sd_data_en_i = '1'))) then
                            -- Ready to write
                            -- Write data
                            dma_addr_o <= adc_addr_r;     
                            sd_data_o <= adc_data_out_r;
                            if adc_fifo_full_r = '0' then
                                sd_data_wr_en_o <= '1';
                                adc_addr_r <= adc_addr_new_r;
                            else
                                sd_data_wr_en_o <= '0';
                            end if;
                            -- Discontinuous read, ask for new sample (if any ?)
                            adc_state_r <= IDLE_s;
                        end if;
                end case;

                if adc_fifo_active_i = '0' then
                    adc_addr_r <= adc_start_addr_i;
                end if;                   
                dma_start_en_lat <= dma_start_en_i;
                if (dma_start_en_lat = '1') then
                    dma_addr_r <= dma_start_addr_i;
                    cpu_msb_rd_addr_r <= dma_start_addr_i(17 downto 9);
                    reading_phase_r <= '0'; -- reset phase
                end if;
                sd_data_ack_lat_r <= sd_data_ack_i;

                    -- reading from card
                if (clk_cycle_i = '0') then
                    data_en_lat_r <= sd_data_en_i;
                    if ((reading_phase_r = '1') and (data_en_lat_r = '0') and (sd_data_en_i = '1')) then
                        -- 16 bit received, ready to write
                        sd_data_o <= sd_data_r & sd_data_in_i;
                        sd_data_wr_en_o <= '1';
                        dma_addr_o <= dma_addr_r;
                        dma_addr_r <= next_dma_addr_r;
                        reading_phase_r <= '0';
                        if dma_addr_carry_r = '1' then
                            cpu_msb_rd_addr_r <= next_cpu_msb_rd_addr_r;
                        end if;
                    else
                        if ((data_en_lat_r = '0') and (sd_data_en_i = '1')) then
                            -- First byte reception
                            sd_data_r <= sd_data_in_i;
                            reading_phase_r <= '1';
                        end if;
                        -- No access to memory required by card reading
                    end if;
                end if;

            -- Writing to card
            
                case mem_state_r is
                    when IDLE_s =>
                        if sd_data_busy_i = '0' then
                            dword_cnt_r <= 0;
                        elsif ((mem_req_word_r = '1') and (clk_cycle_i = '0')) then
                            if end_of_sector_r = '0' then
                                dword_cnt_r <= dword_cnt_r +1;
                                sd_data_rd_en_o <= '1';
                                dma_addr_r <= next_dma_addr_r;
                                dma_addr_o <= dma_addr_r(17 downto 1) & '0';
                                mem_state_r <= LATENCY_CYCLE_s;
                            end if;
                        end if;
                        mem_word_ack_r <= '0';						
                        
                    when LATENCY_CYCLE_s =>
                        if (clk_cycle_i = '0') then					
                            dma_addr_r <= next_dma_addr_r;
                            dma_addr_o <= dma_addr_r(17 downto 1) & '0';	
                            mem_state_r <= SAVE_WORD_s;
                        end if;
                        
                    when SAVE_WORD_s =>
                        if (clk_cycle_i = '0')  then
                            sd_data_rd_en_o <= '0';
                            mem_data_r(31 downto 16) <= std_logic_vector(sd_data_i);
                            mem_state_r <= SAVE_2WORD_s;
                        end if;
                    
                    when SAVE_2WORD_s =>
                        if (clk_cycle_i = '0') and (mem_word_ack_r = '0') then
                            mem_data_r(15 downto 0) <= std_logic_vector(sd_data_i);
                            mem_word_ack_r <= '1';				
                        end if;
                        if mem_req_word_r = '0' then
                            mem_state_r <= IDLE_s;
                        end if;
                        
                end case;
                
                case sd_state_r is
                    when IDLE_s =>
                        if ((sd_tx_en_i = '1') and (sd_data_busy_i = '1')) then
                            -- Set starting address reading in memory
                            if fifo_access_en_i = '1' then
                                -- Reading fifo, set pointer
                                if fifo_msb_rd_addr_r = "11" & x"F" & "111" then
                                    fifo_msb_rd_addr_r <= "10" & x"0" & "000" ;            
                                else
                                    fifo_msb_rd_addr_r <= std_logic_vector(unsigned(fifo_msb_rd_addr_r) + 1); -- TODO Deal with overflow
                                end if;
                                dma_addr_r <= fifo_msb_rd_addr_r & "0" & x"00";
                            else
                                -- Reading cpu memory area
                                cpu_msb_rd_addr_r <= next_cpu_msb_rd_addr_r;
                            end if;
                            -- LSB shared at init, nothing to do.
                            mem_req_word_r <= '1';
                            mem_access_free_r <= '0';
                            fifo_level_r <= 0;
                            sd_state_r <= LOAD_1ST_WORD_s;
                        else
                            sd_data_en_o <= '0';
                            mem_access_free_r <= '1';
                        end if;

                    when LOAD_1ST_WORD_s =>
                        if mem_word_ack_r = '1' then
                            mem_req_word_r <= '0';
                            mem_data_lat_r <= mem_data_r;
                            sd_state_r <= WAIT_MEM_RDY_s;
                        else
                            mem_req_word_r <= '1';
                        end if;
                        
                    when WAIT_MEM_RDY_s =>
                        if mem_word_ack_r = '0' then
                            mem_req_word_r <= '1';	
                            sd_state_r <= LOAD_NEXT_WORD_s;
                        end if;
                        
                    when LOAD_NEXT_WORD_s =>
                        if mem_word_ack_r = '1' then
                            mem_req_word_r <= '0';
                            mem_access_free_r <= '1';
                            sd_state_r <= WAIT_LSB_s;												
                        end if;
                        
                    when WAIT_LSB_s =>
                        sd_data_en_o <= '1';
                        if ((sd_data_ack_i = '1') and (sd_data_ack_lat_r = '0')) then						
                            mem_data_lat_r(31 downto 8) <= mem_data_lat_r(23 downto 0);	
                            if fifo_level_r = 3 then
                                fifo_level_r <= 0;
                                mem_data_lat_r <= mem_data_r;
                                if end_of_sector_r = '0' then
                                    mem_req_word_r <= '1';
                                    mem_access_free_r <= '0';
                                end if;
                            else
                                fifo_level_r <= fifo_level_r + 1;
                            end if;
                        elsif sd_data_busy_i = '0' then
                            mem_req_word_r <= '0';	
                            -- When block written, update msb
                            if fifo_access_en_i = '1' then
                                -- fifo nothing to do
                            else
                                -- cpu memory area
                                cpu_msb_rd_addr_r <= dma_addr_r(17 downto 9);
                            end if;
                            sd_state_r <= IDLE_s;	
                        else
                            if mem_word_ack_r = '1' then
                                mem_req_word_r <= '0';
                                mem_access_free_r <= '1';
                            end if;
                        end if;                   
                    end case;	
                end if;		
		end if;
  end process sd_access;

sd_data_in_o <= mem_data_lat_r(31 downto 24);

	
end rtl;
