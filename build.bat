@echo off
REM SilvicolaBook build.bat - LaTeX Project Public License 1.3c or later;
REM see LICENSE and licenses/LPPL-1.3c.txt. Maintainer: Silvicola.
REM ============================================================
REM  silvicola book 一键构建脚本（Windows）
REM  用法：
REM    build.bat            三遍 xelatex -shell-escape 编译 main.tex（默认 A4 版式）
REM    build.bat clean      清理辅助文件后再编译 main.tex
REM  说明：minted 代码框需要 -shell-escape，且 PATH 中需能找到 pygmentize
REM        如需 B5 开本，将 main.tex 中 \documentclass[oneside]{silvicolabook}
REM        改为 \documentclass[oneside,b5paper]{silvicolabook} 后重新运行本脚本
REM ============================================================
setlocal
cd /d "%~dp0"

set MAIN=main
set PASSES=3
set FLAG=-shell-escape

if /i "%~1"=="clean" (
    del /q "%MAIN%.aux" "%MAIN%.toc" "%MAIN%.out" "%MAIN%.log" "%MAIN%.listing" 2>nul
)

echo 开始构建：%PASSES% 遍 xelatex %FLAG% %MAIN%.tex
for /l %%i in (1,1,%PASSES%) do (
    echo [%%i/%PASSES%] xelatex %FLAG% -interaction=nonstopmode %MAIN%.tex
    xelatex %FLAG% -interaction=nonstopmode %MAIN%.tex >nul
    if errorlevel 1 (
        echo 错误：第 %%i 遍编译失败，详见 %MAIN%.log
        exit /b 1
    )
)

if not exist "%MAIN%.pdf" (
    echo 错误：未生成 %MAIN%.pdf
    exit /b 1
)
echo 构建成功：%~dp0%MAIN%.pdf
exit /b 0
