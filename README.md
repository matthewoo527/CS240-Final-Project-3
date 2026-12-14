# CS240-Final-Project-3

Arcade is a 12-instruction assembly language for [MARS-LE](https://github.com/johnaedelman/MARS-LE). It models an arcade where players spend credits and earn tickets. The project shows how registers, memory, arithmetic and branches work together. For example, a program can store a ticket balance in memory or repeat a game until the player runs out of credits.

## Installation

1. Download and extract MARS-LE.
2. Download Arcade.jar from this repository.
3. Copy Arcade.jar into the following directory:

   `mars/mips/instructions/customlangs/`

4. Launch MARS-LE.
5. Navigate to Tools > Language Switcher.
6. Enable Arcade and disable other instruction sets.
7. Turn off delayed branching.

## Nontrivial Examples

The project includes two example programs that demonstrate how
multiple Arcade instructions work together in realistic arcade
scenarios.

### Example 1: Arcade Game Purchase

File: [examples/arcade_game_purchase.asm](examples/arcade_game_purchase.asm)
```asm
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
```

This program simulates a customer playing three different arcade
games. The customer enters their starting balance and receives
five bonus credits. The program deducts the cost of each game,
stores the original and remaining balances in memory, and displays
both balances.

Game costs:
- Racing game: 3 credits
- Basketball game: 5 credits
- Claw machine: 2 credits

Input:
20

Calculation:
20 + 5 - 3 - 5 - 2 = 15

Expected output:
20
15

The first number represents the original balance.
The second number represents the remaining balance.

Screenshot of the test case:

<img width="753" height="616" alt="Screenshot 2026-12-13 at 17 31 23" src="https://github.com/user-attachments/assets/ec3a30a2-be84-4c00-af87-91b503ea7703" />

Concepts demonstrated:
- User input and output
- Addition and subtraction
- Credit validation
- Multiple registers
- Memory storage and retrieval

### Example 2: Ticket Earning Game

File: [examples/ticket_earning_game.asm](examples/ticket_earning_game.asm)
```asm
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
```

This program simulates a customer earning tickets by playing
arcade games. The user enters the number of games they want
to play. Each game rewards 10 tickets.

The program uses a loop to accumulate tickets and decrease
the remaining number of games. When no games remain, the
program saves the final ticket balance to memory, retrieves
it, and displays it again.

Input:
4

Calculation:
4 × 10 = 40 tickets

Expected output:
10
20
30
40
40

The first four numbers represent the accumulated ticket
balance after each game. The last number represents the
final ticket balance retrieved from memory.

Screenshot of the test case:

<img width="776" height="705" alt="Screenshot 2026-12-13 at 17 31 49" src="https://github.com/user-attachments/assets/33b1bd5b-fb87-4b80-92db-71c1d8dbd2b0" />


Concepts demonstrated:
- User input and output
- Conditional branching
- Loops
- Register arithmetic
- Ticket accumulation
- Memory storage and retrieval

### How to Run the Examples

1. Open MARS-LE.
2. Select Arcade under Tools > Language Switcher.
3. Open an ASM file from the examples folder.
4. Assemble and run the program.
5. Enter the specified input in the Run I/O console.
6. Compare the actual output with the expected output.

## Testing

The [tests](tests/) folder contains 12 cases covering all 12 Arcade instructions. Tests 02 and 04–07 use the same program with different keyboard inputs to check arithmetic, memory access and input limits.

In MARS-LE, enable only **Arcade** under **Tools → Language Switcher** and turn off delayed branching. Open and assemble one file at a time, then choose **Run → Go**. Enter the listed input in **Run I/O** when prompted. A dash means no keyboard input is needed. Compare the output or error message with the table.

Tests 06, 07, 08 and 11 should stop with a runtime error. Test 12 should fail during assembly. These cases pass when the expected error appears.

| File | Purpose | Input | Expected output or error |
| --- | --- | --- | --- |
| [test01_balance.asm](tests/test01_balance.asm) | Add 10 credits and spend 3 | - | `7` |
| [test02_tickets.asm](tests/test02_tickets.asm) | Add 5 tickets, save and reload | 8 | `13` |
| [test03_games.asm](tests/test03_games.asm) | Loop until credits reach zero | - | `3, 2, 1 (separate lines)` |
| [test04_overflow.asm](tests/test04_overflow.asm) | Wrap 65535 + 5 to 4 | 65535 | `4` |
| [test05_zero.asm](tests/test05_zero.asm) | Accept the minimum input | 0 | `5` |
| [test06_negative.asm](tests/test06_negative.asm) | Reject negative input | -1 | `invalid arcade input` |
| [test07_large.asm](tests/test07_large.asm) | Reject input above 65535 | 65536 | `invalid arcade input` |
| [test08_insufficient.asm](tests/test08_insufficient.asm) | Reject a charge of 3 with only 2 credits | - | `not enough credits` |
| [test09_exact_price.asm](tests/test09_exact_price.asm) | Spend the exact balance | - | `0` |
| [test10_mask.asm](tests/test10_mask.asm) | Compute 13 AND 3 | - | `1` |
| [test11_literal.asm](tests/test11_literal.asm) | Reject an immediate above 255 | - | `expected value 0..255` |
| [test12_extra_operand.asm](tests/test12_extra_operand.asm) | Reject an extra operand | - | `incorrectly formatted operands` |

## Testing Results
### test1 screenshot
<img width="643" height="614" alt="Screenshot 2026-12-13 at 16 14 46" src="https://github.com/user-attachments/assets/8e7df5ac-d7e8-4a1a-9a1e-d3f46ee13b4b" />

### test2 screenshot
<img width="633" height="616" alt="Screenshot 2026-12-13 at 16 15 15" src="https://github.com/user-attachments/assets/b840f297-b128-45ed-9fe2-518704d7c46e" />

### test3 screenshot
<img width="628" height="642" alt="Screenshot 2026-12-13 at 16 15 38" src="https://github.com/user-attachments/assets/00ab10bf-c5fc-4625-81dd-99a57c6a2f01" />

### test4 screenshot
<img width="634" height="623" alt="Screenshot 2026-12-13 at 16 16 49" src="https://github.com/user-attachments/assets/1c357039-774d-4692-b43f-06eeda85d10d" />

### test5 screenshot
<img width="634" height="621" alt="Screenshot 2026-12-13 at 16 17 09" src="https://github.com/user-attachments/assets/5ddec51c-3346-493d-8c49-441d634a708e" />

### test6 screenshot
<img width="1440" height="815" alt="Screenshot 2026-12-13 at 16 18 43" src="https://github.com/user-attachments/assets/3e045a27-38d3-4fb5-b804-bcb868e8bfca" />

### test7 screenshot
<img width="1440" height="816" alt="Screenshot 2026-12-13 at 16 19 26" src="https://github.com/user-attachments/assets/e8565860-17e7-469d-bfe9-d6080fdb39a1" />

### test8 screenshot
<img width="1437" height="716" alt="Screenshot 2026-12-13 at 16 19 57" src="https://github.com/user-attachments/assets/ae875ea4-2b57-43dc-9dd2-a5fd9a751d0a" />

### test9 screenshot
<img width="1439" height="694" alt="Screenshot 2026-12-13 at 16 20 20" src="https://github.com/user-attachments/assets/92fce9e1-e98c-4505-a1b0-032cc06f3b01" />

### test10 screenshot
<img width="749" height="629" alt="Screenshot 2026-12-13 at 16 22 06" src="https://github.com/user-attachments/assets/46ae9d56-9e28-4765-87b9-1b4f356efce4" />

### test11 screenshot
<img width="1440" height="900" alt="Screenshot 2026-12-13 at 16 22 46" src="https://github.com/user-attachments/assets/beefafc8-4bca-4033-b5b4-c36e77cc2305" />

### test12 screenshot
<img width="1239" height="648" alt="Screenshot 2026-12-13 at 16 23 54" src="https://github.com/user-attachments/assets/7588d35f-45dc-47f4-afc8-6da6f9367865" />

## How the language works

[Arcade.java](Arcade.java) extends `CustomAssembly`. Each instruction definition specifies the operand format, binary encoding and Java code that runs when MARS-LE executes the instruction.

| Instruction | Effect |
| --- | --- |
| `set $t0, 10` | Put 10 in the register. |
| `coin $t0, 5` | Add 5 credits. |
| `play $t0, 3` | Spend 3 credits. Stop before charging if the balance is too low. |
| `ticket $t0, $t1` | Add the value in $t1 to $t0. |
| `mask $t0, $t1` | Store the bitwise AND of both values in $t0. |
| `save $t0, 20` | Write the register value to slot 20. |
| `load $t2, 20` | Read slot 20 into $t2. |
| `jump again` | Continue at the label named again. |
| `empty $t0, done` | Branch to done if the register is zero. |
| `scan $t0` | Read one decimal integer from the console. |
| `show $t0` | Print the register value followed by a newline. |
| `quit` | End the program. |

### Limits

Arcade uses unsigned 16-bit values. Console input ranges from 0 to 65,535. Addition wraps at 65,536, which explains why the overflow test prints 4. Numeric operands for `set`, `coin` and `play` and slot numbers for `save` and `load` range from 0 to 255. Invalid input or insufficient credits stops execution. Programs must check for zero before attempting another charge.

## Rebuild after editing Java

The included JAR is ready for the GUI. To rebuild it with a JDK on macOS or Linux, open a terminal in the project folder. Adjust the path to the extracted MARS-LE directory containing the compiled classes.

```sh
export MARS_LE="$HOME/Downloads/MARS-LE-main"
build=$(mktemp -d)
javac -cp "$MARS_LE" -d "$build" Arcade.java && jar cf Arcade.jar -C "$build" mars
```

Close MARS-LE, replace the installed JAR and reopen the application. For ASM changes, just reassemble the example.

## Lessons Learned

- Learned how assembly instructions are translated into binary
  machine code using opcodes and instruction formats.

- Learned how to create custom assembly instructions by extending
  the CustomAssembly class in MARS-LE.

- Developed a better understanding of registers, memory addressing,
  and how data is stored and retrieved.

- Learned how 16-bit unsigned integers handle overflow and why
  input validation is important.

- Learned how loops and conditional branches control program
  execution at the assembly level.

- Learned the importance of testing normal, boundary, and invalid
  inputs to verify that instructions behave correctly.

## Future Improvements

- Add multiplication, division, and comparison instructions.
- Support custom text output instead of only displaying numbers.
- Improve error messages to make debugging easier.
- Add more complex arcade simulation programs.

## Contribution and Acknowledgments

I selected the arcade theme, organized the project, tested the assembly programs using [MARS-LE](https://github.com/johnaedelman/MARS-LE), collected test results, and prepared the documentation and presentation. This project uses MARS-LE and follows the course example ExampleCustomLanguage.java. I used ChatGPT 6.3 Astra to assist with language design, Java implementation, assembly examples, testing and documentation.

## Source Code
```java
package mars.mips.instructions.customlangs;

import mars.*;
import mars.mips.hardware.*;
import mars.mips.instructions.*;
import mars.util.SystemIO;
import static mars.mips.instructions.BasicInstructionFormat.*;

// MARS-LE extension following the course ExampleCustomLanguage structure.
public class Arcade extends CustomAssembly {
    @Override
    public String getName() { return "Arcade"; }

    @Override
    public String getDescription() { return "Credits, games and prize tickets"; }

    private int read(int register) {
        return RegisterFile.getValue(register) & 0xffff;
    }

    private void write(int register, int value) {
        RegisterFile.updateRegister(register, value & 0xffff);
    }

    private int small(ProgramStatement p) throws ProcessingException {
        int value = p.getOperands()[1];
        if (value < 0 || value > 255) {
            throw new ProcessingException(p, "expected value 0..255");
        }
        return value;
    }

    private int slotAddress(ProgramStatement p) throws ProcessingException {
        return Memory.dataBaseAddress + 4 * small(p);
    }

    @Override
    protected void populate() {
        instructionList.add(new BasicInstruction("quit",
            "End the arcade session.", R_FORMAT, "101000 00000 00000 0000000000000000",
            new SimulationCode() {
                @Override
                public void simulate(ProgramStatement p) throws ProcessingException {
                    throw new ProcessingException();
                }
            }));

        instructionList.add(new BasicInstruction("set $t0, 100",
            "Put K in D.", I_FORMAT, "101001 fffff 00000 ssssssssssssssss",
            new SimulationCode() {
                @Override
                public void simulate(ProgramStatement p) throws ProcessingException {
                    int[] r = p.getOperands();
                    write(r[0], small(p));
                }
            }));

        instructionList.add(new BasicInstruction("coin $t0, 100",
            "Add K credits to D, wrapping at 65536.", I_FORMAT, "101010 fffff 00000 ssssssssssssssss",
            new SimulationCode() {
                @Override
                public void simulate(ProgramStatement p) throws ProcessingException {
                    int[] r = p.getOperands();
                    write(r[0], read(r[0]) + small(p));
                }
            }));

        instructionList.add(new BasicInstruction("play $t0, 100",
            "Charge K credits. If D is too low, stop with an error before charging.", I_FORMAT, "101011 fffff 00000 ssssssssssssssss",
            new SimulationCode() {
                @Override
                public void simulate(ProgramStatement p) throws ProcessingException {
                    int[] r = p.getOperands();
                    int price = small(p);
                    if (read(r[0]) < price) {
                        throw new ProcessingException(p, "not enough credits");
                    }
                    write(r[0], read(r[0]) - price);
                }
            }));

        instructionList.add(new BasicInstruction("ticket $t0, $t1",
            "Add the tickets in S to D, wrapping at 65536. S is unchanged unless it is D.", R_FORMAT, "101100 fffff sssss 0000000000000000",
            new SimulationCode() {
                @Override
                public void simulate(ProgramStatement p) throws ProcessingException {
                    int[] r = p.getOperands();
                    write(r[0], read(r[0]) + read(r[1]));
                }
            }));

        instructionList.add(new BasicInstruction("mask $t0, $t1",
            "Put the bitwise AND of D and S in D.", R_FORMAT, "101101 fffff sssss 0000000000000000",
            new SimulationCode() {
                @Override
                public void simulate(ProgramStatement p) throws ProcessingException {
                    int[] r = p.getOperands();
                    write(r[0], read(r[0]) & read(r[1]));
                }
            }));

        instructionList.add(new BasicInstruction("load $t0, 100",
            "Copy slot A into D.", I_FORMAT, "101110 fffff 00000 ssssssssssssssss",
            new SimulationCode() {
                @Override
                public void simulate(ProgramStatement p) throws ProcessingException {
                    int[] r = p.getOperands();
                    try {
                        write(r[0], Globals.memory.getWord(slotAddress(p)));
                    } catch (AddressErrorException e) {
                        throw new ProcessingException(p, e);
                    }
                }
            }));

        instructionList.add(new BasicInstruction("save $t0, 100",
            "Copy D into slot A.", I_FORMAT, "101111 fffff 00000 ssssssssssssssss",
            new SimulationCode() {
                @Override
                public void simulate(ProgramStatement p) throws ProcessingException {
                    int[] r = p.getOperands();
                    try {
                        Globals.memory.setWord(slotAddress(p), read(r[0]));
                    } catch (AddressErrorException e) {
                        throw new ProcessingException(p, e);
                    }
                }
            }));

        instructionList.add(new BasicInstruction("jump label",
            "Continue at label.", J_FORMAT, "110000 ffffffffffffffffffffffffff",
            new SimulationCode() {
                @Override
                public void simulate(ProgramStatement p) throws ProcessingException {
                    int[] r = p.getOperands();
                    int next = RegisterFile.getProgramCounter();
                    Globals.instructionSet.processJump((next & 0xf0000000) | (r[0] << 2));
                }
            }));

        instructionList.add(new BasicInstruction("empty $t0, label",
            "If D is zero, continue at label. Otherwise continue in order.", I_BRANCH_FORMAT, "110001 fffff 00000 ssssssssssssssss",
            new SimulationCode() {
                @Override
                public void simulate(ProgramStatement p) throws ProcessingException {
                    int[] r = p.getOperands();
                    if (read(r[0]) == 0) {
                        Globals.instructionSet.processBranch(r[1]);
                    }
                }
            }));

        instructionList.add(new BasicInstruction("scan $t0",
            "Read one decimal integer from the console into D (0 through 65535).", R_FORMAT, "110010 fffff 00000 0000000000000000",
            new SimulationCode() {
                @Override
                public void simulate(ProgramStatement p) throws ProcessingException {
                    int[] r = p.getOperands();
                    int value;
                    try {
                        value = SystemIO.readInteger(5);
                    } catch (RuntimeException e) {
                        throw new ProcessingException(p, "invalid arcade input");
                    }
                    if (value < 0 || value > 65535) {
                        throw new ProcessingException(p, "invalid arcade input");
                    }
                    write(r[0], value);
                }
            }));

        instructionList.add(new BasicInstruction("show $t0",
            "Print D in decimal followed by a newline.", R_FORMAT, "110011 fffff 00000 0000000000000000",
            new SimulationCode() {
                @Override
                public void simulate(ProgramStatement p) throws ProcessingException {
                    int[] r = p.getOperands();
                    SystemIO.printString(read(r[0]) + "\n");
                }
            }));

    }
}
```
