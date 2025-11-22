set names [list]
lappend names "top.tb.dut.clock"
lappend names "top.tb.cnt"
lappend names "top.tb.dut.set"
lappend names "top.tb.dut.reset"
lappend names "top.tb.dut.din"
lappend names "top.tb.dut.state"
lappend names "top.tb.dut.f"


set num_added [ gtkwave::addSignalsFromList $names ]

gtkwave::/Time/Zoom/Zoom_Full
