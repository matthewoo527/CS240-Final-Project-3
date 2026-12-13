#!/bin/sh
set -eu
project=$(CDPATH= cd "$(dirname "$0")" && pwd)
if [ "$#" -ne 1 ]; then echo "Usage: sh run.sh examples/balance.asm" >&2; exit 2; fi
source_dir=$(CDPATH= cd "$(dirname "$1")" && pwd)
source_file="$source_dir/$(basename "$1")"
cd "${MARS_LE:-../MARS-LE-main}"
java -cp "$project/ArcadeRunner.jar:$project/Arcade.jar:." ArcadeRunner "$source_file"
