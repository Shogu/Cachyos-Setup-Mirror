# Trieur automatique de Téléchargements

Le script `trieur` range ce qui arrive dans `~/Téléchargements`. Il est
déclenché par l'unité systemd utilisateur `Trieur.path`, **et par Grabber** à la
fin de chaque téléchargement :

| Fichier | Unité | Rôle |
| --- | --- | --- |
| `trieur` | — | Le script (logique de tri) |
| `Trieur.path` | `path` | Déclencheur « à chaud » |
| `Trieur.service` | `service` | Le travail lui-même (oneshot) |

- `Trieur.path` surveille `~/Téléchargements`. Dès qu'un fichier y est posé ou
  modifié, il déclenche `Trieur.service`.
- `Trieur.service` exécute le script immédiatement. L'unité tolère les rafales
  de démarrage (`StartLimitIntervalSec=15s`, `StartLimitBurst=100`) pour éviter
  qu'un pic de téléchargements simultanés ne la passe en `failed`
  (`start-limit-hit`).
- **Grabber** déclenche `Trieur.service` (`systemctl --user start --no-block
  Trieur.service`) dès qu'un téléchargement se termine, par JDownloader **et**
  par yt-dlp. Si le trieur n'est pas installé, cette demande est sans effet
  (aucune erreur affichée).
- Enfin, le script se **relance lui-même** 30 s plus tard si une vidéo était
  encore **en cours d'écriture** (détectée par la fonction `busy`, cf. plus bas).
  Une seule relance en attente à la fois (unit `trieur-relance`).

## Partage du travail avec Grabber

Grabber télécharge ses vidéos dans son propre dossier caché `~/.grabber_downloads`,
au **dossier personnel** (hors de `~/Téléchargements`). Depuis la **0.21.0**, il
l'y range directement ; avant, il vivait dans `~/Téléchargements/.grabber_downloads`.
Le trieur ne touche jamais à ce territoire — y prendre un fichier, c'est le
prendre pendant l'écriture. La musique téléchargée par Grabber va dans
`~/Téléchargements/Audio`.

Le trieur s'occupe de tout ce qui arrive dans `~/Téléchargements` par un autre
chemin (extensions navigateur, copies à la main) : il sort les vidéos vers
`~/Vidéos`, sous leur vrai nom, et trie le reste par type.

## Installation

```bash
install -Dm755 trieur "$HOME/.local/bin/trieur"
install -Dm644 Trieur.path Trieur.service -t "$HOME/.config/systemd/user"

systemctl --user daemon-reload
systemctl --user enable --now Trieur.path
```

Installer aussi Grabber (voir `docs/11`) pour que chaque téléchargement
déclenche le tri.

## Contenu du tri

1. **Vidéos** (mp4, mkv, avi, mov, flv, wmv, mpeg, mpg, webm, m4v, ogv) : toute
   vidéo terminée **dans `~/Téléchargements`, à n'importe quelle profondeur**,
   part vers `~/Vidéos`, sous son vrai nom. Est écarté `~/Téléchargements/Audio`
   (la musique de Grabber). Le trieur ignore aussi, par prudence, le chemin
   historique `~/Téléchargements/.grabber_downloads` : vide depuis la bascule
   vers `~/.grabber_downloads`, il reste exclu le temps que la 0.19/0.20 laisse
   des fichiers pas encore masqués traîner dans l'ancien dossier. Le chemin de
   `~/Vidéos` vient de `xdg-user-dir VIDEOS` (le nom suit la langue de la session).
2. **Le reste, à la racine de `~/Téléchargements` seulement**, trié par type :
   Archives, Archives (paquets/AppImage), ISOs, Documents, Code, Pictures,
   Audio.

Tous les fichiers sont numérotés `nom (2).ext` si le nom est déjà pris : rien
n'est jamais écrasé.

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
