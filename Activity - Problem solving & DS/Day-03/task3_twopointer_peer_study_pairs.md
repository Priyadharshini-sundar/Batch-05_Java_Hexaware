# Task 3 - Peer-Study Pairs

## Pseudocode
```text
Function find_pair(a,target)
    l <- 0
    r <- length(a)-1

    While l < r
        s <- a[l]+a[r]

        If s = target Then
            Return a[l],a[r]
        Else If s < target Then
            l <- l+1
        Else
            r <- r-1

    Return "No pair"
```

## Dry Run
```text
a = [48,55,62,70,77,85,93]
target = 140

l = 0, r = 6

Step 1:
48+93 = 141
141 > 140
r = 6-1 = 5

Step 2:
48+85 = 133
133 < 140
l = 0+1 = 1

Step 3:
55+85 = 140
140 = 140 -> Found
```

## Output
```text
55,85
```
