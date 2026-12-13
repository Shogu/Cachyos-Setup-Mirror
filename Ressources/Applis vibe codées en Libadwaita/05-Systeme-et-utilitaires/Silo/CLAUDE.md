# Silo

Application GTK4/libadwaita de gestion du dépôt **CACHYOS-Setup** : clone, état local/distant, pull et push GitLab.

## Technique

- **Python / PyGObject**, application GTK4/libadwaita, app id `io.gitlab.shogu.Silo`.
- Dépôt ciblé : `~/Gitlab/CACHYOS-Setup`.
- Jeton GitLab conservé dans le trousseau GNOME via **libsecret** (schéma `io.gitlab.shogu.GitLabSync`), transmis à Git par `GIT_ASKPASS` (`/usr/lib/silo-askpass`, variable `SILO_TOKEN`). Ne jamais écrire le jeton en clair.
- Dépendances d'exécution : `python`, `python-gobject`, `gtk4`, `libadwaita`, `libsecret`, `git`, `openssh`.
- Paquet livré : `silo-ogu-2.0.0-2-any.pkg.tar.zst`. Installé : `usr/bin/silo`, `usr/lib/silo-askpass`, `usr/lib/silo/silo.py`, desktop + icônes.
- Source de référence : `silo.py` (identique à `usr/lib/silo/silo.py` du paquet). Prochaine reconstruction : `pkgrel=3`.
- Construction avec `makepkg -f` depuis le dossier : `PKGBUILD`, `silo.py`, `silo-askpass`, fichier desktop, icône SVG `io.gitlab.shogu.Silo.svg`, icônes symboliques `io.gitlab.shogu.Silo-symbolic.svg` (application) et `gitlab-symbolic.svg` (bouton Push).
- **Garde-fou Git :** `operation_in_progress()` vérifie `git ls-files -u` ainsi que les marqueurs de rebase/merge/cherry-pick/revert. Un index non fusionné bloque pull et push avant le `reset --soft`.
- Le pull automatique au démarrage annule le rebasage (`rebase --abort`) s'il échoue.
- Le dépôt concerné est celui-ci : tester Silo peut pousser réellement sur `Main`. Tester sur un clone ou une branche jetable.
