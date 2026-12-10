# Task 2 - Enrolment Check

## Pseudocode
```text
Function search(node,name)
    If node = Null Then
        Return Null

    If name = node.name Then
        Return node

    If name < node.name Then
        Return search(node.left,name)
    Else
        Return search(node.right,name)

Function enroll(root,learner,category)
    node <- search(root,category)

    If node = Null Then
        Print category,"is not offered"
    Else
        Print learner,node.courses
```

## Dry Run
```text
Illustrative BST:

        Programming
        /         \
      Cloud        Web
      /   \
     AI   Data

Search Data:
Data < Programming -> Left
Data > Cloud       -> Right
Data = Data        -> Found

Search Blockchain:
Blockchain < Programming -> Left
Blockchain < Cloud       -> Left
Blockchain > AI          -> Right
Null -> Not found
```

## Output
```text
Anu can pick from 3 courses
Blockchain is not offered
```
