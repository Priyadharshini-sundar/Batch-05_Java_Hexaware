# Activity 2 - Pseudocode
```
FUNCTION pair_sum(num, target)
    count <- 0
    n <- LENGTH(num)

    FOR i <- 0 TO n - 1
        FOR j <- i + 1 TO n - 1
            count <- count + 1

            IF num[i] + num[j] = target
                PRINT num[i], num[j]
                RETURN
    PRINT "No pair found"

num <- [2, 7, 4, 6]
target <- 10
pair_sum(num, target)
```
## Dry Run
<img width="600" alt="image" src="https://github.com/user-attachments/assets/f5e5f5fa-1074-4842-a557-481734a65e8e" />
