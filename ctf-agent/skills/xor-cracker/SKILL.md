---
name: xor-cracker
description: "Brute-forces single-byte and multi-byte XOR keys using English frequency analysis to recover plaintext."
allowed-tools: cli, read, write
---

# XOR Cracker Skill

## When to Use
- User mentions XOR encryption
- Decoded hex/base64 produces non-printable binary
- Challenge hints at "key" or "encryption" without specifying

## Single-Byte XOR (Try First)
1. Take ciphertext as raw bytes
2. Try all 256 keys (0x00 through 0xFF)
3. XOR every byte with each candidate key
4. Score using English letter frequency (E,T,A,O,I,N,S,H,R)
5. Rank top 5 candidates by frequency score
6. Show top candidate with key hex/decimal value

## Multi-Byte XOR (If Single-Byte Fails)
1. Use Index of Coincidence to estimate key length
2. Split ciphertext into key-length blocks
3. Solve each column as single-byte XOR sub-problem
4. Combine into full key, decrypt, verify

## Output
Key value (hex + decimal), decrypted plaintext,
confidence score, flag pattern check.