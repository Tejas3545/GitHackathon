---
name: cipher-identifier
description: "Analyzes unknown ciphertext and identifies the most likely classical or modern cipher type."
allowed-tools: cli, read, write
---

# Cipher Identifier Skill

## Analysis Steps
1. Check character set: only letters? numbers included? symbols?
2. Check case pattern: all upper? mixed? consistent shift?
3. Measure letter frequency distribution
4. Compare against known cipher fingerprints:
   - ROT13: shift of 13, uniform letter distribution
   - Caesar: uniform shift, frequency analysis matches English
   - Vigenere: non-uniform shift, IC near 0.065
   - Atbash: A=Z, B=Y mirror pattern
   - Rail Fence: specific grouping patterns
5. Report top 2-3 most likely ciphers with reasoning