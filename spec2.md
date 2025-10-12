### 1. `insert_at/4` - Insert Element at Position
**Signature:** `insert_at(Element, List, Position, Result)`

**Purpose:** Inserts an element into a list at a specified position (1-indexed).

**Flow:**
```
Base Case (Position = 1):
  insert_at(E, L, 1, [E|L])
  └─> Prepend element E to list L

Recursive Case (Position > 1):
  insert_at(E, [H|T], N, [H|R])
  ├─> Verify N > 1
  ├─> Calculate N1 = N - 1
  ├─> Keep head H in result
  └─> Recurse on tail T with decremented position
```

**Examples:**
- `insert_at(5, [1,2,3,4], 3, R)` → `R = [1, 2, 5, 3, 4]`
- `insert_at(x, [a,b,c], 1, R)` → `R = [x, a, b, c]`

---

### 2. `gcd/` - Greatest Common Divisor (Two Numbers)
**Signature:** `gcd(A, B, GCD)`

**Purpose:** Calculates GCD of two positive integers using Euclidean algorithm.

**Flow:**
```
Base Case (B = 0):
  gcd(A, 0, A)
  └─> GCD is A (when A > 0)

Recursive Case (B > 0):
  gcd(A, B, GCD)
  ├─> Verify B > 0
  ├─> Calculate R = A mod B
  └─> Recurse: gcd(B, R, GCD)
```

---

### 3. `gcd_list/2` - GCD of a List
**Signature:** `gcd_list(List, GCD)`

**Purpose:** Calculates GCD of all elements in a list.

**Flow:**
```
Base Case (Single Element):
  gcd_list([X], X)
  └─> GCD of one element is itself (X > 0)

Recursive Case (Multiple Elements):
  gcd_list([H|T], GCD)
  ├─> Recursively find GCD_T of tail T
  └─> Calculate GCD of head H and GCD_T
```

**Example:**
- `gcd_list([12, 18, 24], GCD)` → `GCD = 6`

---