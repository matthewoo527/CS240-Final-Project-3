# Enter 20 credits. Expected output: 20, then 15.
scan $t0
save $t0, 0

coin $t0, 5    # Bonus credits
play $t0, 3    # Racing
play $t0, 5    # Basketball
play $t0, 2    # Claw machine
save $t0, 1

load $t1, 0    # Original balance
load $t2, 1    # Remaining balance
show $t1
show $t2
quit
