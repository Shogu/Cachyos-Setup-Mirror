# Caffeine Idle Inhibitor

Fork de [Caffeine](https://github.com/eonpatapon/gnome-shell-extension-caffeine) (eonpatapon) pour GNOME 50 et 51, avec des correctifs de code.

**Version documentée : 1** (`version: 1`), UUID `caffeine-idle-inhibitor@localhost`.

Permet de désactiver l'économiseur d'écran et la mise en veille automatique. Les améliorations apportées au fork :

- appels D-Bus **asynchrones** (moins de blocage du Shell) ;
- **moins d'écritures dconf** ;
- correctifs divers de code.

- **UUID :** `caffeine-idle-inhibitor@localhost`
- **Compatibilité :** GNOME 50 et 51
- **Réglages :** `org.gnome.shell.extensions.caffeine`

## Installation

```sh
gnome-extensions install --force caffeine-idle-inhibitor@localhost.zip
```

Sous Wayland, se déconnecter puis se reconnecter, puis activer l'extension.
