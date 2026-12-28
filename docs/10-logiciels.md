# 10 — Logiciels

[Accueil](../README.md) · [Précédent](01-installation.md) · [Suivant](11-applications-vibe-coded.md)

> **Dans ce chapitre :** logiciels installés classés par catégorie, builds GTK4 spécifiques au setup, Dropbox intégré à Quick Settings, Claude Code, et réglages propres à Fragments et aux lecteurs vidéo.

- [10.1 Logiciels à installer](#101--logiciels-à-installer)
  - [10.1.1 dconf-editor GTK4](#1011--dconf-editor-gtk4)
  - [10.1.2 Snapper GTK4](#1012--snapper-gtk4)
  - [10.1.3 Extension Manager](#1013--extension-manager)
  - [10.1.4 Messagerie : Mail](#1014--messagerie--mail)
  - [10.1.5 Visionneuse d’images : Polaroid](#1015--visionneuse-dimages--polaroid)
- [10.2 Puls et LeLivreScolaire](#102--puls-et-lelivrescolaire)
- [10.3 Dropbox](#103--dropbox)
- [10.4 Téléchargement : Grabber et Fragments](#104--téléchargement--grabber-et-fragments)
- [10.5 Showtime](#105--showtime)
- [10.6 Applications Vibe Coded](#106--applications-vibe-coded)
- [10.7 Claude Code](#107--claude-code)
- [10.8 OpenCode](#108--opencode)


## 10.1 — Logiciels à installer


### Bureautique

- **Maquette** : éditeur et outil de mise en page PDF GTK4/libadwaita pour assembler, réordonner, recadrer, annoter par ajout de texte et préparer des brochures ou livrets. Voir [11.34 — Maquette](11-applications-vibe-coded.md#1134--maquette) ; paquet local dans [son dossier](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/02-Bureautique-et-redaction/Maquette/).

- **Dactylo** : installer [le traitement de texte GTK4/libadwaita](11-applications-vibe-coded.md#1124--dactylo), désormais documenté en version 0.11.0, avec aperçu paginé en direct, OCR français pour images/PDF scannés, règle graduée et export PDF. Le dossier contient encore l’ancien paquet Samizdat, qui doit être reconstruit avant toute distribution sous le nom Dactylo ; voir [l’état du paquet](11-applications-vibe-coded.md#1124--dactylo).

- **Grille** : [visionneuse simple de fichiers tableurs, codée avec Claude](11-applications-vibe-coded.md#1123--grille).

- `papers` : visionneuse de documents (PDF) GNOME.
- `xournal++` : prise de notes et annotation de PDF.
- `gnome-calendar` : agenda GNOME.
- **Calculette** : calculatrice simple GNOME en C (GTK4/libadwaita), remplace `gnome-calculator`. Voir [11.42 — Calculette](11-applications-vibe-coded.md#1142--calculette--calculatrice-simple-gnome) ; paquet local fourni dans [son dossier](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/01-Multimedia/Calculette/).
- **[Mail (`mail-postcard`)](#1014--messagerie--mail)** : client compilé avec Claude depuis Postcard, avec recherche, aperçu des pièces jointes à droite, vue à trois volets, sélection multiple, clic droit, purge des copies locales à la fermeture, contraste entre panneaux et francisation complète.
- **Alexandrie** : visionneuse de Wikipédia en français pour préparer des cours, avec panier d'extraits et export de fiches PDF. Voir [11.30 — Alexandrie](11-applications-vibe-coded.md#1130--alexandrie) ; le paquet sera ajouté manuellement dans [son dossier](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/02-Bureautique-et-redaction/Alexandrie/).
- **Grimoire** : installer [l’éditeur Markdown maison](11-applications-vibe-coded.md#113--grimoire). Ses dossiers épinglés peuvent aussi alimenter les notes du menu de l’horloge grâce à [Topbar](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Topbar/).

### 10.1.5 — Visionneuse d’images : Polaroid

**Polaroid** remplace la visionneuse GNOME **Loupe**. C’est un fork de Loupe en Rust, GTK4 et libadwaita, avec un éditeur intégré pour annoter les captures d’écran.

Désinstaller l'ancien paquet puis installer le paquet local fourni au dépôt :

```fish
sudo pacman -Rns loupe
sudo pacman -U "Ressources/Applis vibe codées en Libadwaita/01-Multimedia/Polaroid/polaroid-51.5.3-1-x86_64.pkg.tar.zst"
```

La visionneuse conserve les fonctions habituelles de Loupe (zoom, navigation dans un dossier, propriétés, impression) et ajoute flèches, formes, dessin libre, texte, recadrage, rotation, retournement et annulation/rétablissement. En cliquant sur la notification d’une capture GNOME, celle-ci s’ouvre dans Polaroid. **Remplacer** écrase le fichier avec la version annotée, copie l’image dans le presse-papiers et conserve l’original sept jours dans `~/.cache/polaroid/originals/`.

Voir [11.32 — Polaroid](11-applications-vibe-coded.md#1132--polaroid) pour les fonctions complémentaires.

### Téléchargement & partage

- `fragments` : client BitTorrent GNOME.
- `nicotine+` : client Soulseek (P2P).
- **Grabber** : installer [l’interface maison de JDownloader](11-applications-vibe-coded.md#112--grabber) (AppImage).
- **Fret** : installer [le gestionnaire de fichiers maison à deux panneaux](11-applications-vibe-coded.md#114--fret).

### Audio & vidéo

- **Chihiro** : ambiance de travail dans l’esprit de Lofi Girl, avec une extension GNOME Shell intégrée qui ajoute une bascule de lancement aux réglages rapides. Voir [11.35 — Chihiro](11-applications-vibe-coded.md#1135--chihiro) et les [extensions GNOME](08-gnome-extensions.md#82--les-cinq-extensions) pour la mention de son extension.
- **SPECTACLE** : lecteur YouTube utilisable avec ou sans vidéo, avec une fonction **Rideau**. Voir [11.36 — SPECTACLE](11-applications-vibe-coded.md#1136--spectacle).

- **Amplifaya** : moteur audio PipeWire sans démon ni service utilisateur depuis la v0.5.0, avec interface GTK4/libadwaita facultative et bascule casque/haut-parleurs via WirePlumber en v0.5.1. Voir [la documentation détaillée](11-applications-vibe-coded.md#1122--amplifaya--moteur-audio-pipewire). Le paquet 0.5.1 sera ajouté manuellement dans [son dossier](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/01-Multimedia/Amplifaya/).

- **Semitone** : lecteur musical GTK4/libadwaita, fork de Gapless, compilé avec Claude. Il remplace `gapless` ; le paquet `semitone-1.5.1-12` est fourni dans [son dossier](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/01-Multimedia/Semitone/). Voir [11.29 — Semitone](11-applications-vibe-coded.md#1129--semitone). La version mise à jour expose le chemin du fichier local, l’identifiant du morceau, les changements d’état de l’aléatoire et le titre suivant pour enrichir l’intégration MPRIS. Pour intégrer Semitone et les autres lecteurs MPRIS au menu de l’horloge et afficher l’icône animée dans la barre supérieure, voir [Topbar](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/Extensions%20GNOME/Topbar/).
- **Decibel** : installer [le fork maison du lecteur audio GNOME](11-applications-vibe-coded.md#117--decibel), fourni dans le dépôt.
- **Disquaire** : installer [l’éditeur de tags MP3/FLAC](11-applications-vibe-coded.md#1128--disquaire), qui ne conserve que les sept champs retenus.
- [**Showtime**](https://apps.gnome.org/Showtime/) (`showtime`) : lecteur vidéo GNOME GTK4/libadwaita.
- `gst-thumbnailers` : génération des vignettes audio/vidéo dans Nautilus.

### Système & outils

- `sushi` : prévisualisation rapide des fichiers dans Nautilus avec la barre d’espace.
- **dconf-editor GTK4** : build du [portage GTK4 officiel en cours](11-applications-vibe-coded.md#1115--dconf-editor-gtk4), compilé depuis les sources upstream ; il remplace le `dconf-editor` GTK3 des dépôts.
- `powertop` : diagnostic de consommation énergétique.
- `profile-cleaner` : nettoyage des profils navigateurs.
- **OpenCode Desktop** : application de bureau officielle pour [OpenCode](11-applications-vibe-coded.md#1133--perceptron--interface-gnome-pour-opencode) (remplace l’ancienne interface « Perceptron », dépréciée).
- **Vidange** : application GTK4/libadwaita qui centralise le nettoyage des orphelins, caches pacman/AUR, journaux systemd, miniatures, corbeille, caches de développement et navigateurs. Elle remplace la fonction Fish `clean` et le paquet AUR `archclean`. Le paquet local sera ajouté manuellement dans [son dossier](../Ressources/Applis%20vibe%20codées%20en%20Libadwaita/05-Systeme-et-utilitaires/Vidange/). Voir [11.28 — Vidange](11-applications-vibe-coded.md#1128--vidange).
- `seahorse` : gestion du trousseau de mots de passe.
- [**Extension Manager**](#1013--extension-manager) : version personnalisée avec classement des extensions GNOME par catégorie et icône Ogu ; paquet local `extension-manager-ogu`.
- `resources` : moniteur système GNOME (CPU, RAM, disque, réseau).
- `duf` : visualisation de l'espace disque en ligne de commande.
- `trash-cli` : corbeille en ligne de commande, utilisée via l’abréviation Fish `delete`.
- `libgda6` : bibliothèque d'accès aux données, requise par certaines extensions GNOME.
- `inotify-tools` : surveillance des évènements du système de fichiers.
- `libnotify` : notifications système.
- **systemd-gui** : installer [l’interface maison de gestion des services](11-applications-vibe-coded.md#116--systemd).
- **Fisherman** : installer [le gestionnaire maison de configuration Fish](11-applications-vibe-coded.md#118--fisherman).
- **Pacto** : installer [le gestionnaire maison des fichiers `.pacnew` et `.pacsave`](11-applications-vibe-coded.md#119--pacto).
- **Radar** : installer [l’outil maison de recherche de fichiers](11-applications-vibe-coded.md#1110--radar).
- **Silo** : installer [l’interface maison du dépôt GitLab](11-applications-vibe-coded.md#1111--silo).
- **Iconostase** : application unifiée pour les icônes des applications, les dossiers et les lanceurs `.desktop`, qui remplace les anciens outils Icônes UI et PLACES ([présentation](11-applications-vibe-coded.md#1125--iconostase)).
- **Sismographe** : installer [l’outil maison d’analyse du démarrage et des journaux](11-applications-vibe-coded.md#1113--sismographe).
- **Snapper GTK4** : installer [l’interface GTK4/libadwaita pour Snapper et Limine](11-applications-vibe-coded.md#1114--snapper-gtk4).

Commande des paquets des dépôts (les applications maison se trouvent ci-dessous) :

```
sudo pacman -Syu powertop gst-thumbnailers profile-cleaner seahorse fragments papers nicotine+ resources xournal++ gnome-calendar duf trash-cli libgda6 inotify-tools libnotify showtime sushi
```

### 10.1.1 — dconf-editor GTK4

Le setup n’utilise plus le paquet `dconf-editor` GTK3 des dépôts. Il utilise le **portage GTK4 officiel en cours**, compilé directement depuis les sources upstream. Ce build n’est **pas** une application vibe codée et ne doit pas être confondu avec un fork maison.

Avant d’installer le build GTK4, désinstaller la version GTK3 :

```fish
sudo pacman -Rns dconf-editor
```

Compiler ensuite dconf-editor depuis les sources officielles du portage GTK4 utilisées par le setup. Les détails sont rappelés dans [11.15 — dconf-editor GTK4](11-applications-vibe-coded.md#1115--dconf-editor-gtk4).

### 10.1.2 — Snapper GTK4

**Snapper GTK4** est l’interface GTK4/libadwaita utilisée pour gérer les snapshots Snapper/Limine. Le paquet natif courant du setup est `snapper-gtk4-1.4.0-5-any.pkg.tar.zst`.

Installation du paquet local :

```fish
sudo pacman -U ./snapper-gtk4-1.4.0-5-any.pkg.tar.zst
```

L’application est détaillée dans [11.14 — Snapper GTK4](11-applications-vibe-coded.md#1114--snapper-gtk4).


Depuis la racine du dépôt, installer les paquets maison fournis ci-dessus :

```fish
sudo pacman -U \
  "Ressources/Applis vibe codées en Libadwaita/02-Bureautique-et-redaction/Grimoire/grimoire-ogu-0.3.0-11-any.pkg.tar.zst" \
  "Ressources/Applis vibe codées en Libadwaita/02-Bureautique-et-redaction/Maquette/maquette-1.1.1-1-any.pkg.tar.zst" \
  "Ressources/Applis vibe codées en Libadwaita/03-Fichiers-et-telechargements/Fret/fret-0.2.0-44-any.pkg.tar.zst" \
  "Ressources/Applis vibe codées en Libadwaita/01-Multimedia/Decibel/decibel-49.6.1-1-any.pkg.tar.zst" \
  "Ressources/Applis vibe codées en Libadwaita/05-Systeme-et-utilitaires/systemd-gui/systemd-gui-0.4.0-12-any.pkg.tar.zst" \
  "Ressources/Applis vibe codées en Libadwaita/05-Systeme-et-utilitaires/Fisherman/fisherman-0.3.1-6-any.pkg.tar.zst" \
  "Ressources/Applis vibe codées en Libadwaita/05-Systeme-et-utilitaires/Pacto/pacto-1.0.0-8-any.pkg.tar.zst" \
  "Ressources/Applis vibe codées en Libadwaita/05-Systeme-et-utilitaires/Radar/radar-1.6.0-1-any.pkg.tar.zst" \
  "Ressources/Applis vibe codées en Libadwaita/05-Systeme-et-utilitaires/Silo/silo-ogu-2.0.0-4-any.pkg.tar.zst" \
  "Ressources/Applis vibe codées en Libadwaita/05-Systeme-et-utilitaires/Sismographe/sismographe-1.0.0-6-any.pkg.tar.zst" \
  "Ressources/Applis vibe codées en Libadwaita/01-Multimedia/Disquaire/disquaire-1.7.5-1-any.pkg.tar.zst"
```

Pour **Semitone**, installer séparément le paquet Arch compilé avec Claude, après l’avoir ajouté manuellement dans son dossier de ressources ; voir [les instructions d’installation](11-applications-vibe-coded.md#1129--semitone). Pour **Grabber** (AppImage), suivre ses [instructions d’installation](11-applications-vibe-coded.md). La commande Pacman ci-dessus suppose que chaque paquet a été vérifié pour cette machine.

### 10.1.3 — Extension Manager

Le setup utilise le paquet local **extension-manager-ogu 0.7.0.ogu2-1** pour disposer du classement par catégories et de l’icône personnalisée. Il remplace le paquet `extension-manager` des dépôts.

Depuis la racine du dépôt :

```fish
sudo pacman -U "Ressources/Applis vibe codées en Libadwaita/04-Bureau-et-personnalisation/Extension Manager/extension-manager-ogu-0.7.0.ogu2-1-x86_64.pkg.tar.zst"
```

Si la version des dépôts `extension-manager` est installée, accepter son remplacement proposé par pacman. Le paquet local s’appelle `extension-manager-ogu`, fournit `extension-manager` et entre en conflit avec la version des dépôts.

Fermer complètement l’ancienne instance, puis lancer l’application :

```fish
extension-manager
```

Voir [11.22 — Extension Manager](11-applications-vibe-coded.md#1122--extension-manager) pour les fonctions et [8.6 — Classer les extensions avec Extension Manager](08-gnome-extensions.md#86--classer-les-extensions-avec-extension-manager) pour l’utilisation.

### 10.1.4 — Messagerie : Mail

**Mail (`mail-postcard`) 1.13.0-16** est le client de messagerie retenu pour ce setup, compilé avec **Claude** depuis les sources de [Postcard](https://github.com/gxanshu/postcard). Il ne s’agit pas d’une application créée de zéro par vibe coding : la base upstream est conservée, avec quelques ajouts : 

- **Vue conversation** : les échanges d’un fil sont regroupés et lus comme une discussion continue.
- **Sélection de mails** : sélection multiple pour déplacer ou supprimer plusieurs messages d’un coup.
- **Affichage accéléré** : chargement plus rapide de la liste des messages.
- **Pièces jointes en haut de chaque message** : les PJ sont affichées dès le haut du message, sans avoir à faire défiler.
- **Recherche et affichage des pièces jointes**.
- **Aperçu des pièces jointes à droite** : PDF, images, texte et documents Word/LibreOffice.
- **Vue à trois volets**, avec sélection multiple et menu au clic droit.
- **Purge des copies locales à la fermeture**.
- **Contraste entre les panneaux** et **francisation complète**.

Ces ajouts ont été réalisés avec **Claude**.

**Dépendance pour la visualisation des pièces jointes PDF : `poppler-glib`.** L’installer avant d’utiliser leur aperçu :

```fish
sudo pacman -Syu --needed poppler-glib
```

Le paquet Arch compilé avec Claude est à ajouter manuellement dans [le dossier Mail](../Ressources/Logiciels/Mail/). Le paquet Arch de référence est `mail-postcard-ogu-1.13.0-16` (nom exact de l’archive à vérifier dans le dossier Mail).

Depuis le dossier contenant le paquet, installer le fichier correspondant puis lancer Mail :

```fish
set paquets_mail (find . -maxdepth 1 -type f -name 'mail-postcard*.pkg.tar.zst')
if test (count $paquets_mail) -eq 1
    sudo pacman -U "$paquets_mail[1]"
else
    printf '%s\n' 'Conserver un seul paquet Mail dans ce dossier avant installation.'
end
```

Après une installation réussie :

```fish
mail-postcard
```

## 10.2 — Puls et LeLivreScolaire

[Puls](https://github.com/word-sys/puls/releases/tag/v0.9.3) : à installer dans `/home/ogu/.local/bin/`

Installer l'AppImage `LeLivreScolaire` :

1. Déplacer l'AppImage de Téléchargements à `/home/USERNAME/.local/Lelivrescolaire.fr.AppImage` :

```fish
mv "$HOME/Téléchargements/Lelivrescolaire.fr.AppImage" "$HOME/.local/"
```

2. Rendre l'AppImage exécutable :

```fish
chmod +x "$HOME/.local/Lelivrescolaire.fr.AppImage"
```

3. Créer le fichier `.desktop` :

```fish
mkdir -p "$HOME/.local/share/applications" && xdg-open "$HOME/.local/share/applications/lelivrescolaire.fr.desktop"
```

Y copier ce contenu :

```ini
[Desktop Entry]
Version=1.0
Type=Application
Name=Lelivrescolaire.fr
Comment=Consulter les manuels scolaires Lelivrescolaire.fr
Exec=/home/%u/.local/Lelivrescolaire.fr.AppImage %U
Icon=application-x-executable
Terminal=false
StartupNotify=true
StartupWMClass=Lelivrescolaire.fr
MimeType=x-scheme-handler/lls;
Categories=Education;
```

4. Valider et enregistrer le protocole `lls://` :

```fish
desktop-file-validate "$HOME/.local/share/applications/lelivrescolaire.fr.desktop" && update-desktop-database "$HOME/.local/share/applications" && xdg-mime default lelivrescolaire.fr.desktop x-scheme-handler/lls
```

5. Tester :

```fish
"$HOME/.local/Lelivrescolaire.fr.AppImage"
```

### État de FUSE 2 / FUSE 3

Le paquet système `fuse2` a depuis été supprimé de cette installation. L'objectif est que l'AppImage utilise FUSE 3 ; le lancement de l'AppImage doit être vérifié dans cet état. Si elle échoue, demander à OpenCode d'identifier le runtime embarqué et de l'adapter à FUSE 3, puis tester le lancement et le montage avant de réinstaller éventuellement `fuse2`.

## 10.3 — Dropbox

Le client officiel Dropbox fonctionne en arrière-plan et démarre automatiquement avec la session GNOME. Son pilotage quotidien est désormais regroupé dans la tuile **Dropbox** de l’extension GNOME **Quick Settings** : il n’est plus nécessaire d’utiliser des commandes en terminal.

### Tuile Dropbox dans Quick Settings

- La tuile est bleue lorsque Dropbox fonctionne et grise lorsqu’il est arrêté.
- Le sous-titre indique l’état de Dropbox.
- Un clic ouvre le dossier `~/Dropbox`.
- Le chevron affiche les **cinq derniers fichiers modifiés** : chacun peut être ouvert ou son lien de partage copié.
- Le menu donne accès aux commandes **Mettre en pause** et **Reprendre**, ainsi qu’au site web Dropbox.
- L’anneau des transferts de Quick Settings affiche également la progression de la synchronisation.

**Particularité de Dropbox pour Linux :** le client ne propose pas de véritable fonction de pause. « Mettre en pause » quitte donc le client ; « Reprendre » le relance.

### Configuration initiale et démarrage

Lors de la première ouverture du client graphique, lier le compte Dropbox et choisir le dossier `~/Dropbox`, puis régler si nécessaire la synchronisation sélective, la bande passante et les notifications. Ces préférences sont gérées par le client Dropbox.

Le démarrage automatique est assuré par l’entrée XDG Autostart créée par Dropbox. Si elle est absente, créer `~/.config/autostart/dropbox.desktop` :

```fish
mkdir -p "$HOME/.config/autostart"

cat > "$HOME/.config/autostart/dropbox.desktop" <<'EOF'
[Desktop Entry]
Version=1.0
Type=Application
Name=Dropbox
Comment=Synchronisation Dropbox
Exec=/usr/bin/dropbox
Icon=dropbox
Terminal=false
StartupNotify=false
X-GNOME-Autostart-enabled=true
Categories=Network;
EOF

desktop-file-validate "$HOME/.config/autostart/dropbox.desktop"
```

Pour vérifier que le processus est lancé :

```fish
pgrep -a -f '[d]ropbox'
```

## 10.4 — Téléchargement : Grabber et Fragments

### Grabber

Grabber est documenté avec les autres applications Vibe Coded dans [le chapitre 11](11-applications-vibe-coded.md#112--grabber).



### Fragments

**Liste de blocage (blocklist)** — utiliser une liste **fine et maintenue**, jamais une liste « grandes plages fournisseurs » (comme l'ancienne Naunter `bt_blocklists.gz`, abandonnée par son auteur) : celle-ci bloque les seeders légitimes et fige tous les téléchargements à 0 % même quand Fragments tourne.

URL recommandée — ciblée sur la menace réelle (honeypots, scanners, réseaux hostiles, machines compromises), régénérée toutes les 12 h, ~50 000 plages (au lieu de ~440 000) :

```text
https://raw.githubusercontent.com/h1de0x/transmission-blocklist/main/dist/blocklist.p2p.gz
```

**Installation — méthode simple (interface) :**

1. Fragments → **Préférences → Général → Ouvrir l'interface Web** (ou ouvrir `http://localhost:9091` dans un navigateur).
2. Dans les préférences de l'interface web, onglet **Peers**.
3. Cocher **Activer la liste de blocage**, coller l'URL ci-dessus dans le champ, puis cliquer **Mettre à jour**.

La liste étant régénérée toutes les 12 h, relancer **Mettre à jour** de temps en temps pour rester à jour.

**Méthode équivalente en ligne de commande (RPC local, sans mot de passe) :**

```fish
# 1. Récupérer l'ID de session anti-CSRF
set SID (curl -s -D - -o /dev/null http://localhost:9091/transmission/rpc \
  -H 'Content-Type: application/json' -d '{"method":"session-get"}' \
  | awk -F': ' '/X-Transmission-Session-Id/{print $2}' | tr -d '\r')

# 2. Définir l'URL et activer la liste
curl -s http://localhost:9091/transmission/rpc -H "X-Transmission-Session-Id: $SID" \
  -H 'Content-Type: application/json' \
  -d '{"method":"session-set","arguments":{"blocklist-url":"https://raw.githubusercontent.com/h1de0x/transmission-blocklist/main/dist/blocklist.p2p.gz","blocklist-enabled":true}}'

# 3. Mettre à jour / rafraîchir la liste (à relancer pour rester à jour)
curl -s http://localhost:9091/transmission/rpc -H "X-Transmission-Session-Id: $SID" \
  -H 'Content-Type: application/json' -d '{"method":"blocklist-update"}'
```

(une fois l'URL définie, `transmission-remote --blocklist-update` suffit pour rafraîchir)

Aligner le port d'écoute sur les [règles du pare-feu](06-network.md#61--configurer-ufw-pour-fragments-et-nicotine)

### Nicotine

Port 2234, réglage sur wlan0, réglage de l'UI.
## 10.5 — Showtime

[**Showtime**](https://apps.gnome.org/Showtime/) est le lecteur vidéo GNOME retenu dans ce setup. Ce setup lui applique **trois correctifs locaux** (clavier, sous-titres externes, fenêtre unique), tous conservés dans `Ressources/Logiciels/Players/Showtime/` et ré-injectables après chaque mise à jour.

Installation et lancement :

```fish
sudo pacman -Syu --needed showtime
showtime
```

Contenu du dossier des correctifs :

| Fichier | Rôle |
| --- | --- |
| `window.py` | Fichier `window.py` **complet corrigé** (clavier + SRT + réarm auto-play), aligné sur la version actuellement installée. |
| `main.py` | Fichier `main.py` **complet corrigé** (fenêtre unique), aligné sur la version actuellement installée. |
| `patch_showtime.py` | Script de **ré-injection des trois correctifs** après une mise à jour — additif, idempotent, basé sur la version neuve du paquet. |
| `README.md` | Mode d’emploi détaillé. |

### Astuce d’interface — sauts proportionnels et suppression du fichier en cours

Un petit correctif local de `window.py` personnalise le clavier : recherche proportionnelle à la durée de la vidéo et suppression du fichier en cours vers la corbeille.

- **← / →** : saut d’environ **1 %** de la durée (minimum 5 s).
- **↑ / ↓** : saut d’environ **5 %** de la durée (minimum 30 s).
- **Maj + ← / →** : saut fixe de **10 s** pour l’ajustement fin.
- **Supr** : déplace le fichier vidéo en cours vers la **corbeille** (dialogue de confirmation, fichiers locaux uniquement, Showtime se ferme ensuite).
- **Volume** : déplacé sur `Ctrl + ↑ / ↓` (les flèches ↑/↓ étant réutilisées pour les sauts de 5 %).

Le correctif (dans `window.py`) est conservé dans le dépôt.

### Astuce — chargement automatique des sous-titres externes (SRT)

Par défaut Showtime n’affiche pas les fichiers `.srt` externes dans son menu (il faut « Ajouter un fichier de sous-titres… »). Un correctif local fait que, à l’ouverture d’une vidéo `video.mp4`, Showtime charge automatiquement un fichier jumeau nommé `video.fr.srt` (prioritaire) ou `video.srt`, sans aucun menu. Pratique pour des sous-titres français générés à côté des vidéos.

Le correctif (dans `window.py`) branche le fichier trouvé via `self.play.props.suburi` — le même mécanisme interne que « Ajouter un fichier de sous-titres ».

### Astuce — fenêtre unique (réutilisation de la fenêtre)

Par défaut, double-cliquer une 2ᵉ vidéo pendant qu’une autre est ouverte **empile une nouvelle fenêtre**. Le correctif change ce comportement :

- **ouvrir une nouvelle vidéo réutilise la fenêtre déjà ouverte** : la vidéo courante est remplacée dans la même fenêtre, qui **démarre directement en lecture** (comme une fenêtre neuve, y compris la reprise si une position a été mémorisée) ;
- une seule fenêtre reste ouverte, au même endroit / même taille ;
- l’action **« Nouvelle fenêtre »** (Ctrl+N, clic droit sur l’icône → Nouvelle fenêtre) **continue de créer une vraie nouvelle fenêtre**, volontairement.

Mécanique (deux points) :
- dans `main.py`, `do_activate()` **réutilise la fenêtre visible** (`active_window`) au lieu d’en créer toujours une nouvelle, sauf demande explicite (`_force_new_window` via l’action « Nouvelle fenêtre ») ;
- dans `window.py`, `play_video()` **réarme le connecteur `source-setup`** (`_pipeline_connection.connect(self.pipeline)`) avant de changer l’URI : ce connecteur est one-shot dans Showtime (il actionne le démarrage automatique), donc sans ce réarm une 2ᵉ vidéo ouverte dans la même fenêtre resterait **en pause**.

> Le fichier `.desktop` garde `showtime --new-window %U` : sans cette option, Showtime **abandonne** purement et simplement le fichier quand une instance tourne déjà. Avec elle, l’invocation est transférée à l’instance principale, et le correctif « fenêtre unique » fait le reste.

### Ré-injection après une mise à jour de Showtime

> **⚠️** Après une mise à jour, le paquet **réécrit `window.py` ET `main.py`** et efface les correctifs. Il ne faut **pas** écrire un ancien fichier entier à la place du nouveau (risque d’incompatibilité qui empêche Showtime de se lancer). Il faut réinjecter **uniquement les blocs des correctifs** sur les fichiers neufs — fait automatiquement par le script unique :
> ```fish
> pkexec python3 "Ressources/Logiciels/Players/Showtime/patch_showtime.py"
> ```
> Il part de la **version neuve du paquet** (extraite de `/var/cache/pacman/pkg/`, sinon des fichiers installés), applique des transformations **ancrées** (chaque ancrage doit apparaître une fois, sinon il s’arrête proprement sans rien écrire), est **idempotent** (relançable), sauvegarde les originaux en `*.pre-ogu.bak`, et reproduit à l’identique les fichiers corrigés de référence. Si un ancrage échoue (version trop différente), cf. `README.md` du dossier Showtime pour re-calibrer.

Reinstallation from scratch (poser les fichiers complets corrigés) :

```fish
pkexec cp "Ressources/Logiciels/Players/Showtime/window.py" (pacman -Ql showtime | string match -r '\S+/widgets/window\.py$')
pkexec cp "Ressources/Logiciels/Players/Showtime/main.py"    (pacman -Ql showtime | string match -r '\S+/main\.py$')
```

Vérifier les fichiers installés et rechercher les correctifs :

```fish
grep -n "_try_auto_subtitles"     /usr/lib/python3.14/site-packages/showtime/widgets/window.py
grep -n "_seek_by_percent\|_delete_current_video" /usr/lib/python3.14/site-packages/showtime/widgets/window.py
grep -n "réarm auto-play"         /usr/lib/python3.14/site-packages/showtime/widgets/window.py
grep -n "_open_new_window"        /usr/lib/python3.14/site-packages/showtime/main.py
```

Si le chemin change avec la version de Python ou du paquet, retrouver le chemin installé avec :

```fish
pacman -Ql showtime | string match -r '\S+/widgets/window\.py$|\S+/main\.py$'
```

## 10.6 — Applications Vibe Coded

Les applications personnelles développées avec l'aide du Vibe Coding sont documentées séparément afin de conserver ici uniquement les logiciels et réglages généraux : [11 — Applications Vibe Coded](11-applications-vibe-coded.md).

## 10.7 — Claude Code

[**Claude Code**](https://code.claude.com/docs/en/quickstart) est l’assistant de programmation Anthropic en terminal. Utiliser l’installateur natif officiel pour Linux : il ne nécessite pas Node.js et gère ses mises à jour automatiquement. Cette installation est indépendante de Pamac et des paquets AUR.

Depuis Fish, installer sans `sudo`, ajouter le répertoire au PATH et contrôler la version :

```fish
sudo pacman -Syu --needed curl bash git
curl -fsSL https://claude.ai/install.sh | bash
fish_add_path "$HOME/.local/bin"
claude --version
```

Ouvrir ensuite le terminal dans le projet et lancer l’assistant :

```fish
cd "$HOME/Gitlab/CACHYOS-Setup"
claude
```

Au premier lancement, suivre la connexion dans le navigateur avec un abonnement Claude compatible (Pro, Max, Team ou Enterprise), ou un compte Claude Console disposant de crédits API. Dans Claude Code, `/help` affiche l’aide et `/login` permet de changer de compte.

## 10.8 — OpenCode

OpenCode est l’assistant de développement utilisé depuis le terminal ou via le client de bureau **OpenCode Desktop** (qui remplace l’ancienne interface « Perceptron », dépréciée). Après son installation, vérifier sa configuration et les intégrations suivantes.

### Fournisseur principal et fournisseurs de secours

- **Albert Dinum API** : penser à activer/configurer l’API dans OpenCode.
- **Groq**, **Gemini** et **OpenRouter** : conserver ces fournisseurs comme solutions de secours disponibles, sans bascule automatique. Le changement de fournisseur doit rester une action volontaire : OpenCode ne doit pas basculer de lui-même vers un autre modèle en cas d’échec.

### Whisper : transcription audio avec Groq

La fonction **Whisper** est un script local Bash ou Python qui envoie le fichier audio à l’API de transcription Groq, compatible OpenAI :

```text
POST https://api.groq.com/openai/v1/audio/transcriptions
```

Le script doit lire la clé API depuis la variable d’environnement secrète `GROQ_API_KEY`. Ne jamais inscrire la clé en dur dans le script, dans la configuration versionnée ou dans le dépôt.

Le script appelle l’endpoint de transcription avec la clé transmise dans l’en-tête d’authentification. La fonction Whisper d’OpenCode s’appuie sur ce script pour transcrire les fichiers audio.

### Sauvegarde / restauration de la configuration OpenCode

La config à restaurer après une fresh install est stockée ici (sans la clé API, voir `.gitignore`) :
`Ressources/Logiciels/Opencode/` — archive `opencode-backup-20261115.zip` (config sans secret). Restauration : décompresser le zip dans `~/.config/opencode/`. Les clés API sont dans l'archive chiffrée stockée sur Dropbox. Détails dans le `README.md` du dossier.

---

[Accueil](../README.md) · [Précédent](01-installation.md) · [Suivant](11-applications-vibe-coded.md)
