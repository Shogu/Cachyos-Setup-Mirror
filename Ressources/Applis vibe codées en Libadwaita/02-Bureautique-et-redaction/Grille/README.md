# Grille

Visionneuse simple de fichiers tableurs, codée avec **Claude**. Application **Rust** GTK4/libadwaita, en **lecture seule**.

D’après les métadonnées du paquet, Grille affiche les classeurs **XLSX, XLS, XLSB, ODS** et les fichiers **CSV**, feuille par feuille, montre la valeur et la formule de la cellule cliquée, et exporte le classeur en **PDF**.

## Paquet fourni

`grille-0.2.0-1-x86_64.pkg.tar.zst` — app id `io.gitlab.shogu.Grille`, commande `grille`, licence GPL-3.0-or-later. Dépendances : gtk4, libadwaita, glib2, pango, cairo. Les sources ne sont pas jointes.

## Installation

Depuis ce dossier :

```fish
sudo pacman -U ./grille-0.2.0-1-x86_64.pkg.tar.zst
```

Lancement : `grille`, ou **Grille** depuis la vue des applications.

## Désinstallation

```fish
sudo pacman -R grille
```

Paquet inspecté (métadonnées, fichiers installés) ; fonctionnement non vérifié en session GNOME réelle lors de cette mise à jour de la documentation.
