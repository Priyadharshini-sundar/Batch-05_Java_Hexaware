# Try It Yourself - Longest Attendance Streak

## Pseudocode
```text
Function longest_streak(a)
    count <- 0
    best <- 0
    end <- 0

    For i <- 0 to length(a)-1
        If a[i] = 1 Then
            count <- count+1
            If count > best Then
                best <- count
                end <- i+1
        Else
            count <- 0

    If best = 0 Then
        Return 0,Null,Null

    start <- end-best+1
    Return best,start,end
```

## Dry Run
```text
Example: a = [1,1,0,1,1,1,0]
1 = Present, 0 = Absent

Day 1: count = 0+1 = 1
Day 2: count = 1+1 = 2
Day 3: count = 0
Day 4: count = 0+1 = 1
Day 5: count = 1+1 = 2
Day 6: count = 2+1 = 3
Day 7: count = 0

best = 3
end = 6
start = 6-3+1 = 4
```

## Output
```text
Longest streak = 3 days
Day 4 to Day 6
```

## Deck Test Cases
```text
Anu   : 5 days (9-13)
Ravi  : 5 days (10-14)
Meena : 7 days (6-12)
```
