# CLAUDE.md

Memory of the World Quest Essentials repository (`https://github.com/jokogames/world-quest-essentials`):
project context, standing rules and current status. The global rules are in `~/.claude/CLAUDE.md`
(versioned in `primo-ideas/claude/CLAUDE.md`); technical documentation is in `docs/` (index:
`docs/README.md`).

## What it is

World Quest Essentials, a World of Warcraft addon (Retail, 12.1.5). Like its sibling Trading
Essentials (`../trading-essentials`), it gathers only the essentials of one theme, in a simple
interface: here, the complete and filterable list of the current expansion's (Midnight) world quests
the character can do, beside the world map, whatever map is shown and whatever its size. Hovering a
line shows its rewards.

## Layout

The addon is at the repository root (`WorldQuestEssentials.toc`, the `.lua` files it lists, `UI/`,
`Locales/`, `Media/`); `install.ps1` copies only those into a local WoW install. `tests/` holds the test suite
(Lua 5.1 through lupa, against a small fake client). `art/` holds the icon sources.

## Build, test, release

```powershell
py -V:3.12 -m pip install "lupa>=2.0"
py -V:3.12 tests/run.py
luacheck .                           # .luacheckrc declares the game globals used
stylua .                             # stylua.toml; CI runs stylua --check .
.\install.ps1                        # then /reload in game
```

CI (`.github/workflows/ci.yml`, on version tags `v*` only) runs luacheck, the StyLua check and the tests,
then makes the GitHub release of the tag with the packaged zip (marked latest);
it deploys nothing.

## Decisions

- 2026-11-24: v1.0.0 covers only the latest expansion. Choosing the context of world quests
  (another expansion) comes in a later version, as a choice in the panel: never by following the
  map the player looks at.
- 2026-11-24: Midnight's map IDs are not documented anywhere found, so the maps come from seeds plus a
  scan of IDs 2390 to 2800 filtered by quest expansion (docs/architecture.md). Check the seeds in game
  with `/wqe maps`.
- 2026-11-24: the names may still change, except "Essentials".
- 2026-11-24: renamed World Quest Essentials (singular "Quest", the natural English noun adjunct):
  `.toc`, folder and saved variables `WorldQuestEssentials`, repository `world-quest-essentials`.
  `/wqe` is unchanged. The repository has since moved, through `joko-games`, to
  `goya-support/world-quest-essentials` (2026-12-01), cloned in
  `~/repos/wow-addons/`.
- 2026-12-15: the icon is a map pin with an exclamation mark on blue (`art/icon.svg`, CC0), one of the Joko Games logos, made in
  `jokogames/jokogames` (docs/development.md).
- 2026-11-24: history, at the user's request: the first commit, "License" (the `LICENSE` file alone), is
  the user's own, under their global Git identity, and stays so; everything after it is Claude's. No
  commit carries a trailer (global rule since 2026-11-24).
- 2026-12-01: the list is hidden by default the first time; a minimap-style button in the map's top
  left corner shows or hides it, and the choice is kept. A footer totals the rewards of the quests
  listed, for the selected filter ("total en fonction de l'onglet").
- 2026-11-24: clicking a line only sets the waypoint (shift-click tracks): changing the map from addon
  code risks taint, which Trading Essentials already had to fight.

## Working rules

- **Language:** everything in the repository is in English, except translations (`Locales/`). Talk to
  the user in French.
- The logic is tested outside the game; what only the client can show is checked in game by the user
  (README, "Check in game").

## Status

- 2026-11-24: v1.0.0, seen working in game: panel left of the map (or over its top left corner),
  search, reward filters, sortable columns with a coloured Type column, reward tooltip, waypoint on
  click, `/wqe maps`, its own CC0 icon. The history was squashed into one v1.0.0 commit on top of the
  user's "License" commit, tagged `v1.0.0`, both pushed to `goya-support/world-quest-essentials`.
- 2026-12-01: v1.1.0, tagged and pushed (CurseForge packages it): the map button (list hidden by
  default) and the reward totals; not yet seen in game.
- 2026-12-08: the repository is now `jokogames/world-quest-essentials`. luacheck (`.luacheckrc`, no
  warning) and StyLua (`stylua.toml`, whole code base formatted) set up as in Trading Essentials, both
  checked in CI before the tests; LF line endings (`.gitattributes`). The debug global
  `WorldQuestEssentials` is gone (`/dump WorldQuestEssentialsDB...` instead). luacheck found three
  texture paths in `UI/Panel.lua` written with single backslashes (`"Interface\Minimap\..."`), which
  Lua 5.1 reads as `InterfaceMinimap...`: the map button's background, border and highlight; fixed, not
  yet seen in game. `docs/` restored from the old history (dropped by the history rewrite). LuaLS
  annotations are still missing.
- 2026-12-08: `install.ps1` finds WoW through the registry (the Battle.net uninstall entry's
  `InstallLocation`) when `-WowPath` is not given, as in trading-essentials.
