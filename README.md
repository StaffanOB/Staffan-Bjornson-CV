# Staffan Björnson CV

This repository contains the English and Swedish versions of Staffan
Björnson's CV, together with a reusable cover-letter template.

## Repository structure

- `sobCV.tex` - English CV source
- `sobCV_sv.tex` - Swedish CV source
- `sobCV.cls` - CV document class
- `sobLetter.cls` - cover-letter document class
- `cover_letter_template.tex` - tracked template for new applications
- `letters/` - local, Git-ignored cover-letter drafts
- `cover_letters/` - local, Git-ignored generated cover-letter PDFs
- `output/` - local LaTeX build files and PDFs

The root-level CV PDFs are published artifacts. The source documents use
`sobCV.cls`, while cover letters use `sobLetter.cls` for the same typography,
colors, spacing, contact information, and social links.

## Creating a cover-letter draft

Create a draft by passing the company name to `make`:

```bash
make letter COMPANY="Company Name"
```

This creates a file such as `letters/company-name.tex`. Rewrite that file for
the specific job application. Drafts are intentionally ignored by Git. Since
the drafts are LaTeX files, escape special characters in the text, for example
write `\&` instead of `&`.

## Building

Install a TeX Live distribution, then build both CVs and all existing cover
letters:

```bash
make
```

The CV PDFs are copied to the repository root. Cover-letter PDFs are written
to `cover_letters/` with names such as
`Staffan Bjornson CL - company-name.pdf`.

To use a specific compiler:

```bash
PDFLATEX=/path/to/pdflatex make
```

To clean LaTeX auxiliary files:

```bash
make clean
```

To rebuild automatically when source files change:

```bash
make watch
```

## Dependencies

On Ubuntu/Debian, install the LaTeX packages used by the classes:

```bash
sudo apt install texlive-latex-recommended texlive-latex-extra texlive-fonts-extra
```

`make watch` additionally requires `inotifywait` from `inotify-tools`.
