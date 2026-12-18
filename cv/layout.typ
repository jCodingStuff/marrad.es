#let role(title, company, dates, body, below: 16pt) = block(breakable: false, below: below)[
  #set par(spacing: 5pt)
  #strong(title) | #company #h(1fr) #text(size: 10pt, dates)

  #v(2pt)
  #body
]

#let cv(tagline, body, lang: "en", region: "US") = {
  set document(title: "Julián Marrades - CV", author: "Julián Marrades")
  set page(paper: "a4", margin: (x: 15.5mm, y: 18mm), fill: white)
  set text(font: "New Computer Modern", size: 11pt, lang: lang, region: region, fill: black)
  set par(leading: 0.62em, spacing: 0.7em)
  set list(indent: 1em, body-indent: 0.65em, spacing: 0.5em)
  set heading(numbering: none)

  show heading.where(level: 1): set text(size: 20pt, weight: "bold")
  show heading.where(level: 1): set block(below: 10pt)
  show heading.where(level: 2): set block(above: 20pt, below: 11pt)
  show heading.where(level: 2): set text(size: 12pt, weight: "bold")

  align(center)[
    = Julián Marrades

    #tagline

    #v(5pt)
    #text(size: 10pt)[
      julian\@marrad.es
      #h(0.45em)·#h(0.45em) marrad.es
      #h(0.45em)·#h(0.45em) linkedin.com/in/marrades
      #h(0.45em)·#h(0.45em) github.com/jCodingStuff
    ]
  ]

  body
}
