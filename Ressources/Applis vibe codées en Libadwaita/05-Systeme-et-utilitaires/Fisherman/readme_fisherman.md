# Fisherman

![Interface de Fisherman](../../screenshots/vibe-coded/fisherman.png)


Application vibe codée en Libadwaita pour gérer les fichiers de configuration de Fish, notamment `config.fish` et les fonctions.

**Paquet fourni : `fisherman-0.3.1-6-any.pkg.tar.zst`.**

Le paquet a été reconstruit le 14/11/2026 avec un contenu identique : il contenait deux `.PKGINFO`, ce qui doublait les dépendances dans pacman. Packager : Ogu.

## Installation

```fish
sudo pacman -U ./fisherman-0.3.1-6-any.pkg.tar.zst
```

## Désinstallation

```fish
sudo pacman -Rns fisherman
```

## Révision 0.3.1-8

**Import automatique des fonctions** : quand un fichier à l’extension `*.fish` est importé, Fisherman installe automatiquement la fonction correspondante (la dépose dans le répertoire des fonctions Fish et la rend disponible immédiatement).

## Révision 0.1.8-2

Nouvelle icône poisson inspirée de Fish, en PNG transparent 512 × 512 installé dans hicolor. Le code de la version 0.1.8 est conservé.
