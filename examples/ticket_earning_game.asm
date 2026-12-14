# Enter 4 games. Expected output: 10, 20, 30, 40, 40.
scan $t0       # Games remaining
set $t1, 0     # Total tickets
set $t2, 10    # Tickets per game

loop: empty $t0, done
ticket $t1, $t2
play $t0, 1
show $t1
jump loop

# Print the final total again after reading it from memory.
done: save $t1, 0
load $t3, 0
show $t3
quit
