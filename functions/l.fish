# Defined in - @ line 1
if type -q lsd
	function l --description 'alias l=lsd -liah'
        lsd -liah $argv;
	end
else
    if status is-interactive
    	echo "[warning]: `lsd` not installed" 1>&2
    end
	function l --description 'alias l=command ls -liah'
        command ls -liah $argv;
	end
end
