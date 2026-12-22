# 3 — Boot & kernel

[Accueil](../README.md) · [Précédent](02-system-cleanup.md) · [Suivant](04-filesystems-storage.md)

> **Dans ce chapitre :** choix Plymouth ou logo firmware, réglage du menu Limine, réduction de l'initramfs, paramètres du noyau, protection du montage de `/boot` et désactivation de la notification de redémarrage.

- [3.1 Retirer Plymouth](#31--retirer-plymouth)
- [3.2 Régler le menu Limine](#32--régler-le-menu-limine)
- [3.3 Réduire l'initramfs](#33--réduire-linitramfs)
- [3.4 Paramètres du noyau](#34--paramètres-du-noyau)
- [3.5 Limiter l'activation automatique des TTY](#35--limiter-lactivation-automatique-des-tty)
- [3.6 Sched-ext (SCX)](#36--sched-ext-scx)
- [3.7 Hook Pacman — protéger les transactions noyau si `/boot` n'est pas monté](#37--hook-pacman--protéger-les-transactions-noyau-si-boot-nest-pas-monté)
- [3.8 Hook Pacman — alerte avant la mise à jour des paquets sensibles](#38--hook-pacman--alerte-avant-la-mise-à-jour-des-paquets-sensibles)
- [3.9 TTY de secours et langue temporaire](#39--tty-de-secours-et-langue-temporaire)
- [3.10 Hook CachyOS — désactiver la notification « Reboot recommended! »](#310--hook-cachyos--désactiver-la-notification-reboot-recommended)

## 3.1 — Retirer Plymouth ou le logo firmware

CachyOS installe initialement Plymouth. Choisir son affichage de démarrage avant de finaliser les paramètres du noyau.


Éditer les deux configurations :

```fish
sudoedit /etc/mkinitcpio.conf
sudoedit /etc/default/limine
```

Retirer `plymouth` de `HOOKS` et `splash` de `KERNEL_CMDLINE[default]`. La liste principale des hooks devient :

```bash
HOOKS=(systemd autodetect microcode modconf block)
```

Conserver le complément `sd-btrfs-overlayfs` fourni séparément par Limine.

Pour le démarrage silencieux et le curseur masqué :

```text
quiet systemd.show_status=0 udev.log_level=0 loglevel=0 consoleblank=0 vt.global_cursor_default=0
```

Supprimer Plymouth puis reconstruire :

```fish
sudo pacman -Rns plymouth cachyos-plymouth-bootanimation cachyos-plymouth-theme
sudo limine-mkinitcpio
```

Dans `/boot/limine.conf`, saisir `firmware_logo: yes` pour afficher le logo firmware.

Après reconstruction réussie, redémarrer puis vérifier les arguments appliqués :

```fish
systemctl reboot
```

```fish
cat /proc/cmdline
```

`splash` ne doit plus apparaître.

Une alternative consistant à conserver Plymouth (thème CachyOS personnalisé) est documentée dans les [archives](archives.md#conserver-plymouth-alternative-non-retenue).

## 3.2 — Régler le menu Limine

Éditer la configuration du menu :

```fish
sudoedit /boot/limine.conf
```

```ini
timeout: 0.1
quiet: yes
firmware_logo: yes
mouse: no
```

Le délai visé est de **0,1 seconde**. Utiliser les touches fléchées pendant le démarrage pour tenter de faire apparaître le menu ; vérifier ce comportement avec la version de Limine installée avant de compter dessus pour accéder aux entrées de secours.

La gestion du nombre de snapshots et leur restauration sont regroupées dans [Btrfs et snapshots](04-filesystems-storage.md#42--configurer-et-restaurer-les-snapshots-limine).

## 3.3 — Réduire l'initramfs

Sauvegarder puis éditer la configuration :

```fish
sudo cp -a /etc/mkinitcpio.conf /etc/mkinitcpio.conf.before-initramfs-tuning
sudoedit /etc/mkinitcpio.conf
```

Modifier les rubriques correspondantes :

```bash
MODULES=(btrfs)
HOOKS=(systemd autodetect microcode modconf kms block)
COMPRESSION="lz4"
COMPRESSION_OPTIONS=(-1)
# MODULES_DECOMPRESS="no"
```

`amdgpu` est embarqué dans l'initramfs **via le hook standard `kms`** (et plus dans `MODULES`) pour gagner ~0,6 s : le GPU s'initialisait juste avant GDM, qui attendait qu'il soit prêt pour s'afficher. Avec ce hook, `[drm] Initialized amdgpu` passe de 3,98 s à **2,34 s** et le démarrage total d'environ 10,24 s à **9,64 s**. En contrepartie, l'initramfs passe d'environ 26 Mo à **60 Mo**.

> **Note :** pendant les essais, `systemd-boot-random-seed.service` a été masqué. Ce service ne sert que à systemd-boot : Limine ne lit jamais ce fichier. Le réactiver si besoin avec :
>
> ```fish
> sudo systemctl unmask systemd-boot-random-seed.service
> ```

Conserver le complément fourni par Limine dans `/etc/mkinitcpio.conf.d/10-limine-snapper-sync.conf` :

```bash
HOOKS+=(sd-btrfs-overlayfs)
```

Reconstruire avec l'intégration Limine :

```fish
sudo limine-mkinitcpio
```

## 3.4 — Paramètres du noyau

### Ligne de paramètres retenue

Éditer les options Linux de Limine :

```fish
sudoedit /etc/default/limine
```

Compléter la ligne existante (qui contient déjà `root=UUID=…` écrit à l'installation) avec :

```ini
KERNEL_CMDLINE[default]+="init_on_alloc=0 page_alloc.shuffle=0 drm_kms_helper.poll=0 systemd.tpm2_wait=false cryptomgr.notests efi=disable_early_pci_dma nowatchdog no_timer_check noresume zswap.enabled=0 systemd.show_status=0 quiet 8250.nr_uarts=0 amd_iommu=off vt.global_cursor_default=0 consoleblank=0 udev.log_level=0 loglevel=0 systemd.watchdog_sec=0 rootflags=subvol=/@,noatime,commit=60,noacl,compress=zstd:1 SYSTEMD_DEFAULT_MOUNT_RATE_LIMIT_BURST=1000"
```

**Puis gérer les options de la racine dès l'initramfs.** Si utilisation de l'option `rootflags` comme flag kernel, alors masquage de `systemd-remount-fs.service` et commentaire de la ligne `/` dans `/etc/fstab`. Ajouter `rw` pour monter la racine directement en lecture-écriture, sinon elle reste en lecture seule une fois le service masqué.

```fish
sudo systemctl mask systemd-remount-fs.service
sudoedit /etc/fstab
```

Commenter la ligne de la racine :

```ini
#UUID=e181248c-3cce-4428-bdc4-b6efd715c470 /              btrfs   subvol=/@,defaults,noatime,commit=60,noacl,compress=zstd:1 0 0
```

Reconstruire l'initramfs et actualiser les entrées Limine :

```fish
sudo limine-mkinitcpio
```

Examiner les paramètres reçus et les messages du noyau :

```fish
cat /proc/cmdline
sudo dmesg
```

**Démarrage silencieux :**

```text
console=tty1 systemd.show_status=0 quiet udev.log_level=0 loglevel=0 consoleblank=0 systemd.watchdog_sec=0 vt.global_cursor_default=0
```

**Matériel et vérifications :**

```text
nowatchdog no_timer_check 8250.nr_uarts=0 initcall_blacklist=__initstub__kmod_tpm_crb__490_935_crb_acpi_driver_init6,__initstub__kmod_tpm_tis__499_430_init_tis6 clearcpuid=rdseed
```

**Désactivation du TPM (−1,4 s) :** le pilote `tpm_crb`, compilé dans le noyau, attendait la réponse du fTPM AMD pendant ~1,24 s (période silencieuse du noyau entre `ACPI: battery` et `Disabling hwrng`). La ligne `initcall_blacklist=…` ci-dessus bloque l'initialisation des deux pilotes TPM et réduit le délai avant l'écran de connexion (~6 s → **~3,9 s**). Les nombres (`490_935`, `499_430`) peuvent changer d'une version du noyau à l'autre.

La fonction fish **`tpm-check`** (voir [Ressources/Logiciels/Fish/functions/tpm-check.fish](../Ressources/Logiciels/Fish/functions/tpm-check.fish)) récupère les nouveaux noms si `/dev/tpm0` réapparaît, affiche la modification à faire, sauvegarde `/etc/default/limine`, applique le changement après confirmation et propose de lancer `sudo limine-mkinitcpio`. Le hook Pacman de la section [3.8](#38--hook-pacman--alerte-avant-la-mise-à-jour-des-paquets-sensibles) rappelle de la lancer à chaque mise à jour d'un noyau.

Une **entrée d'autostart** (`TPM verif.desktop`, voir [Ressources/Scripts/autostart/TPM verif.desktop](../Ressources/Scripts/autostart/TPM%20verif.desktop)) prévient au démarrage de session si le TPM est revenu après une erreur : elle attend 15 s, puis, si `/dev/tpm0` existe, affiche une notification urgente « TPM réactivé » rappelant de lancer `tpm-check` dans un terminal puis de redémarrer. Elle se copie dans `~/.config/autostart/` :

```fish
cp "Ressources/Scripts/autostart/TPM verif.desktop" ~/.config/autostart/
```

**Sécurité et cryptographie :**

```text
cryptomgr.notests random.trust_cpu=on efi=disable_early_pci_dma
```

**Stockage et systèmes de fichiers :**

```text
noresume zswap.enabled=0 nvme_core.default_ps_max_latency_us=5500
```

**Autres réglages :**

```text
amd_iommu=off
```

`amd_iommu=off` désactive l'IOMMU AMD. Il est **nécessaire à la veille profonde (suspend-to-RAM) sur ce portable** : faute d'option de protection DMA dans le BIOS, laisser l'IOMMU actif empêche l'entrée en veille profonde.

**Pauses de montage (−0,6 s) :** `SYSTEMD_DEFAULT_MOUNT_RATE_LIMIT_BURST=1000` relève la limite de 5 événements par seconde que systemd s'impose sur les montages : sans elle, tous les montages restaient bloqués 1 s dans l'initramfs, puis 1 s de plus dans le système. À laisser en fin de ligne.

## 3.5 — Limiter l'activation automatique des TTY

Éditer la configuration de logind :

```fish
sudoedit /etc/systemd/logind.conf
```

Dans la section `[Login]`, régler :

```ini
NAutoVTs=1
```

## 3.6 — Sched-ext (SCX)

Synchronisation du scheduler sched-ext (SCX) avec TuneD et les profils d'énergie, traités dans [Optimisations & performance](05-performance-tuning.md#51--coordonner-tuned-les-profils-énergétiques-et-scx).

## 3.7 — Hook Pacman : protéger les transactions noyau si `/boot` n'est pas monté

Sur cette installation, `/boot` contient l'ESP utilisée par Limine. Une transaction qui installe, met à jour ou supprime un noyau alors que `/boot` n'est pas monté peut modifier les fichiers du système sans actualiser l'ESP. Le hook Pacman ci-dessous refuse la transaction si le point de montage manque.

Créer le hook avec **Bash** (et non en collant la commande dans une session Fish) :

```bash
sudo mkdir -p /etc/pacman.d/hooks
sudo tee /etc/pacman.d/hooks/00-boot-mounted.hook <<'EOF'
[Trigger]
Operation = Install
Operation = Upgrade
Operation = Remove
Type = Path
Target = usr/lib/modules/*/vmlinuz

[Action]
Description = Vérification que /boot est monté...
When = PreTransaction
Exec = /usr/bin/sh -c 'mountpoint -q /boot || { echo "ERREUR : /boot n’est pas monté, transaction annulée." >&2; echo "Monte-le : sudo mount /boot   puis relance la mise à jour." >&2; echo "(Si un noyau a déjà été installé sans /boot : réinstalle-le, puis sudo limine-update.)" >&2; exit 1; }'
AbortOnFail
EOF
```

Le hook vérifie le montage de `/boot` avant une transaction correspondante et affiche un message d'erreur si le point de montage est absent. Si un noyau a déjà été installé alors que l'ESP n'était pas montée, le message conseille de réinstaller le noyau concerné puis d'exécuter `sudo limine-update`.

Le déclencheur de type chemin `usr/lib/modules/*/vmlinuz` doit correspondre aux fichiers touchés par les paquets noyau de cette installation. Si le chemin ne correspond pas, le hook risque de ne pas se déclencher : vérifier ce point avec les paquets installés. Le hook est une protection supplémentaire, pas un substitut à la vérification du montage de `/boot`.

Le lanceur de mise à jour (Pamac) vérifie aussi `/boot` avant la mise à jour, puis exécute les mises à jour standard (pacman) et AUR (pamac). Son installation est documentée dans [Shell & terminal](12-shell-terminal.md#123--pamac-et-le-lanceur-de-mise-à-jour).


## 3.8 — Hook Pacman : alerte avant la mise à jour des paquets sensibles

Le paquet ZIP [`hook-alerte-pacman.zip`](../Ressources/Scripts/hook-alerte-pacman.zip) contient trois fichiers : le hook Pacman, le script d'alerte et `installer.sh`.

Cette alerte est informative : lors d'une transaction de mise à jour (`Upgrade`) touchant `tuned`, les paquets correspondant à `tuned-*`, les noyaux `linux-cachyos*` ou `linux-lts*`, Pacman appelle le script avant la transaction. Celui-ci affiche un avertissement coloré, signale les paquets concernés et tente d'afficher leurs versions installée et disponible. Il ne bloque pas la mise à jour. Le hook fourni ne surveille pas Limine. Lors d'une mise à jour d'un noyau, le script **rappelle de lancer `tpm-check`** ([3.4](#34--paramètres-du-noyau)) pour vérifier que le TPM reste désactivé, dont les noms d'initcall peuvent changer.

### Installation

Télécharger puis extraire l'archive. Depuis le dossier `hook` extrait, lancer :

```bash
bash installer.sh
```

Le script installe le programme dans `/usr/local/bin/alerte-paquets-sensibles` et le hook dans `/etc/pacman.d/hooks/90-alerte-paquets-sensibles.hook`. Il lance ensuite un essai d'affichage avec `tuned` et `linux-cachyos` ; cet essai ne déclenche pas de transaction Pacman.

**À noter :** le contenu a été ajouté au dépôt, mais son installation et son déclenchement sur cette machine n'ont pas été testés ici.


## 3.9 — TTY de secours et langue temporaire

### Ouvrir un terminal de secours depuis GNOME

Si GNOME ne répond plus correctement ou si un terminal texte est nécessaire, essayer :

- **Ctrl + Alt + F4** : raccourci confirmé fonctionnel sur cette configuration.
- Si nécessaire, essayer aussi **Ctrl + Alt + F3**, **F5** ou **F6**.
- Pour revenir à la session graphique, essayer **Ctrl + Alt + F1** ou **Ctrl + Alt + F2** : le numéro dépend de la façon dont la session graphique et les TTY sont lancés.

Une fois sur un TTY, se connecter avec son identifiant et son mot de passe. L’absence de demande de connexion sur un autre TTY ne signifie pas nécessairement que le raccourci clavier est bloqué : le service `getty` peut ne pas y être lancé.

### Passer temporairement les messages en français

Dans le shell du TTY ou dans un chroot, si la locale française est déjà installée, exécuter :

```bash
export LANG=fr_FR.UTF-8
export LANGUAGE=fr_FR:fr
export LC_ALL=fr_FR.UTF-8
```

Ces variables ne modifient que le shell courant et les programmes lancés depuis celui-ci. Elles ne changent pas la configuration permanente. Pour ne définir la langue que pour une seule commande, préfixer celle-ci par les variables, par exemple :

```bash
LANG=fr_FR.UTF-8 LANGUAGE=fr_FR:fr LC_ALL=fr_FR.UTF-8 pacman -Syu
```

Vérifier au besoin que la locale existe :

```bash
locale -a
```

Si `fr_FR.UTF-8` n'apparaît pas dans la liste, ces variables ne suffiront pas : la locale doit être disponible dans le système concerné. Dans un chroot, cela concerne le système du chroot lui-même. Ne pas confondre ce réglage temporaire avec la configuration permanente de `/etc/locale.conf`.

## 3.10 — Hook CachyOS : désactiver la notification « Reboot recommended! »

Après la mise à jour d'un noyau ou d'autres paquets sensibles, le paquet `cachyos-hooks` envoie la notification « **CachyOS Update — Reboot recommended!** » avec le message « Reboot is recommended due to the upgrade of core system package(s). ». Sur cette installation, elle fait doublon avec la notification en français du script [`update-system.sh`](12-shell-terminal.md#123--pamac-et-le-lanceur-de-mise-à-jour) : la désactiver n'enlève aucune information.

Le hook est fourni par `cachyos-hooks` (taille négligeable, aucun démon) :

- `/usr/share/libalpm/hooks/cachyos-reboot-required.hook` — se déclenche en fin de transaction (`Upgrade`) pour les paquets listés : noyaux (`linux-cachyos*`, `linux-lts`…), microcode, `linux-firmware`, pilotes `nvidia*`, `mesa`, `systemd*`, `wayland`, `mkinitcpio*`…
- `/usr/share/libalpm/scripts/cachyos-reboot-required` — évite les redémarrages inutiles : il ne notifie que si la cible mise à jour est réellement en cours d'utilisation (noyau actif, pilote correspondant, système de fichiers monté), puis affiche le message sur le terminal et envoie la notification de bureau.

Le reste de `cachyos-hooks` est conservé : identification CachyOS de `/etc/os-release` et de `lsb-release`, régénération de l'initramfs (`update-initramfs`). Seule la notification de redémarrage est supprimée.

### Supprimer le hook déjà installé

```bash
sudo rm /usr/share/libalpm/hooks/cachyos-reboot-required.hook /usr/share/libalpm/scripts/cachyos-reboot-required
```

### Empêcher son retour

Sans précaution, `cachyos-hooks` réinstallerait ces deux fichiers à sa prochaine mise à jour. Les exclure avec `NoExtract` dans la section `[options]` de `/etc/pacman.conf` (en conservant les règles existantes) :

```ini
NoExtract = usr/share/libalpm/hooks/cachyos-reboot-required.hook
NoExtract = usr/share/libalpm/scripts/cachyos-reboot-required
```

### Vérification

```fish
grep -c cachyos-reboot-required /etc/pacman.conf
```

Doit afficher `2`, et `ls /usr/share/libalpm/hooks/cachyos-reboot-required.hook` ne doit rien trouver. Si des fichiers réapparaissent après une mise à jour de `cachyos-hooks`, c'est qu'une règle `NoExtract` manque : re-supprimer les fichiers et vérifier `/etc/pacman.conf`.

### Revenir en arrière

Retirer les deux lignes `NoExtract` de `/etc/pacman.conf` : les fichiers sont restaurés automatiquement à la prochaine mise à jour de `cachyos-hooks`.

---

[Accueil](../README.md) · [Précédent](02-system-cleanup.md) · [Suivant](04-filesystems-storage.md)
