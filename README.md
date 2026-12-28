# Open-source chip design: RTL to GDSII

Design digital circuits on your own PC and turn them into Sky130 chip layouts, using free tools.

## 1. What you need
- Ubuntu 22.04 or newer, or Windows with WSL2
- About 15 GB of free disk space and a good internet connection

Windows users: open PowerShell as administrator, run `wsl --install -d Ubuntu`, restart, then open **Ubuntu**.

## 2. Install the tools (only once)
```bash
sudo apt update
sudo apt install -y git make iverilog gtkwave ghdl yosys graphviz docker.io python3-venv
sudo usermod -aG docker $USER
```
Close Ubuntu and open it again. On WSL, run `wsl --shutdown` in PowerShell first. Then:
```bash
docker run --rm hello-world
python3 -m venv ~/llvenv
~/llvenv/bin/pip install librelane
~/llvenv/bin/librelane --dockerized --smoke-test
```
The smoke test downloads several GB, including the Sky130 PDK.

If Docker says it cannot connect, run `sudo service docker start`.

## 3. Get the course
```bash
cd ~
git clone https://github.com/profibruder-dot/vlsi-course.git
cd vlsi-course/comb/01_half_adder
```

## 4. Run a design
| Command | What it does | Tool used |
|---|---|---|
| `make sim` | Tests your code | Icarus Verilog |
| `make wave` | Shows the waveform | GTKWave |
| `make schematic` | Draws the gates | Yosys, Graphviz |
| `make gds` | Builds the chip layout | LibreLane |
| `make view` | Opens the layout | KLayout |

Run them inside a circuit folder. Close GTKWave or KLayout to get the terminal back. Run `make gds` before `make view`.

## 5. Basic Linux commands
| Command | Meaning |
|---|---|
| `pwd` | Where am I? |
| `ls` | List files |
| `cd name` / `cd ..` | Go into a folder / go back |
| `mkdir name` | Make a folder |
| `nano file` | Edit a file (`Ctrl+O`, `Enter` to save, `Ctrl+X` to exit) |
| `cat file` | Show a file |

## 6. Make your own circuit
```bash
cd ~/vlsi-course/comb
mkdir NAME
cd NAME
cp ../../Makefile .
nano NAME.v        # design
nano NAME_tb.v     # testbench
nano config.json   # chip settings
```
Replace `NAME` everywhere, including inside the files. The folder, module and file names should match.

**Design**
```verilog
module NAME (
    input  wire a, b,
    output wire y
);
    assign y = a & b;
endmodule
```

**Testbench**
```verilog
`timescale 1ns/1ps
module NAME_tb;
    reg  a, b;
    wire y;
    NAME dut (.a(a), .b(b), .y(y));
    initial begin
        $dumpfile("NAME.vcd");
        $dumpvars(0, NAME_tb);
        $monitor("a=%b b=%b y=%b", a, b, y);
        a=0; b=0; #10;
        a=0; b=1; #10;
        a=1; b=0; #10;
        a=1; b=1; #10;
        $finish;
    end
endmodule
```

**config.json**
```json
{
    "DESIGN_NAME": "NAME",
    "VERILOG_FILES": "dir::NAME.v",
    "CLOCK_PORT": null,
    "CLOCK_PERIOD": 10,
    "FP_SIZING": "absolute",
    "DIE_AREA": [0, 0, 60, 60]
}
```
`CLOCK_PORT` is `null` because combinational circuits have no clock. `DIE_AREA` is the chip size in micrometres; make it bigger for bigger designs.

## 7. Verilog symbols
`&` AND, `|` OR, `^` XOR, `~` NOT, `;` ends a statement, `[3:0]` a 4-bit signal, `wire` an internal connection.

## 8. Common errors
- **No such file or directory:** check your folder with `pwd` and `ls`.
- **syntax error:** check the line number shown, and the line above it.
- **No rule to make target:** the `Makefile` or a source file is missing from this folder.

## Contents
- `comb/`: combinational circuits. Folders with only `.gitkeep` are coming later.
- `seq/`: sequential circuits, coming later.
