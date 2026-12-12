# 5 — Optimisations & performance

[Accueil](../README.md) · [Précédent](04-filesystems-storage.md) · [Suivant](06-network.md)

> **Dans ce chapitre :** coordination TuneD/sched-ext, Ananicy-cpp (contournement `ananicy-cpp-ogu`), ADIOS, split lock et compilation optimisée znver4.

> ⚠️ **Avertissement** : certaines optimisations de ce chapitre réduisent la stabilité ou la sécurité par défaut du système (modification de fichiers de paquets sous `/usr/lib`, désactivation de mitigations noyau comme le split lock, etc.).

- [5.1 Coordonner TuneD, les profils énergétiques et SCX](#51--coordonner-tuned-les-profils-énergétiques-et-scx)
- [5.3 Ananicy-cpp : contournement du plantage du paquet officiel](#53--ananicy-cpp--contournement-du-plantage-du-paquet-officiel)
- [5.4 Désactiver le Split Lock](#54--désactiver-le-split-lock)
- [5.5 Sélectionner ADIOS avec udev et TuneD](#55--sélectionner-adios-avec-udev-et-tuned)
- [5.6 Configurer makepkg pour znver4](#56--configurer-makepkg-pour-znver4)

## 5.1 — Coordonner TuneD, les profils énergétiques et SCX

### Installer TuneD et son interface PPD

Remplacer power-profiles-daemon par les paquets TuneD CachyOS :

```fish
sudo pacman -Syu tuned-cachy tuned-cachy-ppd
```

Redémarrer après installation :

```fish
systemctl reboot
```

### Associer les profils aux schedulers

Ne pas éditer les profils installés sous `/usr/lib/tuned/profiles` : `tuned-cachy` les réécrit à chaque mise à jour (et livre notamment `cachyos-common` avec `elevator=kyber`, voir [5.5](#55--sélectionner-adios-avec-udev-et-tuned)). Utiliser des **copies locales** sous `/etc/tuned/profiles`, qui priment sur `/usr/lib` et survivent aux mises à jour.

**Mapping retenu** (le mode GNOME choisit le profil TuneD via tuned-ppd, le plugin `[scx]` choisit le scheduler et son mode) :

| Mode GNOME | Profil TuneD | Scheduler | Flag réel appliqué |
|---|---|---|---|
| Économie d'énergie | `cachyos-powersave` | `scx_cosmos`, `mode=powersave` | `scx_cosmos -m powersave` |
| Équilibré | `cachyos-desktop` (secteur) et `cachyos-balanced-battery` (batterie) | `scx_bpfland`, `mode=auto` | `scx_bpfland` (auto) |
| Performances | `cachyos-gaming` | `scx_lavd`, `mode=gaming` | `scx_lavd --performance` |

Créer les copies locales complètes (le `cachyos-common` compris, nécessaire pour ADIOS) :

```fish
sudo mkdir -p /etc/tuned/profiles
for p in cachyos-gaming cachyos-desktop cachyos-balanced-battery cachyos-powersave cachyos-common
    sudo cp -r /usr/lib/tuned/profiles/$p /etc/tuned/profiles/
end
```

Régler ensuite la section `[scx]` de chaque copie locale :

- **Économie d'énergie** — `cachyos-powersave` : `scx_cosmos` en mode `powersave` (retenu pour sa consommation mesurée plus basse en repos, charge légère et vidéo ; `scx_lavd` en powersave garde la meilleure réactivité mais paie un surcoût de ~0,5 W au repos — le choix : autonomie contre fluidité)

```ini
[scx]
scheduler=scx_cosmos
mode=powersave
```

- **Équilibré** — `cachyos-desktop` et `cachyos-balanced-battery` : `scx_bpfland` en mode `auto`

```ini
[scx]
scheduler=scx_bpfland
mode=auto
```

- **Performances** — `cachyos-gaming` : `scx_lavd` en mode `gaming` (c'est aussi le mode `--performance` de lavd)

```ini
[scx]
scheduler=scx_lavd
mode=gaming
```


Changer de profil avec le bouton GNOME (ou `powerprofilesctl set <mode>`), puis vérifier :

```fish
scxctl get
```

Résultats attendus selon le mode GNOME :

- **Économie d'énergie** : `running Cosmos in PowerSave mode` (`scx_cosmos -m powersave`)
- **Équilibré** : `running Bpfland in Auto mode` (`scx_bpfland`, mode auto)
- **Performances** : `running Lavd in Gaming mode` (`scx_lavd --performance`)

Ou utiliser la fonction personnelle du fichier Fish :

```fish
scx
```

Une alternative consistant à utiliser LAVD en mode automatique avec `--autopower` pour son adaptation énergétique ou à désactiver SCX et repasser sur EEVDF est documentée dans les archives : [LAVD automatique](archives.md#utiliser-lavd-en-mode-automatique) et [EEVDF sans SCX](archives.md#utiliser-eevdf-sans-scx-alternative-non-retenue).

Les rôles sont distincts : [Power Total](08-gnome-extensions.md#89--power-total) demande le profil selon secteur/batterie ou les applications, TuneD applique le profil et son EPP, puis le plugin SCX choisit le scheduler. Power Total remplace Auto Power Profile et Power Switching Manager dans ce setup ; désactiver ces deux anciennes extensions lors de la migration. Elle utilise l’interface PPD du service existant et ne configure pas directement TuneD ou SCX. Voir [installation et réglages](11-applications-vibe-coded.md#1120--power-total).

### Conserver le boost CPU AMD avec TuneD / tuned-ppd

Sur CachyOS, le profil `cachyos-powersave` peut désactiver le boost CPU via :

```ini
boost=0
```

L’objectif ici est de conserver le profil d’économie d’énergie, mais de réautoriser le boost AMD.

## 1. Modifier le profil TuneD

Ouvrir la copie locale (voir plus haut : la copie a été créée depuis la version déjà éditée, `boost=1` y est donc déjà présent ; après restauration du paquet, la valeur vierge est `boost=0`) :

```fish
sudo nano /etc/tuned/profiles/cachyos-powersave/tuned.conf
```

Dans la section :

```ini
[cpu]
governor=conservative|powersave
energy_perf_bias=powersave|power
energy_performance_preference=power
boost=0
```

remplacer uniquement :

```ini
boost=0
```

par :

```ini
boost=1
```

La section doit donc devenir :

```ini
[cpu]
governor=conservative|powersave
energy_perf_bias=powersave|power
energy_performance_preference=power
boost=1
```

Dans `nano` :

- `Ctrl+O` pour enregistrer
- `Entrée` pour confirmer
- `Ctrl+X` pour quitter

## 2. Redémarrer TuneD et tuned-ppd

```fish
sudo systemctl restart tuned tuned-ppd
```

Puis vérifier qu’ils sont bien actifs :

```fish
systemctl --no-pager --full status tuned tuned-ppd
```

## 3. Contrôler que le boost est bien réactivé

```fish
for p in /sys/devices/system/cpu/cpufreq/policy*
    echo (basename $p) \
        "boost="(cat $p/boost 2>/dev/null) \
        "max="(cat $p/scaling_max_freq 2>/dev/null) \
        "amd_max="(cat $p/amd_pstate_max_freq 2>/dev/null) \
        "epp="(cat $p/energy_performance_preference 2>/dev/null)
end
```

Résultat attendu :

- `boost=1`
- `max` doit correspondre à `amd_max`
- `epp=power` peut rester présent sur le profil d’économie d’énergie

Exemple :

```text
policy0 boost=1 max=5090910 amd_max=5090910 epp=power
policy1 boost=1 max=3506494 amd_max=3506494 epp=power
```

## 4. Vérification rapide après une mise à jour

Une mise à jour du paquet TuneD/CachyOS peut écraser les profils dans `/usr/lib` ; la copie locale, elle, survit. Pour vérifier rapidement que le boost est conservé (copie locale) :

```fish
grep -n '^boost=' /etc/tuned/profiles/cachyos-powersave/tuned.conf
```

La valeur attendue est :

```text
boost=1
```

(`/usr/lib` contient la valeur vierge `boost=0`, sans effet : la copie locale de `/etc/tuned/profiles` prime.)

## 5.3 — Ananicy-cpp : contournement du plantage du paquet officiel

> **Contournement, pas une amélioration.** Le paquet CachyOS `ananicy-cpp` 1.2.0 plante sur cette machine (`SEGV` juste après « Doing a full scan »). Il est remplacé par le paquet maison **`ananicy-cpp-ogu`**, qui contient un binaire **plus ancien** (1.1.1.r17.g7fb9ed, compilé sans BPF). Il faut revenir au paquet officiel dès qu’une version de celui-ci démarre sans planter.

Le paquet, sa recette et la documentation complète (symptômes, hypothèse sur la cause, retour au paquet officiel) se trouvent dans [Ressources/Logiciels/Ananicy-cpp-ogu](../Ressources/Logiciels/Ananicy-cpp-ogu/README.md).

### Installation du contournement

Les règles restent celles de `cachyos-ananicy-rules`.

```fish
sudo pacman -S --needed cachyos-ananicy-rules
sudo systemctl disable --now ananicy-cpp
sudo pacman -Rdd ananicy-cpp
sudo pacman -U "Ressources/Logiciels/Ananicy-cpp-ogu/ananicy-cpp-ogu-1.1.1.r17.g7fb9ed-1-x86_64.pkg.tar.zst"
sudo rm -f /dev/shm/AnanicyCppMutex
sudo systemctl enable --now ananicy-cpp
```

Si une ancienne installation `make install` existe dans `/usr/local`, la supprimer, car son unité l’emporte sur celle du paquet :

```fish
sudo rm -f /usr/local/bin/ananicy-cpp /usr/local/lib/systemd/system/ananicy-cpp.service
sudo systemctl daemon-reload
```

### Vérification

```fish
systemctl show ananicy-cpp -p FragmentPath -p ActiveState -p NRestarts   # /usr/lib/systemd/system/…, active, 0
journalctl -u ananicy-cpp -b | grep 'Worker initialized'                  # nombre de règles chargées
```

**Piège à connaître :** après un plantage, ananicy-cpp laisse le verrou `/dev/shm/AnanicyCppMutex`. Toutes les relances suivantes échouent alors avec `Ananicy Cpp is already running!`. Supprimer ce fichier avant de relancer le service.

Le remplacement du lien ci-dessous n'est envisagé que si le journal affiche **Cgroups are not available on this platform (or are not enabled)**, après vérification de `/etc/mtab` :

```fish
ls -l /etc/mtab
```

```fish
# de dépannage conditionnelle du mémo
sudo ln -sf /proc/self/mounts /etc/mtab
sudo systemctl restart ananicy-cpp

# du fonctionnement avec Vivaldi
ps -eo pid,ni,policy,cls,pri,comm | grep vivaldi
# version complète :
ps -eo pid,ni,cgroup:50,comm | grep vivaldi

# cas d'échec, contrôler les règles installées et les journaux avant de relancer le service
```

### Historique : compilation du binaire (février 2026)

Le binaire de `ananicy-cpp-ogu` vient de cette compilation depuis les sources, installée à l’origine dans `/usr/local` avec `make install`. Elle a été faite à la suite du même plantage du paquet natif. Ce mode d’installation est **remplacé par le paquet** : pacman suit désormais les fichiers, et une mise à jour ne peut plus remettre la version qui plante. Commandes conservées pour mémoire. **Ne pas les relancer telles quelles** : le nettoyage supprime `/etc/ananicy.d`, donc les règles de `cachyos-ananicy-rules`.

```fish
# de build
sudo pacman -Syu --noconfirm base-devel cmake nlohmann-json spdlog fmt gcc make git

# de l'installation précédente, au cas où
sudo systemctl stop ananicy-cpp || true
sudo rm -f /usr/local/bin/ananicy-cpp /usr/local/lib/systemd/system/ananicy-cpp.service
sudo rm -rf /usr/local/share/ananicy-cpp /etc/ananicy-cpp.conf /etc/ananicy.d /var/lib/ananicy-cpp
sudo systemctl daemon-reload
rm -rf ~/ananicy-cpp
```

Cloner le projet et compiler :

```fish
cd ~
git clone https://gitlab.com/ananicy-cpp/ananicy-cpp.git
cd ananicy-cpp
mkdir -p build
cd build
cmake .. -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=/usr/local -DUSE_EXTERNAL_SPDLOG=ON -DUSE_EXTERNAL_JSON=ON -DUSE_EXTERNAL_FMTLIB=ON
make -j$(nproc)
sudo make install

# du service
sudo systemctl daemon-reload
sudo systemctl enable --now ananicy-cpp
```

## 5.4 — Désactiver le Split Lock

```fish
sudoedit /etc/sysctl.d/99-splitlock.conf
```

```ini
kernel.split_lock_mitigate=0
```

Puis recharger :

```fish
sudo sysctl --system
```

## 5.5 — Sélectionner ADIOS avec udev et TuneD

En lieu et place de Kyber, créer ou éditer la règle udev :

```fish
sudoedit /etc/udev/rules.d/99-adios.rules
```

Y saisir :

```udev
# HDD
ACTION=="add|change", KERNEL=="sd[a-z]*", ATTR{queue/rotational}=="1", \
    ATTR{queue/scheduler}="bfq"

# SSD
ACTION=="add|change", KERNEL=="sd[a-z]*|mmcblk[0-9]*", ATTR{queue/rotational}=="0", \
    ATTR{queue/scheduler}="adios"

# SSD
ACTION=="add|change", KERNEL=="nvme[0-9]*", ATTR{queue/rotational}=="0", \
    ATTR{queue/scheduler}="adios"
```

Recharger les règles et déclencher leur application :

```fish
sudo udevadm control --reload-rules
sudo udevadm trigger
```

TuneD peut rétablir Kyber après l'application de la règle udev : le paquet `tuned-cachy` livre `cachyos-common` avec `elevator=kyber` dans `[disk-nvme]`, et réécrit `/usr/lib/tuned/profiles` à chaque mise à jour. L'alignement durable passe par la copie locale (créée dans [5.1](#51--coordonner-tuned-les-profils-énergétiques-et-scx)), qui prime sur `/usr/lib` :

```fish
sudoedit /etc/tuned/profiles/cachyos-common/tuned.conf
```

Dans la section disque NVMe, régler :

```ini
[disk-nvme]
elevator=adios
```

La copie locale survit aux mises à jour de TuneD ; `/usr/lib/tuned/profiles` est laissé à l'état vierge du paquet et n'est plus édité. Sur cette machine, la règle udev réellement en place est réduite à la ligne NVMe (`nvme[0-9]n1`) ; le bloc complet ci-dessus s'applique au cas général.

Contrôler les ordonnanceurs proposés et celui entre crochets, actuellement actif :

```fish
cat /sys/block/nvme0n1/queue/scheduler
```


## 5.6 — Configurer makepkg pour znver4

Éditer la configuration de makepkg :

```fish
sudoedit /etc/makepkg.conf
```

Dans `CFLAGS` :

```
CFLAGS="-march=znver4 -mtune=znver4 -pipe -fno-plt -fexceptions \
        -Wp,-D_FORTIFY_SOURCE=3 -Wformat -Werror=format-security \
        -fstack-clash-protection -fcf-protection"
```

---

[Accueil](../README.md) · [Précédent](04-filesystems-storage.md) · [Suivant](06-network.md)
