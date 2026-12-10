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
```text
Initially: []

insert_rear(10)  -> [10]
insert_rear(20)  -> [10,20]
insert_front(5)  -> [5,10,20]
insert_rear(30)  -> [5,10,20,30]

delete_front():
Remove 5 -> [10,20,30]

delete_rear():
Remove 30 -> [10,20]

Front = a[0] = 10
Rear = a[2-1] = 20
Size = 4-2 = 2
```

## Output
```text
Deque: [10,20]
Front: 10
Rear: 20
```
