# Try It Yourself - Code Two Sorts

## Insertion Sort - Pseudocode
```text
Function insertion_sort(a)
    For i <- 1 to length(a)-1
        key <- a[i]
        j <- i-1

        While j >= 0 AND a[j] > key
            a[j+1] <- a[j]
            j <- j-1

        a[j+1] <- key
    Return a
```

## Dry Run
<img width="600" alt="image" src="https://github.com/user-attachments/assets/6c5a8a2d-4209-4bb1-9761-c1fd8dceee66" />


## Merge Sort - Pseudocode
```text
Function merge_sort(a)
    If length(a) <= 1 Then
        Return a

    m <- length(a) DIV 2
    l <- merge_sort(a[0:m])
    r <- merge_sort(a[m:end])

    Return merge(l,r)

Function merge(l,r)
    i <- 0
    j <- 0
    b <- empty list

    While i < length(l) AND j < length(r)
        If l[i] <= r[j] Then
            Append l[i] to b
            i <- i+1
        Else
            Append r[j] to b
            j <- j+1

    Append remaining elements to b
    Return b
```

## Dry Run
<img width="600" alt="image" src="https://github.com/user-attachments/assets/3882c1f9-b8a9-45fc-8438-46c31bc86508" />

## Output
```text
Insertion Sort: [8,17,26,35,42]
Merge Sort:     [8,17,26,35,42]
```
