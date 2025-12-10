-- #################################################################################################
-- #  << NEO430 - Data memory ("DMEM") >>                                                          #
-- # ********************************************************************************************* #
-- # BSD 3-Clause License                                                                          #
-- #                                                                                               #
-- # Copyright (c) 2020, Stephan Nolting. All rights reserved.                                     #
-- #                                                                                               #
-- # Redistribution and use in source and binary forms, with or without modification, are          #
-- # permitted provided that the following conditions are met:                                     #
-- #                                                                                               #
-- # 1. Redistributions of source code must retain the above copyright notice, this list of        #
-- #    conditions and the following disclaimer.                                                   #
-- #                                                                                               #
-- # 2. Redistributions in binary form must reproduce the above copyright notice, this list of     #
-- #    conditions and the following disclaimer in the documentation and/or other materials        #
-- #    provided with the distribution.                                                            #
-- #                                                                                               #
-- # 3. Neither the name of the copyright holder nor the names of its contributors may be used to  #
-- #    endorse or promote products derived from this software without specific prior written      #
-- #    permission.                                                                                #
-- #                                                                                               #
-- # THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND ANY EXPRESS   #
-- # OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF               #
-- # MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE    #
-- # COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,     #
-- # EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE #
-- # GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED    #
-- # AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING     #
-- # NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED  #
-- # OF THE POSSIBILITY OF SUCH DAMAGE.                                                            #
-- # ********************************************************************************************* #
-- # The NEO430 Processor - https://github.com/stnolting/neo430                                    #
-- #################################################################################################

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library neo430;
use neo430.neo430_package.all;

entity neo430_dmem is
  generic (
    IMEM_SIZE : natural := 48*1024;-- internal IMEM size in bytes, max 32kB (default=4kB)    
    DMEM_SIZE : natural := 12*1024 -- internal DMEM size in bytes
  );
  port (
	 clk_i		: in	std_ulogic; -- Main high speed clock
     rst_i      : in  std_ulogic; -- global reset, async, low-active
	 clk_cycle_i: in  std_ulogic; -- Flag indicating access cycle to memory		
    -- CPU Memory access
    cpu_clk_i  : in  std_ulogic; -- CPU clock line
    cpu_rden_i : in  std_ulogic; -- read enable
    cpu_wren_i : in  std_ulogic_vector(01 downto 0); -- write enable
    cpu_addr_i : in  std_ulogic_vector(15 downto 0); -- address
    cpu_data_i : in  std_ulogic_vector(15 downto 0); -- data in
    cpu_data_o : out std_ulogic_vector(15 downto 0);  -- data out 
	 
	 -- DMA Memory access
	 sd_data_i 			:	in std_logic_vector(15 downto 0);
	 sd_data_rd_en_i 	:	in std_logic;
	 sd_data_o			: 	out std_logic_vector(15 downto 0);	 
	 sd_data_wr_en_i	: 	in std_logic;
	 
	 
	 dma_addr_i     : in std_logic_vector(17 downto 0); 

     shadow_add_start_i : in std_logic_vector(15 downto 0);	 		

    -- External memory interface
    ext_mem_ce_o    : out std_logic;
    ext_mem_we_o    : out std_logic_vector(1 downto 0);
    ext_mem_oe_o    : out std_logic;

    ext_mem_addr_o  : out std_logic_vector(16 downto 0);
    ext_mem_data_io : inout std_logic_vector(15 downto 0);
	 
	 -- test
	 test1		: out std_logic;
	 test2		: out std_logic;
	 test3		: out std_logic;
	 test4		: out std_logic		
	 
  );
end neo430_dmem;

architecture neo430_dmem_rtl of neo430_dmem is

  -- local signals --
  signal acc_en : std_ulogic;
  signal cpu_rd_act : std_logic;
  signal cfu_rd_act : std_logic;

  signal sd_rd_act : std_ulogic;

  signal cpu_rdata_r : std_logic_vector(15 downto 0);
  signal cfu_rdata_r : std_logic_vector(15 downto 0);
  signal dma_rdata_r : std_logic_vector(15 downto 0);


  signal ext_mem_data_r : std_logic_vector(15 downto 0);

  signal ext_mem_data_out_r : std_logic_vector(15 downto 0);
  signal ext_mem_data_en_r: std_logic;
  
  -- Interface to external memory
  

  signal ext_mem_ce_r : std_logic;
  signal ext_cpu_rd_r : std_logic;
  signal ext_cfu_rd_r : std_logic;
  signal ext_cpu_wr_r : std_logic_vector(1 downto 0);
  signal ext_cfu_wr_r : std_logic;



  signal cpu_data_r : std_logic_vector(7 downto 0);
  signal clk_cycle_r : std_logic;

  signal ext_mem_msb_r : std_logic_vector(7 downto 0);

begin

  -- Access Control -----------------------------------------------------------
  -- -----------------------------------------------------------------------------
  acc_en <= '1' when (cpu_addr_i >= x"A800") and (cpu_addr_i < std_ulogic_vector'(x"C800")) else '0';
   -- External Memory Access ------------------------------------------------------------
  -- -----------------------------------------------------------------------------
  
process(cpu_clk_i, rst_i)
begin
    if (rst_i = '0') then
        cpu_rd_act <= '0';
        cpu_data_o <= (others => '0');
    elsif rising_edge(cpu_clk_i) then
        if (cpu_rden_i = '1') and (acc_en = '1') then
            cpu_rd_act <= '1';
            cpu_data_o <= std_ulogic_vector(ext_mem_data_r);
        elsif (cpu_rd_act = '1') then
            cpu_data_o <= (others => '0');
            cpu_rd_act <= '0';
        else
            cpu_data_o <= (others => '0');
            cpu_rd_act <= '0';
        end if;


    end if;
end process;

  ext_mem_file_access: 
  
  process(clk_i,rst_i)
  begin
    if (rst_i = '0') then
        ext_cpu_rd_r <= '0';
        ext_cpu_wr_r <= "00";
        ext_cfu_rd_r <= '0';
        ext_cfu_wr_r <= '0';
        ext_mem_ce_o <= '1';
        ext_mem_oe_o <= '1';
        ext_mem_data_en_r <= '0';
        cpu_rdata_r <= (others => '0');
        ext_mem_addr_o <= (others => '0');
        clk_cycle_r <= '0';
	elsif rising_edge(clk_i) then
        clk_cycle_r <= clk_cycle_i;
        if (clk_cycle_i = '0') then
            ext_cfu_rd_r <= '0';
            ext_cfu_wr_r <= '0';
            if ((cpu_rden_i = '1') and (acc_en = '1')) then
                -- reading
                ext_cpu_rd_r <= '1';
                ext_mem_data_en_r <= '0';
                if (cpu_addr_i >= std_ulogic_vector'(x"E000")) and (cpu_addr_i < std_ulogic_vector'(x"F000")) then
                    ext_mem_addr_o(16 downto 0) <= shadow_add_start_i(5 downto 0) & std_logic_vector(cpu_addr_i(11 downto 1));
                else
                    ext_mem_addr_o(16 downto 0) <= "00" & std_logic_vector(cpu_addr_i(15 downto 1));
                end if;
                ext_mem_ce_o <= '0';
                ext_mem_oe_o <= '0';
            elsif ((cpu_wren_i /= "00") and (acc_en = '1')) then
                -- writing
                ext_cpu_wr_r <= std_logic_vector(cpu_wren_i);
                ext_mem_data_out_r <= std_logic_vector(cpu_data_i);
                if (cpu_addr_i >= std_ulogic_vector'(x"E000")) and (cpu_addr_i < std_ulogic_vector'(x"F000")) then
                    ext_mem_addr_o(16 downto 0) <= shadow_add_start_i(5 downto 0) & std_logic_vector(cpu_addr_i(11 downto 1));
                else
                    ext_mem_addr_o(16 downto 0) <= "00" & std_logic_vector(cpu_addr_i(15 downto 1));
                end if;
                ext_mem_ce_o <= '0';
                ext_mem_oe_o <= '1';
                ext_mem_data_en_r <= '1';
            else
                ext_mem_data_en_r <= '0';
                ext_mem_ce_o <= '1';
                ext_mem_oe_o <= '1';
                ext_cpu_rd_r <= '0';
                ext_cpu_wr_r <= "00";
            end if;

            if (ext_cfu_rd_r = '1') then
                cfu_rd_act <= '1';
                cfu_rdata_r <= ext_mem_data_r;
            else
                cfu_rd_act <= '0';
            end if;



        else -- clk_cycle_i = '1'
            ext_cpu_rd_r <= '0';
            ext_cpu_wr_r <= "00";
            if ((sd_data_rd_en_i = '1')) then
                -- reading
                ext_cfu_rd_r <= '1';
                ext_mem_data_en_r <= '0';
                ext_mem_addr_o(16 downto 0) <= std_logic_vector(dma_addr_i(17 downto 1));
                ext_mem_ce_o <= '0';
                ext_mem_oe_o <= '0';
            elsif (sd_data_wr_en_i = '1') then
                -- writing
                ext_cfu_wr_r <= '1';
                ext_mem_data_out_r <= std_logic_vector(sd_data_i);
                ext_mem_addr_o(16 downto 0) <= std_logic_vector(dma_addr_i(17 downto 1));
                ext_mem_ce_o <= '0';
                ext_mem_oe_o <= '1';
                ext_mem_data_en_r <= '1';
            else
                ext_mem_data_en_r <= '0';
                ext_mem_ce_o <= '1';
                ext_mem_oe_o <= '1';
                ext_cfu_rd_r <= '0';
                ext_cfu_wr_r <= '0';
            end if;
        
        end if;
		
	elsif falling_edge(clk_i) then
        ext_mem_data_r <= ext_mem_data_io;

        if (clk_cycle_i = '0') then

        end if;

	
	end if;
  end process;	

with ext_mem_data_en_r select
ext_mem_data_io <=  ext_mem_data_out_r  when '1',
                    (others => 'Z')     when others;

ext_mem_we_o(0) <= '0' when (clk_i = '1') and (((clk_cycle_i = '0') and (ext_cpu_wr_r(0) = '1') and (acc_en = '1')) or ((clk_cycle_i = '1') and (ext_cfu_wr_r = '1'))) else '1';
ext_mem_we_o(1) <= '0' when (clk_i = '1') and (((clk_cycle_i = '0') and (ext_cpu_wr_r(1) = '1') and (acc_en = '1')) or ((clk_cycle_i = '1') and (ext_cfu_wr_r = '1'))) else '1';

--cpu_data_o <= std_ulogic_vector(cpu_rdata_r) when cpu_rd_act = '1' else (others => '0');

sd_data_o <= cfu_rdata_r;-- when cfu_rd_act = '1' else (others => '0');

--test1 <= ext_cpu_rd_r;
--test2 <= ext_cpu_wr_r(0);
--test3 <= cpu_rd_act;
--test4 <= '1' when (ext_mem_data_io) else '0';

end neo430_dmem_rtl;