# Showtime (version Ogu)

Le lecteur vidéo de GNOME, réécrit en C à partir de Showtime 50.1.1. Même interface, sans Python ; seules les deux icônes de saut « 10 » ont cédé la place à des flèches doubles. Paquet : `showtime-ogu`, qui remplace `showtime`.

L'identifiant `org.gnome.Showtime` ne change pas : associations de fichiers, historique de reprise et extensions continuent de fonctionner.

## Ce qui était un correctif et ne l'est plus

`patch_showtime.py`, `window.py` et `main.py` sont inutiles : tout est dans l'appli, et une mise à jour du système ne l'efface plus.

- **Fenêtre unique** : une nouvelle vidéo remplace la précédente. Ctrl+N ouvre une vraie nouvelle fenêtre.
- **Sous-titres** : `video.fr.srt`, sinon `video.srt`, chargés tout seuls.
- **Suppr** : met la vidéo à la corbeille, après confirmation (aussi dans le menu principal).

| Touche | Effet |
|---|---|
| ← / → et boutons à l'écran | 1 % de la durée, 5 s au minimum |
| ↓ / ↑ | 5 % de la durée, 30 s au minimum |
| Maj + ← / → | 10 s, pour réécouter une phrase |
| Ctrl + ↑ / ↓, + / − | volume |
| Espace, F, M | pause, plein écran, muet |
| [ / ] | vitesse |

## Différences avec Showtime

- Le premier chargement de GStreamer attend la première vidéo.
- La barre de lecture n'est plus redessinée quand les commandes sont cachées.
- Retirés : installation de codecs manquants depuis l'appli (le nom du codec s'affiche), journal de débogage.
- `gst-plugin-va` et `gst-libav` sont installés d'office : décodage par la puce graphique, sinon par le processeur, sans réglage.
- Traduction : français et anglais seulement.

## Code

| Fichier | Rôle |
|---|---|
| `src/main.c` | appli, fenêtre unique |
| `src/window.c` | commandes, menus, raccourcis |
| `src/player.c` | lecture (GstPlay) |
| `src/history.c` | positions de reprise, même fichier que Showtime |
| `src/mpris.c` | commandes multimédias du bureau |
| `ui/` | interface (Blueprint) et style d'origine |

Licence GPL-3.0-or-later, comme Showtime (kramo).
