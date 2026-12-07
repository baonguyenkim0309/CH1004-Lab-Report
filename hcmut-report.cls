% Derived from the hcmut-report template by hoang-himself (LPPL 1.3c).
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{hcmut-report}[2026/12/07 CH1004 laboratory report]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[11pt,a4paper]{article}

\RequirePackage[T5,T1]{fontenc}
\RequirePackage{lmodern}
\RequirePackage[english]{babel}
\RequirePackage{microtype}
\RequirePackage{amsmath}
\RequirePackage[a4paper,margin=24mm,includeheadfoot,headheight=14pt,
  headsep=6mm,footskip=9mm]{geometry}
\RequirePackage{graphicx,xcolor,booktabs,tabularx,caption,enumitem,fancyhdr,needspace}
\RequirePackage[explicit]{titlesec}
\RequirePackage[hidelinks,bookmarksopen,bookmarksnumbered]{hyperref}

\definecolor{reportink}{HTML}{202020}
\definecolor{reportbody}{HTML}{222222}
\definecolor{reportmuted}{HTML}{555555}
\definecolor{reportrule}{HTML}{AAAAAA}
\AtBeginDocument{\color{reportbody}}

\newcommand{\unitnumeral}[1]{%
  {\rmfamily\mdseries\ifnum#1<10 0\fi\number#1}%
}
\newcommand{\reportkicker}[1]{%
  {\sffamily\scriptsize\color{reportmuted}\textls[85]{#1}}%
}

\raggedbottom
\linespread{1.15}
\setlength{\parindent}{0pt}
\setlength{\parskip}{6pt plus 0.5pt}
\renewcommand{\arraystretch}{1.24}
\captionsetup{font=small,labelfont={sf,bf},labelsep=period,skip=6pt,hypcap=false}
\captionsetup[table]{position=top,justification=raggedright,singlelinecheck=false}

\setcounter{secnumdepth}{1}
\newcommand{\unitheading}[1]{%
    \makebox[17mm][l]{\fontsize{34}{35}\selectfont\unitnumeral{\value{section}}}%
    \begin{minipage}[b]{\dimexpr\linewidth-17mm\relax}
      \reportkicker{EXPERIMENTAL REPORT}\par
      \vspace{1pt}
      {\sffamily\bfseries\fontsize{23}{25}\selectfont #1\par}
    \end{minipage}%
}
\titleformat{\section}[block]
  {\color{reportink}}{}{0pt}{\unitheading{#1}}
  [\vspace{5pt}{\color{reportrule}\titlerule[0.45pt]}]
\titleformat{name=\section,numberless}
  {\sffamily\bfseries\Large\color{reportink}}{}{0pt}{#1}
\titleformat{\subsection}
  {\sffamily\bfseries\large\color{reportink}}{}{0pt}{#1}
  [\vspace{1pt}{\color{reportrule}\titlerule[0.4pt]}]
\titleformat{\subsubsection}
  {\sffamily\bfseries\normalsize\color{reportink}}{}{0pt}{#1}
\titlespacing*{\section}{0pt}{10pt plus 2pt}{5pt}
\titlespacing*{\subsection}{0pt}{13pt plus 1pt}{7pt}
\titlespacing*{\subsubsection}{0pt}{11pt plus 1pt}{4pt}
\counterwithin{table}{section}
\counterwithin{figure}{section}

\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\small\sffamily\color{reportmuted} CH1004\enspace General Chemistry Laboratory}
\fancyhead[R]{\small\sffamily\color{reportmuted}\leftmark}
\fancyfoot[R]{\small\sffamily\color{reportmuted}\thepage}
\renewcommand{\headrule}{%
  {\color{reportrule}\hrule height 0.4pt width\headwidth \vskip-0.4pt}%
}

\newcommand{\reportcontents}{%
  \pagenumbering{roman}%
  \markboth{Contents}{}%
  \pdfbookmark[1]{Contents}{contents}%
  \section*{\contentsname}%
  {\color{reportrule}\hrule height 0.45pt}%
  \begingroup
    \c@tocdepth=2\relax%
    \renewcommand*{\l@section}[2]{%
      \par\addvspace{16pt}%
      \begingroup
        \renewcommand*{\numberline}[1]{%
          \makebox[27mm][l]{%
            {\sffamily\scriptsize\mdseries\color{reportmuted} UNIT}\enspace
            {\fontsize{19}{21}\selectfont\unitnumeral{####1}}%
          }%
        }%
        \noindent{\sffamily\large\bfseries ##1}\hfill{\sffamily ##2}\par
      \endgroup
    }%
    \renewcommand*{\l@subsection}[2]{%
      \ifnum\c@tocdepth>1
        \noindent\hspace*{27mm}{\sffamily ##1}\hfill{\sffamily ##2}\par
      \fi
    }%
    \@starttoc{toc}%
  \endgroup
  \clearpage
  \pagenumbering{arabic}%
}

\newcommand{\@classcode}{}
\newcommand{\classcode}[1]{\renewcommand{\@classcode}{#1}}
\newcommand{\@labgroup}{}
\newcommand{\labgroup}[1]{\renewcommand{\@labgroup}{#1}}
\newcommand{\@instructor}{}
\newcommand{\instructor}[1]{\renewcommand{\@instructor}{#1}}
\newcommand{\@coursecode}{}
\newcommand{\coursecode}[1]{\renewcommand{\@coursecode}{#1}}
\newcommand{\@stuname}{}
\newcommand{\stuname}[1]{\renewcommand{\@stuname}{#1}}
\newcommand{\@reporttime}{}
\newcommand{\reporttime}[1]{\renewcommand{\@reporttime}{#1}}
\newcommand{\vietname}[1]{{\fontencoding{T5}\selectfont #1}}

\newcommand{\coverunit}[2]{%
  \begin{minipage}[t]{0.268\linewidth}
    \centering
    {\fontsize{32}{34}\selectfont\unitnumeral{#1}\par}
    \vspace{2pt}
    {\sffamily\normalsize #2\par}
  \end{minipage}%
}

\newcommand{\coverpage}{%
  \begin{titlepage}
    \pdfbookmark[1]{Cover}{cover}
    \centering
    \color{reportink}
    \vspace*{4mm}
    {\sffamily\small\color{reportmuted}
      VIETNAM NATIONAL UNIVERSITY HO CHI MINH CITY\par}
    {\sffamily\small\bfseries
      HO CHI MINH CITY UNIVERSITY OF TECHNOLOGY\par}
    \vspace{8mm}
    \includegraphics[width=25mm]{graphics/hcmut.png}\par
    \vspace{11mm}
    \reportkicker{\@coursecode\enspace---\enspace GENERAL CHEMISTRY}\par
    \vspace{2mm}
    {\rmfamily\mdseries\fontsize{46}{49}\selectfont\@title\par}
    \vspace{2mm}
    {\color{reportrule}\rule{21mm}{0.55pt}\par}
    \vspace{7mm}
    \coverunit{2}{Heat of Reaction}%
    \coverunit{4}{Reaction Rates}%
    \coverunit{8}{Volumetric Analysis}\par
    \vspace{12mm}
    {\sffamily\small\color{reportmuted} Instructor\par}
    {\rmfamily\large \vietname{\@instructor}\par}
    {\sffamily\normalsize Class \@classcode
      \enspace\textperiodcentered\enspace Group \@labgroup\par}
    \vspace{7mm}
    \begin{tabularx}{0.57\linewidth}{@{}Xr@{}}
      \sffamily\small\bfseries Full name & \sffamily\small\bfseries Student ID\\
      \midrule
      \@stuname
    \end{tabularx}\par
    \vfill
    {\sffamily\small\color{reportmuted}\@reporttime\par}
    \vspace*{5mm}
  \end{titlepage}%
}

\newcommand{\unitstart}[3]{%
  \setcounter{section}{\numexpr#1-1\relax}%
  \section{#2}%
  \markboth{Unit 0#1\enspace #2}{}%
  {\small\sffamily
    \textcolor{reportmuted}{Date}\enspace #3\qquad
    \textcolor{reportmuted}{Class}\enspace \@classcode\qquad
    \textcolor{reportmuted}{Group}\enspace \@labgroup\par}%
}

\newcommand{\partheading}[2]{%
  \Needspace{4\baselineskip}%
  \subsection{#1.\texorpdfstring{\enspace}{\space}#2}%
}

\newcommand{\experiment}[2]{%
  \Needspace{4\baselineskip}%
  \subsubsection{Experiment #1\texorpdfstring{\enspace}{\space}#2}%
}

\newcommand{\result}[1]{%
  \par\smallskip\noindent
  {\sffamily\bfseries Result}\enspace #1\par
}

\newcommand{\labcomment}[1]{%
  \par\noindent{\sffamily\bfseries Comment}\enspace #1\par
}

\newlist{labquestions}{enumerate}{1}
\setlist[labquestions]{leftmargin=1.7em,label=\sffamily\bfseries\arabic*.,
  topsep=3pt,itemsep=7pt,parsep=4pt}
\newcommand{\labquestion}[1]{%
  \Needspace{4\baselineskip}%
  \item {\itshape #1\par}\nobreak
}
