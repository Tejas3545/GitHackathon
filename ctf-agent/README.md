# CTF Cryptanalysis Agent

A gitagent-based AI agent for CTF crypto challenge solving.

## Features
- Identify common encoding/cipher patterns
- Decode hex and Base64 payloads
- Support XOR and classical cipher workflows
- Extract likely CTF flags

## Prerequisites
- `gitagent` installed
- `gitclaw` installed
- A `.env` file with at least:
  - `ANTHROPIC_API_KEY=...`
  - optional `GEMINI_API_KEY=...`

## Validate
```bash
gitagent validate
gitagent info
```

## Run Safely
Use the bundled script. It loads `.env` correctly and avoids the common `--env .env` mistake.

One-shot prompt:
```bash
./run-agent.sh --prompt "Decode this: 4b61616c7b7830725f6372797074305f6d3435743372217d"
```

Interactive mode:
```bash
./run-agent.sh
```

## Notes
- `gitclaw --env .env` is not dotenv loading.
- If one-shot mode prints only a banner in your environment, use interactive mode for the demo.

## Integrations & Adapters
Based on the GitAgent Hackathon guidelines, this agent is fully compatible with:
- **GitAgent CLI**: For validation and packaging.
- **Lyzr Studio Adapter**: Can be deployed to Lyzr Open Source Hub.
- **System-Prompt Export**: Can be run locally via `gitagent export -f system-prompt`.
