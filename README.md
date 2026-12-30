# Data Structures & Algorithms in Pure C17

A from-scratch, memory-safe implementation of core Data Structures and Algorithms in portable **ISO C17** (aligned with the **GGSIPU BCA 106** curriculum). Every data structure is built using raw pointers, custom `struct` ADTs, and manual heap memory management (`malloc`, `calloc`, `realloc`, `free`)—with zero Turbo C dependencies and zero C++ STL abstractions.

---

## Engineering Standards & Build Gate

Every `.c` file in this repository is compiled with strict warnings (`-Wall -Wextra`) and verified through **two separate runtime memory-safety checks** on Linux/WSL2 (Ubuntu):

```bash
# 1. AddressSanitizer + UndefinedBehaviorSanitizer (out-of-bounds, use-after-free, UB, leaks)
make san FILE=01-complexity-adt/fib_benchmark.c

# 2. Valgrind (uninitialized memory reads & complete heap teardown verification)
make vg FILE=01-complexity-adt/fib_benchmark.c

# Clean compiled binaries
make clean
```

### Core Implementation Rules
* **Strict Portability:** Standard ISO C17 (`-std=c17`), `int main(void)`, safe `fgets()` input, and standard headers (`<stdio.h>`, `<stdlib.h>`, `<stdbool.h>`, `<stdint.h>`).
* **Zero Memory Leaks:** Every dynamically allocated structure includes a dedicated teardown routine (`freeList`, `freeTree`, `freeGraph`, `freeTable`) verified under Valgrind.
* **Explicit Pointer Mechanics:** Uses double pointers (`struct Node **head`) and opaque ADT interfaces rather than global state.

---

## Repository Structure & Progress

### Unit I — Complexity, Arrays, DMA & Linked Lists
| Module | Topics & Implementations | Status | Directory |
| :--- | :--- | :---: | :--- |
| **01** | Algorithm Design Techniques, Time-Space Trade-off Benchmarks, Opaque ADTs, Asymptotics ($O, \Omega, \Theta$), Master's Theorem | `[ ]` | `01-complexity-adt/` |
| **02** | 1D/2D/Multi-Dim Arrays, Row/Col-Major Address Verification, Sparse Matrices (3-Tuple Fast Transpose, Linked Rep), Static vs. Dynamic Memory Allocation | `[ ]` | `02-arrays-sparse-dma/` |
| **03** | Singly Linked List (`Node **head`), Doubly Linked List, Circular Linked List (Create, Insert, Delete, Modify, Search, Reverse) | `[ ]` | `03-linked-lists/` |
| **04** | Header Linked Lists (Grounded & Circular), Merging Sorted Lists & In-Place Linked List Merge Sort | `[ ]` | `04-header-ll-sort/` |

### Unit II — Searching, Sorting, Stacks, Queues & Hashing
| Module | Topics & Implementations | Status | Directory |
| :--- | :--- | :---: | :--- |
| **05** | Linear & Overflow-Safe Binary Search, Selection, Bubble, Insertion, Merge Sort, Quicksort (Lomuto & Hoare), Stability & Complexity Benchmarks | `[ ]` | `05-search-sort/` |
| **06** | Static (Array) & Dynamic (Linked) Stacks, Infix/Prefix/Postfix Conversion (`Prefix ↔ Postfix`) & Expression Evaluation | `[ ]` | `06-stacks-polish/` |
| **07** | Linear Queue, Circular Queue (Array & Linked), Circular Deque, Min-Heap vs. Sorted-LL Priority Queue | `[ ]` | `07-queues-pq/` |
| **08** | Hash Functions, Separate Chaining & Double Hashing (with `DELETED` Tombstone Probing) | `[ ]` | `08-hashing/` |

### Unit III — Trees, Traversals, BST, AVL & B-Trees
| Module | Topics & Implementations | Status | Directory |
| :--- | :--- | :---: | :--- |
| **09** | Tree Memory Representations (Array & Linked), Complete/Full/Strict Binary Trees, Expression Binary Trees & Evaluation | `[ ]` | `09-binary-trees/` |
| **10** | Recursive & Non-Recursive (Explicit Stack) Traversals, Binary Search Tree (Search, Insert, 3-Case Delete) | `[ ]` | `10-traversals-bst/` |
| **11** | AVL Trees (LL/RR/LR/RL Rotations, Insert & Delete), M-Way Search Trees & Order-4/5 B-Trees | `[ ]` | `11-avl-btrees/` |

### Unit IV — Graphs, Shortest Paths & Trade-Off Analysis
| Module | Topics & Implementations | Status | Directory |
| :--- | :--- | :---: | :--- |
| **12** | Adjacency Matrix, Adjacency List, Incidence Matrix, BFS & DFS (with Disconnected Graph Handling) | `[ ]` | `12-graphs-bfs-dfs/` |
| **13** | Minimum Spanning Trees: Prim's Algorithm & Kruskal's Algorithm (Disjoint Set Union with Path Compression) | `[ ]` | `13-mst/` |
| **14** | Dijkstra's Algorithm, Bellman-Ford (Negative-Cycle Detection), Boolean Warshall's Transitive Closure & Floyd-Warshall | `[ ]` | `14-shortest-paths/` |
| **15** | Full C17 Hygiene Audit & Real-World Data Structure Trade-Off Matrix | `[ ]` | `15-tradeoff-audit/` |

---

## Tech Stack & Tooling
* **Language:** ISO C17
* **Compiler:** GCC (WSL2 / Ubuntu)
* **Verification:** AddressSanitizer (`ASan`), UndefinedBehaviorSanitizer (`UBSan`), Valgrind, GDB