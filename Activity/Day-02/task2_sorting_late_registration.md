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
```text
a = [101,104,108,115,120]
x = 110

Append 110
[101,104,108,115,120,110]

j = 6-2 = 4

120 > 110 -> Shift
[101,104,108,115,120,120]
j = 3

115 > 110 -> Shift
[101,104,108,115,115,120]
j = 2

108 > 110 -> False

a[j+1] = a[3] = 110
Total shifts = 2
```

## Output
```text
[101,104,108,110,115,120]
```
