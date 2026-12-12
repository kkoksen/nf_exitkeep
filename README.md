<div align="center">

# nf_exitkeep

**Leave the car like you meant to: door open, wheels turned.**

Free with open code, never to be sold. By [NOTFOUND STUDIOS](https://notfoundstudio.dev)

</div>

A small immersion script for FiveM. When you get out, the door stays open and the front wheels keep the angle you left them at, for everyone nearby.

## Features

- Door stays open on exit
- Front wheel angle is kept and synced to other players
- Cleared as soon as someone else drives the vehicle
- Server side validation of the angle
- Standalone: no framework, no dependencies, no network requests

## Requirements

- A FiveM server (FXServer) for GTA V
- OneSync

## Install

1. Download this repository (**Code > Download ZIP**).
2. Put the folder in your `resources` and name it `nf_exitkeep`.
3. Add this to your `server.cfg`:

   ```cfg
   ensure nf_exitkeep
   ```

More detail: [docs/INSTALL.md](docs/INSTALL.md).

## Configuration

Everything is in [`config.lua`](config.lua).

| Option | Description |
| --- | --- |
| `ExitControl` | Game control that leaves the vehicle (75 = F) |
| `StateKey` | State bag key used to share the wheel angle |
| `MinAngle` | Angles below this are treated as straight and not stored |
| `MaxAngle` | Angles above this are rejected by the server |
| `ApplyDistance` | Only vehicles this close to the player get the angle applied |
| `ApplyInterval` | Apply loop interval in ms |
| `ScanInterval` | How often vehicles that streamed in are checked, in ms |

## How it works

| File | Job |
| --- | --- |
| `client.lua` | Handles the exit, stores the angle and applies it to empty vehicles |
| `server.lua` | Rejects invalid angle values |
| `config.lua` | Settings |

## License

Free to use, change and share. **Selling it is not allowed.** See [LICENSE](LICENSE).

---

<div align="center">

**DESIGN. BUILD. CREATE.** &nbsp;·&nbsp; [notfoundstudio.dev](https://notfoundstudio.dev)

</div>
