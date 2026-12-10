# Try It Yourself - Stack on a Plain List

## Pseudocode
```text
Class Stack
    a <- empty list

    Function push(x)
        Append x to a

    Function pop()
        If length(a) = 0 Then
            Return "Empty"
        Return Remove Last from a

    Function peek()
        If length(a) = 0 Then
            Return "Empty"
        Return a[length(a)-1]

    Function size()
        Return length(a)

    Function is_empty()
        Return length(a) = 0
```

## Dry Run
```text
Initially: []

push(10) -> [10]
push(20) -> [10,20]
push(30) -> [10,20,30]

pop() -> Remove 30
Stack = [10,20]

peek() -> a[2-1] = a[1] = 20
size() -> 2
is_empty() -> False
```

## Output
```text
Popped = 30
Top = 20
Size = 2
```
