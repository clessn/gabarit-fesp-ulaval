%
% This file is copyright (C) 2003 Sam Noble. It may be modified so long
% as my name is not removed and the modifier adds his name to the file.
% Redistribution permitted.
%
% 27 Jan 2004	Sam Noble	Removed tocbibind dependency.
% 04 Dec 2001 	Sam Noble	Class file
% 03 Sep 1995	David Perkinson	Title Page
% Acknowledgements Page, David Perkinson & Sam Noble
% May 2005 Patrick Carlisle Table of contents chapter definition
% 2004-2005 Ben Salzberg (BTS) a variety of tweaks here and in the template
% 2015 Chester Ismay (CII) modified to create R Markdown template
% 2022 Judith Bourque modified for Université Laval template
%
% Oddities:
%
%   We *ASSUME* that any time \cleardoublepage is called
%  we actually want a blank back side with NO page number/heading
%
%   Minor bug -- seems to be a more general LaTeX thing:
%  If you use \frontmatter \mainmatter without any chapters inbetween
%  be prepared to have the page numbering messed up. Not a big deal,
%  but I'm not sure how to fix it.
%
%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ulaval}[2022/10/12 Université Laval Thesis Class]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ProcessOptions\relax
\LoadClass[openany]{book}
\RequirePackage{fancyhdr}
% Added by CII to produce nice looking code in BeginVerbatimEnvironment
\RequirePackage{fancyvrb}

% To set space for Remerciements section
\usepackage{setspace}

% Added by CII
\usepackage{ifxetex,ifluatex}
\usepackage{fixltx2e} % provides \textsubscript
\ifnum 0\ifxetex 1\fi\ifluatex 1\fi=0 % if pdftex
  \usepackage[T1]{fontenc}
  \usepackage[utf8]{inputenc}
\else % if luatex or xelatex
  \ifxetex
    % \usepackahe{amsmath}
    % \usepackage{mathspec}
    \usepackage{xltxtra,xunicode}
  \else
    \usepackage{fontspec}
  \fi
  \defaultfontfeatures{Mapping=tex-text,Scale=MatchLowercase}
  \newcommand{\euro}{€}
\fi
% use upquote if available, for straight quotes in verbatim environments
\IfFileExists{upquote.sty}{\usepackage{upquote}}{}
% use microtype if available
\IfFileExists{microtype.sty}{%
\usepackage{microtype}
\UseMicrotypeSet[protrusion]{basicmath} % disable protrusion for tt fonts
}{}
\usepackage{color}
%\newcommand{\VerbBar}{|}
%\newcommand{\VERB}{\Verb[commandchars=\\\{\}]}
\DefineVerbatimEnvironment{verbatim}{Verbatim}{xleftmargin=-1em}
\DefineVerbatimEnvironment{Highlighting}{Verbatim}{commandchars=\\\{\}}
% Add ',fontsize=\small' for more characters per line
\usepackage{framed}
\definecolor{shadecolor}{RGB}{248,248,248}
% \newenvironment{Shaded}{\begin{snugshade}}{\end{snugshade}}
% \newcommand{\KeywordTok}[1]{\textcolor[rgb]{0.13,0.29,0.53}{\textbf{{#1}}}}
% \newcommand{\DataTypeTok}[1]{\textcolor[rgb]{0.13,0.29,0.53}{{#1}}}
% \newcommand{\DecValTok}[1]{\textcolor[rgb]{0.00,0.00,0.81}{{#1}}}
% \newcommand{\BaseNTok}[1]{\textcolor[rgb]{0.00,0.00,0.81}{{#1}}}
% \newcommand{\FloatTok}[1]{\textcolor[rgb]{0.00,0.00,0.81}{{#1}}}
% \newcommand{\ConstantTok}[1]{\textcolor[rgb]{0.00,0.00,0.00}{{#1}}}
% \newcommand{\CharTok}[1]{\textcolor[rgb]{0.31,0.60,0.02}{{#1}}}
% \newcommand{\SpecialCharTok}[1]{\textcolor[rgb]{0.00,0.00,0.00}{{#1}}}
% \newcommand{\StringTok}[1]{\textcolor[rgb]{0.31,0.60,0.02}{{#1}}}
% \newcommand{\VerbatimStringTok}[1]{\textcolor[rgb]{0.31,0.60,0.02}{{#1}}}
% \newcommand{\SpecialStringTok}[1]{\textcolor[rgb]{0.31,0.60,0.02}{{#1}}}
% \newcommand{\ImportTok}[1]{{#1}}
% \newcommand{\CommentTok}[1]{\textcolor[rgb]{0.56,0.35,0.01}{\textit{{#1}}}}
% \newcommand{\DocumentationTok}[1]{\textcolor[rgb]{0.56,0.35,0.01}{\textbf{\textit{{#1}}}}}
% \newcommand{\AnnotationTok}[1]{\textcolor[rgb]{0.56,0.35,0.01}{\textbf{\textit{{#1}}}}}
% \newcommand{\CommentVarTok}[1]{\textcolor[rgb]{0.56,0.35,0.01}{\textbf{\textit{{#1}}}}}
% \newcommand{\OtherTok}[1]{\textcolor[rgb]{0.56,0.35,0.01}{{#1}}}
% \newcommand{\FunctionTok}[1]{\textcolor[rgb]{0.00,0.00,0.00}{{#1}}}
% \newcommand{\VariableTok}[1]{\textcolor[rgb]{0.00,0.00,0.00}{{#1}}}
% \newcommand{\ControlFlowTok}[1]{\textcolor[rgb]{0.13,0.29,0.53}{\textbf{{#1}}}}
% \newcommand{\OperatorTok}[1]{\textcolor[rgb]{0.81,0.36,0.00}{\textbf{{#1}}}}
% \newcommand{\BuiltInTok}[1]{{#1}}
% \newcommand{\ExtensionTok}[1]{{#1}}
% \newcommand{\PreprocessorTok}[1]{\textcolor[rgb]{0.56,0.35,0.01}{\textit{{#1}}}}
% \newcommand{\AttributeTok}[1]{\textcolor[rgb]{0.77,0.63,0.00}{{#1}}}
% \newcommand{\RegionMarkerTok}[1]{{#1}}
% \newcommand{\InformationTok}[1]{\textcolor[rgb]{0.56,0.35,0.01}{\textbf{\textit{{#1}}}}}
% \newcommand{\WarningTok}[1]{\textcolor[rgb]{0.56,0.35,0.01}{\textbf{\textit{{#1}}}}}
% \newcommand{\AlertTok}[1]{\textcolor[rgb]{0.94,0.16,0.16}{{#1}}}
% \newcommand{\ErrorTok}[1]{\textcolor[rgb]{0.64,0.00,0.00}{\textbf{{#1}}}}
% \newcommand{\NormalTok}[1]{{#1}}

\setlength{\emergencystretch}{3em}  % prevent overfull lines
\providecommand{\tightlist}{%
  \setlength{\itemsep}{0pt}\setlength{\parskip}{0pt}}
% End of CII add

% This gives us rules below the headers
\AtBeginDocument{%
  \fancyhf{}
  \fancyfoot[CE,CO]{\thepage} % For page numbering
  \renewcommand{\headrulewidth}{0pt} % remove lines as well
  \renewcommand{\footrulewidth}{0pt}
%  \fancyhead[RE]{\slshape \leftmark}
%  \fancyhead[LO]{\slshape \rightmark}
%	The above makes your headers in all caps. If you would like different headers, choose one of the following options (be sure to remove the % symbol from both the right and left headers):
	 % \fancyhead[RE]{\slshape \nouppercase \leftmark} % This makes the headers on the RIGHT side pages be italic and use lowercase With Capitals When Specified.
	% \fancyhead[LO]{\slshape \nouppercase \rightmark} % This does the same thing to the LEFT side pages
%	or
%	\fancyhead[RE]{\scshape \leftmark} % The RIGHT headers will be in small caps.
%	\fancyhead[LO]{\scshape \rightmark} %  And so will the LEFT headers
  \pagestyle{fancy}

% Psych majors: You do not need the following six lines, as it conflicts with apacite, so comment them out.
  \let\oldthebibliography=\thebibliography
  \let\endoldthebibliography=\endthebibliography
  \renewenvironment{thebibliography}[1]{
    \oldthebibliography{#1}
    \addcontentsline{toc}{chapter}{\bibname}
  }{\endoldthebibliography}
 %%%%%% end of things for psych majors to comment out

  \let\oldtheindex=\theindex
  \let\endoldtheindex=\endtheindex
  \renewenvironment{theindex}{
    \oldtheindex
    \addcontentsline{toc}{chapter}{\indexname}
  }{\endoldtheindex}
}

% Pages blanches et impression recto verso
%
% Par défaut, aucune page blanche (FESP : pages blanches à éviter, pour la lecture
% à l'écran). C'est la version à déposer.
%
% Avec « rectoverso: true » dans index.Rmd, chaque grande partie (résumé, table des
% matières, introduction, chapitres, conclusion, bibliographie) commence sur une page
% de droite, au prix de pages blanches sans numéro : pour une copie imprimée recto verso.
%
% La page de droite se décide sur le nombre de pages réellement sorties, pas sur le
% numéro de page : les deux pages de titre décalent la numérotation d'une unité, et le
% \cleardoublepage de book.cls plaçait l'introduction sur une page de gauche.
\newif\ifUL@rectoverso
\newcommand{\rectoverso}{\UL@rectoversotrue}
\RequirePackage{atbegshi}
\newcount\UL@pagessorties
\AtBeginShipout{\global\advance\UL@pagessorties\@ne}
\newcommand{\UL@pagededroite}{%
  \clearpage
  \ifUL@rectoverso
    \ifodd\UL@pagessorties
      \hbox{}\thispagestyle{empty}\newpage
    \fi
  \fi}
\renewcommand\frontmatter{\UL@pagededroite\@mainmatterfalse\pagenumbering{roman}}
\renewcommand\mainmatter{\UL@pagededroite\@mainmattertrue\pagenumbering{arabic}}
\let\UL@chapitre\chapter
\renewcommand\chapter{\UL@pagededroite\UL@chapitre}

% Stolen from book.cls and modified
\let\RToldchapter\chapter
% \renewcommand{\chapter}{\if@openright\RTcleardoublepage
% 		    \else\clearpage\fi
% 		    \thispagestyle{fancyplain}%
% 		    \global\@topnum\z@
% 		    \@afterindentfalse
% 		    \secdef\@chapter\@schapter}

% Stolen from book.cls PBC 5/12/05
% Using this to actually show "Chapter 1" in TOC instead of "1"
\def\@chapter[#1]#2{\ifnum \c@secnumdepth >\m@ne
                       \if@mainmatter
                         \refstepcounter{chapter}%
                         \typeout{\@chapapp\space\thechapter.}%
                         \addcontentsline{toc}{chapter}%
                         {\@chapapp\space\thechapter:\space#1}%
                       \else
                         \addcontentsline{toc}{chapter}{#1}%
                       \fi
                    \else
                      \addcontentsline{toc}{chapter}{#1}%
                    \fi
                    \chaptermark{#1}%
                    \addtocontents{lof}{\protect\addvspace{10\p@}}%
                    \addtocontents{lot}{\protect\addvspace{10\p@}}%
                    \if@twocolumn
                      \@topnewpage[\@makechapterhead{#2}]%
                    \else
                      \@makechapterhead{#2}%
                      \@afterheading
                    \fi}

% \newcommand{\RTcleardoublepage}{
% 	\clearpage\if@twoside \ifodd\c@page\else
% 	\thispagestyle{empty}\hbox{}\newpage
% 	\if@twocolumn\hbox{}\newpage\fi\fi\fi}
%
% \let\RToldcleardoublepage\cleardoublepage
% \renewcommand{\cleardoublepage}{\RTcleardoublepage}

% adjust margins for FESP requirements (30mm left/right, 25mm top/bottom)
% Based on official FESP guidelines: https://www.fesp.ulaval.ca/en/masters-and-doctoral-theses/presentation-guidelines
\setlength{\oddsidemargin}{30mm}
\addtolength{\oddsidemargin}{-1in} % compensate for LaTeX's 1in offset
\setlength{\evensidemargin}{30mm}
\addtolength{\evensidemargin}{-1in} % compensate for LaTeX's 1in offset
\setlength{\textwidth}{\paperwidth}
\addtolength{\textwidth}{-60mm} % 30mm left + 30mm right
\setlength{\topmargin}{25mm}
\addtolength{\topmargin}{-1in} % compensate for LaTeX's 1in offset
\addtolength{\topmargin}{-\headheight}
\addtolength{\topmargin}{-\headsep}
\setlength{\textheight}{\paperheight}
\addtolength{\textheight}{-50mm} % 25mm top + 25mm bottom
% Numéro de page à 10 mm du bord inférieur (FESP) : 25 mm de marge moins 15 mm
\setlength{\footskip}{15mm}

%\setlength{\oddsidemargin}{.6in}
%\setlength{\evensidemargin}{0in}
%\setlength{\textwidth}{5.9in}
%\setlength\topmargin{0in}
%\addtolength\headheight{2.5pt}
%\addtolength\topmargin{-\headheight}
%\addtolength\topmargin{-\headsep}
%\addtolength\textheight{1in}
%\addtolength\textheight{\headheight}
%\addtolength\textheight{\headsep}

\def\titre#1{\gdef \@titre{#1}}
\def\@titre{\@latex@warning@no@line{No \noexpand\titre given}}
\def\auteur#1{\gdef \@auteur{#1}}
\def\@auteur{\@latex@warning@no@line{No \noexpand\auteur given}}
\def\grade#1{\gdef \@grade{#1}}
\def\@grade{\@latex@warning@no@line{No \noexpand\grade given}}
\def\type#1{\gdef \@type{#1}}
\def\nomgrade#1{\gdef \@nomgrade{#1}}
\def\@nomgrade{Maître ès Arts}
\def\@diplome{\@latex@warning@no@line{No \noexpand\diplome given}}
\def\diplome#1{\gdef \@diplome{#1}}
\def\@type{\@latex@warning@no@line{No \noexpand\type given}}
\def\departement#1{\gdef \@departement{#1}}
\def\@departement{\@latex@warning@no@line{No \noexpand\departement given}}
\def\directeur#1{\gdef \@directeur{#1}}
\def\@directeur{\@latex@warning@no@line{No \noexpand\directeur given}}
\def\direction#1{\gdef \@direction{#1}}
\def\@direction{\@latex@warning@no@line{No \noexpand\direction given}}
\def\codirection#1{\gdef \@codirection{#1}}
\def\@codirection{\@latex@warning@no@line{No \noexpand\codirection given}}
\def\codirecteur#1{\gdef \@codirecteur{#1} \@codirecteurtrue}
\global\let\@codirecteur\@empty
\newif\if@codirecteur
\@codirecteurfalse

\renewcommand\l@chapter[2]{%
  \ifnum \c@tocdepth >\m@ne
    \addpenalty{-\@highpenalty}%
    \vskip 1.0em \@plus\p@
    \setlength\@tempdima{1.5em}%
    \begingroup
      \parindent \z@ \rightskip \@pnumwidth
      \parfillskip -\@pnumwidth
      \leavevmode \bfseries
      \advance\leftskip\@tempdima
      \hskip -\leftskip
      #1\nobreak\normalfont
      \leaders\hbox{$\m@th \mkern \@dotsep mu\hbox{.}\mkern \@dotsep mu$}\hfill
      \nobreak\hb@xt@\@pnumwidth{\bfseries \hss #2}\par
      \penalty\@highpenalty
    \endgroup
  \fi}

%%% Added by CII
\newenvironment{remerciements}{%
  \if@twocolumn
    \@restonecoltrue\onecolumn
  \else
    \@restonecolfalse
  \fi
  \chapter{Remerciements}
  \fontsize{12}{14}\selectfont
  \onehalfspacing
}{\clearpage \if@restonecol\twocolumn\fi}%

\newenvironment{preface}{%
  \if@twocolumn
    \@restonecoltrue\onecolumn
  \else
    \@restonecolfalse
  \fi
  \chapter*{Preface}
  \fontsize{12}{14}\selectfont
}{\clearpage \if@restonecol\twocolumn\fi}%

\newenvironment{avantpropos}{%
  \if@twocolumn
    \@restonecoltrue\onecolumn
  \else
    \@restonecolfalse
  \fi
  \chapter{Avant-propos}
  \fontsize{12}{14}\selectfont
}{\clearpage \if@restonecol\twocolumn\fi}%
% End of CII add

\newenvironment{abstract}{%
  \if@twocolumn
    \@restonecoltrue\onecolumn
  \else
    \@restonecolfalse
  \fi
  \chapter{Abstract}
  \fontsize{12}{14}\selectfont
}{\clearpage \if@restonecol\twocolumn\fi}%

\newenvironment{resume}{%
  \if@twocolumn
    \@restonecoltrue\onecolumn
  \else
    \@restonecolfalse
  \fi
  \chapter{Résumé}
  \fontsize{12}{14}\selectfont
}{\clearpage \if@restonecol\twocolumn\fi}%

\newenvironment{dedication}{%
  \if@twocolumn
    \@restonecoltrue\onecolumn
  \else
    \@restonecolfalse
  \fi
  \chapter*{Dedication}
  \fontsize{12}{14}\selectfont
}{\clearpage \if@restonecol\twocolumn\fi}%


\ifx\@pdfoutput\@undefined
  \newcommand{\RTpercent}{\@percentchar\space}
  \AtBeginDvi{\special{!\RTpercent Reed College LaTeX Thesis Class 2001/12/04 SN}}
  \AtBeginDvi{\special{rawpostscript \RTpercent Reed College LaTeX Thesis Class 2001/12/04 SN}}
\else
  \AtEndDocument{\pdfinfo{/Creator	(Reed College LaTeX Thesis Class 2001/12/04 SN)}}
\fi

% I hacked the title page to all be the same font size
% as requested by the library, BTS 2005

\renewcommand{\maketitle}{%
  {\pagestyle{empty}
  \fontsize{12}{14}\selectfont
  \begin{titlepage}
  \newpage
  \let\footnotesize\small
  \let\footnoterule\relax
  \let \footnote \thanks

  \baselineskip = 1.4\baselineskip
  \setbox0=\hbox{of the Requirements for the Degree}

  \begin{center}
    \setcounter{page}{1}
    \includegraphics[height=20mm,keepaspectratio=true]{figure/ul_p}
    \null\vfil
    {\fontsize{16}{14}\selectfont \textbf{\@titre}}
    \vfil
    \textbf{\@type} \\
    \vfil
    \textbf{\@auteur}
    \vfil
    \vfil
    \textbf{\@diplome{} en \@departement} \\
    \@nomgrade{} (\@grade) \\
    \vfil
    \vfil
    Québec, Canada \\
    \vfil
    \copyright \thinspace \@auteur, \the\year \\
  \end{center}\par
  \end{titlepage}

%% Second cover page
%% Using \clearpage instead of \cleardoublepage to avoid blank pages (FESP requirement)
   \clearpage
  {\fontsize{11}{11}
  \thispagestyle{empty}
  \null\vfil
  \centerline{\textbf{\@titre}}
  \vfil
  \centerline{\textbf{\@auteur}}
  \vfil
  \centerline{\textbf{\@type}}
  \vfil
  \centerline{Sous la direction de:}
  \centerline{\@directeur, \@direction{} de recherche}
  % \centerline{\@codirecteur, \@codirection{} de recherche}  ### Décommentez si vous avez une codirection
  \par\vfil\null}
   \clearpage
  }
}

% From JSS
% Added by CII
\renewcommand{\titre}[1]{\def\@titre{#1}}
%\newcommand{\Shorttitle}[1]{\def\@Shorttitle{#1}}
\newcommand{\Plainauthor}[1]{\def\@Plainauthor{#1}}
\newcommand{\Abstract}[1]{\def\@Abstract{#1}}
%\newcommand{\Keywords}[1]{\def\@Keywords{#1}}
%\newcommand{\Plainkeywords}[1]{\def\@Plainkeywords{#1}}
\newcommand{\Remerciements}[1]{\def\@Remerciements{#1}}
\newcommand{\Resume}[1]{\def\@Résumé{#1}}
\newcommand{\Dedication}[1]{\def\@Dedication{#1}}
\newcommand{\Preface}[1]{\def\@Preface{#1}}
% End of CII add
