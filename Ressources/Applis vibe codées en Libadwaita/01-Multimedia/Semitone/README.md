# Semitone

**Semitone** est un lecteur musical GTK4/libadwaita écrit en Vala. C’est un fork de [Gapless](https://gitlab.com/Lalaggi/semitone/-/tree/main), dans la lignée de G4Music. Le fork a été compilé avec **Claude** pour le setup CachyOS et remplace le paquet `gapless`.

## Fonctions

- Lecture audio sans blanc entre les morceaux (*gapless*) via GStreamer.
- Paroles synchronisées au format LRC, avec 13 fournisseurs annoncés par le projet.
- Égaliseur à six bandes.
- Prise en charge de ReplayGain.
- Gestion des playlists.
- Intégration MPRIS pour le contrôle depuis GNOME et les commandes multimédias.

## Version fournie

`semitone-1.5.1-12-x86_64.pkg.tar.zst` (compilé pour Arch/CachyOS x86_64), avec l’archive des sources `semitone-1.5.1-12-sources.tar.gz`.

## Installation du paquet compilé

Ouvrir un terminal dans ce dossier et exécuter :

```fish
set paquets_semitone (find . -maxdepth 1 -type f -name 'semitone*.pkg.tar.zst')
if test (count $paquets_semitone) -eq 1
    sudo pacman -U "$paquets_semitone[1]"
else
    echo 'Conserver un seul paquet Semitone dans ce dossier avant installation.'
end
```

## Projet source

- [Semitone — dépôt GitLab](https://gitlab.com/Lalaggi/semitone/-/tree/main)

Semitone est distribué comme fork du projet source ; consulter le dépôt pour les informations à jour sur le code, les dépendances, la licence et la compilation.
