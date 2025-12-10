view wave 
wave clipboard store
wave create -driver freeze -pattern clock -initialvalue 0 -period 1ns -dutycycle 50 -starttime 0us -endtime 1000us sim:/test_top/clk_i 
wave create -driver freeze -pattern constant -value 1 -starttime 0us -endtime 1000us sim:/test_top/rst_i 
wave create -driver freeze -pattern constant -value 0 -starttime 0us -endtime 1000us sim:/test_top/start_i 
wave edit change_value -start 0ps -end 2187ps -value 0 Edit:/test_top/rst_i 
wave edit change_value -start 4201ps -end 5036ps -value 1 Edit:/test_top/start_i 
WaveCollapseAll -1
wave clipboard restore
