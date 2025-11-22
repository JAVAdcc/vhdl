#!/usr/bin/env python
#coding=utf-8

import sys
import os

os.chdir(sys.path[0])

if sys.platform=='darwin':  # MacOS
    # EDA工具路径
    ghdl=r'ghdl '
    gtkwave=r'/opt/homebrew/bin/gtkwave.app/Contents/Resources/bin/gtkwave '
    
    # 输出波形文件名
    ghw='./wave/wav.ghw'
    vcd=''
else:
    # EDA工具路径
    ghdl=r'e:\ghdl\bin\ghdl.exe '
    gtkwave=r'e:\gtkwave\bin\gtkwave.exe'
    
    # 输出波形文件名
    ghw=r'.\wave\wav.ghw'
    vcd=''


# 源代码
src=['cell.vhd', 'tb.vhd']

# 顶层设计
top='tb'

# 仿真波形查看脚本
tcl='view.tcl'

# 仿真运行时间
stop_time='200ns'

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
    exe(r'rm -f work/*.cf')
    exe(r'rm -f '+ghw)
else:
    exe(r'del /Q work\*.cf')
    exe(r'del /Q '+ghw)

####################
# 编译
####################
print('======== Analysis VHDL files ========');
for f in src: exe(ghdl_a+f)

print('======== Elaboration ========');
exe(ghdl_e+top)

####################
# 仿真
####################
print('======== Simulation ========');
cmd=ghdl_r+top
if vcd: cmd+=' --vcd='+vcd
if ghw: cmd+=' --wave='+ghw
if stop_time: cmd+=' --stop-time='+stop_time
exe(cmd)

####################
# 查看波形
####################
if ghw or vcd:
    if gtkwave:
        print('======== GTKWave ========');
        cmd=gtkwave
        if ghw: cmd+=' '+ghw
        if vcd: cmd+=' '+vcd
        if tcl: cmd+=' -S '+tcl
        exe(cmd)



