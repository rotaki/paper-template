.DEFAULT_GOAL := pdf
.PHONY: pdf

pdf:
	docker run -i --rm --name latex -v "$$PWD":/usr/src/app -w /usr/src/app registry.gitlab.com/islandoftex/images/texlive:latest pdflatex --shell-escape main.tex
	-docker run -i --rm --name latex -v "$$PWD":/usr/src/app -w /usr/src/app registry.gitlab.com/islandoftex/images/texlive:latest bibtex main
	docker run -i --rm --name latex -v "$$PWD":/usr/src/app -w /usr/src/app registry.gitlab.com/islandoftex/images/texlive:latest pdflatex --shell-escape main.tex
	docker run -i --rm --name latex -v "$$PWD":/usr/src/app -w /usr/src/app registry.gitlab.com/islandoftex/images/texlive:latest pdflatex --shell-escape main.tex

vldb:
	docker run --rm registry.gitlab.com/islandoftex/images/texlive:latest updmap-sys --setoption pdftexDownloadBase14 true
	docker run --rm registry.gitlab.com/islandoftex/images/texlive:latest updmap-sys --setoption dvipsDownloadBase35 true

response:
	docker run -i --rm --name latex -v "$$PWD":/usr/src/app -w /usr/src/app registry.gitlab.com/islandoftex/images/texlive:latest pdflatex --shell-escape response.tex
	docker run -i --rm --name latex -v "$$PWD":/usr/src/app -w /usr/src/app registry.gitlab.com/islandoftex/images/texlive:latest bibtex response
	docker run -i --rm --name latex -v "$$PWD":/usr/src/app -w /usr/src/app registry.gitlab.com/islandoftex/images/texlive:latest pdflatex --shell-escape response.tex
	docker run -i --rm --name latex -v "$$PWD":/usr/src/app -w /usr/src/app registry.gitlab.com/islandoftex/images/texlive:latest pdflatex --shell-escape response.tex

clear: # remove all the temporary files
	rm -f *.aux *.bbl *.blg *.log *.out *.toc *.bcf *.xml *.run.xml *.synctex.gz