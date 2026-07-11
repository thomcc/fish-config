# Defined in - @ line 1
function lite --description 'alias lite=litecli'
	if type -q litecli
		litecli $argv;
	else
		sqlite3 $argv
	end
end
