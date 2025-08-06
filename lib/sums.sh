#!/usr/bin/env bash

function rn-sum() {
  sum=`md5sum "$1" | awk '{print $1}'`

  mv "$1" $sum

  echo $sum
}
