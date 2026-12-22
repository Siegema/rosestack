# rosestack

Reusable OpenCode agents, commands, instructions, and skills, packaged as a Nix
flake with a Home Manager module.

## What this repository contains

- Global OpenCode instructions in `opencode/AGENTS.md`.
- The `build`, `chat`, `laundry`, and `quick` agents.
- Slash commands for implementation, review, commits, repository maintenance,
  and Render workflows.
- Reusable skills and their supporting files, including the pinned ICM skill.
- A Home Manager module that links these files into your OpenCode configuration.

OpenCode itself, provider accounts, MCP connections, plugins, credentials, and
CLI preferences are not included.

## Skills

| Skill ID | Use it for |
| --- | --- |
| `contract` | Translate business tasks into domain rules, API behavior, and acceptance evidence. |
| `how` | Understand current behavior, request flow, and ownership. |
| `architect` | Sketch types, interfaces, and boundaries before implementation. |
| `arena` | Compare isolated candidates for a consequential decision. |
| `blast-radius` | Find effects beyond the diff and test safety assumptions. |
| `correct` | Prevent repeated mistakes with structure and executable checks. |
| `verification` | Exercise real API, web, or mobile journeys and preserve evidence. |
| `interrogate` | Challenge designs and changes without silently fixing them. |
| `why` | Investigate the evidence behind decisions without inventing history. |
| `benchmark` | Audit performance claims and plan comparable measurements. |
| `create-repo` | Safely bootstrap a new local repository and, when explicitly authorized, publish it to GitHub. |
| `icm` | Structure knowledge and agent workspaces using the ICM methodology. |

The Home Manager module installs these skills alongside the agents and commands.
Some workflows reference additional capabilities; see
[External prerequisites](#external-prerequisites).

## Home Manager

Add rosestack to your flake inputs:

```nix
inputs.rosestack.url = "github:Siegema/rosestack";
```

Import its module in your Home Manager configuration. For Home Manager integrated
with NixOS, pass `inputs` to your existing `nixosSystem` through `specialArgs`,
then add this to a NixOS module receiving `{ inputs, ... }`:

```nix
home-manager.users.yourUser = {
  imports = [ inputs.rosestack.homeManagerModules.default ];
};
```

For standalone Home Manager, add the same module to the existing
`home-manager.lib.homeManagerConfiguration.modules` list.
`homeManagerModules.opencode` is an alias for the default module.

Importing installs:

- `opencode/AGENTS.md` as `$XDG_CONFIG_HOME/opencode/AGENTS.md`;
- the `build`, `chat`, `laundry`, and `quick` agents;
- every command in `opencode/commands/`;
- every skill in `skills/`, including ICM's references, templates, and scripts.

Without a custom `xdg.configHome`, the destination is `~/.config/opencode/`.
Files are linked individually from the Nix store, leaving room for other local
agents, commands, and skills. The supplied `build` agent overrides OpenCode's
built-in role when loaded; importing does not select a default agent or model.

The module does **not** install OpenCode, providers, MCP servers, plugins,
credentials, or CLI preferences. Keep your existing OpenCode installation and
local settings. Provider sign-in and MCP authentication are managed separately.
Never put credentials into this flake: its sources enter the Nix store.

### Existing installations

Before the first rebuild, inspect any existing files or links at the managed
paths above. Move conflicting files aside yourself after reviewing them.
The module does not force overwrites or replace the whole OpenCode directory.
Do not manage the same files through another Home Manager module.

Rebuild using your normal NixOS/Home Manager workflow. Installed files are
read-only snapshots; a local checkout is not required.

To update, update the `rosestack` input in your configuration's lock file,
review the change, and rebuild. Roll back with your normal generation rollback,
or remove the module import and rebuild to stop managing its files.

### ICM pin

The flake fetches ICM as a separate, locked, non-flake input. Ordinary
`github:Siegema/rosestack` imports therefore include it without Git submodule
fetching flags or SSH credentials. Its revision matches the `skills/icm` gitlink.
When updating that submodule, update `inputs.icm.url` in `flake.nix` to the same
revision and regenerate `flake.lock`.

### External prerequisites

The tracked instructions reference capabilities not supplied here:

- the `test-policy` skill;
- the `editor`, `docs`, and `reviewer` agents;
- Render-related agents, skills, MCP access, or CLI setup;
- the configured model/provider IDs, Git, and authenticated GitHub CLI where used.

Supply those separately when using the corresponding workflows. ICM's Python
scripts require Python 3. Its directory retains the existing name `icm`, while
its skill metadata names it `icm-architect`.

## Layout and customization

- `skills/` contains the portable instructions and their local templates.
- `opencode/` contains global instructions, native agents, and slash commands.
- `flake.nix` exports the reusable Home Manager module and pins ICM.
- `nix/home-manager.nix` maps the repository payload into the OpenCode config directory.

Edit the source files in this repository rather than the installed links.
Changes take effect after updating the locked rosestack input and rebuilding
the Home Manager configuration.

Redistribution of adapted skills must retain `NOTICE.md` and
`licenses/pstack-MIT.txt`. Those files are absent from this checkout.

The flake packages the existing definitions without changing their behavior.
Successful Nix evaluation does not verify provider availability, native skill
discovery, or agent behavior.
