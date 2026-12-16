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
<img width="600" alt="image" src="https://github.com/user-attachments/assets/b23fcaf2-2b93-49c1-b3c8-4f0ca9cf95ab" />

