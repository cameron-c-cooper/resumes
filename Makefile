LATEX = pdflatex
FLAGS = -interaction=nonstopmode -halt-on-error -output-directory=pdfs

SRC_DIR = src
PDF_DIR = pdfs

TEX_FILES = $(wildcard $(SRC_DIR)/*.tex)
PDF_FILES = $(patsubst $(SRC_DIR)/%.tex, $(PDF_DIR)/%.pdf, $(TEX_FILES))
AUX_FILES = $(patsubst $(PDF_DIR)/%.pdf, $(PDF_DIR)/%.aux, $(PDF_FILES))
LOG_FILES = $(patsubst $(PDF_DIR)/%.pdf, $(PDF_DIR)/%.log, $(PDF_FILES))
OUT_FILES = $(patsubst $(PDF_DIR)/%.pdf, $(PDF_DIR)/%.out, $(PDF_FILES))

all: $(PDF_FILES) artifact-removal

artifact-removal:
	-@rm $(LOG_FILES)
	-@rm $(OUT_FILES)
	-@rm $(AUX_FILES)

$(PDF_DIR)/%.pdf: $(SRC_DIR)/%.tex | $(PDF_DIR)
	$(LATEX) $(FLAGS) $<
	# TOC resolve
	# $(LATEX) $(FLAGS) $< 

$(PDF_DIR):
	mkdir -p $(PDF_DIR)

clean:
	rm -rf $(PDF_DIR)/*

.PHONY: all clean
