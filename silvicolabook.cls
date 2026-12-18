%% silvicolabook.cls
%% A bilingual (Chinese/English) book class for science and engineering,
%% with Morandi-style TikZ front/back covers.
%% Requires XeLaTeX.  TeX Live 2026.
%% ------------------------------------------------------------------
%% This work may be distributed and/or modified under the conditions of
%% the LaTeX Project Public License, either version 1.3c of this license
%% or (at your option) any later version.
%% The latest version of this license is in
%%   https://www.latex-project.org/lppl.txt
%% and version 1.3c or later is part of all distributions of LaTeX
%% version 2008 or later.
%%
%% This work has the LPPL maintenance status `maintained'.
%% The Current Maintainer of this work is Silvicola.
%%
%% This work consists of silvicolabook.cls, main.tex, build.bat and the
%% files under examples/.
%% Tutorial text, illustrations and main.pdf are licensed under CC BY 4.0;
%% see the LICENSE file in the project root.
%% ------------------------------------------------------------------

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{silvicolabook}[2026/12/18 v1.0-beta Silvicola bilingual book]

% ---------- options (kvoptions) ----------
%   a4paper | b5paper              paper size (default a4paper, 11pt body; b5paper = B5, 10pt)
%   theme=blue|slate|sage|lavender|powder|blush|mauve|mocha   cover theme (default blue)
%   icons=true|false              show/hide icons in headings, TOC and boxes
%   hyperlinks=true|false         load hyperref + bookmark
%   linkcolor=<HTML hex>          link colour, default 6C7D91
\newif\ifsilvi@bfive
\RequirePackage{kvoptions}
\SetupKeyvalOptions{family=silvi,prefix=silvi@}
\DeclareVoidOption{b5paper}{\silvi@bfivetrue}
\DeclareVoidOption{a4paper}{\silvi@bfivefalse}
\DeclareStringOption[blue]{theme}
\DeclareBoolOption[true]{icons}
\DeclareBoolOption[true]{hyperlinks}
\DeclareStringOption[6C7D91]{linkcolor}
\DeclareDefaultOption{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessKeyvalOptions*

\ifsilvi@bfive
  \LoadClass[UTF8,scheme=plain,fontset=none,b5paper,10pt]{ctexbook}
\else
  \LoadClass[UTF8,scheme=plain,fontset=none,a4paper,11pt]{ctexbook}
\fi

% ---------- page geometry ----------
\RequirePackage{geometry}
\ifsilvi@bfive
  \geometry{paperwidth=176mm,paperheight=250mm,
    left=20mm,right=20mm,top=28mm,bottom=22mm,
    headheight=22pt,headsep=12mm,footskip=11mm}
\else
  \geometry{paperwidth=210mm,paperheight=297mm,
    left=26mm,right=26mm,top=32mm,bottom=26mm,
    headheight=22pt,headsep=13mm,footskip=13mm}
\fi

% ---------- packages ----------
\RequirePackage{graphicx}
\RequirePackage{indentfirst}
\setlength{\parindent}{2em}
\RequirePackage{amsmath}
\RequirePackage{xcolor}
\RequirePackage{pgfkeys}
\RequirePackage{tikz}
\RequirePackage{fontawesome6}
\RequirePackage{etoolbox}
\usetikzlibrary{calc,positioning,shadings}

% ---------- fonts ----------
% Western: TeX Gyre Termes (Times), Heros (Helvetica), Fira Code / Fira Mono
% Math:    STIX Two Math (designed to match Times)
% CJK:     LXGW WenKai (霞鹜文楷) with weight-based variant mapping
\RequirePackage{fontspec}
\setmainfont{TeX Gyre Termes}
\setsansfont{TeX Gyre Heros}
\IfFontExistsTF{Fira Code}
  {\setmonofont{Fira Code}}
  {\setmonofont{FiraMono-Regular.otf}}
% display faces for quotation and letter-spaced labels
\newfontfamily\silvi@gar{EB Garamond}[Ligatures=TeX]
\newfontfamily\silvi@caps{EB Garamond}[Ligatures=TeX,LetterSpace=14]
\newfontfamily\silvi@sym{DejaVuSans.ttf}
\newfontfamily\silvi@soft{TeX Gyre Bonum}
\newfontfamily\silvi@geom{TeX Gyre Adventor}[LetterSpace=8]
\RequirePackage{unicode-math}
\setmathfont{STIX Two Math}
% CJK main + weight-based variants
\setCJKmainfont{LXGW WenKai}[BoldFont=LXGW WenKai Medium, AutoFakeSlant=0.18]
\setCJKsansfont{LXGW WenKai Medium}
\setCJKmonofont{LXGW WenKai Mono}
\newCJKfontfamily\songti{LXGW WenKai}
\newCJKfontfamily\kaishu{LXGW WenKai}
\newCJKfontfamily\heiti{LXGW WenKai Medium}
\newCJKfontfamily\fangsong{LXGW WenKai Light}
\newCJKfontfamily\silvi@heiti{LXGW WenKai Medium}[FakeBold=2.2]
\newCJKfontfamily\silvi@songti{LXGW Neo ZhiSong}

% ---------- Morandi palette ----------
\definecolor{silvi@blue}  {HTML}{8493A6}
\definecolor{silvi@slate} {HTML}{586A7A}
\definecolor{silvi@sage}  {HTML}{AFC7B5}
\definecolor{silvi@lavender}{HTML}{D8CBE8}
\definecolor{silvi@powder}{HTML}{C9E1F0}
\definecolor{silvi@blush}{HTML}{F2C6CF}
\definecolor{silvi@mauve} {HTML}{8B8599}
\definecolor{silvi@mocha} {HTML}{5F5148}
\definecolor{silvi@paper} {HTML}{FCFCFC}
\definecolor{silvi@ink}   {HTML}{4A5560}
\definecolor{silvi@stamp} {HTML}{9AA6B2}
\definecolor{silvi@rule}  {HTML}{A8B6C4}
\definecolor{silvi@rulelight} {HTML}{B9C6D3}
\definecolor{silvi@ruledark}  {HTML}{B6A99C}
\definecolor{silvi@shadow} {HTML}{3C4652}
\definecolor{silvi@faint}  {HTML}{C4D0DC}
\definecolor{silvi@rulesage}{HTML}{93AD9C}
\definecolor{silvi@rulelavender}{HTML}{BFAFD6}
\definecolor{silvi@rulepowder}{HTML}{A8C6DA}
\definecolor{silvi@ruleblush}{HTML}{DAA9B6}
\definecolor{silvi@accentblue}{HTML}{6C7D91}
\definecolor{silvi@accentslate}{HTML}{465666}
\definecolor{silvi@accentsage}{HTML}{5E7A68}
\definecolor{silvi@accentlavender}{HTML}{7E6E9E}
\definecolor{silvi@accentpowder}{HTML}{5E7F99}
\definecolor{silvi@accentblush}{HTML}{A66A78}
\definecolor{silvi@accentmauve}{HTML}{6F687E}
\definecolor{silvi@accentmocha}{HTML}{4A3D35}
\colorlet{silvi@accent}{silvi@accentblue}

\colorlet{silvi@bg}{silvi@blue}
\colorlet{silvi@fg}{silvi@paper}
\colorlet{silvi@rule}{silvi@rulelight}
\colorlet{silvi@sub}{silvi@faint}

% ---------- key-value interface ----------
% Four required, semantics-named fields:
%   title    -> big staggered book title, use \\ to break into two lines
%   subtitle -> English subtitle, set in italic
%   author   -> author line
%   updated  -> date / update line
% Everything else is decorative and has a sensible default.
% current date in English-long form, e.g. "16 December 2026"
\newcommand{\silvi@monthname}{\ifcase\month\or
  January\or February\or March\or April\or May\or June\or
  July\or August\or September\or October\or November\or December\fi}
\newcommand{\silvi@today}{\the\day\space\silvi@monthname\space\the\year}

\def\silvi@title{数学物理\\ 方法}
\def\silvi@subtitle{Methods of Mathematical Physics}
\def\silvi@author{Silvicola}
\def\silvi@updated{\silvi@today}
\def\silvi@authoren{Mathematical\\ Physics}
\def\silvi@series{数学是科学的皇后}
\def\silvi@category{WE SHALL REACH THE STARS}
\def\silvi@bookno{NO.001}
\def\silvi@kind{$\displaystyle \hat{H}\Psi = i\hbar\frac{\partial}{\partial t}\Psi$}
\def\silvi@deco{······ Silvicola}
\def\silvi@decob{『我们终将抵达群星』}
\def\silvi@authorline{Silvicola ········· 著}
\def\silvi@authorlineb{@ ········· Science Book}
\def\silvi@verseaen{The book of nature is written in the language of mathematics.}
\def\silvi@verseazh{自 然 之 书 以 数 学 之 言 写 成}
\def\silvi@verseben{God used beautiful mathematics in creating the world.}
\def\silvi@versebzh{上 帝 以 美 妙 的 数 学 创 造 世 界}
\def\silvi@versecen{Imagination is more important than knowledge.}
\def\silvi@verseczh{想 象 力 比 知 识 更 重 要}
\def\silvi@badge{Axiom}
\def\silvi@imprint{PRINCIPIA\\ MATHEMATICA}
\def\silvi@stampzh{万物皆数}
\def\silvi@pinyin{WAN\\ WU\\ JIE\\ SHU}
\def\silvi@motto{『判天地之美\quad 析万物之理』}
\def\silvi@tagline{『格物致知\quad 穷理尽性』}
\def\silvi@verseen{If I have seen further it is by standing on\\
  the shoulders of giants. (Isaac Newton)}
\def\silvi@seriesen{THE LANGUAGE\\ OF\\ NATURE}
\def\silvi@latin{{\normalfont\textbraceleft}\,$\mathrm{e}^{\mathrm{i}x} = \cos x + \mathrm{i}\sin x$\,{\normalfont\textbraceright}}
\def\silvi@orn{feather}
\def\silvi@frontfig{assets/math-surface-pen.png}
\def\silvi@backfig{assets/physics-plate-pen.png}

% ---------- themes (class option theme=... or \SilvicolaTheme{...}) ----------
\pgfkeys{
  /silvi/.is family,
  /silvi,
  theme/.is choice,
  theme/blue/.code={\colorlet{silvi@bg}{silvi@blue}\colorlet{silvi@fg}{silvi@paper}\colorlet{silvi@rule}{silvi@rulelight}\colorlet{silvi@sub}{silvi@faint}\colorlet{silvi@accent}{silvi@accentblue}\def\silvi@orn{feather}},
  theme/slate/.code={\colorlet{silvi@bg}{silvi@slate}\colorlet{silvi@fg}{silvi@paper}\colorlet{silvi@rule}{silvi@rulelight}\colorlet{silvi@sub}{silvi@faint}\colorlet{silvi@accent}{silvi@accentslate}\def\silvi@orn{atom}},
  theme/sage/.code={\colorlet{silvi@bg}{silvi@sage}\colorlet{silvi@fg}{silvi@ink}\colorlet{silvi@rule}{silvi@rulesage}\colorlet{silvi@sub}{silvi@ink}\colorlet{silvi@accent}{silvi@accentsage}\def\silvi@orn{leaf}},
  theme/lavender/.code={\colorlet{silvi@bg}{silvi@lavender}\colorlet{silvi@fg}{silvi@ink}\colorlet{silvi@rule}{silvi@rulelavender}\colorlet{silvi@sub}{silvi@ink}\colorlet{silvi@accent}{silvi@accentlavender}\def\silvi@orn{star}},
  theme/powder/.code={\colorlet{silvi@bg}{silvi@powder}\colorlet{silvi@fg}{silvi@ink}\colorlet{silvi@rule}{silvi@rulepowder}\colorlet{silvi@sub}{silvi@ink}\colorlet{silvi@accent}{silvi@accentpowder}\def\silvi@orn{cloud}},
  theme/blush/.code={\colorlet{silvi@bg}{silvi@blush}\colorlet{silvi@fg}{silvi@ink}\colorlet{silvi@rule}{silvi@ruleblush}\colorlet{silvi@sub}{silvi@ink}\colorlet{silvi@accent}{silvi@accentblush}\def\silvi@orn{heart}},
  theme/mauve/.code={\colorlet{silvi@bg}{silvi@mauve}\colorlet{silvi@fg}{silvi@paper}\colorlet{silvi@rule}{silvi@rulelight}\colorlet{silvi@sub}{silvi@faint}\colorlet{silvi@accent}{silvi@accentmauve}\def\silvi@orn{book}},
  theme/mocha/.code={\colorlet{silvi@bg}{silvi@mocha}\colorlet{silvi@fg}{silvi@paper}\colorlet{silvi@rule}{silvi@rulelight}\colorlet{silvi@sub}{silvi@faint}\colorlet{silvi@accent}{silvi@accentmocha}\def\silvi@orn{mug}}
}
% switch cover/back-cover theme at any time: \SilvicolaTheme{blue|slate|sage|lavender|powder|blush|mauve|mocha}
\newcommand{\SilvicolaTheme}[1]{\pgfkeys{/silvi/theme=#1}}
% apply class option theme=... if given
\pgfkeys{/silvi/theme=\silvi@theme}

% ---------- public interface: only three fields ----------
%   title    -> big staggered book title, use \\ to break into two lines
%   subtitle -> English subtitle, set in italic
%   author   -> author line
% Everything else (decorative texts, ornaments, illustrations) is fixed by the class.
\pgfkeys{
  /silvi/user/.is family,
  /silvi/user,
  title/.store in=\silvi@title,
  subtitle/.store in=\silvi@subtitle,
  author/.store in=\silvi@author
}
\newcommand{\SilvicolaSetup}[1]{\pgfkeys{/silvi/user,#1}}

% ---------- geometry helpers ----------
\newcommand{\silvi@P}[2]{($(current page.north west)+(#1,-#2)$)}
% font sizes scale with the page width, so A4 and B5 share one layout
\newcommand{\silvi@fs}[2]{\fontsize{#1\paperwidth}{#2\paperwidth}\selectfont}
\newcommand{\silvi@hline}[2]{\draw[silvi@rule,line width=.35pt]
  \silvi@P{#1}{#2} -- \silvi@P{0.98}{#2};}

% Measured profile: wide soft shade from the left edge, then two creases.
\definecolor{silvi@fold}{HTML}{5C6A76}
\definecolor{silvi@edgeshade}{HTML}{8C99A4}
\newcommand{\silvi@spine}{%
  \shade[left color=silvi@edgeshade,right color=silvi@bg,opacity=.55]
    \silvi@P{0}{0} rectangle \silvi@P{0.055}{1};
  \draw[silvi@fold,line width=.5pt,opacity=.6]
    \silvi@P{0.038}{0} -- \silvi@P{0.038}{1};
  \shade[left color=silvi@fold,right color=silvi@bg,opacity=.22]
    \silvi@P{0.038}{0} rectangle \silvi@P{0.052}{1};
  \draw[silvi@fold,line width=.45pt,opacity=.42]
    \silvi@P{0.070}{0} -- \silvi@P{0.070}{1};
  \shade[left color=silvi@fold,right color=silvi@bg,opacity=.16]
    \silvi@P{0.070}{0} rectangle \silvi@P{0.082}{1};
}

% The perforated band is one closed path: top edge with semicircular dips,
% right edge, bottom edge with semicircular dips, left edge.  No clip, so no
% seam line.  Measured: pitch 0.0405W, notch radius 0.0120W, first centre
% 0.0287W, 24 notches per edge.
\newcommand{\silvi@bandshape}{%
  \fill[silvi@paper]
    \silvi@P{0}{0.611}
    \foreach \silvi@i in {0,...,23}{%
      -- \silvi@P{0.0287 + \silvi@i*0.0405 - 0.0120}{0.611}
      arc[start angle=180,end angle=360,radius=0.0120\paperwidth]
    }
    -- \silvi@P{1}{0.611}
    -- \silvi@P{1}{0.985}
    \foreach \silvi@i in {23,...,0}{%
      -- \silvi@P{0.0287 + \silvi@i*0.0405 + 0.0120}{0.985}
      arc[start angle=0,end angle=180,radius=0.0120\paperwidth]
    }
    -- \silvi@P{0}{0.985}
    -- cycle;
}

% theme ornaments (blue=feather, slate=atom, sage=leaf, lavender=star, powder=cloud, blush=heart, mauve=book, mocha=mug)
\newcommand{\silvi@orn@feather}{%
  \node[color=silvi@fg,rotate=22,font=\silvi@fs{0.062}{0.062}]
    at \silvi@P{0.762}{0.280} {\faFeather};
}
\newcommand{\silvi@orn@moon}{%
  \node[color=silvi@fg,rotate=-25,font=\silvi@fs{0.060}{0.066}]
    at \silvi@P{0.762}{0.284} {\faMoon};
}
\newcommand{\silvi@orn@atom}{%
  \node[color=silvi@fg,font=\silvi@fs{0.066}{0.070}]
    at \silvi@P{0.762}{0.282} {\faAtom};
}
\newcommand{\silvi@orn@leaf}{%
  \node[color=silvi@fg,rotate=-15,font=\silvi@fs{0.058}{0.062}]
    at \silvi@P{0.762}{0.282} {\faLeaf};
}
\newcommand{\silvi@orn@star}{%
  \node[color=silvi@fg,rotate=12,font=\silvi@fs{0.060}{0.064}]
    at \silvi@P{0.762}{0.282} {\faStar};
}
\newcommand{\silvi@orn@cloud}{%
  \node[color=silvi@fg,font=\silvi@fs{0.064}{0.068}]
    at \silvi@P{0.762}{0.284} {\faCloud};
}
\newcommand{\silvi@orn@heart}{%
  \node[color=silvi@fg,rotate=-12,font=\silvi@fs{0.060}{0.064}]
    at \silvi@P{0.762}{0.284} {\faHeart};
}
\newcommand{\silvi@orn@book}{%
  \node[color=silvi@fg,font=\silvi@fs{0.062}{0.066}]
    at \silvi@P{0.762}{0.284} {\faBook};
}
\newcommand{\silvi@orn@mug}{%
  \node[color=silvi@fg,font=\silvi@fs{0.062}{0.066}]
    at \silvi@P{0.762}{0.284} {\faMugHot};
}
\newcommand{\silvi@ornament}{\csname silvi@orn@\silvi@orn\endcsname}

% split title at \\ into two staggered lines
\def\silvi@tlA{}\def\silvi@tlB{}
\def\silvi@split#1\\#2\silvi@stop{\def\silvi@tlA{#1}\def\silvi@tlB{#2}}

% ---------- staggered title block, shared by covers ----------
% All coordinates measured from the enlarged reference cover:
%   rules at 0.086 0.134 0.180 0.228 0.276 0.323 0.371 0.467 0.561
\newcommand{\silvi@titleblock}{%
  % date / updated, left-centre
  \node[anchor=west,color=silvi@fg,font=\silvi@gar\silvi@fs{0.028}{0.034}]
    at \silvi@P{0.231}{0.210} {(\silvi@updated)};
  % quill ornament
  \silvi@ornament
  % big title, two staggered lines (line 2 right edge further right)
  \expandafter\silvi@split\silvi@title\\\silvi@stop
  \node[anchor=north east,align=right,color=silvi@fg,font=\silvi@fs{0.078}{0.100}]
    at \silvi@P{0.725}{0.268} {\silvi@tlA};
  \node[anchor=north east,align=right,color=silvi@fg,font=\silvi@fs{0.078}{0.100}]
    at \silvi@P{0.912}{0.345} {\silvi@tlB};
  % author handle: @ + name, before title line 2
  \node[anchor=north west,color=silvi@sub,
        font=\silvi@gar\silvi@fs{0.022}{0.026}]
    at \silvi@P{0.280}{0.351} {@\;\itshape\silvi@author};
  % subtitle, italic, left of centre
  \node[anchor=north west,align=left,color=silvi@fg,font=\itshape\silvi@gar\silvi@fs{0.038}{0.048}]
    at \silvi@P{0.245}{0.398} {\silvi@subtitle};
  % small tag with dotted leader, right
  \node[anchor=north east,color=silvi@sub,font=\silvi@fs{0.016}{0.020}]
    at \silvi@P{0.917}{0.448} {\silvi@decob};
}

% ---------- front cover ----------
\newcommand{\SilvicolaFrontCover}{%
  \clearpage
  \thispagestyle{empty}
  \noindent
  \begin{tikzpicture}[remember picture,overlay,x=\paperwidth,y=\paperheight]
    \fill[silvi@bg] (current page.north west) rectangle (current page.south east);

    % full-width rules in the upper field (measured positions)
    \foreach \silvi@yy in {0.086,0.134,0.180,0.228,0.276,0.323,0.371,0.467,0.561}{%
      \draw[silvi@rule,line width=.35pt] \silvi@P{0.02}{\silvi@yy} -- \silvi@P{0.98}{\silvi@yy};%
    }
    \silvi@spine

    % top labels
    \node[anchor=north west,color=silvi@fg,font=\kaishu\silvi@fs{0.021}{0.026}]
      at \silvi@P{0.102}{0.050} {\silvi@series};
    \node[anchor=north east,color=silvi@fg,font=\silvi@gar\silvi@fs{0.022}{0.026}]
      at \silvi@P{0.920}{0.050} {[\silvi@category]};
    \node[anchor=west,inner sep=0pt,color=silvi@fg,font=\silvi@fs{0.026}{0.032}]
      at \silvi@P{0.102}{0.110} {\silvi@kind};

    \silvi@titleblock

    % wide-tracked bilingual verse, stretched to the full measure
    \node[anchor=north,inner sep=0pt,color=silvi@fg]
      at \silvi@P{0.51}{0.483}
      {\makebox[0.82\paperwidth][s]{\silvi@gar\silvi@fs{0.020}{0.024}\silvi@verseaen}};
    \node[anchor=north,inner sep=0pt,color=silvi@fg]
      at \silvi@P{0.51}{0.528}
      {\makebox[0.82\paperwidth][s]{\fangsong\silvi@fs{0.023}{0.028}\silvi@verseazh}};

    % ---------- perforated paper band ----------
    \silvi@bandshape

    % stamp plate at far left (front illustration)
    \begin{scope}
      \clip \silvi@P{0}{0.615} rectangle \silvi@P{0.240}{0.716};
      \node[anchor=center,inner sep=0pt,opacity=.5] at \silvi@P{0.120}{0.661}
        {\includegraphics[width=0.27\paperwidth]{\silvi@frontfig}};
    \end{scope}
    % pinyin block (four stacked lines)
    \node[anchor=north west,align=left,color=silvi@ink,font=\silvi@fs{0.011}{0.024}]
      at \silvi@P{0.258}{0.644} {\silvi@pinyin};
    % big band title, flush right (actual ink top ~0.642, clear of the teeth)
    \node[anchor=north east,inner sep=0pt,color=silvi@ink,font=\silvi@fs{0.086}{0.100}]
      at \silvi@P{0.918}{0.642} {\silvi@stampzh};
    % rules inside the band (measured extents)
    \draw[silvi@stamp,line width=.5pt] \silvi@P{0.234}{0.714} -- \silvi@P{1.000}{0.714};
    \draw[silvi@stamp,line width=.5pt] \silvi@P{0.017}{0.747} -- \silvi@P{0.586}{0.747};
    % motto, flush right under the first rule
    \node[anchor=north east,inner sep=0pt,color=silvi@ink,font=\kaishu\silvi@fs{0.021}{0.026}]
      at \silvi@P{0.944}{0.723} {\silvi@motto};

    % left vertical rule (thin) and thick bar, measured
    \draw[silvi@stamp,line width=.4pt,opacity=.85] \silvi@P{0.0665}{0.643} -- \silvi@P{0.0665}{0.9635};
    \draw[silvi@stamp,line width=6.8pt] \silvi@P{0.0733}{0.672} -- \silvi@P{0.0733}{0.849};

    % faint physics plate as watermark (shifted up so its top beam is clipped out)
    \begin{scope}
      \clip \silvi@P{0}{0.750} rectangle \silvi@P{0.765}{0.955};
      \node[anchor=north west,inner sep=0pt,opacity=.32] at \silvi@P{0}{0.700}
        {\includegraphics[width=0.78\paperwidth]{\silvi@backfig}};
    \end{scope}
    % left italic paragraph
    \node[anchor=north west,align=left,color=silvi@ink,font=\itshape\silvi@gar\silvi@fs{0.019}{0.025}]
      at \silvi@P{0.128}{0.764} {\silvi@verseen};
    % right column stack (measured 0.791..0.836)
    \node[anchor=north east,inner sep=0pt,align=right,color=silvi@ink,font=\silvi@caps\silvi@fs{0.015}{0.021}]
      at \silvi@P{0.941}{0.790} {\silvi@seriesen};
    \node[anchor=north east,inner sep=0pt,color=silvi@ink,font=\itshape\silvi@gar\silvi@fs{0.019}{0.023}]
      at \silvi@P{0.943}{0.870} {\silvi@latin};

    % band footer
    \node[anchor=north west,align=left,color=silvi@ink,font=\silvi@caps\silvi@fs{0.017}{0.024}]
      at \silvi@P{0.128}{0.925} {\silvi@imprint};
    \node[anchor=north,inner sep=0pt,color=silvi@ink,font=\kaishu\silvi@fs{0.023}{0.028}]
      at \silvi@P{0.545}{0.941} {\silvi@tagline};
    \node[anchor=center,inner sep=0pt,font=\silvi@geom\bfseries\silvi@fs{0.023}{0.027},
          text=silvi@paper,fill=silvi@stamp,rounded corners=10pt,
          inner xsep=0.015\paperwidth,inner ysep=0.010\paperwidth]
      at \silvi@P{0.876}{0.9385} {\silvi@badge};
  \end{tikzpicture}
  \clearpage
}

% ---------- back cover ----------
\newcommand{\SilvicolaBackCover}{%
  \clearpage
  \thispagestyle{empty}
  \noindent
  \begin{tikzpicture}[remember picture,overlay,x=\paperwidth,y=\paperheight]
    \fill[silvi@bg] (current page.north west) rectangle (current page.south east);

    \foreach \silvi@yy in {0.086,0.588,0.715}{%
      \draw[silvi@rule,line width=.35pt] \silvi@P{0.02}{\silvi@yy} -- \silvi@P{0.98}{\silvi@yy};%
    }
    \silvi@spine

    \node[anchor=north west,color=silvi@fg,font=\kaishu\silvi@fs{0.021}{0.026}]
      at \silvi@P{0.102}{0.050} {\silvi@series};
    \node[anchor=north east,color=silvi@fg,font=\silvi@gar\silvi@fs{0.022}{0.026}]
      at \silvi@P{0.920}{0.050} {[\silvi@category]};

    % centred tagline
    \node[anchor=north,inner sep=0pt,color=silvi@fg,font=\kaishu\silvi@fs{0.026}{0.032}]
      at \silvi@P{0.5}{0.292} {\silvi@decob};

    % Maxwell's equations, centred: 2x2 grid, left-aligned starts, no punctuation
    \node[anchor=north,inner sep=0pt,color=silvi@fg,font=\silvi@caps\silvi@fs{0.018}{0.022}]
      at \silvi@P{0.5}{0.345} {MAXWELL'S EQUATIONS};
    \node[anchor=center,inner sep=0pt,color=silvi@fg,font=\silvi@fs{0.037}{0.062}]
      at \silvi@P{0.5}{0.462}
      {$\begin{array}{@{}l@{\qquad\qquad}l@{}}
        \nabla\cdot\mathbf{E} = \dfrac{\rho}{\varepsilon_0} &
        \nabla\cdot\mathbf{B} = 0 \\[0.60em]
        \nabla\times\mathbf{E} = -\dfrac{\partial\mathbf{B}}{\partial t} &
        \nabla\times\mathbf{B} = \mu_0\mathbf{J}+\mu_0\varepsilon_0\dfrac{\partial\mathbf{E}}{\partial t}
      \end{array}$};

    % closing quote, centred
    \node[anchor=north,inner sep=0pt,color=silvi@fg]
      at \silvi@P{0.51}{0.628}
      {\makebox[0.82\paperwidth][s]{\silvi@gar\silvi@fs{0.020}{0.024}\silvi@versecen}};
    \node[anchor=north,inner sep=0pt,color=silvi@fg]
      at \silvi@P{0.51}{0.673}
      {\makebox[0.82\paperwidth][s]{\fangsong\silvi@fs{0.023}{0.028}\silvi@verseczh}};
  \end{tikzpicture}
  \clearpage
}

\newcommand{\SilvicolaCovers}{\SilvicolaFrontCover\SilvicolaBackCover}


% ============================================================
%  interior design: headings, headers, part pages, preface, toc
% ============================================================
% ornament glyphs (standalone, without placement)
\def\silvi@ornsym@feather{\faFeather}
\def\silvi@ornsym@moon{\faMoon}
\def\silvi@ornsym@atom{\faAtom}
\def\silvi@ornsym@book{\faBook}
\def\silvi@ornsym@leaf{\faLeaf}
\def\silvi@ornsym@star{\faStar}
\def\silvi@ornsym@cloud{\faCloud}
\def\silvi@ornsym@heart{\faHeart}
\def\silvi@ornsym@mug{\faMugHot}
\newcommand{\silvi@ornsymbol}{\csname silvi@ornsym@\silvi@orn\endcsname}

% appendix flag
\newif\ifsilvi@appendix
\let\silvi@origappendix\appendix
\renewcommand{\appendix}{\silvi@origappendix\silvi@appendixtrue\silv@toc@appendixmark}

% running marks: Template style (chapter number + title at the right, no rule)
\newcommand{\silv@chapterlink}{}
\AtBeginDocument{%
  \renewcommand{\chaptermark}[1]{%
    \markboth{\CTEXthechapter\quad #1}{}%
    \ifdefined\@currentHref\global\edef\silv@chapterlink{\@currentHref}\fi}%
  \renewcommand{\sectionmark}[1]{\markright{\thesection\quad #1}}%
}

% page style: header right = chapter number + title (small), no rule; Garamond folio
\RequirePackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
% odd pages: chapter name on the right (linked, link colour); even pages: section name on the left
% running headers are set in Song (LXGW Neo ZhiSong), as in the earlier template
\newcommand{\silv@headfont}{\fontsize{11pt}{13.5pt}\selectfont}
\newcommand{\silv@head@odd}{{\silv@headfont\silvi@songti\color{silvi@link}%
  \ifcsname hyperlink\endcsname\hyperlink{\silv@chapterlink}{\leftmark}\else\leftmark\fi}}
\fancyhead[L]{\ifodd\value{page}\else\silv@headfont\silvi@songti\color{silvi@ink}\rightmark\fi}
\fancyhead[R]{\ifodd\value{page}\silv@head@odd\fi}
% push running headers outward from the text block towards the page edges
\fancyheadoffset[L,R]{8mm}
\fancyfoot[C]{\silvi@gar\fontsize{9.5pt}{11pt}\selectfont\color{silvi@ink}\thepage}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\headrule}{}
\fancypagestyle{plain}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\headrule}{}%
  \fancyfoot[C]{\silvi@gar\fontsize{9.5pt}{11pt}\selectfont\color{silvi@ink}\thepage}%
}

% front matter: no header/footer; main matter: fancy
\AddToHook{cmd/frontmatter/after}{\pagestyle{empty}}
\AddToHook{cmd/mainmatter/after}{\pagestyle{fancy}}
% one unnumbered blank page
\newcommand{\SilvicolaBlankPage}{\clearpage\thispagestyle{empty}\null\clearpage}

% headings: Template style (centred section with icon, bold number + heiti title)
\ctexset{
  contentsname = {目录},
  figurename = {图},
  tablename = {表},
  part/name = {第,部分},
  part/number = \chinese{part},
  chapter/name = {第,章},
  appendix/name = {附录},
  chapter/pagestyle = plain,
  chapter/number = \chinese{chapter},
  section/format = {\centering\silvi@heiti\fontsize{18pt}{25pt}\selectfont\color{black}},
  section/numberformat = {\silv@icon@section\bfseries\silvi@gar\fontsize{17.5pt}{21pt}\selectfont\color{silvi@link}},
  section/titleformat = {},
  section/aftername = {\quad},
  section/beforeskip = 22pt plus 2pt minus 2pt,
  section/afterskip = 12pt plus 1pt,
  subsection/format = {\raggedright\silvi@heiti\fontsize{15pt}{21pt}\selectfont\color{black}},
  subsection/numberformat = {\silv@icon@subsection\bfseries\silvi@gar\fontsize{14.5pt}{17.5pt}\selectfont\color{silvi@link}},
  subsection/titleformat = {},
  subsection/aftername = {\quad},
  subsubsection/format = {\raggedright\silvi@heiti\fontsize{13pt}{18pt}\selectfont\color{black}},
  subsubsection/numberformat = {\bfseries\silvi@gar\fontsize{12pt}{15pt}\selectfont\color{silvi@link}},
  subsubsection/titleformat = {},
  subsubsection/aftername = {\quad}
}

% designed part page: quest-complete layout on plain white page (theme accent ornaments)
\newif\ifsilvi@partopen
\newcommand{\silvi@flushpart}{%
  \ifsilvi@partopen
    \par\vfill
    {\centering\color{silvi@accent}\silvi@ornsymbol\par}%
    \clearpage
    \global\silvi@partopenfalse
  \fi}
\RenewDocumentCommand{\part}{s o m}{%
  \silvi@flushpart
  \clearpage
  \IfBooleanTF{#1}{%
    \def\silvi@partzh{}%
  }{%
    \CTEX@ifnametrue
    \refstepcounter{part}%
    \CTEX@addtocline{part}{\IfNoValueTF{#2}{#3}{#2}}%
    \def\silvi@partzh{Part~\thepart}%
  }%
  \thispagestyle{empty}%
  \begingroup
  \color{silvi@ink}%
  \centering
  \vspace*{0.110\paperheight}%
  % emblem: double ring with theme ornament
  \begin{tikzpicture}
    \draw[silvi@accent,line width=.7pt] (0,0) circle (0.034\paperwidth);
    \draw[silvi@accent,opacity=.45,line width=.35pt] (0,0) circle (0.0285\paperwidth);
    \foreach \ang in {0,90,180,270}{%
      \fill[silvi@accent] (\ang:0.034\paperwidth) circle (0.0016\paperwidth);
    }%
    \node[text=silvi@accent,font=\silvi@fs{0.027}{0.032}] at (0,0) {\silvi@ornsymbol};
  \end{tikzpicture}\par
  \vspace{0.022\paperheight}%
  \ifx\silvi@partzh\empty\else
    \begin{tikzpicture}
      \node[text=silvi@accent,font=\silvi@gar\silvi@fs{0.036}{0.042},inner sep=0.8em] (plabel) {\silvi@partzh};
      \draw[silvi@accent,opacity=.75,line width=.4pt]
        ([xshift=-0.170\paperwidth]plabel.west) -- ([xshift=-0.010\paperwidth]plabel.west);
      \draw[silvi@accent,opacity=.75,line width=.4pt]
        ([xshift=0.010\paperwidth]plabel.east) -- ([xshift=0.170\paperwidth]plabel.east);
      \fill[silvi@accent] ([xshift=-0.178\paperwidth]plabel.west)
        -- ++(0.004\paperwidth,0.0025\paperwidth)
        -- ++(-0.004\paperwidth,0.0025\paperwidth)
        -- ++(-0.004\paperwidth,-0.0025\paperwidth) -- cycle;
      \fill[silvi@accent] ([xshift=0.178\paperwidth]plabel.east)
        -- ++(-0.004\paperwidth,0.0025\paperwidth)
        -- ++(0.004\paperwidth,0.0025\paperwidth)
        -- ++(0.004\paperwidth,-0.0025\paperwidth) -- cycle;
    \end{tikzpicture}\par
    \vspace{0.018\paperheight}%
  \fi
  {\color{silvi@ink}\kaishu\bfseries\silvi@fs{0.080}{0.098}#3\par}%
  \vspace{0.022\paperheight}%
  % accent divider with centre diamond
  \begin{tikzpicture}
    \draw[silvi@accent,line width=.5pt] (-0.150\paperwidth,0) -- (-0.012\paperwidth,0);
    \draw[silvi@accent,line width=.5pt] (0.012\paperwidth,0) -- (0.150\paperwidth,0);
    \fill[silvi@accent] (0,0.0045\paperwidth) -- (0.005\paperwidth,0) -- (0,-0.0045\paperwidth) -- (-0.005\paperwidth,0) -- cycle;
    \fill[silvi@accent,opacity=.8] (-0.150\paperwidth,0) circle (0.0016\paperwidth);
    \fill[silvi@accent,opacity=.8] (0.150\paperwidth,0) circle (0.0016\paperwidth);
  \end{tikzpicture}\par
  \vspace{0.026\paperheight}%
  \endgroup
  \global\silvi@partopentrue
}
\newenvironment{partintro}{%
  \begin{center}\begin{minipage}{0.66\paperwidth}\centering\setlength{\parindent}{0pt}%
    \color{silvi@ink}\silvi@fs{0.021}{0.033}%
}{%
  \end{minipage}\end{center}%
  \silvi@flushpart
}
\AddToHook{cmd/chapter/before}{\silvi@flushpart}
\AddToHook{cmd/appendix/before}{\silvi@flushpart}
\AddToHook{cmd/backmatter/before}{\silvi@flushpart}

% preface page: centred heading and centred text block
\newcommand{\silvi@prefacehead}{%
  \thispagestyle{empty}%
  \begin{center}
    {\silvi@caps\fontsize{9pt}{12pt}\selectfont\color{silvi@accent}PREFACE}\par
    \vspace{10pt}%
    {\kaishu\fontsize{30pt}{36pt}\selectfont\color{silvi@ink}前言}\par
    \vspace{10pt}%
    {\color{silvi@accent}\rule{3.4cm}{1.1pt}}\par
    \vspace{10pt}%
    {\fontsize{18pt}{18pt}\selectfont\color{silvi@accent}\silvi@ornsymbol}\par
  \end{center}
  \vspace{22pt}%
}
\newcommand{\SilvicolaPreface}{%
  \clearpage
  \phantomsection
  \markboth{前言}{PREFACE}%
  \silvi@prefacehead
}
% preface environment (borrowed from the earlier template)
\newenvironment{preface}{%
  \SilvicolaPreface
  \begin{center}\begin{minipage}{0.82\textwidth}\setlength{\parindent}{0pt}\color{silvi@ink}%
}{%
  \end{minipage}\end{center}%
  \clearpage
}
% contents depth: chapter + section only (no subsections)
\setcounter{tocdepth}{1}

% ---------- banner (chapter / appendix / contents opening) ----------
\RequirePackage[explicit]{titlesec}
\usetikzlibrary{patterns}
% #1 = tab label, #2 = title; optional first arg = tab font
\newif\ifsilvi@bannercen
\newcommand{\silvi@banner}[3][\kaishu\bfseries]{%
  \begin{tikzpicture}[remember picture,overlay]
    \coordinate (NW) at (current page.north west);
    % two layered waves
    \fill[silvi@accent!16]
      (NW) -- ++(0,-0.150\paperheight) [bend left=-9]
      to ([shift={(\paperwidth,-0.080\paperheight-0.141\paperwidth)}]NW) |- (NW) -- cycle;
    \fill[silvi@accent!30]
      (NW) -- ++(0,-0.100\paperheight) [bend left=-10]
      to ([shift={(\paperwidth,-0.080\paperheight-0.1667\paperwidth)}]NW) |- (NW) -- cycle;
    % rounded tab
    \fill[silvi@accent,opacity=.88]
      ([xshift=0.100\paperwidth]NW) {[rounded corners=8pt] -- ++(0,-0.155\paperheight)}
      coordinate (tbl) {[rounded corners=8pt] -- ++(0.145\paperwidth,0)} coordinate (tbr)
      -- ++(0,0.155\paperheight) -- cycle;
    % six-pointed stars: complete stars only, centred on the tab, fading downwards
    % tab spans 0.100..0.245 of the page width, axis at 0.1725; 7 columns, step 0.0195
    \begin{scope}[shift={([xshift=0.1725\paperwidth]NW)}]
      \foreach \srow in {0,...,7}{%
        \pgfmathsetmacro{\sy}{-0.010-0.0195*\srow}%
        \pgfmathsetmacro{\sopa}{0.68-0.075*\srow}%
        \foreach \scol in {-3,...,3}{%
          \pgfmathsetmacro{\sx}{0.0195*\scol}%
          \begin{scope}[shift={(\sx\paperwidth,\sy\paperwidth)}]
            \fill[silvi@paper,opacity=\sopa]
              (90:0.0042\paperwidth) -- (210:0.0042\paperwidth) -- (330:0.0042\paperwidth) -- cycle;
            \fill[silvi@paper,opacity=\sopa]
              (30:0.0042\paperwidth) -- (150:0.0042\paperwidth) -- (270:0.0042\paperwidth) -- cycle;
          \end{scope}
        }%
      }%
    \end{scope}
    % tab label
    \node[anchor=center,text=silvi@paper,font=#1\silvi@fs{0.036}{0.044}]
      at ([xshift=0.1725\paperwidth,yshift=-0.131\paperheight]NW) {#2};
    % title: chapters keep equal gaps (page-left to tab-left == tab-right to title first char);
    % the contents page title (bannercen) is centred on the page
    \ifsilvi@bannercen
      \node[anchor=center,text=silvi@ink,align=center,text width=0.50\paperwidth,
            font=\kaishu\bfseries\silvi@fs{0.050}{0.064}]
        at ([xshift=0.500\paperwidth,yshift=-0.131\paperheight]NW) {#3};
    \else
      % (0.100W margin + 0.145W tab + 0.100W gap = 0.345W, minus the CJK left side bearing ~0.007W)
      \node[anchor=west,text=silvi@ink,align=left,text width=0.60\paperwidth,
            font=\kaishu\bfseries\silvi@fs{0.050}{0.064}]
        at ([xshift=0.338\paperwidth,yshift=-0.131\paperheight]NW) {#3};
    \fi
  \end{tikzpicture}%
}
\newcommand{\silvi@chapterbanner}[1]{%
  \thispagestyle{plain}%
  \silvi@bannercenfalse
  \ifsilvi@appendix
    \silvi@banner{附录~\thechapter}{#1}%
  \else
    \silvi@banner{第\chinese{chapter}章}{#1}%
  \fi}
\titleformat{\chapter}{\normalfont}{}{0pt}{\silvi@chapterbanner{#1}}
\titleformat{name=\chapter,numberless}{\normalfont}{}{0pt}{%
  \silvi@banner{}{#1}}
\titlespacing{\chapter}{0pt}{0pt}{0.110\paperheight}

% contents heading uses the same banner
\renewcommand{\tableofcontents}{%
  \clearpage
  \thispagestyle{empty}%
  \markboth{目录}{CONTENTS}%
  \silvi@bannercentrue
  \noindent\silvi@banner[\silvi@gar\bfseries]{Catalog}{目录}\par
  \silvi@bannercenfalse
  \vspace*{0.108\paperheight}%
  \@starttoc{toc}%
}

% ============================================================
%  hyperref, bookmark and navigation
% ============================================================
\definecolor{silvi@link}{HTML}{\silvi@linkcolor}
\ifsilvi@hyperlinks
  \RequirePackage{hyperref}
  \hypersetup{%
    colorlinks=true,
    linkcolor=silvi@link,
    citecolor=silvi@link,
    urlcolor=silvi@link,
    bookmarksnumbered=true,
    bookmarksopen=true,
    bookmarksopenlevel=1,
    pdfborder={0 0 0},
    unicode=true,
  }
  \RequirePackage{bookmark}
\else
  \providecommand{\phantomsection}{}
  \providecommand{\hypersetup}[1]{}
  \providecommand{\bookmarksetup}[1]{}
  \providecommand{\texorpdfstring}[2]{#1}
  \providecommand{\pdfstringdefDisableCommands}[1]{}
  \providecommand{\href}[2]{#2}
  \providecommand{\url}[1]{\texttt{#1}}
\fi

% ============================================================
%  borrowed feature blocks from the earlier silvicola_book template
%  (ancientbox, theorem environments, hint environments, maccode,
%   captions/tables, lists, highlightx, cleveref)
% ============================================================
%======================================================================
% 区块十：摘要（古风摘要框 ancientbox）
%----------------------------------------------------------------------
% 参考用户提供的实现（四角装饰花边的古风文本框），命名空间改为 silv@ab@*。
% 用法：
%   \begin{ancientbox}[size deco=2cm, color deco=red] …          % 古风框（无标题）
% 古风框本身不带标题牌，只保留四角装饰的细线框。不跨页（finish unbroken）。
% KV：size deco（装饰尺寸，默认 1.5cm）/ color deco（装饰颜色，默认 black）
%     alt deco（内部浅色辅助框）
%----------------------------------------------------------------------
\RequirePackage{simplekv}
\RequirePackage{tcolorbox}
\tcbuselibrary{skins,breakable}

\newlength\silv@ab@linewidth
\newlength\silv@ab@size

% \silv@ab@corner —— 绘制古风文本框的单个角落装饰
% #1 = 角落位置（如 frame.south west）, #2 = 变换选项（如 scale=-1）
\newcommand\silv@ab@corner[2]{%
	\begin{scope}[line width=\silv@ab@linewidth,shift={(#1)},#2,silv@ab@color,transform shape]
		\draw (0,\silv@ab@size) -- (0,0.1\silv@ab@size) -- (0.2\silv@ab@size,0.1\silv@ab@size) rectangle++ (-0.1\silv@ab@size,0.1\silv@ab@size) |- (\silv@ab@size,0) ;
		\draw (0.04\silv@ab@size,0.04\silv@ab@size) rectangle (0.26\silv@ab@size,0.26\silv@ab@size) ;
		\draw (0.04\silv@ab@size,0.35\silv@ab@size) -- (0.04\silv@ab@size,0.85\silv@ab@size) ;
		\draw (0.35\silv@ab@size,0.04\silv@ab@size) -- (0.85\silv@ab@size,0.04\silv@ab@size) ;
	\end{scope}
}

% 四角装饰样式：每角以三角 clip 限定绘制区域，
% 四角分别以 yscale/scale/xscale 镜像复用同一角饰宏
\tcbset{silv ancientbox/.style={%
		enhanced,%
		colback=white,%
		colframe=silv@ab@color,%
		boxrule=0.5pt,%
		boxsep=0.26\silv@ab@size,%
		top=0.15mm,left=0.15mm,right=0.15mm,bottom=0.15mm,%
		finish unbroken={%
			\ifboolKV[ancientbox]{alt deco}%
			{%
				\draw[line width=\silv@ab@linewidth,silv@ab@color!25,opacity=0.5] ([shift={(0.26\silv@ab@size,0.26\silv@ab@size)}]frame.south west) rectangle ([shift={(-0.26\silv@ab@size,-0.26\silv@ab@size)}]frame.north east) ;
			}%
			{}%
			\begin{scope}
				\clip ([xshift=-0.5\silv@ab@linewidth,yshift=-0.5\silv@ab@linewidth]frame.south west) -- ([xshift=-0.5\silv@ab@linewidth]frame.west) -- ([yshift=-0.5\silv@ab@linewidth]frame.south) -- cycle ;
				\silv@ab@corner{frame.south west}{}
			\end{scope}
			\begin{scope}
				\clip ([xshift=-0.5\silv@ab@linewidth,yshift=0.5\silv@ab@linewidth]frame.north west) -- ([xshift=-0.5\silv@ab@linewidth]frame.west) -- ([yshift=0.5\silv@ab@linewidth]frame.north) -- cycle ;
				\silv@ab@corner{frame.north west}{yscale=-1}
			\end{scope}
			\begin{scope}
				\clip ([xshift=0.5\silv@ab@linewidth,yshift=0.5\silv@ab@linewidth]frame.north east) -- ([xshift=0.5\silv@ab@linewidth]frame.east) -- ([yshift=0.5\silv@ab@linewidth]frame.north) -- cycle ;
				\silv@ab@corner{frame.north east}{scale=-1}
			\end{scope}
			\begin{scope}
				\clip ([xshift=0.5\silv@ab@linewidth,yshift=-0.5\silv@ab@linewidth]frame.south east) -- ([xshift=0.5\silv@ab@linewidth]frame.east) -- ([yshift=-0.5\silv@ab@linewidth]frame.south) -- cycle ;
				\silv@ab@corner{frame.south east}{xscale=-1}
			\end{scope}
		}
	},
}

% KV 选项（simplekv）
\defKV[ancientbox]{%
	size deco=\setlength\silv@ab@size{#1},%
	color deco=\colorlet{silv@ab@color}{#1}
}
\setKVdefault[ancientbox]{%
	size deco=1.5cm,%
	color deco={black},%
	alt deco=false
}

% ancientbox 环境：可选 KV 参数，本身不带标题（纯古风装饰框）
\NewDocumentEnvironment{ancientbox}{ O{} }%
{%
	\restoreKV[ancientbox]%
	\setKV[ancientbox]{#1}%
	\setlength\silv@ab@linewidth{0.015\silv@ab@size}%
	\tcolorbox[silv ancientbox]%
}{%
	\endtcolorbox%
}%

%======================================================================
% 区块十一：定理类环境（定义 / 定理 / 引理 / 推论 / 命题 / 性质 / 例题 / 实验 / 习题）
%----------------------------------------------------------------------
% 依赖：tcolorbox（skins + breakable，区块十已加载）+ fontawesome6（圈徽图标）
%       + TikZ shadows 库（标题牌 node 的 drop shadow）
\usetikzlibrary{shadows}   % 标题牌 node 的 drop shadow（试验：目前仅 theorem 用）
% 样式（参考图）：圆角彩色圆角框；左上角横跨上框线的两组元素——
%   白底彩环圆徽（内嵌类别图标）+ 彩底白字圆角标题牌（类名 + 章内编号，
%   可选备注以全角括号缀后）；每类一色：
%   定义=绿 / 定理=红 / 命题=蓝 / 性质=橙 / 例题=紫 / 实验=粉
%   引理·推论=红（与定理同族）/ 习题=灰 / 例题与习题为点—横虚线框
% 虚线样式：borderline 的 dash pattern 为「横 6pt + 空 2pt + 点 1.5pt + 空 2pt」循环；
%   例题与习题两处需同步修改
% 阴影（试验中，目前仅 theorem 启用）：框用 tcolorbox 底层 shadow 键（偏移 + 外扩，
%   保证左下也有阴影，不只用默认的右下 drop shadow），标题牌用 TikZ shadows 库的
%   node drop shadow；待确认观感后再决定是否推广到其余环境
% 编号与引用：各计数器独立、按章清零（定义 1.1 / 定理 1.1 …）；
%   \refstepcounter 驱动，环境内 \label 后可 \ref / \pageref 双向引用
% 环境：\begin{definition}[备注] … \end{definition} 等九种
% 习题（exercise）：灰系 + 虚线框 —— frame hidden 关闭实线框，改由
%   borderline 沿圆角路径绘虚线（随 arc 走、跨页由 borderline 各段接续）
%----------------------------------------------------------------------
\definecolor{thm@defn}{HTML}{3FA46E}   % 定义·绿
\definecolor{thm@thmt}{HTML}{C8534F}   % 定理·红
\definecolor{thm@prop}{HTML}{3F7FBE}   % 命题·蓝
\definecolor{thm@prpt}{HTML}{E07B1E}   % 性质·橙
\definecolor{thm@exmp}{HTML}{8A63B8}   % 例题·紫
\definecolor{thm@expt}{HTML}{D96C93}   % 实验·粉
\definecolor{thm@exer}{HTML}{6F7885}   % 习题·灰

% #1=环境名 #2=计数器名 #3=类名(中文) #4=颜色名 #5=图标宏
% #6=标题牌填充色（空则回退 #4!55；习题传更深的同族灰保证白字可读）
% #7=附加 tcolorbox 样式键（虚线框 / 框阴影等；多数传空）
% #8=标题牌 node 的附加 TikZ 选项（标题牌阴影等；多数传空）
% #9=底层自绘阴影代码（写入 \kvtcb@shadow，preframe 层=框体之下；不经过
%    tcolorbox 的 shadow/underlay：前者圆角被迫与框一致产生左下缺口，后者在
%    postframe 层会盖住框内白底。空则无阴影）
\newcommand{\silv@thmenv}[9]{%
	\newcounter{#2}[chapter]%
	\@namedef{the#2}{\thechapter.\arabic{#2}}%
	\NewDocumentEnvironment{#1}{ O{} }{%
	\refstepcounter{#2}%
	% 标题牌填充色：#6 为空时回退为类别色 55%（与既有六色观感一致）
	\ifstrempty{#6}{\def\silv@thm@plate{#4!55}}{\def\silv@thm@plate{#6}}%
	% 底层阴影：#9 空=清除，非空=替换 \kvtcb@shadow（preframe 层绘制）
	\ifstrempty{#9}{\def\kvtcb@shadow{}}{\def\kvtcb@shadow{#9}}%
	\begin{tcolorbox}[%
		enhanced, breakable,
		colback=white, colframe=#4,
		boxrule=1.5pt, arc=4pt,   % 与参考样张一致的小圆角；大圆角会让阴影左端悬空在弧线中途
		top=7.5mm, bottom=4mm, left=5mm, right=5mm,
		before skip=18pt, after skip=18pt,
		overlay={%
		% 白色遮罩（大圆 + 缺口圆）：盖住框线、为标题牌与彩环腾出白色底（原始整圆设计，白环完整）
		%   与上方阴影的冲突改由环境间垂直间距兜底（before/after skip，见下行）：
		%   相邻定理框间隙 > 白圆向上溢出量(≈4.4mm)，从而避免下一框白圆盖住上一框底部阴影
		\draw[white, line width=2pt, fill=white]
			([xshift=3.1mm, yshift=-0.6mm] frame.north west) circle (5mm);
		% 药丸标题牌：类名白字、编号与备注黑字、字号 \Large
		\node[anchor=west, fill=\silv@thm@plate, draw=white, line width=2.2pt,#8,
			rounded corners=3.5mm, inner xsep=5.5mm, inner ysep=5.5pt,
			text=black, font=\bfseries\normalsize]
			at ([xshift=0.8mm, yshift=-0.6mm] frame.north west)
			{\hspace{3.9mm}\textcolor{white}{#3}\hspace{0.4em}
			{\normalsize\textcolor{black}{\csname the#2\endcsname
			\ifstrempty{##1}{}{：##1}}}};
		\draw[white, line width=1.5pt, fill=white]
			([xshift=3.1mm, yshift=-0.6mm] frame.north west) circle (4.5mm);
		% 彩环与图标
		\draw[#4, line width=1.5pt, fill=white]
			([xshift=3.1mm, yshift=-0.6mm] frame.north west) circle (3.2mm);
		\node[text=#4] at ([xshift=3.1mm, yshift=-0.6mm] frame.north west)
			{\ifsilvi@icons\small#5\fi};
		},
		#7,%
	]%
	}{%
	\end{tcolorbox}%
	}%
}

\silv@thmenv{definition}{thmdfn}{定义}{thm@defn}{\faApple}{}{}{}
	{\path[fill=black, opacity=0.32, rounded corners=6pt]
		([xshift=0.7mm, yshift=-0.7mm]frame.south west)
		rectangle ([xshift=0.7mm, yshift=-0.7mm]frame.north east);}
% 定理：底层自绘阴影（硬边右下平移 0.7mm、黑色 32% 不透明=实测黑度 30%；
%   阴影圆角 6pt≈框圆角4pt+平移量0.7mm，使阴影左端与框底直段起点对齐、无悬空）
\silv@thmenv{theorem}{thmthm}{定理}{thm@thmt}{\faRocket}{}{}{}
	{\path[fill=black, opacity=0.32, rounded corners=6pt]
		([xshift=0.7mm, yshift=-0.7mm]frame.south west)
		rectangle ([xshift=0.7mm, yshift=-0.7mm]frame.north east);}
\silv@thmenv{property}{thmprp}{性质}{thm@prpt}{\faTwitter}{}{}{}
	{\path[fill=black, opacity=0.32, rounded corners=6pt]
		([xshift=0.7mm, yshift=-0.7mm]frame.south west)
		rectangle ([xshift=0.7mm, yshift=-0.7mm]frame.north east);}
\silv@thmenv{lemma}{thmlmm}{引理}{thm@thmt}{\faGraduationCap}{}{}{}
	{\path[fill=black, opacity=0.32, rounded corners=6pt]
		([xshift=0.7mm, yshift=-0.7mm]frame.south west)
		rectangle ([xshift=0.7mm, yshift=-0.7mm]frame.north east);}
\silv@thmenv{corollary}{thmcrn}{推论}{thm@thmt}{\faWandMagic}{}{}{}
	{\path[fill=black, opacity=0.32, rounded corners=6pt]
		([xshift=0.7mm, yshift=-0.7mm]frame.south west)
		rectangle ([xshift=0.7mm, yshift=-0.7mm]frame.north east);}
\silv@thmenv{proposition}{thmprn}{命题}{thm@prop}{\faCompassDrafting}{}{}{}
	{\path[fill=black, opacity=0.32, rounded corners=6pt]
		([xshift=0.7mm, yshift=-0.7mm]frame.south west)
		rectangle ([xshift=0.7mm, yshift=-0.7mm]frame.north east);}
% 例题：点—横虚线框（与习题同款 dash pattern，两处需同步修改）
\silv@thmenv{example}{thmexm}{例题}{thm@exmp}{\faPencil}{}
	{frame hidden,
	borderline={1.5pt}{0pt}{thm@exmp, dashed, dash pattern=on 6pt off 2pt on 1.5pt off 2pt}}
	{}
	{}
\silv@thmenv{experiment}{thmexp}{实验}{thm@expt}{\faFlask}{}{}{}
	{\path[fill=black, opacity=0.32, rounded corners=6pt]
		([xshift=0.7mm, yshift=-0.7mm]frame.south west)
		rectangle ([xshift=0.7mm, yshift=-0.7mm]frame.north east);}
% 习题：灰系 + 点—横虚线框（与例题同款 dash pattern，两处需同步修改）
\silv@thmenv{exercise}{thmexr}{习题}{thm@exer}{\faCrop}
	{thm@exer!85}
	{frame hidden,
	borderline={1.5pt}{0pt}{thm@exer, dashed, dash pattern=on 6pt off 2pt on 1.5pt off 2pt}}
	{}
	{}

%======================================================================
% ---------- hint environments: proof / solution / note ----------
%----------------------------------------------------------------------
% 设计：不加外框、不加底纹，只用「图标 + 标签 + 正文」。
%   proof     证明：对号圆圈（FontAwesome6 regular 线框变体，外圈空心、对号实心）
%   solution  解答：对号圆圈（FontAwesome6 regular 线框变体）
%   note      注  ：指纹图标（phosphoricons \ppFingerprint，duotone 权重，染红）
% 证明/解答仍用 FontAwesome6 的 regular 样式（\faIcon[regular]{circle-check}），外圈空心描边、
% 内部对号实心；整体染主题色呈「空心圆 + 彩色对号」。
% 注改用 phosphoricons 的 \ppFingerprint（duotone 权重，全局权重即 duotone，无需局部切换），染红。
% 历史沿革：注图标曾历 TikZ 自绘 → 喇叭 → FA6 线框旗帜，2026-09-12 定稿为 phosphor 指纹。
% 图标与标签取同一主题色，正文保持普通黑色。证明与解答用绿，注用红。
% 注的主题色按用途命名（silv@envnote）而非按色相，因此色值调整时不必改名。
% 图标受 icons 总开关控制：关闭时只留标签文字。
%======================================================================
\definecolor{silv@envgreen}{HTML}{5DB976}   % 绿：证明 / 解答
\definecolor{silv@envnote}{HTML}{EA4334}    % 红：注

% 标签行：#1 图标命令  #2 标签文字  #3 主题色
% 行内版：标签之后直接续写正文（用于「注」）
\newcommand*{\silv@hint@head}[3]{%
  \noindent{\color{#3}\ifsilvi@icons#1\fi}%
  \hspace{0.45em}{\color{#3}\bfseries #2}\hspace{0.6em}\ignorespaces
}
% 换行版：标签独占一行，正文另起一段（用于「证明」「解答」）
\newcommand*{\silv@hint@headbreak}[3]{%
  \noindent{\color{#3}\ifsilvi@icons#1\fi}%
  \hspace{0.45em}{\color{#3}\bfseries #2}\par
  \vspace{0.35\baselineskip}%
}

% 三个环境各配一个按章计数器。用途有二：给 \label 一个确定的锚点，并让 cleveref
% 判定类别。编号不在标签上显示，\cref 也刻意不带编号（见区块十三的 \silv@crefhint）。
\newcounter{silvproof}[chapter]
\newcounter{silvsolution}[chapter]
\newcounter{silvnote}[chapter]

% 统一登记：#1 环境名  #2 图标  #3 标签  #4 主题色  #5 标签行宏  #6 计数器
% 说明：proof 由 amsthm 提供而 amsmath 不提供，note 由 beamer 提供；本模板二者都不载入。
% 为免与可能载入的同名环境冲突，按 \@ifundefined 判断后新建或重定义。
\newcommand*{\silv@declarehint}[6]{%
  \@ifundefined{#1}%
    {\newenvironment{#1}%
       {\par\addvspace{0.4\baselineskip}\refstepcounter{#6}#5{#2}{#3}{#4}}%
       {\par\addvspace{0.4\baselineskip}}}%
    {\renewenvironment{#1}%
       {\par\addvspace{0.4\baselineskip}\refstepcounter{#6}#5{#2}{#3}{#4}}%
       {\par\addvspace{0.4\baselineskip}}}%
}
\silv@declarehint{proof}{\faIcon[regular]{circle-check}}{证明}{silv@envgreen}{\silv@hint@headbreak}{silvproof}
\silv@declarehint{solution}{\faIcon[regular]{circle-check}}{解答}{silv@envgreen}{\silv@hint@headbreak}{silvsolution}
\silv@declarehint{note}{\ppFingerprint}{注}{silv@envnote}{\silv@hint@head}{silvnote}

%======================================================================
% 区块十二：Mac 风格代码框（minted 高亮 + tcolorbox minted 库 + phosphoricons/Bootstrap 图标）
%----------------------------------------------------------------------
% 参考截图：奶油底圆角卡片 + 左上红黄绿三圆点 + 灰色行号 + 语法高亮 + 柔和投影。
% 高亮引擎：minted（底层 pygments，支持数百种语言，远超 listings 内置表），
% 故 code lang 可直接识别并高亮任意 pygments 已知语言。
% 右上角按语言显示图标：phosphoricons(duotone) 为主，Java 用 Bootstrap Icons(\bicon)；
% 映射见 \silv@codelangset。环境：\begin{maccode}[code lang=…, code title=…, …]。
% 默认语言 C（对应图标 \ppFileC）。
\RequirePackage{listings}        % 仍保留：教程 tutsrc 源码展示样式与 lstlisting
\tcbuselibrary{listings}
\RequirePackage{minted}          % 高亮引擎（混编方案）
\tcbuselibrary{minted}
\RequirePackage{phosphoricons}   % 代码框右上角语言图标（duotone 风格）
\RequirePackage{bootstrapicons}  % Java 用 Bootstrap Icons（phosphoricons 无 Java 文件图标）
\RequirePackage{devicon}        % LaTeX 代码框图标（devicon latex-plain）
\newcommand*{\silv@javabicon}{\includegraphics[page=1030, height=\silv@codeiconht]{bootstrapicons-complete.pdf}}
\ppSet{weight=duotone}           % phosphoricons 启用 duotone 风格
\usetikzlibrary{shadows.blur}   % drop fuzzy shadow 的模糊投影

% 配色（对照截图取色，solarized-light 一族）
\definecolor{silv@codebg}{HTML}{FDF6E3}   % 卡片奶油底
\definecolor{silv@codetext}{HTML}{586E75} % 普通文字（暖灰黑）
% Java 图标专用高度（固定长度，不用 1em）：overlay 在分页 shipout 时才排版，
% 彼时当前字体的 em 为 0，\bicon[height=1em] 会算出 0 高度而不可见；故用定长。
% 13pt 与 font=\Large 的字体图标视觉尺寸相当。
\newlength{\silv@codeiconht}\setlength{\silv@codeiconht}{13pt}
\definecolor{silv@codekw@t}{HTML}{6C71C4} % 关键字：蓝紫（统一单色，不区分控制流）
\definecolor{silv@codestr}{HTML}{DC322F}  % 字符串：红
\definecolor{silv@codepre}{HTML}{2AA198}  % 预处理指令（#include）：青绿
\definecolor{silv@codecmt}{HTML}{93A1A1}  % 注释：灰绿斜体
\definecolor{silv@codeln}{HTML}{B0B7A8}   % 行号：浅灰
\definecolor{silv@codenum}{HTML}{2AA198}  % 代码内数字：青绿
% 代码引用文字色：代码框背景（FDF6E3）同族深棕调（#B8A878），白底可读且同源
\definecolor{silv@codecref}{HTML}{B8A878}
% 红绿灯三圆点（macOS 窗口控制钮标准色）
\definecolor{silv@lamp@r}{HTML}{FF5F56}
\definecolor{silv@lamp@y}{HTML}{FFBD2E}
\definecolor{silv@lamp@g}{HTML}{27C93F}

% 高亮引擎：minted（底层 pygments）。基础选项直接写在 maccode 与 code options 中，
% 语言与右上角图标由 \silv@codelangset 按 code lang 查表注入（见后）。
% 关键：minted 选项含逗号（breaklines,breakanywhere,…），必须整组**加花括号**保护，
% 否则 tcolorbox 会在顶层逗号处切分，把 breakanywhere 等当成 tcb 键值（报 /tcb/breakanywhere）；
% 加花括号后 .store in 会剥掉外层括号，把原始逗号串原样传给 \inputminted → minted。
% 行号颜色：minted 无 numbercolor 键，统一由 \theFancyVerbLine 控制。
% 注意：minted 选项**禁止**使用 fontsize=\small 之类字号开关（会触发 \@setfontsize 无限递归），
% 字号由代码框的 font 键或 tcolorbox 默认控制。
\renewcommand{\theFancyVerbLine}{%
  \normalfont\small\color{silv@codeln}\arabic{FancyVerbLine}}

% 代码框编号：按章清零，格式「章.序号」；\ref{…} 得编号且可跳转（phantom 里
% 先 \phantomsection 再 \label）。
\newcounter{silvcode}[chapter]
\renewcommand*{\thesilvcode}{\thechapter.\arabic{silvcode}}

% 用户键（tcolorbox 键族）：
%   code title   = 圆点行居中的代码段名称
%   code label   = 供 \ref 引用的标记（同时建立跳转锚点）
%   code lang    = 语言名（映射见下方 \silv@codelangset）。底层走 minted，故任意
%                  pygments 已知语言都能高亮；已配置专属图标的语言同步显示对应图标，
%                  未配置的语言回退到通用 \ppFileCode。
%   code options = 任意追加的 minted 选项（追加到基础选项之后）。
% 语言选择：code lang 用 .code 查表，同时设定 minted language 与右上角图标宏。
% 表中未列出的语言名会原样透传给 minted（按 pygments 同名词法器高亮），图标回退
% \ppFileCode，实现「更多语言」的开放支持。
\newcommand*{\silv@codelangicon}{\ppFileC}   % 默认图标（对应默认语言 C）

% 语言名（用户书写）→ minted 词法器 + 右上角图标（phosphoricons duotone；Java 用 Bootstrap）
%   C          → c          / \ppFileC
%   C++        → c++        / \ppFileCpp
%   python     → python     / \ppFilePy
%   java       → java       / \silv@javabicon
%   html       → html       / \ppFileHtml
%   css        → css        / \ppFileCss
%   javascript → javascript / \ppFileJs
%   typescript → typescript / \ppFileTs
%   rust       → rust       / \ppFileRs
%   sql        → sql        / \ppFileSql
%   latex      → latex      / \devicon{latex-plain}
%   其他       → 原样透传   / \ppFileCode
\newcommand*{\silv@codelangset}[1]{%
  \lowercase{\def\silv@codelangtmp{#1}}%
  \ifdefstring{\silv@codelangtmp}{c}%
    {\tcbset{minted language=c}\def\silv@codelangicon{\ppFileC}}{%
  \ifdefstring{\silv@codelangtmp}{c++}%
    {\tcbset{minted language=c++}\def\silv@codelangicon{\ppFileCpp}}{%
  \ifdefstring{\silv@codelangtmp}{python}%
    {\tcbset{minted language=python}\def\silv@codelangicon{\ppFilePy}}{%
  \ifdefstring{\silv@codelangtmp}{java}%
    {\tcbset{minted language=java}\def\silv@codelangicon{\silv@javabicon}}{%
  \ifdefstring{\silv@codelangtmp}{html}%
    {\tcbset{minted language=html}\def\silv@codelangicon{\ppFileHtml}}{%
  \ifdefstring{\silv@codelangtmp}{css}%
    {\tcbset{minted language=css}\def\silv@codelangicon{\ppFileCss}}{%
  \ifdefstring{\silv@codelangtmp}{javascript}%
    {\tcbset{minted language=javascript}\def\silv@codelangicon{\ppFileJs}}{%
  \ifdefstring{\silv@codelangtmp}{typescript}%
    {\tcbset{minted language=typescript}\def\silv@codelangicon{\ppFileTs}}{%
  \ifdefstring{\silv@codelangtmp}{rust}%
    {\tcbset{minted language=rust}\def\silv@codelangicon{\ppFileRs}}{%
  \ifdefstring{\silv@codelangtmp}{sql}%
    {\tcbset{minted language=sql}\def\silv@codelangicon{\ppFileSql}}{%
  \ifdefstring{\silv@codelangtmp}{latex}%
    {\tcbset{minted language=latex}\def\silv@codelangicon{\devicon{latex-plain}}}{%
    \tcbset{minted language=#1}\def\silv@codelangicon{\ppFileCode}%
  }}}}}}}}}}}%
}
\tcbset{
  code title/.store in=\silv@code@title,
  code label/.style={phantom={\phantomsection\label{#1}}},
  code lang/.code={\silv@codelangset{#1}},
  code options/.style={minted options={breaklines,breakanywhere,ignorelexererrors=true,linenos,numbersep=9pt,tabsize=4,#1}},
}

% 卡片本体：无框圆角 + 奶油底 + 柔和模糊投影；上内边距 12mm 给圆点行与标题留位，
% overlay 在左上角画三个物理正圆、在圆点行居中放「代码 X.Y 名称」；高亮由
% minted（pygments）在卡片内渲染，行号亦由 minted 层输出。
% 右上角语言图标：距右端（不算阴影）的距离 = 左侧红圆左缘距左端的距离（均为 4.6mm），
% 即红圆圆心 x=6mm、半径 1.4mm → 左缘 4.6mm；故图标右缘置于 x=-4.6mm（anchor=east）。
% 图标大小：phosphoricons 为字体图标，由 font=\Large 缩放；Java 用定长
% \silv@codeiconht（13pt，与 font=\Large 字体图标视觉尺寸相当，且与框内字号解耦）。
% 参数必须用 NewTCBListing 的 !O{}：普通 newtcblisting 的 [1][] 在**裸用**
% （不写方括号）时，LaTeX 可选参数向前窥探会破坏 verbatim 收集扫描器的
% 类码，正文里的 #（如 #include）报 Illegal parameter number in \next；
% ! 修饰符禁用空格跳过窥探后，裸用与 [选项] 两种用法均安全（已实测）。
\NewTCBListing{maccode}{!O{}}{%
  enhanced, breakable,
  listing engine=minted,
  listing only,
  minted language=c,
  minted style=solarized-light,
  minted options={breaklines,breakanywhere,ignorelexererrors=true,linenos,numbersep=9pt,tabsize=4},
  colback=silv@codebg, colframe=silv@codebg,
  boxrule=0pt, arc=3mm,
  top=12mm, bottom=5.5mm, left=6.5mm, right=6.5mm,
  before skip=18pt, after skip=18pt,
  drop fuzzy shadow,
  step=silvcode,
  code title=,
  overlay={%
    \fill[silv@lamp@r] ([xshift=6mm,   yshift=-5.6mm]frame.north west) circle (1.4mm);
    \fill[silv@lamp@y] ([xshift=11mm,  yshift=-5.6mm]frame.north west) circle (1.4mm);
    \fill[silv@lamp@g] ([xshift=16mm,  yshift=-5.6mm]frame.north west) circle (1.4mm);
    \node[anchor=center, text=silv@codetext] at ([yshift=-5.6mm]frame.north)
      {\heiti\small 代码~\thesilvcode
        \ifstrempty{\silv@code@title}{}{\quad\silv@code@title}};
    \node[anchor=east, text=silv@codetext, font=\Large] at ([xshift=-4.6mm, yshift=-5.6mm]frame.north east)
      {\silv@codelangicon};
  },
  #1,%
}

%======================================================================
% 区块十三（前）：浮动体、插图与表格支持
%----------------------------------------------------------------------
% 图表引用（表/图）经 cleveref 改造为靛蓝，需要 graphicx / caption / joinbox。
% 注意：caption 必须在 cleveref 之前载入，否则 cleveref 无法正确 patch 图表标题。
\RequirePackage{graphicx}
\RequirePackage{caption}
\RequirePackage{subcaption}
\RequirePackage{joinbox}
\RequirePackage{booktabs}

% 图表引用主题色：靛蓝 Indigo（#3F51B5，偏紫的深蓝）
% 取「命题蓝(210°)」与「例题紫(268°)」之间的色相空档，避开全部九类现有引用色。
\definecolor{silv@figref}{HTML}{3F51B5}

% 图表标题样式：居中、小字；仅改样式，不改标题标签颜色（标签颜色由 cleveref 引用控制）
\captionsetup{font=small, labelfont=bf, format=plain, justification=centering,
  skip=6pt, belowskip=4pt}

%======================================================================
% 区块十三（前）：列表环境（图标化 + 紧凑间距）
%----------------------------------------------------------------------
% 依赖：enumitem（本区块载入，统一控制列表间距与层级参数）、
%       phosphoricons（无序列表图标，区块十二已载）。
% 设计：
%   * 无序列表按层级改用 phosphoricons 图标（fill 风格，四层：
%     \ppBookmarksSimple / \ppBookmarkSimple / \ppPaperPlaneRight / \ppFlagBanner）；
%   * 有序列表还原 LaTeX 默认编号样式（一级 1.、二级 (a)、三级 i. 等），
%     不做任何图标化改造；
%   * 所有列表的间距（topsep/itemsep/parsep/partopsep）统一收紧，默认样式
%     偏松，故此处显式压到更紧凑的值。
% 间距方案说明（关于 Listparskip）：Listparskip 的作用是让「列表项内部段落间距」
% 等于文档 \parskip，但它只动了 \parsep 一支，且需要文档本身设了 \parskip 才有意义；
% 而本模板未设 \parskip（保持默认 0），且 enumitem 已能一次性控制 topsep/itemsep/
% parsep/partopsep 全部四项，故直接由 enumitem 收紧即可，不必再引入 Listparskip。
\RequirePackage{enumitem}

% 全局紧凑间距（作用于所有列表；覆盖 LaTeX 默认偏大的 topsep≈8pt、itemsep≈4pt、
% parsep≈4pt）。无序列表独享的一档收紧值现统一提到全局，有序列表一并受益。
% before：进入列表时显式复位行距。全文 \linespread{1.5}，但列表项行距会被再次放大
% （实测正文行距≈20.3pt，而列表项≈30.7pt，约为 1.5 倍），观感上「行间太松」。
% 此处按需重设列表内的 \linespread：1.5（默认）→ 30.7pt、1.0 → 16.3pt，
% 取 1.15 使列表项行距≈20.7pt，与正文相当。若想更紧或更松，调这个数即可。
\setlist{
  topsep     = 2pt plus 1pt minus 1pt,
  partopsep  = 0pt,
  itemsep    = 0pt plus 0.5pt,
  parsep     = 0pt plus 0.5pt,
  before     = {\linespread{1.15}\selectfont},
}

% 列表图标统一用 phosphoricons 的 **fill** 权重。全局权重是 duotone（供代码框图标），
% 故列表图标须在本组内临时切到 fill。\ppSet 的权重是**局部**赋值（\str_set:Nn，非 gset），
% 用 \begingroup…\endgroup 收束作用域即可，不会污染代码框的 duotone。
\newcommand*{\silv@ppfill}[1]{\begingroup\ppSet{weight=fill}#1\endgroup}

% 图标宽度：导言区字体尚未选定，量不准，故延到 \begin{document} 之后测量。
\newlength{\silv@iconw@i}
\newlength{\silv@iconw@ii}
\newlength{\silv@iconw@iii}
\newlength{\silv@iconw@iv}
\AtBeginDocument{%
  \settowidth{\silv@iconw@i}{\silv@ppfill{\ppBookmarksSimple}}%
  \settowidth{\silv@iconw@ii}{\silv@ppfill{\ppBookmarkSimple}}%
  \settowidth{\silv@iconw@iii}{\silv@ppfill{\ppPaperPlaneRight}}%
  \settowidth{\silv@iconw@iv}{\silv@ppfill{\ppFlagBanner}}%
}

% 无序列表：四层图标（phosphoricons fill）。
% 关键：**labelwidth 必须等于图标的自然宽度**。align=left 时图标左对齐于标签盒，
% 若盒宽大于图标宽，图标右侧就多出 (labelwidth − 图标宽) 的空隙，直观表现正是
% 「图标与列表项之间间隔过大」：此前 labelwidth 取默认约 2em，实测间隙达 14.40pt；
% 改为图标宽后，间隙恰等于 labelsep（实测 3.84pt），且列表整体缩进不变（25.0pt）。
% 铁律：\setlist[itemize]{...} 是「覆盖」而非「追加」——同类调用重设会丢掉未列出的键，
%       故所有键须写在同一次调用里；而 [itemize,N] 是层级专属，会与 [itemize] 合并。
\setlist[itemize]{align=left, labelsep=.3em}
\setlist[itemize,1]{label={\color{silvi@accent}\silv@ppfill{\ppBookmarksSimple}}, labelwidth=\silv@iconw@i}
\setlist[itemize,2]{label={\color{silvi@accent}\silv@ppfill{\ppBookmarkSimple}},  labelwidth=\silv@iconw@ii}
\setlist[itemize,3]{label={\color{silvi@accent}\silv@ppfill{\ppPaperPlaneRight}}, labelwidth=\silv@iconw@iii}
\setlist[itemize,4]{label={\color{silvi@accent}\silv@ppfill{\ppFlagBanner}},      labelwidth=\silv@iconw@iv}

% 有序列表：不设置 label，保留 LaTeX 默认编号样式（1. / (a) / i. / A.），
% 仅继承上面的全局紧凑间距。


%======================================================================
% 区块十三（前二）：文本与公式高亮（highlightx）
%----------------------------------------------------------------------
% 依赖：highlightx（本区块载入；其内部再 RequirePackage soul/tikz/xstring/
%       simplekv，其中 tikz、simplekv 模板已载，重复载入无害）。
% 命令（英文接口）：
%   \HighlightFormula[键]{公式}  高亮数学公式（内部 \ensuremath，公式不加 $…$）
%   \HighlightText[键]{文本}     高亮文字（soul 实现，可跨行；对中文断行支持有限）
%   \highlightwithpen / \texttohighlight  荧光笔涂鸦装饰
% 星号版（如 \HighlightFormula*）画平直边，不带星为手绘波浪边。
% 键（hlformula / hlightpar）：
%   bg=<色>（底色，默认 yellow!35）、border=<色>（边，默认 none）、
%   opacity=<0–1>（底色不透明度，默认 1）、offset=<水平>/<垂直>（外扩）、
%   text=<色>（正文色，默认 black）、textopacity=<0–1>。
% 注意 1：bg 取 none 会报 /tikz/none；若要“只描边不填底”，用 bg=white（白页上
%         看不出填充）或 bg=<色>,opacity=0（完全透明），再给 border。
% 注意 2：定位用 remember picture，需编译两遍以上（本模板三遍，已满足）。
% 注意 3：\HighlightFormula 的 tikzmark 节点名固定为 formula，但同一页多次使用
%         经实测互不干扰（已像素核验一页 6 处落点各异）。
% 载入：本模板不用 babel，故以 nobabel 选项跳过 tikz 的 babel 库。
\RequirePackage[nobabel]{highlightx}
% 三种接近荧光笔的色彩（配合 opacity≈0.45 得半透明荧光效果）。
\definecolor{silvhlred}{HTML}{FF5252}    % 荧光红（偏桃）
\definecolor{silvhlyellow}{HTML}{FFEB3B} % 荧光黄
\definecolor{silvhlgreen}{HTML}{69DB7C}  % 荧光绿
% 便捷宏：\hlformula{<底色>}{<公式>} —— 半透明荧光笔式公式高亮（平直边、无框）。
\newcommand*{\hlformula}[2]{%
  \HighlightFormula*[bg=#1, opacity=0.45, offset=2pt/1.5pt]{#2}%
}


%======================================================================
% 区块十三：智能引用（cleveref）
%----------------------------------------------------------------------
% cleveref 硬性要求在 hyperref 之后载入，故置于全文末尾。
% 为九种定理类环境与代码框环境登记中文名称，并把「名称 + 编号」整体染成该环境的
% 主题色。染色必须写在 ##2…##3（hyperref 链接起止）之内：写在链接外会被
% hyperref 的链接色覆盖，写在链接内则压过链接色，且点击仍可跳转。
\RequirePackage{cleveref}
% 中文并列与区间连词（cleveref 默认是英文 and / --）。
% 注意：\crefXconjunction 并非载入时就有——cleveref 在 \AtBeginDocument 才由
% \crefXconjunction@preamble 转换生成，故导言区直接 \renewcommand 会报
% undefined。这里双保险：既改写 @preamble 版（供稍后的转换使用），
% 也在转换已完成的情况下直接改写真身。
\AtBeginDocument{%
  \def\crefpairconjunction@preamble{~和~}%
  \def\crefmiddleconjunction@preamble{、}%
  \def\creflastconjunction@preamble{~和~}%
  \def\crefrangeconjunction@preamble{~至~}%
  \@ifundefined{crefpairconjunction}{}{\def\crefpairconjunction{~和~}}%
  \@ifundefined{crefmiddleconjunction}{}{\def\crefmiddleconjunction{、}}%
  \@ifundefined{creflastconjunction}{}{\def\creflastconjunction{~和~}}%
  \@ifundefined{crefrangeconjunction}{}{\def\crefrangeconjunction{~至~}}%
}

% 登记助手：#1 计数器  #2 中文名  #3 主题色
\newcommand*{\silv@crefsetup}[3]{%
  \crefname{#1}{#2}{#2}%
  \Crefname{#1}{#2}{#2}%
  % \mbox 使「名称 + 编号」整体不可断行：否则 CJK 名称会在行末被拆开
  % （实测出现过「…；推」/「论 1.1 是…」的断法）
  \crefformat{#1}{##2\mbox{\textcolor{#3}{#2~##1}}##3}%
  \Crefformat{#1}{##2\mbox{\textcolor{#3}{#2~##1}}##3}%
}
\silv@crefsetup{thmdfn}{定义}{thm@defn}
\silv@crefsetup{thmthm}{定理}{thm@thmt}
\silv@crefsetup{thmlmm}{引理}{thm@thmt}
\silv@crefsetup{thmcrn}{推论}{thm@thmt}
\silv@crefsetup{thmprn}{命题}{thm@prop}
\silv@crefsetup{thmprp}{性质}{thm@prpt}
\silv@crefsetup{thmexm}{例题}{thm@exmp}
\silv@crefsetup{thmexp}{实验}{thm@expt}
\silv@crefsetup{thmexr}{习题}{thm@exer}
\silv@crefsetup{silvcode}{代码}{silv@codecref}
% 提示类环境（证明 / 解答 / 注）：自定义计数器，导言区登记即可，无需 \AfterEndPreamble。
% 格式刻意不写 ##1（编号），与环境标签「只有二字」保持一致；若想带编号，把 ##1 写回即可。
\newcommand*{\silv@crefhint}[3]{%
  \crefname{#1}{#2}{#2}\Crefname{#1}{#2}{#2}%
  \crefformat{#1}{##2\mbox{\textcolor{#3}{#2}}##3}%
  \Crefformat{#1}{##2\mbox{\textcolor{#3}{#2}}##3}%
}
\silv@crefhint{silvproof}{证明}{silv@envgreen}
\silv@crefhint{silvsolution}{解答}{silv@envgreen}
\silv@crefhint{silvnote}{注}{silv@envnote}
% 表 / 图 引用：统一染靛蓝（#3F51B5，独立于定理类/代码引用色，便于单独调节）
% 注意：figure/table 是 cleveref 已知的标准计数器，cleveref 会在读取 .aux 期间
% 依据 @cref 标签重新登记其 \crefformat（配合 caption 包），从而覆盖导言区与
% \AtBeginDocument 的设置。因此放到 \AfterEndPreamble（.aux 读取之后、正文之前）
% 再登记一次，确保我们的靛蓝染色最后生效、不被默认值冲掉。
% （定理类等自定义计数器没有默认值，导言区设置即可，不受影响。）
\AfterEndPreamble{%
  \silv@crefsetup{table}{表}{silv@figref}%
  \silv@crefsetup{figure}{图}{silv@figref}%
}


% ============================================================
%  icon system: chapter / section / TOC / link icons
% ============================================================
\newif\ifsilv@tocappendix
\silv@tocappendixfalse
\newcommand{\silv@toc@appendixmark}{%
  \ifsilvi@icons
    \if@filesw
      \addtocontents{toc}{\protect\silv@tocappendixtrue}%
    \fi
  \fi}
\def\silvi@iconcolor{silvi@link}
\ifsilvi@icons
  \newcommand{\chaptericon}{\silv@ppfill{\ppBooks}}
  \newcommand{\appendixicon}{\faTableList}
  \newcommand{\sectionicon}{\faModx}
  \newcommand{\subsectionicon}{\faParagraph}
  \newcommand{\silv@pickicon}{\ifsilvi@appendix\appendixicon\else\chaptericon\fi}
  \newcommand{\silv@pickicontoc}{\ifsilv@tocappendix\appendixicon\else\chaptericon\fi}
  \newcommand{\silv@icon@head}{{\color{\silvi@iconcolor}\large\silv@pickicon}\hspace{0.5em}}
  \newcommand{\silv@icon@toc}{{\color{\silvi@iconcolor}\silv@pickicontoc}\hspace{0.5em}}
  \newcommand{\silv@icon@section}{{\color{silvi@link}\Large\sectionicon}\hspace{0.5em}}
  \newcommand{\silv@icon@subsection}{{\color{silvi@link}\normalsize\subsectionicon}\hspace{0.45em}}
  \newcommand*{\silv@linkicon}{{\color{\silvi@iconcolor}\ppPaperclip}\hspace{0.25em}}
  \AtBeginDocument{%
    \@ifundefined{href}{}{%
      \let\silv@href@orig\href
      \renewcommand{\href}[2]{\silv@linkicon\silv@href@orig{#1}{#2}}%
    }%
    \@ifundefined{url}{}{%
      \let\silv@url@orig\url
      \renewcommand{\url}[1]{\silv@linkicon\silv@url@orig{#1}}%
    }%
    \@ifundefined{pdfstringdefDisableCommands}{}{\pdfstringdefDisableCommands{\let\silv@linkicon\@empty}}%
  }
\else
  \newcommand{\silv@icon@head}{}
  \newcommand{\silv@icon@toc}{}
  \newcommand{\silv@icon@section}{}
  \newcommand{\silv@icon@subsection}{}
  \newcommand*{\silv@linkicon}{}
  \newcommand{\silv@pickicon}{}
  \newcommand{\chaptericon}{}
  \newcommand{\appendixicon}{}
  \newcommand{\sectionicon}{}
  \newcommand{\subsectionicon}{}
\fi
% contents entry styles: larger entries; part/chapter entries are not links
\protected\def\silv@toc@plain#1{#1}
\newcommand{\silv@toc@nolink}{%
  \ifdefined\Hy@toclinkstart
    \let\Hy@toclinkstart\silv@toc@plain
    \let\Hy@toclinkend\relax
  \fi}
\newcommand{\silvi@tocnumberline}[1]{#1\quad}
% uniform dotted leader without stretchable glue (keeps line spacing even)
\def\silvi@dottedtocline#1#2#3#4#5{%
  \ifnum #1>\c@tocdepth \else
    \vskip \z@
    {\leftskip #2\relax \rightskip \@tocrmarg \parfillskip -\rightskip
     \parindent #2\relax\@afterindenttrue
     \interlinepenalty\@M
     \leavevmode
     \@tempdima #3\relax
     \advance\leftskip \@tempdima \null\nobreak\hskip -\leftskip
     {#4}\nobreak
     \leaders\hbox{$\m@th
        \mkern \@dotsep mu\hbox{.}\mkern \@dotsep mu$}\hfill
     \nobreak
     \hb@xt@\@pnumwidth{\hfil\normalfont \normalcolor #5}%
     \par}%
  \fi}
\renewcommand{\l@part}[2]{%
  \ifnum \c@tocdepth >-2\relax
    \addpenalty{-\@highpenalty}%
    \addvspace{1.6em \@plus\p@}%
    {\centering\silv@toc@nolink\color{black}\LARGE\bfseries #1\par}%
    \nobreak
    \global\@nobreaktrue
    \everypar{\global\@nobreakfalse\everypar{}}%
  \fi}
\renewcommand{\l@chapter}[2]{%
  \ifnum \c@tocdepth >\m@ne
    \addpenalty{-\@highpenalty}%
    \vskip 1.05em
    \noindent
    \hb@xt@\textwidth{%
      \silv@toc@nolink
      {\let\numberline\silvi@tocnumberline\Large\bfseries #1}%
      \hfil
      \llap{\hb@xt@\@pnumwidth{\hss\silv@toc@nolink\Large\bfseries #2}}%
    }\par
    \penalty\@highpenalty
  \fi}
\renewcommand{\l@section}[2]{%
  \ifnum \c@tocdepth >\z@
    \begingroup\large\vskip 0.28em
    \silvi@dottedtocline{1}{1.4em}{2.7em}{#1}{#2}\endgroup
  \fi}
\renewcommand{\l@subsection}[2]{%
  \ifnum \c@tocdepth >\@ne
    \begingroup\normalsize\vskip 0.16em
    \silvi@dottedtocline{2}{4.2em}{3.3em}{#1}{#2}\endgroup
  \fi}
\endinput
