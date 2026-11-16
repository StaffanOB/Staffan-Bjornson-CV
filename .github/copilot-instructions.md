# Copilot instructions

## Project overview

This repository is a LaTeX CV and cover-letter project. The two main documents,
`sobCV.tex` and `sobCV_sv.tex`, contain the English and Swedish CV content and
both use the shared `sobCV.cls` document class for layout, typography, colors,
lists, experience entries, skills, and links. Images are referenced from
`icons/`, including the banner and social-link icons.

The root-level PDFs are the published CV artifacts. LaTeX auxiliary files are
written to `output/`; optional cover letters are generated from files matching
`sobCL_*.tex` and copied to `cover_letters/`. These generated directories and
auxiliary files are ignored by Git, while the root PDFs are tracked.

## Build, test, and lint

Install a TeX Live distribution with the packages listed in `README.md`
(`texlive-latex-recommended`, `texlive-latex-extra`, and
`texlive-fonts-extra`; the CI workflow installs a broader set).

- Build both CVs and any `sobCL_*.tex` cover letters:
  `make`
- Build with a specific compiler:
  `PDFLATEX=/path/to/pdflatex make`
- Build only one CV manually:
  `mkdir -p output && pdflatex -halt-on-error -interaction=nonstopmode -file-line-error -output-directory output sobCV.tex`
  (use `sobCV_sv.tex` for Swedish).
- Clean generated LaTeX auxiliary files:
  `make clean`
- Rebuild automatically when source files change:
  `make watch` (requires `inotifywait` from `inotify-tools`).

There is no automated unit-test or lint suite. A successful LaTeX compilation
is the validation for content and layout changes. Inspect the generated PDF
when changing layout, images, page breaks, or text density.

## Editing conventions

- Keep English and Swedish content changes synchronized where the same CV
  section exists; the documents are maintained as separate source files, not
  translated automatically.
- Put reusable layout or formatting behavior in `sobCV.cls`; keep personal
  content, dates, experience, courses, skills, and links in the relevant
  `.tex` document.
- Most list-style macro arguments are comma-separated and are split by
  `\sobcvCsvList`. Protect a comma that belongs inside one item with braces,
  e.g. `{Planning, analysis and testing}`.
- Preserve the existing `\experiencenode` argument structure and the paired
  `{Tasks}`/job-details/tool-list blocks when adding or editing experience.
- Image paths are resolved relative to the class conventions under `icons/`;
  use the existing `\banner{...}` and `\sosialLink{...}{...}{...}` interfaces
  rather than embedding image or link layout directly in the CV documents.
- Cover-letter source files must be named `sobCL_*.tex` to be included by
  `make`; the checked-in `sobCL_template.tex.tmp` is a reference template and
  is not compiled by the wildcard.

## Automation

`.github/workflows/publish-latex.yml` runs on pushes to `main` and manual
dispatch. It installs LaTeX, compiles the English `sobCV.tex`, creates the
published PDF and a ZIP archive, and creates a GitHub release with the
generated assets. The workflow is separate from the Makefile and currently
does not build the Swedish CV or cover letters.
