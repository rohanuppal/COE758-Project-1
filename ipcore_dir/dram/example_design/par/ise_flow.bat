call rem_files.bat



echo Synthesis Tool: XST

mkdir "../synth/__projnav" > ise_flow_results.txt
mkdir "../synth/xst" >> ise_flow_results.txt
mkdir "../synth/xst/work" >> ise_flow_results.txt

xst -ifn ise_run.txt -ofn mem_interface_top.syr -intstyle ise >> ise_flow_results.txt
ngdbuild -intstyle ise -dd ../synth/_ngo -uc dram.ucf -p xc3sd3400acs484-5 dram.ngc dram.ngd >> ise_flow_results.txt

map -intstyle ise -detail -cm speed -pr off -c 100 -o dram_map.ncd dram.ngd dram.pcf >> ise_flow_results.txt
par -w -intstyle ise -ol std -t 1 dram_map.ncd dram.ncd dram.pcf >> ise_flow_results.txt
trce -e 100 dram.ncd dram.pcf >> ise_flow_results.txt
bitgen -intstyle ise -f mem_interface_top.ut dram.ncd >> ise_flow_results.txt

echo done!
