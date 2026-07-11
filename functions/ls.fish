# Defined in - @ line 1
if type -q lsd
	function ls --description 'alias ls=lsd'
		# exa  $argv;
		lsd $argv;
	end
else if status is-interactive
	echo "[warning]: `lsd` not installed" 1>&2
end
