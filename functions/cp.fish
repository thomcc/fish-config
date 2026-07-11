if test "Darwin" = "$(uname -s)"
    function cp --description 'alias cp=cp -pPc'
        command cp -pPc $argv
    end
else if test "Linux" = "$(uname -s)"
    function cp --description 'alias cp=cp -pP --reflink=auto'
        # TODO: --sparse=always?
        command cp -pP --reflink=auto $argv
    end
else
    function cp --description 'alias cp=cp -pP'
        command cp -pP $argv
    end
end
