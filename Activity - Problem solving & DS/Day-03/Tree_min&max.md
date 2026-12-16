# Find Minimum and Maximum

## Find Minimum
```
FUNCTION find_min(node)
    IF node = NULL THEN
        RETURN NULL
    WHILE node.left != NULL
        node <- node.left
    RETURN node.value
```
## Find Maximum
```
FUNCTION find_max(node)
    IF node = NULL THEN
        RETURN NULL
    WHILE node.right != NULL
        node <- node.right

    RETURN node.value
```
## Main
```
a <- [50, 30, 70, 20, 40, 60, 80]
root <- NULL
PRINT find_min(root)
PRINT find_max(root)
```
## Dry Run
<img width="600" alt="image" src="https://github.com/user-attachments/assets/8f3aa6c5-f9e5-4f11-8abf-c55a2b68080b" />
