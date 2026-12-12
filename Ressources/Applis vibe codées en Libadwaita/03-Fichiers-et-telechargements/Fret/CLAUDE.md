# Fret

Gestionnaire de fichiers GTK4/libadwaita **à deux emplacements** (50/50, non redimensionnables), inspiré de Nautilus, local + GVfs (`ftp://`, `sftp://`, `smb://`). Remplace les anciens noms `periscope` et `torpille` (`replaces`/`conflicts`).

Le `readme_fret.md` est la **spécification de référence** (sections 1 à 13 + historique de 22 demandes). Le lire avant toute modification ; les décisions récentes priment.

## Technique

- **Python / PyGObject**, paquet `any`, actuel **`0.2.0-42`** (dépendance `gvfs`, `gvfs-smb` optionnel). Code : `usr/lib/fret/fret.py` (~5200 lignes : UI + moteur de transfert) et `usr/lib/fret/transfer_progress.py` (petit module de progression, également repris par Grabber), lanceur bash `usr/bin/fret`, `data/home.png`. App id `io.github.fret.Fret`.
- `fret-0.2.0-42-sources.zip` contient le même paquet + `Fret/sources/usr/…` (arbre installé à plat, pas de PKGBUILD).
- Config : `~/.config/fret/locations.json` (derniers emplacements, favoris, fichiers cachés, réglages Import videos). Jamais de mot de passe d'URI dedans.
- Transferts asynchrones : `os.replace` sur même FS, `copy_file_range` puis fallback GIO, déplacement distant fichier par fichier via `.fret-partial`. Ne jamais supprimer un dossier source non vide.
- Projet source d'origine : `fret.py`, `bin/fret`, `data/`, `install.sh`, `uninstall.sh`, `PKGBUILD`, `build-pkg.sh`, `check.sh` — pas présents ici.
- Compagnon Android : **Quai** (`03-Fichiers-et-telechargements/Quai`, serveur FTP, `docs/11` §11.37).

## Choix à ne pas défaire

Double-clic seul pour ouvrir ; pas de libellés gauche/droite ; pas d'onglets ; favoris via bouton étoile visible ; boutons « Copier vers / Couper vers » directs vers le panneau voisin ; pas de notification au démarrage d'un transfert ; mode Œil qui masque l'UI sans suspendre les transferts.

Le readme cite bien `fret-0.2.0-42`.
