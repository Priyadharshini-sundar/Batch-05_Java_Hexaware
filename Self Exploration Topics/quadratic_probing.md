# Quadratic Probing

Quadratic probing is a collision resolution technique in hashing that uses squared increments to find an empty slot.

Formula:
index = (key MOD size + i*i) MOD size

## Pseudocode
```text
size <- 7
table <- 7 empty slots

Function insert(key)
    For i <- 0 to size-1
        index <- (key MOD size + i*i) MOD size

        If table[index] = Empty Then
            table[index] <- key
            Return

    Print "Insertion failed"
```

## Dry Run
```text
Input: [10,17,24]
size = 7

Insert 10:
i = 0
(10 MOD 7 + 0*0) MOD 7
= 3
Place 10 at index 3

Insert 17:
i = 0
(3+0) MOD 7 = 3 -> Collision

i = 1
(3+1) MOD 7 = 4
Place 17 at index 4

Insert 24:
i = 0
(3+0) MOD 7 = 3 -> Collision

i = 1
(3+1) MOD 7 = 4 -> Collision

i = 2
(3+4) MOD 7 = 0
Place 24 at index 0
```

## Output
```text
Index:  0   1   2   3   4   5   6
Value: 24   -   -  10  17   -   -
```
