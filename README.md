# GitAgent Hackathon: CTF Cryptanalysis Agent

This repository contains a complete gitagent project and a specialized CTF sub-agent in [ctf-agent](ctf-agent).

## Project Structure
- [agent.yaml](agent.yaml): root manifest
- [SOUL.md](SOUL.md): root identity
- [tools](tools): root tool definitions used by gitagent validation
- [ctf-agent/agent.yaml](ctf-agent/agent.yaml): CTF cryptanalysis manifest
- [ctf-agent/SOUL.md](ctf-agent/SOUL.md): CTF identity and expertise
- [ctf-agent/RULES.md](ctf-agent/RULES.md): hard constraints
- [ctf-agent/skills](ctf-agent/skills): CTF decoding skills

## Capabilities
- Hex/Base64 decoding
- Cipher identification (including Caesar)
- XOR cracking workflows
- CTF flag extraction patterns

## Validate
Run validation where the agent lives.

```bash
cd ctf-agent
gitagent validate
gitagent info
gitagent export --format system-prompt
```

## Run (Recommended)
Use the helper script so `.env` is loaded correctly.

```bash
cd ctf-agent
./run-agent.sh --prompt "Identify the cipher: Khoor Zruog"
```

Interactive mode:

```bash
cd ctf-agent
./run-agent.sh
```

## Why `--env .env` Fails
`gitclaw --env` selects config profiles from `config/<name>.yaml`; it does not load dotenv files.

Use `source .env` (or `./run-agent.sh`) before running gitclaw.

## Demo Inputs
- `Decode this: 4b61616c7b7830725f6372797074305f6d3435743372217d`
- `What encoding is this and decode it: S2FhbHtCYXNlNjRfRTNhc3l9`
- `Identify the cipher: Khoor Zruog`

Expected decoded references:
- `Kaal{x0r_crypt0_m45t3r!}`
- `Kaal{Base64_E3asy}`
- `Hello World` (Caesar +3 decode)