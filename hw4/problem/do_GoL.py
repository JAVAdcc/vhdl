#!/usr/bin/env python
#coding=utf-8

import sys
import os

os.chdir(sys.path[0])

if sys.platform=='darwin':  # MacOS
    # EDA工具路径
    ghdl=r'ghdl '
    gtkwave=r'/opt/homebrew/bin/gtkwave.app/Contents/Resources/bin/gtkwave '
else:
    # EDA工具路径
    ghdl=r'e:\ghdl\bin\ghdl.exe '
    gtkwave=r'e:\gtkwave\bin\gtkwave.exe'
    


# 源代码
src=['cell.vhd', 'GoL_tb.vhd']

# 顶层设计
top='GoL_tb'

# 仿真波形查看脚本
tcl='view.tcl'

# 仿真运行时间
stop_time='600ns'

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
else:
    exe(r'del /Q work\*.cf')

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
if stop_time: cmd+=' --stop-time='+stop_time
exe(cmd)




