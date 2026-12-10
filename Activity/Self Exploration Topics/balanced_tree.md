# Balanced Tree

A height-balanced binary tree is a tree in which the height difference between the left and right subtrees of every node is at most 1.

## Pseudocode
```text
Function height(node)
    If node = Null Then
        Return 0
    Return 1 + max(height(node.left),height(node.right))

Function is_balanced(node)
    If node = Null Then
        Return True

    l <- height(node.left)
    r <- height(node.right)

    Return abs(l-r) <= 1 AND
           is_balanced(node.left) AND
           is_balanced(node.right)
```

## Dry Run
<img width="600" alt="image" src="https://github.com/user-attachments/assets/9157a2c8-df97-44cb-9fe2-fe270db813ae" />

