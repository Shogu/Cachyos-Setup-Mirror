# Grabber

Frontend GTK4/libadwaita minimal pour **JDownloader 2** : trouver des liens (LinkGrabber), choisir les fichiers, télécharger, suivre la file. Livré en **AppImage**, pas en paquet pacman.

`readme_grabber.md` est la spécification complète (fonctions, options volontairement retirées, corrections). La consulter avant toute modification ; la section « Options volontairement retirées » liste ce qu'il ne faut **pas** réintroduire (pause/reprise ciblées, mode Doodstream, remoteAPI/My.JDownloader, .desktop automatique, service systemd, sous-dossiers auto…).

## Fichiers du dossier

- `Grabber.AppImage` : livrable actuel (version **0.21.0**).
- `grabber-0.21.0-sources.zip` : package `jd_adwaita/` seul (pas de `tests/`, `pyproject.toml` ni `scripts/`). Version dans `jd_adwaita/__init__.py` (`__version__`).
- Le readme, `docs/11` §11.2 et `docs/13` citent 0.21.0 et le nom exact de l'AppImage.

## Technique

- **Python / PyGObject**, package `jd_adwaita/` : app, ui, rows, settings, config, api, process, clipboard, clipboard_utils, domains, formatting, favicons, uri, maintenance, transfer_progress, **duplicates** (noms proches), **webkit_engine** (renifleur WebKitGTK facultatif), **ytdlp** (yt-dlp), **library** (rangement vidéo dans `~/.grabber_downloads`), **sorter** (déclenche le tri de Téléchargements). L'export vidéo a été retiré (`video_import.py`, `paths.py` supprimés). App id `com.ogu.Grabber`, classe de fenêtre `Grabber`. Runtime AppImage : **uruntime** (VHSgunzo), qui appelle `fusermount3`.
- Depuis **0.16.2**, Grabber lance le trieur de Téléchargements à la fin de chaque téléchargement : `sorter.request_sort()` appelle `systemctl --user start --no-block Trieur.service` (sans effet ni erreur si le trieur n'est pas installé). Appelé pour JDownloader (**app.py**, fin de détection des liens finis) et pour yt-dlp (fin de paquet).
- **0.19.x → 0.21.0** : gestion du rangement vidéo dans Grabber (**library.py**). Grabber télécharge dans son dossier `~/.grabber_downloads` (dans le dossier personnel) et y laisse ses vidéos (un point devant le nom une fois terminées) ; la **0.21.0** sort ce dossier de `~/Téléchargements` vers le dossier personnel. Le trieur ignore `Audio` et garde l'exclusion du chemin historique `.grabber_downloads`. Le réglage `sorted_dir` et son champ « Dossier après tri » n'existent plus.
- **0.21.0** (`config.py`) : le dossier de téléchargement par défaut suit le fichier `user-dirs.dirs` (`XDG_DOWNLOAD_DIR`) — le nom suit la langue de la session, ne suppose plus `~/Downloads`.
- **0.18.0** : repérage et regroupement des liens aux noms proches (badge « rang / total », garde-fou sur les identifiants numériques différents), pied des téléchargements réorganisé (en cours/en attente, vitesse, temps restant), Ctrl+V au niveau fenêtre pour coller des liens, icône d'ouverture selon le type de fichier.
- **0.17.1** : prise en charge des **listes de liens `.txt`**. Action « Importer des liens depuis un fichier » (file dialog), plus **surveillance optionnelle d'un dossier** (`link_import_watch`, `link_import_dir` dans config.json) : un `.txt` déposé/déplacé dans ce dossier est collecté (URLs extraites, ajoutées à Grabber), puis supprimé s'il contenait des liens. Au démarrage (ou à l'activation), un **scan unique** du dossier importe aussi les `.txt` déjà présents (un seul timer pour le lot), pas seulement ceux qui arrivent après. Réglages dans *Téléchargements* (« Importer les listes de liens déposées », dossier surveillé ; défaut : `~/Téléchargements/Documents`).
- Pilote une JVM JDownloader headless lancée et possédée par l'app (`java -Djava.awt.headless=true -jar JDownloader.jar -norestart`) via l'API locale **http://127.0.0.1:3128** (non authentifiée, ne jamais l'exposer).
- AppImage : embarque JRE Temurin 17 + JDownloader + frontend ; GTK4/libadwaita/Python/PyGObject viennent de l'hôte. Build d'origine : `./scripts/build-appimage.sh` → `dist/grabber-VERSION-x86_64.AppImage` (script absent de l'archive de sources).
- Données : `~/.config/jd-adwaita/config.json`, `~/.local/share/jd-adwaita/jdownloader`.
- `--install-desktop` installe explicitement lanceur + icône ; le démarrage normal n'en crée pas.
- Toute opération par identifiant de lien, jamais par nom de fichier.

## Vérifications

```fish
python3 -m compileall -q jd_adwaita
```

Les tests unitaires (`tests/`) ne sont pas joints : ne pas prétendre les avoir lancés. Le frontend packagé se lit aussi en extrayant l'AppImage (`--appimage-extract` dans le scratchpad).
