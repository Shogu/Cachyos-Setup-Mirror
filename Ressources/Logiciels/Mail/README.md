# Mail — mail-postcard

**Mail (`mail-postcard`) 1.13.0-16** est le client de messagerie retenu pour ce setup, compilé avec **Claude** depuis les sources de [Postcard](https://github.com/gxanshu/postcard). Il ne s’agit pas d’une application créée de zéro par vibe coding : la base upstream est conservée, avec quelques ajouts :

- **Vue conversation** : les échanges d’un fil sont regroupés et lus comme une discussion continue.
- **Sélection de mails** : sélection multiple pour déplacer ou supprimer plusieurs messages d’un coup.
- **Affichage accéléré** : chargement plus rapide de la liste des messages.
- **Pièces jointes en haut de chaque message** : les PJ sont affichées dès le haut du message, sans avoir à faire défiler.
- **Recherche et affichage des pièces jointes**.
- **Aperçu des pièces jointes à droite** : PDF, images, texte et documents Word/LibreOffice.
- **Vue à trois volets**, avec sélection multiple et menu au clic droit.
- **Purge des copies locales à la fermeture**.
- **Contraste entre les panneaux** et **francisation complète**.

Ces ajouts ont été réalisés avec **Claude**.

**Dépendance pour la visualisation des pièces jointes PDF : `poppler-glib`.** L’installer avant d’utiliser leur aperçu :

```fish
sudo pacman -Syu --needed poppler-glib
```

## Paquet et installation

Le paquet Arch de référence est `mail-postcard-ogu-1.13.0-16-any.pkg.tar.zst` ; vérifie que cette archive est bien présente dans le dossier avant installation.

Depuis le dossier contenant le paquet, installer le fichier correspondant puis lancer Mail :

```fish
set paquets_mail (find . -maxdepth 1 -type f -name 'mail-postcard*.pkg.tar.zst')
if test (count $paquets_mail) -eq 1
    sudo pacman -U "$paquets_mail[1]"
else
    printf '%s\n' 'Conserver un seul paquet Mail dans ce dossier avant installation.'
end
```

Après une installation réussie :

```fish
mail-postcard
```

Voir [10.1.4 — Messagerie : Mail](../../../docs/10-logiciels.md#1014--messagerie--mail).
