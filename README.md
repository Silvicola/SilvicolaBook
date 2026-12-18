# SilvicolaBook 书籍模板教程

`silvicolabook` 是一套面向中文理工科书籍的 LaTeX 文档类（基于 `ctexbook`），提供 TikZ 封面与封底、前言、8 套莫兰迪主题、横幅式章节页、部分页、定理类环境、摘要框、代码框、列表、高亮与智能引用等完整版式构件。仓库同时包含一本由模板自身排版的说明书 `main.pdf`。

## 预览

版式预览（封面、目录、部分页、章首页、主题页、定理环境页）：

![版式预览](docs/images/layout.jpg)

8 套莫兰迪主题封面（上排：blue 蓝灰、slate 石板、sage 灰绿、lavender 薰衣草；下排：powder 粉雾蓝、blush 腮红粉、mauve 藕紫、mocha 摩卡）：

![八套主题封面](docs/images/themes.jpg)

## 特性

- 默认 A4（11pt 正文）与可选 B5（10pt 正文）两种开本，一套主文件通过文档类选项切换。
- 8 套低饱和莫兰迪主题，同步驱动封面封底、目录横幅、章首页横幅与部分页装饰。
- 完整的书籍结构：前言、目录、无页码空白页、部分页（含可选导语）、章首页、附录、封底。
- 9 类定理环境、证明 / 解答 / 注、古风摘要框、minted 代码框、三线表、图标列表、文本与公式高亮、cleveref 智能引用。
- 中文排版细节：首行缩进两字符、宋体页眉、奇偶页页眉分区、居中部分页与目录标题、章标题等距规则。
- 正文中文使用霞鹜文楷，西文 TeX Gyre Termes，数学 STIX Two Math。

## 环境要求

- TeX Live 2026 或更新版本，使用 XeLaTeX 编译。
- Python 与 Pygments，且 `pygmentize` 在 PATH 中（minted 代码高亮需要）。
- 编译时需带 `-shell-escape`。

## 快速开始

```bash
build.bat            # 连续编译三遍 main.tex（默认 A4）
build.bat clean      # 清理辅助文件后再编译
```

也可以手动执行 `xelatex -shell-escape main.tex` 三次，使目录、引用与代码框稳定。

### 切换纸张与主题

编辑 `main.tex` 的文档类选项：

```latex
\documentclass[oneside]{silvicolabook}              % 默认 A4，11pt
\documentclass[oneside,b5paper]{silvicolabook}      % B5，10pt
\documentclass[oneside,theme=sage]{silvicolabook}   % 默认主题为 blue
```

主题也可在正文中随时用 `\SilvicolaTheme{主题名}` 切换。

## 目录结构

```
silvicolabook.cls              文档类
main.tex                       主文件（默认 A4、11pt、单面）
main.pdf                       编译成品
build.bat                      Windows 一键构建脚本（三遍编译）
chapters/                      前言、正文六章与附录三则
assets/                        封面与封底插图
figures/Ch2/theme-covers.pdf   八套主题封面图
examples/cover.tex             最小封面示例
examples/themes.tex            八套主题封面示例
examples/make-theme-covers.tex 生成 figures/Ch2/theme-covers.pdf 的源文件
docs/images/                   README 预览图
licenses/                      LPPL 1.3c 与 CC BY 4.0 协议全文
README.md
LICENSE
```

## 文档类选项

| 选项 | 默认值 | 说明 |
| --- | --- | --- |
| `a4paper` / `b5paper` | `a4paper` | A4 为 11pt 正文，B5 为 10pt 正文 |
| `theme=...` | `blue` | 主题名：`blue`、`slate`、`sage`、`lavender`、`powder`、`blush`、`mauve`、`mocha` |
| `icons=true\|false` | `true` | 节图标、定理框图标与提示环境图标总开关 |
| `hyperlinks=true\|false` | `true` | 加载 hyperref 与 PDF 书签 |
| `linkcolor=<HTML hex>` | `6C7D91` | 链接颜色 |

## 常用接口

- `\SilvicolaSetup{title={...}, subtitle={...}, author={...}}`：书名、英文副标题、作者三个字段。
- `\SilvicolaFrontCover`、`\SilvicolaBackCover`、`\SilvicolaCovers`：封面、封底与两者。
- `\SilvicolaTheme{...}`：切换主题。
- `\SilvicolaBlankPage`：目录与正文之间的无页码空白页。
- `\part{...}` + 可选 `partintro` 环境、`preface` 环境、`\frontmatter` / `\mainmatter` / `\appendix` / `\backmatter`：整体结构控制。

详细用法见 `main.pdf` 正文第 1–3 章。

## 示例与插图

- 单封面示例：`xelatex examples/cover.tex`
- 八主题封面示例：`xelatex examples/themes.tex`
- 第二章封面图：在项目根目录对 `examples/make-theme-covers.tex` 连续编译两遍，将其生成的 `make-theme-covers.pdf` 改名覆盖 `figures/Ch2/theme-covers.pdf`。

## 自定义

- 主题色值与装饰图案定义在 `silvicolabook.cls` 的 `Morandi palette` 与 `themes` 区域。
- 版心、页边距与页眉页脚参数在类文件的 `page geometry` 与 `fancyhdr` 区域。
- 字体在 `fonts` 区域统一设定（西文 TeX Gyre Termes，中文霞鹜文楷，数学 STIX Two Math，页眉霞鹜新致宋）。

## 许可证

本项目按文件类型采用双重许可，详见 [LICENSE](LICENSE)：

- **LaTeX 文档类与构建代码**（`silvicolabook.cls`、`main.tex`、`build.bat`、`examples/`）：[LaTeX Project Public License 1.3c](licenses/LPPL-1.3c.txt) 或更新版本，维护者 Silvicola。
- **教程文档、插图与成品 PDF**（`chapters/`、`README.md`、`docs/`、`assets/`、`figures/Ch2/theme-covers.pdf`、`main.pdf`）：[Creative Commons Attribution 4.0 International](licenses/CC-BY-4.0.txt)（CC BY 4.0），使用时请署名 Silvicola 并注明是否修改。
- 字体文件未随仓库分发，所引用的字体遵循各自原有许可。
