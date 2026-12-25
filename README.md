<p align="center">
    <img src="docs/sborders-blood-banner.png" alt="sborders-blood" width="600">
</p>

# sborders-blood

Window borders daemon for macOS, written in pure [Blood](https://blood-lang.org) on [`stark-blood`](https://github.com/starkwm/stark-blood) (`macos`, `configuration`, `ipc`, `skylight`, and `skylight_wm`) with no C sources or custom FFI.

`sborders` draws configurable borders around application windows, follows focus and window movement, and reloads JSONC configuration while running. It is a port of the Swift [`sborders`](https://github.com/starkwm/sborders), with the same configuration format and control socket protocol.

## Requirements

- Apple silicon Mac with macOS 26 or later
- [Blood](https://blood-lang.org) `0.0.22`

The default focus mode needs no permission. The optional `accessibility` focus mode needs Accessibility permission. `sborders` uses private macOS APIs that may change between releases.

## Quick start

```sh
make build
./sborders
```

Create `~/.config/sborders/config.jsonc` to change the defaults:

```jsonc
{
  "width": 4,
  "activeColor": "#89B4FA",
  "inactiveColor": "#45475A80",
  "excludeApps": [{ "bundleID": "com.apple.systempreferences" }],
}
```

## Configuration

`sborders` reads `config.jsonc` from `~/.config/sborders`, or `config.json` if that does not exist. Pass `--config PATH` to use another file. Unknown and duplicate keys are errors.

| Key | Default | Value |
| --- | --- | --- |
| `enabled` | `true` | Whether to draw borders |
| `width` | `4` | Points, from `0.5` to `64` |
| `style` | `"round"` | `"round"` or `"square"` |
| `activeColor` | `"#E1E3E4"` | `#RRGGBB` or `#RRGGBBAA` |
| `inactiveColor` | `"#00000000"` | `#RRGGBB` or `#RRGGBBAA` |
| `focusMode` | `"windowServer"` | `"windowServer"` or `"accessibility"` |
| `includeApps` | `[]` | Only border these applications; empty means all |
| `excludeApps` | `[]` | Never border these applications |

Each application matcher has exactly one of `bundleID` or `processName`.

The daemon reloads the file when it changes. An invalid file is logged and the current settings stay in place.

## CLI commands

```text
sborders [start] [--config PATH]
sborders validate [--config PATH]
sborders query [config|windows|diagnostics] [--socket PATH] [--config PATH]
sborders reload [--socket PATH] [--config PATH]
sborders set <property> <value> [--socket PATH] [--config PATH]
sborders stop [--socket PATH] [--config PATH]
sborders --version
sborders --help
```

The control socket is `control.sock` beside the configuration file. Client commands use `~/.config/sborders/control.sock` unless given `--socket`, or `--config` to find the socket beside that file.

`query` defaults to `diagnostics` and also accepts the Swift flags `--windows`, `--config`, and `--diagnostics`. `--config` followed by a path selects a configuration file; on its own it selects the `config` subject.

`set` changes one setting until the next reload. Lists use JSON:

```sh
./sborders set width 6
./sborders set excludeApps '[{"processName":"Finder"}]'
```

## Development

```sh
make check
make lint
make test
make build
```

Tests need no permission or live desktop. The daemon runs against in-memory fakes for macOS, WindowServer, the file watcher, the control bus, signals, and the clock. Rendering tests compare real CoreGraphics bitmap pixels, and one test uses a real Unix socket under `/tmp`.

## License

BSD 3-Clause. See [LICENSE](LICENSE).
