# source this file with "." in a shell

echo
echo WARNING - still requires one manual quit of first pdf/latex pass, use shift-x to quit, then fix latex
echo

PYT=python3

# warning - modifies notebooks!
${PYT} json-cleanup-for-pdf.py

# clean / remove _build dir ?

/Users/thuerey/Library/Python/3.9/bin/jupyter-book build .  --builder pdflatex

# manual?
#xelatex book

# unused fixup-latex.py

# for convenience, archive results in main dir
#mv book.pdf ../../pbfl-book-pdflatex.pdf
#tar czvf ../../pbdl-latex-for-arxiv.tar.gz *

