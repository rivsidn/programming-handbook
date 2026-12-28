
编程语言学习汇总，记录常用用法。

工具特定的语言可以放到工具目录中，这样方便查阅。


* 以方便查阅为前提，字越少越好，通过google能轻易得到的可以不记录

## 笔记和示例

从 [目录](SUMMARY.md) 查阅笔记。各章节的示例保留了原有的项目和练习目录。

| 主题 | 示例 |
| --- | --- |
| 汇编 | [x86 与 GNU 汇编](ASM/README.md)、[NASM](NASM/examples/) |
| Bash、C | [Bash](bash/examples/)、[C](C/examples/) |
| Python、Rust | [Python](python/examples/)、[Rust](Rust/README.md) |
| 构建和跟踪 | [Makefile](makefile/examples/)、[bpftrace](bpftrace/examples/)、[SystemTap](systemtap/README.md) |

## Emacs 批注

安装 `annotate` 后，打开章节中的文件。已经打开的文件可以重新打开以加载仓库配置。
Emacs 首次询问时，确认信任本仓库的目录局部配置。启用 `M-x annotate-mode`，然后用 `M-x annotate-annotate` 添加批注。

批注保存在各章节自己的 `.annotations/notes`，同一章节的子目录共用这个文件。
批注中的原文路径相对于章节目录，可以在不同克隆位置读取。提交对应的 `notes` 文件即可同步批注。
新增章节时，创建 `.annotations/` 并放入 `.gitkeep`，即可启用这个章节的批注保存位置。


