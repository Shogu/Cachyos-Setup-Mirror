function scx --description 'scxctl get + check scheduler + monitor sans WARN'

    # Couleurs seulement vers un terminal : si la sortie est pipée (par ex.
    # `scx clip` -> `scx 2>&1 | wl-copy`), pas de codes ANSI dans le pipe.
    set -l col_red ''
    set -l col_cyan ''
    set -l col_yellow ''
    set -l col_normal ''
    if isatty stdout
        set col_red (set_color red)
        set col_cyan (set_color cyan)
        set col_yellow (set_color yellow)
        set col_normal (set_color normal)
    end

    set -l output (scxctl get 2>/dev/null)

    if test -z "$output"
        echo "$col_red""KO  scxctl ne retourne rien.""$col_normal"
        return 1
    end

    echo "$output"
    echo

    set -l sched_name (string match -rg 'running\s+([[:alnum:]_-]+)' -- $output)

    if test -z "$sched_name"
        echo "$col_red""KO  Aucun scheduler sched-ext actif.""$col_normal"
        return 1
    end

    # sched_name existe déjà dans la portée de la fonction : le réassigner
    # sans -l évite de créer une variable locale dans un bloc différent.
    set sched_name (string lower -- $sched_name)
    set -l bin "scx_$sched_name"

    set -l disk nvme0n1
    if test -r /sys/block/$disk/queue/scheduler
        set -l current_io (awk -F'[][]' '{print $2}' /sys/block/$disk/queue/scheduler)

        echo "$col_cyan""Disk       : $disk""$col_normal"
        echo "Scheduler  : $current_io"
    else
        echo "$col_yellow""WARN Impossible de lire /sys/block/$disk/queue/scheduler""$col_normal"
    end

    return 0
end
