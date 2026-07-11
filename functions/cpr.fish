if test "Darwin" = "$(uname -s)"
    function cpr --description 'alias cpr=cp -ac'
        command cp -ac $argv
    end
else if test "Linux" = "$(uname -s)"
    function cpr --description 'alias cpr=cp -a --reflink=auto'
        # TODO: --sparse=always?
        command cp -a --reflink=auto $argv
    end
else
    function cpr --description 'alias cpr=cp -a'
        command cp -a $argv
    end
end
