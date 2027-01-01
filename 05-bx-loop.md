[← 上一章](04-first-program.md) · [返回目录](README.md)

# 第 5 章　[BX] 和 loop 指令

[课堂问题](#questions) · [实验 4](#lab-4) · [程序索引与断点](#programs) · [编译与调试](#debug)

本章按 8086 实模式讨论。`[bx]` 默认访问 DS:BX，`es:[bx]` 访问 ES:BX。每次执行 `inc bx`，偏移都只增加 **1 个字节**。执行 `loop 标号` 时先将 CX 减 1，结果非零就跳回标号。下文 Debug 命令中的数值均为十六进制。

<a id="questions"></a>
## 课堂问题

### 问题 5.1　按字和字节写入后，内存如何排列？

[源程序 q51.asm](chapter05/q51.asm)

图 5.1 中 DS = 2000H，BX 初值为 1000H。物理地址 21000H 起的两个字节是 `BE 00`，因此 `mov ax,[bx]` 读得 AX = 00BEH。后续写入如下。

| BX | 写入指令 | 受影响的物理地址 | 写入的字节 |
| --- | --- | --- | --- |
| 1002 | `mov [bx],ax` | 21002H、21003H | BE 00 |
| 1004 | `mov [bx],ax` | 21004H、21005H | BE 00 |
| 1005 | `mov [bx],al` | 21005H | BE |
| 1006 | `mov [bx],al` | 21006H | BE |

**最终结果**　从 21000H 到 21007H 依次为 `BE 00 BE 00 BE BE BE ??`。21005H 被覆盖了两次，21007H 始终保留原值，题图未指定它的数值。

用 `debug q51.exe` 装入后，可先输入 `e 2000:1000 be 00 00 00 00 00 00 aa`，再输入 `g 18` 和 `d 2000:1000 1007`。末尾的 AA 应保持不变。

### 问题 5.2、5.3　用加法计算 123 × 236，怎样减少循环次数？

两种解法都从 AX = 0 开始。每轮执行一次加法，`loop` 负责递减 CX。

| 题号 | 初始化 | 循环体中的加法 | 循环次数 | 结果 |
| --- | --- | --- | ---: | --- |
| [5.2 基本写法](chapter05/q52.asm) | `mov cx,236` | `add ax,123` | 236 | AX = 7164H |
| [5.3 改进写法](chapter05/q53.asm) | `mov cx,123` | `add ax,236` | 123 | AX = 7164H |

交换两个因数后少执行 **113 轮**。两次计算都得到十进制 29028。以 `debug q53.exe` 装入后，输入 `g b` 可在 AX 被退出指令覆盖前查看结果。

### 问题 5.4　如何用一个循环求 12 个字节的和？

[源程序 q54.asm](chapter05/q54.asm) · [对照程序 triple.asm](chapter05/triple.asm)

从 `FFFF:0000` 读到 `FFFF:000B`，包括首尾共 12 个字节。令 DS = FFFFH、BX = 0、DX = 0、CX = 12（十进制），执行以下循环。

```asm
sum_byte:
    mov al,[bx]
    mov ah,0
    add dx,ax
    inc bx
    loop sum_byte
```

**结果保存在 DX，BX = 000CH，CX = 0000H**。最大和为 12 × 255 = 3060，16 位足够。清零 AH 可以把 AL 中的无符号字节扩展为字。若直接用 `add dl,al`，低字节溢出的进位不会自动加到 DH。

用 `d ffff:0 b` 查看当前 BIOS 的 12 个字节，再用 `g 17` 核对 DX。各环境的 ROM 内容可能不同。

<a id="lab-4"></a>
## 实验 4　[bx] 和 loop 的使用

> 实验写入的物理地址 00200H 至 0023FH 位于实模式中断向量表内。请在可重置的 DOSBox 会话中按教材练习，避免在真实系统或需要保留运行状态的环境中写入。做完后退出该会话。

### ⑴ 依次写入 0 至 63

[源程序 lab4a.asm](chapter05/lab4a.asm)

设置 `DS = 0000H`、`BX = 0200H`、`AL = 00H`、`CX = 0040H`。每轮先用 `mov [bx],al` 写一个字节，再分别递增 AL 和 BX。第 64 次写入的地址是 `0000:023F`，值为 `3FH`。循环结束时 BX = 0240H、AL = 40H、CX = 0。

### ⑵ 包括退出操作在内，只使用 9 条指令

[源程序 lab4b.asm](chapter05/lab4b.asm)

`0000:0200` 与 `0020:0000` 都对应物理地址 00200H。将 DS 设为 0020H，BX 就能从零开始计数。每次写入时 BL 恰好等于要写入的数，因此可以省去单独的数据寄存器。

```asm
    mov ax,0020h    ; 1
    mov ds,ax       ; 2
    mov bx,0        ; 3
    mov cx,64       ; 4
fill_byte:
    mov [bx],bl     ; 5
    inc bx          ; 6
    loop fill_byte  ; 7
    mov ax,4c00h    ; 8
    int 21h         ; 9
```

这里统计源程序里的机器指令，标号与伪指令不计。结束时 BX = 0040H、CX = 0000H。

**前两题的共同检查方法**　用 Debug 装入相应 EXE，第 ⑴ 题输入 `g 14`，第 ⑵ 题输入 `g 10`。随后输入 `d 0:200 23f`，应看到以下 64 个字节。

```text
0000:0200  00 01 02 03 04 05 06 07-08 09 0A 0B 0C 0D 0E 0F
0000:0210  10 11 12 13 14 15 16 17-18 19 1A 1B 1C 1D 1E 1F
0000:0220  20 21 22 23 24 25 26 27-28 29 2A 2B 2C 2D 2E 2F
0000:0230  30 31 32 33 34 35 36 37-38 39 3A 3B 3C 3D 3E 3F
```

### ⑶ 将退出指令前的代码复制到 0:0200

[源程序 lab4c.asm](chapter05/lab4c.asm)

**两处填空依次为 `cs` 和 `17h`（十进制 23）**。第一条 `mov ax,cs` 配合 `mov ds,ax`，让 DS:BX 从代码段开头读数据。目标 ES:BX 从 `0020:0000` 开始。每次复制一个字节，再让 BX 加 1。

| 代码部分 | 起始偏移 | 字节数（十进制） |
| --- | --- | ---: |
| 令 DS = CS | 0000 | 2 + 2 |
| 令 ES = 0020H | 0004 | 3 + 2 |
| 初始化 BX、CX | 0009 | 3 + 3 |
| 读源字节、写目标字节 | 000F | 2 + 3 |
| `inc bx`、`loop copy_byte` | 0014 | 1 + 2 |
| `mov ax,4C00H` | 0017 | 不复制 |

源范围是 `CS:0000` 至 `CS:0016`，目标范围是 `0000:0200` 至 `0000:0216`。`mov es:[bx],al` 包含一个 ES 段前缀字节 `26H`。若改动源码或换汇编器，请重新反汇编确认退出指令的偏移。

在 DOS 中运行 `debug lab4c.exe`，依次输入以下命令。

```text
u cs:0 1b
g 17
d cs:0 16
d 0:200 216
c cs:0 16 0:200
```

`g 17` 停在退出代码前，此时 BX = 0017H，CX = 0000H。两段字节相同，`c` 不会列出差异。本仓库程序经 MASM 5.0 汇编后，目标区的预期内容如下。

```text
0000:0200  8C C8 8E D8 B8 20 00 8E-C0 BB 00 00 B9 17 00 8A
0000:0210  07 26 88 07 43 E2 F8
```

<a id="programs"></a>
## 程序索引与断点

下表命令适用于刚用 Debug 装入本仓库对应 EXE 的情况。各断点均位于 `mov ax,4C00H` 处，便于查看计算结果。

| 源文件 | 用途 | 断点 | 观察结果 |
| --- | --- | --- | --- |
| [q51.asm](chapter05/q51.asm) | 问题 5.1，字与字节写入 | `g 18` | `d 2000:1000 1007`，先按题意初始化 |
| [pow2.asm](chapter05/pow2.asm) | 程序 5.1，从 2 开始翻倍 11 次 | `g a` | AX = 1000H，即 2¹² |
| [q52.asm](chapter05/q52.asm) | 问题 5.2，累加 236 次 | `g b` | AX = 7164H |
| [q53.asm](chapter05/q53.asm) | 问题 5.3，累加 123 次 | `g b` | AX = 7164H |
| [triple.asm](chapter05/triple.asm) | 取 FFFF:0006 的字节乘 3 | `g 16` | DX = 原字节 × 3 |
| [q54.asm](chapter05/q54.asm) | 问题 5.4，累加 12 个字节 | `g 17` | DX 为字节之和 |
| [copyrom.asm](chapter05/copyrom.asm) | 用 ES 段前缀复制 12 个 ROM 字节 | `g 18` | `c ffff:0 b 0:200` 无差异 |
| [lab4a.asm](chapter05/lab4a.asm) | 实验 4 ⑴ | `g 14` | BX = 0240H |
| [lab4b.asm](chapter05/lab4b.asm) | 实验 4 ⑵ | `g 10` | BX = 0040H |
| [lab4c.asm](chapter05/lab4c.asm) | 实验 4 ⑶ | `g 17` | BX = 0017H |

<a id="debug"></a>
## 编译与调试

在 DOSBox 中进入 `chapter05` 目录，确保 MASM、LINK 和 Debug 可用。以实验 4 ⑵ 为例，在 DOS 提示符下执行以下命令。

```text
masm lab4b.asm;
link lab4b.obj;
debug lab4b.exe
```

进入 Debug 后用 `u cs:0 14` 查看指令，输入 `g 10` 和 `d 0:200 23f` 核对结果。再用 `g` 运行到退出，输入 `q` 返回 DOS。程序没有屏幕输出，直接运行只会回到提示符。

**常见疑问**

- MASM 源码中的 `64` 是十进制，Debug 中的 `40` 才表示同一个数。要直接读取偏移 6 的字节，MASM 5.0 可写 `mov al,ds:[6]`，避免 `mov al,[6]` 被当成立即数。也可像本章程序一样先令 BX = 6，再读 `[bx]`。
- 若循环体在 `loop` 之前且初始 CX = 0，第一次递减会回绕到 FFFFH。循环体共执行 65536 次。需要跳过循环时应另行判断。
- 这些程序沿用第 4 章的单代码段写法。LINK 3.60 提示 `L4021: no stack segment`，表示未声明独立栈段。

**验证说明**　10 个程序均在 DOSBox 中用 MASM 5.0 和 LINK 3.60 构建并运行。断点按生成的 EXE 核对，寄存器及内存结果用机器码和测试数据推演。题意可对照[第四版实验记录](https://www.cnblogs.com/tangxibomb/articles/15887483.html)和[早期版本第 5 章](https://www.path8.net/docs/linux/assembly_language__wangshuang.pdf#page=101)。

[← 上一章](04-first-program.md) · [返回目录](README.md)
