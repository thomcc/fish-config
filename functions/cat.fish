if type -q bat
    function cat --description 'alias cat=bat'
        if set -q argv[1] && test -d $argv[1]
            l $argv
        else
            bat $argv
        end
    end
else
    if status is-interactive
    	echo "[warning]: `bat` not installed" 1>&2
    end
    function cat --description 'alias cat=bat'
        if set -q argv[1] && test -d $argv[1]
            l $argv
        else
            command cat $argv
        end
    end
end


