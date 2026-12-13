# Reject input above 65535
# Keyboard input: 65536
# Expected: invalid arcade input
scan $t0
set $t1, 5
ticket $t0, $t1
save $t0, 20
load $t2, 20
show $t2
quit
