# Creative MCP setup flow

The diagram follows [the setup command](https://github.com/zachshallbetter/creative-mcp/blob/35f5ab9af6b9181219dc588bd7a85a47c008ad1c/cli/src/main.rs)
and [the install and registration plan](https://github.com/zachshallbetter/creative-mcp/blob/35f5ab9af6b9181219dc588bd7a85a47c008ad1c/cli/src/plan.rs).
It illustrates the standard interactive path. The render uses the diagram source and does not run the installer.

Regenerate from the root of an isolated checkout with Projections v0.5.0, Node.js, jq, and FFmpeg.

```sh
sh docs/diagrams/setup-flow/render.sh
```

![The four stages of Creative MCP setup](routes-still-dark.png)
