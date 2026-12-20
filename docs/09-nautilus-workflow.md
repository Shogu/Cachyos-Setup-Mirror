# 9 — Nautilus — workflow

[Accueil](../README.md) · [Précédent](08-gnome-extensions.md) · [Suivant](10-logiciels.md)

> **Dans ce chapitre :** marque-pages, extensions et outils Nautilus, dossiers masqués, icônes personnalisées, modèles de documents et tri des téléchargements.

Les composants Nautilus du dépôt sont centralisés dans [Ressources/Logiciels/Nautilus](../Ressources/Logiciels/Nautilus/README.md) ; ce chapitre décrit leur usage. **Sushi / Thumbnailer Sushi** fait partie de cette centralisation : son dossier *Thumbnailer Sushi* y est regroupé avec sa documentation et ses procédures.

- [9.1 Marque-pages](#91--marque-pages)
- [9.2 Actions complémentaires dans Nautilus](#92--actions-complémentaires-dans-nautilus)
- [9.3 Masquer des dossiers et personnaliser les icônes](#93--masquer-des-dossiers-et-personnaliser-les-icônes)
- [9.4 Modèles de documents](#94--modèles-de-documents)
- [9.5 Trieur automatique de Téléchargements](#95--trieur-automatique-de-téléchargements)
- [9.6 Aperçu et miniatures avec Sushi](#96--aperçu-et-miniatures-avec-sushi)
- [9.7 Supprimer l'effet pellicule des vignettes vidéo](#97--supprimer-leffet-pellicule-des-vignettes-vidéo)

## 9.1 — Marque-pages

Dans Nautilus, créer les marque-pages utiles :

- Le dossier `Dropbox`.
- Le serveur FTP donnant accès au SSD de la télévision Android : `ftp://192.168.31.68:2121`.
- L'accès administrateur au système de fichiers via `admin:///` : saisir cette adresse, ouvrir le système de fichiers puis ajouter un marque-page avec **Ctrl+D**.

## 9.2 — Actions complémentaires dans Nautilus

Les actions de terminal, d'administration, d'installation de paquets, d'ouverture dans OpenCode, de copie des chemins, de personnalisation des icônes de favoris et de recherche de dossiers récents/fréquents sont intégrées par **nautilus-tools-ogu**. Voir [12.1 — Intégrer Ptyxis à Nautilus](12-shell-terminal.md#121--intégrer-ptyxis-à-nautilus-et-aux-outils-cachyos) et le [README de Nautilus-tools](../Ressources/Logiciels/Nautilus/Outils/Nautilus-tools/README.md).

### Dossiers récents et fréquents

À l'ouverture de la recherche Nautilus (loupe, `Ctrl+F` ou frappe directe dans un dossier), **Nautilus-tools 0.8** affiche sous la loupe une liste de raccourcis : les cinq derniers dossiers ouverts et les cinq dossiers les plus visités selon zoxide, sans doublon. La liste se filtre au fil de la saisie et ne détourne pas le clavier : la recherche habituelle reste inchangée.

Un clic ouvre le dossier dans l'onglet courant ; un clic du milieu l'ouvre dans un nouvel onglet. Les dossiers visités sont également ajoutés à zoxide et deviennent accessibles avec `z` dans le terminal. `/tmp`, `/var/tmp`, `~/.cache`, les supports amovibles, `/mnt` et les montages GVfs sont exclus ; changer d'onglet ne compte pas comme une nouvelle visite. Sans zoxide, seuls les récents sont proposés. L'historique est conservé dans `~/.local/state/nautilus-tools-ogu/recent-folders` (50 entrées au maximum). Cette fonction nécessite Nautilus 47 ou plus récent (`slot.open-location`).

### Actions contextuelles Hide et Unhide

Deux petits scripts Python sont conservés dans [Extensions/Actions contextuelles](../Ressources/Logiciels/Nautilus/Extensions/Actions%20contextuelles/) : **Hide** préfixe les noms sélectionnés par un point pour les masquer ; **Unhide** retire ce point. Ils attendent les chemins des éléments en arguments. Leur intégration à une action personnalisée Nautilus dépend de la configuration locale du menu contextuel.


## 9.3 — Masquer des dossiers et personnaliser les icônes

Dans Nautilus :

- Masquer les dossiers Modèles et Bureau si souhaité.
- Masquer les fichiers du fond d'écran et de l'image utilisateur sans les déplacer hors des chemins configurés.
- Augmenter la taille des icônes de dossiers.

Personnaliser les icônes **Places** des dossiers suivants à partir des icônes du dossier **Icons & background** du dépôt : `Dropbox`, MP3, Root, Domestique et Lycée (dans Dropbox), Nicotine, Téléchargements, `usr`, `root`, Extensions, Icons, ainsi que des extensions GNOME et des autres dossiers souhaités.

## 9.4 — Modèles de documents

Utiliser un dossier caché **`.Modèles`** pour le menu de création de fichiers de Nautilus.

Renommer l'ancien dossier s'il existe et si la destination n'existe pas encore, puis créer le dossier caché :

```fish
if test -d "$HOME/Modèles"; and not test -e "$HOME/.Modèles"
    mv -- "$HOME/Modèles" "$HOME/.Modèles"
end
mkdir -p "$HOME/.Modèles"
```

Si les deux dossiers existaient déjà, déplacer manuellement les modèles à conserver dans `.Modèles`.

Créer le modèle texte :

```fish
touch "$HOME/.Modèles/notepad.txt"
```

Pour **`word.docx`**, ouvrir Dactylo, créer un document vierge et l'enregistrer comme `/home/ogu/.Modèles/word.docx`. Un simple `touch word.docx`, proposé dans le mémo, créerait un fichier vide et non un document Word valide.

Faire pointer XDG vers ce dossier :

```fish
mkdir -p "$HOME/.config"
touch "$HOME/.config/user-dirs.dirs"
sed -i '/^XDG_TEMPLATES_DIR=/d' "$HOME/.config/user-dirs.dirs"
printf '%s\n' 'XDG_TEMPLATES_DIR="$HOME/.Modèles"' >> "$HOME/.config/user-dirs.dirs"
xdg-user-dirs-update
nautilus -q
```

Rouvrir Nautilus et vérifier la présence des deux modèles dans le menu de création de documents.

---

## 9.5 — Trieur automatique de Téléchargements

Le script `trieur` range les téléchargements. Il est déclenché de plusieurs façons :

- **`Trieur.path`** surveille `~/Téléchargements` et `~/Téléchargements/VDH` : dès qu'un fichier arrive ou change dans l'un des deux, il déclenche le service.
- **Grabber ≥ 0.16.2** lance `Trieur.service` dès qu'un téléchargement se termine (JDownloader **et** yt-dlp), même quand le fichier tombe dans un sous-dossier de paquet — c'est ce qui remplace l'ancien `Trieur.timer`.
- **Le script lui-même** se relance 30 s plus tard si une vidéo était encore en cours d'écriture (détectée par la fonction `busy`) ; une seule relance en attente à la fois (unit `trieur-relance`).

`Trieur.service` attend **2 secondes** puis exécute le script. Tous les fichiers sont numérotés `nom (2).ext` si le nom est déjà pris : rien n'est jamais écrasé.

Rangement à la **racine** de `~/Téléchargements` :

- `Archives/` : zip, 7z, rar, tar, gz, xz, zst, paquets Arch `.pkg.tar.*`, **AppImage, deb, rpm** (y compris les doublons renommés en `.pkg (1).tar.zst`).
- `Audio/` : mp3, flac, opus, ogg, m4a, wav…
- `Code/` : md, json, yaml, sh, fish, py, js, conf…
- `Documents/` : pdf, odt, docx, xlsx, pptx, txt et ebooks (epub, mobi, azw3, cbz, cbr…).
- `Pictures/` : jpg, png, webp, avif, svg…
- `ISOs/` : iso, img et fichiers associés.

Rangement des **vidéos** (mp4, mkv, avi, mov, flv, wmv, mpeg, mpg, webm, m4v, ogv) : toute vidéo terminée trouvée dans `~/Téléchargements` (racine, `VDH/`, sous-dossiers JDownloader) part dans le **dossier-cache** `~/.local/share/.media-index`, caché d'Internet et hors de `~/Vidéos`. En arrivant, son nom prend un point devant : `Film.mp4` devient `.Film.mp4` (les points/soulignés de tête sont retirés d'abord, pour ne jamais produire un `._` ignoré par le lecteur de la TV). Les fichiers et sous-dossiers déposés dans ce dossier par un autre chemin reçoivent le même point au passage suivant. Après un départ, les dossiers vidés sont supprimés en remontant jusqu'à `Téléchargements` (`Téléchargements` et `VDH` sont toujours gardés).

Sont ignorées pendant le tri (vidéo pas encore finie) : fichiers accompagnés d'un `.part`, `.ytdl` ou `.crdownload`, morceaux intermédiaires de yt-dlp (`.f137.mp4`, `.part-Frag…`), fichiers cachés. Le test d'écriture se fait par la fonction `busy` : filet `.part/.ytdl/.crdownload`, puis `lsof`/`fuser` (un processus tient le fichier), puis deux mesures de taille à une seconde d'intervalle. Une vidéo en cours d'écriture déclenche une relance 30 s plus tard.

> **Grabber** : renseigner dans ses Réglages (groupe Téléchargements → **« Dossier après tri »**) le chemin **`/home/ogu/.local/share/.media-index`**. C'est là que le trieur range les vidéos ; sans cette valeur, Grabber utilise son défaut `~/Vidéos/.DEV` et le bouton Lecture / « Ouvrir le dossier » d'une vidéo déjà triée ne la retrouve pas.

### Installation

Copier le script et créer les deux unités utilisateur :

```bash
install -Dm755 "$REPO/Ressources/Scripts/trieur" "$HOME/.local/bin/trieur"
install -Dm644 Trieur.path Trieur.service -t "$HOME/.config/systemd/user"

systemctl --user daemon-reload
systemctl --user enable --now Trieur.path
```

Les unités sont fournies dans le dépôt : [`Scripts/Trieur.path`](../Ressources/Scripts/Trieur.path), [`Scripts/Trieur.service`](../Ressources/Scripts/Trieur.service).

Installer aussi **Grabber ≥ 0.16.2** (voir [11.2](11-applications-vibe-coded.md#112--grabber)) : c'est lui qui déclenche le tri à la fin de chaque téléchargement, en remplacement de l'ancien `Trieur.timer`.

`Trieur.path` (surveille Téléchargements et VDH) :

```ini
[Path]
PathChanged=%h/Téléchargements
PathChanged=%h/Téléchargements/VDH
Unit=Trieur.service
```

⚠️ **Ancien timer à retirer** (s'il est encore présent) :

```fish
systemctl --user disable --now Trieur.timer
rm ~/.config/systemd/user/Trieur.timer
systemctl --user daemon-reload
```

### Migration d'une installation existante

Le dossier historique `~/Vidéos/.DEV` (vidéos déjà rangées) : le déplacer une fois à la main vers `~/.local/share/.media-index`, puis supprimer `~/Vidéos/.DEV`. Le trieur ajoute ensuite le point aux noms qui ne l'ont pas.

```fish
mkdir -p ~/.local/share/.media-index
mv ~/Vidéos/.DEV/* ~/Vidéos/.DEV/.* ~/.local/share/.media-index/ 2>/dev/null; or true
rmdir ~/Vidéos/.DEV
```

### Vérification et gestion

Ces commandes fonctionnent directement dans Fish :

```fish
systemctl --user status Trieur.path
systemctl --user list-timers trieur-relance --no-pager
journalctl --user -u Trieur.service
```

États attendus : `Trieur.path` `active (waiting)`. La relance `trieur-relance` (timer d'une seule relance) n'apparaît que lorsqu'une vidéo en cours d'écriture l'a demandée. Pour arrêter puis réactiver le tri à chaud :

```fish
systemctl --user disable --now Trieur.path
systemctl --user enable --now Trieur.path
```

Après modification d'une unité :

```fish
systemctl --user daemon-reload
systemctl --user restart Trieur.path
```

Attribuer manuellement les icônes **Teal** aux dossiers Archives, Audio, Code, Documents, Images, ISOs et Packages.


## 9.6 — Aperçu et miniatures avec Sushi

**Sushi** ouvre un aperçu rapide avec la barre d’espace dans Nautilus. Deux paquets complémentaires sont fournis dans [le dossier Thumbnailer Sushi](../Ressources/Logiciels/Nautilus/Thumbnailer%20Sushi/), avec un script d’installation.

- **Aperçus Sushi** : documents DOCX/ODT/RTF/Markdown, PDF avec rendu simplifié, présentations PPTX/ODP et tableurs XLSX/ODS.
- **Archives** : ZIP, TAR et variantes compressées, 7z, RAR et paquets Arch, listés sans extraction.
- **Miniatures Nautilus** : les fichiers texte et code ont un aperçu avec un bandeau indiquant leur nature ; les documents bureautiques, présentations et tableurs ont des fiches adaptées.
- **Coins arrondis** : le paquet complémentaire applique le rayon Nautilus/Adwaita à toutes les miniatures GNOME dans Nautilus, photos et PDF compris.

Le rendu sert à la consultation rapide, pas à remplacer l’application d’origine : les mises en page complexes, les images de diapositives et la mise en forme des tableurs ne sont pas reproduites. Les formats Office binaires anciens (`.doc`, `.xls`, `.ppt`) ne sont pas pris en charge.

### Installation et mise à jour

Les deux paquets et `installer.sh` sont conservés dans le sous-dossier *Sushi thumbnailer extra* du dossier Thumbnailer Sushi. Depuis ce sous-dossier, lancer le script **sans sudo** :

```bash
sh ./installer.sh
```

L’installeur vérifie les paquets, arrête Nautilus et l’aperçu Sushi, installe les deux paquets disponibles, vide automatiquement tous les caches de miniatures (y compris les échecs), puis relance Nautilus s’il était ouvert. **Aucune commande CLI de purge du cache n’est nécessaire.**

Pour simuler les opérations sans modifier le système :

```bash
sh ./installer.sh -s
```

Le paquet des coins arrondis est optionnel pour le script, mais requis pour appliquer le rayon Nautilus/Adwaita à toutes les miniatures. Les aperçus prennent en charge DOCX, ODT, RTF, Markdown, PDF simplifiés, PPTX/ODP, XLSX/ODS, archives ZIP/TAR/7z/RAR et paquets Arch. Les anciens formats Office binaires (`.doc`, `.xls`, `.ppt`) et les mises en page complexes ne sont pas pris en charge.


## 9.7 — Supprimer l'effet pellicule des vignettes vidéo

Nautilus superpose par défaut une décoration de pellicule (*filmholes*) aux miniatures vidéo. Le script maison **Nautilus sans pellicule** remplace cette ressource graphique par un PNG transparent, sans modifier le binaire Nautilus ni les fichiers système.

Le script est conservé dans [Ressources/Scripts/nautilus-sans-pellicule](../Ressources/Logiciels/Nautilus/Scripts/nautilus-sans-pellicule/) avec son README.

Depuis la racine du dépôt, se placer dans le dossier du script puis lancer :

```bash
cd Ressources/Logiciels/Nautilus/Scripts/nautilus-sans-pellicule
./supprimer-effet-pellicule.sh
```

Le mode par défaut est `install`. Il sauvegarde l'image originale dans `sauvegardes/filmholes.png` à côté du script, génère une image transparente de mêmes dimensions et configure `G_RESOURCE_OVERLAYS` pour les prochaines sessions GNOME. Après validation des étapes de préparation, il vide le cache des miniatures et ferme puis relance Nautilus. Il ne demande pas `sudo` et ne modifie pas les ressources intégrées au paquet Nautilus.

Commandes disponibles :

```bash
./supprimer-effet-pellicule.sh install
./supprimer-effet-pellicule.sh status
./supprimer-effet-pellicule.sh restore
./supprimer-effet-pellicule.sh help
```

Le mode `restore` retire la configuration et le PNG de remplacement, renouvelle le cache et relance Nautilus pour retrouver l'effet natif. La sauvegarde originale est conservée. Le mode `status` affiche l'état du réglage.

**À noter :** l'icône et les miniatures déjà en cache ne sont pas rechargées simplement parce que le script est présent dans le dépôt. La modification n'est appliquée qu'après exécution de `install`. Consulter le README du dossier avant utilisation pour les détails techniques et les prérequis.

---

[Accueil](../README.md) · [Précédent](08-gnome-extensions.md) · [Suivant](10-logiciels.md)
