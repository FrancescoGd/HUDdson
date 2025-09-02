# HUDdson

[![GitHub Repo](https://img.shields.io/badge/GitHub-HUDdson-FF6600?logo=github&logoColor=white)](https://github.com/FrancescoGd/HUDdson)
[![License: LGPL v3](https://img.shields.io/badge/License-LGPL%20v3-A4C639.svg)](https://www.gnu.org/licenses/lgpl-3.0)
[![Latest Release](https://img.shields.io/github/v/release/FrancescoGd/HUDdson?color=%238a2be2&label=Release&logo=starship&logoColor=white)](https://github.com/FrancescoGd/HUDdson/releases)

HUDdson is a lightweight and reusable HUD (Heads-Up Display) library for IntyBASIC games.

**Source code:** [github.com/FrancescoGd/HUDdson](https://github.com/FrancescoGd/HUDdson)

It provides simple procedures to display score, level, and other game information on screen.

## Name Meaning

**HUD**: In video games, a Heads-Up Display is the layer of visual information shown on screen to provide the player with essential data without interrupting gameplay.
[Read more on Wikipedia](https://en.wikipedia.org/wiki/HUD_(video_games))

**Huddson**: Variant spelling of the English surname "Hudson", which means "son of Hudde", with "Hudde" being a medieval given name.
[Read more on Name Discoveries](https://namediscoveries.com/names/huddson)

## Features
- Easy integration into any IntyBASIC project
- Clear and update HUD elements with simple procedure calls
- Fully customizable positions and labels (**TODO**)

## Usage
Include `src/HUDdson.bas` in your IntyBASIC project and call `HudInit` at game start.
Update the HUD by calling `HudUpdate` whenever score or level changes.

For more details, see the [Usage Guide](docs/usage.md) and the [Example Project](examples/example_game.bas).

## License

HUDdson is released under the GNU Lesser General Public License v3.0 (LGPL-3.0).

This means:
- ✅ You can use HUDdson in both open source and closed source (commercial) projects.
- ✅ You can modify HUDdson for your needs.
- 📢 If you distribute a modified version of HUDdson, you must make the modified source code of HUDdson available under the same LGPL-3.0 license.
- ❌ You are not required to open source your entire project — only the changes made to HUDdson itself.

For the full legal text, see the [LICENSE](LICENSE) file or read it on the [GNU website](https://www.gnu.org/licenses/lgpl-3.0.en.html).

## Release Scripts

This project includes helper scripts to automate changelog generation and tagging.

**Prerequisites:** [git-cliff](https://github.com/orhun/git-cliff) must be installed.

- **PowerShell:**
  ```powershell
  ./release.ps1 -Version <version>
  ```

- **Bash:**

  make the script executable first
  ```bash
  chmod +x release.sh
  ```
  then
  ```bash
  ./release.sh <version>
  ```

Both scripts:
- Generate the changelog using git-cliff’s default configuration
- Commit the changes in Conventional Commits format
- Create and push the release tag
