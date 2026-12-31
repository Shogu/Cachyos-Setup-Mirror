# Leaf 0.1.0.beta.1-9 (version perso)

Traitement de texte GNOME en Rust, GTK4/libadwaita, basé sur **Leaf** de
[frandavid100/leaf](https://github.com/frandavid100/leaf) (GPL-3.0), dont le
moteur documentaire est **WordCraft**. Il ouvre et enregistre les fichiers
Word (docx) et LibreOffice (odt).

Cette version personnelle n'apporte **aucune modification au moteur
WordCraft** (seul l'hôte GTK `src/gnome/*` est touché) et ajoute :

## Fonctions

- **Interface et correcteur d'orthographe en français** (catalogue gettext
  `leaf`, langue du système en anglais, espagnol et français).
- **Barre d'outils en haut**, allégée (sans le bouton de style « Normal » ni
  barre de défilement).
- **Zoom à 125 %** à chaque ouverture et **texte justifié** pour les nouveaux
  documents.
- **Icône machine à écrire** (celle de Dactylo, redessinée).
- **Page toujours claire**, même en thème sombre.
- **Règle toujours visible**, aux couleurs de GNOME (pas de recouvrement du
  texte).
- **Lecture du texte d'une image** (OCR Tesseract français) : après insertion
  d'une image, bouton « Ajouter son texte » ; Ctrl+Z pour l'enlever.
- Bouton **Nouvel onglet** en haut, à côté d'Annuler.
- **Ouvrir un PDF** : son texte arrive dans un document modifiable (lu par OCR
  si c'est un scan), une page par page.
- **Livret de séquence** (menu principal) : plusieurs documents réunis en un
  PDF, avec page de garde, sommaire et numéros de page.
- Outil **Frise chronologique** (zone Insérer) : dates et événements dessinés
  en image, modifiable par clic droit → « Modifier la frise… ».
- Bouton **Bordures** : encadre les paragraphes sélectionnés en un clic (un
  second clic enlève le cadre).
- Outil **Mise en page** dans la barre d'outils (papier, orientation paysage,
  marges).
- **Exporter → Enregistrer en DOCX et PDF** : enregistre le document et crée,
  à côté, le PDF du même nom.

## Formats

- DOCX, ODT : ouverture, modification et enregistrement.
- PDF : ouverture (texte repris, OCR si scan), en une page par page.
- Exports : DOCX, PDF (bouton dédié ou menu `Exporter…`), HTML, Markdown,
  texte brut, RTF, etc.

## Installer

Depuis ce dossier :

```fish
sudo pacman -U ./leaf-0.1.0.beta.1-9-x86_64.pkg.tar.zst
```

Dépendances déclarées (PKGINFO) : `gtk4 libadwaita pango cairo gdk-pixbuf2
graphene glib2`. Optionnelles : `tesseract` + `tesseract-data-fra` (lire le
texte des images et des PDF en français), `poppler` + `poppler-glib` (ouvrir
les PDF, livret de séquence).

```
sudo pacman -S --needed poppler poppler-glib tesseract tesseract-data-fra
```

La commande est `leaf` ; l'application s'appelle **Leaf**. App id
`io.github.frandavid100.leaf`.

## Réglages utiles

Menu principal → Préférences → Nouveaux documents : langue (Français), police,
dossier des modèles (Ctrl+H pour voir les dossiers cachés comme `.Modèles`).

Export PDF seul : menu principal → Exporter….

## Compiler et enregistrer la version perso

Mémo technique complète dans `MEMO-TECHNIQUE.md` (arborescence d'empaquetage,
liste de contrôle pour reporter les changements sur un nouveau Leaf).
L'archive `leaf-ogu-docs.zip` contient README, MEMO, `leaf-ogu.patch`
(branche `barre-en-haut`), le catalogue `fr.po` et les icônes `icone-leaf*.svg`.

```sh
cargo build --release --features gui --bin wordcraft-gnome
```

→ binaire `target/release/wordcraft-gnome` (renommé `leaf` pour l'empaquetage).
Profil release : thin LTO + codegen-units=1 (≈15-25 min à froid). Dépendances
système de build : `gtk4 libadwaita`.

## Licence

GPL-3.0-or-later (Leaf / WordCraft).
