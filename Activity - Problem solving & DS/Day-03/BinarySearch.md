# Binary Search - Pseudocode
```
FUNCTION binary_search(a, target)
    n <- LENGTH(a)
    low <- 0
    high <- n - 1
    WHILE low <= high
        mid <- FLOOR((low + high) / 2)

        IF a[mid] = target THEN
            RETURN mid
        ELSE IF a[mid] < target THEN
            low <- mid + 1
        ELSE
            high <- mid - 1
    RETURN -1

a <- [101, 104, 108, 112, 115, 120, 133, 140]
PRINT binary_search(a, 120)
```
## Dry Run
<img width="600" alt="image" src="https://github.com/user-attachments/assets/61d97e22-340b-44d6-8a0c-f3eb9bcf09a8" />
