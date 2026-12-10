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
```text
Input: [10,20,30,40]

Insert 10 -> Root

Insert 20:
20 > 10 -> Right

Insert 30:
30 > 10 -> Right
30 > 20 -> Right

Insert 40:
40 > 10 -> Right
40 > 20 -> Right
40 > 30 -> Right

Final Tree:

10
  \
   20
     \
      30
        \
         40

Height = 4 nodes
Edges = 4-1 = 3
```

## Output
```text
Right Skewed Tree
10 -> 20 -> 30 -> 40
```
