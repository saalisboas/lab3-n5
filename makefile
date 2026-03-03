.PHONY: clean show

show: sintese/n05-exp1-ativ1.pdf
	open sintese/n05-exp1-ativ1.pdf

sintese/n05-exp1-ativ1.pdf: sintese/n05-exp1-ativ1.tex figuras/ textos-padrao/intro.tex
	tectonic -X compile sintese/n05-exp1-ativ1.tex

textos-padrao/intro.tex:
	git checkout main -- textos-padrao/intro.tex

clean:
	rm -rf sintese/*.pdf textos-padrao/intro.tex
