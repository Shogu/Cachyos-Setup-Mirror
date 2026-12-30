# Quick Settings v66

Extension GNOME Shell 50 et 51 pour la zone des Quick Settings : tuiles, menu et icônes à droite de la barre du haut.

UUID : `quick-settings@ogu`, inchangé. Les réglages sont conservés.

## Nouveautés depuis la v47

- **L'anneau des transferts rejoint la zone des Quick Settings**, tout à gauche. Même taille que les icônes voisines, qui ne bougent pas quand il apparaît.
- **Tuiles masquées** : Ne pas déranger et Mode avion, reprises d'UI Management. Chacune a son interrupteur.
- **Réglages par défaut** : ceux de décembre 2026, ordre des tuiles compris.
- **v54** : « Prévenir avant d'éteindre » (`shutdown-guard`) et ordonnanceur du processeur dans Ressources.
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

## Prévenir avant d'éteindre

La fenêtre de confirmation de GNOME (Éteindre, Redémarrer, Reconnexion) signale une mise à jour ou un transfert en cours. « Annuler » est alors présélectionné, le compte à rebours de 60 secondes est coupé et le bouton devient « Éteindre quand même ».

- **Mise à jour** : script de la tuile en marche, ou Pacman au travail (`/var/lib/pacman/db.lck` de moins de deux heures), même lancé depuis Pamac ou un terminal.
- **Transfert** : Fret et Grabber. Pas Dropbox, qui reprend tout seul.
- **Limite** : `poweroff` ou `reboot` dans un terminal n'affichent pas cette fenêtre.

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

## Versions

- **v66** : menu Réglages : Bureau, Extensions, Registre (nom donné à l'éditeur dconf).
- **v65** : menu Réglages : Éditeur Bureau remplace Iconostase (même appli, renommée).
- **v64** : menu Réglages : Iconostase remplace Ajustements, ordre alphabétique.
- **v63** : menu Alimentation dans l'ordre Redémarrer, Reconnexion, Suspendre, Verrouiller.
- **v62** : menu Ressources refait : grille de 4 jauges (processeur, graphique, mémoire, disque), orange à 80 %, rouge à 90 % ; température et batterie en texte ; plus de réseau.
- **v61** : la tuile Dropbox liste les derniers fichiers arrivés, même anciens. Un fichier renommé ou déplacé remonte aussi.
- **v60** : plus de bulle « Énergie · Économie » quand la batterie devient faible, GNOME affiche déjà sa notification.
- **v59** : réglage `transfer-percent`, pour masquer le pourcentage à côté de l'anneau.
- **v58** : pourcentage à gauche de l'anneau, qui reste ainsi immobile à côté des autres icônes.
- **v57** : L'anneau des transferts a la taille des icônes voisines, même quand le texte est agrandi.
- **v56** : Noms GNOME 51 pour GioUnix : plus d'avertissement dans le journal.
- **v55** : tuile Minuteur retirée.
