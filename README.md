# homebrew-rowflystudio

Homebrew tap for RowflyStudio, the Mac editor for Rowfly scenic rowing routes, and its command line tools.

```sh
brew install --cask thomaswinkler/rowflystudio/rowflystudio
```

Needs macOS 15 or later on Apple silicon. The app is signed with a Developer ID and notarized, so it opens without a Gatekeeper warning. It has no iCloud sync.

## Command line tools

The cask links these into your PATH. Without `ROWFLY_WORK` they write their `build/` folder into the current folder, or into `~/Library/Caches/RowflyStudio` when you run them from your home folder or `/`.

| Command | What it does |
|---|---|
| `rowfly-route` | Builds, checks (`--validate`, `--lint`) and edits routes, `--fit-decks` |
| `rowfly-looks` | Renders a route's map looks and views with Apple Maps |
| `rowfly-prefill` | Fetches the Overpass answers the finders need |
| `rowfly-region-data` | Official buildings, water and lamps instead of OpenStreetMap |
| `rowfly-bridge-clearance` | Deck heights from surveyed clearances |
| `rowfly-bridge-spans` | Piers and spans under each bridge |
| `rowfly-landmarks` | Landmark candidates from Wikidata |
| `rowfly-waterway-line` | A route line from an OpenStreetMap waterway |

The Python tools use the system `/usr/bin/python3` (Command Line Tools).

```sh
rowfly-route --validate scenic-paris-seine.json
rowfly-looks --at 1 scenic-paris-seine.json
```

## Data

Routes bundled in the app contain OpenStreetMap data (© OpenStreetMap contributors, ODbL) and official regional data; see `LICENSES.md` in the app's `Contents/Resources/Rowfly` folder.

## Releases

The zips are GitHub Releases of this repository (`studio-<version>`), built by the maintainer with `RouteLab/release-studio.sh` of the Rowfly repository.
