# vivaldi_workspace-history-filter

Mod d'interface Vivaldi injecté dans `window.html`. Pour les onglets des espaces de travail listés dans
`/etc/vivaldi_workspace-history-filter.conf` (par défaut : `DEV`) :

- chaque URL visitée est retirée de `chrome.history` (et donc des suggestions de la barre d'adresse) ;
- à la fermeture de l'onglet, ses URL sont retirées des sessions récemment fermées (Ctrl+Maj+T, raccourci de
  réouverture et corbeille d'onglets ne le restaurent plus) ;
- quand l'onglet actif d'une fenêtre est dans un de ces espaces, `U+2063` est ajouté au titre de la fenêtre
  (lu par `clipboard@ogu`).

Les cookies et les sessions de connexion ne sont pas touchés. Retirer une URL de l'historique la retire partout,
même si elle a aussi été visitée dans un autre espace.

## Installation

```fish
sudo pacman -U vivaldi_workspace-history-filter-1.0-1-any.pkg.tar.zst
```

Redémarrer Vivaldi ensuite.
Le hook pacman réinjecte le mod après chaque mise à jour de Vivaldi.

## Changer les espaces

Modifier `/etc/vivaldi_workspace-history-filter.conf` (un nom par ligne, exactement comme dans Vivaldi), puis :

```fish
sudo vivaldi_workspace-history-filter-inject
```

et redémarrer Vivaldi.

## Tests

`test/run_tests.sh` lance les tests automatiques (CDP, Xvfb, xdotool) sur un Vivaldi **jetable** :
`VIVALDI_DIR=/chemin/vers/une/copie/de/vivaldi test/run_tests.sh`. Ne pas le lancer sur l'installation de tous les
jours : il modifie son `window.html`.
