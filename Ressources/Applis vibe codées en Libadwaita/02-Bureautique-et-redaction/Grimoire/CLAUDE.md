# Grimoire

Éditeur **Markdown** local pour GNOME : dossier épinglé avec navigation en sous-dossiers, sommaire cliquable, modes Code / Scindé / Rendu, recherche-remplacement, insertion de blocs de code (`fish` par défaut, `python`, `systemd`, Sans langage), zoom 70–200 %.

`readme_grimoire.md` contient l'historique des décisions : le lire avant de modifier. Paquet `grimoire-ogu` (actuel `0.3.1-2`, x86_64 mais Python pur), commande `grimoire`, app id `io.github.shogu.Grimoire`, licence MIT.

## Technique

- **Python / PyGObject**, GTK4, libadwaita ≥ 1.8, GtkSourceView 5, **WebKitGTK 6.0** (rendu), python-markdown, Pygments, Bleach.
- Installé : `usr/share/grimoire/grimoire.py` (UI, ~1900 lignes), `main.py` (lanceur, `grimoire.py` importé et mis en cache), `core.py` (documents, I/O, titres, rendu, filtrage HTML), `lists.py` (listes Markdown et cases à cocher, sans GTK), `notes.py` (opérations notes/dossiers partagées avec le widget), `search.py` (fournisseur de recherche GNOME) ; lanceur `usr/bin/grimoire`, schéma GSettings `io.github.shogu.Grimoire.gschema.xml`.
- **Sources fournies** : `grimoire-ogu-0.3.1-2-sources.tar.gz` contient `main.py`, `grimoire.py`, `core.py`, `lists.py`, `notes.py`, `search.py`, le `PKGBUILD` et `data/`. La révision `0.3.1-2` poursuit la lignée de `0.3.0-11` (WebKit chargé à la demande, lanceur `main.py` mis en cache, export PDF réparé toutes langues, version « À propos » à jour). Le paquet peut aussi être extrait avec `tar --zstd -xf <paquet> -C <cible>`.
- Le patch `grimoire-0.3.0-2-onglets-sans-barre.patch` (barre d'onglets bornée à la largeur de la fenêtre, défilement horizontal) est supprimé du dépôt : déjà intégré au paquet, il a été retiré en même temps que la mise à jour vers `0.3.1-2`. Ne pas le réappliquer.

## Décisions à respecter

- **Pas d'autosauvegarde** (retirée explicitement), enregistrement manuel uniquement, dialogue Enregistrer / Ne pas enregistrer / Annuler.
- **Pas d'export HTML/PDF**, pas de fonction Git/GitLab (retirée en 0.1.6).
- Écriture atomique conservant permissions, BOM, CRLF ; pas d'écrasement si le fichier a changé sur disque.
- Rendu : JavaScript désactivé, HTML filtré, images distantes bloquées.
- Au renommage d'une note, le premier `# H1` n'est réécrit que s'il est identique à l'ancien nom (fonction `retitle()` dans `core.py`) : un titre écrit à la main est préservé.
