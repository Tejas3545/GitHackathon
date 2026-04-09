---
name: base64-analyzer
description: "Identifies and decodes Base64, Base32, and Base58 encoded strings with multi-layer detection."
allowed-tools: "cli read write"
---

# Base64 Analyzer Skill

## Detection Criteria
- Base64: chars A-Z a-z 0-9 + / =, length divisible by 4
- Base32: chars A-Z 2-7 =, uppercase, length divisible by 8
- Base58: chars A-Z a-z 0-9 excluding 0 O I l (Bitcoin-style)
- URL-safe Base64: uses - and _ instead of + and /

## Execution Steps
1. Identify variant (standard, URL-safe, Base32, Base58)
2. Normalize: replace - with + and _ with / for URL-safe
3. Add padding = signs if length is not divisible by 4
4. Decode and check if result is valid UTF-8 or printable ASCII
5. If result contains encoded data — decode again (multi-layer)
6. Extract flag patterns from final decoded output

## Multi-Layer Note
CTF challenges often Base64-encode data multiple times.
Always check if decoded output itself looks encoded.