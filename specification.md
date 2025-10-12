# Linked List Recursive Operations

## Problem Statement
Need to implement 2 operations on a linked list using recursion:
- Invert/reverse the list
- Find max element

**Constraints:** no STL, no python built-ins (append, len, slicing etc), must be recursive

## Data Structures

### Node (Nod)
```python
class Nod:
    e = element value
    urm = pointer to next node
```

### List (Lista)
```python
class Lista:
    prim = pointer to first node
```

## Solution 1: List Inversion

### Function: `inversare(lista)`
Inverts the entire list by calling the recursive helper

### Function: `inversare_rec(nod_curent, nod_precedent)`
**How it works:**
- Takes current node and previous node as params
- Base case: if current is None, return previous (new head)
- Recursive: save next node, reverse the link (current.urm = previous), recurse with next node

**Example:**
```
Original: 1->2->3->None
After: 3->2->1->None
```

Basically we're reversing pointers as we go down the list recursively

## Solution 2: Maximum Element

### Function: `maxim(lista)`
Entry point - handles empty list case, returns None if empty

### Function: `maxim_rec(nod, max_curent)`
**How it works:**
- Base case: if node is None, return the max we found so far
- Recursive: compare current element with max, update if bigger, recurse to next node

**Example:**
```
List: 5->2->8->3
max_rec(5, 5) -> max_rec(2, 5) -> max_rec(8, 8) -> max_rec(3, 8) -> returns 8
```

## Time Complexity
- Inversion: O(n) - visits each node once
- Maximum: O(n) - visits each node once
