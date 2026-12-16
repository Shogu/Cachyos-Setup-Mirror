# Quick Settings v53

Extension GNOME Shell 50 et 51 pour la zone des Quick Settings : tuiles, menu et icônes à droite de la barre du haut.

UUID : `quick-settings@ogu`, inchangé. Les réglages sont conservés.

## Nouveautés depuis la v47

- **L'anneau des transferts rejoint la zone des Quick Settings**, tout à gauche. Même taille que les icônes voisines, qui ne bougent pas quand il apparaît.
- **Tuiles masquées** : Ne pas déranger et Mode avion, reprises d'UI Management. Chacune a son interrupteur.
- **Réglages par défaut** : ceux de décembre 2026, ordre des tuiles compris.
- **v53** : un seul réglage, `hide-screenshot`, masque « Capture d'écran » dans Quick Settings et dans le menu des fenêtres. Retirés : « Limiter la charge » et la bulle « Charge arrêtée », la batterie ne gère pas de limite.
- **v52** : retirés, la tuile Projecteur et la liste des applis à garder. « Tout fermer » ferme toutes les fenêtres.
- **v51** : l'extension attend que GNOME ait créé ses tuiles. Activée trop tôt à la connexion, la v50 perdait jusqu'à huit fonctions (textes de la batterie, boutons scindés, « Énergie », Clavier, Éclairage nocturne…).
- **Barres de progression** : corrigées, elles pouvaient afficher une mauvaise longueur à la réouverture du détail.

## Anneau des transferts

| Geste | Effet |
|---|---|
| Clic | Affiche le détail ; un clic sur une ligne ouvre l'appli |
| Clic droit, un seul transfert | Ouvre l'appli : Fret, Grabber, ou le dossier Dropbox |
| Clic droit, plusieurs transferts ou mise à jour du système | Affiche le détail |

## Remplace

La v47, et les deux tuiles que masquait `ui-management@ogu`.

Installation, reprise des réglages et suppression des anciennes extensions : voir le README général, à la racine.

## Réglages ajoutés

| Clé | Défaut |
|---|---|
| `hide-do-not-disturb-tile` | `true` |
| `hide-airplane-mode-tile` | `true` |

## Fichiers de l'anneau

| Fichier | Rôle |
|---|---|
| `transferIndicator.js` | Suit les transferts, gère les clics |
| `transferItem.js` | Une ligne du détail |
| `progressRing.js` | Dessin de l'anneau |
| `meterBar.js` | Barre de progression |
| `hiddenTiles.js` | Tuiles masquées |
| `nativeTiles.js` | Attente des tuiles de GNOME au démarrage |

## Tests

GNOME Shell 51.2, avec de fausses applis Fret et Grabber. GNOME 50 : déclaré compatible, non testé.
