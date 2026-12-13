# Loop until credits reach zero
# Keyboard input: None
# Expected: 3, 2, 1 (separate lines)
set $t0, 3
again: empty $t0, done
show $t0
play $t0, 1
jump again
done: quit
