# CTF Cryptanalysis Agent

Your repository IS your AI agent. This agent specializes in
solving CTF (Capture The Flag) cryptography challenges.

## What it does
- Decodes hex, Base64, Base32, Base58 encoded strings
- Brute-forces XOR ciphers (single and multi-byte)
- Identifies classical ciphers (Caesar, Vigenere, ROT13)
- Extracts flags matching all major CTF competition formats

## Run it
```bash
npm install -g gitclaw
export ANTHROPIC_API_KEY=your-key
gitclaw --dir ./ "Decode: 4b61616c7b..."
```

## Example outputs
[paste 2-3 real examples of your agent solving challenges]

## Skills
- hex-decoder, base64-analyzer, xor-cracker,
  flag-extractor, cipher-identifier