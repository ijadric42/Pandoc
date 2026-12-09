CHAPTERS:=header.yml book.md
PANDOC:=pandoc

OPTS_ALL:=--toc--smart\
	--top-level-division=chapter

PDF_OPTS:=$(OPTS_ALL)\
	--default-image-extension=pdf

all: book.pdf book.epub book.docx

book.pdf:$(CHAPTERS) Makefile $(PANDOC) $(PDF_OPTS) -o $@ $(CHAPTERS)

book.docx:$(CHAPTERS) Makefile $(PANDOC) -o $@ $(CHAPTERS)


clean: rm book.pdf book.epub book.docx