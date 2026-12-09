# Thème Vivaldi — CSS : améliorations d’interface (UI)

Résumé des nouvelles améliorations d’interface apportées par `custom.css`,
dans une optique d’intégration GNOME / Nautilus.

## Boutons Réduire et Fermer façon GNOME / Nautilus
- **Pastilles rondes** : les boutons `window-minimize` et `window-close`
  deviennent des pastilles de 24 × 24 px, parfaitement circulaires
  (`border-radius: 50%`), centrées, sans rembourrage.
- **Fond semi-transparent** adapté au thème sombre, avec états visibles :
  - survol → fond plus clair (0.17),
  - clic/maintenu → fond encore plus clair (0.25).
- **Icônes Adwaita remplaçant les fines icônes de Vivaldi** : les SVG d’origine
  sont masqués, puis des icônes sont dessinées via `::before` (masque SVG) de la
  couleur du texte (`currentColor`) :
  - Réduire → petite barre horizontale,
  - Fermer → croix.
- **Pas de fond rouge sur Fermer** au survol (Vivaldi en met un par défaut) :
  la couleur est conservée (`color: inherit`).

## Autres règles du fichier
- **Suppression du bouton Maximiser**, jugé incohérent dans ce thème.
- **Police Adwaita côté navigateur** (`sans-serif, system-ui`).
- **Suppression du bouton marque-page** dans la barre d’URL.
- **Onglets façon GNOME** : coins arrondis partout, sans liseré ni ombre.
- **« Queue » de l’onglet actif masquée** (raccord bas d’onglet / barre
  d’adresse).
- **Onglets de pile harmonisés** : même hauteur que la barre principale, mêmes
  arrondis pour l’onglet et son cadre, suppression du cadre SVG de pile
  (`svg-tab-stack`).

Le fichier de thème s’applique via son choix dans Vivaldi (Thèmes / Onglets).
