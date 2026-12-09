# Activity 4 - Pseudocode

## Linear Search
```
FUNCTION linear_search(ids, target)
    count <- 0
    FOR i <- 0 TO LENGTH(ids) - 1
        count <- count + 1
        IF ids[i] = target
            RETURN i, count
    RETURN -1, count
```

## Binary Search
```
FUNCTION binary_search(ids, target)
    low <- 0
    high <- LENGTH(ids) - 1
    count <- 0

    WHILE low <= high
        count <- count + 1
        mid <- FLOOR((low + high) / 2)

        IF ids[mid] = target
            RETURN mid, count
        IF ids[mid] < target
            low <- mid + 1
        ELSE
            high <- mid - 1

    RETURN -1, count
```

## Main
```
ids <- [101, 105, 110, 115, 120]

PRINT linear_search(ids, 115)
PRINT binary_search(ids, 115)
```

## Dry Run
<img width="600" alt="image" src="https://github.com/user-attachments/assets/05910085-8190-4987-895d-0405509cd720" />
