# Skewed Tree

A skewed tree is a binary tree in which every non-leaf node has only one child, consistently on the left or right.

## Pseudocode
```text
Function insert(node,x)
    If node = Null Then
        Return New Node(x)

    If x < node.value Then
        node.left <- insert(node.left,x)
    Else If x > node.value Then
        node.right <- insert(node.right,x)

    Return node
```

## Dry Run
<img width="600" alt="image" src="https://github.com/user-attachments/assets/6fe47980-325b-4d8a-8267-b8ce3193615e" />
