# Defined in - @ line 1
if type -q eza
	function ls --description 'alias ls=eza'
		eza $argv;
	end
else if type -q lsd
	function ls --description 'alias ls=lsd'
		lsd $argv;
	end
else if status is-interactive
	echo "[warning]: `lsd` not installed" 1>&2
end
