# Fortran Iterative Quicksort

## Overview
This repository contains a high-performance, **iterative Quicksort** implementation compliant with strict safety standards:
* **Recursion-free**: Uses a manual stack to prevent stack overflow.
* **Allocation-free**: Zero dynamic memory allocation (`ALLOCATE`) inside the module.
* **Side-effect free**: All procedures are `PURE`.

## Requirements
* Docker (for the standardized build environment)
* GNU Fortran 15 (provided via Docker)

## Quick Start
1. **Build the Environment**:
   ```bash
   docker build -t arch-gfortran -f gfortran.docker.