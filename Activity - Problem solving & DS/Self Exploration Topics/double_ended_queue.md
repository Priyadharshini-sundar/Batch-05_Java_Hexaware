# Double Ended Queue (Deque)

A deque allows insertion and deletion at both the front and rear.

## Pseudocode
```text
Class Deque
    a <- empty list

    Function insert_front(x)
        Insert x at beginning of a

    Function insert_rear(x)
        Append x to a

    Function delete_front()
        If length(a) = 0 Then
            Return "Empty"
        Return Remove First from a

    Function delete_rear()
        If length(a) = 0 Then
            Return "Empty"
        Return Remove Last from a
```

## Dry Run
<img width="600" alt="image" src="https://github.com/user-attachments/assets/95105f6d-a817-410f-b6ab-4b22fb9c96fb" />

