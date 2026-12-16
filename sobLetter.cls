\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{sobLetter}[2026/12/16 Staffan Björnson cover letter class]
\LoadClass[11pt]{article}

\RequirePackage[paperwidth=210mm,paperheight=297mm,top=1cm,right=0.6cm,bottom=2.5cm,left=0.6cm]{geometry}
\RequirePackage[colorlinks=true]{hyperref}
\RequirePackage{tabularx}
\RequirePackage[utf8]{inputenc}
\RequirePackage[dvipsnames]{xcolor}
\RequirePackage{graphicx}
\RequirePackage{hyperxmp}
\RequirePackage{array}
\RequirePackage{multirow}
\RequirePackage{changepage}
\RequirePackage[none]{hyphenat}

% ============================================================================
% FONT
\RequirePackage[scaled=1]{carlito}
\renewcommand*{\familydefault}{\sfdefault}

% ============================================================================
% COLORS
\definecolor{highlight}{HTML}{0066cc}
\definecolor{descrete}{HTML}{808080}
\definecolor{darkGray}{rgb}{0.52,0.52,0.51}

% ============================================================================
% HEADER
\newcommand{\namecl}[2]{
    \vspace{2.5em}
    \centerline{\fontsize{30}{60}\selectfont {#1 \color{highlight}#2}}
}

\newcommand{\namecltitle}[1]{
    \vspace{0.5em}
    \centerline{\fontsize{10}{60}\selectfont {\color{darkGray}\MakeUppercase{#1}}}
}

\newcommand{\banner}[1]{
    \vspace{0.5em}
    \noindent\makebox[\textwidth][l]{%
        \hspace*{-\dimexpr\oddsidemargin+1in}%
        \includegraphics[width=\paperwidth]{icons/#1}%
    }
    \vspace{2em}
}

% ============================================================================
% CONTACT INFORMATION
\newcommand{\longcontact}[6]{
    \noindent\begin{tabularx}{\textwidth}{
        >{\raggedright\arraybackslash}X
        >{\raggedleft\arraybackslash}X}
        \textbf{#1} & Date: #4\\
        #2 & #5\\
        #3 & \changeurlcolor{highlight}\href{mailto:#6}{#6}\\
    \end{tabularx}
}

% ============================================================================
% COVER LETTER
\newcommand{\coverLetter}[1]{
    \vspace{2.5em}
    \noindent
    \begin{adjustwidth}{1.5cm}{1.5cm}
        \raggedright
        \setlength{\parskip}{0.5em}
        \setlength{\parindent}{0pt}
        #1
    \end{adjustwidth}
    \vspace{1em}
}

% ============================================================================
% FOOTER
\newcommand{\fotter}[1]{
    \vspace{2.5em}
    \noindent
    \centerline{#1}
}

% ============================================================================
% LINKS
\newcommand{\changeurlcolor}[1]{\hypersetup{urlcolor=#1}}
\newcommand{\sosialLink}[3]{
    \begin{tabular}{cl}
        \multirow{2}{*}{\includegraphics[width=26pt]{icons/#3}} & \textbf{#1}\tabularnewline
        & \small{\changeurlcolor{highlight}\href{http://#2}{#2}}\tabularnewline
    \end{tabular}
}
