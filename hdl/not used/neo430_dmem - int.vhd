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


  -- RAM --
  type dmem_file_t is array (0 to DMEM_SIZE/2-1) of std_ulogic_vector(7 downto 0);
  signal dmem_file_l : dmem_file_t;
  signal dmem_file_h : dmem_file_t;

  -- RAM attribute to inhibit bypass-logic - Intel only! --
  attribute ramstyle : string;
  attribute ramstyle of dmem_file_l : signal is "no_rw_check";
  attribute ramstyle of dmem_file_h : signal is "no_rw_check";

  -- RAM attribute to inhibit bypass-logic - Lattice ICE40up only! --
  attribute syn_ramstyle : string;
  attribute syn_ramstyle of dmem_file_l : signal is "no_rw_check";
  attribute syn_ramstyle of dmem_file_h : signal is "no_rw_check";

begin

  -- Access Control -----------------------------------------------------------
  -- -----------------------------------------------------------------------------
  acc_en <= '1' when (cpu_addr_i >= dmem_base_c) and (cpu_addr_i < std_ulogic_vector(unsigned(dmem_base_c) + DMEM_SIZE)) else '0';
  addr <= to_integer(unsigned(cpu_addr_i(index_size_f(DMEM_SIZE/2) downto 1))); -- word aligned


  -- Memory Access ------------------------------------------------------------
  -- -----------------------------------------------------------------------------
  dmem_file_access: process(cpu_clk_i)
  begin
    -- check max size --
    if (DMEM_SIZE > dmem_max_size_c) then
      assert false report "D-mem size out of range! Max 12kB!" severity error;
    end if;
    if rising_edge(cpu_clk_i) then
      rden <= cpu_rden_i and acc_en;
      if (acc_en = '1') then -- reduce switching activity when not accessed
        if (cpu_wren_i(0) = '1') then -- write low byte
          dmem_file_l(addr) <= cpu_data_i(07 downto 0);
        end if;
        rdata(07 downto 0) <= dmem_file_l(addr);
        if (cpu_wren_i(1) = '1') then -- write high byte
          dmem_file_h(addr) <= cpu_data_i(15 downto 8);
        end if;
        rdata(15 downto 8) <= dmem_file_h(addr);
      end if;
    end if;
  end process dmem_file_access;

  -- output gate --
  cpu_data_o <= rdata when (rden = '1') else (others => '0');

test1 <= std_logic(cpu_rden_i);
test2 <= std_logic(acc_en);
test3 <= std_logic(cpu_wren_i(0));
test4 <= '1' when ((acc_en = '1') and (cpu_addr_i = x"C3FE")) else '0';

ext_mem_data_io <= (x"00");

ext_mem_addr_o(15 downto 0) <= cpu_addr_i;

end neo430_dmem_rtl;