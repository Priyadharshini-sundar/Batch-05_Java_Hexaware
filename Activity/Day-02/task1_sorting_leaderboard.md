# Task 1 - Leaderboard

## Pseudocode
```text
Function leaderboard(a)
    Sort a by name ascending
    Sort a by marks descending (stable)

    rank <- 1
    For each r in a
        Print rank,r.name,r.marks
        rank <- rank+1
```

## Dry Run
```text
Input:
Anu    = 80
Bala   = 75
Chitra = 80
Dev    = 92
Esha   = 75

Sort by name:
Anu,Bala,Chitra,Dev,Esha

Sort by marks:
92 > 80 = 80 > 75 = 75

Dev,Anu,Chitra,Bala,Esha

Equal marks retain alphabetical order.
```

## Output
```text
1 Dev     92
2 Anu     80
3 Chitra  80
4 Bala    75
5 Esha    75
```
