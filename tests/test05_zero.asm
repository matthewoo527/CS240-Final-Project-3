# Accept the minimum input
# Keyboard input: 0
# Expected: 5
scan $t0
set $t1, 5
ticket $t0, $t1
save $t0, 20
load $t2, 20
show $t2
quit
