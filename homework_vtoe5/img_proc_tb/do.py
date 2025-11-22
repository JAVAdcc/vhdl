#!/usr/bin/env python
#coding=utf-8

import sys
import os

os.chdir(sys.path[0])

# 源代码
src=['vote5.vhd', 'img_proc_tb.vhd']

# 顶层设计
top='tb_conf'

# 仿真运行时间
stop_time='3ms'

# 工具路径
if sys.platform=='darwin':  # MacOS
    ghdl=r'ghdl '
    gtkwave=r'/opt/homebrew/bin/gtkwave.app/Contents/Resources/bin/gtkwave '
else:
    ghdl=r'e:\ghdl\bin\ghdl.exe '
    gtkwave=r'e:\gtkwave\bin\gtkwave.exe'

# 命令配置
ghdl_a=ghdl+r'-a --workdir=work --std=93 -fexplicit --ieee=synopsys '
ghdl_e=ghdl+r'-e --workdir=work --std=93 -fexplicit --ieee=synopsys '
ghdl_r=ghdl+r'-r --workdir=work '

def exe(s):
    print(s)
    os.system(s)

# 清除之前结果

if sys.platform=='darwin':  # MacOS
    exe(r'rm -rf work\*.*')
    exe(r'rm -rf img_out.txt')
else:
    exe(r'del /Q work\*.*')
    exe(r'del /Q img_out.txt')
    
# 编译
for f in src: 
    exe(ghdl_a+f)
exe(ghdl_e+top)

# 仿真
exe(ghdl_r+top+' --stop-time='+stop_time)

# 读回图像并显示
import matplotlib.pyplot as plt
import numpy as np

h,w=600,422

# 原始图像
with open('img_in.txt','rt') as f:
    img_in=[eval(ln) for ln in f]
img_in=np.array(img_in).reshape(h,w)

# VHDL语言处理后图像
with open('img_out.txt','rt') as f:
    img_out=[eval(ln) for ln in f]
img_out=np.array(img_out).reshape(h,w)

plt.clf()
plt.subplot(1,2,1)
plt.imshow(img_in,cmap='gray')
plt.title('image in')
plt.subplot(1,2,2)
plt.imshow(img_out,cmap='gray')
plt.title('output image from VHDL')
plt.show()





