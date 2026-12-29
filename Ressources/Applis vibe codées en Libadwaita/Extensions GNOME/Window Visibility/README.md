# Window Visibility v1.4

Extension GNOME Shell 50/51. Le raccourci **Super+Q** :

- **cache** les fenêtres des applis choisies, sans les déplacer ni les minimiser ;
- les **verrouille** : impossible de les faire revenir par le dock, Alt+Tab, la vue d'ensemble, Super+1…9 ou une notification ;
- laisse ouvrir de **nouvelles fenêtres** de ces applis pour faire illusion : un clic sur l'icône du dock en ouvre une neuve (réglage pour les cacher aussi) ;
- ouvre ou met au premier plan les **applis de vitrine** ;
- met en **pause** ce qui joue (lecteurs MPRIS, Vivaldi compris) et **coupe les bulles** de notification ;
- affiche, seulement à ce moment-là, une petite **icône d'écran** dans la zone Quick Settings, à droite des icônes des autres extensions.

Super+Q à nouveau, ou un clic sur l'icône, **restaure** tout : fenêtres, focus, notifications ; referme les applis de vitrine lancées pour l'occasion ; peut relancer la lecture (désactivé par défaut).

Le mode reste actif pendant le verrouillage de l'écran (l'icône y est masquée). Après un plantage de GNOME Shell, les bulles de notification sont rétablies au démarrage suivant.

## Installation

```fish
gnome-extensions install --force window-visibility@ogu.shell-extension.zip
```

Fermer et rouvrir la session (Wayland), puis :

```fish
gnome-extensions enable window-visibility@ogu
```

## Réglages

- **Applis** : applis à cacher (le bouton + liste toutes les applis, même celles absentes du menu comme Showtime-ogu) et applis de vitrine (Panoptic, Livret…).
- **Comportement** : raccourci, icône, nouvelles fenêtres, pause et reprise de la lecture, bulles de notification, fermeture des applis de vitrine.

## Limites connues

- Le point « appli ouverte » reste visible sous l'icône dans le dock.
- Déclenché pendant que la vue d'ensemble est ouverte, son animation de fermeture peut montrer les fenêtres une fraction de seconde.
- Les anciennes notifications restent dans la liste du menu de l'heure.
