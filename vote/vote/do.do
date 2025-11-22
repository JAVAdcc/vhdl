# library
vlib work

# compile
vcom -work work ./vote.vhd
vcom -work work ./tb.vhd

# simulation
vopt +acc tb -o tb_opt
vsim tb_opt

# add wave
add wave sim:/tb/vin
add wave sim:/tb/vout

run 100ns
