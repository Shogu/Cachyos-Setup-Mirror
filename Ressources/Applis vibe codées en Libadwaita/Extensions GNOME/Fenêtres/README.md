# Fenêtres v1.2

Extension GNOME Shell 50 et 51 qui réunit tout ce qui touche aux fenêtres et à la vue d'ensemble.

UUID : `fenetres@ogu`. Tout est activé par défaut, avec les réglages utilisés en décembre 2026 : rien à régler après une réinstallation.

## Remplace

| Ancienne extension | Repris sous le nom |
|---|---|
| `drag-n-tile-split@localhost` (et DragnTile) | Tiling |
| `always-on-top-always-on-top@localhost` | Toujours au premier plan |
| `overview-window-big-icon@localhost` | Grosse icône |
| `session-keeper@altlinux.org` | Session |
| `ui-management@ogu`, fonctions de fenêtres et de vue d'ensemble | Les 10 autres fonctions |

À la première connexion, rien n'est restauré : Session part d'un enregistrement neuf. Elle fonctionne dès la connexion suivante.

Installation, reprise des réglages et suppression des anciennes extensions : voir le README général, à la racine.

## Fonctions

Chacune a son interrupteur. Si l'une échoue au démarrage, les autres fonctionnent quand même.

| Fonction | Clé | Effet |
|---|---|---|
| **Tiling** | `tiling` | Dans la vue d'ensemble, glisser une fenêtre sur le bord d'une autre les met côte à côte |
| **Session** | `session` | Retrouve les applis et les fenêtres à la connexion |
| **Toujours au premier plan** | `always-on-top` | Icône dans la zone des Quick Settings, Super+T, applis épinglées dès l'ouverture |
| **Grosse icône** | `big-icon` | Icône de l'appli en grand sur chaque fenêtre de la vue d'ensemble |
| Ouverture automatique | `auto-activities` | Vue d'ensemble quand l'espace de travail est vide |
| Bord actif | `hot-edge` | Pousser le bas de l'écran ouvre ou ferme la vue d'ensemble |
| Fermeture rapide | `close-from-overview` | Clic du milieu ou Alt+F4 sur une miniature |
| Recherche masquée | `hide-search-entry` | Réapparaît dès qu'on tape |
| Grille des applis épurée | `hide-app-grid-workspaces` | Sans espaces de travail |
| Vignettes masquées | `hide-workspace-thumbnails` | Sans vignettes d'espaces de travail |
| Espaces voisins masqués | `hide-neighbour-workspaces` | Rien sur les côtés |
| Focus | `focus-demanding-windows` | Une fenêtre qui demande l'attention prend le focus |
| Menu des fenêtres | `hide-window-menu-screenshot` | Sans « Capture d'écran » |
| Ondulation masquée | `hide-ripples` | Coins actifs et localisation du pointeur |

### Réglages de Tiling

| Clé | Défaut | Ancienne clé (drag-n-tile-split) |
|---|---|---|
| `tiling-gap` | `10` | `window-gap` |
| `tiling-edge-gap` | `true` | `around` |
| `tiling-minimize-others` | `true` | `minimize-others` |
| `tiling-linked-windows` | `true` | `linked-windows` |
| `tiling-overview-preview` | `true` | `tiling-preview` |

Le journal de débogage a été retiré.

### Session

- **Enregistrement** : continu, une seconde après chaque changement, puis une dernière fois à la fermeture de la session ou à l'arrêt.
- **Restauration** : à la connexion. Applis, place, taille, espace de travail, fenêtre agrandie, réduite, plein écran ou au premier plan, et paire du Tiling. Le contenu des fenêtres dépend de chaque appli.
- **Tuile « Session »** dans les Quick Settings : c'est le même réglage que l'interrupteur des préférences. Coupée, rien n'est restauré à la prochaine connexion, mais l'enregistrement continue.
- **Fichier** : `~/.local/state/fenetres/session.json`.
- Après un verrouillage de l'écran, rien n'est relancé et la paire du Tiling reste liée.

Retiré de l'ancienne extension : enregistrement manuel, modes « Au démarrage », « Notification » et « Jamais », délai, exclusions, page de débogage.

GNOME prépare sa propre restauration de session. Elle est désactivée dans GNOME 51. Le jour où elle sera activée, couper l'une des deux.

### Réglages de Toujours au premier plan

| Clé | Défaut |
|---|---|
| `always-on-top-shortcut-enabled` | `true` |
| `always-on-top-shortcut` | `['<Super>t']` |
| `always-on-top-apps` | Valise |

### Réglages de la grosse icône

`big-icon-size` (128), `big-icon-horizontal` et `big-icon-vertical` (`center`), `big-icon-idle-opacity` (80), `big-icon-hover-opacity` (100).

## Fichiers

| Dossier | Contenu |
|---|---|
| `features.js` | Liste des fonctions et de leurs interrupteurs |
| `lib/tiling/` | Tiling (ex drag-n-tile-split) |
| `lib/session/` | Enregistrement, restauration et tuile Session |
| `lib/premierPlan/` | Toujours au premier plan |
| `lib/vueEnsemble/` | Grosse icône, bord actif, fermeture rapide, éléments masqués |
| `lib/fenetres/` | Focus, menu des fenêtres, ondulation |
| `prefs/` | Liste d'applis des préférences |

## Tests

Testée dans GNOME Shell 51.2 : glisser-déposer du Tiling, paire liée, premier plan (clic, Super+T, ouverture automatique), fermetures, bascule de chaque interrupteur, désactivation et réactivation, Session sur plusieurs connexions de suite avec des applis d'essai. GNOME 50 : déclaré compatible, non testé.

## Origine du code et licences

- DragnTile, Z-oops, GPL-2.0-or-later : https://github.com/Z-oops/DragnTile
- WindowOverlay Icons, Miroslav Sustek, GPL-3.0-or-later : https://github.com/sustmi/gnome-shell-extension-windowoverlay-icons
- Just Perfection, Javad Rahmatzadeh, GPL-3.0-only
- Session Keeper (session-keeper@altlinux.org), GPL-2.0-or-later
- Auto Activities, Hot Edge et Quick Close in Overview

L'ensemble est distribué sous GPL-3.0. Voir `LICENSE`.
