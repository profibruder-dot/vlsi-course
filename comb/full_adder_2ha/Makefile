.RECIPEPREFIX := >
TOP = $(shell python3 -c "import json;print(json.load(open('config.json'))['DESIGN_NAME'])")
SRC = $(filter-out %_tb.v,$(wildcard *.v))
LL = $(HOME)/llvenv/bin/librelane --dockerized

help:
> @echo "make sim | wave | schematic | gds | view"
sim:
> iverilog -o sim.out $(SRC) $(TOP)_tb.v && vvp sim.out
wave: sim
> gtkwave $(TOP).vcd
schematic:
> yosys -q -p "read_verilog $(SRC); prep -top $(TOP); show -format svg -prefix schematic $(TOP)"
> @if command -v explorer.exe >/dev/null; then explorer.exe schematic.svg || true; else xdg-open schematic.svg; fi
gds:
> $(LL) config.json
view:
> $(LL) --last-run --flow openinklayout config.json
