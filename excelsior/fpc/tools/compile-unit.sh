#!/bin/sh
# Each historical variant gets its own unit cache, including its dependencies.
set -eu
root=$1
compiler=$2
shift 2
for source do :; done
out=$root/${source%.pas}
mkdir -p "$out"
# FPC may include a target selector.
$compiler -B -Mobjfpc -Cr -Co -Ci -FU"$out" -FE"$out" "$@" >"$out/build.log" 2>&1 || {
    echo "$source" >&2
    tail -6 "$out/build.log" >&2
    exit 1
}
