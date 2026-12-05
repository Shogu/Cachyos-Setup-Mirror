# Pacto

Gestion des fichiers pacman **`.pacnew` / `.pacsave`** : collecte, tri, comparaison avec le fichier en service (diff), édition, remplacement, suppression.

## Technique

- **Python / PyGObject**, GTK4/libadwaita, polkit pour les écritures dans `/etc`. Paquet `any`, actuel **`1.0.0-8`**. App id `io.github.ugotrevisiol.Pacto`, URL https://github.com/ugotrevisiol/pacto.
- Package installé `usr/share/pacto/pacto/` : `application.py`, `window.py`, `scanner.py` (recherche des fichiers), `files.py` (opérations fichiers), `diff.py` (calcul), `diffview.py` (affichage), `style.css`, `__main__.py`.
- `pacto-1.0.0-6-sources.tar.gz` : uniquement le package `pacto/` (avec des `__pycache__` à ignorer), révision **`-6`, plus ancienne que le paquet `-8`** (`window.py` diffère) ; pas de Meson ni de PKGBUILD. Partir du code du paquet pour toute modification, puis joindre une archive de sources à jour.
- Le readme cite bien `pacto-1.0.0-8`.
- Opérations destructrices (remplacement, suppression d'un fichier de config système) : toujours confirmer via `Adw.AlertDialog` et passer par polkit, jamais par un lancement en root.
