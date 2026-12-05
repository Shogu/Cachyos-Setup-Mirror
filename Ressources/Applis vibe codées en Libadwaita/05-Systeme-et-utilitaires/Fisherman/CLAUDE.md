# Fisherman

Éditeur GTK4/libadwaita des fichiers de configuration du shell **fish** : `config.fish` et les fonctions (`~/.config/fish/functions/*.fish`).

## Technique

- **Python / PyGObject**, GtkSourceView 5. Paquet `any` `fisherman` **0.3.1-6** (`fish` en dépendance optionnelle).
- Structure installée : lanceur `usr/bin/fisherman` (ajoute `/usr/share/fisherman` au `sys.path`), package `usr/share/fisherman/fisherman/` avec `main.py` (~1760 lignes, UI) et `parsing.py` (~260 lignes, analyse des fichiers fish), `.desktop` et metainfo `io.github.fisherman.Fisherman`.
- `Adw.MessageDialog` n'est plus utilisé (migration vers `Adw.AlertDialog` faite).
- `fisherman-0.3.1-8-sources.tar.gz` : sources (`fisherman/`, `data/`) d'une révision **`-8` plus récente que le paquet `-6`**, sans PKGBUILD ; son `main.py` diffère de celui du paquet. Comparer avec le paquet avant de livrer (le paquet `-6` embarque aussi des `__pycache__` à exclure lors d'une reconstruction) ; si on reconstruit, sortir un paquet ≥ `-8` pour réaligner.
- Le readme cite bien `fisherman-0.3.1-6`.
