# Machine Learning-Based Cache Replacement Policies for Modern Multicore Processor Architectures

EE 462 Final Project

## Author

Ricardo Ramirez

Klipsch School of Electrical and Computer Engineering

New Mexico State University

---

## Project Objective

This project investigates the effectiveness of traditional and machine-learning-inspired 
cache replacement policies using the CHampSim architectural simulator.

The following traditional cache replacement policies were evaluated:

- LRU (Least-Recently-Used)
- SRRIP (Static Re-Reference Interval Prediction)
- DRRIP (Dynamic Re-Reference Interval Prediction)
- SHiP (Signature-Based Hit Predictor)

The following advanced replacement policies were evaluated:

- Reinforcement Learned Replacement (RLR)
- Hawkeye

Performance was evaluated using:

- IPC (Instructions Per Cycle)
- LLC MPKI (Last-Level Cache Misses Per Thousand Instructions)
- LLC Miss Rate
- Geometric Mean Speedup

Benchmark workloads used:

- perlbench
- mcf
- lbm
- omnetpp
- leela
- fotonik3d

---

## Repository Structure

```text
report/
    Final Project Report

figure/
    Experimental Result Figures

matlab/
    MATLAB Scripts Used To Generate Plots

data/
    Simulation Datasets

champsim_modifications/
    Modified ChampSim files including:
    - Hawkeye implementation
    - RLR implementation
    - Configuration files
```

---

## Dependencies

The project was developed using:

- Ubuntu Linux
- ChampSim
- Python 3
- MATLAB

Benchmark traces used:

- 600.perlbench_s-210B
- 605.mcf_s-665B
- 619.lbm_s-4268B
- 620.omnetpp_s-874B
- 641.leela_s-800B
- 649.fotonik3d_s-1176B

---

## Installation and Setup

### Step 1

Install ChampSim

### Step 2

Copy the contents of:

```text
champsim_modifications/replacement/
```

into the ChampSim replacement directory.

### Step 3

Copy:

```text
hw_configs.json
```

from:

```text
champsim_modifications/
```

into the configuration directory used by ChampSim.

### Step 4

Generate build files:

```bash
./config.sh hw_configs.json
```

### Step 5

Compile ChampSim:

```bash
make -j$(nproc)
```

---

## Running Simulations

Example command for running Hawkeye:

```bash
python3 scripts/run_all.py \
    --champsim ~/ChampSim \
    --traces ~/traces \
    --only llc_hawkeye
```

Example command for running SHiP:

```bash
python3 scripts/run_all.py \
    --champsim ~/ChampSim \
    --traces ~/traces \
    --only llc_ship
```

Example command for running RLR:

```bash
python3 scripts/run_all.py \
    --champsim ~/ChampSim \
    --traces ~/traces \
    --only llc_rlr
```

---

## Results Summary

The strongest overall traditional replacement policy was ShiP, which achieved:

- Lowest LLC MPKI
- Lowest LLC Miss Rate
- Highest Geometric mean Speedup

Hawkeye achieved:

- Highest Average IPC
- Nearly identical Geometric mean Speedup to SHiP

The preliminary RLR implementation was successfully integrated into ChampSim and 
evaluated across all benchmark traces, but produced lower performance than ShiP 
and Hawkeye.

Detailed results and analysis are available in:

```text
report/
```

---

## Repository Contents

Included in this repository:

- Final Report PDF
- MATLAB source files
- Raw and processed datasets
- Experimental figures 
- Hawkeye implementation
- RLR implementation
- ChampSim configurations files

