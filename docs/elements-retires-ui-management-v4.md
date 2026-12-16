# UI Management : éléments retirés et où les retrouver

> **État — décembre 2026.** UI Management (v3) est **désinstallée** du setup. Toutes ses fonctions ou réglages sont repris par les extensions maison **Fenêtres**, **Topbar** et **Quick Settings** (voir [8 — Extensions GNOME](08-gnome-extensions.md)), ou retirés parce qu'ils ne servaient plus.
>
> Les interrupteurs correspondants vivent maintenant dans Fenêtres, Topbar et Quick Settings. Le zip de la v3 (`UI-Management-3.zip`) est conservé dans [les archives — UI Management](../Ressources/Archives/Extensions%20GNOME/UI%20Management/) comme filet de sécurité.

Version 3 → version 4, décembre 2026. Environ 6 500 lignes → moins de 700 (code, styles et réglages).

La version 3 est la dernière à contenir tout ce qui est listé ici.

## 1. Toujours appliqué, sans rien régler

Ces comportements sont activés par défaut dans l'extension. Après une réinstallation du système, il suffit d'installer et d'activer l'extension. Chacun a son interrupteur dans les préférences.

| Clé | Effet | Ira dans |
|---|---|---|
| `auto-activities` | Ouvre la vue d'ensemble quand l'espace de travail est vide, la ferme quand une fenêtre s'ouvre | Fenêtres |
| `hot-edge` | Pousser le pointeur contre le bas de l'écran ouvre ou ferme la vue d'ensemble | Fenêtres |
| `close-from-overview` | Clic du milieu ou Alt+F4 sur une miniature : ferme la fenêtre | Fenêtres |
| `focus-demanding-windows` | Donne le focus aux fenêtres qui demandent l'attention | Fenêtres |
| `hide-search-entry` | Barre de recherche masquée tant qu'on ne tape rien | Fenêtres |
| `hide-app-grid-workspaces` | Pas d'espaces de travail dans la grille des applications | Fenêtres |
| `hide-workspace-thumbnails` | Pas de vignettes d'espaces de travail | Fenêtres |
| `hide-neighbour-workspaces` | Espaces de travail voisins non visibles sur les côtés | Fenêtres |
| `hide-ripples` | Pas d'ondulation | Fenêtres |
| `hide-window-menu-screenshot` | Pas de « Capture d'écran » dans le menu des fenêtres | Fenêtres |
| `hide-activities-button` | Bouton Activités masqué | Topbar |
| `hide-keyboard-layout` | Disposition du clavier masquée | Topbar |
| `hide-accessibility-menu` | Menu Accessibilité masqué | Topbar |
| `hide-weather` | Météo masquée dans le calendrier | Topbar |
| `hide-world-clocks` | Horloges mondiales masquées dans le calendrier | Topbar |
| `hide-do-not-disturb-tile` | Tuile Ne pas déranger masquée | Quick Settings |
| `hide-airplane-mode-tile` | Tuile Mode avion masquée | Quick Settings |

## 2. Retiré, mais réglé autrement que par défaut dans la v3

| Réglage v3 | Valeur | Pourquoi il n'est plus nécessaire |
|---|---|---|
| `quick-settings-night-light` | `false` | Quick Settings remplace déjà la tuile native (`night-light-split`, actif par défaut) |
| `invert-calendar-column-items` | `true` | Ne déplaçait plus que la date sous le calendrier, que Topbar masque déjà (`hide-today-date`, actif par défaut) |
| `panel-in-overview` | `false` | Sans effet tant que le panneau est affiché (`panel` = `true`) |

À savoir : si `night-light-split` ou `hide-today-date` est désactivé un jour, l'élément natif réapparaît.

## 3. Retiré : réglages restés à la valeur de GNOME

Aucun effet visible, puisqu'ils ne changeaient rien.

**Barre du haut** : `panel`, `top-panel-position`, `clock-menu`, `clock-menu-position`, `clock-menu-position-offset`, `quick-settings`, `panel-notification-icon`, `power-icon`, `calendar`, `events-button`, `screen-sharing-indicator`, `screen-recording-indicator`, `accent-color-icon`, `quick-settings-dark-mode`, `quick-settings-backlight`

**Vue d'ensemble** : `dash`, `dash-separator`, `dash-app-running`, `dash-icon-size`, `show-apps-button`, `window-picker-icon`, `window-preview-caption`, `window-preview-close-button`, `controls-manager-spacing-size`, `workspace-thumbnail-to-main-view`, `workspace-switcher-should-show`

**Fenêtres et clavier** : `osd`, `workspace-popup`, `background-menu`, `window-menu`, `workspace-wrap-around`, `window-maximized-on-create`, `overlay-key`, `double-super-to-appgrid`, `switcher-popup-delay`, `startup-status`

## 4. Retiré : réglages cassés ou mal étiquetés

| Réglage v3 | Problème |
|---|---|
| `panel-size`, `panel-icon-size`, `panel-button-padding-size`, `panel-indicator-padding-size` | Déjà absents des préférences, remis à zéro à chaque démarrage |
| `alt-tab-window-preview-size`, `alt-tab-small-icon-size`, `alt-tab-icon-size` | Aucun effet |
| `type-to-search` | Impossible à désactiver sous GNOME 51 |
| `animation` | « Lente » donnait une animation très rapide ; rallumait aussi les animations à chaque déverrouillage |
| `workspace-switcher-size` | « Grand » rétrécissait le sélecteur |
| `workspace-background-corner-size` | « 8 » et « 16 » donnaient 1 et 2 pixels |
| `osd-position` | « Centre » affichait l'OSD en haut |
| `notification-banner-position` | Deux positions sur six fausses |

Les animations se règlent maintenant uniquement dans GNOME (Paramètres → Accessibilité) ou dans [Energie](11-applications-vibe-coded.md#1145--energie).

## 5. Retiré : réglages fins, devenus des valeurs fixes

Tous étaient à leur valeur par défaut.

| Module | Valeur fixe dans la v4 | Fichier |
|---|---|---|
| Auto Activities | Espace de travail actif seulement, fenêtres hors barre des tâches ignorées, fenêtres minimisées comptées comme présentes, délai de 100 ms | `lib/fenetres/autoActivities.js` |
| Hot Edge | Pression de 150 px, toute la largeur, tous les écrans, inactif pendant un clic ou en plein écran | `lib/fenetres/hotEdges.js` |
| Quick Close | Bouton du milieu, sans Maj ni Ctrl, clavier autorisé | `lib/fenetres/closeFromOverview.js` |

## 6. Revenir à la version 3

1. `gnome-extensions install --force UI-Management-3.zip` (archive conservée dans [les archives](../Ressources/Archives/Extensions%20GNOME/UI%20Management/)).
2. Fermer la session et la rouvrir.
3. Remettre les trois valeurs de la partie 2 dans les préférences, si besoin.

## Origine du code

Dérivé de Just Perfection, Auto Activities, Hot Edge et Quick Close in Overview, sous licence GPL-3.0.
