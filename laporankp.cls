\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{laporankp}[2026/06/15 v1.0 Class Laporan KP]

\LoadClass[a4paper,12pt,oneside]{book}

%==============================================================================
% PACKAGES
%==============================================================================
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[top=3cm, bottom=3cm, left=3.5cm, right=3cm]{geometry}
\RequirePackage{fancyhdr, graphicx, enumitem, textcase, titlesec,
indentfirst, etoolbox}
\RequirePackage[indonesian]{datetime2}
\RequirePackage{newtxtext, newtxmath}
\RequirePackage[titles]{tocloft}
\RequirePackage[style=apa, backend=biber]{biblatex}
\RequirePackage{caption}
\RequirePackage{float}

%==============================================================================
% SETTINGS
%==============================================================================
\setlength{\headheight}{15pt}
\setlength{\parindent}{1cm}
\linespread{1.5}

\setlist[enumerate]{leftmargin=*, labelindent=0pt, itemsep=0pt,
parsep=0pt, topsep=0pt}

\renewcommand{\tablename}{Tabel}
\renewcommand{\figurename}{Gambar}
\captionsetup[table]{format=plain, labelsep=period, justification=centering}
\captionsetup[figure]{format=plain, labelsep=period, justification=centering}
\defbibheading{bibliography}[\bibname]{%
  \addfrontmatter{DAFTAR PUSTAKA}
}
\setlength{\bibhang}{1cm}
\newcommand{\listattachmentname}{DAFTAR LAMPIRAN}
\newlistof{attachments}{att}{\listattachmentname}
\let\oldloa\listofattachments
\renewcommand{\listofattachments}{%
  \clearpage
  \begingroup
  \let\thispagestyle\@gobble
  \oldloa
  \addcontentsline{toc}{chapter}{\MakeUppercase{\listattachmentname}}%
  \endgroup
}
\newcounter{attachment}
\renewcommand{\cftattachmentspresnum}{Lampiran\ }
\renewcommand{\cftattachmentsaftersnum}{.}
\settowidth{\cftattachmentsnumwidth}{Lampiran 10}

\newif\ifinattachments
\inattachmentsfalse
\newcommand{\attachment}[1]{%
  \refstepcounter{attachment}
  \addcontentsline{att}{attachments}
  {\protect\numberline{\theattachment}#1}

  \noindent\textbf{Lampiran \theattachment. #1}

  \par\vspace{1em}
  \noindent
}
%==============================================================================
% METADATA HELPERS
%==============================================================================
\newcommand{\registervariable}[2]{%
  \expandafter\gdef\csname @#1\endcsname{#2}%
  \expandafter\gdef\csname #1\endcsname{#2\ignorespaces}%
}

\def\title#1{\registervariable{title}{#1}}
\def\author#1{\registervariable{author}{#1}}
\def\date#1{\registervariable{date}{#1}}
\newcommand{\nim}[1]{\registervariable{nim}{#1}}
\newcommand{\pembimbing}[1]{\registervariable{pembimbing}{#1}}
\newcommand{\penyelia}[1]{\registervariable{penyelia}{#1}}

%==============================================================================
% FRONT MATTER HELPERS
%==============================================================================
\newcommand{\addfrontmatter}[1]{%
  \newpage
  \addcontentsline{toc}{chapter}{#1}
  \begin{center}
    \fontsize{14pt}{17pt}\selectfont\textbf{\MakeUppercase{#1}}
  \end{center}
}

%==============================================================================
% TITLE & ENVIRONMENTS
%==============================================================================
\renewenvironment{figure}
{\@float{figure}[H]}
{\end@float}

\newcommand{\maketitlepage}{%
  \begin{titlepage}
    \centering
    \vfill
    \includegraphics[width=4cm]{images/logo.png}\par
    \vfill
    {\normalsize\textbf{LAPORAN KERJA PRATEK}}\par
    \vfill
    {\fontsize{14}{17}\selectfont\textbf{\MakeUppercase{\@title}}}\par
    \vfill
    \textbf{Laporan Ini Disusun Sebagai Salah Satu Syarat Pada Mata Kuliah\\
      Kerja Praktek Pada Program Studi Sarjana Teknik Informatika\\
    Fakultas Ilmu Komputer Universitas Dian Nuswantoro}\par
    \vfill
    \begin{tabular}{l@{~:~}l}
      \multicolumn{2}{c}{Oleh :} \\[0.5em]
      Nama          & \@author \\
      NIM           & \@nim    \\
      Program Studi & Teknik Informatika
    \end{tabular}
    \vfill
    \textbf{FAKULTAS ILMU KOMPUTER}\\[0.2em]
    \textbf{UNIVERSITAS DIAN NUSWANTORO}\\[0.2em]
    \textbf{SEMARANG}\\[0.2em]
    \textbf{\the\year}
  \end{titlepage}
}

\newcommand{\lembarpersetujuan}[1]{%
  \addfrontmatter{LEMBAR PERSETUJUAN}
  \begin{center}
    \textbf{\@title}\par\vspace{1cm}
    \begin{tabular}{ll}
      Nama    & : \@author \\
      NIM     & : \@nim \\
      Jurusan & : Teknik Informatika
    \end{tabular}
  \end{center}
  \vspace{1.5cm}
  Telah diperiksa dan disetujui oleh pembimbing kerja praktik guna
  menyelesaikan mata kuliah Kerja Praktek pada Program Studi Sarjana
  Teknik Informatika, Universitas Dian Nuswantoro.
  \vspace{2cm}
  \begin{center}
    Semarang, #1 \\[1cm]
    \begin{tabular*}{\textwidth}{@{}c@{\extracolsep{\fill}}c@{}}
      \textbf{Penyelia} & \textbf{Pembimbing KP} \\[3.5cm]
      \textbf{\@penyelia} & \textbf{\@pembimbing}
    \end{tabular*}
  \end{center}
  \newpage
}

\newenvironment{abstrak}{%
  \addfrontmatter{ABSTRAK}
  \linespread{1.0}\selectfont
  \newcommand{\katakunci}[1]{\par\vspace{0.5cm}\noindent Kata Kunci : ##1.}
}{\par}

\newenvironment{katapengantar}{%
  \addfrontmatter{KATA PENGANTAR}
  \setlist[enumerate,1]{label=\arabic*), leftmargin=2em, itemsep=0pt,
parsep=0pt, topsep=0pt}
\par
}{%
\vspace{1cm}\par\noindent
\begin{tabular*}{\textwidth}{@{\extracolsep{\fill}}p{6cm}c}
  & Semarang, \today \\[2cm]
  & \@author
\end{tabular*}
\newpage
\setlist[enumerate,1]{label=\labelenumi}
}

\NewDocumentEnvironment{attachments}{}{%
\begingroup
\addfrontmatter{LAMPIRAN}
\par
\setcounter{attachment}{0}
\inattachmentstrue
\setlength{\parindent}{0pt}
}{%
\inattachmentsfalse
\endgroup
}
%==============================================================================
% TOC & LISTS CONFIGURATION
%==============================================================================
\renewcommand{\contentsname}{DAFTAR ISI}
\renewcommand{\listtablename}{DAFTAR TABEL}
\renewcommand{\listfigurename}{DAFTAR GAMBAR}

\renewcommand{\cftchapfont}{\normalfont}
\renewcommand{\cftchappagefont}{\normalfont}
\renewcommand{\cftchappresnum}{\protect\MakeUppercase{BAB}\ }
\renewcommand{\cftchapaftersnum}{ }
\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}}
\cftsetindents{chapter}{0em}{0em}
\cftsetindents{section}{3.5em}{2em}
\cftsetindents{subsection}{4.5em}{3em}
\settowidth{\cftchapnumwidth}{BAB III }
\setlength{\cftbeforechapskip}{0.5em}
\setlength{\cftbeforesecskip}{0.5em}
\setlength{\cftbeforesubsecskip}{0.5em}

\renewcommand{\cftfigpresnum}{Gambar\ }
\renewcommand{\cftfigaftersnum}{.}
\settowidth{\cftfignumwidth}{Gambar 9.9\ }
\setlength{\cftbeforefigskip}{0em}

\renewcommand{\cfttabpresnum}{Tabel\ }
\renewcommand{\cfttabaftersnum}{.}
\settowidth{\cfttabnumwidth}{Tabel 9.9\ }
\setlength{\cftbeforetabskip}{0em}
\setlength{\cftbeforeattachmentsskip}{0.5em}

% TOC Wrappers
\let\oldtoc\tableofcontents
\renewcommand{\tableofcontents}{%
\clearpage
\begingroup
\let\thispagestyle\@gobble
\oldtoc
\addcontentsline{toc}{chapter}{\contentsname}%
\endgroup
}

\let\oldlof\listoffigures
\renewcommand{\listoffigures}{%
\clearpage
\begingroup
\let\thispagestyle\@gobble
\oldlof
\addcontentsline{toc}{chapter}{\MakeUppercase{\listfigurename}}%
\endgroup
}

\let\oldlot\listoftables
\renewcommand{\listoftables}{%
\clearpage
\begingroup
\let\thispagestyle\@gobble
\oldlot
\addcontentsline{toc}{chapter}{\MakeUppercase{\listtablename}}%
\endgroup
}

%==============================================================================
% SECTIONING FORMATTING
%==============================================================================
\renewcommand{\thechapter}{\Roman{chapter}}
\renewcommand{\thesection}{\arabic{chapter}.\arabic{section}}
\renewcommand{\thesubsection}{\thesection.\arabic{subsection}}
\renewcommand{\thetable}{\arabic{chapter}.\arabic{table}}
\renewcommand{\thefigure}{\arabic{chapter}.\arabic{figure}}

\let\origchapter\chapter
\RenewDocumentCommand{\chapter}{s o m}{%
\IfBooleanTF{#1}
{\origchapter*{\MakeTextUppercase{#3}}}
{\IfValueTF{#2}
  {\origchapter[\MakeTextUppercase{#2}]{\MakeTextUppercase{#3}}}
  {\origchapter[\MakeTextUppercase{#3}]{\MakeTextUppercase{#3}}}%
}%
}

\titleformat{\chapter}[block]{\normalfont\fontsize{14}{17}\bfseries\centering}{\MakeUppercase{BAB
\Roman{chapter}}\\}{0pt}{\MakeUppercase}
\titlespacing*{\chapter}{0pt}{-30pt}{20pt}

\titleformat{\section}[block]{\normalfont\fontsize{12}{15}\bfseries}{\thesection}{1em}{}
\titlespacing*{\section}{0pt}{15pt}{0pt}

\titleformat{\subsection}[block]{\normalfont\fontsize{12}{15}\bfseries}{\thesubsection}{1em}{}
\titlespacing*{\subsection}{0pt}{15pt}{0pt}

%==============================================================================
% PAGE STYLES
%==============================================================================
\fancypagestyle{cover}{\fancyhf{}\renewcommand{\headrulewidth}{0pt}}
\fancypagestyle{frontmatter}{\fancyhf{}\fancyhead[R]{\thepage}\renewcommand{\headrulewidth}{0pt}\pagenumbering{roman}}
\fancypagestyle{plain}{\fancyhf{}\fancyfoot[C]{\thepage}\renewcommand{\headrulewidth}{0pt}}
\fancypagestyle{fancy}{\fancyhf{}\fancyhead[R]{\thepage}\renewcommand{\headrulewidth}{0pt}}

\AtBeginDocument{\pagestyle{fancy}}
\endinput
