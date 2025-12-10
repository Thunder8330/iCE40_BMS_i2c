-- #################################################################################################
-- #  << NEO430 - Processor Test Implementation (neo430_test.vhd) >>                               #
-- # ********************************************************************************************* #
-- #  If you do not have an own design (yet), you can use this unit as top entity to play with     #
-- #  the NEO430 processor. Take a look at the project's documentary (chapter "Let's Get It        #
-- #  Started!") to get more information.                                                          #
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

library ice;

entity neo430_test is
  port (
    -- global control --
    clk_i      		: in  std_ulogic; -- global clock, rising edge

     -- SPI interface to memory
    spi_sclk_o  	: out std_logic;
    spi_mosi_o  	: out std_logic;
    spi_miso_i  	: in std_logic;
    spi_cs_o    	: out std_logic;
	
	-- I2C interface
	i2c_sda_io		: inout std_logic;
	i2c_scl_io		: inout std_logic;
		
    -- serial com --
    uart_txd_o 		: out std_ulogic; -- UART send data
    uart_rxd_i 		: in  std_ulogic;  -- UART receive data


	test1			: out std_logic;
	test2			: out std_logic;
	test3			: out std_logic;
	test4			: out std_logic
  );
end neo430_test;

architecture neo430_test_rtl of neo430_test is


component SB_HFOSC  
GENERIC( CLKHF_DIV :string :="0b00");
PORT(
        CLKHFEN: IN STD_LOGIC ;
        CLKHFPU: IN STD_LOGIC;
        CLKHF:OUT STD_LOGIC
        );
END COMPONENT;

  signal cpu_clk_r : std_ulogic;
  signal clk_r : std_ulogic;
  signal clk_cycle_r : std_ulogic;

  signal sw1_r : std_logic;

  -- local signals --
  signal gpio_out : std_ulogic_vector(15 downto 0);
  signal rst_int  : std_ulogic;
  signal twi_sda  : std_logic;
  signal twi_scl  : std_logic;

  signal spi_cs_r : std_ulogic_vector(5 downto 0);
  signal spi_sclk_r  : std_ulogic;
  signal spi_mosi_r  : std_ulogic;

  signal spi_miso_r  : std_ulogic;
  
  signal clk_lat : unsigned(4 downto 0) := (others => '0');
  signal clk_div_r : unsigned(3 downto 0) := (others => '0');
  signal clk_ref_r : std_logic;
  
  
  signal uart_txd_r : std_logic;
  signal uart_rxd_r : std_logic;
  
  signal rst_r : std_logic;

begin


    spi_sclk_o <= std_logic(spi_sclk_r);
	spi_mosi_o <= std_logic(spi_mosi_r);
    spi_miso_r <= std_ulogic(spi_miso_i);
    spi_cs_o <= std_logic(spi_cs_r(0));

  -- The Core of the Problem --------------------------------------------------
  -- -----------------------------------------------------------------------------
  neo430_top_test_inst: neo430_top
  generic map (
    -- general configuration --
    CLOCK_SPEED  => 12000000,        -- main clock in Hz
    IMEM_SIZE    => 48*1024,           -- internal IMEM size in bytes, max 48kB (default=4kB)
    DMEM_SIZE    => 12*1024,           -- internal DMEM size in bytes, max 12kB (default=2kB)
    -- additional configuration --
    USER_CODE    => x"0000",          -- custom user code
    -- module configuration --
    MULDIV_USE   => false,            -- implement multiplier/divider unit? (default=true)
    WB32_USE     => false,            -- implement WB32 unit? (default=true)
    --WDT_USE      => false,            -- implement WDT? (default=true)
    GPIO_USE     => true,             -- implement GPIO unit? (default=true)
    TIMER_USE    => true,             -- implement timer? (default=true)
    UART0_USE     => true,            -- implement UART0? (default=true)
	UART1_USE     => false,            -- implement UART1? (default=true)
	UART2_USE     => false,            -- implement UART2? (default=true)
    CRC_USE      => false,            -- implement CRC unit? (default=true)
    CFU_USE      => true,             -- implement custom functions unit? (default=false)
    PWM_USE      => false,            -- implement PWM controller? (default=true)
    TWI_USE      => true,            -- implement two wire serial interface? (default=true)
    SPI_USE      => true,             -- implement SPI? (default=true)
    TRNG_USE     => false,            -- implement TRNG? (default=false)
    EXIRQ_USE    => false,            -- implement EXIRQ? (default=true)
    FREQ_GEN_USE => true,             -- implement FREQ_GEN? (default=true)
    -- boot configuration --
    BOOTLD_USE   => true,             -- implement and use bootloader? (default=true)
    IMEM_AS_ROM  => false             -- implement IMEM as read-only memory? (default=false)
  )
  port map (
    -- global control --
    clk_i      => cpu_clk_r,     	  -- global clock, rising edge
    rst_i      => rst_int,            -- global reset, async, low-active
    -- gpio --
    gpio_o     => gpio_out,           -- parallel output
    gpio_i     => x"0000",				-- & std_ulogic_vector(gpio_i),    -- parallel input
    -- pwm channels --
    pwm_o      => open,               -- pwm channels
    -- arbitrary frequency generator --
    freq_gen_o => open,               -- programmable frequency output
    -- serial com --
    uart0_txd_o => uart_txd_r,        -- UART0 send data
    uart0_rxd_i => uart_rxd_r,        -- UART0 receive data
    uart1_txd_o => open,         	  -- UART1 send data
    uart1_rxd_i => '1',         	  -- UART1 receive data
    uart2_txd_o => open,    		  -- UART2 send data
    uart2_rxd_i => '1',    			  -- UART2 receive data	
    spi_sclk_o => spi_sclk_r,         -- serial clock line
    spi_mosi_o => spi_mosi_r,         -- serial data line out
    spi_miso_i => spi_miso_r,         -- serial data line in
    spi_cs_o   => spi_cs_r,           -- SPI CS
    twi_sda_io => i2c_sda_io,         -- twi serial data line
    twi_scl_io => i2c_scl_io,         -- twi serial clock line
    -- 32-bit wishbone interface --
    wb_adr_o   => open,               -- address
    wb_dat_i   => x"00000000",        -- read data
    wb_dat_o   => open,               -- write data
    wb_we_o    => open,               -- read/write
    wb_sel_o   => open,               -- byte enable
    wb_stb_o   => open,               -- strobe
    wb_cyc_o   => open,               -- valid cycle
    wb_ack_i   => '0',                -- transfer acknowledge

    -- external interrupts --
    ext_irq_i  => "00000000",         -- external interrupt request lines
    ext_ack_o  => open,                -- external interrupt request acknowledges
	

	test1 => open,
	test2 => open,
	test3 => open,
	test4 => open		
  );
  
test1 <= i2c_scl_io;
test2 <= i2c_sda_io;
  
u_osc : SB_HFOSC
GENERIC MAP(CLKHF_DIV =>"0b10")
port map(
	CLKHFEN  => '1',
	CLKHFPU  => '1',
    CLKHF    => cpu_clk_r
);

uart_txd_o <= uart_txd_r;
uart_rxd_r <= uart_rxd_i;

-- cpu_clk_r <= clk_i;

process(cpu_clk_r)
begin
	if rising_edge(cpu_clk_r) then
		clk_div_r <= clk_div_r + 1;
		if clk_lat = "11111" then
			rst_r <= '1';
		else
			clk_lat <= clk_lat + 1;
			rst_r <= '0';
		end if;
    end if;
end process;

rst_int <= rst_r;

end neo430_test_rtl;