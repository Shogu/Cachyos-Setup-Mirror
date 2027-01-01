# Leaf (version perso) — documentation et développement

Traitement de texte GNOME en Rust, GTK4/libadwaita, basé sur **Leaf** de
[frandavid100/leaf](https://github.com/frandavid100/leaf) (GPL-3.0), dont le
moteur documentaire est **WordCraft** (rev
`62943b41be4b0a51aec895e7b52c35104e2418c8`). C'est la version personnelle de
l'utilisatrice : interface et correcteur **en français**, barre d'outils en
haut (îlots nommés), règle fixe, page toujours claire, OCR des images, bouton
Mise en page, Nouvel onglet / Ouvrir, ouverture des PDF (OCR si scan), livret
de séquence, frise chronologique, « Enregistrer en DOCX et PDF », PDF allégés à
l'export, double clic sur le titre pour nommer. La documentation utilisateur de
référence est le [README Leaf](README.md).

## État du dossier

- Paquet livré : `leaf-0.1.0.beta.1-14-x86_64.pkg.tar.zst` (`pkgname=leaf`,
  app id `io.github.frandavid100.leaf`, commande `leaf`, binaire installé sous
  `/opt/leaf/bin/leaf` via le lien `/usr/bin/leaf`). Licence GPL-3.0-or-later.
- Purpose perso : le moteur WordCraft n'est **pas** modifié — seul l'hôte GTK
  de Leaf (`src/gnome/*`) l'est.
- Sources de la version perso : archive `leaf-ogu-docs.zip`, qui contient
  `README.md`, `MEMO-TECHNIQUE.md` (mémo pour reporter les changements sur une
  nouvelle version), `leaf-ogu.patch` (diff de la branche `barre-en-haut` sur
  `main`), le catalogue `fr.po` (traduction française) et les icônes
  `icone-leaf*.svg`.
- README et `docs/11` doivent être alignés sur le paquet 0.1.0.beta.1-14.

## Architecture et compilation

- Rust, GTK4/libadwaita (`gtk4-rs` 0.10 / `libadwaita-rs` 0.8). Binaires :
  `wordcraft` (app), `wordcraft-cli` (CLI/MCP).
- Binaire GNOME : `cargo build --release --features gui --bin wordcraft-gnome`
  → `target/release/wordcraft-gnome` (renommé `leaf` pour l'empaquetage).
  Profil release : thin LTO + codegen-units=1 (≈15-25 min à froid).
- Dépendances système de build : `gtk4 libadwaita` (Arch) ; runtime déclarées :
  `gtk4 libadwaita pango cairo gdk-pixbuf2 graphene glib2` ; optdepend :
  `tesseract` + `tesseract-data-fra` (OCR images/PDF), `poppler` + `poppler-glib`
  (ouverture PDF, livret).
- Empaquetage pacman sans makepkg : `tar --owner=0 --group=0 --numeric-owner
  -cf - .PKGINFO opt usr | zstd -19 -T0` (arborescence `/opt/leaf/...`,
  `.PKGINFO` à la racine de l'archive).

## Reporter les changements sur un nouveau Leaf

Memo technique détaillée dans `MEMO-TECHNIQUE.md` (liste de contrôle §«
Reporter sur une nouvelle version de Leaf ») :
`git apply --3way leaf-ogu.patch`, puis corriger à la main en cherchant les
ancres listées (`add_bottom_bar`, `pan-up-symbolic`, `fn hide_later`,
`fn draw_scale`, `fn margin_at`, `show_section_properties`,
`header.pack_start(&top_history)`, etc.). Mettre à jour `fr.po` (nouveaux
msgid) et recompiler `leaf.mo`. Chasser toute référence aux anciennes versions.

## Principes à préserver

- Ne rien toucher au moteur WordCraft ; ne modifier que l'hôte GTK.
- Interface native GNOME, sobre, GTK4/libadwaita.
- Toute insertion (OCR, frise, PDF) doit être une opération annulable en un
  `Ctrl+Z` (`operations::atomic`).
- La page de l'éditeur n'est pas une maquette exacte de la pagination PDF.
- Textes d'interface : via le système gettext (`po/messages.rs`, catalogue
  `leaf`), langues anglais/espagnol/français.

## Limites documentées

- OCR prévu pour le texte imprimé (Tesseract `fra|eng`), pas la manuscrite.
- OCR non branché sur le collage du presse-papiers (pas de fichier).
- En mode texte PDF, `clean()` recolle les lignes courtes consécutives
  (titres, fiches) en un paragraphe.

## Licence

GPL-3.0-or-later (Leaf / WordCraft).
