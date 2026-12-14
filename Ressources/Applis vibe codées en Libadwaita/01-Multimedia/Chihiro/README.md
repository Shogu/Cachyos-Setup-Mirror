# Chihiro

**Chihiro** est une application d’ambiance de travail dans l’esprit de **Lofi Girl**, pensée pour accompagner les sessions de concentration : une fenêtre GTK4 standard sans barre de titre (260×225 au lancement, à glisser dans un coin) avec une vidéo locale muette de Chihiro en plein cadre, en boucle sans coupure, et le direct audio de Lofi Girl en bande son.

Le paquet intègre également une extension GNOME Shell qui ajoute une bascule de lancement dans les réglages rapides. Son UUID est `chihiro-quicksettings-launch-toggle@ogu`.

## Installation

Le paquet Arch `chihiro-0.10.0-1-any.pkg.tar.zst` est fourni dans ce dossier ; l’installer depuis celui-ci :

```fish
sudo pacman -U ./chihiro-0.10.0-1-any.pkg.tar.zst
```

## Activer l’extension GNOME

Après l’installation :

1. **Déconnecte-toi de GNOME puis reconnecte-toi.** Sous Wayland, GNOME Shell ne découvre les nouvelles extensions qu’à l’ouverture de session.
2. Active la bascule intégrée dans les réglages rapides :

```fish
gnome-extensions enable chihiro-quicksettings-launch-toggle@ogu
```

L’extension est fournie avec le paquet Chihiro ; il n’est pas nécessaire de l’installer séparément.

## Ressources

Le dossier contient le paquet `chihiro-0.10.0-1-any.pkg.tar.zst`, ses sources `chihiro-0.10.0-sources.tar.gz`, le `PKGBUILD-chihiro` et `chihiro.install`. Le `PKGBUILD-chihiro` joint est aligné sur cette version (`pkgrel=1`).
