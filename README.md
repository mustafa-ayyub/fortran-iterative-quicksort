# Fortran Iterative Quicksort

A stack-based, allocation-free quicksort implementation for safety-critical Fortran applications.

## About

This is an iterative quicksort that avoids recursion and dynamic allocation entirely. Built for environments where stack depth and heap usage must be deterministic—think avionics, control systems, or anywhere you can't afford runtime surprises.

## What's Inside

- **No recursion**: Manual stack with fixed depth
- **No allocations**: Caller provides all buffers
- **Pure procedures**: No side effects, optimizer-friendly
- **Generic interface**: Works on `INTEGER` and `REAL` arrays

## Structure
```
.
├── assets/
│   └── test_screenshot.png
├── src/
│   └── sorting_module.f90
├── test/
│   └── run_tests.f90
├── .gitignore
├── fpm.toml
├── gfortran.docker
└── README.md
```

## Building

We use Docker to get a consistent compiler environment (GFortran 15).

### One-time setup
```bash
docker build -t arch-gfortran -f gfortran.docker .
```

### Enter the container

**Linux/macOS:**
```bash
docker run --rm -it -v "$(pwd):/opt" arch-gfortran
```

**Windows (PowerShell):**
```powershell
docker run --rm -it -v "${PWD}:/opt" arch-gfortran
```

### Option 1: FPM (easiest)
```bash
fpm test
```

Done. It compiles and runs the tests.

### Option 2: Manual build

If you want to see what's happening under the hood:
```bash
# Compile module
gfortran -c src/sorting_module.f90 -J. -o sorting_module.o

# Compile tests
gfortran -c test/run_tests.f90 -I. -o run_tests.o

# Link
gfortran sorting_module.o run_tests.o -o run_tests

# Run
./run_tests
```

## Testing

The test suite covers:

- Random arrays
- Already sorted data
- Reverse sorted (worst case)
- Duplicates
- Single element
- Empty arrays

Each test prints `PASS` or `FAIL` plus a before/after snapshot.

### Test Output

![Test Results](assets/test_screenshot.png)

## Why This Exists

Standard quicksort recursion can blow your stack on pathological inputs. Dynamic allocation means unpredictable memory behavior. This implementation sidesteps both issues for systems that can't tolerate either.

## License

Do whatever you want with it.