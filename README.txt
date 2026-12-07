CH1004 General Chemistry Laboratory Report
Class CC18, Group I

Open report.tex from the project directory. To build the PDF with MiKTeX
or TeX Live, run the following command twice for citations and bookmarks.

    pdflatex -no-shell-escape -halt-on-error report.tex

With latexmk installed, the equivalent one-command build is

    latexmk -pdf -no-shell-escape report.tex

The included LaTeX Workshop recipe uses latexmk and writes build files to
.latex-build. The report uses standard pdfLaTeX packages including Latin
Modern with T5 encoding, mhchem, siunitx, TikZ and PGFPlots. Each unit is
in chapters/, the manual citation is in refs/manual.tex, and the
institutional logo is loaded from graphics/hcmut.png.

Original template
Repository: https://github.com/hoang-himself/hcmut-report
Issues: https://github.com/hoang-himself/hcmut-report/issues
Commit: 350906b86be7adae1c953217029cbe12ad4f6ac5 refactor: update listings styles
