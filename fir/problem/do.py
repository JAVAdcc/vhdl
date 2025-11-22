#!/usr/bin/env python
#coding=utf-8

import sys
import os

os.chdir(sys.path[0])

# EDA工具路径
ghdl=r'ghdl ' if sys.platform=='darwin' else r'e:\ghdl\bin\ghdl.exe '


# 源代码
src=['fir_sec.vhd', 'fir.vhd', 'tb.vhd']

# 顶层设计
top='tb'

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
    exe(r'rm -f output.txt')
else:
    exe(r'del /Q work\*.cf')
    exe(r'del /Q output.txt')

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
cmd=ghdl_r+top+' --stop-time='+stop_time
exe(cmd)

####################
# 检查输出
####################
import numpy as np
import matplotlib.pyplot as plt

din  = np.genfromtxt('input.txt')       # VHDL输入数据文件
dout = np.genfromtxt('output.txt')      # VHDL输出数据文件
h    = [1,2,3,-4,-5]                    # 卷积核（保持和tb.vhd的内容一致）
dout_ref=np.convolve(h,din,mode='full') # 卷积参考答案

# 显示卷积结果
plt.clf()
plt.plot(din[2:],'y')
plt.plot(dout[2:],'ko') # 注意：VHDL输出和参考输出相差2个时钟延迟
plt.plot(dout_ref,'r.-')
plt.legend(['input','output','reference output'])
plt.show()



