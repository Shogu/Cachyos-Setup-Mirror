# drag-n-tile-split

Fork personnel de [DragnTile](https://github.com/Z-oops/DragnTile) (Z-oops), pour GNOME 50 et 51, qui corrige les bugs de l'extension d'origine.

**Version documentée : 1.1.0** (version-name `1.1.0`), UUID `drag-n-tile-split@localhost`.

Dans la vue d'ensemble, glisser une fenêtre sur la moitié gauche, droite, haute ou basse d'une autre fenêtre
pour les mettre côte à côte. Redimensionner l'une redimensionne l'autre ; déplacer, maximiser ou fermer l'une
défait la paire.

- **Fenêtres liées** : rappeler ou réduire une fenêtre de la paire fait de même avec l'autre.
- **Séparateur** : poignée entre les deux fenêtres quand la paire a le focus. Glisser pour régler librement,
  cliquer pour passer à 1/2, 2/3 puis 1/3.
- **Aperçu en direct** : la paire apparaît en vignette animée dans la vue d'ensemble (écran principal).

- **UUID :** `drag-n-tile-split@localhost`
- **Préférences :** `gnome-extensions prefs drag-n-tile-split@localhost`

## Installation

```sh
gnome-extensions install --force drag-n-tile-split@localhost.zip
```

Puis se déconnecter et se reconnecter (Wayland), et activer l'extension.

## Modules

| Fichier | Rôle |
| --- | --- |
| `extension.js` | point d'entrée : crée et détruit le contrôleur |
| `lib/tilingController.js` | relie les modules, gère le cycle drop → mise en place → fin |
| `lib/dropZoneMonitor.js` | zones de dépôt et repère visuel pendant le glisser |
| `lib/tilingSession.js` | une paire de fenêtres : disposition, redimensionnement et focus liés, sortie |
| `lib/pairSeparator.js` | poignée déplaçable entre les deux fenêtres |
| `lib/overviewPreview.js` | vignette animée de la paire dans la vue d'ensemble |
| `lib/windowUtils.js` | fonctions utilitaires sur les fenêtres |
| `stylesheet.css` | style de la poignée et de la bulle de proportion |
| `lib/logger.js` | journal de débogage |

## Débogage

Activer « Journal de débogage » dans les préférences, puis :

```sh
journalctl -f -o cat /usr/bin/gnome-shell | grep drag-n-tile-split
```
