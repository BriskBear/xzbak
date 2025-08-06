#!/usr/bin/env bash

## Independant Variables
here=`dirname -- $(realpath "${BASH_SOURCE[0]}")`

### Dependencies
. ${here}/sums.sh
. ${here}/targets.sh

function update-backup() {
  [[ $# -ne 2 ]]                          && reply -e "update-backup <archive> <directory|file>"
  [ -e "$1" ]                             || reply -e "archive $1 does not exist, use create-backup"
  [ -e "$2" ]                             || reply -e "could not find target file: $2"
  [[ `file $1` =~ 'XZ compressed data' ]] || reply -e "archive $1 is not a valid tar.xz"

  archive=`realpath "$1"`
  aleaf=`echo $archive | awk -F'/' '{print $NF}'`
  aname="${aleaf%.txz}.txz"
  tar_name="${aleaf%.txz}.tar"
  target=`realpath "$2"`
  tleaf=`echo $target | awk -F'/' '{print $NF}'`
  thome=`echo "${target%$tleaf}"`
  wrk=`mktemp -d`

  pushd $wrk
    pushd $thome
      tar cJf $wrk/"$aname" "$tleaf"
    popd
    sum_file=`rn-sum "$aname"`

    xz -dc "$archive" > "$tar_name"
    tar rf "$tar_name" "$sum_file" --remove-files
    xz -ez9c "$tar_name" > "$archive"
  popd

  rm -rfv $wrk
}
