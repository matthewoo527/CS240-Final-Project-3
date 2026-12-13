#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
check() {
    name=$1 file=$2 input=$3 expected=$4 status=0
    actual=$(printf '%s\n' "$input" | sh run.sh "$file" 2>&1) || status=$?
    if [ "${5:-ok}" = error ]; then
        if [ "$status" -ne 0 ]; then case "$actual" in *"$expected"*) echo "PASS $name"; return;; esac; fi
    elif [ "$status" -eq 0 ] && [ "$actual" = "$expected" ]; then
        echo "PASS $name"; return
    fi
    echo "FAIL $name (exit $status): $actual"; exit 1
}
check balance examples/balance.asm '' 7
check tickets examples/tickets.asm 8 13
check games examples/games.asm '' "$(printf '3\n2\n1')"
check overflow examples/tickets.asm 65535 4
check zero examples/tickets.asm 0 5
check negative examples/tickets.asm -1 'invalid arcade input' error
check large examples/tickets.asm 65536 'invalid arcade input' error
printf '%s\n' 'set $t0,2' 'play $t0,3' quit > "$tmp/check.asm"
check insufficient "$tmp/check.asm" '' 'not enough credits' error
printf '%s\n' 'set $t0,3' 'play $t0,3' 'show $t0' quit > "$tmp/check.asm"
check exact_price "$tmp/check.asm" '' 0
printf '%s\n' 'set $t0,13' 'set $t1,3' 'mask $t0,$t1' 'show $t0' quit > "$tmp/check.asm"
check mask "$tmp/check.asm" '' 1
printf '%s\n' 'set $t0,256' quit > "$tmp/check.asm"
check literal "$tmp/check.asm" '' 'expected value 0..255' error
printf '%s\n' 'show $t0,$t1' quit > "$tmp/check.asm"
check extra_operand "$tmp/check.asm" '' 'incorrectly formatted operands' error
echo '12 tests passed'
