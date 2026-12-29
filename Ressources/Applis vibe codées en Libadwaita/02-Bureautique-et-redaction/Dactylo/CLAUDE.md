# Dactylo — documentation et développement

Traitement de texte GNOME en Rust, GTK4/libadwaita, basé sur `letters-core` de [gtk-office-suite](https://github.com/tuna-os/gtk-office-suite) (GPL-3.0). La documentation utilisateur de référence est le [README Dactylo](README.md).

## État du dossier

- Paquet livré : `dactylo-0.21.3-1-x86_64.pkg.tar.zst` (`pkgname=dactylo`, `provides`/`replaces` = `samizdat`). App id `io.gitlab.shogu.Dactylo`, commande `dactylo`, URL https://gitlab.com/shogu/dactylo. Polices Luciole et OpenDyslexic embarquées dans `usr/share/fonts/dactylo/`.
- Sources jointes : `dactylo-0.21.3-sources.tar.gz` (workspace Cargo : `crates/suite-common-core`, `crates/letters-core`, `app`).
- `Modeles/` : modèles de cours DOCX (archive `.tar.xz`) + leur README.
- README et `docs/11` §11.24 alignés sur le paquet 0.21.3. Les nouveautés 0.21.2–0.21.3 sont documentées dans le README : puces personnalisées, taille des lignes vides, retrait/centrage des tableaux DOCX et fins de section continues. Le `README.md` interne de l'archive de sources s'intitule encore « Samizdat ».
- Modèles : `~/.local/share/dactylo/modeles` (`app/src/store.rs`, `DIR = "dactylo"`).

## Architecture et compilation

- Rust, GTK4/libadwaita (`gtk4-rs` / `libadwaita-rs`), éditeur basé sur `GtkTextView`.
- Moteur documentaire : `letters-core` de gtk-office-suite, avec correctifs locaux ; tests de corpus dans `crates/letters-core/tests/`.
- Toute commande doit passer par le modèle de document et pouvoir être annulée en un seul `Ctrl+Z` lorsque la fonctionnalité est conçue comme une opération atomique.
- Compilation : `cargo build --release` ; tests : `xvfb-run cargo test -p dactylo` (et `-p letters-core`). Le `[patch.crates-io]` du `Cargo.toml` racine (fork épinglé d'`oxml-layout`) est indispensable. Les tests GTK ont besoin d'un affichage. Aucun `PKGBUILD` n'est joint aux sources.
- Dépendances runtime déclarées : gtk4, libadwaita, poppler-glib, libavif, curl, hunspell + hunspell-fr, **tesseract + tesseract-data-fra** (OCR français) ; `abiword` optionnel (ouverture .doc/.rtf).

## Principes à préserver

- Garder une interface native GNOME, sobre, en GTK4/libadwaita.
- Préserver le texte sélectionné lors des changements de police, taille et couleur.
- L'OCR doit rester non bloquant, nettoyer les césures et respecter les listes, puis insérer le résultat comme une seule opération annulable.
- L'aperçu ne doit pas ralentir la frappe : temporiser le rendu après la dernière touche et ne dessiner que les pages visibles.
- Maintenir la cohérence du modèle de document, des exports DOCX/ODT/PDF et de l'annulation/rétablissement.
- Ne pas présenter la page de l'éditeur comme une maquette exacte de la pagination PDF ; c'est l'aperçu paginé qui fait foi.

## Limites documentées

- OCR prévu pour le texte imprimé ; écriture manuscrite non prise en charge et colonnes multiples complexes moins fiables.
- Dans l'éditeur, les tableaux sont représentés en grille de texte ; les exports contiennent de vrais tableaux.
- Les images et cartouches restent dans le fil du texte ; pas de placement flottant libre.
- Pas de commentaires ni de suivi des modifications.

## Licence

GPL-3.0-or-later.
