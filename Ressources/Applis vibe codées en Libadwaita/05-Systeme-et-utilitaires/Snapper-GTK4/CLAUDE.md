# Snapper-GTK4

Frontend GTK4/libadwaita pour **Snapper + Limine** (`limine-snapper-sync`) : liste et filtre des snapshots (Tous / Avant / Après), création, suppression, restauration, réglages de nettoyage `number` / `timeline` / paires vides, activation des timers systemd Snapper, nettoyage manuel.

## Technique

- **Python / PyGObject**. Paquet `any`, actuel **`1.4.0-7`**. APP_ID `io.github.Shogu.SnapperGtk4`.
- Code : `usr/lib/snapper-gtk4/snapper-gtk4` (~1760 lignes, toute l'UI) ; `usr/bin/snapper-gtk4` n'est qu'un lanceur `sh` (`exec /usr/lib/snapper-gtk4/snapper-gtk4`).
- Toutes les actions privilégiées passent par `usr/lib/snapper-gtk4/snapper-gtk4-helper` (Python, root) via `pkexec`, action polkit `io.github.Shogu.SnapperGtk4.policy`.
- `sources.zip` : arbre installé à plat (`sources/usr/…`), sans PKGBUILD.
- La restauration n'est pas réimplémentée : elle s'appuie sur les outils Snapper/Limine.
- Dépendances : snapper, limine-snapper-sync, polkit, util-linux.
- Doc : `README.md` du dossier + `docs/11-applications-vibe-coded.md` §11.14.
- Données sensibles (restauration du système) : toute action destructive doit garder une confirmation `Adw.AlertDialog` en `DESTRUCTIVE`.
