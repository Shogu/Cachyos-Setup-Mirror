# Dactylo — documentation et développement

Traitement de texte GNOME en Rust, GTK4/libadwaita, version personnelle (en français) d'un fork
basé sur **Leaf** de [frandavid100/leaf](https://github.com/frandavid100/leaf) (GPL-3.0), dont le
moteur documentaire est **WordCraft** (rev
`62943b41be4b0a51aec895e7b52c35104e2418c8`). L'application et le paquet s'appellent **Dactylo**.
La documentation utilisateur de référence est le [README Dactylo](README.md).

## État du dossier

- Paquet livré : `dactylo-1.0.0-2-x86_64.pkg.tar.zst` (`pkgname=dactylo`), qui **remplace** l'ancien
  paquet `dactylo` (0.21.3, Rust/letters-core) et l'ancien paquet `leaf`. App id
  `io.github.frandavid100.leaf`, commande `dactylo`, lien `/usr/bin/dactylo` → `/opt/dactylo/bin/dactylo`.
  Licence GPL-3.0-or-later. `provides`/`replaces`/`conflict` = `leaf`.
- Purpose perso : le moteur WordCraft n'est **pas** modifié — seul l'hôte GTK (`src/gnome/*`) l'est.
- Sources : archive `dactylo-1.0.0-sources.tar.gz` (contenu à plat), qui contient `README.md`,
  `MEMO-TECHNIQUE.md` (mémo pour reporter les changements), `dactylo-ogu.patch` (diff de la version
  perso, hors `main`), le catalogue `fr.po` (traduction française) et les icônes `icone-dactylo*.svg`.
- `Modeles/` : modèles de cours DOCX (archive `.tar.xz`) + leur README.
- `screens/09-Dactylo.png` : capture de l'application.
- README et `docs/11` sont alignés sur le paquet 1.0.0-2.

## Architecture et compilation

- Rust, GTK4/libadwaita (`gtk4-rs` 0.10 / `libadwaita-rs` 0.8). Binaires :
  `wordcraft` (app), `wordcraft-cli` (CLI/MCP).
- Binaire GNOME : `cargo build --release --features gui --bin wordcraft-gnome`
  → `target/release/wordcraft-gnome` (renommé `dactylo` pour l'empaquetage).
  Profil release : thin LTO + codegen-units=1 (≈15-25 min à froid).
- Dépendances système de build : `gtk4 libadwaita` (Arch) ; runtime déclarées :
  `gtk4 libadwaita pango cairo gdk-pixbuf2 graphene glib2` ; optdepend :
  `tesseract` + `tesseract-data-fra` (OCR images/PDF), `poppler` + `poppler-glib`
  (ouverture PDF, livret), `ghostscript` (PDF allégés).
- Empaquetage pacman sans makepkg : `tar --owner=0 --group=0 --numeric-owner
  -cf - .PKGINFO opt usr | zstd -19 -T0` (arborescence `/opt/dactylo/...`,
  `.PKGINFO` à la racine de l'archive).

## Reporter les changements sur une nouvelle version

Memo technique détaillée dans `MEMO-TECHNIQUE.md` (liste de contrôle §« Reporter sur une nouvelle
version ») : `git apply --3way dactylo-ogu.patch`, puis corriger à la main en cherchant les
ancres listées (`add_bottom_bar`, `pan-up-symbolic`, `fn hide_later`, `fn draw_scale`,
`fn margin_at`, `show_section_properties`, `header.pack_start(&top_history)`, etc.). Mettre à jour
`fr.po` (nouveaux msgid) et recompiler le `.mo`. Chasser toute référence aux anciennes versions.

## Principes à préserver

- Ne rien toucher au moteur WordCraft ; ne modifier que l'hôte GTK.
- Interface native GNOME, sobre, GTK4/libadwaita.
- Toute insertion (OCR, frise, PDF) doit être une opération annulable en un
  `Ctrl+Z` (`operations::atomic`).
- La page de l'éditeur n'est pas une maquette exacte de la pagination PDF.
- Textes d'interface : via le système gettext (`po/messages.rs`, catalogue `leaf`),
  langues anglais/espagnol/français.

## Limites documentées

- OCR prévu pour le texte imprimé (Tesseract `fra|eng`), pas la manuscrite.
- OCR non branché sur le collage du presse-papiers (pas de fichier).
- En mode texte PDF, `clean()` recolle les lignes courtes consécutives
  (titres, fiches) en un paragraphe.

## Licence

GPL-3.0-or-later (Leaf / WordCraft).
