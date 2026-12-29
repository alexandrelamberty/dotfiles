
# shellcheck shell=zsh
#compdef hello

function _hello {
    _arguments -C \
        "-h[show help]" \
        "--help[show help]" \
        "1:my message:(quietly loudly)" \
        "2:my message:(boo foo)" \
        "*::arg:->args"

    case ${words[2]-} in
        loudly)
            _hello_loudly
        ;;
        quietly)
            _hello_quietly
        ;;
    esac
}

function _hello_quietly {
    _arguments \
        "--silent[Dont output anything]"
}

function _hello_loudly {
    _arguments \
        "--repeat=[Repeat the <message> any number of times]"
}
