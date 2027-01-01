# 11 — Applications Vibe Coded

[Accueil](../README.md) · [Précédent](10-logiciels.md) · [Suivant](12-shell-terminal.md)

> **Dans ce chapitre :** applications personnelles développées avec l'aide du Vibe Coding, principalement en GTK4/libadwaita, dont **OpenCode Desktop** (qui remplace l’ancienne interface Perceptron, dépréciée), le lecteur musical **Semitone**, **Bureau** (ex-Iconostase, ex-Éditeur Bureau), le gestionnaire de fichiers **Fret** et son compagnon Android TV **Quai**, le contrôle à distance du laptop depuis un téléphone **zenbook-control-android** (service + APK Zenbook), ainsi que les extensions GNOME maison **Energie**, **Topbar**, **Quick Settings**, **Fenêtres**, **Clipboard** et **Window Visibility**.

**Portage upstream adapté :** Mail (`mail-postcard`) est compilé avec Claude depuis Postcard. Ses fonctions et la procédure d’installation sont décrites dans [10.1.4 — Messagerie : Mail](10-logiciels.md#1014--messagerie--mail).

## Organisation des ressources

Les dossiers sont classés par usage principal. Les extensions GNOME Shell restent regroupées dans [Extensions GNOME](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/).

- **01 — Multimédia** : Amplifaya, Calculette, Carrousel, Chihiro, Decibel, Disquaire, SPECTACLE, Semitone, Polaroid.
- **02 — Bureautique et rédaction** : Alexandrie, Casier, Grimoire, Grille, Dactylo, Leaf, Maquette.
- **03 — Fichiers et téléchargements** : Fret, Quai, Grabber, Valise.

Les personnalisations propres à Nautilus sont désormais regroupées dans [Ressources/Logiciels/Nautilus](../Ressources/Logiciels/Nautilus/README.md) et documentées au [chapitre 9](09-nautilus-workflow.md). Le composant **Thumbnailer Sushi** a rejoint cette centralisation : son dossier et sa documentation sont regroupés avec les autres composants Nautilus, et sa section ci-dessous reste la référence de son fonctionnement.
- **04 — Bureau et personnalisation** : Extension Manager, Bureau (ex-Iconostase).
- **05 — Système et utilitaires** : dconf-editor GTK4, Fisherman, Pacto, Perceptron, Silo, Radar, Sismographe, Snapper GTK4, systemd-gui, Vidange.

### Prérequis Python — cache des fichiers compilés

Avant d'installer une application Python, rediriger les caches `.pyc` de Python vers `~/.cache/python` :

```fish
mkdir -p ~/.config/environment.d
echo 'PYTHONPYCACHEPREFIX=${HOME}/.cache/python' > ~/.config/environment.d/python.conf
```

Vérifier dans fish : `echo $PYTHONPYCACHEPREFIX` doit afficher `/home/ogu/.cache/python` (effectif après reconnexion de session).

## 01 — Multimédia

- [11.22 — Amplifaya — moteur headless et interface](#1122--amplifaya--moteur-headless-et-interface)
- [11.7 — Decibel](#117--decibel)
- [11.32 — Polaroid](#1132--polaroid)
- [11.40 — Carrousel — Google Photos dans une fenêtre GNOME](#1140--carrousel--google-photos-dans-une-fenêtre-gnome)
- [11.42 — Calculette — calculatrice simple GNOME](#1142--calculette--calculatrice-simple-gnome)
- [11.27 — Disquaire](#1127--disquaire)
- [11.29 — Semitone](#1129--semitone)
- [11.35 — Chihiro](#1135--chihiro)
- [11.36 — SPECTACLE](#1136--spectacle)

## 02 — Bureautique et rédaction

- [11.3 — Grimoire](#113--grimoire)
- [11.23 — Grille](#1123--grille)
- [11.24 — Dactylo](#1124--dactylo)
- [11.52 — Leaf](#1152--leaf)
- [11.30 — Alexandrie](#1130--alexandrie)
- [11.34 — Maquette](#1134--maquette)
- [11.38 — Casier](#1138--casier)




## 03 — Fichiers et téléchargements

- [11.4 — Fret](#114--fret)
- [11.2 — Grabber](#112--grabber)
- [11.37 — Quai — serveur FTP compagnon pour Fret](#1137--quai--serveur-ftp-compagnon-pour-fret)
- [11.31 — Thumbnailer Sushi](#1131--thumbnailer-sushi)
- [11.39 — Valise](#1139--valise)

### 11.31 — Thumbnailer Sushi

**Thumbnailer Sushi** est maintenant livré sous forme de deux paquets Arch, accompagnés d’un installeur :

- `sushi-thumbnailer-docs-extra-1.7.0-1-any.pkg.tar.zst` : aperçus Sushi des documents, PDF simplifiés et archives, miniatures de documents et fichiers texte/code.
- `nautilus-vignettes-arrondies-sushi-1.0.0-1-x86_64.pkg.tar.zst` : rayon de coins Nautilus/Adwaita sur toutes les miniatures GNOME dans Nautilus, photos et PDF compris.
- `installer.sh` : installe les paquets disponibles, arrête proprement Nautilus et Sushi, purge automatiquement le cache de miniatures puis relance Nautilus s’il était actif.

Fonctions principales :

- **Aperçus Sushi** : DOCX, ODT, RTF, Markdown, PDF avec rendu simplifié, PPTX/ODP et XLSX/ODS.
- **Archives** : ZIP, TAR et variantes compressées, 7z, RAR et paquets Arch, listés sans extraction.
- **Miniatures** : les fichiers texte et code disposent d’un aperçu avec un bandeau indiquant leur nature ; les documents bureautiques, présentations et tableurs utilisent des fiches adaptées.
- **Coins arrondis** : toutes les miniatures GNOME de Nautilus suivent le rayon Nautilus/Adwaita lorsque le paquet complémentaire est installé.

La conversion s’exécute dans un processus Python séparé sans shell ; l’aperçu HTML applique une CSP restrictive et désactive JavaScript. Le rendu est destiné à la consultation rapide : les mises en page complexes et les formats Office binaires anciens (`.doc`, `.xls`, `.ppt`) ne sont pas pris en charge.

### Installation / mise à jour

Les deux paquets et le script sont présents dans [le dossier Thumbnailer Sushi](../Ressources/Logiciels/Nautilus/Thumbnailer%20Sushi/) (sous-dossier *Sushi thumbnailer extra*). Depuis ce sous-dossier, lancer sans sudo :

```bash
sh ./installer.sh
```

L’installeur purge lui-même le cache de miniatures : aucune commande de nettoyage séparée n’est requise. Pour simuler les opérations sans les appliquer, exécuter `sh ./installer.sh -s`.

Pour l’utilisation dans le workflow Nautilus, voir [9.6 — Aperçu et miniatures avec Sushi](09-nautilus-workflow.md#96--aperçu-et-miniatures-avec-sushi).

---

### 11.39 — Valise

**Valise 1.0.0** est un petit collecteur de fichiers GTK4/libadwaita. On y rassemble des fichiers au fil de la navigation, puis on les récupère ensemble par glisser-déposer, copier, couper ou dans une archive ZIP. Clipboard retient ce qu'on copie ; Valise retient ce qu'on veut emporter ailleurs. L’application est destinée à un usage strictement personnel et n’est pas diffusée.

#### Fonctions

- Ajout par glisser-déposer, **Ctrl+V** (depuis Fichiers ou le sélecteur de Clipboard) ou bouton **+** ; fichiers et dossiers acceptés, doublons ignorés.
- Sélection par cercle, cochée par défaut ; **Ctrl+A** sélectionne tout et **Ctrl+Maj+A** désélectionne tout.
- Actions sur la sélection : **Ctrl+C** pour copier, **Ctrl+X** pour couper et coller dans Fichiers, création d’une archive ZIP nommée par défaut `valise-AAAA-MM-JJ.zip`, ou retrait avec **Suppr**.
- Le glisser vers une destination extérieure (site web, pièce jointe, Fichiers…) emporte toute la sélection si la ligne saisie est cochée ; une ligne non cochée part seule.
- Survol : miniature des images, premières lignes des textes ou grande icône, avec le dossier d’origine.
- Clic droit : ouvrir le dossier d’origine ou retirer l’élément ; le menu permet aussi de vider toute la valise.
- Valise conserve des **références aux fichiers, jamais des copies**. La liste persiste dans `~/.local/state/valise/items.json`. Un fichier déplacé ou supprimé apparaît grisé comme « Introuvable » ; son état est revérifié au retour sur la fenêtre.
- La commande `valise fichier1 fichier2…` ajoute les éléments à la valise ouverte.

#### Toujours au premier plan

Sous Wayland, une application ne peut pas demander elle-même à être placée au premier plan. L'extension GNOME Shell maison **Fenêtres** s'en charge, fonction **Toujours au premier plan** : Valise figure par défaut dans sa liste « Au premier plan dès l'ouverture ».

#### Installation

Dépendances : `python`, `python-gobject`, `gtk4`, `libadwaita` et `gdk-pixbuf2`.

Le paquet `valise-1.0.0-1-any.pkg.tar.zst` doit être placé dans le dossier Valise, puis installé :

```fish
sudo pacman -U valise-1.0.0-1-any.pkg.tar.zst
```

#### Reconstruction

Depuis le répertoire des sources :

```fish
PKGEXT=.pkg.tar.zst makepkg -f
```

#### Organisation technique

- Lanceur : `/usr/bin/valise` ; point d’entrée : `/usr/lib/valise/main.py`.
- Modules : `application.py`, `window.py`, `row.py`, `item.py`, `store.py` et `transfer.py`, sous `/usr/lib/valise/valise/`.
- Données persistantes : `~/.local/state/valise/items.json`.
- Identifiant desktop : `io.gitlab.shogu.Valise` ; icônes applicative et symbolique installées dans `hicolor`.
- Le code est installé dans `/usr/lib/valise/`, et non dans `site-packages`, pour éviter les problèmes liés aux mises à jour Python.

#### Tests

Tests déjà effectués hors session GNOME avec GTK 4.14, libadwaita 1.5 et rendu Broadway : lancement sans erreur, chargement de la liste, sélection, fichiers introuvables grisés, aperçu d’image et de texte, affichage du dossier d’origine, création d’un ZIP avec arborescence correcte et contrôle `ruff` sans erreur.

À vérifier en session : glisser-déposer dans les deux sens avec Fichiers, navigateur et courriel ; copier/couper-coller vers Fichiers ; ajout par Ctrl+V depuis Fichiers et Clipboard ; miniatures ; ouverture automatiquement au premier plan via l’extension Fenêtres.

Le [README de Valise](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/03-Fichiers-et-telechargements/Valise/README.md) reprend les instructions de l’application.

---

## 04 — Bureau et personnalisation

- [11.21 — Extension Manager](#1121--extension-manager)
- [11.25 — Bureau](#1125--bureau)

## 03 — Fichiers et téléchargements

- [11.4 — Fret](#114--fret)
- [11.2 — Grabber](#112--grabber)
- [11.37 — Quai — serveur FTP compagnon pour Fret](#1137--quai--serveur-ftp-compagnon-pour-fret)
- [11.31 — Thumbnailer Sushi](#1131--thumbnailer-sushi)
- [11.39 — Valise](#1139--valise)

## 05 — Système et utilitaires

- [11.28 — Vidange](#1128--vidange)
- [11.33 — Perceptron — interface GNOME pour OpenCode](#1133--perceptron--interface-gnome-pour-opencode)
- [11.41 — Synapse — interface GNOME pour claude.ai](#1141--synapse--interface-gnome-pour-claudeai)
- [11.15 — dconf-editor GTK4](#1115--dconf-editor-gtk4)
- [11.8 — Fisherman](#118--fisherman)
- [11.9 — Pacto](#119--pacto)
- [11.11 — Silo](#1111--silo)
- [11.10 — Radar](#1110--radar)
- [11.6 — systemd](#116--systemd)
- [11.13 — Sismographe](#1113--sismographe)
- [11.14 — Snapper GTK4](#1114--snapper-gtk4)

## Extensions GNOME Shell

- [11.45 — Energie](#1145--energie)
- [11.46 — Topbar](#1146--topbar)
- [11.47 — Quick Settings](#1147--quick-settings)
- [11.48 — Fenêtres](#1148--fenêtres)
- [11.49 — Clipboard](#1149--clipboard)
- [11.50 — Window Visibility](#1150--window-visibility)
- [11.51 — zenbook-control-android](#1151--zenbook-control-android)

Les six extensions sont présentées ensemble, avec la procédure d'installation et de remplacement, dans [8 — Extensions GNOME](08-gnome-extensions.md). Leurs archives et sources sont dans [Ressources — Extensions GNOME](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/). Les anciennes extensions remplacées ne sont plus archivées dans le dépôt (décembre 2026) : elles restent dans l'historique git et en sauvegarde locale, en dernier recours.

## 01 — Multimédia

### 11.22 — Amplifaya — moteur audio PipeWire

**Amplifaya 0.5.1** est un moteur audio PipeWire basé sur le cœur DSP de JamesDSP, sans interface graphique au démarrage et sans Qt. Le profil ClearPenguin est chargé par défaut ; une interface GTK4/libadwaita reste disponible à la demande avec `amplifaya-gui`.

Depuis la 0.5.0, PipeWire charge directement le traitement et WirePlumber insère le filtre devant la sortie audio. Le démon `amplifayad` et le service utilisateur `amplifaya.service` ont été supprimés. La commande `amplifayactl` pilote directement le traitement et conserve son état dans `~/.config/amplifaya/state.conf`.

La 0.5.1 ajoute la bascule automatique vers le son natif lors de la détection d’un casque, puis le retour du traitement sur les haut-parleurs, sans service séparé. La marge avant traitement est réglable de 0 à 6 dB (0 par défaut). La détection de la prise jack physique reste à vérifier en session réelle.

Commandes principales : `amplifayactl status`, `test`, `ab`, `bypass on|off`, `bass on|off`, `wide on|off`, `marge 0…6`, `presets` et `preset NOM`. Lance un morceau pendant `test` ou `ab`. Désactive JamesDSP ou EasyEffects pour éviter un double traitement.

**Mise à jour depuis 0.4.x :** mets la musique en pause, installe le nouveau paquet, désactive l’ancien service s’il existe, puis redémarre PipeWire et WirePlumber. La version 0.4.0 pouvait forcer la carte son à 100 % : baisse le volume avant de reprendre la lecture.

```fish
sudo pacman -U ./amplifaya-full-0.5.1-1-x86_64.pkg.tar.zst
systemctl --user disable --now amplifaya.service 2>/dev/null
systemctl --user restart pipewire wireplumber pipewire-pulse
amplifayactl status
amplifayactl test
```

Le paquet moteur seul est `amplifaya-0.5.1-1-x86_64.pkg.tar.zst`. Le dépôt contient encore l’archive 0.4.0 ; ajoute manuellement le paquet 0.5.1 dans le dossier [Amplifaya](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/01-Multimedia/Amplifaya/).

- Le moteur utilise environ 2 Mo de mémoire ; l’interface environ 100 Mo lorsqu’elle est ouverte.
- Pas de Bluetooth ; tous les effets de JamesDSP ne sont pas repris.



### Vérification après installation

Lance un morceau (MP3 ou autre) et laisse-le jouer pendant toute la vérification. Ces commandes contrôlent le volume matériel, le volume de la sortie Amplifaya, la sortie par défaut, le journal du moteur et enfin le traitement audio réel :

```fish
pactl get-sink-volume alsa_output.pci-0000_63_00.6.analog-stereo
pactl get-sink-volume amplifaya
pactl get-default-sink
journalctl --user -u amplifaya -b --no-pager | grep carte
amplifayactl test
amplifayactl ab
```

Résultat attendu sur la configuration testée : la carte physique est à **100 %**, la sortie par défaut est `amplifaya`, le journal indique que la carte a été mise à 100 % et que le volume Amplifaya a été ajusté. `amplifayactl test` doit confirmer que le son est modifié. `amplifayactl ab` alterne quatre fois entre le traitement Amplifaya et le son d'origine, puis restaure l'état initial. Les noms de sink peuvent varier d'une machine à l'autre : si la carte physique n'a pas le nom indiqué, repère son nom exact avec `pactl list short sinks` et adapte la première commande.

L'interface est incluse dans ce même paquet et peut être ouverte à la demande :

```fish
amplifaya-gui
```

Commandes utiles : `amplifayactl test`, `amplifayactl ab`, `amplifayactl bypass on|off`, `amplifayactl bass on|off`, `amplifayactl wide on|off`, `amplifayactl outputs`, `amplifayactl output NOM`, `amplifayactl stop` et `amplifayactl start`. Journaux : `journalctl --user -u amplifaya.service -b`.



### 11.32 — Polaroid

**Polaroid** est une visionneuse d’images GNOME basée sur un fork de [Loupe](https://gitlab.gnome.org/GNOME/loupe), écrite en Rust avec GTK4 et libadwaita. Elle remplace le paquet GNOME `loupe` dans ce setup et ajoute un éditeur pour annoter les captures d’écran.

Fonctions principales :

- **Visionneuse** : zoom, navigation entre les images d’un dossier, propriétés et impression.
- **Annotations** : flèches, cercles, rectangles, traits, dessin libre et étiquettes de texte, en six couleurs.
- **Étiquettes de texte** : déplacement à la souris et modification par double-clic.
- **Retouches** : recadrage, rotation et retournement.
- **Historique** : annuler avec `Ctrl+Z`, rétablir avec `Ctrl+Maj+Z`.
- **Copier le texte de l’image** (51.6.0) : bouton dans la barre de titre ou `Ctrl+Maj+C`, Tesseract français/anglais, texte copié dans le presse-papiers avec le nombre de mots ; lignes recollées en paragraphes (code, listes et menus gardent leurs retours à la ligne).

#### Flux de travail avec les captures d’écran

1. Faire une capture d’écran GNOME et cliquer sur sa notification pour l’ouvrir dans Polaroid.
2. Cliquer sur le bouton de recadrage pour ouvrir l’éditeur, puis ajouter les annotations.
3. Cliquer sur **Remplacer** : le fichier est remplacé par l’image annotée, celle-ci est copiée dans le presse-papiers et l’original est conservé **72 heures** dans `~/.cache/polaroid/originals/`.

#### Installation et remplacement de Loupe

Le paquet Arch compilé est fourni dans [le dossier Polaroid](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/01-Multimedia/Polaroid/), avec les sources `sources_POLAROID-51.6.0.tar.xz`. Désinstaller d'abord Loupe, puis installer le paquet local depuis ce dossier :

```fish
sudo pacman -Rns loupe
sudo pacman -U ./polaroid-51.6.0-1-x86_64.pkg.tar.zst
```

Lancer ensuite Polaroid depuis la grille d’applications GNOME ou avec `polaroid`.

Licence : **GPL-3.0-or-later**, comme Loupe.

---

### 11.40 — Carrousel — Google Photos dans une fenêtre GNOME

**Carrousel 2.0.1** enveloppe [Google Photos](https://photos.google.com) dans une véritable fenêtre GTK4/libadwaita, avec WebKitGTK, et y ajoute une bibliothèque des photos locales du disque. Il conserve l'interface et les fonctions du service web officiel tout en apportant une barre latérale et une intégration GNOME natives. La version 2.0.0 fiabilise l’export : téléchargement confié à Google (sélection complète, vidéos, dossier verrouillé), archive extraite automatiquement dans un dossier daté d’Images, photo ouverte téléchargée via le bouton de Google (vidéos comprises). La version 2.0.1 épure la barre latérale : les albums et catégories automatiques que Google ajoute à son menu (Réseaux sociaux, Notes, Identité…) sont masqués par défaut et activables dans les préférences, les doublons sont écartés, et l'entrée « Paramètres » en double disparaît. Projet personnel, non affilié à Google.

La Library API Google Photos ne donnant plus accès à l'ensemble de la photothèque des utilisateurs depuis le 31 mars 2025, Carrousel utilise le site officiel plutôt qu'un client natif indépendant.

#### Fonctions

- Barre latérale native en catégories : Photos, Explorer, Albums, Partages, Archives, Dossier verrouillé et Corbeille, plus les photos locales ; la sélection suit la page affichée, y compris dans un album ou une photo.
- **Photos locales** : toutes les images du dossier Images dans une grille de miniatures classée par mois (date EXIF, sinon date du fichier), au même endroit que les photos Google.
- **Supports externes** (clés USB, cartes SD, disques) dans la barre latérale, avec **éjection** ; copie vers le dossier personnel au lieu du déplacement.
- **Visionneuse intégrée** pour les photos, localement et sur le web.
- **Barres de sélection natives** (Google et photos locales) : copier, déplacer vers, ouvrir avec, corbeille ; clic droit de la page Google rétabli.
- **Bouton Polaroid** sur les photos Google (copie temporaire de l'original ouverte dans Polaroid) ; **favori** (étoile pleine ou vide) à jour au clic ; barre d'outils native sur les photos Google ouvertes en grand, épurée des boutons incompatibles avec WebKitGTK (« Plus d'options », « Modifier ») et des boutons généraux de Google (Aide, Applications, Compte…).
- Menu latéral Google masqué par défaut (option désactivable), entrées de la barre latérale masquables.
- Recherche Google Photos dans la barre d'en-tête, notamment par sujets, lieux, dates et texte dans les images.
- Session persistante entre les lancements ; déconnexion avec effacement des cookies et données du site après confirmation.
- Ligne de stockage : **mot de passe Google mémorisé dans le trousseau GNOME** (saisi et validé automatiquement, dossier verrouillé) ; **mode confidentialité** (bouton et <kbd>Ctrl</kbd>+<kbd>H</kbd>) qui floute toutes les images.
- Téléchargements dans `~/Images`, téléchargés **photo par photo** (plus de `.zip`), original retrouvé aussi dans les images de fond si besoin, message unique à la fin et alerte si rien ne démarre.
- Import par glisser-déposer ou par le bouton Google Photos, qui ouvre le sélecteur GNOME.
- Liens externes ouverts dans le navigateur par défaut ; pages Google de connexion et de compte conservées dans Carrousel.
- Barre latérale repliable sous 640 px, zoom mémorisé, taille et état de fenêtre mémorisés.
- Gestes de navigation au pavé tactile et boutons précédent/suivant de la souris.

#### Installation

Le paquet Arch précompilé `carrousel-2.0.1-1-any.pkg.tar.zst` est fourni dans [le dossier Carrousel](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/01-Multimedia/Carrousel/). Depuis la racine du dépôt :

```fish
sudo pacman -U "Ressources/Applis vibe codées en Libadwaita/01-Multimedia/Carrousel/carrousel-2.0.1-1-any.pkg.tar.zst"
```

Dépendances principales : `python`, `python-gobject`, `gtk4`, `libadwaita` (≥ 1.5) et `webkitgtk-6.0`. Le paquet configure le schéma GSettings et les caches d'icônes et de menus à l'installation.

Le [README de Carrousel](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/01-Multimedia/Carrousel/README.md) détaille les raccourcis, réglages, fichiers de session, dépannage et reconstruction depuis les sources.

---

### 11.42 — Calculette — calculatrice simple GNOME

**Calculette 1.0** est une calculatrice simple pour GNOME écrite en C, avec GTK4 et libadwaita : addition, soustraction, multiplication, division et pourcentage.

Elle **remplace l'application native `gnome-calculator`**. Si celle-ci est installée, la désinstaller :

```fish
sudo pacman -Rns gnome-calculator
```

Le paquet `calculette-1.0-1-x86_64.pkg.tar.zst` et les sources `Calculette-sources.zip` sont fournis dans [le dossier Calculette](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/01-Multimedia/Calculette/). Depuis ce dossier :

```fish
sudo pacman -U ./calculette-1.0-1-x86_64.pkg.tar.zst
```

---

### 11.7 — Decibel

Fork personnalisé de **Decibels**, le lecteur audio GNOME. Les modifications apportées permettent notamment de supprimer un titre avec `Suppr` et d'éviter l'ouverture d'une seconde fenêtre lorsqu'un fichier audio est ouvert pendant une lecture : le nouveau morceau remplace celui de la fenêtre existante.

**Paquet fourni : `decibel-49.6.1-1-any.pkg.tar.zst`.**

### Installation

```fish
sudo pacman -U ./decibel-49.6.1-1-any.pkg.tar.zst
```

### Désinstallation

```fish
sudo pacman -Rns decibel
```

### Capture

Une capture de l'interface de Decibel n'a pas été fournie dans cet envoi. Elle pourra être ajoutée sous `../Ressources/screenshots/vibe-coded/decibel.png`.

---

### 11.27 — Disquaire

**Disquaire 1.7.6** est un éditeur GTK4/libadwaita de tags MP3 et FLAC pour GNOME. Il conserve sept éléments — artiste, titre, album, année, genre, pochette et paroles — plus les tags **ReplayGain**. Les autres tags sont supprimés lors du nettoyage automatique ou à l’enregistrement. La date est normalisée à l’année seule.

La version documentée propose notamment le nettoyage automatique, la normalisation des dates et pochettes, la recherche globale avec index en cache, l’édition groupée, la mise en forme artiste/titre, la réserve de pochettes par genre, la recherche de paroles LRCLIB avec traitement en lot, la recherche floue de doublons, la conversion FLAC vers MP3 320 kb/s et l’annulation des dernières opérations.

Les modifications de pochette, la mise en forme et les valeurs récupérées en ligne sont enregistrées directement. Les modifications manuelles dans les champs restent en attente, signalées par un point bleu. Le nettoyage automatique peut être désactivé dans les préférences.

**Installation du paquet 1.7.6** :

~~~fish
sudo pacman -U "Ressources/Applis vibe codées en Libadwaita/01-Multimedia/Disquaire/disquaire-1.7.6-1-any.pkg.tar.zst"
~~~

Le dossier contient le paquet 1.7.6 (et ses sources).



---

### 11.29 — Semitone

**Semitone** est un lecteur musical GTK4/libadwaita écrit en Vala, fork de [Gapless](https://gitlab.com/Lalaggi/semitone/-/tree/main) (dans la lignée de G4Music). Le fork est compilé avec **Claude** pour ce setup et remplace l’installation du paquet `gapless` depuis l’AUR.

Fonctions annoncées par le projet :

- Lecture sans blanc entre les morceaux (*gapless*) via GStreamer.
- Paroles synchronisées au format LRC, avec 13 fournisseurs.
- Égaliseur à six bandes et prise en charge de ReplayGain.
- Gestion des playlists et intégration MPRIS avec GNOME.
- Exposition du chemin du fichier local pour permettre « Ouvrir dans Disquaire » et « Afficher dans Fichiers » depuis Topbar.
- Identifiant de morceau pour un positionnement précis dans la barre de progression.
- Signal de changement d’état de l’aléatoire : l’interface suit l’état réel, et sa désactivation restaure le tri antérieur plutôt qu’un tri par titre.
- Exposition du titre suivant, y compris le premier morceau après le dernier avec « Tout répéter ».

Le paquet Arch compilé est inclus dans le dossier [Semitone](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/01-Multimedia/Semitone/), comme les autres paquets maison : **`semitone-1.5.1-12-x86_64.pkg.tar.zst`** (avec l'archive des sources `semitone-1.5.1-12-sources.tar.gz`). Pour retrouver le lecteur dans le menu de l'horloge et afficher une icône musicale animée tout à gauche de la barre supérieure, voir [Topbar](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Topbar/). Les ajouts MPRIS sont destinés à l’intégration avec [Topbar](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Topbar/). La comparaison effectuée indique que les bibliothèques utilisées sont identiques à celles de l’ancien paquet et que l’interface intégrée est identique octet pour octet. Une fois le fichier `semitone-*.pkg.tar.zst` copié dans ce dossier, ouvrir un terminal dans ce dossier et installer le paquet :

```fish
set paquets_semitone (find . -maxdepth 1 -type f -name 'semitone*.pkg.tar.zst')
if test (count $paquets_semitone) -eq 1
    sudo pacman -U "$paquets_semitone[1]"
else
    echo 'Conserver un seul paquet Semitone dans ce dossier avant installation.''
end
```

La procédure ci-dessus fonctionne dès qu’un unique paquet `semitone*.pkg.tar.zst` est ajouté dans le dossier Semitone. La version référencée dans le dépôt est **1.5.1-12**.


---

### 11.35 — Chihiro

**Chihiro** est une application d’ambiance de travail dans l’esprit de **Lofi Girl**, destinée à accompagner les sessions de concentration : une fenêtre GTK4 sans barre de titre joue une vidéo locale muette de Chihiro en plein cadre, en boucle sans coupure, avec le direct audio de Lofi Girl en bande son. Son paquet intègre une extension GNOME Shell qui ajoute une bascule de lancement dans les réglages rapides (`chihiro-quicksettings-launch-toggle@ogu`).

**Paquet fourni :** `chihiro-0.10.0-1-any.pkg.tar.zst` (fourni dans [le dossier Chihiro](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/01-Multimedia/Chihiro/)).

Depuis ce dossier, installer le paquet :

```fish
sudo pacman -U ./chihiro-0.10.0-1-any.pkg.tar.zst
```

Sous Wayland, **se déconnecter puis se reconnecter** : GNOME Shell ne découvre les nouvelles extensions qu’à l’ouverture de session. Activer ensuite l’extension intégrée :

```fish
gnome-extensions enable chihiro-quicksettings-launch-toggle@ogu
```

Depuis la **0.9.0**, la tuile offre un choix de radios (LO-FI Hip-Hop, LO-FI Girl, Reggae Roots, Reggae, Ambient, Electro, Dub, Dubstep, Trance, Grunge, Hip-Hop, Cumbia ou Silence), un interrupteur « Vidéo » (radio seule sans fenêtre) et un état qui suit la présence de l’application sur le bus, même quand Chihiro est ouvert ou fermé autrement. Voir le [README de Chihiro](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/01-Multimedia/Chihiro/README.md).

---

### 11.36 — SPECTACLE

**SPECTACLE** est un lecteur YouTube qui permet de lire les contenus **avec ou sans vidéo**. Il comprend également une fonction nommée **Rideau** (son seul) et un filtre **Vidéos / Albums** pour lire les albums officiels en continu, ainsi que des **radios sans fin** réapprovisionnées depuis le dernier titre joué.

**Version fournie : `0.6.1`** (paquet `spectacle-ogu-0.6.1-1-any.pkg.tar.zst`, sources `spectacle-ogu-0.6.1-sources.tar.gz`). Cette version apporte des **améliorations de fluidité de lecture** et un **saut plus réactif dans la vidéo**.

Le paquet et les éventuelles sources seront ajoutés manuellement dans [le dossier SPECTACLE](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/01-Multimedia/SPECTACLE/). Les dépendances et la procédure d’installation seront précisées lorsque le README technique sera disponible.

Voir le [README de SPECTACLE](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/01-Multimedia/SPECTACLE/README.md).

---

## 02 — Bureautique et rédaction

### 11.3 — Grimoire

Éditeur Markdown local GTK4/libadwaita utilisant **GtkSourceView 5** et **WebKitGTK 6**. **Version documentée : 0.3.1.** Il permet de parcourir des dossiers de documents Markdown, d’éditer les fichiers et d’afficher leur rendu.

La version 0.3.1 charge WebKit à la demande (ouverture plus rapide en mode Code), répare l'export PDF dans toutes les langues et affiche la version du paquet dans « À propos ». La version 0.3.0 ajoute les actions sur les notes (renommer, dupliquer, déplacer, afficher dans Fichiers, épingler dans le widget, créer un rendez-vous et supprimer avec annulation pendant 5 secondes), le renommage des dossiers épinglés et l’accès aux notes depuis la recherche GNOME. Les notes épinglées sont également consultables dans le menu de l’horloge GNOME avec [Topbar](11-applications-vibe-coded.md#1146--topbar) : catégories, recherche, tâches, couleurs, rendez-vous et corbeille, avec le raccourci `Super+Alt+N`. L’icône violette est fournie à toutes les tailles, dock compris.

**Paquet fourni : `grimoire-ogu-0.3.1-2-any.pkg.tar.zst`** (sources : `grimoire-ogu-0.3.1-2-sources.tar.gz`).

Pour le widget de notes dans le menu de l'horloge, installer également **Topbar**. Voir les README dédiés de [Grimoire](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/02-Bureautique-et-redaction/Grimoire/readme_grimoire.md) et de [Topbar](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Topbar/).

### Installation

```fish
sudo pacman -U ./grimoire-ogu-0.3.1-2-any.pkg.tar.zst
grimoire
```

> Si le copier-coller remplace le nom de commande, utiliser simplement `grimoire`.

### Désinstallation

```fish
sudo pacman -Rns grimoire-ogu
```

---

### 11.23 — Grille

**Grille** est une visionneuse simple de fichiers tableurs, codée avec **Claude**.

Application **Rust** GTK4/libadwaita en lecture seule : classeurs **XLSX, XLS, XLSB, ODS** et fichiers **CSV**, affichage feuille par feuille, valeur et formule de la cellule cliquée, export du classeur en **PDF** (d’après les métadonnées du paquet). App id `io.gitlab.shogu.Grille`, commande `grille`.

**Paquet fourni : `grille-0.2.0-1-x86_64.pkg.tar.zst`** (dans [le dossier Grille](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/02-Bureautique-et-redaction/Grille/)). Sources non jointes.

Depuis le dossier contenant le paquet :

```fish
sudo pacman -U ./grille-0.2.0-1-x86_64.pkg.tar.zst
```

Paquet inspecté ; fonctionnement non vérifié en session GNOME réelle.

### 11.38 — Casier

**Casier 1.4.0** est une application GTK4/libadwaita en Python destinée à récupérer, identifier, corriger et archiver les devoirs déposés par les élèves. Les élèves envoient leur fichier depuis un lien Dropbox File Request, sans compte Dropbox. Casier rapproche les fichiers des élèves, affiche les rendus, retards et copies manquantes, puis associe chaque copie à une note et une appréciation.

#### Fonctions

- Gestion des classes et import des listes d’élèves (un nom par ligne au format NOM Prénom ou un CSV Nom;Prénom).
- Création de devoirs avec barème, échéance, consignes et document joint ; génération d’une demande de fichiers Dropbox et d’un QR code à partager.
- Synchronisation des dépôts toutes les deux minutes tant que la page du devoir reste ouverte ; attribution manuelle des fichiers non reconnus.
- Correction des PDF, images, vidéos et textes extraits de fichiers Word/ODT, avec note et appréciation par élève.
- Fermeture des dépôts, renommage des copies (NOM_Prénom_Devoir), export CSV des notes et archivage.
- Mode dossier local pour les dépôts provenant d’un dossier Dropbox synchronisé sur le PC.
- Sauvegarde automatique quotidienne de la base, conservation des 30 dernières sauvegardes et restauration depuis l’application.

#### Installation

Le paquet Arch casier-1.4.0-1-any.pkg.tar.zst et l’archive de sources casier-1.4.0-sources.tar.gz sont les livrables de cette version. Ils sont fournis dans le dossier Casier ; installer le paquet depuis ce dossier :

~~~fish
sudo pacman -U ./casier-1.4.0-1-any.pkg.tar.zst
~~~

Dépendances automatiques : python-gobject, python-cairo, python-qrcode, gtk4, libadwaita, poppler-glib, libsoup3 et libsecret. Facultatifs : gst-plugins-good pour l’aperçu vidéo/audio et libheif pour les photos HEIC.

#### Première connexion à Dropbox

Dans Préférences → Dropbox → Connecter, créer une application Scoped access / Full Dropbox dans la console Dropbox. Accorder les permissions account_info.read, files.metadata.read, files.content.read, files.content.write, file_requests.read, file_requests.write, sharing.read et sharing.write, puis saisir l’App key dans Casier. Ouvrir la page d’autorisation, accepter et coller le code fourni. Le jeton est conservé dans le trousseau GNOME. Après l’ajout de permissions, déconnecter puis reconnecter Casier.

#### Données et sauvegardes

- Base : ~/.local/share/casier/casier.db.
- Sauvegardes : ~/.local/share/casier/sauvegardes/ (30 derniers jours).
- Copies récupérées : ~/.local/share/casier/depots/.
- Archives : ~/Documents/Casier/ (emplacement modifiable dans les Préférences).
- Espace Dropbox : Casier/<année>/<classe>/<devoir> et Casier/<année>/<classe>/Consignes/.

La suppression d’un devoir ou d’une classe peut également supprimer les fichiers correspondants dans Dropbox. Le nettoyage d’une année supprime Casier/<année> côté Dropbox, sans effacer les copies et notes déjà récupérées localement. Les fichiers supprimés dans Dropbox restent récupérables 30 jours dans « Fichiers supprimés ».

Pour le guide complet, voir le README de Casier dans le dossier de l’application.

---

### 11.24 — Dactylo

**Dactylo** (paquet **0.21.3**) est un traitement de texte GNOME en Rust, GTK4/libadwaita, basé sur `letters-core` de gtk-office-suite. Il prend en charge DOCX, ODT, Markdown, texte brut, HTML et la lecture/export PDF. Les nouveautés **0.21.2 et 0.21.3** conservent les puces personnalisées des documents (✓, ▪, ➢…, reprises avec Entrée), la taille des lignes vides et le retrait/centrage des tableaux dans les DOCX, et suppriment les lignes vides parasites des fins de section continues de LibreOffice. Les fonctions documentées depuis 0.8.0 comprennent un aperçu paginé en direct, l’OCR français (images et PDF scannés), une règle graduée, des commandes de paragraphe plus compactes, la correction orthographique globale, un mode concentration amélioré et des corrections de sélection, de défilement et de copie sur clé USB.

### Nouveautés 0.8.1 à 0.11.0

- **Aperçu en direct** : panneau à droite, F12 pour l’afficher/masquer, rendu différé après la frappe, suivi de la page et du curseur, clic pour positionner le curseur et double-clic pour ouvrir l’outil d’une image, frise, tableau ou cartouche. Largeur mémorisée ; panneau masqué en mode concentration et dans les onglets PDF.
- **OCR en français** : Tesseract reconnaît le texte imprimé d’une image collée, d’un fichier image ou d’un PDF scanné. Le texte peut remplacer l’image collée, être inséré sous une image ou être copié depuis un onglet PDF. Les pages PDF sont traitées avec progression ; une opération OCR s’annule en un seul Ctrl+Z. L’écriture manuscrite et les documents complexes en plusieurs colonnes restent moins bien reconnus.
- **Règle graduée** : Ctrl+R, graduation tous les 0,25 cm, réglage du retrait du paragraphe et lignes repères verticales.
- **Paragraphes et orthographe** : style courant indiqué par l’icône ¶, retrait basculant, boutons dédiés d’alignement à gauche et de centrage ; « Corriger tout le document » applique la première suggestion après confirmation, avec une seule annulation.
- **Mode concentration et interface** : page blanche plein écran, ligne en cours centrée si l’option est activée, entrée/sortie sans perdre la position du curseur. Barre d’outils plus compacte, Annuler/Rétablir à gauche, boutons d’insertion regroupés dans « + » lorsque la fenêtre est étroite.
- **Préférences** : aperçu à droite au démarrage et bouton OCR masquable.
- **Corrections** : la sélection est conservée lors du changement de police, taille ou couleur ; le clic dans la page ne provoque plus de remontée intempestive ; les erreurs d’enregistrement expliquent la cause probable ; la copie sur clé USB passe par des fichiers préparés localement.

### Modèles fournis

Quatre modèles DOCX sont fournis dans l’archive `Modèles de cours en docx (Dactylo).tar.xz` :
- `Cours.docx`
- `Page de garde de séquence.docx`
- `Bac blanc Français.docx`
- `Bac blanc Histoire-Géographie.docx`

L’archive se trouve dans `Ressources/Applis vibe codées en Libadwaita/02-Bureautique-et-redaction/Dactylo/Modeles/`. Après extraction, importer les fichiers DOCX depuis les préférences (`Ctrl+,`). Ils ne sont pas importés automatiquement.

### Installation

**Paquet fourni : `dactylo-0.21.3-1-x86_64.pkg.tar.zst`** (remplace l’ancien paquet `samizdat`), avec ses sources `dactylo-0.21.3-sources.tar.gz`. Les dépendances OCR `tesseract` et `tesseract-data-fra` sont déclarées.

```fish
sudo pacman -U "Ressources/Applis vibe codées en Libadwaita/02-Bureautique-et-redaction/Dactylo/dactylo-0.21.3-1-x86_64.pkg.tar.zst"
```

### 11.52 — Leaf

**Leaf** (paquet **0.1.0.beta.1-14**) est un traitement de texte GNOME en Rust, GTK4/libadwaita, basé sur **Leaf** de frandavid100/leaf (GPL-3.0), dont le moteur documentaire est **WordCraft**. C'est la version personnelle : aucun changement au moteur, seul l'hôte GTK (`src/gnome/*`) est modifié. Il ouvre et enregistre les fichiers Word (docx) et LibreOffice (odt).

- **Français** : interface et correcteur d'orthographe en français, catalogue gettext `leaf` (langue du système en anglais, espagnol et français) — correcteur toujours en français, quelle que soit la langue marquée dans le fichier.
- **Barre d'outils en haut** en **îlots nommés** (Caractères, Paragraphe, Insérer, Page), allégée (sans le bouton de style « Normal » ni barre de défilement) ; **règle toujours visible**, aux couleurs de GNOME, sans recouvrir le texte.
- **Zoom à 125 %** à chaque ouverture et **texte justifié** pour les nouveaux documents ; zoom réglable dans la barre d'outils (loupe −, valeur, loupe +) et recherche dans « Personnaliser la barre d'outils ».
- **Page toujours claire**, même en thème sombre.
- **Lecture du texte d'une image** (OCR Tesseract français) : bouton « Ajouter son texte » après insertion d'une image ; Ctrl+Z retire le texte. Les **images insérées sont déplaçables** tout de suite (habillage Carré).
- Bouton **Ouvrir** à côté d'Annuler (clic pour ouvrir, flèche pour un nouvel onglet) ; **double clic sur le titre** (ou l'onglet) pour nommer le document.
- **Ouvrir un PDF** : le texte arrive dans un document modifiable (lu par OCR si c'est un scan), une page par page.
- **Livret de séquence** (menu principal) : plusieurs documents réunis en un PDF, avec page de garde, sommaire et numéros de page. Les **PDF sont allégés** (photos recompressées, texte toujours net).
- Outil **Frise chronologique** (zone Insérer) : dates et événements dessinés en image, modifiable par clic droit → « Modifier la frise… ».
- Bouton **Bordures** : encadre les paragraphes sélectionnés en un clic (un second clic enlève le cadre).
- Outil **Mise en page** (papier, orientation paysage, marges).
- **Exporter → Enregistrer en DOCX et PDF** : enregistre le document et crée, à côté, le PDF du même nom.

**Icône** : machine à écrire redessinée (celle de Dactylo), installée sous le nom de Leaf.

### Installation

**Paquet fourni : `leaf-0.1.0.beta.1-14-x86_64.pkg.tar.zst`**, avec l'archive `leaf-ogu-docs.zip` (README, `MEMO-TECHNIQUE.md`, `leaf-ogu.patch`, catalogue `fr.po`, icônes). Dépendances optdepend : `tesseract` + `tesseract-data-fra` (lecture du texte des images et des PDF), `poppler` + `poppler-glib` (ouverture des PDF, livret).

```fish
sudo pacman -U "Ressources/Applis vibe codées en Libadwaita/02-Bureautique-et-redaction/Leaf/leaf-0.1.0.beta.1-14-x86_64.pkg.tar.zst"
```

La commande est `leaf` ; app id `io.github.frandavid100.leaf`. Depuis la racine du dépôt, l'équivalent du dossier pour résoudre les dépendances OCR :

```fish
sudo pacman -S --needed poppler poppler-glib tesseract tesseract-data-fra
```

### 11.30 — Alexandrie

**Alexandrie** est une visionneuse simple de Wikipédia en français pour GNOME, développée en GTK 4/libadwaita. Elle est conçue pour préparer des cours d'histoire, de géographie et de littérature : lecture épurée d'articles, collecte d'extraits et export de fiches PDF.

- **Lecture** : onglets, sommaire latéral, aperçu des liens au survol, recherche dans l'article et historique.
- **Repères et lieux** : dates clés extraites de Wikidata (vie, œuvres, événements, fonctions), carte OpenStreetMap et ouverture des lieux cités dans GNOME Cartes.
- **Panier d'extraits** : passages, images, dates, consignes et glossaire ; documents numérotés, à copier dans un traitement de texte ou à exporter en PDF.
- **Favoris** : classement par tags libres.
- **Sources** : Wikipédia (« Encyclopédie »), Vikidia (8–13 ans), Wikisource (« Textes ») et Wikimedia Commons (« Images »). Le Wiktionnaire s'ouvre au double-clic ; les articles proposent aussi « Voir aussi ».

### Installation et lancement

Depuis le dossier des sources, sur Arch Linux ou CachyOS :

```sh
makepkg -si
```

Ou installer le paquet précompilé, une fois ajouté au dossier de l'application :

```sh
sudo pacman -U ./alexandrie-*.pkg.tar.*
```

Vérifier qu'un seul paquet correspond au motif avant l'installation. Pour essayer l'application sans l'installer, depuis les sources :

```sh
./run.sh
```

Le guide complet `docs/GUIDE.md` est fourni avec les sources et couvre les fonctionnalités, raccourcis, préférences et données utilisateur. Les sources et le guide détaillé ne sont pas encore copiés dans ce dépôt ; le paquet compilé sera ajouté manuellement dans `Ressources/Applis vibe codées en Libadwaita/02-Bureautique-et-redaction/Alexandrie/`.

---

## 03 — Fichiers et téléchargements

### 11.4 — Fret

Gestionnaire de fichiers GTK4/libadwaita à deux panneaux, inspiré de Nautilus. Chaque panneau peut afficher un emplacement local ou une URI GVfs telle que FTP, SFTP ou SMB. Les transferts sont effectués directement entre les deux panneaux.

**Paquet fourni : `fret-0.2.0-47-any.pkg.tar.zst`** (sources : `fret-0.2.0-47-sources.zip`). La version 0.2.0-47 regroupe le bouton « Choisir un dossier » avec l’arborescence dans la barre de chemin et refond le panneau de transfert (badge d’état, statistiques, fichier en cours avec progression).

![Interface de Fret](../Ressources/screenshots/vibe-coded/fret.png)

### Installation

```fish
sudo pacman -U ./fret-0.2.0-47-any.pkg.tar.zst
```


Pour SMB, installer au besoin :

```fish
sudo pacman -S --needed gvfs-smb
```

### Désinstallation

```fish
sudo pacman -Rns fret
```
 

### 11.37 — Quai — serveur FTP compagnon pour Fret

**Quai** est une application compagnon pour Android TV : elle démarre en un clic un serveur FTP sur le téléviseur afin de transférer des fichiers entre la TV et l’ordinateur depuis les deux panneaux de **Fret**.

Le serveur utilise le port **2121** par défaut et un mot de passe aléatoire généré au premier lancement. Le nom d’utilisateur est libre ; seul le mot de passe est vérifié. Quai prend en charge la lecture et l’écriture, l’envoi, le téléchargement, la reprise, la création, le renommage et la suppression. Le stockage peut être interne ou correspondre à un disque externe branché à la TV.

Deux tuiles sont installées :

- **Quai** : réglages du serveur, adresse, mot de passe, port, choix du disque et démarrage automatique ;
- **Quai ON/OFF** : interrupteur direct, sans écran de réglages.

Le serveur fonctionne en service de premier plan et affiche son adresse dans une notification. Le démarrage automatique surveille notamment le branchement tardif des disques ; les téléviseurs TCL peuvent toutefois bloquer le lancement automatique des applications installées manuellement. Un arrêt volontaire reste respecté jusqu'au prochain démarrage manuel.

#### Utilisation avec Fret

1. Démarrer le serveur sur la TV avec **Quai ON/OFF** ou depuis **Quai**.
2. Dans l'un des panneaux de Fret, ouvrir la saisie d'emplacement avec `Ctrl+L` et entrer l'adresse affichée, sous la forme `ftp://192.168.1.x:2121`.
3. Saisir un nom d'utilisateur quelconque et le mot de passe affiché dans Quai.

Une réservation d'adresse IP dans la box facilite les connexions répétées. Le dossier [Quai](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/03-Fichiers-et-telechargements/Quai/) est créé pour accueillir l'APK et sa documentation.

**Sécurité :** FTP transmet le mot de passe et les fichiers en clair. Utiliser Quai uniquement sur le réseau local, ne jamais rediriger son port depuis Internet et arrêter le serveur lorsqu'il n'est pas utilisé. Android TV 6 (API 23) ou supérieur.

---

### 11.2 — Grabber

Frontend GTK4/libadwaita minimaliste pour JDownloader 2. Il permet de récupérer des liens, sélectionner les fichiers utiles, les ajouter à la file de téléchargement et suivre les téléchargements. L'AppImage embarque son propre Java et JDownloader. Une extension complémentaire pour Vivaldi envoie les URL au logiciel via le protocole `grabber://`.

**AppImage fournie : `Grabber.AppImage`** (version **0.21.0**). Le runtime est **uruntime** (VHSgunzo) — qui appelle `fusermount3` et fait donc tourner l'image sur un système fuse3 seul, contrairement au runtime officiel qui appelle `fusermount` (fuse2) en dur. Les sources Python (package `jd_adwaita/` seul) sont dans `grabber-0.21.0-sources.zip`.

Grabber télécharge ses vidéos dans `~/.grabber_downloads`, son propre dossier caché dans le dossier personnel (hors de `~/Téléchargements`, qu'il ne balaye donc pas) ; la musique va dans `~/Téléchargements/Audio`. À la fin de chaque téléchargement (JDownloader **et** yt-dlp), Grabber lance le trieur de Téléchargements (unité user `Trieur.service`, module `jd_adwaita/sorter.py`). Demande sans effet ni erreur si le trieur n'est pas installé (voir [9.5 — Trieur](09-nautilus-workflow.md#95--trieur-automatique-de-téléchargements)).

La **0.17.1** ajoute l'import de listes de liens `.txt` (fichier ou dossier surveillé, avec scan des `.txt` déjà présents au démarrage). La **0.18.0** repère et regroupe les liens aux noms proches (badge « rang / total »), réorganise le pied des téléchargements (en cours/en attente, vitesse, temps restant), ajoute `Ctrl+V` au niveau fenêtre pour coller des liens et adapte l'icône d'ouverture au type de fichier. La **0.19.x** déplace la gestion du rangement vidéo dans Grabber même (module `jd_adwaita/library.py`). La **0.20.x/0.21.0** sort ce dossier de `Téléchargements` : il devient `~/.grabber_downloads` (dans le dossier personnel, hors des outils qui balaient `Téléchargements`) et n'est donc plus vu par le trieur ; celui-ci garde néanmoins l'exclusion de l'ancien chemin `~/Téléchargements/.grabber_downloads` comme garde-fou pendant la bascule (voir [9.5 — Trieur](09-nautilus-workflow.md#95--trieur-automatique-de-téléchargements)).

![Interface de Grabber](../Ressources/screenshots/vibe-coded/grabber.png)

### Installation

Rendre l'AppImage exécutable, puis installer le lanceur GNOME et l'association de protocole :

```fish
chmod +x ./Grabber.AppImage
./Grabber.AppImage --install-desktop
```

L'option `--install-desktop` doit être exécutée une fois depuis l'emplacement définitif de l'AppImage, et de nouveau si celle-ci est déplacée. Elle installe le lanceur utilisateur et permet notamment à l'extension Vivaldi de transmettre les URL à Grabber via `grabber://`. Pour un lancement manuel normal, utiliser ensuite `./Grabber.AppImage`.

Les données persistantes de JDownloader sont conservées dans `~/.local/share/jd-adwaita/jdownloader`.

### Désinstallation

Supprimer l'AppImage. Pour supprimer également les données persistantes de JDownloader :

```fish
rm -rf "$HOME/.local/share/jd-adwaita/jdownloader"
```


Penser à régler son icone avec Menu!

---

## 04 — Bureau et personnalisation

### 11.21 — Extension Manager

Fork de l’application **Extension Manager** de Matt Jakeman, enrichi avec l’aide du Vibe Coding. Interface native **GTK4/libadwaita**, paquet Arch **x86_64** `extension-manager-ogu`, version **0.7.0.ogu2-1**.

### Fonctions

- classement automatique des extensions installées dans sept catégories ;
- changement de catégorie par le menu de chaque extension, avec mémorisation et retour au classement automatique ;
- extensions système conservées dans un groupe séparé ;
- icône personnalisée Ogu ;
- panneau **Parcourir** et recherche repris de l’application originelle, sans filtre supplémentaire GNOME N+1/N−1 ;
- interrupteur **Vérifier la compatibilité avec GNOME**, badge **Non déclarée pour GNOME 51**, bannière de réactivation après un plantage du Shell ;
- **Installer depuis un fichier…** (ZIP) et catégories repliables.

### Installation

Depuis la racine du dépôt :

```fish
sudo pacman -U "Ressources/Applis vibe codées en Libadwaita/04-Bureau-et-personnalisation/Extension Manager/extension-manager-ogu-0.7.0.ogu2-1-x86_64.pkg.tar.zst"
```

Si la version des dépôts `extension-manager` est installée, accepter son remplacement proposé par pacman. Le paquet local s’appelle `extension-manager-ogu`, fournit `extension-manager` et entre en conflit avec la version des dépôts.

Fermer complètement l’ancienne instance, puis lancer l’application :

```fish
extension-manager
```

### Désinstallation

```fish
sudo pacman -R extension-manager-ogu
```

Voir aussi [le classement dans le chapitre Extensions GNOME](08-gnome-extensions.md#86--classer-les-extensions-avec-extension-manager).

Archive, métadonnées, exécutable, lanceur et icônes contrôlés. **Lancement et recherche en session GNOME réelle non testés lors de cette intégration.** Le paquet joint est conservé à l’identique ; les sources complètes sont dans `Extension Manager.zip`.

---

### Captures d'écran restantes

Les captures fournies avec cette mise à jour couvrent **Grabber, Grimoire, Fret, systemd, Pacto, Radar et Silo**. Les trois applications suivantes restent volontairement sans capture afin de ne pas fabriquer une représentation de leur interface : **Decibel et Fisherman**.

### 11.25 — Bureau

**Bureau** (paquet `editeur-bureau`, version **0.4.2**, ex-**Iconostase** puis ex-**Éditeur Bureau**) est l’application GNOME du setup dédiée aux icônes des applications installées, à la personnalisation des dossiers, à l’édition des lanceurs `.desktop`, et aux réglages d’**apparence** (polices, curseur, icônes, thème GTK3, fond d’écran, barre de titre) et au **démarrage** (entrées `~/.config/autostart` et services `/etc/xdg/autostart`). Elle réunit ces fonctions dans une interface GTK4/libadwaita. Elle reprend les clés de **GNOME Tweaks**, qui peut donc être **désinstallé**. Dans le menu du bouton scindé **Réglages** de **Quick Settings v66**, Bureau est proposé à côté d'Extensions et de Registre (l'éditeur dconf).

Le dossier [Bureau](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/04-Bureau-et-personnalisation/Bureau/) contient le paquet, les sources et la documentation ; le sous-dossier `Backup icones` rassemble les deux sauvegardes (`BACKUP-Bureau-icones-2027-01-01.tar.gz` et `BACKUP-Bureau-Réglages-2027-01-01.tar.gz`) et le kit d'icônes des dossiers.

Le sous-dossier `Backup icones` contient également le kit `icones-dossiers-kit_dropbox.zip` (icônes + `poser-icones.sh`) et le script seul `icones-dossiers-kit_dropbox.sh`. Il complète Bureau pour les dossiers profonds : voir la [procédure de restauration](07-gnome-ui.md#restaurer-les-icônes-lapparence-et-les-dossiers) et le [mode d’emploi détaillé](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/04-Bureau-et-personnalisation/Bureau/README.md#kit-dicones-des-dossiers-dropbox).

---

## 05 — Système et utilitaires

### 11.33 — Perceptron — interface GNOME pour OpenCode

> **Status : dépréciée.** Perceptron est **remplacée par [OpenCode Desktop](https://opencode.ai)** (paquet officiel `opencode-desktop`). Cette section est conservée à titre d’historique ; voir [10.8 — OpenCode](#108--opencode) pour la version actuelle.

**Perceptron** était une interface GTK4/libadwaita pour [OpenCode](https://opencode.ai). Elle démarrait `opencode serve`, effectuait l’appairage avec `opencode pair`, puis affichait l’interface web d’OpenCode dans une vue **WebKitGTK 6.0**. OpenCode doit être installé séparément et accessible dans le `PATH`.

**Dépendances système :** `python`, `python-gobject`, `gtk4`, `libadwaita` et `webkitgtk-6.0`. Le binaire `opencode` est indispensable, mais doit être installé séparément.

**Nouveautés 1.9.7** — Navigation interne dans l’interface web d’OpenCode (routeur Solid) sans recharger toute la « fenêtre WebKit » : quand OpenCode est déjà chargé, la nouvelle page est poussée dans l’historique (`history.pushState`) puis déclenchée par un évènement `popstate`, au lieu d’un rechargement complet de l’interface.

**Nouveautés 1.9.4-2** — Les animations de la page (spinner « occupé », transitions) sont figées quand la fenêtre est cachée (réduite, autre espace de travail, entièrement recouverte) et reprennent au retour : WebKit et GNOME Shell ne redessinent plus d'images invisibles. Le PKGBUILD compile les `.pyc` (`python -m compileall`).

Le dossier [Perceptron](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/05-Systeme-et-utilitaires/Perceptron/) conserve l’archive de la variante WebKit. Le paquet Arch compilé est ajouté séparément ; lorsqu’il est présent dans le dossier, installer l’unique paquet correspondant :

```fish
set paquets_perceptron (find "Ressources/Applis vibe codées en Libadwaita/05-Systeme-et-utilitaires/Perceptron" -maxdepth 1 -type f -name 'perceptron*.pkg.tar.zst')
if test (count $paquets_perceptron) -eq 1
    sudo pacman -U "$paquets_perceptron[1]"
else
    echo 'Vérifier que le dossier Perceptron contient exactement un paquet perceptron*.pkg.tar.zst.'
end
```

Vérifier qu’OpenCode est installé, puis lancer Perceptron depuis la grille d’applications GNOME :

```fish
opencode --version
```

### Extension compagnon pour Vivaldi

Une extension compagnon Vivaldi, **Envoyer vers OpenCode**, permet d’envoyer l’URL de l’onglet courant ou une sélection de texte vers **une nouvelle session dédiée dans OpenCode Desktop** et remplace l’ancienne extension Perceptron. Le host (paquet Arch `opencode-vivaldi`) et l’archive `vivaldi-opencode-*.zip` sont regroupés dans [Ressources/Logiciels/Vivaldi/Extensions Vivaldi vibe-coded/Opencode](../Ressources/Logiciels/Vivaldi/Extensions%20Vivaldi%20vibe-coded/Opencode/README.md) ([13.7 — Envoyer vers OpenCode](13-vivaldi.md#137--envoyer-vers-opencode--extension-compagnon-pour-opencode-desktop)).

### Dépannage : génération automatique du titre des sessions

Si OpenCode ne génère plus automatiquement de titre pour les nouvelles sessions, vérifier `~/.config/opencode/opencode.jsonc`. Une ancienne configuration peut employer le bloc singulier `agent` ou le champ historique `prompt`, alors que la configuration actuelle attend `agents.title`. La correction doit être appliquée à la structure de configuration en vigueur ; conserver une sauvegarde du fichier avant toute modification.

Cette correction ne renomme pas rétroactivement les sessions existantes. Elles peuvent être renommées manuellement avec `Ctrl+R`. Le modèle de génération peut être épinglé dans la configuration ; la variable `OPENCODE_TITLE_MODEL` avait notamment été utilisée avec `albert/gpt-oss-120b`.

Pour le dépannage de la génération automatique des titres de sessions et l’historique des nouveautés, voir le [README de Perceptron](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/05-Systeme-et-utilitaires/Perceptron/README.md) (déprécié).

**Désinstallation (si encore présente) :**

```fish
sudo pacman -Rns perceptron
```

### 11.41 — Synapse — interface GNOME pour claude.ai

**Synapse-ogu 1.2.9-5** est une interface GTK4/libadwaita pour [claude.ai](https://claude.ai), appli sœur de **Perceptron**. Elle ouvre claude.ai dans une vue **WebKitGTK 6.0**, au sein d’une fenêtre GNOME native. Comme Perceptron, l’appli se connecte au service Web officiel ; les modèles, les conversations et les sessions restent gérés par le site. Le paquet Arch porte le nom **`synapse-ogu`** pour éviter toute confusion avec le lanceur sémantique `synapse` présent dans les dépôts Arch.

**Dépendances système :** `python`, `python-gobject`, `gtk4`, `libadwaita` et `webkitgtk-6.0`, ainsi que `libsoup3`.

Le dossier [Synapse](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/05-Systeme-et-utilitaires/Synapse/) conserve l’archive de cette variante WebKit. Le paquet Arch compilé est ajouté séparément ; lorsqu’il est présent dans le dossier, installer l’unique paquet correspondant :

```fish
set paquets_synapse (find "Ressources/Applis vibe codées en Libadwaita/05-Systeme-et-utilitaires/Synapse" -maxdepth 1 -type f -name 'synapse*.pkg.tar.zst')
if test (count $paquets_synapse) -eq 1
    sudo pacman -U "$paquets_synapse[1]"
else
    echo 'Vérifier que le dossier Synapse contient exactement un paquet synapse*.pkg.tar.zst.'
end
```

Lancer ensuite Synapse depuis la grille d’applications GNOME. Pour les dépendances et l’installation, voir le [README de Synapse](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/05-Systeme-et-utilitaires/Synapse/README.md).

**Désinstallation :**

```fish
sudo pacman -Rns synapse-ogu
```

### 11.28 — Vidange

**Vidange 1.5.1-1** est une application GTK4/libadwaita en Python pour nettoyer CachyOS sous GNOME 51. La page **« Bilan après une mise à jour »** est accessible dans l'application ou avec `vidange --bilan` ; un hook pacman l'affiche après une mise à jour des paquets. Les textes de cette page sont affichés en texte brut, sans interprétation de balisage. Elle centralise les tâches d'entretien dans une fenêtre, estime l'espace récupérable avant le nettoyage et affiche un récapitulatif final. Dans le groupe **Entretien**, une ligne « Vérifier l'intégrité du disque » lance un `btrfs scrub` de la racine (visible seulement si `/` est en btrfs) et signale les erreurs enregistrées via `btrfs device stats`.

- **Paquets orphelins** : trois niveaux, des orphelins classiques (`pacman -Qtdq`) aux dépendances utilisées uniquement entre elles et aux paquets explicitement installés qui ne sont utilisés par aucun autre paquet.
- **Cache pacman** : garder deux versions, retirer les versions désinstallées ou vider entièrement le cache.
- **Cache AUR** : Pamac (répertoires de construction du BuildDirectory, par défaut `/var/tmp`) ; journaux systemd avec taille réglable ; miniatures et corbeille ; caches pip, npm, yarn et Go ; profils navigateurs via `profile-cleaner`.
- Chaque catégorie présente une estimation avant action. « Tout nettoyer » enchaîne les catégories de nettoyage et récapitule les résultats.
- Les vues des dépendances entre orphelins et des paquets explicitement installés sont des **vues de vérification** : rien n'est coché par défaut et elles ne sont pas incluses dans « Tout nettoyer ».

Vidange remplace la fonction Fish `clean` et le paquet AUR `archclean`. Elle ne cherche volontairement pas les gros fichiers.

**Sécurité :** l'application ne tourne jamais en root. Les opérations système passent par `/usr/lib/vidange/vidange-helper`, lancé via `pkexec` et Polkit. Le helper n'accepte qu'une liste fermée d'actions, valide les paramètres et exécute les commandes sans shell. Les tâches bloquantes sont exécutées en arrière-plan pour préserver la réactivité de l'interface.

**Installation :** depuis la racine du dépôt, après avoir ajouté le paquet compilé au dossier Vidange, installer le paquet unique présent dans ce dossier :

```fish
set paquets_vidange (find "Ressources/Applis vibe codées en Libadwaita/05-Systeme-et-utilitaires/Vidange" -maxdepth 1 -type f -name 'vidange*.pkg.tar.zst')
if test (count $paquets_vidange) -eq 1
    sudo pacman -U "$paquets_vidange[1]"
else
    echo 'Vérifier que le dossier Vidange contient exactement un paquet vidange*.pkg.tar.zst.'
end
```

Paquet de référence : `vidange-1.5.1-1-any.pkg.tar.zst`. Les détails internes du helper ne sont pas nécessaires pour l’installation.

---

### 11.15 — dconf-editor GTK4

Le **dconf-editor GTK4** utilisé dans ce setup est une exception dans ce chapitre : il ne s’agit **pas d’une application vibe codée**, mais d’un build compilé depuis les **sources officielles du portage GTK4 en cours**.

Il remplace la version GTK3 fournie par les dépôts. Avant l’installation du build GTK4, supprimer donc le paquet GTK3 :

```fish
sudo pacman -Rns dconf-editor
```

Le build GTK4 est ensuite compilé et installé depuis les sources upstream officielles utilisées par le setup. Cette séparation évite de documenter le portage officiel comme un fork maison et empêche la commande générale d’installation des logiciels de réinstaller accidentellement le paquet GTK3.


---

### 11.8 — Fisherman

![Interface de Fisherman](../Ressources/screenshots/vibe-coded/fisherman.png)

Gestionnaire graphique minimaliste des fichiers de configuration de Fish, notamment `config.fish` et les fonctions Fish.

**Paquet fourni : `fisherman-0.3.1-6-any.pkg.tar.zst`** (sources correspondantes : `fisherman-0.3.1-8-sources.tar.gz`).

En **0.3.1-8**, Fisherman ajoute l’**import automatique des fonctions** : quand un fichier à l’extension `*.fish` est importé, la fonction correspondante est installée automatiquement dans le répertoire des fonctions Fish et devient immédiatement disponible.

### Installation

```fish
sudo pacman -U ./fisherman-0.3.1-6-any.pkg.tar.zst
```

### Désinstallation

```fish
sudo pacman -Rns fisherman
```

### Capture

Une capture de l'interface de Fisherman n'a pas été fournie dans cet envoi. Elle pourra être ajoutée sous `../Ressources/screenshots/vibe-coded/fisherman.png`.

---

### 11.9 — Pacto

Application GTK4/libadwaita destinée à la gestion des fichiers `.pacnew` et `.pacsave` : collecte, tri, comparaison, édition, remplacement et suppression.

**Paquet fourni : `pacto-1.0.0-8-any.pkg.tar.zst`.**

![Interface de Pacto](../Ressources/screenshots/vibe-coded/pacto.png)

### Installation

```fish
sudo pacman -U ./pacto-1.0.0-8-any.pkg.tar.zst
```

### Désinstallation

```fish
sudo pacman -Rns pacto
```

---

### 11.11 — Silo

Application GTK4/libadwaita de gestion du dépôt GitLab personnel **CACHYOS-Setup**, offrant une interface pour cloner le dépôt, suivre son état local et distant, et lancer pull et push.

**Paquet fourni : `silo-ogu-2.0.0-4-any.pkg.tar.zst`** (paquet `silo-ogu`, commande `silo`). Cette version détecte les entrées non fusionnées de l’index avec `git ls-files -u` et bloque les opérations tant que le conflit n’est pas résolu. Voir le [README de Silo](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/05-Systeme-et-utilitaires/Silo/README.md).

![Interface de Silo](../Ressources/screenshots/vibe-coded/silo.png)

### Installation

```fish
sudo pacman -U "Ressources/Applis vibe codées en Libadwaita/05-Systeme-et-utilitaires/Silo/silo-ogu-2.0.0-4-any.pkg.tar.zst"
```

### Désinstallation

```fish
sudo pacman -Rns silo-ogu
```

---

### 11.10 — Radar

Application GTK4/libadwaita de recherche et de visualisation de fichiers, avec moteur de recherche floue maison, filtres et aperçu de nombreux formats. La version 1.6.0 ajoute notamment l'aperçu des tableaux ODS/XLSX, le contenu des archives sans extraction et l'ouverture via l'application par défaut.

Le paquet radar-1.6.0-1-any.pkg.tar.zst est à ajouter manuellement au dossier Radar.

![Interface de Radar](../Ressources/screenshots/vibe-coded/radar.png)

### Installation

```fish
sudo pacman -U ./radar-1.6.0-1-any.pkg.tar.zst
```

### Désinstallation

```fish
sudo pacman -Rns radar
```

---

---

### 11.6 — systemd

![Interface de systemd-gui](../Ressources/screenshots/vibe-coded/systemd.png)

Frontend GTK4/libadwaita pour l'administration graphique des services systemd. L'application utilise `systemctl` et `journalctl` comme sources de vérité et permet notamment de rechercher les services, consulter leur état, leur unité et leur journal, et effectuer les actions courantes.

**Paquet fourni : `systemd-gui-0.4.0-12-any.pkg.tar.zst`.**

![Interface de systemd](../Ressources/screenshots/vibe-coded/systemd.png)

### Installation

```fish
sudo pacman -U ./systemd-gui-0.4.0-12-any.pkg.tar.zst
```

L'application ne doit pas être lancée avec `sudo`.

### Désinstallation

```fish
sudo pacman -Rns systemd-gui
```

---

### 11.13 — Sismographe

Application GTK4/libadwaita de diagnostic du système GNOME. Elle regroupe les vues Santé, Journaux, Démarrage et Stockage : erreurs par service, plantages, analyse du boot, état SMART, compteurs d’erreurs btrfs et contrôle FAT. Elle permet d’exporter un rapport texte. Les opérations privilégiées passent par polkit ; les outils de stockage sont optionnels.

Depuis la racine du dépôt, installer le paquet fourni :

```fish
sudo pacman -U "Ressources/Applis vibe codées en Libadwaita/05-Systeme-et-utilitaires/Sismographe/sismographe-1.0.0-6-any.pkg.tar.zst"
sismographe
```

Pour les diagnostics de stockage optionnels :

```fish
sudo pacman -Syu --needed smartmontools btrfs-progs dosfstools
```

Désinstallation :

```fish
sudo pacman -Rns sismographe
```

Le paquet fourni et son contenu ont été inspectés ; les diagnostics restent à tester sur la machine cible.

---

### 11.14 — Snapper GTK4

Frontend GTK4/libadwaita pour **Snapper** et l’intégration **Limine**. L’application reprend les opérations du workflow Snapper/Limine dans une interface GNOME native : affichage des snapshots, informations Avant/Après, création, suppression, restauration et réglages de nettoyage automatique.

Le cœur de la restauration n’est pas réimplémenté dans l’interface : Snapper GTK4 s’appuie sur les outils système Snapper/Limine et utilise un helper privilégié via Polkit pour les opérations qui nécessitent les droits administrateur.

**Version : 1.4.0-7.** Le code de l'application est désormais installé sous `/usr/lib/snapper-gtk4/` ; le fichier `.pyc` parasite présent dans une version précédente a été retiré. Le paquet Arch de référence est `snapper-gtk4-1.4.0-7-any.pkg.tar.zst`.

### Fonctions principales

- affichage et filtrage des snapshots, notamment **Tous / Avant / Après** ;
- création et suppression de snapshots ;
- restauration à partir d’un snapshot via le workflow Limine/Snapper ;
- réglage des nettoyages `number`, `timeline` et des paires Avant/Après vides ;
- activation ou désactivation des minuteurs systemd Snapper correspondants ;
- lancement manuel du nettoyage selon les limites enregistrées.

### Installation

```fish
sudo pacman -U ./snapper-gtk4-1.4.0-7-any.pkg.tar.zst
```

L’application se lance ensuite sans `sudo` :

```fish
snapper-gtk4
```

### Désinstallation

```fish
sudo pacman -Rns snapper-gtk4
```

---

## Extensions GNOME Shell


### 11.45 — Energie

Extension GNOME Shell maison **50 et 51** pour l'énergie : réglages automatiques sur secteur et sur batterie, et **Caféine**, qui empêche la mise en veille. UUID : `energie@ogu`. Anciennement Power Total (`power-total@ogu`).

**Version : 1.4.** Archive : `energie-1.4.zip`, sources dans `energie-sources-1.4.tar.gz` ([dossier Energie](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Energie/)).

#### Caféine

| Déclencheur | Mise en veille | Écran |
|---|---|---|
| Une appli de la liste est ouverte | Bloquée | Peut s'éteindre (réglable) |
| Une fenêtre est en plein écran | Bloquée | Reste allumé |
| Tuile activée à la main | Bloquée | Reste allumé |

- **Clic sur la tuile** : active sans limite, ou coupe. Couper marche aussi quand une appli de la liste est ouverte ; une autre appli de la liste ouverte ensuite relance Caféine.
- **Flèche** : « Sans limite, écran actif » (la tuile affiche « Écran actif »), « Sans limite, l'écran peut s'éteindre » (« Écran auto »), 30 min, 1 h, 2 h (écran actif). Le temps restant s'affiche dans la tuile et dans la barre du haut.
- **Applis** : Préférences > Caféine, bouton +. La liste de départ (Fragments, JDownloader, HandBrake, Grabber, Fret, Nicotine+) est un simple réglage par défaut, modifiable.
- L'activation à la main survit au verrouillage et à la reconnexion.
- Non repris de l'ancienne extension : détection des lecteurs multimédias, pause de l'éclairage nocturne, molette sur l'icône, raccourci clavier, durées personnalisées.

#### Secteur et batterie

Chaque réglage a son interrupteur, une valeur sur secteur et une sur batterie :

- mode d'énergie ;
- luminosité de l'écran ;
- thème clair ou sombre ;
- rétroéclairage du clavier.

Options : respecter l'économie à batterie faible, couper les animations en mode Économie. (La protection contre un chargeur insuffisant et la mémorisation du mode choisi à la main sont retirées depuis la 1.1.)

#### Installation

```fish
gnome-extensions install --force energie-1.4.zip
```

Se déconnecter puis se reconnecter, activer :

```fish
gnome-extensions enable energie@ogu
gnome-extensions prefs energie@ogu
```

#### Désinstallation

```fish
gnome-extensions uninstall energie@ogu
```

Voir aussi [coordination des profils avec TuneD/SCX](05-performance-tuning.md#51--coordonner-tuned-les-profils-énergétiques-et-scx).

**Origine du code** : Auto Power Profile, Power Switching Manager et Caffeine (GPL), réunis ; l'ensemble est distribué sous GPL-3.0.

---

### 11.46 — Topbar

Extension GNOME Shell maison **50 et 51** pour la barre du haut et le menu de l'horloge. UUID : `topbar@ogu`. Anciennement Widget Topbar (`widget-topbar@ogu`).

**Version : 1.5.** Archive : `topbar-1.5.zip`, sources dans `topbar-sources-1.5.tar.gz` ([dossier Topbar](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Topbar/)). La **1.5** harmonise le menu avec Quick Settings : gris exact des tuiles (`#47474c`), cartes au rayon des menus des tuiles (24 px), rangées Notes et Notifications en pilule et en blanc, panneau au rayon des réglages rapides (36 px), jours hors du mois plus pâles, horaires des rendez-vous en texte normal. La **1.4** fait prendre à l'icône animée du lecteur la taille des icônes voisines, même quand le texte est agrandi. La **1.3** utilise les noms GNOME 51 pour `GioUnix` et les boutons de souris : plus d'avertissement dans le journal. La **1.2** retire la carte autour du calendrier et « Temps restant » sur les rendez-vous (« dans 25 min », « encore 6 jours ») — seule la mention « en cours » reste.

#### Barre du haut

Page « Barre » des préférences, un interrupteur par fonction. Tout est activé par défaut.

| Fonction | Clé |
|---|---|
| Coins arrondis noirs de 12 px, sous la barre et aux angles des écrans | `rounded-corners` |
| Bouton Activités masqué | `hide-activities-button` |
| Disposition du clavier masquée | `hide-keyboard-layout` |
| Menu Accessibilité masqué | `hide-accessibility-menu` |
| Météo masquée dans le menu de l'horloge | `hide-weather` |
| Horloges mondiales masquées dans le menu de l'horloge | `hide-world-clocks` |

#### Menu de l'horloge

- **Lecteur** : pochette, progression, titre défilant, menu du morceau, titre suivant.
- **Notes** : dossiers épinglés dans Grimoire, nouvelle note avec Super+Alt+N.
- **Notifications** : repliées sous les notes, avec le bouton Ne pas déranger.
- **Calendrier** : rendez-vous distincts par agenda, bouton + pour en créer un.
- **Fermeture automatique** quand le pointeur sort du menu.

#### Installation

```fish
gnome-extensions install --force topbar-1.5.zip
```

Se déconnecter puis se reconnecter, activer :

```fish
gnome-extensions enable topbar@ogu
gnome-extensions prefs topbar@ogu
```

#### Désinstallation

```fish
gnome-extensions uninstall topbar@ogu
```

**Origine du code** : Panel corners et Just Perfection (GPL), réunis ; l'ensemble est distribué sous GPL-3.0.

---

### 11.47 — Quick Settings

Extension GNOME Shell maison **50 et 51** pour la zone des Quick Settings : tuiles, menu et icônes à droite de la barre du haut. UUID : `quick-settings@ogu`, inchangé. Les réglages sont conservés.

**Version : v66.** Archive : `quick-settings-66.zip`, sources dans `quick-settings-sources-66.tar.gz` ([dossier Quick Settings](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Quick%20Settings/)).

La **v66** met dans le menu du bouton scindé **Réglages** les entrées **Bureau**, **Extensions** et **Registre** (nom donné à l'éditeur dconf). La **v65** fait ouvrir **Éditeur Bureau** (renommé d'Iconostase) par le menu du bouton scindé **Réglages**, à la place d'Ajustements/GNOME Tweaks. La **v64** fait ouvrir **Iconostase** — en lien avec l’intégration de GNOME Tweaks dans Iconostase 0.3.2. La **v63** met le menu Alimentation dans l’ordre Redémarrer, Reconnexion, Suspendre, Verrouiller. La **v62** refait le menu Ressources : une grille de quatre jauges (processeur, graphique, mémoire, disque), orange à 80 %, rouge à 90 % — la température et la batterie passent en texte, le réseau est retiré. La **v61** trie la tuile Dropbox par date d'arrivée (`time::changed`, le ctime) et non par date de modification : elle liste les derniers fichiers arrivés, même anciens, et un fichier renommé ou déplacé remonte aussi. La **v60** retire la bulle « Énergie · Économie » qui apparaissait quand la batterie devenait faible : GNOME affiche déjà sa notification. La **v59** ajoute le réglage `transfer-percent` pour masquer le pourcentage à côté de l'anneau. La **v58** place le pourcentage à gauche de l'anneau, qui reste ainsi immobile à côté des autres icônes. La **v57** fait prendre à l'anneau des transferts la taille des icônes voisines, même quand le texte est agrandi. La **v56** utilise les noms GNOME 51 pour `GioUnix` : plus d'avertissement dans le journal. La **v55** retire la tuile Minuteur. La **v54** ajoute « Prévenir avant d'éteindre » (`shutdown-guard`) : la fenêtre de confirmation de GNOME (Éteindre, Redémarrer, Reconnexion) signale une mise à jour ou un transfert en cours — « Annuler » est alors présélectionné, le compte à rebours de 60 secondes est coupé et le bouton devient « Éteindre quand même ». Sont détectés : la mise à jour du système (script de la tuile en marche, ou Pacman au travail, `/var/lib/pacman/db.lck` de moins de deux heures — Pamac et terminal compris) et les transferts de Fret et Grabber (pas Dropbox, qui reprend tout seul). `poweroff` et `reboot` lancés dans un terminal n'affichent pas cette fenêtre : aucun avertissement. Le détail de Ressources affiche aussi l'ordonnanceur du processeur : « lavd », « cosmos », « BORE » ou « EEVDF ». La **v53** ajoutait un seul réglage, `hide-screenshot`, qui masque « Capture d'écran » dans les Quick Settings et dans le menu des fenêtres ; « Limiter la charge » et la bulle « Charge arrêtée » ont été retirés, la batterie ne gère pas de limite. La **v52** a retiré la tuile Projecteur et la liste des applis à garder — « Tout fermer » ferme toutes les fenêtres. La **v51** attend que GNOME ait créé ses tuiles au démarrage : activée trop tôt, la v50 perdait jusqu'à huit fonctions (textes de la batterie, boutons scindés, « Énergie », Clavier, Éclairage nocturne…). Depuis la v47, l'anneau des transferts est dans la zone des Quick Settings et les tuiles Ne pas déranger et Mode avion sont masquées par défaut (reprises d'UI Management).

#### Anneau des transferts

| Geste | Effet |
|---|---|
| Clic | Affiche le détail ; un clic sur une ligne ouvre l'appli |
| Clic droit, un seul transfert | Ouvre l'appli : Fret, Grabber, ou le dossier Dropbox |
| Clic droit, plusieurs transferts ou mise à jour du système | Affiche le détail |

#### Installation

```fish
gnome-extensions install --force quick-settings-66.zip
```

Se déconnecter puis se reconnecter, activer :

```fish
gnome-extensions enable quick-settings@ogu
gnome-extensions prefs quick-settings@ogu
```

#### Désinstallation

```fish
gnome-extensions uninstall quick-settings@ogu
```

---

### 11.48 — Fenêtres

Extension GNOME Shell maison **50 et 51** qui réunit tout ce qui touche aux fenêtres et à la vue d'ensemble. UUID : `fenetres@ogu`. Tout est activé par défaut, avec les réglages utilisés en décembre 2026 : rien à régler après une réinstallation.

**Version : 1.5.** Archive : `fenetres-1.5.zip`, sources dans `fenetres-sources-1.5.tar.gz` ([dossier Fenêtres](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Fenêtres/)). La **1.5** corrige l'erreur dans le journal à la déconnexion (`_searchController is undefined` lors de l'ouverture automatique de la vue d'ensemble en fin de session).

#### Remplace

| Ancienne extension | Repris sous le nom |
|---|---|
| `drag-n-tile-split@localhost` (et DragnTile) | Tiling |
| `always-on-top-always-on-top@localhost` | Toujours au premier plan |
| `overview-window-big-icon@localhost` | Grosse icône |
| `session-keeper@altlinux.org` | Session |
| `ui-management@ogu`, fonctions de fenêtres et de vue d'ensemble | Les autres fonctions |

À la première connexion, rien n'est restauré : Session part d'un enregistrement neuf. Elle fonctionne dès la connexion suivante.

#### Fonctions

Chacune a son interrupteur. Si l'une échoue au démarrage, les autres fonctionnent quand même.

| Fonction | Clé | Effet |
|---|---|---|
| **Tiling** | `tiling` | Dans la vue d'ensemble, glisser une fenêtre sur le bord d'une autre les met côte à côte |
| **Session** | `session` | Retrouve les applis et les fenêtres à la connexion |
| **Toujours au premier plan** | `always-on-top` | Icône dans la zone des Quick Settings, Super+T, applis épinglées dès l'ouverture |
| **Grosse icône** | `big-icon` | Icône de l'appli en grand sur chaque fenêtre de la vue d'ensemble |
| Ouverture automatique | `auto-activities` | Vue d'ensemble quand l'espace de travail est vide |
| Bord actif | `hot-edge` | Pousser le bas de l'écran ouvre ou ferme la vue d'ensemble |
| Fermeture rapide | `close-from-overview` | Clic du milieu ou Alt+F4 sur une miniature |
| Recherche masquée | `hide-search-entry` | Réapparaît dès qu'on tape |
| Grille des applis épurée | `hide-app-grid-workspaces` | Sans espaces de travail |
| Vignettes masquées | `hide-workspace-thumbnails` | Sans vignettes d'espaces de travail |
| Espaces voisins masqués | `hide-neighbour-workspaces` | Rien sur les côtés |
| Focus | `focus-demanding-windows` | Une fenêtre qui demande l'attention prend le focus |
| Ondulation masquée | `hide-ripples` | Coins actifs et localisation du pointeur |

#### Session

- **Enregistrement** : continu, une seconde après chaque changement, puis une dernière fois à la fermeture de la session ou à l'arrêt.
- **Restauration** : à la connexion. Applis, place, taille, espace de travail, fenêtre agrandie, réduite, plein écran ou au premier plan, et paire du Tiling. Le contenu des fenêtres dépend de chaque appli.
- **Tuile « Session »** dans les Quick Settings : c'est le même réglage que l'interrupteur des préférences. Coupée, rien n'est restauré à la prochaine connexion, mais l'enregistrement continue.
- **Fichier** : `~/.local/state/fenetres/session.json`.
- GNOME prépare sa propre restauration de session : elle est désactivée dans GNOME 51. Le jour où elle sera activée, couper l'une des deux.

#### Installation

```fish
gnome-extensions install --force fenetres-1.5.zip
```

Se déconnecter puis se reconnecter, activer :

```fish
gnome-extensions enable fenetres@ogu
gnome-extensions prefs fenetres@ogu
```

#### Désinstallation

```fish
gnome-extensions uninstall fenetres@ogu
```

**Origine du code** : DragnTile, WindowOverlay Icons, Just Perfection, Session Keeper, Auto Activities, Hot Edge et Quick Close in Overview, réunis ; l'ensemble est distribué sous GPL-3.0.

---

### 11.49 — Clipboard

Extension GNOME Shell maison **50 et 51** : historique du presse-papiers. UUID : `clipboard@ogu`. Anciennement Copyous (multiclipboard), `copyous-multiclipboard@shogu`.

**Version : 1.6.** Archive : `clipboard-1.6.zip`, sources dans `clipboard-sources-1.6.tar.gz` ([dossier Clipboard](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Clipboard/)). La **1.6** ajoute le **marqueur de titre** : quand le titre de la fenêtre active contient `U+2063` (posé par le mod Vivaldi [13.10 — Filtre d'historique des espaces de travail](13-vivaldi.md#1310--filtre-dhistorique-des-espaces-de-travail)), rien n'est enregistré et l'icône passe en Incognito, sans toucher à l'interrupteur. La **1.5** utilise les noms GNOME 51 pour les boutons de souris : plus d'avertissement dans le journal. La **1.4** allège encore le code (7 502 lignes contre 8 492) : seule libgda 6 est prise en charge (paquet `libgda6`), le code pour libgda 5 est retiré, format de l'historique inchangé. La **1.3** (7 697 lignes) faisait lire les couleurs par GNOME (Cogl et Pango) : `#rrggbb`, `rgb()`, `hsl()` et les 148 noms CSS, plus `hwb`, `lab`, `lch`, `oklab`, `oklch` ni `color()` ; feuilles de style réduites de 30 %, même affichage. La **1.2** allégeait encore le code (8 492 lignes contre 10 145) : 47 réglages devenus invisibles dans les préférences (position, marges, orientation, compteurs, aperçus…) sont fixés aux valeurs de décembre 2026 — le même affichage, comparé image par image avec la 1.1. La recherche est simplifiée, sans tenir compte des accents ni des majuscules. Corrigés : la flèche Bas depuis la recherche (elle revenait à la liste), et la miniature des PDF et vidéos copiés. La **1.1** avait allégé l'extension (16 005 → 10 145 lignes) et réduit les préférences à une page : retirés le son et les notifications à la copie, les thèmes Yaru, contraste élevé et couleurs personnalisées, les profils, l'historique au format JSON, la commande D-Bus, les mesures de diagnostic, les anciennes migrations, la modification d'un élément ou de son titre (les titres existants restent affichés) et les applis exclues ; l'historique et les réglages de la 1.0 étaient repris tels quels.

#### Utilisation

| Action | Effet |
|---|---|
| Super+Z, ou clic sur l'icône | Ouvre l'historique |
| Super+V | Collage multiple : choisir plusieurs éléments, les coller d'un coup |
| Clic droit sur l'icône | Mode Cumul, mode Incognito, Effacer, Préférences |
| Clic du milieu sur l'icône | Préférences |

- **Mode Cumul** : plusieurs copies, un seul collage.
- **Mode Incognito** : rien n'est enregistré.
- **Marqueur de titre** : quand le titre de la fenêtre active contient `U+2063` (posé par le mod Vivaldi [13.10 — Filtre d'historique](13-vivaldi.md#1310--filtre-dhistorique-des-espaces-de-travail)), rien n'est enregistré et l'icône passe en Incognito, sans toucher à l'interrupteur.

#### Dépendance et données

Dépendance : `libgda6`, pour garder l'historique. Sans elle, un message prévient et les copies ne durent que le temps de la session.

| Chemin | Contenu |
|---|---|
| `~/.local/share/clipboard@ogu/clipboard.db` | Historique |
| `~/.local/share/clipboard@ogu/images/` | Images copiées |
| `~/.local/share/clipboard@ogu/highlight.min.js` | Coloration du code, facultatif. Langages en plus : `languages/*.min.js`, lus à l'ouverture de session |

#### Installation

```fish
sudo pacman -S --needed libgda6
gnome-extensions install --force clipboard-1.6.zip
```

Se déconnecter puis se reconnecter, activer :

```fish
gnome-extensions enable clipboard@ogu
gnome-extensions prefs clipboard@ogu
```

#### Désinstallation

```fish
gnome-extensions uninstall clipboard@ogu
```

**Origine du code** : dérivé de Copyous, boerdereinar : https://github.com/boerdereinar/copyous

---

### 11.50 — Window Visibility

Extension GNOME Shell maison **50 et 51** : masque les fenêtres des applis choisies. UUID : `window-visibility@ogu`. Raccourci par défaut : **Super+Q**.

**Version : 1.4.** Archive : `window-visibility-1.4.zip`, sources dans `window-visibility-sources-1.4.tar.gz` ([dossier Window Visibility](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Window%20Visibility/)). En 1.4, l'extension expose une interface D-Bus `org.gnome.Shell.Extensions.WindowVisibility` utilisée par le service **zenbook-control-android** (voir [11.51](#1151--zenbook-control-android)).

Super+Q **cache** les fenêtres des applis choisies (sans les déplacer ni les minimiser) et les **verrouille** : impossible de les rappeler par le dock, Alt+Tab, la vue d'ensemble, Super+1…9 ou une notification. Il laisse ouvrir de **nouvelles fenêtres** de ces applis pour faire illusion, ouvre au premier plan les **applis de vitrine**, met en **pause** ce qui joue (lecteurs MPRIS, Vivaldi compris), **coupe les bulles** de notification et affiche une petite icône d'écran dans les Quick Settings. Un second Super+Q **restaure** tout : fenêtres, focus, notifications ; referme les applis de vitrine lancées pour l'occasion ; peut relancer la lecture (désactivé par défaut). Le mode reste actif pendant le verrouillage de l'écran.

- **Applis** : applis à cacher (le bouton + liste toutes les applis, même celles absentes du menu comme Showtime-ogu) et applis de vitrine (Panoptic, Livret…).
- **Comportement** : raccourci, icône, nouvelles fenêtres, pause et reprise de la lecture, bulles de notification, fermeture des applis de vitrine.
- **Limites connues** : le point « appli ouverte » reste visible sous l'icône du dock ; déclenchée pendant que la vue d'ensemble est ouverte, son animation peut montrer les fenêtres une fraction de seconde ; les anciennes notifications restent dans le menu de l'heure.

#### Installation

```fish
gnome-extensions install --force window-visibility-1.4.zip
```

Fermer et rouvrir la session (Wayland), puis :

```fish
gnome-extensions enable window-visibility@ogu
```

### 11.51 — zenbook-control-android

Service utilisateur systemd (**binaire Go statique**, ~10 Mo de mémoire — l'ancien service Python 1.0 est remplacé),
commandé à distance par l'APK Android **Zenbook**, en Wi-Fi comme en 5G. Dossier : [zenbook-control-android](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/05-Systeme-et-utilitaires/zenbook-control-android/) (paquet `zenbook-control-android-2.0-1-x86_64.pkg.tar.zst`, archive de sources `zenbook-control-android-2.0-sources.tar.gz`, flottant **Zenbook.apk** inchangé).

- **Transport** : [ntfy](https://ntfy.sh) (`https://ntfy.sh` par défaut, réglable). Le portable garde une connexion
  HTTPS sortante ouverte sur un sujet de commandes ; l'APK publie dessus et lit l'état sur un sujet d'état.
- **Sécurité** : clé de 32 octets partagée par QR code. Les noms des sujets dérivent de la clé (HMAC-SHA256) ; chaque
  message est chiffré et authentifié en AES-256-GCM. Les messages illisibles, signés avec une autre clé, rejoués ou
  vieux de plus de 2 minutes sont ignorés.
- **Actions** : D-Bus par `busctl` (ScreenSaver, SessionManager, logind, MPRIS, interface
  `org.gnome.Shell.Extensions.WindowVisibility` de `window-visibility@ogu` ≥ 1.4), `wpctl` pour le son,
  `gio trash --empty` pour la corbeille.
- **Vivaldi** : `zenbook-bridge.js`, injecté dans `window.html`, interroge le service en long-polling (requête de
  290 s) sur `127.0.0.1:47823` (fermer les onglets des espaces listés dans `/etc/zenbook-control-android.conf`, quitter
  Vivaldi, compter les onglets). Repli : fermeture par le Shell si Vivaldi tourne encore 5 s après.

**Commandes** : `status`, `lock`, `logout`, `poweroff`, `toggle-hide`, `mute` (bascule ; coupe et met en pause),
`close:showtime`, `close:nautilus`, `close:vivaldi`, `close:fret`, `close:grabber`, `close-dev`, `empty-trash`,
`close-all` (onglets DEV, Vivaldi, applis, corbeille, puis verrouillage).

#### Installation

```fish
sudo pacman -U zenbook-control-android-2.0-1-x86_64.pkg.tar.zst
gnome-extensions install --force window-visibility@ogu.shell-extension.zip   # 1.4, avec l'interface D-Bus
zenbook-control-android pair
```

`pair` crée la clé (`~/.config/zenbook-control-android/key`), affiche le QR code et active le service. Scanner le QR
code avec l'appareil photo du téléphone (ouvre l'APK), ou coller le lien affiché dans l'APK. `pair --new` change la clé
et désappaire l'ancien téléphone. Redémarrer Vivaldi après l'installation pour activer le pont.

Journal : `journalctl --user -u zenbook-control-android -f`.

**Réglages facultatifs** (`~/.config/zenbook-control-android/config.json`) :

```json
{"server": "https://ntfy.sh", "apps": {"fret": "identifiant.de.fret.desktop"}}
```

Sans identifiant, une appli est retrouvée par son nom affiché (Fret, Grabber…).

**Application Android** : `Zenbook.apk` est le client (packager depuis `zenbook-apk/` dans l'archive de sources, avec
les paquets `android-sdk-platform-*`, `aapt`, `dalvik-exchange`, `zipalign`, `apksigner` et `build.sh`). Il se jumelle
à la clé du service (« Pairage » depuis le téléphone : scanner le QR code affiché par `zenbook-control-android pair`,
ou coller le lien).



