# Radar

Recherche de fichiers avec **aperçu** (texte coloré, images, audio/vidéo, première page PDF, contenu des archives), GTK4/libadwaita.

## Technique

- **Python / PyGObject**, fichier unique `usr/bin/radar` (~1420 lignes). Paquet `any`, actuel **`1.6.0-1`**. APP_ID `local.Radar`, desktop `radar.desktop` (pas d'ID reverse-DNS, pas de metainfo).
- libadwaita ≥ 1.5 (`Adw.NavigationPage`, `Adw.ToolbarView`). Optionnels : gtksourceview5 (coloration), gst-plugins-gtk4 (audio/vidéo), poppler (`pdftoppm` pour l'aperçu PDF), libarchive (`bsdtar`, aperçu des archives).
- Recherche floue **maison en Python** (« façon fzf ») avec indexation unique du système de fichiers : fzf n'est ni appelé ni dépendance. Ne pas réintroduire fzf sauf demande.
- `url` du PKGBUILD = `https://example.invalid/radar` (placeholder). Aucune source jointe : le code se lit dans le paquet.
- Le readme cite bien `radar-1.6.0-1`.
