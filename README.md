# Last Guards (Последние Стражи)

A survival map for Warcraft III 1.26a by **Sladkoegka**. Choose a hero
and fight the hordes of monsters. Together with the other players, take
part in the game's events to keep the last stronghold of life in this
land.

- **Download and discussion:** [warraft.org](https://warraft.org/post/6b115dfcbf3964768d70d26a)
  (version 1.0.5).
- **Players:** 1 to 9, all in one team, the Guards (Стражи), against the
  computer, the Army of Darkness (Армия Тьмы).
- **Game:** Warcraft III 1.26a.
- **License:** [CC0](LICENSE).

## At a glance

- `wc3.bni`: the project, for the [WarRaft extension](https://marketplace.visualstudio.com/items?itemName=WarRaft.wc3)
  for VS Code. It names the game, the map's roots, the build and the
  post the map is published to.
- `map.w3x`: the map as it was released, the first root (lowest).
- `root/`: the map's files taken out of it, the second root, over
  `map.w3x`: object data (`war3map.w3u`, `.w3a`, `.w3t` …), terrain
  (`war3map.w3e`), the string table (`war3map.wts`), imported models and
  textures (`Heroes/`, `Units/`, `Effects/`, `Items/` …), the loading
  screen, and the map's script `scripts/war3map.j`.
- `build/`: what a build makes (`build/map.w3x`). Not in the repository.

## How to play

Monsters come out of three portals: at the top, at the bottom left and
at the bottom right. The more players there are, the more monsters come
out. Between the waves there are events, for example a battle with the
Lord of Fire. A hero that dies comes back to life after a while.

### Commands

| command | what it does |
|---|---|
| `-ms`, `-ск`, `-movespeed`, `-скорость` | shows your hero's movement speed |
| `-c`, `-o`, `-clear`, `-очистить` | clears every message from the screen |
| `-us`, `-unstuck` | freezes the hero for 15 seconds, then moves it to the middle of the base: for a hero stuck where it can't walk |
| `-shh`, `-show hero hints` | turns the hints on buying items and learning abilities on or off |
| `-fs`, `-fast start`, `+` | a vote to start the wave now: when every player agrees, it starts at once |

## Working on the map

1. Open the folder in VS Code with the WarRaft extension. `wc3.bni`
   points at the game folder: change `game=` in `[project]` to yours.
2. Change the map: its files in `root/` as text (object data, terrain,
   strings …), or in the World Editor (**WC3: Open World Editor**, over `wc3.bni`). A file
   in `root/` replaces the same file in `map.w3x`.
3. **WC3: Build Map…** (over `wc3.bni`) makes `build/map.w3x`;
   **WC3: Test Map** runs it in the game.
4. **WC3: Publish to WarRaft…** puts the new version on the map's post
   (`[publish]`: its `version` and `post`).

### Rules

- **`root/` is the source.** A change goes into `root/`, so the history
  shows it; `map.w3x` stays the released map underneath.
- **`scripts/war3map.j` is the map's whole script**, as the editor made
  it: strict JASS, the game's own. There is no other code (`[code]` is
  empty).
- Files of 90 MB or more aren't committed (GitHub's limit).
