# Task 2 - Undo History

## Pseudocode
```text
s <- New Stack

Function do_action(action)
    Apply action
    s.push(action)

Function undo()
    If s.is_empty() Then
        Return "Nothing to undo"

    last <- s.pop()
    Revert last
    Return last
```

## Dry Run
```text
push(Enroll Anu)
[Enroll Anu]

push(Enroll Ravi)
[Enroll Anu,Enroll Ravi]

push(Move Ravi to Batch B)
[Enroll Anu,Enroll Ravi,Move Ravi]

undo() -> Remove Move Ravi
[Enroll Anu,Enroll Ravi]

undo() -> Remove Enroll Ravi
[Enroll Anu]

peek() -> Enroll Anu
```

## Output
```text
Undid: Move Ravi to Batch B
Undid: Enroll Ravi
Latest kept: Enroll Anu
```
