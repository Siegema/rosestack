{ icm }:
{ lib, ... }:
let
  skills = lib.filterAttrs (name: type: name != "icm" && type == "directory") (
    builtins.readDir ../skills
  );
in
{
  xdg.configFile = {
    "opencode/AGENTS.md".source = ../opencode/AGENTS.md;
    "opencode/agents" = {
      source = ../opencode/agents;
      recursive = true;
    };
    "opencode/commands" = {
      source = ../opencode/commands;
      recursive = true;
    };
    "opencode/skills/icm" = {
      source = icm;
      recursive = true;
    };
  }
  // lib.mapAttrs' (
    name: _:
    lib.nameValuePair "opencode/skills/${name}" {
      source = ../skills + "/${name}";
      recursive = true;
    }
  ) skills;
}
