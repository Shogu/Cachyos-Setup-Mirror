# Dactylo

Dactylo est un traitement de texte GNOME qui ouvre et enregistre les fichiers Word (docx) et LibreOffice (odt). C'est la version personnelle (en français) d'un fork personnel, dérivé du moteur documentaire **WordCraft**. Cette version ajoute :

- l'interface et le correcteur d'orthographe **en français** ;
- la **barre d'outils en haut**, allégée (sans le bouton de style « Normal » ni barre de défilement) ;
- **zoom à 125 %** à chaque ouverture, et **texte justifié** dans les nouveaux documents ;
- l'**icône machine à écrire** ;
- la **page reste blanche** même avec le thème sombre ;
- une **règle toujours visible**, aux couleurs de GNOME ;
- les **images insérées sont déplaçables** tout de suite (habillage Carré) ;
- la **lecture du texte d'une image** : après avoir inséré une image, cliquez sur « Ajouter son texte »
  dans le message qui apparaît (Ctrl+Z pour l'enlever) ;
- un bouton **Ouvrir** en haut, à côté d'Annuler : clic pour ouvrir un document, flèche pour un nouvel onglet ;
- le **zoom dans la barre d'outils** (loupe −, valeur, loupe +), et une **recherche** dans « Personnaliser la barre d'outils » ;
- **ouvrir un PDF** : son texte arrive dans un document modifiable (lu par OCR si c'est un scan), une page par page ;
- le **livret de séquence** (menu principal) : plusieurs documents réunis en un PDF, avec page de garde, sommaire et numéros de page ;
- un outil **Frise chronologique** (zone Insérer de la barre) : dates et événements dessinés en image, modifiable par clic droit → « Modifier la frise… » ;
- le bouton **Bordures** encadre les paragraphes sélectionnés en un clic (un second clic enlève le cadre) ;
- un outil **Mise en page** dans la barre d'outils (papier, **orientation paysage**, marges) ;
- les **PDF sont allégés** automatiquement (exports et livrets) : photos recompressées, texte toujours net ;
- **Exporter → Enregistrer en DOCX et PDF** : enregistre le document et crée le PDF à côté, du même nom.

## Installer

    sudo pacman -U dactylo-*.pkg.tar.zst

Pour lire le texte des images et des PDF : `sudo pacman -S --needed poppler poppler-glib tesseract tesseract-data-fra`.

## Réglages utiles

Menu principal → Préférences → Nouveaux documents :
langue (Français), police, dossier des modèles (Ctrl+H pour voir les dossiers cachés comme `.Modèles`).

Export PDF seul : menu principal → Exporter….

## Nouveautés (versions 14 et 15)

- Barre d'outils en îlots nommés : Caractères, Paragraphe, Insérer, Page.
- Double clic sur le titre (ou sur l'onglet) pour nommer le document.
- Correcteur toujours en français, quelle que soit la langue marquée dans le fichier.
- Barre d'outils centrée, noms des îlots plus lisibles ; zoom en pastille flottante en bas à droite.
- Appli renommée Dactylo (à propos et fenêtres), page toujours claire.

## Version 1.0.0 : paquet « dactylo »

Le paquet et la commande s'appellent désormais `dactylo`. Il remplace l'ancien Dactylo (Rust/letters-core, 0.21.3) et l'ancien paquet `leaf` :

    sudo pacman -U dactylo-1.0.0-2-x86_64.pkg.tar.zst

## Version 1.0.0-2

- L'outil Police affiche le nom de la police du texte, écrit dans cette police.
