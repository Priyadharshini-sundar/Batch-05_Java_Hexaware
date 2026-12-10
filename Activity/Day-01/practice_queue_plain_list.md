# Try It Yourself - Queue on a Plain List

## Pseudocode
```text
Class Queue
    a <- empty list

    Function enqueue(x)
        Append x to a

    Function dequeue()
        If length(a) = 0 Then
            Return "Empty"
        Return Remove First from a

    Function peek()
        If length(a) = 0 Then
            Return "Empty"
        Return a[0]

    Function size()
        Return length(a)

    Function is_empty()
        Return length(a) = 0
```

## Dry Run
```text
Initially: []

enqueue(A) -> [A]
enqueue(B) -> [A,B]
enqueue(C) -> [A,B,C]

dequeue() -> Remove A
B and C shift left
Queue = [B,C]

Number of shifts = 3-1 = 2
peek() = B
size() = 2
```

## Output
```text
Removed = A
Front = B
Size = 2
```
