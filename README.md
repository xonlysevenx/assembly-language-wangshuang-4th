# 王爽《汇编语言》第 4 版 · 参考答案

按教材题号查阅第 1 至 5 章的课堂问题、检测点和实验。点击题号直接跳到题解。

| 章节 | 课堂问题 | 检测点 | 实验 |
| --- | --- | --- | --- |
| [第 1 章　基础知识](01-basics.md) | — | [1.1 总线与存储容量](01-basics.md#check-11) | — |
| [第 2 章　寄存器](02-registers.md) | [2.1 至 2.3](02-registers.md#questions) | [2.1 寄存器运算](02-registers.md#check-21) · [2.2 寻址范围](02-registers.md#check-22) · [2.3 IP](02-registers.md#check-23) | [实验 1　Debug 入门](02-registers.md#lab-1) |
| [第 3 章　寄存器（内存访问）](03-memory.md) | [3.1 至 3.5 读写内存](03-memory.md#questions) · [3.6 至 3.11 栈](03-memory.md#stack) | [3.1 内存与指令](03-memory.md#check-31) · [3.2 逆序复制](03-memory.md#check-32) | [实验 2　内存与栈](03-memory.md#lab-2) |
| [第 4 章　第一个程序](04-first-program.md) | [4.1、4.2 程序的装入和返回](04-first-program.md#questions) | — | [实验 3　编程、编译、连接、跟踪](04-first-program.md#lab-3) |
| [第 5 章　[BX] 和 loop 指令](05-bx-loop.md) | [5.1 至 5.4 内存访问与循环](05-bx-loop.md#questions) | — | [实验 4　[bx] 和 loop 的使用](05-bx-loop.md#lab-4) |

第 4 章源码　[程序 4.1](chapter04/1.asm) · [实验 3](chapter04/t1.asm)

第 5 章源码　[全部程序与调试断点](05-bx-loop.md#programs) · [实验 4 ⑴](chapter05/lab4a.asm) · [实验 4 ⑵](chapter05/lab4b.asm) · [实验 4 ⑶](chapter05/lab4c.asm)

## 查答案前

- **题目与版本**　题干为题意概述，保留关键条件和数值。答案为学习参考。题目原文、插图及不同印次的差异请以王爽著、清华大学出版社出版的[《汇编语言（第 4 版）》](https://www.tup.tsinghua.edu.cn/bookscenter/book_07970801.html)（ISBN 9787302539414）为准。
- **读数**　按 8086 实模式讨论。寄存器表、地址和内存字节默认用十六进制。正文用 `H` 标明十六进制，DOS Debug 输入时省略 `H`。例如十进制 `62627` 在 Debug 中要输入 `F4A3`。
- **实验**　建议在可重置的 DOS 模拟环境中使用 Debug，确保示例地址可用，代码、数据和栈互不覆盖。表中列出推算结果，ROM 字节和屏幕显示取决于环境。

## 核对资料

题号与实验任务可对照[第四版学习记录](https://www.cnblogs.com/tangxibomb/articles/15887483.html)，寄存器计算可参阅[前三章检测点整理](https://www.cnblogs.com/cs-Miscellaneous/p/14654317.html)和[第 3 章逐步分析](https://hansimov.gitbook.io/asm-lang/solutions/ch03-registers-memory-access)。课堂问题另参考[早期版本教材](https://www.path8.net/docs/linux/assembly_language__wangshuang.pdf)，题号可能随版本变化。
