// Fiche Recette : Sablés de Noël (Typst >= 0.11)
#set page(
  paper: "a4",
  margin: (x: 18mm, y: 16mm),
  fill: rgb("#FCF8F2"), // Crème chaud parchemin
  footer: [
    #set text(size: 8.5pt, fill: rgb("#5C5346"))
    #line(length: 100%, stroke: 0.5pt + rgb("#C59B27"))
    #v(2pt)
    Fiche cuisine — Sablés de Noël à l'emporte-pièce
    #h(1fr)
    Conservation : 1 à 2 semaines en boîte hermétique
  ]
)

#set text(
  font: ("IBM Plex Sans", "IBM Plex Serif"),
  size: 10pt,
  fill: rgb("#231F20"),
  lang: "fr"
)

// Palette de Noël
#let rouge-noel = rgb("#8B1E24")
#let vert-sapin = rgb("#1E4D3B")
#let or-doux    = rgb("#C59B27")
#let fond-carte = rgb("#F4ECE1")

// En-tête décoratif
#block(
  width: 100%,
  fill: vert-sapin,
  inset: (x: 16pt, y: 14pt),
  radius: 6pt,
  stroke: 1.5pt + or-doux,
)[
  #align(center)[
    #text(size: 8.5pt, weight: "bold", fill: or-doux, tracking: 1.5pt)[
      RECETTE FESTIVE • DÉCOUPE À L'EMPORTE-PIÈCE
    ]
    #v(2pt)
    #text(font: "IBM Plex Serif", size: 21pt, weight: "bold", fill: white)[
      Sablés de Noël Nets & Croquants
    ]
    #v(3pt)
    #text(size: 9.5pt, style: "italic", fill: rgb("#E8DFD1"))[
      Pâte au sucre glace conçue pour garder les détails fins sans s'étaler à la cuisson
    ]
  ]
]

#v(8pt)

// Bandeau d'informations clés
#grid(
  columns: (1fr, 1fr, 1fr, 1fr),
  gutter: 8pt,
  ..(("Rendement", "25 – 35 biscuits"),
     ("Repos froid", "1 h + 20 min"),
     ("Cuisson", "9 – 12 min"),
     ("Four", "175 °C (ch. tourn.)")).map(((label, val)) => block(
    width: 100%,
    fill: fond-carte,
    inset: 8pt,
    radius: 4pt,
    stroke: (left: 3pt + rouge-noel),
  )[
    #text(size: 7.5pt, weight: "bold", fill: rouge-noel)[#upper(label)] \
    #text(size: 9.5pt, weight: "bold", fill: vert-sapin)[#val]
  ])
)

#v(10pt)

// Corps en 2 colonnes : Ingrédients + Astuces à gauche, Étapes à droite
#grid(
  columns: (1.05fr, 1.45fr),
  gutter: 14pt,

  // Colonne gauche
  [
    #block(
      width: 100%,
      fill: white,
      inset: 12pt,
      radius: 6pt,
      stroke: 0.8pt + vert-sapin,
    )[
      #text(font: "IBM Plex Serif", size: 13pt, weight: "bold", fill: rouge-noel)[Ingrédients]
      #v(2pt)
      #line(length: 100%, stroke: 1pt + or-doux)
      #v(6pt)

      #set list(marker: text(fill: rouge-noel)[•], spacing: 6pt)
      - *250 g* de farine T45 ou T55 (+ un peu pour fleurer)
      - *150 g* de beurre doux mou (texture pommade)
      - *90 g* de sucre glace
      - *1* œuf moyen à température ambiante
      - *1 c. à café* d'extrait de vanille *(ou zeste fin d'orange/citron non traité)*
      - *1 pincée* de sel fin
      - *Option épices :* *1 c. à café* rase de mélange pain d'épices ou cannelle
    ]

    #v(10pt)

    #block(
      width: 100%,
      fill: fond-carte,
      inset: 12pt,
      radius: 6pt,
      stroke: 0.8pt + or-doux,
    )[
      #text(font: "IBM Plex Serif", size: 11.5pt, weight: "bold", fill: vert-sapin)[Points de vigilance]
      #v(4pt)
      #set par(leading: 0.55em)
      #text(size: 9pt)[
        *Bois de renne & pointes fines :* les extrémités dorent plus vite que le centre. Baisse à 165 °C sur les 2 dernières minutes si besoin.

        #v(4pt)
        *Glaçage royal :* attendre le refroidissement complet avant de décorer, sinon le sucre fond et coule.
      ]
    ]
  ],

  // Colonne droite : Préparation
  [
    #block(
      width: 100%,
      fill: white,
      inset: 12pt,
      radius: 6pt,
      stroke: 0.8pt + rouge-noel,
    )[
      #text(font: "IBM Plex Serif", size: 13pt, weight: "bold", fill: vert-sapin)[Préparation pas à pas]
      #v(2pt)
      #line(length: 100%, stroke: 1pt + or-doux)
      #v(6pt)

      #let etape(num, titre, texte) = {
        grid(
          columns: (20pt, 1fr),
          gutter: 6pt,
          align(center + top)[
            #box(
              width: 17pt,
              height: 17pt,
              radius: 50%,
              fill: rouge-noel,
            )[
              #align(center + horizon)[
                #text(size: 9pt, weight: "bold", fill: white)[#num]
              ]
            ]
          ],
          [
            #text(weight: "bold", fill: vert-sapin)[#titre :] #texte
          ]
        )
        v(6pt)
      }

      #etape("1", "Crémer le beurre")[
        Travaille le beurre pommade avec le sucre glace, le sel et la vanille (ou les épices) jusqu'à obtenir une crème lisse et homogène.
      ]

      #etape("2", "Incorporer œuf et farine")[
        Ajoute l'œuf, mélange, puis verse la farine d'un coup. Amalgame juste assez pour former une boule sans trop pétrir afin d'éviter que la pâte ne se rétracte au four.
      ]

      #etape("3", "Repos au réfrigérateur")[
        Aplatis la pâte en disque épais, filme-la et laisse-la reposer *1 heure au réfrigérateur*.
      ]

      #etape("4", "Étaler et découper")[
        Étale sur *4 à 5 mm* d'épaisseur entre deux feuilles de papier cuisson. Découpe les formes à l'emporte-pièce et dispose-les sur une plaque garnie de papier sulfurisé.
      ]

      #etape("5", "Blocage au congélateur")[
        Place la plaque garnie *20 minutes au congélateur* juste avant d'enfourner : c'est le secret pour figer le beurre et garder des silhouettes nettes.
      ]

      #etape("6", "Cuisson et refroidissement")[
        Enfourne à *175 °C* (chaleur tournante) pendant *9 à 12 minutes*. Les bords doivent à peine blondir tandis que le centre reste clair. Laisse tiédir 5 minutes sur plaque avant de transférer sur grille.
      ]
    ]
  ]
)
