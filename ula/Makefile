# Makefile para ula 

# configurações 

WIDTH = 8
WORK_LIB = work
SIM_EXE = simv

# arquivo

RTL_FILES = rtl/ula_pkg.sv rtl/ula.sv
TB_FILES = tb/tb_ula.sv
ALL_FILES = $(RTL_FILES) $(TB_FILES)

# COMANDO PARA AS FERRAMENTAS DE TESTE 

VLOGAN = vlogan
VCS = vcs
VERDI = verdi


# tags principais 

all: clena compile simulate 

compile: 
		mkdir -p $(WORK_LIB)
	$(VLOGAN) -sverilog -work $(WORK_LIB) $(ALL_FILES)
	$(VCS) -sverilog -work $(WORK_LIB) $(ALL_FILES) -o $(SIM_EXE)

simulate: 
		./$(SIM_EXE)

verdi:

		$(VERDI) -sverilog $(ALL_FILES) &

wave:

	gtkwave tb_ula.vcd
clean:

	rm -rf $(WORK_LIB) csrc *.vpd *.log *.key $(SIM_EXE) *.daidir verdiLog tb_ula.vcd

.PHONY: all compile simulate verdi wave clean

