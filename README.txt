FEUP REPORT TEMPLATE - TYPST
============================

This template adapts the original FEUP LaTeX report to Typst. It includes an FEUP cover page, abstract, contents, figures and tables, numbered chapters, references and an appendix.


1. GETTING STARTED
------------------

1) Open https://typst.app/ and sign in.
2) Create a project and upload the template files, or open an existing project containing them.
3) Open main.typ and make sure it is set as the project's main file.
4) Keep the files organised as follows:

   project/
   |-- main.typ
   |-- bibliography.bib
   `-- figures/
       |-- uporto-feup.png
       |-- pup.png
       `-- campus.png

The PDF preview updates as you edit. If it appears blank, check Typst's error messages. Image paths in main.typ are relative to that file.

The report uses the TeX Gyre Termes font. Using another font may change text wrapping and pagination.


2. PERSONALISING THE COVER
--------------------------

At the top of main.typ, change the project information:

   #let escola = "Faculdade de Engenharia da Universidade do Porto"
   #let titulo = "Título do Trabalho"
   #let subtitulo = "Subtítulo do Trabalho"
   #let curso = "Projeto FEUP 2025/26 — LEIC"
   #let equipa = "Equipa 1LEIC11-1"

Further down in the cover section, replace the coordination, supervisor, monitor, student names and email addresses with your own information.

The template currently uses the current date:

   #datetime.today().display("[day]/[month]/[year]")

For a fixed date, replace it with text, such as:

   text(size: 11pt)[15 de dezembro de 2026]

Avoid changing the cover grid unless you want to adjust its layout.


3. WRITING YOUR REPORT
----------------------

Replace the sample text in main.typ with your work. Update the abstract (Resumo), keywords, acknowledgements, introduction, main chapters and conclusions. Keep the appendix if needed, or remove it.

Before submitting, remove any sample content, blue instructions, yellow notes and the Todo list that are not relevant to your report.

HEADINGS

Use equal signs to define the heading level:

   = Introdução                (chapter)
   == Metodologia              (section)
   === Recolha de dados        (subsection)

Chapter and section numbering is automatic. Do not type chapter numbers into the headings yourself.

TEXT AND LISTS

   *Bold text*       -> bold
   _Italic text_     -> italic
   `Inline code`     -> code formatting

Leave a blank line between paragraphs. Start a line with "-" for a bullet item or "+" for a numbered item.


4. ADDING FIGURES, TABLES AND EQUATIONS
---------------------------------------

FIGURES

First upload your image to the figures/ folder. Then add it to main.typ:

   #figure(
     image("figures/my-figure.png", width: 80%),
     caption: [Description of the figure.],
   ) <fig:my-figure>

To reference it in your text, write @fig:my-figure. Figures with captions appear in the List of Figures automatically. Include the image source when appropriate.

TABLES

Use #figure(table(...), caption: [...]) for a numbered table. The file main.typ contains examples you can adapt. Give each table its own label, such as <tab:results>, and reference it with @tab:results.

EQUATIONS AND FOOTNOTES

Inline equation:       $x + y = 2$
Displayed equation:    $ x + y = 2 $
Footnote:              #footnote[Footnote text.]


5. CITATIONS AND BIBLIOGRAPHY
-----------------------------

References are managed in bibliography.bib using BibTeX. The template formats them automatically using the Chicago author-date style (but you should always check in the final report if the format is correct).

1) Add or edit a reference in bibliography.bib.
2) Note its BibTeX key, for example bell2002.
3) Cite that key in your text:

   According to #cite(<bell2002>, form: "prose"), ...
   This idea was discussed previously #cite(<bell2002>).

The bibliography is generated with:

   #bibliography(
     "bibliography.bib",
     title: none,
     style: "chicago-author-date",
     full: true,
   )

The option full: true includes all entries, even those not cited. Remove that option if you want the bibliography to include only cited works. Do not manually type the reference list into the report.


6. REVIEWING AND EXPORTING THE PDF
----------------------------------

Before exporting, check that:

[ ] Cover information and date are correct.
[ ] Sample instructions and unwanted notes have been removed.
[ ] Headings, page numbers and table of contents are correct.
[ ] Lists of figures and tables are up to date.
[ ] All images load and their captions and labels are correct.
[ ] Citations correspond to entries in bibliography.bib.
[ ] The preview has no overflowing text or unexpected blank pages.

When everything looks right, use Typst's Export / Download PDF option.


7. FILES IN THE PROJECT
-----------------------

main.typ          Main document, cover and formatting rules.
bibliography.bib  BibTeX references used by the report.
figures/          Logos, illustrations, photos and diagrams.


8. WHAT TO SUBMIT
-----------------

Only the final PDF file needs to be submitted. There is no need to submit the Typst source files or any other project files.


ABOUT THIS TEMPLATE
-------------------

Typst adaptation: Luana Lima (up202206845).

Adapted from the original FEUP LaTeX report template (report-pup.tex / report-pup.pdf from Prof. J. Correia Lopes https://github.com/jlopes60/pup-report.git). The goal is to preserve its layout and structure in Typst. Small visual differences may remain.