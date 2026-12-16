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
<img width="600" alt="image" src="https://github.com/user-attachments/assets/3f9f9068-5bb7-4766-8ab1-d307a5d725c6" />
