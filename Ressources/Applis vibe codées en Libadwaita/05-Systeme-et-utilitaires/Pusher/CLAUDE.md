# Pusher

Application GTK4/libadwaita de gestion du dépôt **CACHYOS-Setup** : clone, état local/distant, pull et push GitLab.

## Technique

- **Python / PyGObject**, application GTK4/libadwaita, app id `io.gitlab.shogu.Pusher`.
- Dépôt ciblé : `~/Gitlab/CACHYOS-Setup`.
- Jeton GitLab conservé dans le trousseau GNOME via **libsecret**, transmis à Git par `GIT_ASKPASS`. Ne jamais écrire le jeton en clair.
- Dépendances d’exécution : `python`, `python-gobject`, `gtk4`, `libadwaita`, `libsecret`, `git`, `openssh`.
- Paquet livré : `pusher-ogu-1.8.3-4-any.pkg.tar.zst`. Son `usr/lib/pusher/pusher.py` est **identique** à `pusher-1.8.3-pusher.py` (source de référence). Installé : `usr/bin/pusher`, `usr/lib/pusher-askpass`, `usr/lib/pusher/pusher.py`, desktop + icônes.
- `PKGBUILD` (`pkgrel=4`), readme et `docs/11` §11.11 alignés sur le paquet `-4`. Prochaine reconstruction : `pkgrel=5`.
- Construction avec `makepkg -f` depuis le dossier : `PKGBUILD`, source Python, `pusher-askpass`, fichier desktop, icône SVG de l’application et icônes symboliques `io.gitlab.shogu.Pusher-symbolic.svg` (application) et `gitlab-symbolic.svg` (bouton Push). Les SVG cités par le PKGBUILD ne sont pas versionnés à plat dans le dossier : les extraire du paquet si besoin.
- **Garde-fou Git 1.8.3 :** `operation_in_progress()` vérifie `git ls-files -u` ainsi que les marqueurs de rebase/merge/cherry-pick/revert. Un index non fusionné bloque pull et push avant le `reset --soft`, y compris si `MERGE_HEAD` n’existe pas.
- Le dépôt concerné est celui-ci : tester Pusher peut pousser réellement sur `Main`. Tester sur un clone ou une branche jetable.
