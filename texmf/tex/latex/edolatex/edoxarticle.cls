%% Copyright 2026 Benno Falkner
%%
%% This work may be distributed and/or modified under the
%% conditions of the LaTeX Project Public License, either
%% version 1.3 of this license or (at your option) any
%% later version.
%% The latest version of this license is in
%%   http://www.latex-project.org/lppl.txt
%%
%% This work has the LPPL maintenance status 'maintained'.
%% The Current Maintainer of this work is Benno Falkner.

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{edoxarticle}[2025/09/28 EDOX article class]

\DeclareOption{lang=ngerman}{%
  \PassOptionsToClass{lang=ngerman}{bfarticle}%
}

\ProcessOptions\relax

\LoadClass[nocopyright]{bfarticle}
\RequirePackage{edoxbase}
\automark{section}

\let\edo@oldsection\section
\RenewDocumentCommand{\section}{s m}{%
  \IfBooleanTF{#1}
    {\edo@oldsection*{#2}\markright{#2}}%
    {\edo@oldsection{#2}\markright{#2}}%
}

%\newcounter{exercise}[subsection]
%\newcounter{subexercise}[exercise]

\renewcommand*\theexercise{\thesubsection.\arabic{exercise}}