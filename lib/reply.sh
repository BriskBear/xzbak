# Send a <color> error message and return 1 / [code] : 1752003789

## aptly named because this was also breaking shell: TODO more testing required
function breaker() {
  [[ $# == 2 ]] && export code=$2 || export code=1
  echo -e "[48;5;196m[38;5;195m[1m $1 [0m"
  return $code 2>/dev/null \; exit $2
}

function reply() {
  declare color
  kind=$1
  word=$2

  [[ $# == 3 ]] && export code=$3 || export code=3

  case $kind in
    -e|--error)
        breaker "$word" "$code"
        memo=""
      ;;
    -w|--warn)
        code=0
        color='\033[0;33m'
        memo="WARN: $word\n"
      ;;
    -i|--info)
        code=0
        color='\033[1;36m'
        memo="INFO: $word\n"
      ;;
    -c|--clear)
        code=0
        color='\e[1A\e[0K\033[1;36m'
        memo="$word\n"
      ;;
    *)
        code=0
        color='\033[1;36m'
        memo="INFO: $kind\n"
      ;;
  esac

  msg="$color${memo[@]}\033[0m"
  printf "$msg" && return $code
}

alias clr='reply -c'
alias err='reply -e'
alias nfo='reply -i'
alias wrn='reply -w'
