# Grille

Visionneuse simple de fichiers tableurs, codée avec Claude.

## État

- Paquet présent : `grille-0.2.0-1-x86_64.pkg.tar.zst`. Binaire **Rust** (gtk4-rs 0.11 / gio-rs 0.22), un seul exécutable `usr/bin/grille`. App id `io.gitlab.shogu.Grille`, URL https://gitlab.com/shogu/grille. Dépendances : gtk4, libadwaita, glib2, pango, cairo.
- Aucune source jointe : le code n'est pas lisible ici (binaire compilé). Ne pas inventer de fonctionnalités ; le metainfo se lit avec `bsdtar -xOf <pkg> usr/share/metainfo/io.gitlab.shogu.Grille.metainfo.xml`.
- Formats annoncés par le metainfo du paquet : XLSX, XLS, XLSB, ODS, CSV, en lecture seule, avec export PDF. `README.md` et `docs/11` §11.23 sont alignés sur le paquet 0.2.0 (non testé en session réelle).
