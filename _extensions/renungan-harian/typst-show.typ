#show: doc => renungan-harian(
$if(title)$
  title: [$title$],
$endif$
$if(date)$
  date: [$date$],
$endif$
$if(reading)$
  reading: [$reading$],
$endif$
$if(key-verse.ref)$
  key-verse-ref: [$key-verse.ref$],
$elseif(key-verse-ref)$
  key-verse-ref: [$key-verse-ref$],
$endif$
$if(key-verse.text)$
  key-verse-text: [$key-verse.text$],
$elseif(key-verse-text)$
  key-verse-text: [$key-verse-text$],
$endif$
$if(reflection)$
  reflection: [$reflection$],
$endif$
$if(action)$
  action: [$action$],
$endif$
$if(prayer)$
  prayer: [$prayer$],
$endif$
$if(footer-label)$
  footer-label: [$footer-label$],
$endif$
$if(papersize)$
  paper: "$papersize$",
$endif$
$if(margin)$
  margin: ($for(margin/pairs)$$margin.key$: $margin.value$,$endfor$),
$endif$
$if(mainfont)$
  font: ("$mainfont$",),
$endif$
$if(fontsize)$
  fontsize: $fontsize$,
$endif$
$if(lang)$
  lang: "$lang$",
$endif$
$if(linestretch)$
  linestretch: $linestretch$,
$endif$
  doc,
)
