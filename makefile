# Makefile for Tour d'Algorithms  Cuda Sorting  programs

# Compiler and flags
NVCC = nvcc
NVCCFLAGS = -03
PROGRAMS = thrust singlethread multithread 

# Default target: build all programs
all: $(PROGRAMS)

# thrust 
thrust: thrust.cu
	$(NVCC) $(NVCCFLAGS) $< -o $@

# singlethread 
singlethread: singlethread.cu
	$(NVCC) $(NVCCFLAGS)  $< -o $@

# multithread
multithread: multithread.cu
	$(NVCC) $(NVCCFLAGS)  $< -o $@


# Generate time for the sortng algorithms using runScript.sh
time: all
	./script.sh

# Generate plots using graphs.py
plots: test
	python3 graphs.py

# Clean up generated files
clean:
	rm -f $(PROGRAMS) timeData.csv *.png

.PHONY: all test plots clean
