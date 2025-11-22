#!/usr/bin/env python
#coding=utf-8

import sys
import os

os.chdir(sys.path[0])

# 源代码
src=['vote5.vhd', 'tb.vhd']

# 顶层设计
top='tb_conf'

# 输出波形文件名
ghw='./wave/wav.ghw'
vcd=''

# 仿真波形查看脚本
tcl='view.tcl'

# 仿真运行时间
stop_time='1us'

# EDA工具路径
if sys.platform=='darwin':  # MacOS
    ghdl=r'ghdl '
    gtkwave=r'/opt/homebrew/bin/gtkwave.app/Contents/Resources/bin/gtkwave '
else:
    ghdl=r'e:\ghdl\bin\ghdl.exe '
    gtkwave=r'e:\gtkwave\bin\gtkwave.exe'

# 命令配置
ghdl_a=ghdl+r'-a --workdir=work --std=93 -fexplicit --ieee=standard '
ghdl_e=ghdl+r'-e --workdir=work --std=93 -fexplicit --ieee=standard '
ghdl_r=ghdl+r'-r --workdir=work '

####################
# 本地函数
####################

def exe(s):
    print(s)
    os.system(s)

####################
# 全局命令
####################
if sys.platform=='darwin':  # MacOS
    exe(r'rm -rf work\*.*')
    exe(r'rm -rf wave\*.*')
else:
    exe(r'del /Q work\*.*')
    exe(r'del /Q wave\*.*')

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
    if gtkwave:
        print('======== GTKWave ========');
        cmd=gtkwave
        if ghw:
            cmd=cmd+' '+ghw
        if vcd:
            cmd=cmd+' '+vcd
        if tcl:
            cmd=cmd+' -S '+tcl

        exe(cmd)



