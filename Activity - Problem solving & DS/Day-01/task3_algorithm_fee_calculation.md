# Task 3 - Fee Calculation

## Pseudocode
```text
Function calculate(fee,rate)
    discount <- fee * rate / 100
    payable <- fee - discount
    Return discount,payable
```

## Dry Run
```text
fee = 12000
rate = 10

discount = 12000 * 10 / 100
         = 1200

payable = 12000 - 1200
        = 10800
```

## Output
```text
Discount = 1200
Payable = 10800
```
