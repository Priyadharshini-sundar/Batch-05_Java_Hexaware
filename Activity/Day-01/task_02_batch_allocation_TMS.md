# TASK 2 - Pseudocode
```
FUNCTION allocate(n, capacity)
    remaining <- COPY(capacity)
    allocation <- empty list for each batch

    FOR i <- 1 TO n
        FOR j <- 0 TO LENGTH(capacity) - 1
            IF remaining[j] > 0
                ADD "L" + i TO allocation[j]
                remaining[j] <- remaining[j] - 1
                BREAK

    RETURN allocation, remaining

capacity <- [5, 4, 6]
n <- 12
PRINT allocate(n, capacity)
```
## Dry Run
<img width="600" alt="image" src="https://github.com/user-attachments/assets/9a05e91f-6730-4ad5-b37a-da71c4a6c510" />
