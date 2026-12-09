# Activity 3 - Pseudocode
```
FUNCTION count_pairs(num, target)
    count <- 0
    n <- LENGTH(num)

    FOR i <- 0 TO n - 1
        FOR j <- i + 1 TO n - 1
            IF num[i] + num[j] = target
                count <- count + 1

    RETURN count

PRINT count_pairs([1, 5, 3, 7, 9, 2], 10)
```
## Dry Run
<img width="500" alt="image" src="https://github.com/user-attachments/assets/abcb8778-4b49-4b2f-b9e5-7f3b76fa6dd9" />
