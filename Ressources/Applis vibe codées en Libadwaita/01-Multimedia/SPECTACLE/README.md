# SPECTACLE

**SPECTACLE** est un lecteur YouTube qui permet de suivre un contenu **avec ou sans vidéo**. Il propose également une fonction appelée **Rideau** (son seul).

**Version fournie : `0.6.1`** (paquet `spectacle-ogu-0.6.1-1-any.pkg.tar.zst` et sources `spectacle-ogu-0.6.1-sources.tar.gz`).

## Nouveautés notables

- **Fluidité de lecture** : rendu et transitions plus fluides pendant la lecture.
- **Saut dans la vidéo** : navigation plus réactive dans la timeline du lecteur (aller-retour, positions précises de la lecture).
- **Filtre « Albums »** : bascule **Vidéos / Albums** en haut des résultats de recherche. En mode Albums, Spectacle cherche les albums officiels « Artiste - Topic » (playlists `OLAK5uy_…`), via YouTube Music par yt-dlp d'abord, avec une recherche de playlists en repli. Un clic ouvre l'album ; **Tout lire** l'enchaîne en lecture continue.
- **Radios sans fin** : « Lancer une radio » dans le menu d'un titre (ou bouton radio de la barre de lecture). Spectacle charge le mix YouTube (`RD<id>`), l'enchaîne sans fin, et le réapprovisionne depuis le **dernier titre joué**, sans doublons.

## Ressources

Le paquet de l'application et, le cas échéant, ses sources pourront être déposés manuellement dans ce dossier.

Les informations détaillées sur les commandes, les dépendances et la procédure d’installation seront ajoutées à partir du README technique de l’application.
