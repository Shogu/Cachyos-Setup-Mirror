# Polaroid — nouveautés 51.2 → 51.6

Polaroid est un fork de Loupe (GNOME 51, Rust, GTK4/libadwaita). C'est une visionneuse d'images avec un éditeur d'annotations, pensé pour les captures d'écran.

---

## Éditeur d'annotations

### Nouveaux outils (51.2)

| Outil | Rôle |
|---|---|
| **Surligneur** | Trait large et transparent par-dessus le texte. |
| **Flou** | Masque une zone : pixellisation par défaut, ou flou. L'effet est appliqué à l'image avant les autres annotations. |
| **Gomme** | Supprime les annotations qu'elle touche. Ctrl+Z les fait revenir. |

Les outils existants restent disponibles : recadrage, sélection, texte, flèche, cercle, rectangle, trait et main levée.

### Options selon l'outil (51.2)

Le panneau n'affiche que les options utiles à l'outil choisi, ou à l'annotation sélectionnée :

- **Remplir la forme** : rectangle et cercle ;
- **Fond derrière le texte** : texte. Sans fond, les lettres sont dessinées en couleur avec un contour, pour rester lisibles ;
- **Pixelliser** : flou ;
- **Épaisseur du trait** : outils de tracé ;
- **Taille du texte** : texte.

Les couleurs sont masquées pour le flou et la gomme.

### Touche Maj (51.3)

Garder **Maj** enfoncée pendant le tracé donne :

- des traits et flèches horizontaux, verticaux ou à 45° ;
- des carrés au lieu de rectangles ;
- des cercles parfaits ;
- des zones floutées carrées.

Un rappel s'affiche sous les options de ces outils. La touche figure aussi dans la fenêtre des raccourcis (Ctrl+?).

---

## Préférences (51.2)

Menu principal → **Préférences**, ou **Ctrl+,**

**Valeurs par défaut** (prises en compte à la prochaine ouverture de l'éditeur)

- Couleur
- Outil sélectionné à l'ouverture
- Taille selon l'image : l'épaisseur et la taille du texte sont calculées d'après la taille de l'image. Si tu désactives cette option, ce sont l'**épaisseur du trait** et la **taille du texte** choisies juste en dessous qui s'appliquent.
- Police du texte
- Fond derrière le texte
- Remplir les formes
- Pixelliser

**Outils**

- Un interrupteur par outil pour l'afficher ou le masquer dans l'éditeur (le changement est immédiat). Le recadrage et la sélection restent toujours affichés.

---

## Bouton « Modifier l'image »

- **51.2** : nouvelle icône, une image avec un crayon. L'icône de recadrage reste réservée à l'outil de recadrage.
- **51.4** : le bouton est **masqué** pour les formats que glycin ne sait pas réécrire (SVG…). Il apparaît dès que l'image affichée est modifiable (PNG, JPEG…).

---

## Copie de sauvegarde des originaux (51.3)

Avant de remplacer une image, Polaroid en garde une copie dans :

```
~/.cache/polaroid/originals/
```

- Chaque copie est **conservée 72 heures** (au lieu de 7 jours avant la 51.3).
- Les copies trop anciennes sont supprimées à chaque remplacement **et** à chaque lancement de Polaroid.
- Pour tout vider à la main : `rm ~/.cache/polaroid/originals/*`

---

## Export SVG → PNG (51.5)

Menu principal → **Exporter en PNG…**, ou **Ctrl+Maj+E**. La commande n'est proposée que pour les SVG.

1. **Taille** : 256 · 512 · 1024 · 2048 px, ou une valeur libre de 16 à 16 384 px. La valeur porte sur le côté le plus long, et les dimensions exactes s'affichent sous le champ.
2. **Fond transparent** (activé par défaut) ; désactivé, l'image est mise sur fond blanc.
3. **Exporter** : le sélecteur de fichiers GNOME s'ouvre dans le dossier du SVG, avec le nom `nom.png` déjà rempli.
4. Le PNG est enregistré **et copié dans le presse-papier**. Un message le confirme, avec un bouton **Ouvrir**.

Le SVG est redessiné à la taille demandée (rendu glycin/librsvg) : l'image reste nette même en très grand.

---

## Copier le texte de l'image (51.6)

Bouton **Copier le texte** dans la barre de titre, raccourci **Ctrl+Maj+C**. Tesseract (français et anglais) lit l'image affichée en arrière-plan, le texte est copié dans le presse-papiers et un message indique le nombre de mots reconnus.

Les lignes d'un texte suivi sont recollées en paragraphes, sans les coupures de mots ; le code, les listes et les menus gardent leurs retours à la ligne. Nouvelles dépendances : `tesseract`, `tesseract-data-fra`, `tesseract-data-eng`.

---

## Installation et mise à jour

```
sudo pacman -U polaroid-51.6.0-1-x86_64.pkg.tar.zst
pkill -x polaroid   # ferme l'ancienne version restée en mémoire
pacman -Q polaroid  # doit afficher 51.6.0-1
```

Les sources et le PKGBUILD sont dans `sources_POLAROID-51.6.0.tar.xz`.
