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

    # 4bis. Ménage : on garde les noms du noyau en cours + ceux des 2 entrées précédentes
    #       (noyau de secours / instantané Snapper), le reste est retiré.
    set -l autres
    for n in $liste
        contains -- $n $actuels; or set -a autres $n
    end
    set -l retires
    if test (count $autres) -gt 2
        set retires $autres[1..-3]
        set autres $autres[-2..-1]
    end
    set liste $autres $actuels

    set -l nouvelle "initcall_blacklist="(string join , $liste)
    echo
    set_color --bold; echo "Noms à ajouter :"; set_color normal
    for n in $ajouts
        set_color green; echo "  + $n"; set_color normal
    end
    if test (count $retires) -gt 0
        set_color --bold; echo "Anciens noms retirés :"; set_color normal
        for n in $retires
            set_color yellow; echo "  - $n"; set_color normal
        end
    end
    echo
    echo "Total après modification : "(count $liste)" nom(s)."
    echo

    read -l -P "Modifier $conf (une sauvegarde sera faite) ? [o/N] " rep
    if not string match -qi 'o*' -- $rep
        echo "Rien n'a été modifié."
        return 1
    end

    # 5. Sauvegarde puis remplacement (on ne garde que la sauvegarde la plus récente)
    set -l anciennes $conf.bak-*
    set -l sauvegarde $conf.bak-(date +%F-%H%M%S)
    sudo cp -a $conf $sauvegarde; or return 1
    if test (count $anciennes) -gt 0
        sudo rm -f -- $anciennes
        echo "✓ Ancienne(s) sauvegarde(s) supprimée(s) : "(string join ', ' (path basename $anciennes))
    end
    sudo sed -i "s|$ligne|$nouvelle|" $conf; or return 1
    echo "✓ Sauvegarde : $sauvegarde"
    if string match -q -- "*$nouvelle*" (cat $conf)
        echo "✓ $conf modifié ("(count $liste)" noms dans initcall_blacklist)"
    else
        set_color red; echo "✗ La modification n'apparaît pas dans $conf : vérifier à la main."; set_color normal
        return 1
    end

    # 6. Reconstruction Limine (avec confirmation)
    echo
    read -l -P "Lancer « sudo limine-mkinitcpio » maintenant ? [o/N] " rep2
    if string match -qi 'o*' -- $rep2
        set -l journal (mktemp /tmp/tpm-check-limine.XXXXXX)
        echo "Reconstruction des initramfs et de limine.conf…"
        if sudo limine-mkinitcpio >$journal 2>&1
            for noyau in (string match -r 'Building initramfs for (\S+)' < $journal | string match -v 'Building*')
                echo "✓ $noyau : initramfs et entrée Limine à jour"
            end
            rm -f $journal
        else
            set_color red; echo "✗ limine-mkinitcpio a échoué. Journal complet :"; set_color normal
            cat $journal
            echo "(conservé dans $journal)"
            return 1
        end
        echo
        echo "✓ Terminé. Redémarre, puis relance « tpm-check » pour confirmer."
    else
        echo "Pense à lancer « sudo limine-mkinitcpio » puis à redémarrer."
    end
end
