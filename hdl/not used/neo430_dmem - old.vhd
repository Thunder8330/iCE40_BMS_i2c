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

component Dmem_2x8x4096 is
   port (
	DINA		: in std_logic_vector(7 downto 0);
	DOUTA		: out std_logic_vector(7 downto 0);
	DINB		: in std_logic_vector(7 downto 0);
	DOUTB		: out std_logic_vector(7 downto 0);
	ADDRA		: in std_logic_vector(11 downto 0);
	ADDRB		: in std_logic_vector(11 downto 0);
	RWA			: in std_logic;
	RWB			: in std_logic;
	BLKA		: in std_logic;
	BLKB		: in std_logic;
	CLKAB		: in std_logic;
	RESET		: in std_logic
	);
end component;

  -- local signals --
  signal acc_en : std_ulogic;
  signal cpu_rd_act : std_logic;
  signal cfu_rd_act : std_logic;

  signal sd_rd_act : std_ulogic;

  signal cpu_rdata_r : std_ulogic_vector(15 downto 0);
  signal cfu_rdata_r : std_ulogic_vector(15 downto 0);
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

  signal cpu_addr_r		: integer;
  signal cfu_addr_r		: integer;

  signal cpu_data_r : std_logic_vector(7 downto 0);
  signal clk_cycle_r : std_logic;

  signal ext_mem_msb_r : std_logic_vector(7 downto 0);
  
  -- RAM --
  type dmem_file_t is array (0 to 2047) of std_ulogic_vector(7 downto 0);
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
  
  signal addr_cpu   : std_logic_vector(14 downto 0);
  signal addr_cfu   : std_logic_vector(14 downto 0);
  
  signal sram_porta_data_in : std_logic_vector(7 downto 0);
  signal sram_portb_data_in : std_logic_vector(7 downto 0);
  signal sram_porta_data_out : std_logic_vector(7 downto 0);
  signal sram_portb_data_out : std_logic_vector(7 downto 0);
  signal sram_porta_addr : std_logic_vector(11 downto 0);
  signal sram_portb_addr : std_logic_vector(11 downto 0);
  signal sram_porta_rwb : std_logic;
  signal sram_portb_rwb : std_logic;
  signal sram_porta_blk : std_logic;
  signal sram_portb_blk : std_logic;

begin

Dmem_2x8x4096_inst : Dmem_2x8x4096
port map(
	sram_porta_data_in,sram_porta_data_out,sram_portb_data_in,sram_portb_data_out,
	sram_porta_addr,sram_portb_addr,
	sram_porta_rwb,sram_portb_rwb,sram_porta_blk,sram_portb_blk,
	clk_i,'1'
	);



  -- Access Control -----------------------------------------------------------
  -- -----------------------------------------------------------------------------
  acc_en <= '1' when (cpu_addr_i >= std_ulogic_vector'(x"A800")) and (cpu_addr_i < std_ulogic_vector'(x"C800")) else '0';
  addr_cpu <= std_logic_vector(unsigned(cpu_addr_i(15 downto 1))-unsigned'("000" & x"400")); -- word aligned
  addr_cfu <= std_logic_vector(unsigned(dma_addr_i(15 downto 1))-unsigned'("000" & x"400")); -- word aligned
   -- External Memory Access ------------------------------------------------------------
  -- -----------------------------------------------------------------------------


  -- Memory Access ------------------------------------------------------------
  -- -----------------------------------------------------------------------------
  dmem_file_access: process(clk_i)
  begin
    if rising_edge(clk_i) then
		if (clk_cycle_i = '1') then
			-- CPU access
			ext_cpu_rd_r <= std_logic(cpu_rden_i and acc_en);
			cpu_rd_act <= ext_cpu_rd_r;
			if (acc_en = '1') then -- reduce switching activity when not accessed
				if (cpu_wren_i(0) = '1') then -- write low byte
				  sram_porta_rwb <= '0';
				  sram_porta_blk <= '0';
				  sram_porta_data_in <= std_logic_vector(cpu_data_i(07 downto 0));
				end if;

				if (cpu_wren_i(1) = '1') then -- write high byte
				  sram_portb_rwb <= '0';
				  sram_portb_blk <= '0';
				  sram_portb_data_in <= std_logic_vector(cpu_data_i(15 downto 8));
				end if;
				sram_porta_addr <= addr_cpu(11 downto 1) & "0";
				sram_portb_addr <=  addr_cpu(11 downto 1) & "1";
				if cpu_rden_i = '1' then
				  sram_porta_rwb <= '1';
				  sram_porta_blk <= '0';
				  sram_portb_rwb <= '1';
				  sram_portb_blk <= '0';
				end if;
			end if;
		else
		    sram_porta_blk <= '1';
			sram_portb_blk <= '1';
			-- CFU Access
--			ext_cfu_rd_r <= sd_data_rd_en_i;
--			cfu_rd_act <= ext_cfu_rd_r;
--			if (sd_data_wr_en_i = '1') then -- write low byte
--			  dmem_file_l(addr_cfu) <= std_ulogic_vector(sd_data_i(07 downto 0));
--			  dmem_file_h(addr_cfu) <= std_ulogic_vector(sd_data_i(15 downto 8));
--			end if;
--			cfu_rdata_r(07 downto 0) <= dmem_file_l(addr_cfu);
--			cfu_rdata_r(15 downto 8) <= dmem_file_h(addr_cfu);
		end if;
    end if;
  end process dmem_file_access;

  -- output gate --
  cpu_data_o <= std_ulogic_vector(sram_portb_data_out & sram_porta_data_out) when (cpu_rd_act = '1') else (others => '0');
  sd_data_o <= std_logic_vector(cfu_rdata_r) when (cfu_rd_act = '1') else (others => '0');
  
  
--test1 <= ext_cpu_rd_r;
--test2 <= ext_cpu_wr_r(0);
--test3 <= cpu_rd_act;
--test4 <= '1' when (ext_mem_data_io) else '0';

end neo430_dmem_rtl;