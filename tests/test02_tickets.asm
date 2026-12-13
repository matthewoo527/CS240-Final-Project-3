# Add 5 tickets, save and reload
# Keyboard input: 8
# Expected: 13
scan $t0
set $t1, 5
ticket $t0, $t1
save $t0, 20
load $t2, 20
show $t2
quit
