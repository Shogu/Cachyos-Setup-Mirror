# Trieur automatique de Téléchargements

Le script `trieur` range automatiquement ce qui arrive dans `~/Téléchargements`.
Il est déclenché par trois unités systemd utilisateur, fournies dans ce même
dossier :

| Fichier | Unités | Rôle |
| --- | --- | --- |
| `trieur` | — | Le script (logique de tri) |
| `Trieur.path` | `path` | Déclenche‑teur « à chaud » |
| `Trieur.service` | `service` | Le travail lui‑même (oneshot) |
| `Trieur.timer` | `timer` | Filet de sécurité périodique |

- `Trieur.path` surveille `~/Téléchargements` **et** `~/Téléchargements/VDH`.
  Dès qu'un fichier y est posé ou modifié, il déclenche `Trieur.service`.
- `Trieur.service` attend **2 secondes** puis exécute le script.
- `Trieur.timer` repasse toutes les **15 minutes** pour rattraper les cas qui
  échappent à `.path` : les vidéos tombées dans un sous‑dossier de paquet créé
  par JDownloader (`.path` ne voit que la racine et VDH), ou un paquet où
  Grabber n'a pas pu choisir le dossier de destination.

## À quoi sert Trieur.timer — et si on le retire

`Trieur.timer` est volontairement un **filet de sécurité** : sans lui, les
vidéos qui ne passent ni par la racine de `Téléchargements` ni par `VDH`
resteraient définitivement dans leur sous‑dossier et ne seraient jamais rangées.
Pour le cas nominal (Grabber envoie dans `VDH`), `.path` suffit.

**Si on le retire** (désactivation/`disable` de `Trieur.timer`) : le tri
continue pour la racine et `VDH` ; seuls les cas « sous‑dossier JDownloader »
et « dossier non choisi » ne sont plus rattrapés.

**Coût** : négligeable. Entre deux exécutions le timer est inactif (aucun
process). Toutes les 15 minutes il lance le script, qui se termine en quelques
millisecondes s'il n'y a rien à trier. Le script est protégé par un verrou
(`flock`) : si `.path` et le timer se croisent, un seul effectue le tri.

## Installation

```bash
install -Dm755 trieur "$HOME/.local/bin/trieur"
install -Dm644 Trieur.path Trieur.service Trieur.timer -t "$HOME/.config/systemd/user"

systemctl --user daemon-reload
systemctl --user enable --now Trieur.path Trieur.timer
```

## Contenu du tri

- **Racine de `~/Téléchargements`** : tri par type (Archives, Audio, Code,
  Documents, Pictures, ISOs, Paquets Arch/AppImage/deb/rpm).
- **Vidéos** (mp4, mkv, avi, mov, flv, wmv, mpeg, mpg, webm, m4v, ogv) : toute
  vidéo terminée dans `~/Téléchargements` part vers `~/.local/share/.media-index`
  avec un point devant le nom (`.Film.mp4`), dossier‑cache hors de `~/Vidéos`.
- **Destination** : `~/.local/share/.media-index` (variable `DEV` en tête du
  script) ; l'ancien `~/Vidéos/.DEV` y est déplacé une fois à la main.

## Gestion & vérification

```fish
systemctl --user status Trieur.path Trieur.timer
systemctl --user list-timers Trieur.timer --no-pager
journalctl --user -u Trieur.service
```

États attendus : `Trieur.path` `active (waiting)`, `Trieur.timer`
`active (waiting)` (idle entre deux déclenchements).

Voir aussi la doc détaillée : [`docs/09-nautilus-workflow.md`](../../docs/09-nautilus-workflow.md#95--trieur-automatique-de-téléchargements).
