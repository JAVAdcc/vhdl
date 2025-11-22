@echo ==== delete previous outputs ====
del /q wave\*.*
del /q work\*.*

@echo ==== analysis VHDL files ==== 
c:\ghdl\bin\ghdl.exe -a --workdir=work --std=93 -fexplicit --ieee=synopsys vote.vhd
c:\ghdl\bin\ghdl.exe -a --workdir=work --std=93 -fexplicit --ieee=synopsys tb.vhd

@echo ====  Elaborate design unit ==== 
c:\ghdl\bin\ghdl.exe -e --workdir=work --std=93 -fexplicit --ieee=synopsys tb

@echo ====  Run simulation ==== 
c:\ghdl\bin\ghdl.exe -r --workdir=work tb --wave=.\wave\wav.ghw --stop-time=1us

@echo ====  View waveform ==== 
c:\gtkwave\bin\gtkwave.exe .\wave\wav.ghw -S view.tcl
