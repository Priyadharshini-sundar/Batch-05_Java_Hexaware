# Task 2 - Plan the Semesters

## Pseudocode
```text
Function semesters(g)
    d <- indegree of each vertex
    q <- empty queue

    For each v in g
        level[v] <- 1
        If d[v] = 0 Then
            Enqueue v into q

    While q is not empty
        u <- Dequeue q

        For each v in g[u]
            level[v] <- max(level[v],level[u]+1)
            d[v] <- d[v]-1

            If d[v] = 0 Then
                Enqueue v into q

    Return courses grouped by level
```

## Dry Run
```text
Basics = 1
DB = 1

OOP = Basics+1 = 1+1 = 2
DS  = Basics+1 = 1+1 = 2

Algo = DS+1 = 2+1 = 3

Web = max(DB,OOP)+1
    = max(1,2)+1
    = 3

Capstone = max(Algo,Web)+1
         = max(3,3)+1
         = 4
```

## Output
```text
Semester 1: Basics,DB
Semester 2: OOP,DS
Semester 3: Algo,Web
Semester 4: Capstone
```
