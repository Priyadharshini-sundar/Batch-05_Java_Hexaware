# Task 1 - Enrollment List

## Pseudocode
```text
capacity <- 4
a <- empty list

Function enroll(name)
    If length(a) < capacity Then
        Append name to a
        Return "Enrolled"
    Return "Batch full"

Function drop(name)
    Remove name from a
```

## Dry Run
```text
Anu   : 0 < 4 -> [Anu]
Ravi  : 1 < 4 -> [Anu,Ravi]
Meena : 2 < 4 -> [Anu,Ravi,Meena]
John  : 3 < 4 -> [Anu,Ravi,Meena,John]
Sara  : 4 < 4 -> False (Batch full)

drop(Ravi)
[Anu,Meena,John]

Remaining seats = 4-3 = 1
Seat 1 = a[0] = Anu
```

## Output
```text
[Anu,Meena,John]
Sara: Batch full
Seat 1: Anu
```
