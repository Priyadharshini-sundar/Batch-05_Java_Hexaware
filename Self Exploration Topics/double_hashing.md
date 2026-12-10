# Double Hashing

Double hashing uses two hash functions to resolve collisions.

h1(key) = key MOD size
h2(key) = 1 + (key MOD (size-1))

index = (h1 + i*h2) MOD size

## Pseudocode
```text
size <- 7
table <- 7 empty slots

Function insert(key)
    h1 <- key MOD size
    h2 <- 1 + key MOD (size-1)

    For i <- 0 to size-1
        index <- (h1+i*h2) MOD size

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
h1 = 10 MOD 7 = 3
h2 = 1 + (10 MOD 6) = 5

i = 0
(3+0*5) MOD 7 = 3
Place 10 at index 3

Insert 17:
h1 = 17 MOD 7 = 3
h2 = 1 + (17 MOD 6) = 6

i = 0
(3+0*6) MOD 7 = 3 -> Collision

i = 1
(3+1*6) MOD 7 = 2
Place 17 at index 2

Insert 24:
h1 = 24 MOD 7 = 3
h2 = 1 + (24 MOD 6) = 1

i = 0
(3+0*1) MOD 7 = 3 -> Collision

i = 1
(3+1*1) MOD 7 = 4
Place 24 at index 4
```

## Output
```text
Index: 0   1   2   3   4   5   6
Value: -   -  17  10  24   -   -
```
