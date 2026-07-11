if type -q tar
  	function tar --description 'alias tar=gtar'
        gtar $argv;
    end
else if status is-interactive
    echo "[warning]: `tar` not installed" 1>&2
end
