# Synapse — interface GNOME pour claude.ai

**Synapse** est une interface GTK4/libadwaita pour [claude.ai](https://claude.ai), appli sœur de **Perceptron**. Elle ouvre claude.ai dans une vue **WebKitGTK 6.0**, au sein d’une fenêtre GNOME native. Comme Perceptron, l’appli se connecte au service Web officiel ; les modèles, les conversations et les sessions restent gérés par le site.

Version fournie : `1.2.9-5` (paquet et sources `synapse-ogu-1.2.9-5-sources.tar.gz`). Le paquet Arch porte le nom **`synapse-ogu`** pour éviter toute confusion avec le lanceur sémantique `synapse` présent dans les dépôts Arch.

## Dépendances

Dépendances système :

- `python`
- `python-gobject`
- `gtk4`
- `libadwaita`
- `webkitgtk-6.0`
- `libsoup3`

## Installation et lancement

Le paquet Arch compilé est fourni dans ce dossier. Depuis la racine du dépôt :

```fish
set paquets_synapse (find "Ressources/Applis vibe codées en Libadwaita/05-Systeme-et-utilitaires/Synapse" -maxdepth 1 -type f -name 'synapse*.pkg.tar.zst')
if test (count $paquets_synapse) -eq 1
    sudo pacman -U "$paquets_synapse[1]"
else
    echo 'Conserver un seul paquet synapse*.pkg.tar.zst dans ce dossier.'
end
```

Lancer ensuite Synapse depuis la grille d’applications GNOME.

Pour désinstaller :

```fish
sudo pacman -Rns synapse-ogu
```
