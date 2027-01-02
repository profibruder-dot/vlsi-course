# Lecture 0: Set up your PC for chip design

**Say:** "Today we install everything needed to turn Verilog code into a chip layout. All tools are free. Go one step at a time, and do not skip the checks."

## What you need
- Windows 10 or 11 with WSL2, or Ubuntu 22.04 or newer
- 8 GB RAM or more
- About 15 GB free space (keep more if you can) and good internet

## Which tool does what
| Tool | Job |
|---|---|
| WSL / Ubuntu | Linux on your PC |
| Icarus Verilog | Tests the code |
| GTKWave | Shows waveforms |
| Yosys + Graphviz | Draws the gates |
| Docker | Runs the layout tools in a ready-made box |
| LibreLane | Code to layout (GDS) |
| Sky130 PDK | Factory rules and cell library |

---

## Step 1: Install Ubuntu (Windows only)
Open **PowerShell as administrator**:
```powershell
wsl --install -d Ubuntu
```
Restart the PC. Open **Ubuntu**, then make a username and password.

**Say:** "When you type the password, nothing appears. That is normal."

Check in PowerShell. VERSION must be 2:
```powershell
wsl -l -v
```

## Step 2: Update Ubuntu
All commands from here are typed in **Ubuntu**.
```bash
sudo apt update
sudo apt upgrade -y
```

## Step 3: Install the tools
```bash
sudo apt install -y git make build-essential python3 python3-dev python3-venv python3-pip python3-tk curl iverilog gtkwave yosys graphviz docker.io
```
Check:
```bash
iverilog -V | head -1
yosys -V
docker --version
```

## Step 4: Allow Docker without sudo
```bash
sudo usermod -aG docker $USER
```
Close Ubuntu. In PowerShell run `wsl --shutdown`. Open Ubuntu again. On a plain Ubuntu PC, restart instead.
```bash
sudo service docker start
docker run --rm hello-world
```
You should see **Hello from Docker!**

## Step 5: Install LibreLane
```bash
python3 -m venv ~/llvenv
~/llvenv/bin/pip install --upgrade pip
~/llvenv/bin/pip install librelane
~/llvenv/bin/librelane --version
```
**Say:** "venv is a separate box for Python packages, so they do not disturb the system."

## Step 6: Smoke test
```bash
~/llvenv/bin/librelane --dockerized --smoke-test
```
This downloads several GB the first time. **Pause the recording.** At the end it should say the smoke test passed. Warnings are normal; errors are not.

## Step 7: First chip
```bash
mkdir -p ~/vlsi_live/comb/01_half_adder
cd ~/vlsi_live/comb/01_half_adder
```
```bash
cat > half_adder.v << 'EOF'
module half_adder (input wire a, input wire b, output wire sum, output wire carry);
    assign sum   = a ^ b;
    assign carry = a & b;
endmodule
EOF
```
```bash
cat > half_adder_tb.v << 'EOF'
`timescale 1ns/1ps
module half_adder_tb;
  reg a, b;
  wire sum, carry;
  integer i;
  half_adder dut (.a(a), .b(b), .sum(sum), .carry(carry));
  initial begin
    $dumpfile("half_adder.vcd");
    $dumpvars(0, half_adder_tb);
    $monitor("a=%b b=%b sum=%b carry=%b", a, b, sum, carry);
    for (i = 0; i < 4; i = i + 1) begin
      {a, b} = i; #10;
    end
    $finish;
  end
endmodule
EOF
```
```bash
cat > config.json << 'EOF'
{
  "DESIGN_NAME": "half_adder",
  "VERILOG_FILES": "dir::half_adder.v",
  "CLOCK_PORT": null,
  "CLOCK_PERIOD": 10,
  "FP_SIZING": "absolute",
  "DIE_AREA": [0, 0, 60, 60]
}
EOF
```
```bash
cat > Makefile << 'EOF'
.RECIPEPREFIX := >
TOP = half_adder
LL = $(HOME)/llvenv/bin/librelane --dockerized

sim:
> iverilog -o sim.out $(TOP).v $(TOP)_tb.v && vvp sim.out
wave: sim
> gtkwave $(TOP).vcd
schematic:
> yosys -q -p "read_verilog $(TOP).v; prep -top $(TOP); show -format svg -prefix schematic $(TOP)"
> @if command -v explorer.exe >/dev/null; then explorer.exe schematic.svg || true; else xdg-open schematic.svg; fi
gds:
> $(LL) config.json
view:
> $(LL) --last-run --flow openinklayout config.json
EOF
```
```bash
make sim
make wave
make schematic
make gds
make view
```
**Say:** "Congratulations. You made your first chip layout."

---

## Errors and fixes

**Say:** "An error is normal. Read the first error line, fix one thing, and run again."

| You see | Why | Fix |
|---|---|---|
| `0x80370102` or "virtualization" | Virtualization is off | Turn on Intel VT-x or AMD-V in BIOS. Enable "Virtual Machine Platform" in Windows Features |
| `wsl --install` only shows help | WSL already exists | `wsl --install -d Ubuntu` or `wsl --update` |
| `Could not get lock` | Another update is running | Wait a few minutes, run again |
| `Unable to locate package` | Package list is old | `sudo apt update` |
| `permission denied ... docker.sock` | Group not active yet | Step 4, then `wsl --shutdown` |
| `Cannot connect to the Docker daemon` | Docker not running | `sudo service docker start`. With Docker Desktop, open it and turn on WSL integration |
| `externally-managed-environment` | pip used outside venv | Use `~/llvenv/bin/pip` |
| `ensurepip is not available` | venv package missing | `sudo apt install -y python3-venv`, then Step 5 |
| Build fails at `lln-libparse` | Build tools missing | `sudo apt install -y build-essential python3-dev`, then Step 5 |
| `librelane: command not found` | It is inside the venv | Use `~/llvenv/bin/librelane` |
| Download stops or times out | Weak internet | Run the same command again |
| `no space left on device` | Disk is full | Check `df -h`, free space |
| `cannot open display` (GTKWave) | WSL graphics is old | `wsl --update`, then `wsl --shutdown` |
| `No such file or directory` | Wrong folder | `pwd`, then `ls` |
| `No rule to make target` | A file is missing or misnamed | `ls` and compare the names |
| `missing separator` in Makefile | Paste changed the file | Create the Makefile again with the block above |
| `syntax error` in Verilog | Typing mistake | Check that line and the line above |
| `make gds` fails | Many reasons | Scroll up to the first `ERROR` line |

## Closing
**Say:** "Your PC is ready. In the next video we start with the first circuit. If you get an error, write the error line in the comments."
