---
name: flag-extractor
description: "Scans decoded text for known CTF flag patterns across all major competitions and custom formats."
allowed-tools: cli, read, write
---

# Flag Extractor Skill

## Flag Pattern Database (Regex)
- CTF\{[^}]+\}        — generic CTF
- FLAG\{[^}]+\}       — generic FLAG
- picoCTF\{[^}]+\}   — picoCTF competition
- HTB\{[^}]+\}        — HackTheBox
- THM\{[^}]+\}        — TryHackMe
- flag\{[^}]+\}       — lowercase variant
- [A-Z0-9_]{2,}\{[A-Za-z0-9_!@#$%\-=+]+\} — unknown format

## Execution
1. Run all patterns against input text
2. If match found: report flag, format name, position
3. If no match: report failure and suggest checking
   case sensitivity, encoding layers, whitespace

## Critical Rule
Never fabricate a flag. Only report what was actually
found in the decoded text.