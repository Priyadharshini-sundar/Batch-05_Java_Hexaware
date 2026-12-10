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
```text
a = [42,17,35,8,26]

Pass 1: key = 17
42 > 17 -> Shift 42
[17,42,35,8,26]

Pass 2: key = 35
42 > 35 -> Shift 42
17 < 35 -> Insert
[17,35,42,8,26]

Pass 3: key = 8
42,35,17 > 8 -> Shift
[8,17,35,42,26]

Pass 4: key = 26
42,35 > 26 -> Shift
17 < 26 -> Insert
[8,17,26,35,42]

Comparisons = 1+2+3+3 = 9
```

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
```text
[42,17,35,8,26]
        /       \
   [42,17]    [35,8,26]
    /   \      /    \
  [42] [17]  [35]  [8,26]
                    /  \
                   [8] [26]

Merge:
42 > 17 -> [17,42]
8 < 26  -> [8,26]
35 > 8 and 26 -> [8,26,35]

Final merge:
17 > 8  -> Take 8
17 < 26 -> Take 17
42 > 26 -> Take 26
42 > 35 -> Take 35
Copy 42

Comparisons = 1+1+2+4 = 8
```

## Output
```text
Insertion Sort: [8,17,26,35,42]
Merge Sort:     [8,17,26,35,42]
```
