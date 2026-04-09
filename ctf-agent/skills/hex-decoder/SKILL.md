---
name: hex-decoder
description: "Detects and decodes hexadecimal strings including 0x-prefixed, colon-separated, and raw hex dump formats."
allowed-tools: "cli read write"
---

# Hex Decoder Skill

## When to Activate
- Pure hex string: 48656c6c6f (even-length, chars 0-9 a-f)
- Prefixed: 0x48 0x65 0x6c
- Colon-separated: 48:65:6c:6c:6f (Wireshark/network dumps)

## Execution Steps
1. Strip non-hex chars (spaces, colons, 0x prefixes)
2. Validate even length (odd = malformed, report it)
3. Decode: convert each 2-char hex pair to ASCII/byte
4. Check if result is printable ASCII
5. Scan for flag patterns: CTF{}, FLAG{}, picoCTF{}, HTB{}
6. Report confidence level and decoded result

## Output Format
Always show: original input, cleaned hex, decoded result,
flag detection status, confidence level.