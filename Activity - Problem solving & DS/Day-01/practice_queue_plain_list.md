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
<img width="600" alt="image" src="https://github.com/user-attachments/assets/65b5ab18-de6b-451a-b776-364517f7915a" />


```
