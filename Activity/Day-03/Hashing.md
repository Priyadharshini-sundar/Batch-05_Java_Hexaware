# Hashing - Pseudocode
```
FUNCTION hash_text(text, size)
    h <- 0
    FOR EACH ch IN text
        h <- (h * 31 + ORD(ch)) MOD size
    RETURN h
PRINT hash_text("Java", 7)
PRINT hash_text("Web", 7)
PRINT hash_text("Data", 7)
```
## Dry Run
<img width="600" alt="image" src="https://github.com/user-attachments/assets/aa53652f-5f21-4cf4-a8bb-4b14312a0a5c" />
