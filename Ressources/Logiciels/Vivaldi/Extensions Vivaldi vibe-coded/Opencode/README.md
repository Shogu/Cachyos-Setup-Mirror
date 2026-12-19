# Extension Vivaldi — Envoyer vers OpenCode

Extension compagnon de **OpenCode Desktop** : elle envoie la page consultée (URL) ou une sélection de texte vers une **nouvelle session dédiée** dans OpenCode Desktop.

- le bouton de la barre d’outils : l’URL de l’onglet courant, enrichie de la sélection de texte le cas échéant ;
- le menu contextuel **« Analyser la page avec OpenCode »** (clic droit sur une page) : l’URL de la page ;
- le menu contextuel **« Envoyer la sélection vers OpenCode »** (texte sélectionné) : la sélection.

## Deux éléments à déposer dans ce dossier

1. **Le paquet Arch `opencode-vivaldi-*.pkg.tar.zst`** — le **host** de messagerie native. Il reçoit le message de l’extension, crée la session OpenCode via l’API (`opencode pair`) puis l’ouvre dans OpenCode Desktop (lien `opencode://session/<id>`).
2. **L’archivage compressé `vivaldi-opencode-*.zip`** — l’extension Vivaldi elle-même.

## Installation — deux étapes

### 1. Installer le host (paquet Arch)

Depuis ce dossier :

```fish
sudo pacman -U ./opencode-vivaldi-1.0-1-any.pkg.tar.zst
```

Le paquet installe le binaire `opencode-vivaldi-host` et son manifeste de messagerie native.

### 2. Décompresser et charger l’extension

Décompresser l’archive `vivaldi-opencode-1.0.zip` (dans un dossier, par exemple ici) :

```fish
unzip vivaldi-opencode-1.0.zip -d .
```

Le dossier extrait `vivaldi-opencode/` apparaît alors. Puis charger ce dossier depuis `vivaldi://extensions` en **mode développeur** (**Charger l’extension décompressée**).

## Prérequis

- **OpenCode Desktop** installé et configuré (`opencode desktop`).
- Le host doit être installé **sur la même machine que Vivaldi** pour que la messagerie native fonctionne.

## Vérification

Sans OpenCode Desktop lancé au moment de l’envoi, l’icône de l’extension affiche un badge **« ! »** et une infobulle décrivant l’erreur (ex. OpenCode non joignable).

## Désinstallation

```fish
sudo pacman -R opencode-vivaldi
```

Puis retirer le dossier décompressé `vivaldi-opencode/` et l’extension depuis `vivaldi://extensions`.

---

Voir aussi [13.7 — Envoyer vers OpenCode, extension compagnon](../../../../docs/13-vivaldi.md#137--envoyer-vers-opencode--extension-compagnon-pour-opencode-desktop) et [11.33 — Perceptron (dépréciée) — remplacée par OpenCode Desktop](../../../../docs/11-applications-vibe-coded.md#1133--perceptron--interface-gnome-pour-opencode).
