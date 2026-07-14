# Slide Library

A collection of independent Typst presentations sharing one Tufte-inspired, pastel-purple visual system.

```text
slides/
├── shared/
│   └── theme.typ             # Shared layouts, typography, pastel-purple palette
└── decks/
    ├── TEMPLATE.typ          # Reference for a new deck
    └── starter/              # Current example presentation
        ├── main.typ          # This deck's entry point and slide order
        ├── sections/         # Content groups inside this deck
        ├── assets/
        │   ├── images/       # This deck's figures and photos
        │   └── data/         # This deck's CSV, JSON, and source data
        └── build/            # This deck's generated files; do not edit
```

## New presentation

Copy `decks/starter/` to `decks/<deck-name>/`. Remove or replace its sample `sections/`, keep its `main.typ`, and update the imported section functions in presentation order. Every deck automatically uses the shared theme:

```typst
#import "../../shared/theme.typ": *
#show: base
```

Keep deck-specific source material within that deck’s `assets/`; never mix sources between presentations.

## Add a section to one deck

1. Create `decks/<deck-name>/sections/03-results.typ`.
2. Import `../../shared/theme.typ` only if the section is compiled independently; otherwise `main.typ` already provides its functions.
3. Export one section function, e.g. `#let results() = { ... }`.
4. Import and call it from that deck's `main.typ`.

Shared components: `title-slide`, `section-slide`, `evidence-slide`, `comparison`, `ranked-bars`, `close-slide`, and `rail`.

## Develop

Typst App: upload a specific `decks/<deck-name>/` directory together with `shared/theme.typ`, preserving the relative path. Open its `main.typ`; 16:9 enables **Present** mode.

Local watch for the starter deck:

```sh
typst watch slides/decks/starter/main.typ slides/decks/starter/build/main.pdf
```

```sh
typst compile slides/decks/starter/main.typ slides/decks/starter/build/slide-{n}.png --format png --ppi 144
```

Shared palette: paper `#FAF7FF`, ink `#4C3B69`, purple `#B59AE6`, deep purple `#73559F`.
