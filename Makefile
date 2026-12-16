SHELL := /bin/bash
PDFLATEX ?= pdflatex
TEXFLAGS ?= -halt-on-error -interaction=nonstopmode -file-line-error
DOC := sobCV.tex
DOC_SV := sobCV_sv.tex
CLASS := sobCV.cls
OUTDIR := output
COVER_LETTER_DIR := cover_letters
LETTER_DIR := letters
LETTER_TEMPLATE := cover_letter_template.tex

COVER_LETTERS := $(wildcard $(LETTER_DIR)/*.tex)

.PHONY: all check-tools letter watch clean

all: check-tools
	mkdir -p "$(OUTDIR)" "$(COVER_LETTER_DIR)"

	# === Compile CVs ===
	"$(PDFLATEX)" $(TEXFLAGS) -output-directory "$(OUTDIR)" "$(DOC)"
	cp "$(OUTDIR)/sobCV.pdf" "Staffan Bjornson CV.pdf"

	"$(PDFLATEX)" $(TEXFLAGS) -output-directory "$(OUTDIR)" "$(DOC_SV)"
	cp "$(OUTDIR)/sobCV_sv.pdf" "Staffan Bjornson CV_se.pdf"

	# Compile and rename all letters/*.tex files
	@for file in $(COVER_LETTERS); do \
		[ -f "$$file" ] || continue; \
		name=$${file#$(LETTER_DIR)/}; \
		name=$${name%.tex}; \
		"$(PDFLATEX)" $(TEXFLAGS) -output-directory "$(OUTDIR)" "$$file" || exit $$?; \
		cp "$(OUTDIR)/$$name.pdf" "$(COVER_LETTER_DIR)/Staffan Bjornson CL - $$name.pdf"; \
	done

letter:
	@test -n "$(strip $(COMPANY))" || { \
		echo 'Usage: make letter COMPANY="Company Name"'; \
		exit 2; \
	}
	@mkdir -p "$(LETTER_DIR)"
	@company="$(COMPANY)"; \
	slug=$$(printf '%s' "$$company" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$$//'); \
	[ -n "$$slug" ] || { echo "Error: COMPANY must contain at least one letter or number."; exit 2; }; \
	target="$(LETTER_DIR)/$$slug.tex"; \
	[ ! -e "$$target" ] || { echo "Error: $$target already exists."; exit 1; }; \
	COMPANY_VALUE="$$company" awk '{ while ((position = index($$0, "COMPANY_NAME")) > 0) $$0 = substr($$0, 1, position - 1) ENVIRON["COMPANY_VALUE"] substr($$0, position + 12); print }' "$(LETTER_TEMPLATE)" > "$$target"; \
	echo "Created $$target"

check-tools:
	@command -v "$(PDFLATEX)" >/dev/null || { \
		echo "Error: TeX compiler '$(PDFLATEX)' was not found in PATH."; \
		echo "Set PDFLATEX=/path/to/pdflatex or install a TeX distribution."; \
		exit 127; \
	}

watch:  ## Recompile on updates to the source files
	@command -v inotifywait >/dev/null || { \
		echo "Error: inotifywait was not found. Install inotify-tools to use watch."; \
		exit 127; \
	}
	@while true; do inotifywait "$(DOC)" "$(DOC_SV)" "$(CLASS)" sobLetter.cls "$(LETTER_TEMPLATE)" Makefile "$(LETTER_DIR)" icons; sleep 0.01; $(MAKE) all; done

clean:  ## Clean output files
	cd "$(OUTDIR)" && rm -f *.aux *.log *.toc *.lof *.lot \
	       *.idx *.ind *.ilg *.out *.bbl *.blg *.brf \
		   *.dvi *.ps
