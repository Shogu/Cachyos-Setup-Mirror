function tpm-check --description "Vérifie que le TPM reste désactivé après une mise à jour du noyau"
    set -l conf /etc/default/limine
    set -l noyau (uname -r)

    # 1. Le TPM est-il revenu ?
    if not test -e /dev/tpm0
        echo "✓ TPM désactivé sur le noyau $noyau : rien à faire."
        return 0
    end
    echo "✗ TPM actif sur le noyau $noyau : les noms d'initcall ont sans doute changé."

    # 2. Noms des initcalls TPM du noyau en cours
    set -l actuels (sudo awk '$3 ~ /^__initstub__kmod_tpm_(crb|tis)__/ {print $3}' /proc/kallsyms | sort -u)
    if test (count $actuels) -eq 0
        echo "Aucun initcall TPM trouvé dans /proc/kallsyms : vérifier à la main."
        return 1
    end

    # 3. Ligne actuelle dans /etc/default/limine
    set -l ligne (string match -r 'initcall_blacklist=[^ "]*' < $conf)
    if test -z "$ligne"
        echo "Pas de initcall_blacklist dans $conf. Ajouter à KERNEL_CMDLINE[default] :"
        echo "  initcall_blacklist="(string join , $actuels)
        return 1
    end

    # 4. Ajouter les noms manquants (les anciens restent : un nom inconnu est ignoré par le noyau)
    set -l liste (string split , (string replace 'initcall_blacklist=' '' -- $ligne))
    set -l ajouts
    for n in $actuels
        if not contains -- $n $liste
            set -a liste $n
            set -a ajouts $n
        end
    end
    if test (count $ajouts) -eq 0
        echo "Les noms du noyau en cours sont déjà dans $conf."
        echo "As-tu bien lancé « sudo limine-mkinitcpio » puis redémarré après la dernière modification ?"
        return 1
    end

    set -l nouvelle "initcall_blacklist="(string join , $liste)
    echo
    echo "Noms à ajouter :"
    printf '  + %s\n' $ajouts
    echo
    echo "Ligne actuelle  : $ligne"
    echo "Nouvelle ligne  : $nouvelle"
    echo

    read -l -P "Modifier $conf (une sauvegarde sera faite) ? [o/N] " rep
    if not string match -qi 'o*' -- $rep
        echo "Rien n'a été modifié."
        return 1
    end

    # 5. Sauvegarde puis remplacement
    set -l sauvegarde $conf.bak-(date +%F-%H%M%S)
    sudo cp -a $conf $sauvegarde; or return 1
    sudo sed -i "s|$ligne|$nouvelle|" $conf; or return 1
    echo "✓ Sauvegarde : $sauvegarde"
    echo "✓ Vérification :"
    grep -o 'initcall_blacklist=[^ "]*' $conf

    # 6. Reconstruction Limine (avec confirmation)
    echo
    read -l -P "Lancer « sudo limine-mkinitcpio » maintenant ? [o/N] " rep2
    if string match -qi 'o*' -- $rep2
        sudo limine-mkinitcpio; or return 1
        echo
        echo "✓ Terminé. Redémarre, puis relance « tpm-check » pour confirmer."
    else
        echo "Pense à lancer « sudo limine-mkinitcpio » puis à redémarrer."
    end
end
