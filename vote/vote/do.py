#!/usr/bin/env python
#coding=utf-8

import sys
import os
import math

####################
# 对象名/文件名/配置信息
####################

# 源代码
src=['vote.vhd', 'tb.vhd']

# 顶层设计
top='tb'

# 输出波形文件名
ghw='./wave/wav.ghw'
vcd=''

# 仿真波形查看脚本
tcl='view.tcl'

# 仿真运行时间
stop_time='1us'

# 工具路径
GHDL=r'e:\ghdl\bin\ghdl.exe'
GTKWAVE=r'e:\gtkwave\bin\gtkwave.exe'

# 命令配置
ghdl_a=GHDL+' -a --workdir=work --std=93 -fexplicit --ieee=synopsys '
ghdl_e=GHDL+' -e --workdir=work --std=93 -fexplicit --ieee=synopsys '
ghdl_r=GHDL+' -r --workdir=work '
ghdl_clean=GHDL+' --clean --workdir=work'

####################
# 本地函数
####################

def exe(s):
    print(s)
    os.system(s)

####################
# 全局命令
####################
#exe('ghdl -i --workdir=work *.vhdl')

####################
# 编译
####################
print('======== Analysis VHDL files ========');
for f in src:
    exe(ghdl_a+f)

print('======== Elaboration ========');
exe(ghdl_e+top)

####################
# 仿真
####################
print('======== Simulation ========');
cmd=ghdl_r+top
if vcd:
    cmd=cmd+' --vcd='+vcd
if ghw:
    cmd=cmd+' --wave='+ghw
if stop_time:
    cmd=cmd+' --stop-time='+stop_time
exe(cmd)

####################
# 查看波形
####################
if ghw or vcd:
    if GTKWAVE:
        print('======== GTKWave ========');
        cmd=GTKWAVE
        if ghw:
            cmd+=' '+ghw
        if vcd:
            cmd+=' '+vcd
        if tcl:
            cmd+=' -S '+tcl

        exe(cmd)



