#!/usr/bin/env bash

## Independant Variables
here=`dirname -- $(realpath "${BASH_SOURCE[0]}")`

### Dependencies
. ${here}/sums.sh
. ${here}/targets.sh

function create-backup() {
  [[ $# -ne 2 ]] && reply -e "create-backup <archive> <directory|file>"
  [[ -e "$1" ]] && reply -e "archive '$1' exists: use update-backup"
  [[ -e "$2" ]] || reply -e "Could not find target $2"

  archive="${1%.txz}.txz"

  tar -cJf "$archive" "$2"

  sum_file=`rn-sum "$archive"`

  tar cJf "$archive" $sum_file --remove-files
}
