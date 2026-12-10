# Try It Yourself - Find a Valid Learning Path

## BFS Topological Sort - Pseudocode
```text
Function topo_bfs(g)
    d <- indegree of each vertex
    q <- empty queue
    order <- empty list

    For each v in g
        If d[v] = 0 Then
            Enqueue v into q

    While q is not empty
        u <- Dequeue q
        Append u to order

        For each v in g[u]
            d[v] <- d[v]-1
            If d[v] = 0 Then
                Enqueue v into q

    Return order
```

## DFS Topological Sort - Pseudocode
```text
Function dfs(g,u,visited,order)
    Add u to visited

    For each v in g[u]
        If v not in visited Then
            dfs(g,v,visited,order)

    Append u to order

Function topo_dfs(g)
    visited <- empty set
    order <- empty list

    For each u in g
        If u not in visited Then
            dfs(g,u,visited,order)

    Return Reverse(order)
```

## Dry Run
```text
Example prerequisite graph:
Basics -> OOP,DS
DB     -> Web
OOP    -> Web
DS     -> Algo
Web    -> Capstone
Algo   -> Capstone

Initial indegree:
Basics=0, DB=0, OOP=1, DS=1
Web=2, Algo=1, Capstone=2

BFS:
Queue = [Basics,DB]

Basics -> OOP:1-1=0, DS:1-1=0
Queue = [DB,OOP,DS]

DB -> Web:2-1=1
OOP -> Web:1-1=0
DS -> Algo:1-1=0
Web -> Capstone:2-1=1
Algo -> Capstone:1-1=0
Capstone -> Done

DFS finishing order:
Capstone,Web,OOP,Algo,DS,Basics,DB

Reverse finishing order.
```

## Output
```text
BFS: Basics,DB,OOP,DS,Web,Algo,Capstone
DFS: DB,Basics,DS,Algo,OOP,Web,Capstone
```
