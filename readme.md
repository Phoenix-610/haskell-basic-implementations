# Basic Haskell

**Author:** Tarun Kumar Chaudhary  

## Introduction

This repository contains three Haskell implementations demonstrating fundamental algorithms and functional programming concepts:

- **Square Root Calculation** using Binary Search
- **Fibonacci Sequence** using Iterative Approach  
- **Optimized QuickSort** using filter

Each program showcases efficient computational techniques with detailed time complexity analysis and compilation instructions.

## Programs Overview

### 1. Square Root Calculation

Computes the square root of a given number using a binary search algorithm with precision up to five decimal places.

#### Algorithm
- **Input validation:** Returns error for negative numbers, 0 for zero input
- **Binary search:** Searches between 0 and n until the difference between low and high values is within defined precision
- **Precision:** Accurate to five decimal places

#### Time Complexity
- **O(log n)** - Binary search halves the search space in each iteration

#### Usage
```bash
# Compile
ghc -o squareRoot squareRoot.hs

# Run
./squareRoot
```

### 2. Fibonacci Sequence

Efficiently computes Fibonacci numbers using an iterative helper function approach.

#### Algorithm
- **Base cases:** fib(0) = 0, fib(1) = 1
- **Iterative computation:** Helper function calculates each Fibonacci number iteratively
- **Optimized approach:** Avoids redundant calculations common in naive recursive implementations

#### Time Complexity
- **O(n)** - Each Fibonacci number is calculated exactly once

#### Usage
```bash
# Compile
ghc -o fibonacci fibonacci.hs

# Run
./fibonacci
```

### 3. QuickSort Algorithm

Implementation of QuickSort using Haskell's `filter` function for elegant partitioning.

#### Algorithm
- **Pivot selection:** First element chosen as pivot
- **Partitioning:** Uses `filter` to separate elements ≤ pivot and > pivot
- **Recursive sorting:** Recursively sorts both partitions
- **Concatenation:** Combines sorted partitions with pivot

#### Time Complexity
- **Best/Average case:** O(n log n)
- **Worst case:** O(n²) - occurs with already sorted input without pivot optimization

#### Usage
```bash
# Compile
ghc -o quickSort quickSort.hs

# Run
./quickSort
```

## Getting Started

### Prerequisites
- GHC (Glasgow Haskell Compiler) installed
- Basic understanding of Haskell syntax

### General Compilation Steps
1. Save each program in its respective `.hs` file
2. Use `ghc` to compile with the `-o` flag for output naming
3. Execute the generated binary

### File Structure
```
.
├── squareRoot.hs
├── fibonacci.hs
├── quickSort.hs
└── README.md
```

## Key Learning Concepts

### Functional Programming Paradigms
- **Recursion:** Fundamental to all three implementations
- **Higher-order functions:** Demonstrated in QuickSort's use of `filter`
- **Immutability:** All functions work with immutable data structures
- **Pattern matching:** Used for base case handling

### Algorithm Design Techniques
- **Divide and conquer:** Binary search and QuickSort
- **Dynamic programming principles:** Iterative Fibonacci
- **Search space optimization:** Binary search efficiency

### Performance Analysis
Each implementation includes detailed time complexity analysis, highlighting the efficiency gains from thoughtful algorithm design in functional programming contexts.

## Conclusion

These Haskell implementations demonstrate the elegance and efficiency of functional programming approaches to classic algorithmic problems. They showcase how functional paradigms like recursion, higher-order functions, and immutable data structures can lead to both readable and performant code.

The programs serve as excellent examples for understanding:
- Numerical computation techniques
- Sequence generation algorithms  
- Efficient sorting implementations
- Time complexity analysis in functional programming

