# OpenCode

## Parent project

This directory is a direct GNU Stow package in the parent
[dotfiles project](../../README.md). It links
`.config/opencode/opencode.json` to `~/.config/opencode/opencode.json`.

## Requirements

- [GNU Stow](https://www.gnu.org/software/stow/) deploys this package.
- [OpenCode](https://opencode.ai/) (installed at `~/.opencode/bin/opencode`).
- The `life` CLI in `PATH` for the Life MCP server.
- A llama.cpp `llama-server` (start it with `--jinja` so tool calling works),
  and its address in the variable `LLAMACPP_URL`, ending in `/v1`. Set it in
  `~/.config/secrets/environment.zsh`.

## Install

Add `config/opencode` to `profiles/profile` and run `install.sh`, or link only this
package from the repository root:

```bash
stow --dir=config opencode
```

## Content

- Custom provider `llamacpp` (`@ai-sdk/openai-compatible`) pointing at the
  local llama.cpp server, with `llamacpp/qwen3.5` as the default model and a
  32k context limit matching the server's `n_ctx`.
- Local MCP server `life` (`life mcp`).

Verify with:

```bash
opencode models | grep llamacpp
opencode mcp list
```

## Reference

- <https://opencode.ai/docs/config/>
- <https://opencode.ai/docs/providers/#custom-provider>
- <https://opencode.ai/docs/mcp-servers/>
