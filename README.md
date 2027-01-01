# Renungan Harian (Quarto Typst Extension)

Custom Quarto format extension (`renungan-harian-typst`) to write daily devotionals in Quarto (`.qmd`) and render them to PDF via Typst using the `ra-001.typ` layout.

## Usage in This Repository

Render the starter document:

```bash
quarto render template.qmd
```

## Installing in Another Project

Install the extension into an existing Quarto project:

```bash
quarto add azral1962/renungan-harian
```

Or create a new project/document from the template:

```bash
quarto use template azral1962/renungan-harian
```

## Supported YAML Frontmatter

| Field | Default | Description |
| --- | --- | --- |
| `title` | — | Devotional title |
| `date` | — | ISO date (e.g. `2027-01-01`) or custom text |
| `date-format` | `"dddd, D MMMM YYYY"` | Date format string (formatted with `lang`) |
| `reading` | — | Daily reading reference shown on top right |
| `key-verse.text` | — | Key verse text shown in the callout box (flat fallback: `key-verse-text`) |
| `key-verse.ref` | — | Key verse citation shown below the verse (flat fallback: `key-verse-ref`) |
| `reflection` | — | Content for *Pertanyaan Refleksi* |
| `action` | — | Content for *Langkah Hari Ini* |
| `prayer` | — | Content for *Doa Singkat* (italicized) |
| `footer-label` | `"Renungan Harian"` | Text displayed before the page number in the footer |
| `papersize` | `a5` | Typst paper size |
| `margin` | `1.6cm` all sides | Map of page margins (`top`, `bottom`, `left`, `right`) |
| `mainfont` | Typst default | Optional font family name |
| `fontsize` | `10pt` | Base body font size |
| `lang` | `id` | Language code |
| `linestretch` | `1` | Line leading multiplier (`linestretch * 0.65em`) |

## Example

See [template.qmd](template.qmd) for a complete example matching [ra-001.typ](ra-001.typ).
