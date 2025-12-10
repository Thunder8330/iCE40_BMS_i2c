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
    IMEM_SIZE : natural := 8*1024;-- internal IMEM size in bytes, max 32kB (default=4kB)    
    DMEM_SIZE : natural := 1*1024 -- internal DMEM size in bytes
  );
  port (
	 clk_i		: in	std_ulogic; -- Main high speed clock
	 clk_cycle_i: in  std_ulogic; -- Flag indicating access cycle to memory		
    -- CPU Memory access
    cpu_clk_i  : in  std_ulogic; -- CPU clock line
    cpu_rden_i : in  std_ulogic; -- read enable
    cpu_wren_i : in  std_ulogic_vector(01 downto 0); -- write enable
    cpu_addr_i : in  std_ulogic_vector(15 downto 0); -- address
    cpu_data_i : in  std_ulogic_vector(15 downto 0); -- data in
    cpu_data_o : out std_ulogic_vector(15 downto 0);  -- data out 
	 
	 -- DMA Memory access
	 sd_data_i 			:	in std_logic_vector(7 downto 0);
	 sd_data_rd_en_i 	:	in std_logic;
	 sd_data_o			: out std_logic_vector(15 downto 0);	 
	 sd_data_wr_en_i	: in std_logic;
	 
	 
	 dma_start_addr_i : in std_logic_vector(15 downto 0);
	 dma_start_en_i: in std_logic;	 

    -- External memory interface
    ext_mem_ce_o    : out std_logic;
    ext_mem_we_o    : out std_logic;
    ext_mem_oe_o    : out std_logic;

    ext_mem_addr_o  : out std_logic_vector(16 downto 0);
    ext_mem_data_io : inout std_logic_vector(7 downto 0);
	 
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
  signal cpu_rd_act : std_ulogic;
  signal cfu_rd_act : std_ulogic;
  signal rdata  : std_ulogic_vector(15 downto 0);
  signal rd_act   : std_ulogic;
  signal rden   : std_ulogic;
  signal addr   : integer;
  signal addr_dma   : integer;
  signal addr_r		: integer;
  
  signal sd_rd_act : std_ulogic;

  signal cpu_rdata_r : std_logic_vector(15 downto 0);
  signal dma_rdata_r : std_logic_vector(15 downto 0);

  signal mem_wren_r : std_ulogic_vector(1 downto 0);
  signal mem_data_wr_r : std_ulogic_vector(15 downto 0);
  signal mem_addr_r : integer;
  
  signal mem_clk_cycle_r : std_logic;
  
  signal reading_r :std_logic;
  
  -- DMA access
  signal data_we_r : std_ulogic;
  signal dma_data_r : std_ulogic_vector(7 downto 0);
  
  signal mem_wr_r : std_logic_vector(1 downto 0);
  signal mem_data_l_r : std_ulogic_vector(7 downto 0);
  signal mem_data_h_r : std_ulogic_vector(7 downto 0);
  
  signal dataw_r : std_ulogic_vector(15 downto 0);
  
  -- Interface to external memory
  signal ext_mem_addr_r : std_logic_vector(16 downto 0);
  signal ext_mem_addr_cpu_r : std_logic_vector(16 downto 0);
  signal ext_mem_addr_cfu_r : std_logic_vector(16 downto 0);
  
  signal ext_mem_dataio_r : std_logic_vector(7 downto 0);
  signal ext_mem_we_r : std_logic;
  signal ext_mem_ce_r : std_logic;
  signal ext_cpu_rd_r : std_logic;
  signal ext_cfu_rd_r : std_logic;
  signal ext_cpu_wr_r : std_logic;
  signal ext_cfu_wr_r : std_logic;
  signal ext_addr_r : integer;

  signal cpu_data_r : std_logic_vector(7 downto 0);
  
  signal ext_mem_data_r : std_logic_vector(15 downto 0);
  
  signal ext_mem_msb_r : std_logic_vector(7 downto 0);

begin

  -- Access Control -----------------------------------------------------------
  -- -----------------------------------------------------------------------------
  acc_en <= '1' when (cpu_addr_i >= dmem_base_c) and (cpu_addr_i < std_ulogic_vector(unsigned(dmem_base_c) + DMEM_SIZE)) else '0';
  addr <= to_integer(unsigned(cpu_addr_i(15 downto 1))); -- word aligned
     
  --addr_r <= addr when mem_clk_cycle_r = '1' else addr_dma;
  
  -- External Memory Access ------------------------------------------------------------
  -- -----------------------------------------------------------------------------
  ext_mem_file_access: 
  
  process(clk_i)
  begin
	if rising_edge(clk_i) then
        mem_clk_cycle_r <= clk_cycle_i;
		if ((clk_cycle_i = '0') and (cpu_rden_i = '1')) then
			ext_cpu_rd_r <= std_logic(acc_en);
			ext_cfu_rd_r <= '0';
		elsif ((clk_cycle_i = '1') and (sd_data_wr_en_i = '1')) then
			ext_cfu_rd_r <= acc_en;
			ext_cpu_rd_r <= '0';
		else
			ext_cfu_rd_r <= '0';
			ext_cpu_rd_r <= '0';
		end if;

		if ((clk_cycle_i = '0') and (cpu_wren_i /= "00")) then
			ext_cpu_wr_r <= '1';
			ext_cfu_wr_r <= '0';
		elsif ((clk_cycle_i = '1') and (sd_data_rd_en_i = '1')) then
			ext_cfu_wr_r <= '1';
			ext_cpu_wr_r <= '0';
		else
			ext_cfu_wr_r <= '0';
			ext_cpu_wr_r <= '0';
		end if;
		
		
		if ((clk_cycle_i = '1') and (ext_cpu_rd_r = '1')) then
			cpu_rdata_r <= ext_mem_msb_r & ext_mem_data_io;
		end if;
        if (clk_cycle_i = '1') then
            cpu_rd_act <= ext_cpu_rd_r;
        end if;
		if ((clk_cycle_i = '0') and (ext_cfu_rd_r = '1')) then
			sd_data_o <= ext_mem_msb_r & ext_mem_data_io;
		end if;		
		
	elsif falling_edge(clk_i) then
		if (ext_cpu_rd_r = '1') then
			ext_mem_msb_r <= ext_mem_data_io;
		elsif (ext_cfu_rd_r = '1') then
			ext_mem_msb_r <= ext_mem_data_io;
		end if;
		
	end if;
  end process;	

ext_mem_ce_o <= not(ext_cpu_rd_r or ext_cpu_wr_r);
ext_mem_we_o <= not(ext_cpu_wr_r);
ext_mem_oe_o <= not(ext_cpu_rd_r);

cpu_data_r <= std_logic_vector(cpu_data_i(15 downto 8)) when clk_i = '1' else cpu_data_r(7 downto 0);
ext_mem_data_io <= (others => 'Z') when ext_cpu_wr_r = '0' else cpu_data_r; 
  
ext_addr_r <= addr when mem_clk_cycle_r = '0' else addr_dma;
  
ext_mem_addr_cpu_r <= std_logic_vector(to_unsigned(ext_addr_r,16)) & clk_i when ((ext_cpu_rd_r = '1') or (ext_cpu_wr_r = '1')) else (others => '0');
ext_mem_addr_cfu_r <= std_logic_vector(to_unsigned(ext_addr_r,16)) & clk_i when ((ext_cfu_rd_r = '1') or (ext_cfu_wr_r = '1')) else (others => '0');

ext_mem_addr_o <= ext_mem_addr_cpu_r or ext_mem_addr_cfu_r;

cpu_data_o <= std_ulogic_vector(cpu_rdata_r) when cpu_rd_act = '1' else (others => '0');

test1 <= ext_cpu_rd_r;
test2 <= std_logic(acc_en);
test3 <= std_logic(cpu_rden_i);
test4 <= ext_cpu_wr_r;

end neo430_dmem_rtl;