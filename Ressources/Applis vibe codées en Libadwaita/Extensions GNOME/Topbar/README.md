# Topbar v1.5

Extension GNOME Shell 50 et 51 pour la barre du haut et le menu de l'horloge.

UUID : `topbar@ogu`. Anciennement Widget Topbar (`widget-topbar@ogu`).

## Remplace

`widget-topbar@ogu`, `panel-corners-rounded@ogu`, et la partie « barre du haut » d'`ui-management@ogu`.

Installation, reprise des réglages et suppression des anciennes extensions : voir le README général, à la racine.

## Barre du haut

Page « Barre » des préférences, un interrupteur par fonction. Tout est activé par défaut.

| Fonction | Clé |
|---|---|
| Coins arrondis noirs de 12 px, sous la barre et aux angles des écrans | `rounded-corners` |
| Bouton Activités masqué | `hide-activities-button` |
| Disposition du clavier masquée | `hide-keyboard-layout` |
| Menu Accessibilité masqué | `hide-accessibility-menu` |
| Météo masquée dans le menu de l'horloge | `hide-weather` |
| Horloges mondiales masquées dans le menu de l'horloge | `hide-world-clocks` |

## Menu de l'horloge

- **Lecteur** : pochette, progression, titre défilant, menu du morceau, titre suivant.
- **Notes** : dossiers épinglés dans Grimoire, nouvelle note avec Super+Alt+N.
- **Notifications** : repliées sous les notes, avec le bouton Ne pas déranger.
- **Calendrier** : rendez-vous distincts par agenda, bouton + pour en créer un.
- **Fermeture automatique** quand le pointeur sort du menu.

## Tests

GNOME Shell 51.2, sur deux écrans : rendu identique à l'ancien montage (UI Management et Panel-corners-rounded). GNOME 50 : déclaré compatible, non testé.

## Origine du code et licences

- Panel corners, aunetx, GPL-3.0 : https://github.com/aunetx/panel-corners
- Just Perfection, Javad Rahmatzadeh, GPL-3.0-only (éléments masqués)

L'ensemble est distribué sous GPL-3.0. Voir `LICENSE`.

## Versions

- **v1.5** : Harmonisé avec Quick Settings : gris exact des tuiles (#47474c), cartes au rayon des menus des tuiles (24 px), rangées Notes et Notifications en pilule et en blanc, panneau au rayon des réglages rapides (36 px), jours hors du mois plus pâles, horaires des rendez-vous en texte normal.
- **v1.4** : L'icône animée du lecteur a la taille des icônes voisines, même quand le texte est agrandi.
- **v1.3** : Noms GNOME 51 pour GioUnix et les boutons de souris : plus d'avertissement dans le journal.
- **v1.2** : « Temps restant » retiré (« dans 25 min », « encore 6 jours »). « en cours » reste.
