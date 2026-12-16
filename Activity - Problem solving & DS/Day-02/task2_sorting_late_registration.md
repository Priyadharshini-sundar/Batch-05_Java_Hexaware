# Task 2 - Late Registration

## Pseudocode
```text
Function insert_sorted(a,x)
    Append x to a
    j <- length(a)-2

    While j >= 0 AND a[j] > x
        a[j+1] <- a[j]
        j <- j-1

    a[j+1] <- x
    Return a
```

## Dry Run
<img width="600" alt="image" src="https://github.com/user-attachments/assets/67428a5b-4687-456f-bb81-b84b460da26b" />

