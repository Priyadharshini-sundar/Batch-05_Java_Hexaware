# Task 1 - Learner Lookup by ID

## Pseudocode
```text
learners <- {
    1012: ("Anu","A"),
    1025: ("Bala","B"),
    1033: ("Chitra","A")
}

Function show(id)
    If id in learners Then
        Print id,learners[id]
    Else
        Print id,"not registered"

learners[1025] <- ("Bala","C")

show(1025)
show(1099)
```

## Dry Run
```text
1025 -> Bala,Batch B

Update:
learners[1025] = Bala,Batch C

Search 1025:
Key exists -> Bala,Batch C

Search 1099:
Key does not exist -> Not registered
```

## Output
```text
1025 Bala Batch C
1099 not registered
```
