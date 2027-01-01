#set page(
  paper: "a5",
  margin: (top: 1.6cm, bottom: 1.6cm, left: 1.6cm, right: 1.6cm),
  footer: [
    #set text(size: 8pt, fill: luma(130))
    #align(center)[Renungan Harian • #context counter(page).display()]
  ],
)

#set text(size: 10pt, fill: luma(35))
#set par(justify: true, leading: 0.65em)

// Komponen Header Renungan
#let devotional-header(
  date: "",
  title: "",
  reading: "",
  key-verse-ref: "",
  key-verse-text: "",
) = {
  // Tanggal & Bacaan Harian
  block(above: 0pt, below: 4pt, width: 100%)[
    #text(size: 8.5pt, weight: "bold", fill: rgb("#7a5c43"))[
      #upper(date) #h(1fr) Bacaan: #reading
    ]
  ]
  block(above: 0pt, below: 8pt, width: 100%)[
    #line(length: 100%, stroke: 0.6pt + rgb("#d6ccc2"))
  ]

  // Judul Renungan
  block(above: 0pt, below: 8pt, width: 100%)[
    #set par(justify: false)
    #text(size: 16pt, weight: "bold", fill: rgb("#2b241d"))[#title]
  ]

  // Kotak Ayat Mas / Kunci
  if key-verse-text != "" {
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
      #block(above: 4pt, below: 0pt, width: 100%)[
        #align(right)[
          #text(weight: "bold", size: 8.5pt, fill: rgb("#6b523d"))[— #key-verse-ref]
        ]
      ]
    ]
  }
}

// Komponen Kotak Refleksi & Doa di Bagian Bawah
#let reflection-footer(reflection: "", prayer: "", action: "") = {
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
    #if reflection != "" [
      *Pertanyaan Refleksi:* \
      #reflection
      #parbreak()
    ]
    #if action != "" [
      *Langkah Hari Ini:* \
      #action
      #parbreak()
    ]
    #if prayer != "" [
      *Doa Singkat:* \
      #text(style: "italic")[#prayer]
    ]
  ]
}

// --- Contoh Penggunaan Harian ---

#devotional-header(
  date: "Jumat, 1 Januari 2027",
  title: "Melangkah dengan Pengharapan Baru",
  reading: "Ratapan 3:21–26",
  key-verse-ref: "Ratapan 3:22–23 (TB)",
  key-verse-text: "Tak berkesudahan kasih setia TUHAN, tak habis-habisnya rahmat-Nya, selalu baru tiap pagi; besar kesetiaan-Mu!",
)

Memasuki hari yang baru sering kali membawa dua perasaan sekaligus: antusiasme terhadap peluang di depan, dan kekhawatiran terhadap hal-hal yang belum pasti. Namun, penulis kitab Ratapan mengingatkan kita di tengah situasi yang paling kelam sekalipun bahwa sumber kekuatan kita bukanlah kepastian keadaan, melainkan kesetiaan Allah.

Kasih setia Tuhan tidak pernah kedaluwarsa. Setiap pagi yang kita terima adalah bukti nyata bahwa rahmat-Nya diperbarui bagi kita. Kita tidak perlu memikul beban hari esok dengan kekuatan kemarin, sebab Tuhan menyediakan anugerah yang cukup untuk hari ini.

Saat kita mengambil waktu sejenak untuk diam di hadapan-Nya sebelum memulai aktivitas, perspektif kita diluruskan kembali: hidup ini dijalani bukan sekadar mengejar target duniawi, melainkan memuliakan Dia dalam setiap langkah kecil.

#reflection-footer(
  reflection: "Hal spesifik apa yang paling saya syukuri dari kesetiaan Tuhan di awal hari ini?",
  action: "Ambil 5 menit sebelum beraktivitas untuk berdoa dan menyerahkan rencana hari ini kepada Tuhan.",
  prayer: "Tuhan, terima kasih atas rahmat-Mu yang selalu baru setiap pagi. Ajar aku melangkah hari ini dengan hati yang tenang dan berserah penuh kepada-Mu. Amin.",
)
