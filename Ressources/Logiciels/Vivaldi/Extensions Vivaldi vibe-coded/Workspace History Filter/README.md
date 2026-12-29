# vivaldi_workspace-history-filter

Mod d'interface Vivaldi injecté dans `window.html`. Pour les onglets des espaces de travail listés dans
`/etc/vivaldi_workspace-history-filter.conf` (par défaut : `DEV`) :

- chaque URL visitée est retirée de `chrome.history` (et donc des suggestions de la barre d'adresse) ;
- à la fermeture de l'onglet, ses URL sont retirées des sessions récemment fermées (Ctrl+Maj+T, raccourci de
  réouverture et corbeille d'onglets ne le restaurent plus) ;
- quand un onglet rejoint un de ces espaces (règle d'espace de travail, déplacement), les pages qu'il a ouvertes
  dans la minute précédente sont aussi retirées : c'est le chemin qui y a mené ;
- les adresses demandées avant une redirection (serveur ou JavaScript) sont retirées avec la page d'arrivée ;
- si l'onglet a été ouvert depuis une page de résultats de recherche, cette page est retirée ;
- quand l'onglet actif d'une fenêtre est dans un de ces espaces, `U+2063` est ajouté au titre de la fenêtre
  (lu par `clipboard@ogu`).

La section `[mots-clés]` du même fichier ajoute un filtre indépendant des espaces : toute page dont l'adresse ou le
titre contient un de ces mots (casse ignorée, adresse décodée) est retirée de l'historique dès sa visite, quel que
soit l'espace, et l'historique existant est purgé de ces pages à chaque démarrage de Vivaldi.

Retirer une URL de `chrome.history` la retire aussi des suggestions de la barre d'adresse : historique, historique
tapé, raccourcis de l'omnibox et recherches passées (les termes de recherche sont liés à l'URL de résultats).

Les cookies et les sessions de connexion ne sont pas touchés. Retirer une URL de l'historique la retire partout,
même si elle a aussi été visitée dans un autre espace.

## Installation

```fish
sudo pacman -U vivaldi_workspace-history-filter-1.1-1-any.pkg.tar.zst
```

Redémarrer Vivaldi ensuite.
Le hook pacman réinjecte le mod après chaque mise à jour de Vivaldi.

## Changer les espaces

Modifier `/etc/vivaldi_workspace-history-filter.conf` : un nom d'espace par ligne, exactement comme dans Vivaldi,
puis, après la ligne `[mots-clés]`, un mot-clé par ligne. Ensuite :

```fish
sudo vivaldi_workspace-history-filter-inject
```

et redémarrer Vivaldi.

## Ajouter des mots-clés

```fish
sudoedit /etc/vivaldi_workspace-history-filter.conf
```

Sous la ligne `[mots-clés]`, un mot par ligne (les lignes commençant par `#` sont des commentaires) :

```ini
DEV

[mots-clés]
monmotclef
exemple.com
autre chose
```

- au-dessus de `[mots-clés]` : noms des espaces de travail ; en dessous : mots-clés ;
- casse ignorée, recherche dans l'adresse (décodée) et dans le titre de la page ;
- une ligne peut contenir des espaces : elle est cherchée telle quelle ;
- si la ligne `[mots-clés]` manque (fichier modifié avant la 1.1, nouvelle version en `.pacnew`), l'ajouter à la main.

Puis :

```fish
sudo vivaldi_workspace-history-filter-inject
```

et redémarrer Vivaldi : au démarrage, les pages déjà dans l'historique qui contiennent un mot-clé sont effacées.
Préférer des mots précis : un mot trop courant efface aussi des pages à garder.

## Mises à jour de Vivaldi

Rien à faire : le hook pacman `/usr/share/libalpm/hooks/vivaldi_workspace-history-filter.hook` relance
`vivaldi_workspace-history-filter-inject` après chaque installation ou mise à jour de `vivaldi` (et de ce paquet).
Redémarrer Vivaldi ensuite, comme après toute mise à jour.

## Limites

Le mod ne voit l'historique que pendant que Vivaldi tourne avec lui : une page visitée avant son installation, dans
un espace protégé, sans mot-clé, reste dans l'historique ; l'effacer une fois à la main (Historique, ou
Ctrl+Maj+Suppr). Les pages ouvertes en arrière-plan par un service web (préchargement, aperçus) ne passent pas par
les onglets et ne sont couvertes que par les mots-clés.

## Changements

### 1.1

- Nouvelle section `[mots-clés]` dans la config : effacement à la visite, dans tous les espaces, et purge de
  l'historique existant au démarrage de Vivaldi.
- Onglet qui rejoint un espace protégé (règle d'espace, déplacement) : les pages ouvertes dans la minute précédente
  sont effacées.
- Adresses de départ des redirections (serveur et JavaScript) effacées avec la page d'arrivée.
- Page de résultats de recherche qui a ouvert un onglet protégé : effacée.
- Le titre de la page est aussi suivi (mots-clés présents dans le titre).
- Dépendance ajoutée : `gawk` (lecture de la config).
- Tests : mots-clés (adresse, titre, purge au démarrage), page de recherche ouvrante, redirections, suggestions de
  la barre d'adresse. Non couvert par les tests : le déplacement d'un onglet vers DEV par une règle ou par le menu.

### 1.0

- Effacement de l'historique et des onglets fermés pour les espaces listés, marque `U+2063` dans le titre de la
  fenêtre, hook pacman.

## Tests

`test/run_tests.sh` lance les tests automatiques (CDP, Xvfb, xdotool) sur un Vivaldi **jetable** :
`VIVALDI_DIR=/chemin/vers/une/copie/de/vivaldi test/run_tests.sh`. Ne pas le lancer sur l'installation de tous les
jours : il modifie son `window.html`.
