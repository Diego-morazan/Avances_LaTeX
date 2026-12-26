%%%% Se precisa de mora.sty para esta clase de archivo.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{morartcl}[2026/05/03 v1.0 Mor]

\newif\ifcasual
\newif\ifdark
\newif\ifcvm

\DeclareOption{casual}{\casualtrue}
\DeclareOption{dark}{\darktrue}
\DeclareOption{cvm}{\cvmtrue}

\def\tam{10pt}
\DeclareOption{9pt}{\def\tam{9pt}}
\DeclareOption{10pt}{\def\tam{10pt}}
\DeclareOption{11pt}{\def\tam{11pt}}
\DeclareOption{12pt}{\def\tam{12pt}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{scrartcl}}
\ProcessOptions\relax

\LoadClass[fontsize=\tam,letterpaper]{scrartcl}
\RequirePackage{mora}
\newgeometry{margin=2.5cm}

%%-- Título --%% 
\renewcommand{\maketitle}{%
	\vspace*{2.5em}
	\begin{center}
		{
			\tikz [line width=2pt, rounded corners]  \draw (0,0) -- (14,0); \\
			\vspace*{0.5em}
			\sff\huge\bfseries\@title \\
			\tikz [line width=2pt, rounded corners]  \draw (0,0) -- (14,0);  
			\par}
		\vspace{0.7em}
		{\sff\bf\Large\@author\par}
		\vspace{0.5em}
		{\sff\large\@date\par}
	\end{center}
	\vspace{1em}
}

\newcommand{\setupcft}[1]{%
	\setlength{\cftsecindent}{1em}
	\setlength{\cftsubsecindent}{3.5em}
	\setlength{\cftsecnumwidth}{1.5em}
	\setlength{\cftsubsecnumwidth}{2em}
	\renewcommand{\cftsecfont}{\normalfont\large\color{#1}}
	\renewcommand{\cftsubsecfont}{\normalfont\normalsize}
	\renewcommand{\cftsecpagefont}{\normalfont\normalsize\color{black}}
	\renewcommand{\cftsubsecpagefont}{\normalfont\small\color{black}}
}

\newcommand{\setupcounters}{%
	\renewcommand{\thesection}{\arabic{section}}
	\renewcommand{\thesubsubsection}{\thesubsection.\roman{subsubsection}}
}

%%-- casual --%% 
\ifcasual
\setupcft{AmatistaM}
\setlength{\parskip}{0pt}
\setlength{\parindent}{1.27cm} 
\setlist{leftmargin=1.27cm}
\setupcounters
\titleformat{\section}
	{\normalfont\Large\bfseries}
	{\makebox[0pt][l]{\color{AmatistaM}\LARGE\sffamily\selectfont\thesection}}
	{1.5em}{\sffamily\LARGE}
\titleformat{\subsection}
	{\bfseries\Large}{\color{AzulM}\sff\Large\S\thesubsection}
	{0.8em}{\sff\Large}
\titleformat{\subsubsection}
	{\bfseries\large}{\rojomcolor\large\sff\S\thesubsubsection}
	{0.8em}{\sff\large}
\titleformat{\paragraph}
	{\bfseries\large\sff}{}{0.8em}{\color{AmatistaM}}
	\preto{\section}{\thispagestyle{plain}}
	\fi

%%-- dark --%% 
\ifdark
\RequirePackage{pagecolor}
\RequirePackage{darkmode}
\setupcounters

\setlength{\cftsecindent}{1em}
\setlength{\cftsubsecindent}{3.5em}
\setlength{\cftsecnumwidth}{1.5em}
\setlength{\cftsubsecnumwidth}{2em}
\renewcommand{\cftsecfont}{\normalfont\large\color{darkazul}}
\renewcommand{\cftsubsecfont}{\normalfont\normalsize}
\renewcommand{\cftsecpagefont}{\normalfont\normalsize\color{white}}
\renewcommand{\cftsubsecpagefont}{\normalfont\small\color{white}}
\makeatletter
\renewcommand{\ps@plain}{%
	\renewcommand{\@oddfoot}{\hfil\color{white}\thepage\hfil}
	\renewcommand{\@evenfoot}{\hfil\color{white}\thepage\hfil}
}
\makeatother

\titleformat{\section}
{\normalfont\Large\bfseries}
{\makebox[0pt][l]{\LARGE\color{darkazul}\sffamily\selectfont\thesection}}
{1.5em}{\sffamily\LARGE}
\titleformat{\subsection}
{\bfseries\Large}
{\makebox[0pt][l]{\Large\color{darkrojo}\sffamily\selectfont\thesubsection}}
{1.5em}{\sffamily\Large\color{white}}
\titleformat{\subsubsection}
{\bfseries\large}{\large\sff\thesubsubsection}
{0.8em}{\sff}
\titleformat{\paragraph}
{\bfseries\large\sff}{}{0.8em}{\darkverde}
\fi

%%-- cvm --%% 
\ifcvm

\renewcommand{\maketitle}{%
	\vspace*{2.5em}
	\begin{center}
		{
			\tikz [line width=2pt, rounded corners]  \draw (0,0) -- (14,0); \\
			\sff\huge\bfseries\@title\par}
		\vspace{0.3em}
		{\sff\bf\LARGE\@subtitle \\
		\tikz [line width=2pt, rounded corners]  \draw (0,0) -- (14,0); \par 
		}
		\vspace{0.7em}
		{\sff\bf\Large\@author\par}
		\vspace{0.5em}
		{\sff\large\@date\par}
	\end{center}
	\vspace{1em}
}
\setupcft{AzulitoCVM}
\setupcounters
\titleformat{\section}
	{\normalfont\Large\bfseries}
	{\makebox[0pt][l]{\fontsize{34}{34}\color{AzulitoCVM}\sffamily\selectfont\thesection}}
	{3em}{\azulito\sffamily\Huge}
\titleformat{\subsection}
	{\bfseries\Large}{\color{AmarilloCVM}\sff\LARGE\S\thesubsection}
	{0.8em}{\sff}
\titleformat{\subsubsection}
	{\bfseries\large}{\rojito\large\sff\S\thesubsubsection}
	{0.8em}{\sff}
\titleformat{\paragraph}
	{\verdecito\bfseries\large\sff}{\arabic{paragraph.}}{0.8em}{}
	\preto{\section}{\thispagestyle{plain}}
\fi