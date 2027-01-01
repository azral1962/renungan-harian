#let _has-value(v) = v != none and v != "" and v != []

// Komponen Header Renungan
#let devotional-header(
  date: none,
  title: none,
  reading: none,
  key-verse-ref: none,
  key-verse-text: none,
) = {
  // Tanggal & Bacaan Harian
  if _has-value(date) or _has-value(reading) {
    block(above: 0pt, below: 4pt, width: 100%)[
      #text(size: 8.5pt, weight: "bold", fill: rgb("#7a5c43"))[
        #if _has-value(date) { upper(date) }#if _has-value(date) and _has-value(reading) { h(1fr) }#if _has-value(reading) [Bacaan: #reading]
      ]
    ]
    block(above: 0pt, below: 8pt, width: 100%)[
      #line(length: 100%, stroke: 0.6pt + rgb("#d6ccc2"))
    ]
  }

  // Judul Renungan
  if _has-value(title) {
    block(above: 0pt, below: 8pt, width: 100%)[
      #set par(justify: false)
      #text(size: 16pt, weight: "bold", fill: rgb("#2b241d"))[#title]
    ]
  }

  // Kotak Ayat Mas / Kunci
  if _has-value(key-verse-text) {
    block(
      width: 100%,
      above: 0pt,
      below: 12pt,
      breakable: false,
      fill: rgb("#f7f4f0"),
      stroke: (left: 2.5pt + rgb("#8c6d53")),
      inset: (x: 10pt, y: 8pt),
      radius: (right: 3pt),
    )[
      #set par(spacing: 4pt)
      #text(style: "italic", size: 9.5pt)["#key-verse-text"]
      #if _has-value(key-verse-ref) {
        block(above: 4pt, below: 0pt, width: 100%)[
          #align(right)[
            #text(weight: "bold", size: 8.5pt, fill: rgb("#6b523d"))[— #key-verse-ref]
          ]
        ]
      }
    ]
  }
}

// Komponen Kotak Refleksi & Doa di Bagian Bawah
#let reflection-footer(
  reflection: none,
  prayer: none,
  action: none,
  reflection-label: [Pertanyaan Refleksi:],
  action-label: [Langkah Hari Ini:],
  prayer-label: [Doa Singkat:],
) = {
  let sections = ()
  if _has-value(reflection) {
    sections.push([*#reflection-label* \ #reflection])
  }
  if _has-value(action) {
    sections.push([*#action-label* \ #action])
  }
  if _has-value(prayer) {
    sections.push([*#prayer-label* \ #text(style: "italic")[#prayer]])
  }

  if sections.len() > 0 {
    block(above: 12pt, below: 10pt, width: 100%)[
      #line(length: 100%, stroke: 0.5pt + luma(210))
    ]

    block(
      width: 100%,
      above: 0pt,
      breakable: false,
      fill: luma(250),
      stroke: 0.5pt + luma(215),
      inset: 10pt,
      radius: 4pt,
    )[
      #sections.join(parbreak())
    ]
  }
}

// Template Utama Quarto -> Typst
#let renungan-harian(
  title: none,
  date: none,
  reading: none,
  key-verse-ref: none,
  key-verse-text: none,
  reflection: none,
  action: none,
  prayer: none,
  footer-label: [Renungan Harian],
  paper: "a5",
  margin: (top: 1.6cm, bottom: 1.6cm, left: 1.6cm, right: 1.6cm),
  font: none,
  fontsize: 10pt,
  lang: "id",
  linestretch: 1,
  doc,
) = {
  set document(title: title) if _has-value(title)

  set page(
    paper: paper,
    margin: margin,
    footer: [
      #set text(size: 8pt, fill: luma(130))
      #align(center)[
        #if _has-value(footer-label) [#footer-label • ]#context counter(page).display()
      ]
    ],
  )

  set text(size: fontsize, fill: luma(35), lang: lang)
  set text(font: font) if font != none
  set par(justify: true, leading: linestretch * 0.65em)

  show heading: set text(fill: rgb("#2b241d"))
  show heading: set par(justify: false)

  devotional-header(
    date: date,
    title: title,
    reading: reading,
    key-verse-ref: key-verse-ref,
    key-verse-text: key-verse-text,
  )

  doc

  reflection-footer(
    reflection: reflection,
    prayer: prayer,
    action: action,
  )
}
