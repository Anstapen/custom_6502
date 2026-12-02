# Chapter 1, GateMate A1-EVB version.
#   make gate             build the one-gate circuit
#   make gates            build the six gates, one per LED
#   make blink            build the blinking LED
#   make flash-gate       send it to the board (lost at power-off)
#   make keep-gate        write it into the board's flash memory instead

BUILD ?= build
DEVICE = CCGM1A1
FREQ   = 10
CABLE  = dirtyJtag
CONSTRAINT_FILE ?= gatemateA1_evb
DESIGNS = gate gates blink

$(DESIGNS): %: $(BUILD)/%.bit

$(BUILD)/%.json: %.v
	mkdir -p $(BUILD)
	yosys -q -p "read_verilog $<; synth_gatemate -top top -luttree -nomx8 -json $@"

$(BUILD)/%_impl.txt: $(BUILD)/%.json $(CONSTRAINT_FILE).ccf
	nextpnr-himbaechel --device $(DEVICE) --json $< \
		--vopt ccf=$(CONSTRAINT_FILE).ccf --vopt out=$@ --freq $(FREQ) --router router2

$(BUILD)/%.bit: $(BUILD)/%_impl.txt
	gmpack $< $@

$(addprefix flash-,$(DESIGNS)): flash-%: $(BUILD)/%.bit
	openFPGALoader -c $(CABLE) $<

clean:
	rm -rf $(BUILD)

.PHONY: $(DESIGNS) $(addprefix flash-,$(DESIGNS)) clean
.PRECIOUS: $(BUILD)/%.json $(BUILD)/%_impl.txt
