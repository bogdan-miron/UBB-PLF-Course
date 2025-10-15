## insert_at/4
Insert element at position N in a list (1-indexed).

**Usage:**
```prolog
insert_at(x, [a,b,c], 2, Result).
% Result = [a,x,b,c]
```

**How it works:**
- Position 1: prepend element to list
- Position N: keep first element, recursively insert at position N-1 in rest of list

**Trace example:**
```
insert_at(x, [a,b,c], 3, R)
  → [a | insert_at(x, [b,c], 2, R1)]
    → [a,b | insert_at(x, [c], 1, R2)]
      → [a,b | [x,c]]
Result: [a,b,x,c]
```

## gcd/3
Calculate greatest common divisor of two numbers (Euclidean algorithm).

**Usage:**
```prolog
gcd(48, 18, GCD).
% GCD = 6
```

**How it works:**
- If B = 0, then GCD = A
- Otherwise: GCD(A, B) = GCD(B, A mod B)

**Trace example:**
```
gcd(48, 18, G)
  → gcd(18, 12, G)  % 48 mod 18 = 12
    → gcd(12, 6, G)  % 18 mod 12 = 6
      → gcd(6, 0, G)  % 12 mod 6 = 0
        → G = 6
```

## gcd_list/2
Calculate GCD of all numbers in a list.

**Usage:**
```prolog
gcd_list([48, 18, 12], GCD).
% GCD = 6
```

**How it works:**
- Single element: GCD is that element
- Multiple elements: GCD(head, GCD(rest))

**Trace example:**
```
gcd_list([48, 18, 12], G)
  → gcd(48, gcd_list([18, 12], G1), G)
    → gcd(48, gcd(18, gcd_list([12], G2), G1), G)
      → gcd(48, gcd(18, 12, G1), G)
        → gcd(48, 6, G)
          → G = 6
```
