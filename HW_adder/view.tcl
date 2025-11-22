set num_added [ gtkwave::addSignalsFromList "cin" ]
set num_added [ gtkwave::addSignalsFromList "top.tb.dut.a"]
gtkwave::/Edit/Data_Format/Decimal
set num_added [ gtkwave::addSignalsFromList "top.tb.dut.b"]
gtkwave::/Edit/Data_Format/Decimal

gtkwave::/Edit/Insert_Blank
set num_added [ gtkwave::addSignalsFromList "top.tb.dut.s"]
gtkwave::/Edit/Color_Format/Yellow
gtkwave::/Edit/Data_Format/Decimal
set num_added [ gtkwave::addSignalsFromList "top.tb.dut.cout"]
gtkwave::/Edit/Color_Format/Yellow

gtkwave::/Time/Zoom/Zoom_Full

# Print
#set dumpname [ gtkwave::getDumpFileName ]
#gtkwave::/File/Print_To_File PDF {Letter (8.5" x 11")} Minimal $dumpname.pdf
