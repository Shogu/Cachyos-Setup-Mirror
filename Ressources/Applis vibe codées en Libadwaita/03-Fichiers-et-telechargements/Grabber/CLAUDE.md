# Grabber

Frontend GTK4/libadwaita minimal pour **JDownloader 2** : trouver des liens (LinkGrabber), choisir les fichiers, télécharger, suivre la file. Livré en **AppImage**, pas en paquet pacman.

`readme_grabber.md` est la spécification complète (fonctions, options volontairement retirées, corrections). La consulter avant toute modification ; la section « Options volontairement retirées » liste ce qu'il ne faut **pas** réintroduire (pause/reprise ciblées, mode Doodstream, remoteAPI/My.JDownloader, .desktop automatique, service systemd, sous-dossiers auto…).

## Fichiers du dossier

- `Grabber.AppImage` : livrable actuel (version **0.15.5**).
- `grabber-0.15.5-sources.zip` : package `jd_adwaita/` seul (pas de `tests/`, `pyproject.toml` ni `scripts/`). Version dans `jd_adwaita/__init__.py` (`__version__`).
- Le readme, `docs/11` §11.2 et `docs/13` citent 0.15.5 et le nom exact de l'AppImage.

## Technique

- **Python / PyGObject**, package `jd_adwaita/` : app, ui, rows, settings, config, api, process, clipboard, clipboard_utils, domains, formatting, favicons, uri, maintenance, transfer_progress, **ytdlp** (yt-dlp). L'export vidéo a été retiré (`video_import.py`, `paths.py` supprimés). App id `com.ogu.Grabber`, classe de fenêtre `Grabber`.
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
