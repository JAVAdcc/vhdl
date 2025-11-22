set names [list]
lappend names "VIN"
lappend names "VOUT"
set num_added [ gtkwave::addSignalsFromList $names ]

gtkwave::/Time/Zoom/Zoom_Full
