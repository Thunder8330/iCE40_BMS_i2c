onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /spi_slave/Clk_i
add wave -noupdate /spi_slave/rst_i
add wave -noupdate /spi_slave/spi_cs_i
add wave -noupdate /spi_slave/spi_sclk_i
add wave -noupdate /spi_slave/spi_sdi_i
add wave -noupdate /spi_slave/spi_sdo_o
add wave -noupdate -radix hexadecimal /spi_slave/spi_data_i
add wave -noupdate /spi_slave/state_r
add wave -noupdate /spi_slave/bit_cnt_r
add wave -noupdate /spi_slave/spi_sclk_r
add wave -noupdate /spi_slave/spi_sdi_r
add wave -noupdate -radix hexadecimal /spi_slave/spi_data_i_r
add wave -noupdate -radix hexadecimal -childformat {{/spi_slave/spi_data_o_r(7) -radix hexadecimal} {/spi_slave/spi_data_o_r(6) -radix hexadecimal} {/spi_slave/spi_data_o_r(5) -radix hexadecimal} {/spi_slave/spi_data_o_r(4) -radix hexadecimal} {/spi_slave/spi_data_o_r(3) -radix hexadecimal} {/spi_slave/spi_data_o_r(2) -radix hexadecimal} {/spi_slave/spi_data_o_r(1) -radix hexadecimal} {/spi_slave/spi_data_o_r(0) -radix hexadecimal}} -subitemconfig {/spi_slave/spi_data_o_r(7) {-height 15 -radix hexadecimal} /spi_slave/spi_data_o_r(6) {-height 15 -radix hexadecimal} /spi_slave/spi_data_o_r(5) {-height 15 -radix hexadecimal} /spi_slave/spi_data_o_r(4) {-height 15 -radix hexadecimal} /spi_slave/spi_data_o_r(3) {-height 15 -radix hexadecimal} /spi_slave/spi_data_o_r(2) {-height 15 -radix hexadecimal} /spi_slave/spi_data_o_r(1) {-height 15 -radix hexadecimal} /spi_slave/spi_data_o_r(0) {-height 15 -radix hexadecimal}} /spi_slave/spi_data_o_r
add wave -noupdate -radix hexadecimal /spi_slave/spi_data_o
add wave -noupdate /spi_slave/spi_data_en_o
add wave -noupdate /spi_slave/spi_busy_o
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {22937600 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 254
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1000
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits us
update
WaveRestoreZoom {0 ps} {481689600 ps}
view wave 
wave clipboard store
wave create -driver freeze -pattern clock -initialvalue 0 -period 1000ns -dutycycle 50 -starttime 0us -endtime 1000us sim:/spi_slave/Clk_i 
wave create -driver freeze -pattern constant -value 1 -starttime 0us -endtime 1000us sim:/spi_slave/rst_i 
wave create -driver freeze -pattern constant -value 1 -starttime 0us -endtime 1000us sim:/spi_slave/spi_cs_i 
wave create -driver freeze -pattern clock -initialvalue 0 -period 10us -dutycycle 50 -starttime 0us -endtime 1000us sim:/spi_slave/spi_sclk_i 
wave create -driver freeze -pattern constant -value 0 -starttime 0us -endtime 1000us sim:/spi_slave/spi_sdi_i 
wave create -driver freeze -pattern constant -value x\"A4\" -range 7 0 -starttime 0us -endtime 1000us sim:/spi_slave/spi_data_i 
WaveExpandAll -1
wave edit change_value -start 32358400ps -end 153190400ps -value 0 Edit:/spi_slave/spi_cs_i 
wave edit change_value -start 0ps -end 30720000ps -value 0 Edit:/spi_slave/spi_sclk_i 
wave edit change_value -start 108504320ps -end 169463040ps -value x\\"22\\" Edit:/spi_slave/spi_data_i 
wave edit change_value -start 150221440ps -end 182784640ps -value 0 Edit:/spi_slave/spi_cs_i 
wave edit change_value -start 180941440ps -end 192205440ps -value 0 Edit:/spi_slave/spi_cs_i 
wave edit change_value -start 108237440ps -end 169063040ps -value x\\"81\\" Edit:/spi_slave/spi_data_i 
wave edit change_value -start 190608000ps -end 272118400ps -value 0 Edit:/spi_slave/spi_cs_i 
wave edit change_value -start 188191360ps -end 220344960ps -value x\\"42\\" Edit:/spi_slave/spi_data_i 
wave edit change_value -start 57344000ps -end 67174400ps -value 1 Edit:/spi_slave/spi_sdi_i 
wave edit change_value -start 32358400ps -end 42598400ps -value 1 Edit:/spi_slave/spi_sdi_i 
wave edit change_value -start 99942400ps -end 108953600ps -value 1 Edit:/spi_slave/spi_sdi_i 
wave edit change_value -start 140083200ps -end 149913600ps -value 1 Edit:/spi_slave/spi_sdi_i 
WaveCollapseAll -1
wave clipboard restore
