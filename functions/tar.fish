if command -q gtar
  	function tar --description 'alias tar=gtar'
        gtar $argv;
    end
else if command -q tar
    function gtar --description 'alias tar=gtar'
        tar $argv;
    end
else if status is-interactive
    echo "[warning]: `tar` not installed" 1>&2
end
