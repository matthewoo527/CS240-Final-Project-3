# CS240-Final-Project-3

Arcade is a 12-instruction assembly language for [MARS-LE](https://github.com/johnaedelman/MARS-LE). It models an arcade where players spend credits and earn tickets. The project shows how registers, memory, arithmetic and branches work together. For example, a program can store a ticket balance in memory or repeat a game until the player runs out of credits.

## Run the demos in MARS-LE

1. Download and extract [MARS-LE](https://github.com/johnaedelman/MARS-LE). Use a Java installation that can run MARS-LE. The included Arcade extension is already compiled.
2. Close MARS-LE. Copy [Arcade.jar](Arcade.jar) into the extracted MARS-LE folder under `mars/mips/instructions/customlangs/`. Keep the original JAR in this project for the automated tests.
3. Launch MARS-LE. In **Tools → Language Switcher**, enable only **Arcade**. Use the default memory configuration and turn off delayed branching.
4. Choose **File → Open** and select an example below. Choose **Run → Assemble**, then **Run → Go**. Check **Run I/O** for input and output. Assemble each program separately.

For a quick installation check, run [balance.asm](examples/balance.asm). It starts at zero, adds 10 credits, charges 3 and prints `7` without keyboard input.

## Demo 1 — Add a ticket bonus and retrieve the total

Open [tickets.asm](examples/tickets.asm). When the program waits for input, enter `8` and press Enter.

```asm
scan $t0
set $t1, 5
ticket $t0, $t1
save $t0, 20
load $t2, 20
show $t2
quit
```

The player starts with 8 tickets and earns 5 more. The program saves the total from `$t0` to slot 20, then loads it into a different register, `$t2`. Printing that register checks that the total survived the save and load.

| Input | Expected output | Recorded output | Result |
| --- | --- | --- | --- |
| Keyboard input `8`, bonus `5` | `13` | `13` | Pass |

## Demo 2 — Spend credits until the balance reaches zero

Open [games.asm](examples/games.asm). The starting balance and price are in the program. No keyboard input is needed.

```asm
set $t0, 3
again: empty $t0, done
show $t0
play $t0, 1
jump again
done: quit
```

Each round checks the balance, prints it and spends one credit. After the third round, `jump` returns to the check. The balance is now zero, so `empty` branches to `done` before the program can print zero or charge for a fourth game.

| Input | Expected output | Recorded output | Result |
| --- | --- | --- | --- |
| 3 credits, 1 per game | `3`<br>`2`<br>`1` | `3`<br>`2`<br>`1` | Pass |

Both demos use output from the [saved MARS-LE terminal run](RESULTS.txt). Each number appears on its own line.

## Test results

**12 of 12 tests passed** in [RESULTS.txt](RESULTS.txt). The [test script](tests.sh) compares successful runs against the complete expected output. For an error case, it requires a nonzero exit status and the expected message. The table gives the checked message fragment for each error.

| Test | Input or operation | Expected output or error | Recorded result |
| --- | --- | --- | --- |
| balance | Add 10, spend 3 | `7` | Pass |
| tickets | Enter 8, add 5, save and reload | `13` | Pass |
| games | Start at 3, spend 1 per round | `3`, `2`, `1` on separate lines | Pass |
| overflow | Enter 65535, add 5 | `4` | Pass |
| zero | Enter 0, add 5 | `5` | Pass |
| negative | Enter -1 | `invalid arcade input` | Pass |
| large | Enter 65536 | `invalid arcade input` | Pass |
| insufficient | Spend 3 with only 2 credits | `not enough credits` | Pass |
| exact_price | Spend all 3 credits | `0` | Pass |
| mask | Bitwise AND of 13 and 3 | `1` | Pass |
| literal | Run `set $t0, 256` | `expected value 0..255` | Pass |
| extra_operand | Assemble `show $t0, $t1` | `incorrectly formatted operands` | Pass |

### Repeat the tests

On macOS or Linux, open a terminal in the folder containing this README. Set `MARS_LE` to the extracted directory containing the `mars` folder and compiled MARS-LE classes. Adjust the sample path if needed.

```sh
export MARS_LE="$HOME/Downloads/MARS-LE-main"
sh tests.sh
```

The script stops on the first failure. A successful run ends with `12 tests passed`. To run just the two demos with the same launcher, use the following commands.

```sh
printf '8\n' | sh run.sh examples/tickets.asm
sh run.sh examples/games.asm
```

## How the language works

[Arcade.java](Arcade.java) extends `CustomAssembly`. Each instruction definition specifies the operand format, binary encoding and Java code that runs when MARS-LE executes the instruction. [ArcadeRunner.java](ArcadeRunner.java) launches the assembler and simulator for terminal tests. The GUI only needs the extension.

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

Use a JDK with `javac` and `jar`. From the project folder, set `MARS_LE` as above and run the following commands with a fresh build directory.

```sh
mkdir -p build
javac -cp "$MARS_LE" -d build Arcade.java ArcadeRunner.java
jar cf Arcade.jar -C build mars
jar cf ArcadeRunner.jar -C build ArcadeRunner.class
```

Rerun the tests. To use the updated extension in the GUI, close MARS-LE, replace the installed copy of `Arcade.jar` and reopen MARS-LE. Editing an ASM example only requires reassembling that program.

## Acknowledgments

The project uses [MARS-LE](https://github.com/johnaedelman/MARS-LE) and follows the course example `ExampleCustomLanguage.java` for the extension structure. Matthew Woo selected the arcade theme. ChatGPT assisted with language design, Java implementation, example programs, testing and documentation.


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
