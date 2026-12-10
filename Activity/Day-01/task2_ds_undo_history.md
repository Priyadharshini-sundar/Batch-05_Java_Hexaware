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
