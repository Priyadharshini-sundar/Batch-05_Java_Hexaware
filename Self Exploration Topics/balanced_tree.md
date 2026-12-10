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
```text
        40
       /  \
      20   60
     /  \
    10   30

height(10) = 1
height(30) = 1
height(60) = 1

height(20) = 1 + max(1,1) = 2

Balance at 20 = 1-1 = 0
Balance at 40 = 2-1 = 1

All balance differences <= 1
```

## Output
```text
Balanced Tree: True
```
