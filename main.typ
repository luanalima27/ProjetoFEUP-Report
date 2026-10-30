// FEUP report template in Typst.
// Keep the image files in the figures/ directory.

#let escola = "Faculdade de Engenharia da Universidade do Porto"
#let titulo = "Título do Trabalho"
#let subtitulo = "Subtítulo do Trabalho"
#let curso = "Projeto FEUP 2025/26 — LEIC"
#let equipa = "Equipa 1LEIC11-1"

#set page(
  paper: "a4",
  margin: (left: 25mm, right: 25mm, top: 25mm, bottom: 25mm),
  numbering: none,
)
#set text(font: "TeX Gyre Termes", size: 11pt, lang: "pt", region: "PT")
#set par(first-line-indent: 0pt, spacing: 4.7pt, justify: true)
#show link: set text(fill: rgb("#8c2d19"))

// The cover uses a fixed-height grid to fit on one A4 page.
#grid(
  columns: (1fr,),
  rows: (14mm, 39mm, 28mm, 37mm, 18mm, 22mm, 22mm, 40mm, 23mm),
  align: center + horizon,
  column-gutter: 0pt,
  row-gutter: 0pt,

  text(size: 14.4pt, weight: "bold")[#smallcaps(escola)],

  image("figures/uporto-feup.png", width: 62mm),

  align(center)[
    #text(size: 20.74pt, weight: "bold")[#titulo]
    #v(6mm)
    #text(size: 14.4pt, weight: "bold")[#subtitulo]
  ],

  image("figures/pup.png", width: 52mm),

  text(size: 14.4pt, weight: "bold")[#smallcaps(curso)],

  align(center)[
    #text(size: 14.4pt, weight: "bold")[Coordenação]
    #v(3mm)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 6mm,
      align: (right, left),
      text(size: 10.5pt)[Geral: Manuel Firmino e Sara Ferreira],
      text(size: 10.5pt)[De curso: José Magalhães Cruz],
    )
  ],

  align(center)[
    #text(size: 14.4pt, weight: "bold")[#equipa]
    #v(3mm)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 9mm,
      align: (right, left),
      text(size: 10.5pt)[Supervisor: João Correia Lopes],
      text(size: 10.5pt)[Monitor: Nome do Monitor],
    )
  ],

  align(center)[
    #text(size: 14.4pt, weight: "bold")[Estudantes & Autores]
    #v(3mm)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 7mm,
      row-gutter: 3mm,
      align: (right, left),
      text(size: 10.5pt, "Nome do Autor1 <email1@up.pt>"),
      text(size: 10.5pt, "Nome do Autor2 <email2@up.pt>"),
      text(size: 10.5pt, "Nome do Autor3 <email1@up.pt>"),
      text(size: 10.5pt, "Nome do Autor4 <email2@up.pt>"),
      text(size: 10.5pt, "Nome do Autor5 <email1@up.pt>"),
      text(size: 10.5pt, "Nome do Autor6 <email2@up.pt>"),
    )
    #v(15mm)
  ],

  text(size: 11pt)[#datetime.today().display("[day]/[month]/[year]")],
)


// ------------------------------------------------------------
// Report layout and content
// ------------------------------------------------------------

// Paragraph and list spacing in the body of the report.
#set par(spacing: 13pt)
#set list(indent: 1.8em, body-indent: 0.6em, spacing: 13pt)
#show list: it => {
  v(5pt)
  it
  v(5pt)
}
#set enum(indent: 1.8em, body-indent: 0.6em, spacing: 13pt)
#show enum: it => {
  v(5pt)
  it
  v(5pt)
}

// Hide the running header on chapter-opening pages.
#let feup-header = context {
  let on-chapter-page = query(heading.where(level: 1)).any(h => h.location().page() == here().page())
  if not on-chapter-page {
    align(center, text(size: 9pt, style: "italic")[#titulo, #subtitulo])
  }
}

// Chapter and section heading styles.
#set heading(numbering: "1.1.1")
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  v(21mm)
  if it.numbering != none {
    text(size: 20pt, weight: "bold")[Capítulo #context counter(heading).display("1")]
    v(6mm)
  }
  text(size: 25pt, weight: "bold", it.body)
  v(11mm)
}
#show heading.where(level: 2): it => {
  v(5mm)
  text(size: 14.4pt, weight: "bold")[#context counter(heading).display("1.1") #h(0.65em) #it.body]
  v(3mm)
}
#show heading.where(level: 3): it => {
  v(4mm)
  text(size: 12pt, weight: "bold")[#context counter(heading).display("1.1.1") #h(0.65em) #it.body]
  v(2.5mm)
}
#show heading.where(level: 4): it => {
  v(3mm)
  text(size: 11pt, weight: "bold", it.body)
  v(2mm)
}

#let extra-chapter(name) = heading(level: 1, numbering: none, outlined: true)[#name]

#let info(body) = {
  v(6mm)
  text(fill: blue, style: "italic")[[ #body ]]
  v(6mm)
}
#let infoopt(body) = {
  v(6mm)
  text(fill: blue)[[ *Elemento opcional.* #emph(body) ]]
  v(6mm)
}
#let anotacao(body) = block(
  fill: rgb("#fff5bf"), stroke: 0.4pt + rgb("#dabd49"),
  width: 100%, inset: 5pt,
)[#body]

// Number figures and tables using the current chapter number.
#set figure(numbering: n => {
  numbering("1.1", counter(heading).get().first(), n)
})
#show figure.where(kind: image): set figure.caption(position: bottom)
#show figure.where(kind: image): set figure(supplement: [Figura])
#show figure.where(kind: table): set figure(supplement: [Tabela])
#show figure.where(kind: table): set figure.caption(position: top)

// Separate floats from surrounding paragraphs and their captions.
#show figure.where(kind: image): set block(above: 14pt, below: 17pt)
#show figure.where(kind: table): set block(above: 14pt, below: 17pt)
#set figure(gap: 8pt)

// ------------------------------------------------------------
// Front matter: Roman page numbering
// ------------------------------------------------------------
#pagebreak()
#counter(page).update(1)
#set page(
  numbering: "i",
  number-align: center + bottom,
  header: feup-header,
)

// Keep the abstract and acknowledgements out of the table of contents.
#heading(level: 1, numbering: none, outlined: false)[Resumo]
#info[
O resumo tem um caráter essencialmente informativo, devendo ser escrito de forma concisa (até 200 palavras) de maneira a captar o interesse de quem o vai ler.

O Resumo substitui a leitura do documento e não contem figuras, tabelas, citações, etc. Deve incluir os seguintes tópicos: âmbito, objetivos, os métodos, as principais descobertas, incluindo resultados, conclusões e recomendações, se existirem.

Para saber mais sobre como redigir um bom resumo consulte o tutorial online disponível no website na Biblioteca, “Guia de Apoio à Publicação”, secção: “Estruturar Relatório Técnico”.
]
#anotacao[Escrever o Resumo, mas só no fim.]
#v(1fr)
#text(size: 14.4pt, weight: "bold")[Palavras-chave:] keyword1 • keyword2 • keyword3 • keyword4
#v(24mm)

#heading(level: 1, numbering: none, outlined: false)[Agradecimentos]
#infoopt[
Habitualmente é mencionada a contribuição de outras pessoas ou entidades, tanto para a realização do estudo como para a produção do relatório. Podem fazer-se numa página autónoma ou incluir-se na introdução.
]

#heading(level: 1, numbering: none, outlined: false)[Índice]
// Keep dotted leaders for sections, but not for top-level entries.
#{
  show outline.entry.where(level: 1): set outline.entry(fill: none)
  show outline.entry.where(level: 1): it => {
    v(7pt)
    text(weight: "bold", it)
    v(4pt)
  }
  outline(title: none, depth: 3)
}

#heading(level: 1, numbering: none, outlined: false)[Todo list]
#block[
Escrever o Resumo, mas só no fim.

Remover a secção “Exemplos” quando já não for necessária.

Figure: Inserir a figura do Natal.
]
#infoopt[
Podem ser colocadas anotações durante a preparação do documento, que são listadas aqui. Este elemento não aparece no documento final!
]

#extra-chapter("Lista de Figuras")
#outline(title: none, target: figure.where(kind: image))
#infoopt[
Justifica-se quando é necessário apresentar elementos complementares à compreensão do texto (fotografias, tabelas, gráficos, etc.), que devem ser previamente identificados sob a forma de listas, com as respetivas legendas e páginas de início.
]

#extra-chapter("Lista de Tabelas")
#outline(title: none, target: figure.where(kind: table))
#infoopt[
Justifica-se quando é necessário apresentar, na forma tabular, elementos complementares à compreensão do texto.
]

#extra-chapter("Lista de acrónimos")
#grid(
 columns: (16mm, 1fr), row-gutter: 4mm,
 [API], [#emph[Application Programming Interface]],
 [ASCII], [American Standard Code for Information Interchange],
 [GPU], [#emph[Graphics Processing Unit]],
 [IA], [Inteligência Artificial],
 [ML], [#emph[Machine Learning]],
 [PLN], [Processamento de Linguagem Natural],
 [WWW], [World Wide Web],
)
#infoopt[
Justifica-se se estes elementos (acrónimos, unidades, símbolos) ocorrerem com grande frequência no relatório. Quando ocorrerem pela primeira vez no texto deve apresentar-se a respetiva definição. Por exemplo: Application Programming Interface (ADT) é uma ... A lista de itens deve ser ordenada alfabeticamente.
]

#extra-chapter("Glossário")
*bash*

#h(8mm) Bash é uma _shell Unix_ e uma linguagem de comando escrita em 1989 por Brian Fox para o Projeto GNU como um substituto de software livre para a _Bourne shell_.
#v(4mm)

*firewall*

#h(8mm) Em computação, uma _firewall_ é um sistema de segurança de rede que monitoriza e controla o tráfego de entrada e saída da rede com base em regras de segurança predeterminadas. Uma _firewall_ normalmente estabelece uma barreira entre uma rede confiável e uma rede não confiável, como a Internet.
#v(4mm)

*Glossário*

#h(8mm) Glossário é uma espécie de pequeno dicionário específico para palavras e expressões pouco conhecidas presentes num texto, seja por serem de natureza técnica, regional ou de outro idioma.
#v(4mm)

#infoopt[
Justifica-se sempre que seja necessário esclarecer o leitor sobre o significado de terminologia específica usada no texto no relatório. Recomenda-se a sua localização nos elementos iniciais, embora na normalização existente haja variantes, podendo também constar nos elementos finais. A lista de itens deve ser ordenada alfabeticamente. Para saber mais consulte o tutorial online “Guia de Apoio à Publicação”.
]

// ------------------------------------------------------------
// Main matter: restart page numbering at 1
// ------------------------------------------------------------
#pagebreak()
#counter(page).update(1)
#counter(heading).update(0)
#set page(numbering: "1", number-align: center + bottom, header: feup-header)

= Introdução

#info[
Contextualização sucinta do assunto do relatório, fazendo-se referência ao âmbito e aos objetivos. Aqui clarifica-se a motivação do trabalho apresentado e explica-se a abordagem adotada e a sua relação com trabalhos análogos, numa perspetiva genérica. Não se deve antecipar detalhes sobre o que é explicado nas secções posteriores. Se for pertinente, pode-se indicar ainda qual o público a que se destina.

Para saber mais consulte o tutorial online “Guia de Apoio à Publicação”.
]

= Um capítulo

#info[
As partes componentes subsequentes que constituem o corpo do texto devem ser estruturadas em secções, estimando-se que até 3 níveis seja o suficiente para este tipo de trabalho.

Para saber mais consulte o tutorial online “Guia de Apoio à Publicação”. Note-se que as secções aí indicadas podem ser adaptadas em função do tema ou profundidade do estudo a desenvolver.
]

== Uma secção

#info[
Não é costume haver cabeçalhos de secções seguidas sem texto no meio. A compreensão dos textos pode ser melhorada através de uma pequena introdução às secções seguintes colocada entre uma secção e a sua primeira sub-secção. Estes textos ligam a narrativa do documento.
]

== Exemplos

#anotacao[Remover a secção “Exemplos” quando já não for necessária.]
#info[São ilustradas de seguida algumas partes do documento.]

=== Equações

#info[Este texto é apenas um exemplo que precede uma equação.]

Equações simples podem ser inseridas em linha com o texto: a reta é $y = m x + b$.

Equações mais complicadas devem ser separadas em linhas individuais e numeradas sequencialmente à direita dentro de parêntesis. Esta é a equação 2º grau genérica:

$ a x^2 + b x + c x = 0 $ <eq:1>

Onde $a$ é o coeficiente de 2º grau; $b$ o de 1º grau; $c$ o coeficiente independente da variável $x$, a determinar.

As equações devem ser referidas mantendo o seu número. Por exemplo, a Equação 2.2 resolve problemas formulados tal como mostrado na Equação 2.1.

$ x = (-b plus.minus sqrt(b^2 - 4 a c)) / (2 a) $ <eq:2>

=== Figuras e tabelas

Todas as figuras e tabelas devem ser obrigatoriamente legendadas, devem flutuar e ser *obrigatoriamente* referidas e descritas no texto e ser numeradas sequencialmente:

- as figuras devem ser legendadas por baixo;
- as tabelas devem ser legendadas no topo.

Mantenha as figuras centradas e em linha com o texto para que a legenda apareça sempre colada com a imagem.

#info[As figuras devem flutuar livremente na página e ser referidas e descritas no texto, com as fontes devidamente explicitadas, para evitar o plágio.]

Como exemplo, a @fig:campus mostra o _campus_ da FEUP.

#v(4mm)
#figure(
  image("figures/campus.png", width: 80%),
  caption: [Fotografia aérea do Campus da FEUP #cite(<figura2020>).],
) <fig:campus>

#info[Pode ser reservado espaço para colocar, no futuro, uma figura; por exemplo, a @fig:natal.]

#v(4mm)
#figure(
  align(center)[
    #rect(width: 72mm, height: 34mm, fill: rgb("#eeeeee"), stroke: 0.5pt)[
      #align(center + horizon)[Missing figure]
    ]
  ],
  caption: [O Natal no Campus da FEUP.],
) <fig:natal>

A @tab:feup serve para exemplificar como mostrar alguns valores que neste caso têm a ver com alguns dados numéricos associados a recursos e investimentos da FEUP no ano de 2011.

Quisque ullamcorper placerat ipsum. Cras nibh. Morbi vel justo vitae lacus tincidunt ultrices. Lorem ipsum dolor sit amet, consectetuer adipiscing elit. In hac habitasse platea dictumst. Integer tempus convallis augue. Etiam facilisis. Nunc elementum fermentum wisi. Aenean placerat. Ut imperdiet, enim sed gravida sollicitudin, felis odio placerat quam, ac pulvinar elit purus eget enim. Nunc vitae tortor. Proin tempus nibh sit amet nisl. Vivamus quis tortor vitae risus porta vehicula.

#v(4mm)
#figure(
  align(center)[
  #table(
    columns: (75mm, 22mm),
    align: (left, center),
    inset: 4pt,
    stroke: 0.5pt,
    table.header([*Description*], [*Quantity*]),
    [Total area of the FEUP campus], [93 918 m²],
    [Green spaces], [23 km²],
    [Number of computers dedicated to teaching], [1815],
    [Investment in laboratory equipment], [1.46 M€],
    [Investment in Sustainability], [31.4 k€],
  )
  ],
  kind: table,
  caption: [Physical Resources of FEUP #cite(<feup2023>).],
) <tab:feup>

=== Citações

À medida que escreve o texto do relatório, deve indicar os trabalhos de outros autores em que se baseia, sob a forma de citações. Isto consiste em indicar de forma abreviada as fontes usadas às quais foi buscar informação adicional para desenvolver o tema do seu relatório.

Existem duas formas principais de citar:

- por *paráfrase*: interpretação do conteúdo original por palavras diferentes das da fonte consultada, indicando a fonte logo a seguir; ou
- por *transcrição*: uso de um excerto do conteúdo original apresentando-o entre aspas, indicando a fonte logo a seguir.

As citações devem obedecer a um estilo normalizado. De entre os muitos que existem, a Biblioteca da FEUP aconselha o estilo Chicago (formato autor-data).

#info[De seguida exemplificam-se, ao acaso, algumas citações (por paráfrase) de acordo com esse estilo.]

#cite(<bell2002>, form: "prose") refere que a decisão de escolha de um tema para um trabalho académico pode variar. O tema pode ser pensado e escolhido pelo próprio estudante, ou a partir de uma lista de temas já concebidos, com potencial interesse para estudo #cite(<gomes2014>).

A cada citação ao longo do texto deve corresponder uma referência indicada na lista final de referências bibliográficas (#cite(<lipsum2023>); #cite(<mikkelsen2012>); #cite(<vasiljevic2018>)).

É importante não esquecer que também as figuras (imagens, tabelas, gráficos, etc.) provenientes de obras de outros autores (por exemplo obtidas através da Internet) devem ser citadas sempre, após as respetivas legendas #cite(<gomes2022>).

Para saber mais sobre este assunto e ver exemplos, consulte o guia “Evitar o plágio: boas práticas no uso da informação”#footnote[#link("https://feup.libguides.com/plagio/citar")].

=== Sistema Internacional de Unidades

#info[Exemplo da escrita de unidades e valores de acordo com as normas do Sistema Internacional de Medidas.]

Deve ser usado o pacote `siunitx`#footnote[Manual disponível em #link("https://ctan.org/pkg/siunitx")] no LaTeX para escrever valores, unidades, etc., de acordo com as regras do Sistema Internacional de Unidades (ver https://physics.nist.gov/cuu/Units/checklist.html).

Por exemplo: 50 kg, 15 °C, 20.01 m s⁻¹, 120 kB s⁻¹, 34 %, 289 300.00 €, 28.3 M€, 10 245.450 234.

A @tab:feup2 serve para exemplificar o alinhamento nas colunas com números, e nada tem a ver com qualquer dado numérico associado aos recursos e investimentos da FEUP em 2025.

#v(4mm)
#figure(
  table(
    columns: 1,
    inset: (x: 12mm, y: 2.5pt),
    stroke: none,
    table.hline(stroke: 1pt),
    [Some Values],
    table.hline(stroke: 0.5pt),
    [2.3456], [34.2345], [−6.7835], [90.473], [5642.5], [1.2 × 10³], [10⁴],
    table.hline(stroke: 1pt),
  ),
  caption: [A table, caption on top.],
) <tab:feup2>

=== Acrónimos e abreviaturas

#info[Exemplo do uso de acrónimos. O pacote LaTeX usado faz as formatações requeridas.]

Da primeira vez os acrónimos Inteligência Artificial (IA) e Machine Learning (ML) são expandidos e, mais tarde, podemos simplesmente referir-nos a IA ou a ML.

Na tecnologia moderna, a Processamento de Linguagem Natural (PLN) desempenha um papel crucial nos assistentes virtuais e nos _chatbots_ e dependemos de hardware Graphics Processing Unit (GPU) para modelos de aprendizagem profunda e de Application Programming Interfaces (APIs) para aceder aos dados e, World Wide Web (WWW), podemos usar a codificação American Standard Code for Information Interchange (ASCII).

==== Use de Acrónimos em Títulos — FEUP

Os acrónimos também podem ser colocados no plural: GPUs são amplamente utilizados na computação de alto desempenho. As formas possessivas também são suportadas: IA’s impactam a sociedade de forma profunda.

=== Código

#info[De seguida é ilustrado como incluir código no documento.]

Listing 2.1 Quisque ullamcorper placerat ipsum. Cras nibh. Morbi vel justo vitae lacus tincidunt ultrices. Lorem ipsum dolor sit amet, consectetuer adipiscing elit. In hac habitasse platea dictumst. Integer tempus convallis augue. Etiam facilisis. Nunc elementum fermentum wisi. Aenean placerat. Ut imperdiet, enim sed gravida sollicitudin, felis odio placerat quam, ac pulvinar elit purus eget enim. Nunc vitae tortor. Proin tempus nibh sit amet nisl. Vivamus quis tortor vitae risus porta vehicula.

Quisque ullamcorper placerat ipsum. Cras nibh. Morbi vel justo vitae lacus tincidunt ultrices. Lorem ipsum dolor sit amet, consectetuer adipiscing elit. In hac habitasse platea dictumst. Integer tempus convallis augue. Etiam facilisis. Nunc elementum fermentum wisi. Aenean placerat. Ut imperdiet, enim sed gravida sollicitudin, felis odio placerat quam, ac pulvinar elit purus eget enim. Nunc vitae tortor. Proin tempus nibh sit amet nisl. Vivamus quis tortor vitae risus porta vehicula.

#v(4mm)
#align(center)[Listing 2.1: Python example.]
#block(
 width: 100%, above: 6mm, below: 6mm, fill: rgb("#f9f9f9"),
 stroke: (top: 0.5pt + black, bottom: 0.5pt + black),
 inset: (top: 4mm, bottom: 4mm, left: 4mm, right: 4mm),
)[
```python
# Take the user's input
words = input("Enter the text to translate to pig latin: ")
print(f"You entered: {words}")

# Break apart the words into a list
words = words.split(' ')

# Use a list comprehension to translate words greater than or equal to 3 characters
translated_words = [(w[1:] + w[0] + "ay") for w in words if len(w) >= 3]

# Print each translated word
for word in translated_words:
    print(word)
```
]

=== Uso das macros

#info[De seguida é ilustrada a utilização de macros LaTeX definidas no preâmbulo. De salientar o uso da macro `class` para classes, métodos e componentes.]

O WindsPT, retirado do _Windscanner.PT_, usa o SVG ... como em `Student.calculate-age()` Nam dui ligula, fringilla a, euismod sodales, sollicitudin vel, wisi. Morbi auctor lorem non justo. Nam lacus libero, pretium at, lobortis vitae, ultricies et, tellus. Donec aliquet, tortor sed accumsan bibendum, erat ligula aliquet magna, vitae ornare odio metus a mi. Morbi ac orci et nisl hendrerit mollis. Suspendisse ut massa. Cras nec ante. Pellentesque a nulla. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Aliquam tincidunt urna. Nulla ullamcorper vestibulum turpis. Pellentesque cursus luctus mauris.

=== O travessão

Sobre o uso do hífen e do travessão#footnote["Ciberdúvidas da Língua Portuguesa", #link("https://ciberduvidas.iscte-iul.pt/consultorio/perguntas/o-uso-do-hifen-e-do-travessao/31251")]:

+ O hífen (U+002D, Alt + 0045, “-”): sem espaços em branco (-);
+ O travessão (ou travessão duplo)/em-dash (U+2014, Alt + 0151): em português, envolto em espaços em branco (—);
+ O traço de ligação/en dash (U+2013, Alt + 0150): sem espaços em branco (–);
+ O sinal matemático de subtração (igual ao hífen): sem espaços em branco (−).

=== As aspas

Sobre as aspas em LaTeX, ou é usado o glifo diretamente (U+201C e U+201D), ou então são feitas com o acento para trás no início e a plica no fim, como em “exemplo”#footnote[What is the best way to use quotation mark glyphs? #link("https://tex.stackexchange.com/questions/531/what-is-the-best-way-to-use-quotation-mark-glyphs")].

= Outro capítulo

Nam dui ligula, fringilla a, euismod sodales, sollicitudin vel, wisi. Morbi auctor lorem non justo. Nam lacus libero, pretium at, lobortis vitae, ultricies et, tellus. Donec aliquet, tortor sed accumsan bibendum, erat ligula aliquet magna, vitae ornare odio metus a mi. Morbi ac orci et nisl hendrerit mollis. Suspendisse ut massa. Cras nec ante. Pellentesque a nulla. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Aliquam tincidunt urna. Nulla ullamcorper vestibulum turpis. Pellentesque cursus luctus mauris.

= Recomendações

#infoopt[
Se as recomendações forem breves, podem ser incluídas nas conclusões. Se forem mais extensas, devem figurar em separado. Devem ser concisas e indicar uma ação que é necessária na sequência das conclusões extraídas (como por exemplo áreas adicionais para estudo ou decisões de produção). Devem justificar-se com base no estudo ou investigação descritos.

A ordem dos elementos Conclusões e Recomendações é flexível, podendo ser inversa, se o contexto/instituição o exigir.

Para saber mais consulte o tutorial online “Guia de Apoio à Publicação”.
]

= Conclusões

#info[
Nas conclusões é feita a apresentação clara e organizada das deduções ou ilações extraídas após a discussão dos resultados do estudo, como forma de responder à pergunta inicial do projeto. Por esse motivo não deve ser um texto de detalhe, num texto em que se apresente algo de novo, mas um texto de afirmação que deve ser lido de forma independente do restante relatório.

A ordem dos elementos Conclusões e Recomendações é flexível, podendo ser inversa, se o contexto/instituição o exigir.

Para saber mais consulte o tutorial online “Guia de Apoio à Publicação”.
]

#info[De seguida deverão constar as referências bibliográficas constantes do texto do relatório e eventual bibliografia relevante consultada durante o projeto.]

// Generate the bibliography from bibliography.bib.
// full: true includes uncited entries; remove it to list cited sources only.
#extra-chapter("Referências bibliográficas")

#show bibliography: set par(
  spacing: 12pt,
  leading: 0.65em,
)

#bibliography(
  "bibliography.bib",
  title: none,
  style: "chicago-author-date",
  full: true,
)
#info[Na lista final de referências devem constar os trabalhos dos autores citados de forma abreviada ao longo do texto, obtida automaticamente com o BibLaTeX no original. A referência bibliográfica é a forma mais desenvolvida de indicar as fontes de informação em que se baseou.]

#heading(level: 1, numbering: none, outlined: true)[A Um Apêndice]
#infoopt[
Os apêndices e os anexos contêm informação que complementa, apoia e clarifica o relatório e cuja inclusão no corpo principal do relatório interferiria com uma boa ordem de apresentação das ideias.

Há uma diferença importante entre apêndices e anexos: “No apêndice compilam-se apenas os documentos que são da autoria do autor do relatório, enquanto no anexo se compilam os documentos de autoria de outros autores que não o do relatório.”.

Para saber mais consulte o tutorial online “Guia de Apoio à Publicação”.
]
