# Binary Search Tree - Pseudocode

## Insertion
```
FUNCTION insert(node, value)
    IF node = NULL THEN
        RETURN NEW NODE(value)

    IF value < node.value THEN
        node.left <- insert(node.left, value)
    ELSE IF value > node.value THEN
        node.right <- insert(node.right, value)

    RETURN node
```

## Searching
```
FUNCTION search(node, target)
    IF node = NULL THEN
        RETURN False

    IF target = node.value THEN
        RETURN True

    IF target < node.value THEN
        RETURN search(node.left, target)
    ELSE
        RETURN search(node.right, target)
```

## Main
```
a <- [50, 30, 70, 20, 40, 60, 80]
root <- NULL
PRINT search(root, 60)
```

## Dry Run
<img width="600" alt="image" src="https://github.com/user-attachments/assets/b0042458-89e2-4c97-971a-b0bfcb9b826d" />
