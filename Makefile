# Professional Makefile for the Duffing-Lyapunov Solver
# --------------------------------------------------------------------------------------------------

# Compiler and Flags
FC = gfortran
# Optimization Flags (O3, Native Architecture, Fast Math, Link-Time Optimization)
FFLAGS = -O3 -march=native -ffast-math -flto -Wall
# Directories
SRC_DIR = src
OBJ_DIR = obj
BIN = program
INPUT_FILE = input/parametros.csv

# Source files (all located in src/)
SRCS = $(SRC_DIR)/parameters.f90 \
       $(SRC_DIR)/io.f90 \
       $(SRC_DIR)/init.f90 \
       $(SRC_DIR)/ode.f90 \
       $(SRC_DIR)/integrator.f90 \
       $(SRC_DIR)/lyapunov.f90 \
       $(SRC_DIR)/main.f90

# Object files (Generated objects will be stored in obj/, in correct dependency order)
OBJS = $(OBJ_DIR)/parameters.o \
       $(OBJ_DIR)/io.o \
       $(OBJ_DIR)/init.o \
       $(OBJ_DIR)/ode.o \
       $(OBJ_DIR)/integrator.o \
       $(OBJ_DIR)/lyapunov.o \
       $(OBJ_DIR)/main.o

# --------------------------------------------------------------------------------------------------
# TARGETS

# Default target: Build the project
all: setup $(BIN)

# Create object directory if it doesn't exist
setup:
	mkdir -p $(OBJ_DIR)

# Link the executable
$(BIN): $(OBJS)
	@echo "--> Linking executable: $@"
	$(FC) $(FFLAGS) -o $@ $^

# Generic rule: Compile source files to objects
# -I$(OBJ_DIR) and -J $(OBJ_DIR) are crucial: 
# -I specifies where to look for .mod files (dependencies)
# -J specifies where to place newly generated .mod files
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.f90
	@echo "--> Compiling module: $<"
	$(FC) $(FFLAGS) -c $< -o $@ -I$(OBJ_DIR) -J $(OBJ_DIR)

# Helper: Setup input and run the simulation
run: all
	@echo "------------------------------------------------------------------"
	@echo "--> Copying input parameters to root for execution..."
	@cp $(INPUT_FILE) .
	@echo "--> Running simulation (./$(BIN))..."
	@./$(BIN)
	@echo "--> Simulation finished. Check the *.DAT files."
	@echo "------------------------------------------------------------------"

# Clean build files and outputs
clean:
	@echo "--> Cleaning up build files and outputs..."
	rm -rf $(OBJ_DIR) $(BIN) *.mod *.DAT teste.csv

.PHONY: all clean setup run