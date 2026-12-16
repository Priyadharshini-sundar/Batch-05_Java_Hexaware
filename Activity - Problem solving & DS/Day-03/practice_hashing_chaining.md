# Try It Yourself - Hash Table with Chaining

## Pseudocode
```text
size <- 7
count <- 0
table <- size empty lists

Function put(k,v)
    i <- k MOD size

    For each pair in table[i]
        If pair.key = k Then
            pair.value <- v
            Return

    Append (k,v) to table[i]
    count <- count+1

    If count/size > 0.75 Then
        resize()

Function get(k)
    i <- k MOD size

    For each pair in table[i]
        If pair.key = k Then
            Return pair.value
    Return Null

Function remove(k)
    i <- k MOD size

    For each pair in table[i]
        If pair.key = k Then
            Remove pair from table[i]
            count <- count-1
            Return True
    Return False

Function resize()
    old <- table
    size <- 2*size+1
    table <- size empty lists

    For each bucket in old
        For each (k,v) in bucket
            i <- k MOD size
            Append (k,v) to table[i]
```

## Dry Run
```text
size = 7

1012 MOD 7 = 4
1025 MOD 7 = 3
1033 MOD 7 = 4 (Collision)

0 -> Empty
1 -> Empty
2 -> Empty
3 -> 1025:Bala
4 -> 1012:Anu -> 1033:Chitra
5 -> Empty
6 -> Empty

get(1033):
1033 MOD 7 = 4
1012 != 1033
1033 = 1033 -> Chitra

Load factor = 3/7 = 0.43

When count reaches 6:
6/7 = 0.86 > 0.75
New size = 2*7+1 = 15

Rehash:
1012 MOD 15 = 7
1025 MOD 15 = 5
1033 MOD 15 = 13
```

## Output
```text
get(1033) = Chitra
get(1099) = Null
New table size = 15 after resizing
```
