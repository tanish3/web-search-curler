# Web Search Curler

A basic AI skill that helps an LLM search and fetch public web information efficiently with `curl`.

## Files

- `skill.md`: agent-facing instructions.
- `scripts/search.sh`: lightweight search helper.
- `scripts/fetch.sh`: safe curl fetch helper.

## Usage

After packaging and installing through `skill-handler`, the generated agent context points to the absolute `scripts/` path so an LLM can use the helpers directly.
