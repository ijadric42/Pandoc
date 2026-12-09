##Putanje
PANDOC := $(HOME)/Uni/Templates/pandoc
TEMPLATES := 

CHAPTERS := header.yml book.md
PANDOC := pandoc 

OPTS_ALL := --toc--smart\
	--top-level-division=chapter

PDF_OPTS := $(OPTS_ALL)\
	--default-image-extension=pdf

DOCX_OPTS := $(OPTS_ALL)\
	--reference-doc=custom-reference.docx
	--template=default.openxml

all: book.pdf book.epub book.docx

book.pdf: $(CHAPTERS) Makefile $(PANDOC) $(PDF_OPTS) -o $@ $(CHAPTERS)
book.docx: $(CHAPTERS) Makefile $(PANDOC) $(DOCX_OPTS) -o $@ $(CHAPTERS)

clean: rm book.pdf book.epub book.docx
