# 2 — Allégement système

[Accueil](../README.md) · [Précédent](01-installation.md) · [Suivant](03-boot-kernel.md)

> **Dans ce chapitre :** nettoyage du système après installation — NVRAM, paquets superflus, services et pilotes désactivés, journaux, traductions.

- [2.1 Nettoyer les entrées UEFI en NVRAM](#21--nettoyer-les-entrées-uefi-en-nvram)
- [2.2 Alléger les logiciels installés](#22--alléger-les-logiciels-installés)
- [2.3 Conserver les firmwares nécessaires](#23--conserver-les-firmwares-nécessaires)
- [2.4 Masquer les services système et utilisateur inutilisés](#24--masquer-les-services-système-et-utilisateur-inutilisés)
- [2.5 Blacklister les pilotes inutilisés](#25--blacklister-les-pilotes-inutilisés)
- [2.6 Conserver les journaux sur disque avec un drop-in journald](#26--conserver-les-journaux-sur-disque-avec-un-drop-in-journald)
- [2.7 Désactiver les coredumps](#27--désactiver-les-coredumps)
- [2.8 Nettoyer les traductions et les fichiers de configuration](#28--nettoyer-les-traductions-et-les-fichiers-de-configuration)

## 2.1 — Nettoyer les entrées UEFI en NVRAM

Afficher les entrées UEFI enregistrées en NVRAM :

```fish
sudo efibootmgr -v
```

Repérer les entrées devenues inutiles ou redondantes, en conservant l'entrée de démarrage utilisée et les entrées de secours souhaitées. Supprimer uniquement les identifiants vérifiés ; les numéros ci-dessous sont des exemples à adapter, pas une liste à exécuter telle quelle :

```fish
# : exécuter seulement la ligne correspondant à une entrée à supprimer.
sudo efibootmgr -b 0000 -B
sudo efibootmgr -b 0001 -B
sudo efibootmgr -b 0002 -B
```

## 2.2 — Alléger les logiciels installés

### Paquets à conserver explicitement

`xdg-utils` est utilisé par Vivaldi, mais n'est pas toujours marqué comme explicitement installé. Pacman peut donc le considérer comme un paquet orphelin et le proposer lors d'un nettoyage. Pour le conserver dans la liste des paquets explicitement installés :

```fish
sudo pacman -D --asexplicit xdg-utils
```

### Pamac — installation et configuration

Installer la version GTK4 + libadwaita fournie par le dépôt CachyOS :

```fish
sudo pacman -S cachyos/pamac-aur
```

Le paquet `pamac-aur` fournit l'interface graphique et la commande `pamac`. `libpamac-aur` fournit le backend transactionnel. Dans cette version, `libpamac-aur` déclare `flatpak` comme dépendance dure : Flatpak est donc installé avec Pamac, même si l'on ne souhaite pas utiliser les applications Flatpak.

**Services systemd :** conserver le daemon D-Bus disponible à la demande. Ne pas le masquer : Pamac en a besoin pour les opérations de rafraîchissement. Le service est `static`, donc il ne démarre pas au boot de lui-même. Désactiver le nettoyage périodique et masquer le service de nettoyage ainsi que la mise à jour hors ligne :

```fish
sudo systemctl unmask pamac-daemon.service
sudo systemctl disable --now pamac-cleancache.timer
sudo systemctl mask pamac-cleancache.service pamac-offline-upgrade.service
```

États attendus :

| Unité | Réglage | État attendu |
|---|---|---|
| `pamac-daemon.service` | Disponible, non masqué | `static`, à la demande |
| `pamac-cleancache.timer` | Désactiver et arrêter | `disabled` |
| `pamac-cleancache.service` | Masquer | `masked` |
| `pamac-offline-upgrade.service` | Masquer | `masked` |

Contrôle :

```fish
systemctl status pamac-daemon.service
systemctl is-enabled pamac-cleancache.timer pamac-cleancache.service pamac-offline-upgrade.service
```

Le daemon peut être actif pendant une opération Pamac : cela ne signifie pas qu'il tourne en permanence au démarrage.

L'extension GNOME `pamac-updates@manjaro.org` est fournie par le paquet, mais reste désactivée si elle n'est pas présente dans la liste `org.gnome.shell enabled-extensions`. Pour empêcher durablement son installation, d'abord ajouter cette règle `NoExtract` dans la section `[options]` de `/etc/pacman.conf` (en conservant les autres règles existantes) :

```ini
NoExtract = usr/share/gnome-shell/extensions/pamac-updates@manjaro.org/*
```

Puis supprimer le dossier déjà installé — la règle `NoExtract` empêche sa réinstallation ou sa restauration par la prochaine mise à jour du paquet (sans elle, les fichiers réapparaîtraient à chaque mise à jour) :

```fish
sudo rm -rf /usr/share/gnome-shell/extensions/pamac-updates@manjaro.org
```

**Désactivation du tray Pamac :** Pamac installe des fichiers d'autostart pour son applet dans les dossiers systemd/XDG. Les supprimer empêche le tray de se relancer au démarrage de session :

```fish
sudo rm -f /etc/xdg/autostart/pamac-tray.desktop /etc/xdg/autostart/pamac-tray-budgie.desktop
# Les fichiers pamac‑tray.desktop et pamac‑tray‑budgie.desktop ont été supprimés via cette commande.
```

**Retrait de Flathub et Flatpak :** après l'installation de Pamac, supprimer le dépôt distant Flathub puis le paquet Flatpak si l'on ne souhaite pas le conserver :

```fish
flatpak remote-delete flathub
sudo pacman -Rdd flatpak
```

`-Rdd` force la suppression sans vérifier les dépendances. Cette commande contourne donc la dépendance dure de `libpamac-aur` envers `flatpak` et laisse une dépendance déclarée non satisfaite dans la base Pacman. Pamac peut continuer à fonctionner pour les dépôts et l'AUR, mais cette configuration est volontairement incohérente du point de vue des dépendances ; réinstaller Flatpak peut être nécessaire pour rétablir la cohérence.

**AUR :** la mise à jour des paquets AUR distribués sous forme de sources nécessite une chaîne de compilation (`base-devel`, `fakeroot`, `gcc`). Si ces outils ont été retirés, la compilation des paquets AUR concernés échouera. Les paquets binaires du dépôt CachyOS ne sont pas concernés.

### Première passe — paquets dont l'inutilité est confirmée sur ce setup

Cette transaction regroupe les paquets retenus pour la première passe de l'audit d'octobre 2026 : aucun volume JFS/NILFS, pas de Secure Boot ni de second système à détecter, pas de VPN, pas d'alertes e-mail SMART, pas de gestion des miroirs par Reflector, pas de fichiers RAW. Les dépendances ont été examinées avec pactree -r lorsque pertinent. `fd` et `sd` ne sont utilisés ni par les scripts Fish repérés ni par le dépôt ; ils sont uniquement requis par `hwdetect`. `jemalloc` est requis par `fd` et `bind`, tandis que `libmaxminddb` et `liburcu` sont requis par `bind`. Ces cinq paquets sont donc inclus explicitement dans la commande.

```fish
sudo pacman -Rns jfsutils nilfs-utils bind dnssec-anchors s-nail efitools os-prober xl2tpd ppp reflector hwdetect fd sd jemalloc libmaxminddb liburcu libopenraw nlohmann-json
```

**Lire la transaction Pacman avant de confirmer.** Si Pacman propose de retirer un composant supplémentaire inattendu, répondre `n` et examiner la dépendance. Les commandes des rubriques thématiques ci-dessous documentent les catégories ; cette commande agrégée suffit pour cette première passe, il n'est pas nécessaire de relancer ensuite les commandes thématiques qui visent les mêmes paquets.

Les paquets encore incertains — notamment lvm2, dnsmasq, inetutils, lua-luv et la chaîne de compilation locale — restent hors de cette transaction et seront examinés séparément.


### Accessibilité et aide

- `speech-dispatcher` : synthèse vocale.
- `brltty` : support des afficheurs braille.
- `orca` : lecteur d'écran GNOME.
- `yelp` : visionneuse d'aide GNOME.
- `gnome-user-docs` : documentation utilisateur GNOME.
- `tealdeer` : alternative à man

```
sudo pacman -Rns speech-dispatcher brltty orca yelp gnome-user-docs && sudo pacman -Rdd tealdeer
```

### Composants GNOME optionnels

- `gnome-remote-desktop` : partage et contrôle du bureau à distance.
- `gnome-backgrounds` : fonds d'écran GNOME.
- `gnome-weather` : application météo.
- `totem` : lecteur vidéo GNOME.
- `baobab` : analyseur d'espace disque.
- `gnome-usage` : vue d'usage CPU, RAM et disque.
- `gedit` : éditeur de texte GNOME.
- `gnome-screenshot` : captures d'écran.
- `cachyos-gnome-settings` : réglages GNOME fournis par CachyOS 
- `cachyos-v3-mirrorlist` : paquets V3
- `chwd` : détecteur de nouveau matériel
- `unrar` : archives RAR

```
sudo pacman -Rns gnome-remote-desktop gnome-backgrounds gnome-weather totem baobab gnome-usage gedit gnome-screenshot unrar chwd cachyos-v3-mirrorlist
```


### Conserver pacman-contrib sans installer pacdiff

Garder le paquet **`pacman-contrib`**, mais empêcher l’installation de l’exécutable `pacdiff`, de sa page de manuel et de sa complétion Zsh. Dans la section `[options]` de `/etc/pacman.conf`, ajouter cette règle `NoExtract` (en conservant les autres règles existantes) :

```ini
NoExtract = usr/bin/pacdiff usr/share/man/man8/pacdiff.8.gz usr/share/zsh/site-functions/_pacdiff
```

Réinstaller ensuite le paquet pour appliquer la règle aux fichiers qu’il fournit :

```fish
sudo pacman -S pacman-contrib
```

Cette méthode conserve les autres outils de `pacman-contrib` ; elle ne désinstalle pas le paquet.

### Boot et UEFI

- efitools : outils de gestion de clés et signatures Secure Boot ; inutiles dans cette configuration sans Secure Boot.
- os-prober : détection d'autres systèmes pour les menus de démarrage ; inutile sans GRUB ni second système.

```fish
sudo pacman -Rns efitools os-prober
```

### Partage réseau, découverte et montage de périphériques

- `apache` : serveur web HTTP.
- `mod_dnssd` : annonce Apache via DNS-SD/Zeroconf.
- `gnome-user-share` : partage de fichiers et médias dans GNOME.
- `rygel` : serveur DLNA/UPnP.
- `gvfs-dnssd` : découverte réseau GNOME.
- `gvfs-smb` : accès aux partages Windows/NAS dans Nautilus.
- `nss-mdns` : résolution des noms `.local`.
- `gvfs-afc` : accès iPhone/iPad dans Nautilus.
- `gvfs-gphoto2` : accès aux appareils photo/PTP.
- `netctl` : alternative à NetworkManager.
- `nfs-utils` : outils et services NFS, pour monter un dossier distant comme un dossier local sur un réseau Linux/Unix.
- `gvfs-nfs` : accès NFS via Nautilus et GNOME.
- `cifs-utils` : outils de montage SMB/CIFS côté système.
- `usb_modeswitch` et `tcl` : cités pour les clés USB modem 4G.
- `db` : rôle à vérifier sur la version installée ; le mémo le mentionne comme dépendance optionnelle d'`iproute2`.

```
sudo pacman -Rns apache mod_dnssd gnome-user-share rygel gvfs-dnssd gvfs-smb nss-mdns gvfs-afc gvfs-gphoto2 netctl nfs-utils gvfs-nfs usb_modeswitch tcl db
```

### DNS et miroirs Pacman

- `bind` et `dnssec-anchors` : composants DNS non utilisés sur ce poste ; aucun autre paquet installé ne réclame `bind`.
- `reflector` : mise à jour de la liste des miroirs via Reflector. Ce poste utilise `cachyos-rate-mirrors` à la place.

```fish
sudo pacman -Rns bind dnssec-anchors reflector
```

`dnsmasq` reste à examiner séparément : ne pas le retirer tant que l'absence d'utilisateur réseau n'a pas été confirmée.

### VPN

- `openvpn` : client/protocole VPN OpenVPN.
- `networkmanager-openvpn` : intégration OpenVPN dans NetworkManager.
- `networkmanager-vpn-plugin-openvpn` : plugin OpenVPN pour NetworkManager.
- `xl2tpd` : client/serveur L2TP, non utilisé sur ce poste.
- `ppp` : protocole Point-to-Point ; dans l'installation auditée, le seul paquet qui le réclame est `xl2tpd`. NetworkManager ne le déclare qu'en dépendance optionnelle.

```fish
sudo pacman -Rns openvpn networkmanager-openvpn networkmanager-vpn-plugin-openvpn xl2tpd ppp
```

### Outils pour systèmes de fichiers non utilisés

- `jfsutils` : outils pour JFS ; aucun volume JFS n'a été repéré.
- `nilfs-utils` : outils pour NILFS2 ; aucun volume NILFS2 n'a été repéré.

```fish
sudo pacman -Rns jfsutils nilfs-utils
```

### Systèmes de fichiers et scanners

- `f2fs-tools` : outils pour partitions F2FS.
- `xfsprogs` : outils pour partitions XFS.
- `sane` : support des scanners.
- `colord-sane` : lien entre scanners et gestion couleur.
- `hwinfo` : inventaire matériel.
- `djvulibre` : prise en charge de DjVu, inutilisée dans ce mémo, mais dont Papers dépend ; la suppression forcée proposée ci-dessous contourne cette dépendance.

```
sudo pacman -Rns f2fs-tools xfsprogs sane colord-sane hwinfo && sudo pacman -Rdd djvulibre
```

### Polices

- `noto-fonts-cjk` : polices chinois, japonais, coréen.
- `noto-fonts-extra` : variantes supplémentaires Noto.
- `ttf-meslo-nerd` : police Nerd Font.
- `ttf-carlito` : police de substitution métriquement compatible avec Calibri ; à supprimer si elle n'est pas utilisée.
- `ttf-opensans` : police Open Sans ; retirée de cette installation car elle n'est pas nécessaire à l'environnement GNOME utilisé ici.
- `cantarell-fonts` : police d'interface GNOME.
- `noto-fonts` et `noto-fonts-emoji`.

```fish
sudo pacman -Rns noto-fonts-cjk noto-fonts-extra ttf-meslo-nerd ttf-carlito ttf-opensans noto-fonts noto-fonts-emoji
```

Retirer également Fastfetch:

```
sudo pacman -Rdd fastfetch
```

### Détection matérielle

- `hwdetect` : outil de détection matérielle et de génération de configurations ; aucun paquet installé ne le réclame et le setup gère déjà manuellement sa configuration `mkinitcpio`.

```fish
sudo pacman -Rns hwdetect
```

### Alertes et messagerie en ligne de commande

- `s-nail` : client mail en ligne de commande ; inutile ici, car les alertes SMART par e-mail ne sont pas souhaitées et `smartd` est désactivé.

```fish
sudo pacman -Rns s-nail
```

### Formats et bibliothèques isolées

- `libopenraw` : prise en charge des images RAW ; aucun paquet installé ne le réclame et les fichiers RAW ne sont pas utilisés.
- `nlohmann-json` : bibliothèque JSON C++ ; aucun paquet installé ne le réclame. Elle peut être réinstallée si une compilation locale en a besoin.

```fish
sudo pacman -Rns libopenraw nlohmann-json
```

### Développement et compilation

- `ninja` : outil de build.
- `tesseract` : OCR.
- `tesseract-data-fra` : données OCR français.
- `tesseract-data-osd` : détection orientation/script.
- `autoconf` : génération de scripts de configuration.
- `base-devel` : métapaquet des outils de compilation Arch.
- `automake`, `bison`, `flex`, `m4`, `make`, `patch`, `pkgconf` : outils de construction et de configuration.
- `gcc` : compilateurs C/C++ ; `libisl` : bibliothèque utilisée par GCC.
- `gdb`, `gdb-common`, `source-highlight` : débogueur et outils associés.
- `fakeroot` : permet à makepkg de simuler les privilèges lors de la création de paquets.
- `debugedit` : outil de traitement des informations de débogage.
- `cpio` : outil d'archives, également dépendance optionnelle de File Roller.
- `guile` et `gc` : dépendances de construction présentes dans la transaction de suppression ; Graphviz peut utiliser les bindings Guile.
- `rust` : toolchain Rust.
- `lld` : linker LLVM.
- `llvm` : infrastructure de compilation LLVM.
- `pahole` : outil lié au debug/types noyau.
- `linux-cachyos-headers` : headers noyau pour modules externes.
- `linux-cachyos-lts-headers` : headers noyau LTS pour modules externes.
- `mesa-utils` : outils de test OpenGL/EGL.
- `cachyos-packageinstaller` : mini installeur CachyOS.
- `bash-completion`.
- `fwupd` : la fonction Fish l'installe puis le désinstalle à la volée.

La suppression de `base-devel` a été vérifiée sur cette installation : Pacman a proposé de retirer également `automake bison cpio debugedit fakeroot flex gc gcc gdb gdb-common guile libisl m4 make patch pkgconf source-highlight`, soit **345,55 Mio** pour l'ensemble de la transaction. Les avertissements concernant `cpio`, `guile` et `fakeroot` sont des dépendances optionnelles : leur retrait peut désactiver les fonctions correspondantes, sans empêcher nécessairement les applications de démarrer.

Pour ce poste, la compilation est principalement déléguée à distance. Si une compilation locale ou un paquet AUR devient nécessaire, réinstaller `base-devel` (et les dépendances spécifiques demandées par le paquet) avant de lancer `makepkg`. Pacman signale certaines dépendances optionnelles lors de la désinstallation ; un outil lancé plus tard peut aussi afficher une erreur s'il lui manque une commande ou une bibliothèque, mais le terminal ne réinstallera pas automatiquement `fakeroot` ou les autres outils.

Si tu souhaites simplement rétablir la création de paquets avec `makepkg` sans réinstaller tout le groupe `base-devel`, installe au minimum `fakeroot` :

```fish
sudo pacman -S fakeroot
```

```
sudo pacman -Rns ninja tesseract tesseract-data-fra tesseract-data-osd autoconf base-devel rust lld llvm pahole linux-cachyos-headers linux-cachyos-lts-headers mesa-utils cachyos-packageinstaller bash-completion
```

### AppImage — migration FUSE 2 vers FUSE 3

- fuse2 : **déjà supprimé de cette installation**. Ne pas le remettre dans les commandes de nettoyage. L'AppImage de LeLivreScolaire doit être testée sans ce runtime ; si elle échoue, faire adapter son runtime pour FUSE 3 avant d'envisager une réinstallation. Voir [10.2 — Puls et LeLivreScolaire](10-logiciels.md#102--puls-et-lelivrescolaire).

### Flatpak et contrôle parental

- `flatpak` : gestion d'applications Flatpak.
- `malcontent` : contrôle parental et restrictions d'usage.

Supprimer d'abord le dépôt distant Flathub, puis retirer le paquet Flatpak en ignorant volontairement le contrôle des dépendances :

```fish
flatpak remote-delete flathub
sudo pacman -Rdd flatpak
```

`-Rdd` force la suppression de `flatpak` sans vérifier les dépendances. À utiliser ici uniquement après avoir décidé de ne plus utiliser Flatpak. Retirer séparément le contrôle parental :

```fish
sudo pacman -Rns malcontent
```

### Performances, tuning et divers

- `cpupower` : réglages d'énergie et fréquence CPU.
- `bpftune-git` : tuning via eBPF.
- `kguiaddons` : composants KDE/Qt.
- `kcolorscheme` : gestion des schémas de couleurs KDE/Qt.
- `kwallet` : gestionnaire de secrets KDE.
- `nano` : éditeur terminal simple.
- `plocate` : moteur de `locate`.

```
sudo pacman -Rns cpupower bpftune-git kguiaddons kcolorscheme kwallet nano plocate
```

### OpenCL et bibliothèques 32 bits

- `opencl-mesa` : pile OpenCL Mesa, utile pour le calcul GPU/OpenCL, pas pour un usage desktop classique.
- `lib32-opencl-mesa` : version 32 bits d'OpenCL Mesa.
- `lib32-vulkan-radeon` : pile Vulkan Radeon 32 bits, utile surtout pour applis et jeux 32 bits.
- `lib32-mesa` : pile graphique Mesa 32 bits, utile surtout pour applis et jeux 32 bits.

```
sudo pacman -Rns opencl-mesa lib32-opencl-mesa lib32-vulkan-radeon lib32-mesa
```

### Orphelins : recherche puis suppression

```
pacman -Qdtq
```

```
set -l orphelins (pacman -Qdtq)
if test (count $orphelins) -gt 0
    sudo pacman -Rns $orphelins
end
```

### Paquets solitaires : recherche puis suppression

Au-delà des orphelins, certains paquets sont des dépendances que plus rien ne requiert. Les lister sans rien supprimer (`--print`) :

```
pacman -Qdq | xargs pacman -Rsu --print
```

Les dépendances suivantes ont été vérifiées et peuvent être retirées :

```
sudo pacman -Rns ufw-extras systemd-resolvconf glib2-devel dbus-units
```

- `glib2-devel` : en-têtes de développement pour GLib — inutiles sans compilateur (`gcc` non installé).
- `systemd-resolvconf` : fournisseur alternatif pour `resolv.conf` — `systemd-resolved` reste actif et `resolv.conf` est géré par NetworkManager.
- `dbus-units` : méta-paquet vide (0 octet) — le paquet `dbus-broker-units` fournit le virtuel `dbus-units` requis par systemd.
- `ufw-extras` : règles UFW pour Dropbox — `ufw` reste installé et fonctionnel.

Les dépendances Python suivantes ont été vérifiées et peuvent être retirées :

```
sudo pacman -Rddn --noconfirm python-secretstorage python-jeepney
```

- `python-secretstorage` : accès au trousseau GNOME par l'API D-Bus **Secret Service** (module Python `SecretStorage`) — installé en utilisant `SecretStorage` plutôt que **libsecret (GLib)** ; aucun paquet ne le requiert et aucune des applis vibe coded du dépôt ne l'importe (elles passent par `libsecret`).
- `python-jeepney` : implémentation Python des messages D-Bus — sa seule dépendante, `python-secretstorage`, a été retirée.

Vérification préalable effectuée (décembre 2026) : aucun `import secretstorage` ni `import jeepney` dans les applis maison (`/usr/lib/*`, `~/.local/`), les scripts (`~/bin`, `~/Projets`, `~/Gitlab`), les crons/timers, hooks pacman ou fonctions Fish ; seules des occurrences de *code généré* dans les journaux OpenCode (non exécutées). La suppression a créé des snapshots Snapper `root` (pre/post) permettant un retour en arrière.

> Note : `-Rddn` est utilisé car `python-secretstorage` était marqué « explicitement installé » (donc pas un orphelin `-Qtd`) — le `-dd` contourne la vérification des dépendances entre les deux paquets retirés ensemble.

### Bibliothèque NetworkManager (libnma)

- `libnma` : bibliothèque de dialogues NetworkManager (GTK3), installée explicitement et requise par aucun paquet. Sa suppression est sans risque ; `libnma-common` reste installé car il est requis par `libnma-gtk4` (utilisé par `gnome-shell` et `gnome-control-center`).

```fish
sudo pacman -Rns libnma
```

## 2.3 — Conserver les firmwares nécessaires

```
# Installer uniquement les firmwares nécessaires
sudo pacman -S linux-firmware-amdgpu linux-firmware-mediatek linux-firmware-cirrus

# Supprimer le méta-paquet général et les firmwares inutiles
sudo pacman -R linux-firmware linux-firmware-intel linux-firmware-atheros linux-firmware-nvidia linux-firmware-broadcom linux-firmware-realtek linux-firmware-radeon linux-firmware-other sof-firmware alsa-firmware

# Marquer les firmwares utiles comme explicitement installés pour éviter qu'ils soient considérés comme orphelins
sudo pacman -D --asexplicit linux-firmware-amdgpu linux-firmware-cirrus linux-firmware-mediatek
```

## 2.4 — Masquer les services système et utilisateur inutilisés


### Unités système

**TPM** :

```
sudo systemctl mask dev-tpmrm0.device dev-tpm0.device
sudo systemctl mask systemd-tpm2-setup-early.service systemd-tpm2-setup.service systemd-tpm2-clear.service
sudo systemctl mask tpm2.target
sudo systemctl mask systemd-pcrmachine.service systemd-pcrphase-initrd.service systemd-pcrphase-sysinit.service systemd-pcrphase.service
```

**Réseau de proximité et Bluetooth** :

```
sudo systemctl mask bolt.service
sudo systemctl mask avahi-daemon.service avahi-daemon.socket
sudo systemctl mask NetworkManager-wait-online.service
sudo systemctl mask bluetooth.service
```

**Boot et hibernation** :

```
sudo systemctl mask plymouth-quit-wait.service
sudo systemctl mask systemd-hibernate-resume.service
sudo systemctl mask systemd-vconsole-setup.service
```

**LVM** :

```
sudo systemctl mask lvm2-lvmpolld.service lvm2-monitor.service lvm2-lvmpolld.socket
```

**Outils CachyOS** :

```
sudo systemctl mask cachyos-rate-mirrors.service cachyos-rate-mirrors.timer
```

**Divers** :

```
sudo systemctl mask fwupd
sudo systemctl mask sys-kernel-tracing.mount
sudo systemctl mask flatpak-system-helper.service
sudo systemctl mask flatpak-system-helper.service
```

Après redémarrage, examiner les durées de démarrage :

```
systemd-analyze blame | grep -v '\.device$'
```

Puis lister les services activés :

```
systemctl list-unit-files --type=service --state=enabled
```

### Unités utilisateur

**GNOME Settings Daemon inutilisés** :

```
systemctl --user mask org.gnome.SettingsDaemon.A11ySettings.service
systemctl --user mask org.gnome.SettingsDaemon.PrintNotifications.service
systemctl --user mask org.gnome.SettingsDaemon.Wacom.service
systemctl --user mask org.gnome.SettingsDaemon.Smartcard.service
systemctl --user mask org.gnome.SettingsDaemon.Wwan.service
systemctl --user mask org.gnome.SettingsDaemon.Sharing.service
systemctl --user mask org.gnome.SettingsDaemon.UsbProtection.service
```

- `org.gnome.SettingsDaemon.Wwan.service` (ex-`gsd-wwan.service`, renommé par GNOME ; l'ancien nom ne masque plus rien) : gestion des modems 4G/5G intégrés. Ce portable n'en a pas.
- `org.gnome.SettingsDaemon.Sharing.service` : active/coupe le partage de fichiers, de médias et le bureau à distance selon le réseau. `gnome-user-share`, `rygel` et `gnome-remote-desktop` ont été retirés (section 2.2).
- `org.gnome.SettingsDaemon.UsbProtection.service` : protection USB sur écran verrouillé. Ne fonctionne qu'avec USBGuard, qui n'est pas installé.

**XSettings (Xwayland)** : première étape pour que Xwayland puisse se fermer quand aucune application X11 ne tourne. Seule, elle ne suffit pas : la seconde étape (script `fermer-xwayland`) et la contrepartie sont décrites dans [7.5](07-gnome-ui.md#75--fonctions-expérimentales-de-mutter-et-xwayland-au-repos) :

```fish
systemctl --user mask org.gnome.SettingsDaemon.XSettings.service
```

Pour désactiver aussi la cible de notifications d’impression, y compris après une mise à jour majeure de GNOME :

```fish
systemctl --user mask org.gnome.SettingsDaemon.PrintNotifications.target
```

**Après une mise à jour de version de GNOME :** il arrive que le service de notification d’alarme d’Evolution et son autostart réapparaissent. Pour empêcher le lancement automatique dans la session utilisateur :

```fish
mkdir -p ~/.config/autostart
printf '[Desktop Entry]\nType=Application\nHidden=true\n' > ~/.config/autostart/org.gnome.Evolution-alarm-notify.desktop
pkill -f evolution-alarm-notify
```

Le fichier `.desktop` utilisateur avec `Hidden=true` neutralise l’entrée d’autostart système correspondante ; `pkill` arrête le processus déjà lancé pour la session en cours. Ces réglages sont à réappliquer/vérifier après un changement de version de GNOME.

**Evolution** :

```
systemctl --user mask evolution-addressbook-factory.service
systemctl --user mask evolution-alarm-notify.service #désactive les notifications d'Agenda - à compléter avec suppression de l'autostart système - voir 7.12 Autostarts
```

**Arch-update** :

```
systemctl --user mask arch-update.service
systemctl --user mask arch-update.timer
systemctl --user disable arch-update-tray.service
```
Ou supprimer carrément `Arch-update`


Contrôler également la session utilisateur :

```
systemd-analyze --user blame
```

## 2.5 — Blacklister les pilotes inutilisés

Créer ou éditer le fichier de blacklist :

```fish
sudoedit /etc/modprobe.d/blacklist.conf
```

```conf
# ==============================
# et watchdog
# ==============================
blacklist iTCO_vendor_support
blacklist iTCO_wdt
blacklist wdat_wdt
blacklist intel_pmc_bxt

# ==============================
# Nvidia
# ==============================
blacklist nouveau

# ==============================
# inutiles
# ==============================
blacklist btusb
blacklist joydev

# ==============================
# Netbios
# ==============================
blacklist nf_conntrack_netbios_ns
blacklist nf_conntrack_broadcast

# ==============================
# inutilisé
# ==============================
blacklist snd_seq_dummy
blacklist snd_sof_amd_acp70
blacklist snd_sof_amd_acp63
blacklist snd_sof_amd_vangogh
blacklist snd_sof_amd_rembrandt
blacklist snd_sof_amd_renoir

# ==============================
# et périphériques anciens
# ==============================
blacklist pcspkr          # bip interne
blacklist mousedev        # souris PS/2

# ==============================
# inutile si pas de chiffrement (LUKS, WireGuard, etc.)
# ==============================
blacklist aesni_intel
blacklist polyval_clmulni
blacklist ghash_clmulni_intel
blacklist sha1_ssse3
blacklist sha512_ssse3

# ==============================
# capteurs
# ==============================
blacklist hid_sensor_als
blacklist industrialio
blacklist industrialio_triggered_buffer

# ==============================
# tty
# ==============================
blacklist serial8250
blacklist 8250_pci

# ==============================
# NPU AMD
# ==============================
blacklist amdxdna
```

Reconstruire l'initramfs pour prendre en compte la configuration embarquée :

```fish
sudo limine-mkinitcpio
```

Après redémarrage, contrôler avec :

```fish
lsmod | grep serial8250
```


## 2.6 — Conserver les journaux sur disque avec un drop-in journald

Créer le répertoire des fichiers complémentaires, puis ouvrir le nouveau fichier de configuration :

```fish
sudo mkdir -p /etc/systemd/journald.conf.d
sudo gnome-text-editor /etc/systemd/journald.conf.d/99-journald.ogu.conf
```

Coller le contenu suivant dans l’éditeur, puis enregistrer :

```ini
[Journal]

# Garder les journaux sur le disque : indispensable pour lire le démarrage précédent après un plantage
Storage=persistent
Compress=yes

# Place et durée : environ deux semaines de démarrages, 128 Mo au maximum
SystemMaxUse=128M
SystemKeepFree=1G
SystemMaxFileSize=16M
MaxRetentionSec=2week
MaxFileSec=1week
RuntimeMaxUse=16M

# Plus léger : ne pas stocker les messages de débogage (on peut les rallumer au besoin)
MaxLevelStore=info

# Un service qui inonde le journal est coupé au-delà de 2 000 messages en 30 s
RateLimitIntervalSec=30s
RateLimitBurst=2000

# Pas de copies inutiles ailleurs
ForwardToSyslog=no
ForwardToKMsg=no
ForwardToConsole=no
ForwardToWall=no

# Pas de messages d'audit du noyau dans le journal
Audit=no
```

### Vérifier la configuration

Exécuter les commandes suivantes dans l’ordre :

```fish
# 1. Le fichier est-il au bon endroit ?
ls -l /etc/systemd/journald.conf.d/

# 2. Quels fichiers sont lus, dans quel ordre, et avec quelles valeurs ?
systemd-analyze cat-config systemd/journald.conf | grep -E '^(# /|\[|[A-Z])'

# 3. Appliquer, puis vérifier que journald n’a rien refusé
sudo systemctl restart systemd-journald
journalctl -u systemd-journald -b --since '-2min' | grep -iE 'unknown|invalid|failed|ignoring'

# 4. Place occupée et nombre de démarrages conservés
journalctl --disk-usage
journalctl --list-boots | wc -l
```

Si le dernier `grep` ne retourne aucune ligne, cela signifie qu’il n’a trouvé aucun des messages d’erreur recherchés dans cette fenêtre de journal ; ce n’est pas à lui seul une preuve que chaque valeur produit l’effet attendu. Vérifier également l’espace occupé et la liste des démarrages.


## 2.7 — Désactiver les coredumps

Désactiver et masquer les unités de collecte des coredumps retenues dans le mémo :

```fish
sudo systemctl disable --now systemd-coredump.socket
sudo systemctl mask systemd-coredump
sudo systemctl mask systemd-coredump.socket
```

Ajouter la limite maximale de taille des fichiers core dans `limits.conf` si elle n'y figure pas déjà :

```fish
echo '* hard core 0' | sudo tee -a /etc/security/limits.conf
```


## 2.8 — Nettoyer les traductions et les fichiers de configuration

Le nettoyage concerne les traductions sous `/usr/share/locale` et aussi un tri de `~/.local/share`, `~/.config` et `/etc`.

### Conserver les traductions françaises et anglaises

Les fichiers placés sous `/usr/share/locale` appartiennent aux paquets installés. Une suppression manuelle n'est donc **pas permanente** : ils sont recréés lors des mises à jour.

Pacman permet d'empêcher leur réinstallation avec la directive `NoExtract` — c'est elle qui rend le nettoyage **durable**. On garde environ `fr` + `en` (~2 Mo) et on supprime ~300–500 Mo de langues inutiles.

### Configurer pacman (à faire en premier)

Éditer :

```bash
sudoedit /etc/pacman.conf
```

Dans la section `[options]`, ajouter :

```ini
# pas extraire les traductions, sauf français et anglais
NoExtract = usr/share/locale/*
NoExtract = !usr/share/locale/fr*
NoExtract = !usr/share/locale/en*
NoExtract = !usr/share/locale/locale.alias
```

**Attention : ne pas ajouter de règle `NoExtract` ciblant un fichier de traduction français précis.** Une règle supplémentaire telle que `NoExtract = usr/share/locale/fr/LC_MESSAGES/gnome-shell.mo` bloque explicitement ce fichier, même si les règles précédentes autorisent les traductions françaises. Cela peut laisser des composants GNOME partiellement en anglais après une mise à jour.

Les règles commençant par `!` réautorisent les chemins français et anglais après l'exclusion générale.

### Afficher les répertoires qui seront supprimés

```bash
sudo find /usr/share/locale \
  -mindepth 1 \
  -maxdepth 1 \
  -type d \
  ! -name 'fr*' \
  ! -name 'en*' \
  -print
```

Examiner complètement la liste avant de continuer.

### Supprimer les locales inutilisées

```bash
sudo find /usr/share/locale \
  -mindepth 1 \
  -maxdepth 1 \
  -type d \
  ! -name 'fr*' \
  ! -name 'en*' \
  -exec rm -rf -- {} +
```

### Vérifier le résultat

```bash
find /usr/share/locale \
  -mindepth 1 \
  -maxdepth 1 \
  -type d \
  -printf '%f\n' |
  sort
```

Vérifier les locales système actives :

```bash
locale
localectl status
```

### Procédure fraîche (réinstallation du système)

Sur une install neuve, après l'étape « Configurer pacman » ci-dessus :

```bash
# 1. générer fr + en
sudo sed -i 's/^#\(fr_FR.UTF-8 UTF-8\)/\1/; s/^#\(en_US.UTF-8 UTF-8\)/\1/' /etc/locale.gen
sudo locale-gen

# 2. supprimer toutes les locales sauf en*, fr*
sudo find /usr/share/locale \
  -mindepth 1 -maxdepth 1 -type d \
  ! -name 'fr*' ! -name 'en*' \
  -exec rm -rf -- {} +

# 3. forcer la langue française
sudo localectl set-locale LANG=fr_FR.UTF-8
```

Grâce au bloc `NoExtract`, les locales ne sont **pas** réinstaurées au prochain `pacman -Syu` : la suppression tient durablement.

### Restaurer en cas de problème

Pour autoriser de nouveau toutes les traductions, supprimer les lignes `NoExtract` ajoutées à `/etc/pacman.conf`, puis réinstaller les paquets concernés :

```bash
sudo pacman -S --needed $(pacman -Qoq /usr/share/locale)
```


---

[Accueil](../README.md) · [Précédent](01-installation.md) · [Suivant](03-boot-kernel.md)
