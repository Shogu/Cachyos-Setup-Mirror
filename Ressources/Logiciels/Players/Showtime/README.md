# Showtime — correctifs locaux du lecteur GNOME

Ce dossier conserve les **correctifs locaux** du lecteur vidéo GNOME **Showtime** (GTK4 / libadwaita, écrit en Python). Ils ne modifient ni la version du paquet ni son comportement de base de façon destructrice :

- un correctif **comportement clavier** (sauts proportionnels + suppression du fichier en cours) ;
- un correctif **chargement automatique des sous-titres externes** (SRT) ;
- un correctif **fenêtre unique** (ouvrir une nouvelle vidéo réutilise la fenêtre ouverte au lieu d’en empiler une deuxième).

Contenu du dossier :

| Fichier | Rôle |
| --- | --- |
| `window.py` | Fichier `window.py` **complet corrigé** (clavier + SRT + réarm auto-play), aligné sur la **version actuellement installée**. C’est la référence pour un `mv` / `cp` de réinstallation. |
| `main.py` | Fichier `main.py` **complet corrigé** (fenêtre unique), aligné sur la **version actuellement installée**. |
| `patch_showtime.py` | Script de **ré-injection des correctifs** (sous-titres + clavier + fenêtre unique) — additif, idempotent, basé sur la version neuve du paquet. |
| `README.md` | Ce mode d’emploi. |

---

## 1. Correctif — comportement clavier

- **← / →** : saut d’environ **1 %** de la durée totale de la vidéo (minimum 5 s).
- **↑ / ↓** : saut d’environ **5 %** de la durée totale de la vidéo (minimum 30 s).
- **Maj + ← / →** : saut fixe de **10 s** pour l’ajustement fin.
- **Supr** : déplace la vidéo en cours vers la **corbeille** (après confirmation).
- **Volume** : déplacé sur `Ctrl + ↑ / ↓` (les flèches ↑/↓ servent aux sauts de 5 %).

Les sauts sont calculés par proportion de la durée du média (avec un minimum en secondes), pour s’adapter aux vidéos courtes comme aux longues.

**Supr** ne fonctionne que sur les **fichiers locaux** : ouvre un dialogue « Déplacer vers la corbeille ? » ; le fichier part à la corbeille (récupérable) et Showtime se ferme. Un fichier distant (réseau) affiche « uniquement les fichiers locaux ».

---

## 2. Correctif — sous-titres automatiques (SRT)

Par défaut, Showtime **n’affiche pas** les fichiers `.srt` externes dans son menu : il faut passer par le bouton **« Ajouter un fichier de sous-titres… »** → le sous-titre ne redevient visible qu’à la lecture.

Le correctif fait que, **à l’ouverture d’une vidéo**, Showtime cherche à côté d’elle un fichier de sous-titres nommé exactement :

1. `video.fr.srt` (prioritaire) — c’est ce que produisent par exemple des sous-titres français générés à côté des vidéos ;
2. `video.srt` (repli, mode « sidecar » classique).

dès qu’il en trouve un, il le **charge automatiquement**, sans passer par le menu ni le bouton. La détection suit le nom / chemin de la vidéo réellement ouverte (symlink résolu).

Mécanique : dans `play_video()`, la méthode `_try_auto_subtitles(uri)` branche le fichier trouvé via `self.play.props.suburi` — exactement le même mécanisme interne que « Ajouter un fichier de sous-titres », donc aucune autre modification que le chargement.

---

## 3. Correctif — fenêtre unique (main.py + window.py)

Par défaut, Showtime ouvre une **nouvelle fenêtre pour chaque vidéo** : double-cliquer une 2ᵉ vidéo pendant qu’une autre est ouverte empile une 2ᵉ fenêtre (c’est le comportement d’usine de la version 50, renforcé par `--new-window` dans le fichier `.desktop`).

Le correctif change ce comportement :

- **ouvrir une nouvelle vidéo réutilise la fenêtre déjà ouverte** : la vidéo courante est remplacée dans la même fenêtre, qui **démarre directement en lecture** (comme une fenêtre neuve, y compris la proposition de reprise si une position a été mémorisée) ;
- une seule fenêtre reste ouverte, au même endroit / même taille ;
- l’action **« Nouvelle fenêtre »** (Ctrl+N, clic droit sur l’icône → Nouvelle fenêtre) **continue de créer une vraie nouvelle fenêtre**, volontairement.

Mécanique (deux points, logiquement complémentaires) :

- dans `main.py`, `do_activate()` **réutilise la fenêtre visible existante** (`active_window`) au lieu d’en créer toujours une nouvelle, sauf si l’action « Nouvelle fenêtre » a été demandée (`_force_new_window`) ;
- dans `window.py`, `play_video()` **réarme le connecteur `source-setup`** (`_pipeline_connection.connect(self.pipeline)`) avant de changer l’URI : ce connecteur est one-shot dans Showtime (il actionne le démarrage automatique de la lecture), donc sans ce réarm une 2ᵉ vidéo ouverte dans la même fenêtre resterait **en pause**.

---

## 4. Installation — from scratch / fresh reinstall

Le plus simple est de poser les fichiers **complets corrigés** :

```fish
pkexec cp "Ressources/Logiciels/Players/Showtime/window.py" (pacman -Ql showtime | string match -r '\S+/widgets/window\.py$')
pkexec cp "Ressources/Logiciels/Players/Showtime/main.py"    (pacman -Ql showtime | string match -r '\S+/main\.py$')
```

Ces commandes remplacent les fichiers installés par le paquet par les versions corrigées courantes.

---

## 5. Mise à jour — REPRODUIRE le correctif après une maj de Showtime

Après `sudo pacman -Syu`, le paquet **réécrit** `window.py` **et** `main.py` et **efface les correctifs**.

> ⚠️ **Ne jamais poser les anciens fichiers entiers** sur les nouveaux : les fichiers de ce dossier reflètent la version installée aujourd’hui ; une maj fait évoluer l’API / les connecteurs / les actions. Régresser tout le fichier casse le lancement de Showtime. **Ré-injecter uniquement les correctifs** sur les fichiers neufs.

### 5.1 Ré-injection automatique des correctifs (script unique)

Un **seul script** ré-applique tout (sous-titres **+** clavier **+** fenêtre unique, sur `window.py` **et** `main.py`) :

```fish
pkexec python3 "Ressources/Logiciels/Players/Showtime/patch_showtime.py"
```

Il fonctionne en **transformations ciblées ancrées** sur les fichiers d’origine :
- il prend pour base la **version NEUVE du paquet** (extraite de `/var/cache/pacman/pkg/showtime-*.pkg.tar.zst` s’il y est, sinon les fichiers installés), donc il n’utilise jamais d’anciens fichiers écrasés ;
- pour chacune des transformations, il vérifie que l’**ancrage** existe **une seule fois** ; sinon il **s’arrête proprement** (version trop différente) sans rien écrire ;
- il ignore chaque transformation déjà présente (**idempotent**) — relançable sans risque ;
- il **sauvegarde les originaux** `window.py` → `window.py.pre-ogu.bak` et `main.py` → `main.py.pre-ogu.bak` (une seule fois chacun) avant la première application ;
- le résultat obtenu est **strictement identique** aux fichiers corrigés de référence (vérifiable par `diff`, cf. §7).

`pkexec` ouvre le dialogue d’autorisation graphique (pas de mot de passe à taper dans le terminal de l’agent).

### 5.2 Si le script refuse (ancrage absent)

Cela signifie que la nouvelle version de Showtime a déplacé/renommé l’un des points d’ancrage (`self.play.props.uri = uri`, `def teardown_playback`, `def _create_actions`, `backwards`/`forwards`, `do_activate`, l’action `new-window`, volume…). Dans ce cas :
1. regarde **quel ancrage échoue** (le script l’indique) ;
2. ouvre le fichier neuf pour localiser le point équivalent et **recaler la transformation concernée** dans `patch_showtime.py` ;
3. teste le script sur une copie (`cp`), vérifie avec `diff` + `python3 -m py_compile`, puis applique ;
4. **actualise ce dossier** (voir §7) pour qu’il reste aligné.

---

## 6. Vérification

```fish
grep -n "_try_auto_subtitles"     /usr/lib/python3.14/site-packages/showtime/widgets/window.py
grep -n "_seek_by_percent\|_delete_current_video" /usr/lib/python3.14/site-packages/showtime/widgets/window.py
grep -n "réarm auto-play"         /usr/lib/python3.14/site-packages/showtime/widgets/window.py
grep -n "_open_new_window"        /usr/lib/python3.14/site-packages/showtime/main.py
```

- la 1ʳᵉ retrouve le **chargement automatique des sous-titres** ;
- la 2ᵉ retrouve le **correctif clavier** ;
- la 3ᵉ retrouve le **réarm de l’auto-play** (fenêtre unique) ;
- la 4ᵉ retrouve le **correctif fenêtre unique** côté `main.py`.

Si le chemin diffère, retrouve les chemins fournis par le paquet :

```fish
pacman -Ql showtime | string match -r '\S+/widgets/window\.py$|\S+/main\.py$'
```

---

## 7. Maintenance / mise au propre de ce dossier

- **Trace de la version** : `window.py` et `main.py` doivent rester **identiques aux fichiers installés + corrigés**. Après une maj, une fois les correctifs ré-appliqués et testés, rafraîchis-les. Attention au sens de la copie — c’est le fichier **installé neuf + correctifs** qui repart vers le dépôt :
  ```fish
  cp (pacman -Ql showtime | string match -r '\S+/widgets/window\.py$') "Ressources/Logiciels/Players/Showtime/window.py"
  cp (pacman -Ql showtime | string match -r '\S+/main\.py$')          "Ressources/Logiciels/Players/Showtime/main.py"
  ```
- **Sauvegardes locales** : `patch_showtime.py` conserve les originaux sous `*.pre-ogu.bak` à côté des fichiers système — ils n’ont pas vocation à être versionnés.
- **Ne pas commiter** le `__pycache__`.
