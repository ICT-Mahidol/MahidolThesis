# Unofficial LaTeX Template for Mahidol University Graduate Studies

A LaTeX template for theses, thematic papers, and independent studies at the Faculty of Graduate Studies, Mahidol University. Updated for PR07284 (B.E. 2569 / 2026).

You can find the docx template here: https://drive.google.com/file/d/1j2AWLahZI-PndKpLTeODGEVJFQ5dKXZ7/view

## Which template should I use?

| Study Plan | Format | File |
|---|---|---|
| Thesis | Traditional (6 chapters) | `main-thesis-traditional.tex` |
| Thesis | Publication-based | `main-thesis-publication.tex` |
| Thematic Paper | Traditional | `main-thematic-traditional.tex` |
| Thematic Paper | Publication-based | `main-thematic-publication.tex` |
| Independent Study | Traditional | `main-independent-traditional.tex` |
| Independent Study | Publication-based | `main-independent-publication.tex` |

**Notes:**
- The 6-chapter structure (Introduction, Literature Review, Research Methodology, Results, Discussion, Conclusion and Recommendations) is mandatory only for Thesis Traditional Format.
- Thematic Paper and Independent Study follow the basic Traditional Format structure, but the number of chapters and level of detail are at the discretion of the advisor and examination committee.
- Publication-based Format requires at least one published or accepted publication. Publisher permission evidence must be included in the appendix.

## Thai programs (หลักสูตรภาษาไทย)

Thai programs can write the book in Thai or in English. Both need a Thai and an English abstract (PR07284, No. 4.1.1.4). Both must be compiled with **XeLaTeX**, which handles the Thai font and Thai line breaking.

### Thai-language book (รูปเล่มภาษาไทย)

| Study Plan | Format | File |
|---|---|---|
| วิทยานิพนธ์ (Thesis) | รูปแบบที่ 1 (Traditional) | `main-th-thesis-traditional.tex` |
| วิทยานิพนธ์ (Thesis) | รูปแบบที่ 2 (Publication-based) | `main-th-thesis-publication.tex` |
| สารนิพนธ์ (Thematic Paper) | รูปแบบที่ 1 (Traditional) | `main-th-thematic-traditional.tex` |
| สารนิพนธ์ (Thematic Paper) | รูปแบบที่ 2 (Publication-based) | `main-th-thematic-publication.tex` |
| การค้นคว้าอิสระ (Independent Study) | รูปแบบที่ 1 (Traditional) | `main-th-independent-traditional.tex` |
| การค้นคว้าอิสระ (Independent Study) | รูปแบบที่ 2 (Publication-based) | `main-th-independent-publication.tex` |

These use `muthesis2026-th.cls` and `preamble-th.tex` (edit the preamble first). The layout follows the official FGS template in `docx-template/Thai-program/2.รูปเล่มภาษาไทย/`: TH Sarabun New 16pt, headings 18pt bold, front matter numbered ก ข ค, Thai abstract before the English abstract, and ประวัติผู้วิจัย as the last page.

```bash
latexmk -xelatex main-th-thesis-traditional.tex
```

**Font.** The class uses TH Sarabun New. If it is not installed on your system, the class loads it from the `fonts/` folder in this template. When you upload the template to Overleaf, keep the `fonts/` folder next to the main file with the four files unchanged. If neither is available, the class falls back to Laksaman, a similar free font that ships with TeX Live, and prints a warning. Use TH Sarabun New for the final submission, since it is the font of the official FGS template.

### English-language book (รูปเล่มภาษาอังกฤษ)

Use the International `main-*.tex` files with two changes:

1. Add the class option: `\documentclass[thaiprogram]{muthesis2026}`
2. Uncomment `\thaiabstract{...}` after `\abstract{...}`, and fill in the Thai abstract fields in `preamble.tex` (`\thaititle`, `\thaicandidate`, `\thaidegreeabbr`, `\thaisubject`, `\thaimajoradvisor`, `\thaikeywords`).

Then compile with `latexmk -xelatex`. The Thai abstract follows the English one, and the table of contents lists them as ABSTRACT (ENGLISH) and ABSTRACT (THAI), as in `docx-template/Thai-program/1.รูปเล่มภาษาอังกฤษ/`. Without the option, the class works as before with pdfLaTeX.

## Files

- `muthesis2026.cls` — The class file. Provides `\thesisplan`, `\thematicplan`, and `\independentstudyplan` commands.
- `muthesis2026-th.cls` — The class file for the Thai-language book (XeLaTeX).
- `preamble.tex` — Shared metadata (student info, advisor info, committee, biography). Edit this first.
- `preamble-th.tex` — Shared metadata for the Thai-language book.
- `fonts/` — TH Sarabun New font files, used when the font is not installed (e.g. on Overleaf).
- `references.bib` — BibTeX database.
- `figures/` — Place figures here.

## How to compile

```bash
latexmk -pdf main-thesis-traditional.tex
```

Or compile with your preferred LaTeX editor (Overleaf, TeXShop, VS Code + LaTeX Workshop, etc.).

## Citation style

PR07284 leaves the reference style to the major advisor; it only has to be used consistently. The templates use numbered citations by default, e.g. [1]. To use APA (author–year) instead, change two lines in your main `.tex` file:

```latex
\usepackage{natbib}             % was: \usepackage[numbers]{natbib}
...
\bibliographystyle{apalike}     % was: \bibliographystyle{unsrtnat}
```

Then cite with `\citep{key}` for (Mount, 2004) and `\citet{key}` for Mount (2004).

**Thai references.** Write Thai author names in double braces, first name first, so that BibTeX does not abbreviate the first name to a broken initial:

```bibtex
author = {{สมชาย ใจดี}},
```

This gives (สมชาย ใจดี, 2565). Thai references need the Thai-language book or the `thaiprogram` option, because pdfLaTeX cannot typeset Thai text.

**Note.** `apalike` approximates APA but does not follow APA 7th edition exactly; for example, it writes "and" instead of "&". If your advisor requires strict APA 7, use `biblatex` with `style=apa` and the `biber` backend instead.

## Final submission (PR07284 requirements)

- Output must be a single PDF/A file with all fonts embedded.
- A4 page size.
- Signature fields left blank for initial e-Thesis upload.
- Turnitin similarity report prepared (core content ≤ 25%).
- Biography appears as the final page.
- Confirm dissemination rights with your major advisor.

## History

- 2026: Added Thai program support: Thai-language book class (`muthesis2026-th.cls`) and the `thaiprogram` option for the English-language book. (Thanapon Noraset)
- 2026: Updated for PR07284. Added support for Thesis/Thematic Paper/Independent Study plans with Traditional and Publication-based formats. (Thanapon Noraset)
- 2024: Formatting fixes — abstract spacing, TOC indentation, bibliography label, biography layout. (Krittanat Sutassananon)
- 2023: hyperref support. (Phaphontee Yamchote)
- 2021: Updated format per FGS instructions. (Thanapon Noraset)
- 2017: Initial version. (Angkana Huang)
- 2009: Original class file. (Ekasit Kijsipongse, based on Michael A. Allen's 2006 work)
