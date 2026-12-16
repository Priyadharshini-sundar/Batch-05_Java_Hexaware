# Task 1 - Pseudocode
```
FUNCTION find_id(a, key)
    l <- 0
    h <- LENGTH(a) - 1

    WHILE l <= h
        m <- FLOOR((l + h) / 2)

        IF a[m].id = key
            RETURN a[m].name
        ELSE IF a[m].id < key
            l <- m + 1
        ELSE
            h <- m - 1

    RETURN "not registered"

a <- [(101, "Anu"), (104, "Bala"),
      (108, "Chitra"), (112, "Dev"),
      (115, "Esha"), (120, "Farah"),
      (123, "Gopal"), (130, "Hari")]

PRINT find_id(a, 115)
PRINT find_id(a, 999)
```
## Dry Run
<img width="400" alt="image" src="https://github.com/user-attachments/assets/210810cb-3b7b-4651-8ffb-fbd1973a05be" />
<img width="400" alt="image" src="https://github.com/user-attachments/assets/e57c2d8e-89ef-472d-9132-98ce617c9d7f" />
