# Wrap 65535 + 5 to 4
# Keyboard input: 65535
# Expected: 4
scan $t0
set $t1, 5
ticket $t0, $t1
save $t0, 20
load $t2, 20
show $t2
quit
