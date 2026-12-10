# Task 2 - Learners Who Need a Re-test

## Pseudocode
```text
Function needs_retest(batch,pass_mark)
    result <- empty list

    For each learner in batch
        If learner.marks < pass_mark Then
            Append learner.name to result

    Return result
```

## Dry Run
```text
pass_mark = 40
result = []

Anu    : 72 < 40 -> False
Bala   : 35 < 40 -> True
result = [Bala]

Chitra : 88 < 40 -> False
Dev    : 28 < 40 -> True
result = [Bala,Dev]

Esha   : 64 < 40 -> False

Total comparisons = 5
```

## Output
```text
[Bala,Dev]
```
