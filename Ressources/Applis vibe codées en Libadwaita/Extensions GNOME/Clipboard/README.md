# Clipboard v1.6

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
- **Marqueur de titre** : quand le titre de la fenêtre active contient U+2063 (posé par le mod `vivaldi_workspace-history-filter`), rien n'est enregistré et l'icône passe en Incognito, sans toucher à l'interrupteur.

## Dépendance

`libgda6`, pour garder l'historique. Sans elle, un message prévient et les copies ne durent que le temps de la session.

## Données

| Chemin | Contenu |
|---|---|
| `~/.local/share/clipboard@ogu/clipboard.db` | Historique |
| `~/.local/share/clipboard@ogu/images/` | Images copiées |
| `~/.local/share/clipboard@ogu/highlight.min.js` | Coloration du code, facultatif. Langages en plus : `languages/*.min.js`. Lus à l'ouverture de session |

L'historique enregistre le chemin complet des images. Si ce dossier change de nom, il faut corriger ces chemins dans la base, comme le fait la reprise décrite dans le README général.

## Versions

- **1.5** : Noms GNOME 51 pour les boutons de souris : plus d'avertissement dans le journal.
- **1.4** : 7 502 lignes de JavaScript. Seule libgda 6 est prise en charge (paquet `libgda6`) ; le code pour libgda 5 est retiré. Format de l'historique inchangé.
- **1.3** : 7 697 lignes de JavaScript. Couleurs lues par GNOME (Cogl et Pango) : `#rrggbb`, `rgb()`, `hsl()` et les 148 noms CSS ; plus `hwb`, `lab`, `lch`, `oklab`, `oklch` ni `color()`. Feuilles de style réduites de 30 %, même affichage.
- **1.2** : 8 492 lignes de JavaScript. Les 47 réglages devenus invisibles dans les préférences (position, marges, orientation, compteurs, aperçus…) sont fixés aux valeurs de décembre 2026 : même affichage. Recherche simplifiée, sans tenir compte des accents ni des majuscules. Corrigés : flèche Bas depuis la recherche, miniature des PDF et vidéos copiés.
- **1.1** : version allégée, de 16 005 à 10 145 lignes de JavaScript. Préférences réduites à une page. Retirés : son et notifications à la copie, thèmes Yaru, contraste élevé et couleurs personnalisées, profils, historique au format JSON, commande D-Bus, mesures de diagnostic, anciennes migrations, modification d'un élément ou de son titre (les titres existants restent affichés), applis exclues. Les copies signalées secrètes par un gestionnaire de mots de passe restent ignorées. L'historique et les réglages de la 1.0 sont repris tels quels.
- **1.0** : Copyous (multiclipboard) devient Clipboard. Réglages de décembre 2026 par défaut. Seule la traduction française est conservée. Feuille de style des préférences de nouveau chargée : son chemin était faux.

## Origine du code

Dérivé de Copyous, boerdereinar : https://github.com/boerdereinar/copyous
