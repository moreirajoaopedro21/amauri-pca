.PHONY: run relatorio

run:
	pdflatex -interaction=nonstopmode -halt-on-error PCA.tex
	pdflatex -interaction=nonstopmode -halt-on-error PCA.tex
	pdflatex -interaction=nonstopmode -halt-on-error relatorio.tex
	pdflatex -interaction=nonstopmode -halt-on-error relatorio.tex
