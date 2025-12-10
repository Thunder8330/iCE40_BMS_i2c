onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /clock_shift_calc/pll_cnt_i
add wave -noupdate /clock_shift_calc/clk_i
add wave -noupdate /clock_shift_calc/rst_i
add wave -noupdate /clock_shift_calc/pll_i
add wave -noupdate /clock_shift_calc/pps_i
add wave -noupdate /clock_shift_calc/start_i
add wave -noupdate /clock_shift_calc/busy_o
add wave -noupdate -radix hexadecimal /clock_shift_calc/drift_progress_o
add wave -noupdate -radix hexadecimal /clock_shift_calc/current_drift_o
add wave -noupdate /clock_shift_calc/state_r
add wave -noupdate /clock_shift_calc/pps_rising_en_r
add wave -noupdate -radix hexadecimal /clock_shift_calc/pll_offset_r
add wave -noupdate -radix hexadecimal /clock_shift_calc/pll_pps_cnt_r
add wave -noupdate /clock_shift_calc/meas_cnt_r
add wave -noupdate /clock_shift_calc/pll_rising_en_r
add wave -noupdate /clock_shift_calc/clk_i
add wave -noupdate /clock_shift_calc/rst_i
add wave -noupdate /clock_shift_calc/pll_i
add wave -noupdate /clock_shift_calc/pps_i
add wave -noupdate /clock_shift_calc/start_i
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {40024412 ps} 0} {{Cursor 2} {279822500 ps} 0}
quietly wave cursor active 2
configure wave -namecolwidth 283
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
WaveRestoreZoom {0 ps} {1165557760 ps}
view wave 
wave clipboard store
wave create -driver freeze -pattern clock -initialvalue 0 -period 1ns -dutycycle 50 -starttime 0us -endtime 1000us sim:/test_top/clk_i 
wave create -driver freeze -pattern constant -value 1 -starttime 0us -endtime 1000us sim:/test_top/rst_i 
wave create -driver freeze -pattern constant -value 0 -starttime 0us -endtime 1000us sim:/test_top/start_i 
wave create -driver freeze -pattern clock -initialvalue 0 -period 10ns -dutycycle 50 -starttime 0us -endtime 1000us sim:/clock_shift_calc/clk_i 
wave create -driver freeze -pattern constant -value 1 -starttime 0us -endtime 1000us sim:/clock_shift_calc/rst_i 
wave create -driver freeze -pattern clock -initialvalue 0 -period 5ns -dutycycle 50 -starttime 0us -endtime 1000us sim:/clock_shift_calc/pll_i 
wave create -driver freeze -pattern clock -initialvalue 0 -period 20us -dutycycle 1 -starttime 0us -endtime 1000us sim:/clock_shift_calc/pps_i 
wave create -driver freeze -pattern constant -value 0 -starttime 0us -endtime 1000us sim:/clock_shift_calc/start_i 
wave edit change_value -start 8614259ps -end 10082599ps -value 1 Edit:/clock_shift_calc/start_i 
wave modify -driver freeze -pattern clock -initialvalue 0 -period 5ns -dutycycle 50 -starttime 0us -endtime 1000us Edit:/clock_shift_calc/clk_i 
wave edit change_value -start 40006872ps -end 40026605ps -value 0 Edit:/clock_shift_calc/pll_i 
wave edit change_value -start 40007733ps -end 40009881ps -value 1 Edit:/clock_shift_calc/pll_i 
wave edit change_value -start 40012787ps -end 40015061ps -value 1 Edit:/clock_shift_calc/pll_i 
wave edit change_value -start 40016704ps -end 40018600ps -value 1 Edit:/clock_shift_calc/pll_i 
wave edit change_value -start 40020748ps -end 40022896ps -value 1 Edit:/clock_shift_calc/pll_i 
wave edit change_value -start 40024412ps -end 40026181ps -value 1 Edit:/clock_shift_calc/pll_i 
WaveCollapseAll -1
wave clipboard restore
