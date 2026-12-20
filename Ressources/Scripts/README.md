# Trieur automatique de Téléchargements

Le script `trieur` range automatiquement ce qui arrive dans `~/Téléchargements`.
Il est déclenché par les unités systemd utilisateur fournies dans ce dossier,
**et par Grabber** à la fin de chaque téléchargement :

| Fichier | Unités | Rôle |
| --- | --- | --- |
| `trieur` | — | Le script (logique de tri) |
| `Trieur.path` | `path` | Déclencheur « à chaud » |
| `Trieur.service` | `service` | Le travail lui-même (oneshot) |

- `Trieur.path` surveille `~/Téléchargements` **et** `~/Téléchargements/VDH`.
  Dès qu'un fichier y est posé ou modifié, il déclenche `Trieur.service`.
- `Trieur.service` exécute le script immédiatement (plus aucun `sleep` au
  démarrage ; les fichiers en cours d'écriture sont gérés par la fonction
  `busy`, cf. plus bas). L'unité tolère les rafales de démarrage
  (`StartLimitIntervalSec=15s`, `StartLimitBurst=100`) pour éviter qu'un pic
  de téléchargements simultanés ne la passe en `failed` (`start-limit-hit`).
- **Grabber ≥ 0.16.2** déclenche `Trieur.service` (`systemctl --user start --no-block
  Trieur.service`) dès qu'un téléchargement se termine, par JDownloader **et**
  par yt-dlp. Si le trieur n'est pas installé, cette demande est sans effet
  (aucune erreur affichée). Cela remplace l'ancien `Trieur.timer` (filet de
  sécurité périodique toutes les 2 minutes), qui est **retiré**.
- Enfin, le script se **relance lui-même** 30 s plus tard si une vidéo était
  encore **en cours d'écriture** (détectée par la fonction `busy`, cf. plus bas).
  Une seule relance en attente à la fois (unit `trieur-relance`).

## Comment une vidéo JDownloader est rangée sans le timer

Autrefois, un `Trieur.timer` repassait toutes les 2 minutes pour rattraper les
vidéos tombées dans un **sous-dossier de paquet créé par JDownloader** (`.path`
ne voit que la racine et VDH), et les paquets dont Grabber n'avait pas pu choisir
le dossier de destination.

Ce besoin est désormais couvert par **Grabber 0.16.2**, qui lance `Trieur.service`
à la fin de chaque téléchargement — même quand le fichier atterrit dans un
sous-dossier. Le timer n'est donc plus nécessaire et a été supprimé.

## Installation

```bash
install -Dm755 trieur "$HOME/.local/bin/trieur"
install -Dm644 Trieur.path Trieur.service -t "$HOME/.config/systemd/user"

systemctl --user daemon-reload
systemctl --user enable --now Trieur.path
```

Installer aussi Grabber ≥ 0.16.2 (voir `docs/11`) pour que chaque téléchargement
déclenche le tri — c'est le remplaçant du timer.

## Suppression de l'ancien timer (migration)

Si l'ancien `Trieur.timer` est encore présent :

```fish
systemctl --user disable --now Trieur.timer
rm ~/.config/systemd/user/Trieur.timer
systemctl --user daemon-reload
```

## Contenu du tri

- **Racine de `~/Téléchargements`** : tri par type (Archives, Audio, Code,
  Documents, Pictures, ISOs, Paquets Arch/AppImage/deb/rpm).
- **Vidéos** (mp4, mkv, avi, mov, flv, wmv, mpeg, mpg, webm, m4v, ogv) : toute
  vidéo terminée dans `~/Téléchargements` part vers `~/.local/share/.media-index`
  avec un point devant le nom (`.Film.mp4`), dossier-cache hors de `~/Vidéos`.
- **Destination** : `~/.local/share/.media-index` (variable `DEV` en tête du
  script) ; l'ancien `~/Vidéos/.DEV` y est déplacé une fois à la main.

## Comment le script décide-t-il qu'une vidéo est finie ?

L'heure de modification d'un fichier ne dit rien de son achèvement : un
téléchargement lent reste en cours bien après une minute, alors qu'un petit
fichier est complet en deux secondes. La fonction `busy` (`trieur`) décide donc
à partir d'indices fiables :

1. un fichier compagnon de téléchargement est présent (`<nom>.part`,
   `<nom>.ytdl`, `<nom>.crdownload`) ;
2. sinon, un processus le tient encore ouvert — détecté par `lsof` (préféré) ou
   `fuser` ;
3. sans `lsof` ni `fuser` : on laisse une minute aux fichiers tout frais, puis
   on compare deux tailles à une seconde d'intervalle (une taille qui change = un
   écrivain actif).

Une vidéo jugée `busy` est laissée en place, et **une relance est programmée
30 s plus tard** seulement pour elle.

## Gestion & vérification

```fish
systemctl --user status Trieur.path
systemctl --user list-timers trieur-relance --no-pager
journalctl --user -u Trieur.service
```

États attendus : `Trieur.path` `active (waiting)`. La relance `trieur-relance`
n'apparaît que lorsqu'une vidéo en cours d'écriture l'a demandée.

Voir aussi la doc détaillée : [`docs/09-nautilus-workflow.md`](../../docs/09-nautilus-workflow.md#95--trieur-automatique-de-téléchargements).
