# Clipboard v1.0

Extension GNOME Shell 50 et 51 : historique du presse-papiers.

UUID : `clipboard@ogu`. Anciennement Copyous (multiclipboard), `copyous-multiclipboard@shogu`.

## Remplace

`copyous-multiclipboard@shogu`. Ne pas garder les deux : elles utilisent les mêmes raccourcis et enregistreraient chaque copie deux fois.

Installation, reprise des réglages et suppression des anciennes extensions : voir le README général, à la racine.

## Utilisation

| Action | Effet |
|---|---|
| Super+Z, ou clic sur l'icône | Ouvre l'historique |
| Super+V | Collage multiple : choisir plusieurs éléments, les coller d'un coup |
| Clic droit sur l'icône | Mode Cumul, mode Incognito, Effacer, Préférences |
| Clic du milieu sur l'icône | Préférences |

- **Mode Cumul** : plusieurs copies, un seul collage.
- **Mode Incognito** : rien n'est enregistré.

## Dépendance

`libgda6`, pour garder l'historique. Sans elle, il est désactivé.

## Données

| Chemin | Contenu |
|---|---|
| `~/.local/share/clipboard@ogu/clipboard.db` | Historique |
| `~/.local/share/clipboard@ogu/images/` | Images copiées |
| `~/.local/share/clipboard@ogu/highlight.min.js` | Coloration du code, facultatif |

L'historique enregistre le chemin complet des images. Si ce dossier change de nom, il faut corriger ces chemins dans la base, comme le fait la reprise décrite dans le README général.

## Versions

- **1.0** : Copyous (multiclipboard) devient Clipboard. Réglages de décembre 2026 par défaut. Seule la traduction française est conservée. Feuille de style des préférences de nouveau chargée : son chemin était faux.

## Origine du code

Dérivé de Copyous, boerdereinar : https://github.com/boerdereinar/copyous
