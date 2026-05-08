\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{Style/cupthesis}[2026/05/05 China University of Petroleum Beijing undergraduate thesis class]

\RequirePackage{ifxetex}
\ifxetex\else
  \ClassError{cupthesis}{This template must be compiled with XeLaTeX}{Use xelatex to compile Thesis.tex.}
\fi

\LoadClass[openany,oneside]{book}

\RequirePackage{xkeyval}
\RequirePackage{etoolbox}
\RequirePackage{xparse}
\RequirePackage{ifthen}
\RequirePackage{calc}
\PassOptionsToPackage{no-math}{fontspec}
\RequirePackage[fontset=none,zihao=-4]{ctex}
\RequirePackage{fontspec}
\RequirePackage{xeCJK}
% Match Word-style full-width Chinese punctuation spacing; avoid xeCJK default
% punctuation compression causing one extra Chinese character on punctuation-heavy lines.
\xeCJKsetup{PunctStyle=plain}
\RequirePackage[driver=xetex]{geometry}
\RequirePackage{graphicx}
\RequirePackage{float}
\RequirePackage{xcolor}
\RequirePackage[normalem]{ulem}
\RequirePackage{fancyhdr}
\RequirePackage{caption}
\RequirePackage{bicaption}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{enumitem}
\RequirePackage{amsmath,amssymb}
\RequirePackage{contour}
\RequirePackage[
  backend=biber,
  style=gb7714-2015,
  gbnamefmt=lowercase,
  gbpub=false,
  gbpunctin=false
]{biblatex}
\addbibresource{Biblio/ref.bib}
\RequirePackage[unicode,hidelinks]{hyperref}
\RequirePackage{bookmark}
\hypersetup{bookmarksnumbered=true}
\pdfstringdefDisableCommands{%
  \def\cup@chapterlabeltext#1{#1}%
  \def\xeCJKsetup#1{}%
  \def\CJKsetup#1{}%
  \def\quad{ }%
  \def\qquad{ }%
}

% A4, single-sided printing. Page geometry follows the Word template:
%   page margins: top/bottom/left/right = 3.0cm;
%   header position: 2.0cm from the top edge;
%   footer page number: 2.0cm from the bottom edge.
\geometry{
  a4paper,
  left=3.0cm,
  right=3.0cm,
  top=3.62cm,
  bottom=3.0cm,
  headheight=16pt,
  headsep=30pt,
  footskip=1.0cm
}

\setlength{\parindent}{2em}
\setlength{\parskip}{0pt}
% Match Word-rendered body grid height (about 21.7pt for Xiao-Si body text).
% This is the visual baseline used by the Word template after grid/layout effects.
\linespread{1.4}
\raggedbottom
\widowpenalty=10000
\clubpenalty=10000
\setlength{\intextsep}{18pt plus 2pt minus 2pt}
\setlength{\textfloatsep}{18pt plus 2pt minus 2pt}
\setlength{\floatsep}{18pt plus 2pt minus 2pt}
\renewcommand{\arraystretch}{1.25}

% Font setup. The class first looks for licensed Windows fonts under Fonts/.
% If they are not bundled, it uses distributable preview fonts in the same
% directory, then falls back to system fonts.
\newcommand{\cup@fontpath}{Fonts/}

\IfFileExists{\cup@fontpath times.ttf}{%
  \setmainfont[
    Path=\cup@fontpath,
    BoldFont=timesbd.ttf,
    ItalicFont=timesi.ttf,
    BoldItalicFont=timesbi.ttf
  ]{times.ttf}%
}{%
  \IfFileExists{\cup@fontpath texgyretermes-regular.otf}{%
    \setmainfont[
      Path=\cup@fontpath,
      BoldFont=texgyretermes-bold.otf,
      ItalicFont=texgyretermes-italic.otf,
      BoldItalicFont=texgyretermes-bolditalic.otf
    ]{texgyretermes-regular.otf}%
  }{%
    \IfFontExistsTF{Times New Roman}{\setmainfont{Times New Roman}}{%
      \IfFontExistsTF{TeX Gyre Termes}{\setmainfont{TeX Gyre Termes}}{\setmainfont{Liberation Serif}}%
    }%
  }%
}
\IfFileExists{\cup@fontpath arial.ttf}{%
  \setsansfont[
    Path=\cup@fontpath,
    BoldFont=arialbd.ttf,
    ItalicFont=ariali.ttf,
    BoldItalicFont=arialbi.ttf
  ]{arial.ttf}%
}{%
  \IfFileExists{\cup@fontpath texgyreheros-regular.otf}{%
    \setsansfont[
      Path=\cup@fontpath,
      BoldFont=texgyreheros-bold.otf,
      ItalicFont=texgyreheros-italic.otf,
      BoldItalicFont=texgyreheros-bolditalic.otf
    ]{texgyreheros-regular.otf}%
  }{%
    \IfFontExistsTF{Arial}{\setsansfont{Arial}}{%
      \IfFontExistsTF{TeX Gyre Heros}{\setsansfont{TeX Gyre Heros}}{\setsansfont{Liberation Sans}}%
    }%
  }%
}
\IfFontExistsTF{Courier New}{\setmonofont{Courier New}}{%
  \IfFontExistsTF{TeX Gyre Cursor}{\setmonofont{TeX Gyre Cursor}}{\setmonofont{DejaVu Sans Mono}}%
}

\IfFileExists{\cup@fontpath SimSun.ttf}{%
  \setCJKmainfont[Path=\cup@fontpath,AutoFakeBold=2.5]{SimSun.ttf}%
  \newCJKfontfamily\CUPSong[Path=\cup@fontpath,AutoFakeBold=2.5]{SimSun.ttf}%
}{%
  \IfFileExists{\cup@fontpath NotoSerifCJK-Regular.ttc}{%
    \setCJKmainfont[
      Path=\cup@fontpath,
      BoldFont=NotoSerifCJK-Bold.ttc
    ]{NotoSerifCJK-Regular.ttc}%
    \newCJKfontfamily\CUPSong[
      Path=\cup@fontpath,
      BoldFont=NotoSerifCJK-Bold.ttc
    ]{NotoSerifCJK-Regular.ttc}%
  }{%
    \IfFontExistsTF{SimSun}{%
      \setCJKmainfont[AutoFakeBold=2.5]{SimSun}%
      \newCJKfontfamily\CUPSong[AutoFakeBold=2.5]{SimSun}%
    }{%
      \setCJKmainfont[AutoFakeBold=2.5]{Noto Serif CJK SC}%
      \newCJKfontfamily\CUPSong[AutoFakeBold=2.5]{Noto Serif CJK SC}%
    }%
  }%
}
\IfFileExists{\cup@fontpath simhei.ttf}{%
  \setCJKsansfont[Path=\cup@fontpath,AutoFakeBold=2.5]{simhei.ttf}%
  \newCJKfontfamily\CUPHei[Path=\cup@fontpath,AutoFakeBold=2.5]{simhei.ttf}%
}{%
  \IfFileExists{\cup@fontpath NotoSansCJK-Regular.ttc}{%
    \setCJKsansfont[
      Path=\cup@fontpath,
      BoldFont=NotoSansCJK-Bold.ttc
    ]{NotoSansCJK-Regular.ttc}%
    \newCJKfontfamily\CUPHei[
      Path=\cup@fontpath,
      BoldFont=NotoSansCJK-Bold.ttc
    ]{NotoSansCJK-Regular.ttc}%
  }{%
    \IfFontExistsTF{SimHei}{%
      \setCJKsansfont[AutoFakeBold=2.5]{SimHei}%
      \newCJKfontfamily\CUPHei[AutoFakeBold=2.5]{SimHei}%
    }{%
      \setCJKsansfont[AutoFakeBold=2.5]{Noto Sans CJK SC}%
      \newCJKfontfamily\CUPHei[AutoFakeBold=2.5]{Noto Sans CJK SC}%
    }%
  }%
}
\IfFileExists{\cup@fontpath simfang.ttf}{%
  \setCJKmonofont[Path=\cup@fontpath,AutoFakeBold=2.5]{simfang.ttf}%
  \newCJKfontfamily\CUPFang[Path=\cup@fontpath,AutoFakeBold=2.5]{simfang.ttf}%
}{%
  \IfFileExists{\cup@fontpath NotoSerifCJK-Regular.ttc}{%
    \setCJKmonofont[
      Path=\cup@fontpath,
      BoldFont=NotoSerifCJK-Bold.ttc
    ]{NotoSerifCJK-Regular.ttc}%
    \newCJKfontfamily\CUPFang[
      Path=\cup@fontpath,
      BoldFont=NotoSerifCJK-Bold.ttc
    ]{NotoSerifCJK-Regular.ttc}%
  }{%
    \IfFontExistsTF{FangSong}{%
      \setCJKmonofont[AutoFakeBold=2.5]{FangSong}%
      \newCJKfontfamily\CUPFang[AutoFakeBold=2.5]{FangSong}%
    }{%
      \setCJKmonofont[AutoFakeBold=2.5]{Noto Serif CJK SC}%
      \newCJKfontfamily\CUPFang[AutoFakeBold=2.5]{Noto Serif CJK SC}%
    }%
  }%
}

% Cover-title font: STZhongsong (华文中宋). Falls back to SimSun (bold) and
% finally Noto Serif CJK SC if STZhongsong is unavailable on the build host.
\IfFileExists{\cup@fontpath STZhongsong.ttf}{%
  \newCJKfontfamily\CUPZhongsong[Path=\cup@fontpath,AutoFakeBold=2.5]{STZhongsong.ttf}%
}{%
  \IfFileExists{\cup@fontpath STZhongsong.ttc}{%
    \newCJKfontfamily\CUPZhongsong[Path=\cup@fontpath,AutoFakeBold=2.5]{STZhongsong.ttc}%
  }{%
    \IfFontExistsTF{STZhongsong}{%
      \newCJKfontfamily\CUPZhongsong[AutoFakeBold=2.5]{STZhongsong}%
    }{%
      \IfFontExistsTF{华文中宋}{%
        \newCJKfontfamily\CUPZhongsong[AutoFakeBold=2.5]{华文中宋}%
      }{%
        \IfFileExists{\cup@fontpath SimSun.ttf}{%
          \newCJKfontfamily\CUPZhongsong[Path=\cup@fontpath,AutoFakeBold=3.5]{SimSun.ttf}%
        }{%
          \newCJKfontfamily\CUPZhongsong[AutoFakeBold=3.5]{Noto Serif CJK SC}%
        }%
      }%
    }%
  }%
}

\xeCJKsetcharclass{"2460}{"249B}{1}
% Treat the Celsius sign as a CJK symbol so it is picked from the bundled
% Chinese font instead of Times New Roman, which usually lacks U+2103.
\xeCJKsetcharclass{"2103}{"2103}{1}

% Unicode circled numerals avoid the OMS/cmsy fallback warning triggered by
% \textcircled under Times-like OpenType fonts.
\NewDocumentCommand{\cupcirclednum}{m}{%
  \ifcase#1\relax
  \or ①\or ②\or ③\or ④\or ⑤\or ⑥\or ⑦\or ⑧\or ⑨\or ⑩%
  \or ⑪\or ⑫\or ⑬\or ⑭\or ⑮\or ⑯\or ⑰\or ⑱\or ⑲\or ⑳%
  \else (#1)\fi
}

\graphicspath{{Img/}}

% Thesis metadata.
\ProcessOptions\relax

\define@key{cupset}{code}{\gdef\cup@code{#1}}
\define@key{cupset}{stunum}{\gdef\cup@stunum{#1}}
\define@key{cupset}{title}{\gdef\cup@title{#1}}
\define@key{cupset}{entitle}{\gdef\cup@entitle{#1}}
\define@key{cupset}{school}{\gdef\cup@school{#1}}
\define@key{cupset}{major}{\gdef\cup@major{#1}}
\define@key{cupset}{student}{\gdef\cup@student{#1}}
\define@key{cupset}{teacher}{\gdef\cup@teacher{#1}}
\define@key{cupset}{datefrom}{\gdef\cup@datefrom{#1}}
\define@key{cupset}{dateto}{\gdef\cup@dateto{#1}}

\setkeys{cupset}{
  code={11414},
  stunum={},
  title={本科生毕业设计（论文）题目},
  entitle={},
  school={学院名称},
  major={专业名称},
  student={学生姓名},
  teacher={指导教师},
  datefrom={年\quad 月\quad 日},
  dateto={年\quad 月\quad 日}
}
\newcommand{\thesissetup}[1]{\setkeys{cupset}{#1}}

\newcommand{\cup@headertext}{中国石油大学（北京）本科毕业设计（论文）}
\newcommand{\cup@field}[2][15em]{\underline{\makebox[#1][c]{#2}}}
\newlength{\cup@cover@labelwidth}
\newlength{\cup@cover@fieldwidth}
\newlength{\cup@cover@totalwidth}
\newlength{\cup@cover@rowheight}
\setlength{\cup@cover@labelwidth}{5.5em}
\setlength{\cup@cover@fieldwidth}{21.75em}
\setlength{\cup@cover@totalwidth}{28.25em}
\setlength{\cup@cover@rowheight}{1.12cm}
\newcommand{\cup@cover@field}[1]{\underline{\makebox[\cup@cover@fieldwidth][l]{#1}}}
\newcommand{\cup@cover@row}[2]{%
  \parbox[c][\cup@cover@rowheight][c]{\cup@cover@totalwidth}{%
    \makebox[\cup@cover@totalwidth][l]{%
      \makebox[\cup@cover@labelwidth][c]{#1}\hspace{1em}\cup@cover@field{#2}%
    }%
  }\par\nointerlineskip
}

\ExplSyntaxOn
\seq_new:N \l__cup_cover_title_lines_seq
\cs_generate_variant:Nn \regex_split:nnN { nxN }
\NewDocumentCommand{\cup@cover@titlerow}{}{%
  \regex_split:nxN { \\ n } { \tl_to_str:V \cup@title } \l__cup_cover_title_lines_seq
  \seq_map_indexed_inline:Nn \l__cup_cover_title_lines_seq
    {
      \int_compare:nNnTF {##1} = {1}
        { \cup@cover@row{题\qquad 目}{##2} }
        { \cup@cover@row{}{##2} }
    }
}
\ExplSyntaxOff

\renewcommand*\maketitle{%
  \clearpage
  \thispagestyle{empty}
  \vspace*{-0.4pt}
  \hfill
  \begingroup
    \setlength{\fboxsep}{2pt}%
    \setlength{\fboxrule}{0.4pt}%
    \framebox[4.86cm][l]{%
      \begin{minipage}[c][1.61cm-2\fboxsep][c]{4.86cm-2\fboxsep}%
        \zihao{-4}\CUPSong\bfseries
        \linespread{1.2}\selectfont
        \hspace*{0.3em}单位代码：\cup@code\par
        \hspace*{0.3em}学\qquad 号：\cup@stunum
      \end{minipage}%
    }%
  \endgroup
  \par
  \vspace{1.50cm}
  \begin{center}
    \includegraphics[width=13.53cm,height=3.57cm,keepaspectratio=false,
      trim=24 0 23 0,clip]{cuplogo.jpg}\par
    \vspace{0.40cm}
    \resizebox{12.36cm}{1.64cm}{%
      \CUPZhongsong 本科生毕业设计（论文）%
    }\par
    \vspace{2.10cm}
    {\CUPFang\bfseries\zihao{3}
      \begin{minipage}{\cup@cover@totalwidth}
        \cup@cover@titlerow
        \cup@cover@row{学院名称}{\cup@school}
        \cup@cover@row{专业名称}{\cup@major}
        \cup@cover@row{学生姓名}{\cup@student}
        \cup@cover@row{指导教师}{\cup@teacher}
      \end{minipage}
    }\par
  \end{center}
  \vfill
  \begin{center}
    {\CUPSong\bfseries\zihao{-3} 起止时间：\underline{\cup@datefrom\quad 至\quad \cup@dateto}}
  \end{center}
  \clearpage
}

% Front/main/back matter.
\renewcommand\frontmatter{%
  \clearpage
  \@mainmatterfalse
  \pagenumbering{Roman}
  \pagestyle{cupfront}
}
\renewcommand\mainmatter{%
  \clearpage
  \@mainmattertrue
  \pagenumbering{arabic}
  \pagestyle{cupmain}
}
\renewcommand\backmatter{%
  \clearpage
  \@mainmattertrue
  \pagestyle{cupmain}
}

% Header and footer.
\newcommand{\cup@doubleheadrule}{%
  \ifdim\headrulewidth>\z@
    \hrule\@height 1pt\@width\headwidth
    \vskip 0.7pt
    \hrule\@height .5pt\@width\headwidth
    \vskip -2.2pt
  \fi
}
\fancypagestyle{cupfront}{%
  \fancyhf{}
  \fancyhead[C]{\CUPHei\zihao{5}\leftmark}
  \fancyfoot[C]{\CUPSong\zihao{5}-~\thepage~-}
  \renewcommand{\headrulewidth}{1pt}
  \renewcommand{\headrule}{\cup@doubleheadrule}
  \renewcommand{\footrulewidth}{0pt}
}
\fancypagestyle{cupmain}{%
  \fancyhf{}
  \fancyhead[C]{\CUPHei\zihao{5}\ifodd\value{page}\cup@headertext\else\leftmark\fi}
  \fancyfoot[C]{\sffamily\zihao{5}-~\thepage~-}
  \renewcommand{\headrulewidth}{1pt}
  \renewcommand{\headrule}{\cup@doubleheadrule}
  \renewcommand{\footrulewidth}{0pt}
}
\fancypagestyle{empty}{%
  \fancyhf{}
  \renewcommand{\headrulewidth}{0pt}
  \renewcommand{\headrule}{}
  \renewcommand{\footrulewidth}{0pt}
}
\fancypagestyle{plain}{%
  \fancyhf{}
  \fancyhead[C]{\CUPHei\zihao{5}\if@mainmatter\ifodd\value{page}\cup@headertext\else\leftmark\fi\else\leftmark\fi}
  \fancyfoot[C]{\if@mainmatter\sffamily\else\CUPSong\fi\zihao{5}-~\thepage~-}
  \renewcommand{\headrulewidth}{1pt}
  \renewcommand{\headrule}{\cup@doubleheadrule}
  \renewcommand{\footrulewidth}{0pt}
}
\pagestyle{cupmain}

% Chapter and section titles.
\newcommand\cup@chapapp@one{第}
\newcommand\cup@chapapp@two{章}
\DeclareRobustCommand{\cup@chapterlabeltext}[1]{#1}
\renewcommand{\chaptermark}[1]{%
  \markboth{%
    \if@mainmatter
      \cup@chapterlabeltext{\cup@chapapp@one\thechapter\cup@chapapp@two}\quad
    \fi
    #1%
  }{}%
}
\renewcommand\chapter{\clearpage
  \global\@topnum\z@
  \@afterindenttrue
  \secdef\cup@chapter\cup@schapter
}
\def\cup@chapter[#1]#2{%
  \ifnum\c@secnumdepth>\m@ne
    \if@mainmatter
      \refstepcounter{chapter}%
      \typeout{\cup@chapapp@one\thechapter\cup@chapapp@two}%
      \addcontentsline{toc}{chapter}{\protect\numberline{\protect\cup@chapterlabeltext{\cup@chapapp@one\thechapter\cup@chapapp@two}}#1}%
    \else
      \addcontentsline{toc}{chapter}{#1}%
    \fi
  \else
    \addcontentsline{toc}{chapter}{#1}%
  \fi
  \chaptermark{#1}%
  \if@twocolumn
    \@topnewpage[\cup@makechapterhead{#2}]%
  \else
    \cup@makechapterhead{#2}%
    \@afterheading
  \fi
}
\def\cup@schapter#1{%
  \chaptermark{#1}%
  \if@twocolumn
    \@topnewpage[\cup@makeschapterhead{#1}]%
  \else
    \cup@makeschapterhead{#1}%
    \@afterheading
  \fi
}
\newcommand{\cup@makechapterhead}[1]{%
  \vspace*{-\topskip}%
  {\parindent\z@\centering
    \CUPHei\bfseries\zihao{-3}\linespread{1.5}\selectfont
    \if@mainmatter\cup@chapterlabeltext{\cup@chapapp@one\thechapter\cup@chapapp@two}\quad\fi #1\par}%
  \vspace{14pt}
}
\newcommand{\cup@makeschapterhead}[1]{%
  \vspace*{-\topskip}%
  {\parindent\z@\centering
    \CUPHei\bfseries\zihao{-3}\linespread{1.5}\selectfont #1\par}%
  \vspace{14pt}
}
\renewcommand\@seccntformat[1]{\csname the#1\endcsname\quad}
\newlength{\cup@section@beforeskip}
\newlength{\cup@subsection@beforeskip}
\newlength{\cup@section@afterskip}
\newlength{\cup@subsection@afterskip}
% Word template: 标题 2/3 段前 0.5 行、段后 0.
% Keep the original level-3 beforeskip; add a half-line level-2 afterskip
% for cases such as 2.1 immediately followed by 2.1.1.
\setlength{\cup@section@beforeskip}{6pt}
\setlength{\cup@subsection@beforeskip}{8pt}
\setlength{\cup@section@afterskip}{7pt}
\setlength{\cup@subsection@afterskip}{1sp}
\renewcommand\section{\@startsection{section}{1}{\z@}%
  {\cup@section@beforeskip}{\cup@section@afterskip}{\CUPHei\bfseries\zihao{4}\linespread{1.5}\selectfont}}
\renewcommand\subsection{\@startsection{subsection}{2}{\z@}%
  {\cup@subsection@beforeskip}{\cup@subsection@afterskip}{\CUPHei\bfseries\zihao{-4}\linespread{1.5}\selectfont}}
\renewcommand\subsubsection{\@startsection{subsubsection}{3}{\z@}%
  {\cup@subsection@beforeskip}{\cup@subsection@afterskip}{\CUPHei\bfseries\zihao{-4}\linespread{1.5}\selectfont}}

% Contents.
\renewcommand\contentsname{目\qquad 录}
\renewcommand*\l@chapter[2]{%
  \ifnum \c@tocdepth >\m@ne
    \addpenalty{-\@highpenalty}%
    \vskip 0pt
    \setlength\@tempdima{4.5em}%
    \begingroup
      \parindent \z@ \rightskip \@pnumwidth
      \parfillskip -\@pnumwidth
      \leavevmode \CUPSong\zihao{-4}
      \advance\leftskip\@tempdima
      \hskip -\leftskip
      #1\nobreak\dotfill\nobreak\hb@xt@\@pnumwidth{\hss #2}\par
      \penalty\@highpenalty
    \endgroup
  \fi
}
\renewcommand*\l@section{\@dottedtocline{1}{1.5em}{2.4em}}
\renewcommand*\l@subsection{\@dottedtocline{2}{3.0em}{3.2em}}
\renewcommand\@dotsep{1.7}
\let\cup@tableofcontents\tableofcontents
\renewcommand{\tableofcontents}{%
  \clearpage
  \markboth{\contentsname}{\contentsname}
  \cup@tableofcontents
  \clearpage
}

% Abstracts, preface and acknowledgments.
\renewcommand\abstractname{摘\qquad 要}
\newcommand{\cup@bodyformat}{%
  \CUPSong\zihao{-4}\linespread{1.25}\selectfont
  \setlength{\parindent}{2em}%
  \setlength{\parskip}{0pt}%
}
\newcommand{\cup@enbodyformat}{%
  \rmfamily\zihao{-4}\linespread{1.25}\selectfont
  \setlength{\parindent}{2em}%
  \setlength{\parskip}{0pt}%
}
\NewDocumentEnvironment{abstract}{m}{%
  \clearpage
  \markboth{\abstractname}{\abstractname}
  \chapter*{\abstractname}
  \phantomsection
  \addcontentsline{toc}{chapter}{\abstractname}
  \begingroup
  \cup@bodyformat
}{%
  \par\vspace{\baselineskip}
  \noindent{\CUPHei\bfseries\zihao{-4}关键词：#1}\par
  \endgroup
  \clearpage
}
\NewDocumentEnvironment{enabstract}{m}{%
  \clearpage
  \markboth{ABSTRACT}{ABSTRACT}
  \phantomsection
  \addcontentsline{toc}{chapter}{ABSTRACT}
  \ifstrempty{\cup@entitle}{}{%
    {\parindent\z@\centering
      \rmfamily\zihao{-3}\linespread{1.25}\selectfont \cup@entitle\par}%
    \vspace{\baselineskip}%
  }%
  {\parindent\z@\centering
    \rmfamily\bfseries\zihao{-3}\linespread{1.5}\selectfont ABSTRACT\par}%
  \vspace{11pt}%
  \begingroup
  \cup@enbodyformat
  \noindent\hspace*{2em}\ignorespaces
}{%
  \par\vspace{\baselineskip}
  \noindent{\rmfamily\bfseries\zihao{-4}Key Words: #1}\par
  \endgroup
  \clearpage
}
\NewDocumentEnvironment{preface}{}{%
  \clearpage
  \chapter*{前\qquad 言}
  \phantomsection
  \addcontentsline{toc}{chapter}{前\qquad 言}
  \markboth{前\qquad 言}{前\qquad 言}
}{\clearpage}
\NewDocumentEnvironment{finalthanks}{}{%
  \clearpage
  \chapter*{致\qquad 谢}
  \phantomsection
  \addcontentsline{toc}{chapter}{致\qquad 谢}
  \markboth{致\qquad 谢}{致\qquad 谢}
}{\clearpage}

% Lists and numbering.
\setlist[enumerate,1]{label=(\arabic*),topsep=2pt,itemsep=0pt,parsep=0pt,leftmargin=0pt,labelindent=2em,labelsep=0.5em,itemindent=!}
\setlist[enumerate,2]{label=\cupcirclednum{\arabic*},topsep=2pt,itemsep=0pt,parsep=0pt,leftmargin=0pt,labelindent=2em,labelsep=0.5em,itemindent=!}
\setlist[itemize]{topsep=2pt,itemsep=0pt,parsep=0pt,leftmargin=2em}
\numberwithin{figure}{chapter}
\numberwithin{table}{chapter}
\numberwithin{equation}{chapter}

% Appendix style: 附录A  标题; figures/tables use A.1/B.2 and equations use C-3.
\renewcommand\appendix{\par
  \clearpage
  \@mainmattertrue
  \setcounter{chapter}{0}%
  \setcounter{section}{0}%
  \gdef\cup@chapapp@one{附录}%
  \gdef\cup@chapapp@two{}%
  \gdef\thechapter{\@Alph\c@chapter}%
  \gdef\theHchapter{appendix.\@Alph\c@chapter}%
  \gdef\thefigure{\thechapter.\arabic{figure}}%
  \gdef\thetable{\thechapter.\arabic{table}}%
  \gdef\theequation{\thechapter-\arabic{equation}}%
}

% Captions: Chinese caption in SimHei, English caption in Times New Roman bold.
% Figure/table bilingual captions use Wuhao with 1.25 line spacing and no
% document-grid alignment stretch, matching the Word template.
\DeclareCaptionFont{cupcn}{\CUPHei\zihao{5}\linespread{1.25}\selectfont}
\DeclareCaptionFont{cupen}{\bfseries\zihao{5}\linespread{1.25}\selectfont}
\DeclareBiCaptionSeparator{cupnone}{\par\vspace{0pt}}
\captionsetup{font=cupcn,labelsep=quad,justification=centering,singlelinecheck=true,skip=6pt,bi-separator=cupnone}
\captionsetup[table]{position=top}
\captionsetup[figure]{position=bottom}
\captionsetup*[figure][bi-first]{name=图,font=cupcn,labelsep=quad}
\captionsetup*[table][bi-first]{name=表,font=cupcn,labelsep=quad}
\captionsetup*[figure][bi-second]{name=Fig.,font=cupen,labelsep=quad}
\captionsetup*[table][bi-second]{name=Table,font=cupen,labelsep=quad}

% Table body: Word template specifies table text as Wuhao with 1.25 line
% spacing and grid alignment disabled. Keep this local to table floats so the
% body/appendix paragraph grid and cover spacing are not affected.
\AtBeginEnvironment{table}{%
  \zihao{5}%
  \linespread{1.25}\selectfont
}

% References: sequential GB/T 7714 style, cited as superscript numbers.
% Word template requires references to align to its line grid; emulate by
% using a slightly larger line spread (1.45 ≈ 20.9pt baselineskip) than
% the body text, so each entry occupies a wider grid step. Subsequent lines
% of an entry are indented under the bracketed sequence number.
\DefineBibliographyStrings{english}{bibliography={参\hspace{0.5em}考\hspace{0.5em}文\hspace{0.5em}献}}
\renewcommand\bibname{参\hspace{0.5em}考\hspace{0.5em}文\hspace{0.5em}献}
\setlength{\bibitemsep}{0pt}
\setlength{\bibparsep}{0pt}
\AtBeginBibliography{%
  \zihao{5}%
  \linespread{1.45}\selectfont
  \tolerance=9000%
  \emergencystretch=2em%
  \markboth{\bibname}{\bibname}%
}

\endinput
