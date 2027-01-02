## 0.12.2

- Fichiers cachés masqués à chaque ouverture de Fichiers, même s'ils étaient affichés (Ctrl+H) à la fermeture. Fermer la dernière fenêtre suffit, même si Nautilus reste lancé en arrière-plan. Les fenêtres « Ouvrir » / « Enregistrer » des applis GTK 4 partagent ce réglage et repartent masquées aussi.
- Interrupteur « Fichiers cachés masqués à l'ouverture » dans Préférences › Outils › Navigation.

## 0.12.1

- Arborescence de la barre latérale : la ligne du dossier ouvert est en surbrillance, du même gris qu'un favori sélectionné. Si ce dossier est replié, rien n'est mis en évidence et rien ne se déplie tout seul, comme dans Nautilus.

## 0.12.0

- **Arborescence dans la barre latérale.** Une flèche à droite du Dossier personnel, des favoris (`/` compris) et des disques déplie leurs sous-dossiers, sur plusieurs niveaux ; dossiers cachés exclus. Pas de flèche sur Favoris (fichiers étoilés), Réseau ni Corbeille.
  - Un clic sur le nom ouvre le dossier, comme avant ; clic du milieu ou Ctrl+clic : nouvel onglet.
  - Des fichiers lâchés sur un sous-dossier y vont, par les opérations de Nautilus (progression, conflits, annulation) : déplacés sur le même disque, copiés sinon.
  - Ce qui est déplié le reste jusqu'à la fermeture de Nautilus, et suit les sous-dossiers créés, renommés ou supprimés.
  - Interrupteur « Arborescence dans la barre latérale » dans Préférences › Outils › Navigation.

## 0.11.6

- La liste des dossiers se ferme tout de suite au clic ailleurs (vue, barre latérale, autre fenêtre), comme les popovers de GTK, sans délai.

## 0.11.5

- La liste des dossiers récents et fréquents s'ouvre au clic dans le champ de recherche (même s'il avait déjà le focus), au bouton de recherche et à Ctrl+F.
- Le panneau des filtres ne la rouvre plus en se fermant.

## 0.11.4

- La liste des dossiers récents et fréquents se ferme 350 ms après que le champ de recherche a perdu le focus (un clic dans le vide, par exemple), comme les Quick Settings ; revenir dans le champ avant la fin du délai la garde ouverte.
- Fermer le panneau des filtres d'un clic dans le vide ne rouvre plus la liste.

## 0.11.2

- La liste des dossiers récents et fréquents sous le champ de recherche fait au plus 420 px de large, même dans une grande fenêtre ; les chemins trop longs sont coupés au milieu.

## 0.11.1

- Préférences : icônes des onglets « Général » (celle de Fichiers) et « Outils » (une boîte à outils dessinée pour l'extension).

## 0.11.0

- **Page « Outils » dans les Préférences de Nautilus** (Ctrl+,) : un interrupteur par fonction, tout activé par défaut.
  - Terminal intégré : terminal sous les fichiers, suivi du dossier du terminal, profil Ptyxis, raccourcis clavier (sous-page).
  - Navigation : vue scindée, dossiers récents et fréquents, icônes des favoris.
  - Recherche : filtres en tuiles, bouton des filtres dans la barre de chemin, bouton « Informations de recherche » masqué.
  - Menu contextuel : Ptyxis, OpenCode, administrateur, copier le chemin, déplacer/copier vers l'autre panneau, retrait de « Courriel » et « Extraire ici ».
  - Propriétés : onglet « Paquet ».
- Effet immédiat (boutons masqués, terminal ou vue scindée refermés), sauf les filtres en tuiles : nouveaux onglets et fenêtres.
- L'ancienne fenêtre « Préférences du terminal » est remplacée : son entrée dans le menu du terminal ouvre cette page.
- **Liste des dossiers récents et fréquents** à la largeur du champ de recherche ; les chemins longs sont coupés au milieu, le chemin complet s'affiche au survol.

## 0.10.9

- Le bouton ⓘ « Informations de recherche » du champ de recherche est masqué.

## 0.10.8

- Les icônes personnalisées des favoris s'affichent aussi dans la fenêtre « Déplacer vers… » / « Copier vers… ».

## 0.10.7

- **Filtres de recherche en grille** : un seul panneau pour le bouton de la barre de chemin (avant ⋮) et pour le filtre de la recherche (Ctrl+F). Les types forment une grille de tuiles toutes de la même taille, 3 par ligne, icône au-dessus du nom.
- Ordre : Images, Vidéos, Audio / Documents, PDF, Ebooks / Code, Archives, ISO / Paquets, Dossiers, Autre.
- Icônes harmonisées : même épaisseur de trait partout. Documents, PDF, Code et Archives (une boîte d'archives à poignée) sont dessinées pour l'extension, les autres viennent d'Adwaita.
- « Date de modification » se replie : fermée par défaut, ouverte d'office quand une date est choisie.
- Retirés : Feuilles de calcul, Texte (remplacé par Code) et « Correspondance de texte ».
- Choix multiples, combinables avec la date ; Échap ou la croix ramène la vue normale et remet les choix à zéro.
