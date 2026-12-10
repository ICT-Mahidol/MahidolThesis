% muthesis2026-th.cls
%
% Mahidol University thesis class for Thai programs, Thai-language book
% (รูปเล่มภาษาไทย). Companion to muthesis2026.cls (English-language book).
%
% Follows the official FGS docx templates
%   docx-template/Thai-program/2.รูปเล่มภาษาไทย/
% and announcement PR07284 (B.E. 2569 / 2026).
%
% author  :  Thanapon Noraset with Claude Opus 5.5 (2026)
%
% Compile with XeLaTeX (needed for Thai fonts and Thai line breaking):
%   latexmk -xelatex main-th-thesis-traditional.tex
%
% Font: TH Sarabun New. The class looks for it in this order:
%   1. installed on the system,
%   2. the files fonts/THSarabunNew*.ttf next to the main file (for Overleaf),
%   3. Laksaman from TeX Live (fonts-tlwg), a free Sarabun-like font.

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{muthesis2026-th}[2026/12/07 v0.100 Mahidol University thesis class (Thai)]
\LoadClass[12pt,a4paper,oneside]{report}

\RequirePackage{iftex}
\ifXeTeX\else
  \ClassError{muthesis2026-th}{This class must be compiled with XeLaTeX}%
    {Use xelatex (or latexmk -xelatex). Thai line breaking needs XeTeX.}
\fi

\RequirePackage{ifthen}
\RequirePackage{fontspec}
\RequirePackage[a4paper,top=30mm,bottom=25mm,left=25mm,right=25mm,
  headheight=22pt,headsep=12mm]{geometry}

% ============================================================
% Fonts and Thai line breaking
% ============================================================

% Script=Thai turns on Thai mark positioning (tone marks, vowels above/below).
\defaultfontfeatures{Ligatures=TeX, Script=Thai}
\IfFontExistsTF{TH Sarabun New}{%
  \setmainfont{TH Sarabun New}%
}{%
  \IfFileExists{fonts/THSarabunNew.ttf}{%
    \setmainfont{THSarabunNew}[Path=fonts/, Extension=.ttf,
      UprightFont=*, BoldFont=* Bold, ItalicFont=* Italic,
      BoldItalicFont=* BoldItalic]%
  }{%
    \ClassWarningNoLine{muthesis2026-th}{TH Sarabun New not found;
      using Laksaman instead. Install TH Sarabun New or put
      THSarabunNew*.ttf in fonts/ for the official look}%
    % Laksaman is drawn 1.5 times larger than TH Sarabun New at the
    % same point size; scale it so that 16pt looks like Sarabun 16pt.
    \setmainfont{Laksaman}[Scale=0.665, Extension=.otf, UprightFont=*,
      BoldFont=*-Bold, ItalicFont=*-Italic, BoldItalicFont=*-BoldItalic]%
  }%
}

% Break Thai text between words (XeTeX uses the ICU dictionary)
% and allow a little stretch so that justified Thai lines fill out.
\XeTeXlinebreaklocale "th"
\XeTeXlinebreakskip = 0pt plus 1pt

% Font sizes. FGS: body 16pt, headings 18pt bold, single spacing.
% TH Sarabun is small for its size, so math is set at a matching
% smaller size to sit well with the text.
\renewcommand\normalsize{%
  \@setfontsize\normalsize{16pt}{21.4pt}%
  \abovedisplayskip 8\p@ \@plus2\p@ \@minus4\p@
  \abovedisplayshortskip \z@ \@plus3\p@
  \belowdisplayshortskip 5\p@ \@plus3\p@ \@minus3\p@
  \belowdisplayskip \abovedisplayskip
  \let\@listi\@listI}
\renewcommand\small{\@setfontsize\small{14pt}{18.7pt}}
\renewcommand\footnotesize{\@setfontsize\footnotesize{12pt}{16pt}}
\renewcommand\scriptsize{\@setfontsize\scriptsize{10pt}{13pt}}
\renewcommand\tiny{\@setfontsize\tiny{8pt}{10pt}}
\renewcommand\large{\@setfontsize\large{18pt}{24pt}}
\renewcommand\Large{\@setfontsize\Large{20pt}{26pt}}
\renewcommand\LARGE{\@setfontsize\LARGE{24pt}{31pt}}
\renewcommand\huge{\@setfontsize\huge{28pt}{36pt}}
\renewcommand\Huge{\@setfontsize\Huge{32pt}{41pt}}
\DeclareMathSizes{16}{12}{9}{7}
\DeclareMathSizes{18}{13.5}{10}{8}
\DeclareMathSizes{14}{10.5}{8}{6}
\DeclareMathSizes{12}{9}{7}{5}
\normalsize

\setlength{\parindent}{20mm}
\setlength{\parskip}{0pt}
\sloppy

% ============================================================
% Thai page lettering for the front matter (ก ข ค ...)
% ============================================================

\def\thaialph#1{\expandafter\@thaialph\csname c@#1\endcsname}
\def\@thaialph#1{\ifcase#1\or ก\or ข\or ค\or ง\or จ\or ฉ\or ช\or ซ\or
  ฌ\or ญ\or ฎ\or ฏ\or ฐ\or ฑ\or ฒ\or ณ\or ด\or ต\or ถ\or ท\or ธ\or น\or
  บ\or ป\or ผ\or ฝ\or พ\or ฟ\or ภ\or ม\or ย\or ร\or ล\or ว\or ศ\or ษ\or
  ส\or ห\or ฬ\or อ\or ฮ\else\@ctrerr\fi}

% ============================================================
% Page style: page number at the top right only
% ============================================================

\def\ps@muthesis{%
  \let\@mkboth\@gobbletwo
  \def\@oddhead{\hfil\thepage}%
  \let\@evenhead\@oddhead
  \let\@oddfoot\@empty
  \let\@evenfoot\@empty}
\let\ps@plain\ps@muthesis
\let\ps@headings\ps@muthesis
\pagestyle{muthesis}

% ============================================================
% Document type (PR07284)
% ============================================================

\newcommand{\thesisplan}{%
  \def\@documentname{วิทยานิพนธ์}%
  \def\@documentnameen{THESIS}%
}
\newcommand{\thematicplan}{%
  \def\@documentname{สารนิพนธ์}%
  \def\@documentnameen{THEMATIC PAPER}%
}
\newcommand{\independentstudyplan}{%
  \def\@documentname{การค้นคว้าอิสระ}%
  \def\@documentnameen{INDEPENDENT STUDY}%
}
\thesisplan

% ============================================================
% Metadata
% ============================================================

% Thai fields
\newcommand{\thaititle}[1]{\def\@thaititle{#1}}
\newcommand{\thaicandidate}[1]{\def\@thaicandidate{#1}}
\newcommand{\thaidegree}[1]{\def\@thaidegree{#1}}
\newcommand{\thaidegreeabbr}[1]{\def\@thaidegreeabbr{#1}}
\newcommand{\thaisubject}[1]{\def\@thaisubject{#1}}
\newcommand{\thaiprogram}[1]{\def\@thaiprogram{#1}}
\newcommand{\thaifaculty}[1]{\def\@thaifaculty{#1}}
\newcommand{\thaikeywords}[1]{\def\@thaikeywords{#1}}
\newcommand{\submissionyear}[1]{\def\@submissionyear{#1}}
\newcommand{\submissiondate}[1]{\def\@submissiondate{#1}}

% English fields (English abstract)
\newcommand{\candidate}[1]{\def\@candidate{#1}}
\newcommand{\candidatenumber}[1]{\def\@candidatenumber{#1}}
\newcommand{\degree}[1]{\def\@degree{#1}}
\newcommand{\subject}[1]{\def\@subject{#1}}
\newcommand{\keywords}[1]{\def\@keywords{#1}}

% People. Each takes {academic rank}{name}{degree}{field of study}, e.g.
%   \majoradvisor{ผู้ช่วยศาสตราจารย์}{สมชาย ใจดี}{ปร.ด.}{วิทยาการคอมพิวเตอร์}
% On the approval pages this prints as
%   ผู้ช่วยศาสตราจารย์ สมชาย ใจดี,
%   ปร.ด. (วิทยาการคอมพิวเตอร์)
\def\@sigperson#1#2#3#4{#1\ifx\relax#1\relax\else\ \fi#2,\newline
  #3\ifx\relax#4\relax\else\ (#4)\fi}

\newcommand{\@advisorcells}{}   % approval page cells after the major advisor
\newcommand{\@examcells}{}      % exam page cells after the major advisor
\newcommand{\@thaicommittee}{}  % for the Thai abstract
\newcommand{\@encommittee}{}    % for the English abstract

\newcommand{\majoradvisor}[4]{%
  \def\@majoradvisorcell{\@sigperson{#1}{#2}{#3}{#4}}%
  \def\@thaimajor{#2, #3}}
\newcommand{\majoradvisoren}[2]{\def\@enmajor{\MakeUppercase{#1}, #2}}
\newcommand{\coadvisor}[4]{%
  \g@addto@macro\@advisorcells{\@sigcell{\@sigperson{#1}{#2}{#3}{#4}}}%
  \g@addto@macro\@examcells{\@sigcell{\@sigperson{#1}{#2}{#3}{#4}}}%
  \g@addto@macro\@thaicommittee{, #2, #3}}
\newcommand{\coadvisoren}[2]{\g@addto@macro\@encommittee{, \MakeUppercase{#1}, #2}}
% Additional examination committee members who are not advisors
\newcommand{\examiner}[4]{%
  \g@addto@macro\@examcells{\@sigcell{\@sigperson{#1}{#2}{#3}{#4}}}}
\newcommand{\chair}[4]{\def\@chaircell{\@sigperson{#1}{#2}{#3}{#4}}}
\newcommand{\programchair}[4]{\def\@programchaircell{\@sigperson{#1}{#2}{#3}{#4}}}
\newcommand{\facultydean}[4]{\def\@facultydeancell{\@sigperson{#1}{#2}{#3}{#4}}}
\newcommand{\facultydeanrole}[1]{\def\@facultydeanrole{#1}}
\newcommand{\graduatestudiesdean}[4]{\def\@gsdeancell{\@sigperson{#1}{#2}{#3}{#4}}}
\newcommand{\graduatestudiesdeanrole}[1]{\def\@gsdeanrole{#1}}

% Biography (ประวัติผู้วิจัย)
\newcommand{\dateofbirth}[1]{\def\@dateofbirth{#1}}
\newcommand{\placeofbirth}[1]{\def\@placeofbirth{#1}}
\newcommand{\@education}{}
% \education{institution, years}{degree (major)}; repeat, starting with the bachelor's degree
\newcommand{\education}[2]{%
  \ifx\@education\@empty\else\g@addto@macro\@education{\newline}\fi
  \g@addto@macro\@education{#1\newline\hspace*{1em}#2}}
\newcommand{\scholarship}[1]{\def\@scholarship{#1}}
\newcommand{\email}[1]{\def\@email{#1}}
\newcommand{\publications}[1]{\def\@publications{#1}}

% Defaults
\thaititle{}\thaicandidate{}\thaidegree{}\thaidegreeabbr{}\thaisubject{}
\thaiprogram{}\thaifaculty{}\thaikeywords{}
\submissionyear{\the\numexpr\year+543\relax}
\submissiondate{}
\candidate{}\candidatenumber{}\degree{}\subject{}\keywords{}
\def\@majoradvisorcell{}\def\@thaimajor{}\def\@enmajor{}
\def\@chaircell{}\def\@programchaircell{}\def\@facultydeancell{}
\facultydeanrole{คณบดี}
\graduatestudiesdean{ศาสตราจารย์}{ฉัตรเฉลิม อิศรางกูร ณ อยุธยา}{ปร.ด.}{เทคนิคการแพทย์}
\graduatestudiesdeanrole{คณบดี}
\dateofbirth{}\placeofbirth{}\scholarship{-}\email{}\publications{-}

% ============================================================
% Cover page and approval pages
% ============================================================

% Signature boxes are laid out two per row: left column, then right column.
\newcommand{\@sigline}{\hb@xt@\linewidth{\cleaders\hb@xt@.25em{\hss.\hss}\hfill}}
\newcommand{\@sigbox}[1]{%
  \parbox[t]{0.47\textwidth}{\raggedright\leavevmode\@sigline\newline #1}}
\newif\if@sigleft
\newcommand{\@sigstart}{\par\global\@siglefttrue}
\newcommand{\@sigcell}[1]{%
  \if@sigleft
    \noindent\@sigbox{#1}\hfill\global\@sigleftfalse
  \else
    \@sigbox{#1}\par\vspace{8mm}\global\@siglefttrue
  \fi}
\newcommand{\@sigfinish}{\if@sigleft\else\par\vspace{8mm}\fi}

\newcommand{\@approvalheader}{%
  \begin{center}
  \fontsize{16pt}{18pt}\selectfont
  \@documentname\\
  เรื่อง\\
  {\large\bfseries\@thaititle\par}
  ได้รับการพิจารณาให้นับเป็นส่วนหนึ่งของการศึกษาตามหลักสูตร\\
  ปริญญา\@thaidegree\ (\@thaisubject)\\
  วันที่ \@submissiondate
  \end{center}}

\renewcommand\maketitle{%
  % Cover page (not numbered; Roman only keeps hyperref page anchors unique)
  \pagenumbering{Roman}
  \thispagestyle{empty}
  \begin{center}
  \large\bfseries
  \@thaititle\par
  \vfill
  \@thaicandidate\par
  \vfill
  \@documentname นี้เป็นส่วนหนึ่งของการศึกษาตามหลักสูตร\\
  ปริญญา\@thaidegree\ (\@thaisubject)\\
  บัณฑิตวิทยาลัย\ \ มหาวิทยาลัยมหิดล\\
  พ.ศ. \@submissionyear\par
  \vspace{2\baselineskip}
  ลิขสิทธิ์ของมหาวิทยาลัยมหิดล\par
  \vspace*{\baselineskip}
  \end{center}
  % Approval pages use narrower side and bottom margins (15 mm)
  \newgeometry{top=30mm,bottom=15mm,left=15mm,right=15mm,headheight=22pt,headsep=12mm}
  \pagenumbering{thaialph}
  % Advisory committee
  {\fontsize{16pt}{18pt}\selectfont
  \@approvalheader
  \begin{center}\bfseries คณะกรรมการที่ปรึกษา\@documentname\end{center}
  \vspace{-1.5ex}
  \begin{flushright}\bfseries อาจารย์ที่ปรึกษาหลัก\end{flushright}
  \vspace{2ex}
  \@sigstart
  \@sigcell{\@thaicandidate,\newline ผู้วิจัย}%
  \@sigcell{\@majoradvisorcell}%
  \@advisorcells
  \@sigfinish
  \vfill
  \@sigstart
  \@sigcell{\@gsdeancell\newline \@gsdeanrole\newline
    บัณฑิตวิทยาลัย\ \ มหาวิทยาลัยมหิดล}%
  \@sigcell{\@programchaircell\newline ประธานหลักสูตร\newline
    \@thaiprogram\newline \@thaifaculty\ \ มหาวิทยาลัยมหิดล}%
  \par}
  \newpage
  % Examination committee
  {\fontsize{16pt}{18pt}\selectfont
  \@approvalheader
  \begin{center}\bfseries คณะกรรมการสอบ\@documentname\end{center}
  \vspace{-1.5ex}
  \begin{flushright}\bfseries ประธานคณะกรรมการ\end{flushright}
  \vspace{2ex}
  \@sigstart
  \@sigcell{\@thaicandidate,\newline ผู้วิจัย}%
  \@sigcell{\@chaircell}%
  \@sigcell{\@majoradvisorcell}%
  \@examcells
  \@sigfinish
  \vfill
  \@sigstart
  \@sigcell{\@gsdeancell\newline \@gsdeanrole\newline
    บัณฑิตวิทยาลัย\ \ มหาวิทยาลัยมหิดล}%
  \@sigcell{\@facultydeancell\newline \@facultydeanrole\newline
    \@thaifaculty\ \ มหาวิทยาลัยมหิดล}%
  \par}
  \restoregeometry
  \global\let\maketitle\relax
}

% ============================================================
% Front matter
% ============================================================

\newcommand{\acknowledgements}[1]{%
  \chapter*{กิตติกรรมประกาศ}
  \addcontentsline{toc}{chapter}{กิตติกรรมประกาศ}
  #1\par
  \vspace{\baselineskip}
  \begin{flushright}\bfseries\@thaicandidate\end{flushright}
}

% Keywords line: label, then keywords with a hanging indent
\newcommand{\@keywordline}[2]{%
  \par\vspace{\baselineskip}\noindent
  \makebox[25mm][l]{#1}\parbox[t]{\dimexpr\textwidth-25mm}{\raggedright #2}\par}

\newcommand{\thaiabstract}[1]{%
  \clearpage
  \phantomsection
  \addcontentsline{toc}{chapter}{บทคัดย่อภาษาไทย}
  \noindent{\bfseries\@thaititle\par}
  \vspace{\baselineskip}\noindent
  \@thaicandidate\ \ \@candidatenumber\par
  \vspace{\baselineskip}\noindent
  \@thaidegreeabbr\ (\@thaisubject)\par
  \vspace{\baselineskip}\noindent
  คณะกรรมการที่ปรึกษา\@documentname: \@thaimajor\@thaicommittee\par
  \vspace{\baselineskip}
  \begin{center}บทคัดย่อ\end{center}
  #1
  \@keywordline{คำสำคัญ:}{\@thaikeywords}
  \vspace{\baselineskip}\noindent
  \pageref{biography} หน้า\par
}

\renewcommand{\abstract}[1]{%
  \clearpage
  \phantomsection
  \addcontentsline{toc}{chapter}{บทคัดย่อภาษาอังกฤษ}
  \noindent{\bfseries\MakeUppercase{\@title}\par}
  \vspace{\baselineskip}\noindent
  \MakeUppercase{\@candidate}\ \ \@candidatenumber\par
  \vspace{\baselineskip}\noindent
  \@degree\ (\MakeUppercase{\@subject})\par
  \vspace{\baselineskip}\noindent
  \@documentnameen\ ADVISORY COMMITTEE: \@enmajor\@encommittee\par
  \vspace{\baselineskip}
  \begin{center}ABSTRACT\end{center}
  #1
  \@keywordline{KEYWORDS:}{\MakeUppercase{\@keywords}}
  \vspace{\baselineskip}\noindent
  \pageref{biography} pages\par
}

% ============================================================
% Chapters and sections
% ============================================================

\renewcommand{\chaptername}{บทที่}
\renewcommand{\appendixname}{ภาคผนวก}
\renewcommand{\contentsname}{สารบัญ}
\renewcommand{\listtablename}{สารบัญตาราง}
\renewcommand{\listfigurename}{สารบัญรูปภาพ}
\renewcommand{\bibname}{รายการอ้างอิง}
\renewcommand{\tablename}{ตารางที่}
\renewcommand{\figurename}{รูปที่}
\newcommand{\abbreviationsname}{คำอธิบายสัญลักษณ์/คำย่อ}
\newcommand{\biographyname}{ประวัติผู้วิจัย}

\newif\if@inappendix
\def\@chapter[#1]#2{%
  \ifnum\c@chapter=\z@\if@inappendix\else\pagenumbering{arabic}\fi\fi
  \refstepcounter{chapter}%
  \typeout{\@chapapp\space\thechapter.}%
  \addcontentsline{toc}{chapter}{%
    \if@inappendix\hspace*{1.5em}\fi
    \protect\numberline{\@chapapp\ \thechapter}#1}%
  \chaptermark{#1}%
  \addtocontents{lof}{\protect\addvspace{6\p@}}%
  \addtocontents{lot}{\protect\addvspace{6\p@}}%
  \@makechapterhead{#2}\@afterheading}

\def\@makechapterhead#1{%
  \vspace*{\baselineskip}%
  {\centering\normalfont\large\bfseries
   \@chapapp\ \thechapter\par\nobreak
   #1\par\nobreak}%
  \vskip 2\baselineskip}

\def\@makeschapterhead#1{%
  \vspace*{\baselineskip}%
  {\centering\normalfont\large\bfseries #1\par\nobreak}%
  \vskip 1.5\baselineskip}

\renewcommand\section{\@startsection{section}{1}{\z@}%
  {-\baselineskip}{0.8\baselineskip}{\normalfont\large\bfseries\raggedright}}
\renewcommand\subsection{\@startsection{subsection}{2}{20mm}%
  {-\baselineskip}{1sp}{\normalfont\normalsize\bfseries\raggedright}}
\renewcommand\subsubsection{\@startsection{subsubsection}{3}{40mm}%
  {1sp}{1sp}{\normalfont\normalsize\raggedright}}
\setcounter{secnumdepth}{3}
\def\@seccntformat#1{\csname the#1\endcsname\hspace{0.5em}}

% Indent the first paragraph after a heading as well
\let\@afterindentfalse\@afterindenttrue
\@afterindenttrue

% ============================================================
% Table of contents, lists
% ============================================================

\setcounter{tocdepth}{0}
\renewcommand{\@dotsep}{10000}
\renewcommand{\@pnumwidth}{2em}
\renewcommand{\@tocrmarg}{3em plus1fil}

\renewcommand*\l@chapter[2]{%
  \ifnum\c@tocdepth>\m@ne
    \addpenalty{-\@highpenalty}%
    \setlength\@tempdima{18mm}%
    \begingroup
      \parindent\z@ \rightskip\@tocrmarg \parfillskip -\rightskip
      \leavevmode\large\bfseries
      \def\numberline##1{##1\ }%
      \advance\leftskip\@tempdima \hskip -\leftskip
      #1\nobreak\hfil\nobreak\hb@xt@\@pnumwidth{\hss #2}\par
    \endgroup
  \fi}
% level 0 so that entries show with tocdepth 0
\renewcommand*\l@figure{\@dottedtocline{0}{0em}{3em}}
\let\l@table\l@figure

% Lists that run onto more pages repeat their heading with (ต่อ).
\newlength{\@topskipsave}
\setlength{\@topskipsave}{\topskip}
\newcommand{\@listheadcont}{}
\newcommand{\@listcolumn}{}
\def\ps@listcontinued{%
  \let\@mkboth\@gobbletwo
  \topskip 30mm
  \def\@oddhead{\parbox[t]{\textwidth}{\hfill\thepage\\[6mm]
    \centering\large\bfseries\@listheadcont\\[4mm]
    \normalsize\@listcolumn}}%
  \let\@evenhead\@oddhead
  \let\@oddfoot\@empty\let\@evenfoot\@empty}

\newcommand{\@mulist}[4]{% #1 title, #2 column header, #3 file, #4 add to toc
  \chapter*{#1}%
  \ifx\relax#4\relax\else\addcontentsline{toc}{chapter}{#1}\fi
  \def\@listheadcont{#1 (ต่อ)}%
  \def\@listcolumn{\large\bfseries #2\hfill หน้า}%
  \noindent{\@listcolumn}\par
  \pagestyle{listcontinued}%
  \thispagestyle{muthesis}%
  \@starttoc{#3}%
  \clearpage
  \pagestyle{muthesis}\global\topskip\@topskipsave}

\renewcommand\tableofcontents{\@mulist{\contentsname}{}{toc}{}}
\renewcommand\listoftables{\@mulist{\listtablename}{ตาราง}{lot}{x}}
\renewcommand\listoffigures{\@mulist{\listfigurename}{รูปภาพ}{lof}{x}}

\newcommand{\listofabbreviations}[1]{%
  \chapter*{\abbreviationsname}
  \addcontentsline{toc}{chapter}{\abbreviationsname}
  #1}

% ============================================================
% Appendix, references, biography
% ============================================================

\renewcommand\appendix{%
  \clearpage
  \phantomsection
  \addcontentsline{toc}{chapter}{ภาคผนวก}%
  \@inappendixtrue
  \setcounter{chapter}{0}%
  \setcounter{section}{0}%
  \gdef\@chapapp{\appendixname}%
  \gdef\thechapter{\@thaialph\c@chapter}}

\renewenvironment{thebibliography}[1]{%
  \chapter*{\bibname}%
  \addcontentsline{toc}{chapter}{\bibname}%
  \list{\@biblabel{\@arabic\c@enumiv}}%
    {\settowidth\labelwidth{\@biblabel{#1}}%
     \leftmargin\labelwidth \advance\leftmargin\labelsep
     \@openbib@code
     \usecounter{enumiv}%
     \let\p@enumiv\@empty
     \renewcommand\theenumiv{\@arabic\c@enumiv}}%
  \sloppy\clubpenalty4000\@clubpenalty\clubpenalty\widowpenalty4000%
  \sfcode`\.\@m}
  {\def\@noitemerr{\@latex@warning{Empty `thebibliography' environment}}%
   \endlist}

% natbib replaces thebibliography; give its heading the same treatment.
\AtBeginDocument{\@ifpackageloaded{natbib}{%
  \renewcommand\bibsection{\chapter*{\bibname}%
    \addcontentsline{toc}{chapter}{\bibname}}}{}}

\newcommand{\@biorow}[2]{{\large\bfseries #1} & #2 \\[1ex]}
\newcommand{\biography}{%
  \@inappendixfalse
  \chapter*{\biographyname}
  \addcontentsline{toc}{chapter}{\biographyname}
  \label{biography}%
  \noindent
  \begin{tabular}{@{}p{62mm}@{}p{\dimexpr\textwidth-62mm}@{}}
  \@biorow{ชื่อ-สกุล}{\@thaicandidate}
  \@biorow{วัน เดือน ปีเกิด}{\@dateofbirth}
  \@biorow{สถานที่เกิด}{\@placeofbirth}
  \@biorow{วุฒิการศึกษา}{\@education}
  \@biorow{ทุนการศึกษา/ทุนวิจัย/รางวัลที่ได้}{\@scholarship}
  \@biorow{อีเมล}{\@email}
  \@biorow{การเผยแพร่ผลงานทางวิชาการ}{\@publications}
  \end{tabular}
}

% ============================================================
% Captions and hyperlinks
% ============================================================

\long\def\@makecaption#1#2{%
  \vskip\abovecaptionskip
  \sbox\@tempboxa{{\bfseries #1}\ \ #2}%
  \ifdim \wd\@tempboxa >\hsize
    {\bfseries #1}\ \ #2\par
  \else
    \global\@minipagefalse
    \hb@xt@\hsize{\hfil\box\@tempboxa\hfil}%
  \fi
  \vskip\belowcaptionskip}

\AtBeginDocument{\pagenumbering{thaialph}}

\RequirePackage[hidelinks,bookmarks]{hyperref}
