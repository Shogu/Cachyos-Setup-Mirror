# Panel corners rounded

Coins arrondis noirs de 12 px sous la barre supérieure et aux angles des écrans (GNOME Shell 46 à 51), sans aucun réglage.

**Version documentée : 2** (`version: 2`), UUID `panel-corners-rounded@ogu`.

Dérivé de [Panel corners](https://github.com/aunetx/panel-corners) (aunetx, GPL-3.0), publié sous la même licence. Fork corrigé pour une meilleure stabilité :

- coins créés une seule fois (pas de destruction/recréation à chaque changement de moniteur ou de zone de travail) ;
- aucune allocation hors de la scène ;
- tous les signaux déconnectés dans `disable()`.

- **UUID :** `panel-corners-rounded@ogu`
- **Compatibilité :** GNOME Shell 46 à 51
- **Réglages :** aucun

## Installation

```sh
gnome-extensions install -f panel-corners-rounded@ogu.shell-extension.zip
```

Sous Wayland, se déconnecter puis se reconnecter, puis activer l'extension.
