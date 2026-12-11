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

,Capstone
```
